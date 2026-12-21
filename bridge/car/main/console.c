// USB console (UART0, 115200). Commands start with "~" so stray bytes never act;
// case does not matter. ~help lists them.

#include "console.h"

#include <ctype.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#include "audio.h"
#include "avlog.h"
#include "bt.h"
#include "config.h"
#include "driver/uart.h"
#include "esp_system.h"
#include "freertos/FreeRTOS.h"
#include "freertos/task.h"
#include "gps.h"
#include "gpslog.h"
#include "nav.h"
#include "phone.h"

static volatile bool s_test;

bool console_test_mode(void) { return s_test; }

static const char HELP[] =
    "~status                 one report now\n"
    "~phone play|pause|next|prev\n"
    "~car AA:BB:CC:DD:EE:FF  pin the head unit (restarts)\n"
    "~car forget             unpin: the next start searches and pairs (restarts)\n"
    "~pin 0000               legacy pairing PIN (restarts)\n"
    "~name SOEKUL BRIDGE     Bluetooth name (restarts)\n"
    "~avrcp 1.3|1.4|1.6      AVRCP version offered to the head unit (restarts; 1.6 = stock stack)\n"
    "~rcwait 20              seconds the head unit gets to open AVRCP before we do (restarts)\n"
    "~avlog [clear]          what the head unit did over AVRCP (kept across power-off)\n"
    "~gpslog                 GPS fixes, rate and positions (this and the last session)\n"
    "~nav                    turn-by-turn state; ~nav go <place>, ~nav stop, ~nav try <place>\n"
    "~test on|off            fake track info + moving position every 2 s\n"
    "~connectable on|off     let a PC connect (bench tests)\n"
    "~flashpeer [baud]       pass-through to the phone side's bootloader (tools/flash_phone.py)\n"
    "~resetpeer              restart the phone side\n"
    "~gpstest                restart once with the Bluetooth radio off (GPS interference test)\n";

void console_report(void)
{
    bt_status_t b;
    phone_t ph;
    audio_stats_t a;
    gps_fix_t f;
    gps_stats_t g;
    bt_status(&b);
    phone_get(&ph);
    audio_stats(&a);
    bool have_fix = gps_get(&f);
    gps_stats(&g);
    printf("REPORT %lus\n", (unsigned long)(esp_log_timestamp() / 1000));
    printf("  car    %s%s%s  pinned %s\n", b.car ? "CONNECTED" : (b.searching ? "searching" : "not connected"),
           b.rc ? " +control" : "", b.streaming ? " +streaming" : "",
           b.pinned ? "yes" : "no");
    uint16_t av = config_avrcp();
    printf("  avrcp  offered %s  wait %us  notify %s  queries %lu  registrations %lu  changes %lu  waiting %s  keys %lu  volume %u\n",
           av == 0x0103 ? "1.3" : av == 0x0104 ? "1.4" : av == 0x0105 ? "1.5" : "1.6", config_rcwait(), b.notify_ok ? "on" : "OFF", (unsigned long)b.queries, (unsigned long)b.registrations,
           (unsigned long)b.changes, b.track_waiting ? "yes" : "no", (unsigned long)b.keys, b.car_volume);
    printf("  phone  board %s %s  phone %s  %s  %lu Hz  \"%s\" - %s\n", ph.board ? "ok" : "SILENT", ph.fw,
           ph.phone ? "connected" : "none", ph.playing ? "playing" : "not playing", (unsigned long)ph.rate,
           ph.title, ph.artist);
    printf("  audio  in %lu  out %lu  fill %lu  under %lu  over %lu  drift -%lu/+%lu\n",
           (unsigned long)a.i2s_frames, (unsigned long)a.out_frames, (unsigned long)a.fill,
           (unsigned long)a.underruns, (unsigned long)a.overruns, (unsigned long)a.drops, (unsigned long)a.dups);
    printf("  pulls  stalls>60ms %lu (longest %lu ms)  jumps %lu (%lu frames cut)  heap %lu free, %lu min\n",
           (unsigned long)a.stalls, (unsigned long)a.max_stall_ms, (unsigned long)a.jumps, (unsigned long)a.jump_frames,
           (unsigned long)esp_get_free_heap_size(), (unsigned long)esp_get_minimum_free_heap_size());
    printf("  gps    %lu fixes  %s  sats %u  tracked %u  best %u dBHz", (unsigned long)g.pvt_count,
           have_fix && f.ok ? "FIX" : "no fix", have_fix ? f.sats : 0, g.tracked, g.best_cno);
    if (have_fix && f.ok)
        printf("  %.6f %.6f  +-%.0f m  %.0f km/h", f.lat / 1e7, f.lon / 1e7, f.h_acc_mm / 1000.0, f.speed_mm_s * 0.0036);
    else if (have_fix)          // what the receiver has so far (not yet trusted)
        printf("  (receiver: fix type %u, %u sats, +-%.0f m)", f.fix_type, f.sats, f.h_acc_mm / 1000.0);
    printf("\n");
    if (g.rf) {
        static const char *jam[] = {"?", "ok", "WARNING", "CRITICAL"};
        static const char *ant[] = {"starting", "unknown", "ok", "SHORT", "OPEN"};
        printf("  gps rf  jamming %s (%u)  noise %u  agc %u%%  antenna %s\n", jam[g.jam], g.jam_ind, g.noise,
               g.agc * 100 / 8191, g.ant < 5 ? ant[g.ant] : "?");
    }
    if (ph.album[0]) printf("  album  %s\n", ph.album);
    nav_print();
}

static bool parse_mac(const char *s, uint8_t out[6])
{
    unsigned v[6];
    if (sscanf(s, "%x:%x:%x:%x:%x:%x", &v[0], &v[1], &v[2], &v[3], &v[4], &v[5]) != 6) return false;
    for (int i = 0; i < 6; i++) out[i] = (uint8_t)v[i];
    return true;
}

static void restart(const char *why)
{
    printf("#%s; restarting\n", why);
    fflush(stdout);
    vTaskDelay(pdMS_TO_TICKS(200));
    esp_restart();
}

static void handle(char *line)
{
    char lower[128];
    size_t n = 0;
    for (; line[n] && n < sizeof lower - 1; n++) lower[n] = tolower((unsigned char)line[n]);
    lower[n] = 0;
    const char *arg = strchr(line, ' ');
    arg = arg ? arg + 1 : "";

    if (!strcmp(lower, "~status")) console_report();
    else if (!strcmp(lower, "~help")) fputs(HELP, stdout);
    else if (!strncmp(lower, "~phone ", 7)) {
        char key[8];
        snprintf(key, sizeof key, "%s", arg);
        for (char *k = key; *k; k++) *k = toupper((unsigned char)*k);
        phone_key(key);
        printf("#sent KEY %s\n", key);
    } else if (!strcmp(lower, "~car forget")) {
        config_forget_car();
        restart("car forgotten");
    } else if (!strncmp(lower, "~car ", 5)) {
        uint8_t a[6];
        if (!parse_mac(arg, a)) { printf("#usage: ~car AA:BB:CC:DD:EE:FF\n"); return; }
        config_set_car(a);
        restart("car pinned");
    } else if (!strncmp(lower, "~pin ", 5)) {
        if (!*arg || strlen(arg) > 16) { printf("#usage: ~pin 0000\n"); return; }
        config_set_pin(arg);
        restart("PIN saved");
    } else if (!strncmp(lower, "~name ", 6)) {
        if (!*arg || strlen(arg) > 32 || !strncmp(arg, "G:", 2)) { printf("#usage: ~name SOEKUL BRIDGE\n"); return; }
        config_set_name(arg);
        restart("name saved");
    } else if (!strncmp(lower, "~avrcp ", 7)) {
        uint16_t v = !strcmp(arg, "1.3") ? 0x0103 : !strcmp(arg, "1.4") ? 0x0104
                   : !strcmp(arg, "1.5") ? 0x0105 : !strcmp(arg, "1.6") ? 0 : 0xffff;
        if (v == 0xffff) { printf("#usage: ~avrcp 1.3|1.4|1.5|1.6\n"); return; }
        config_set_avrcp(v);
        restart("AVRCP version saved");
    } else if (!strncmp(lower, "~rcwait ", 8)) {
        int v = atoi(arg);
        if (v < 1 || v > 120) { printf("#usage: ~rcwait 1..120 (seconds)\n"); return; }
        config_set_rcwait((uint8_t)v);
        restart("AVRCP wait saved");
    } else if (!strcmp(lower, "~avlog")) avlog_print();
    else if (!strcmp(lower, "~avlog clear")) avlog_clear();
    else if (!strcmp(lower, "~gpslog")) gpslog_print();
    else if (!strcmp(lower, "~nav")) nav_print();
    else if (!strcmp(lower, "~nav stop")) nav_request(2, 0);
    else if (!strncmp(lower, "~nav go ", 8)) nav_request(1, atoi(lower + 8));
    else if (!strncmp(lower, "~nav try ", 9)) nav_try(atoi(lower + 9));
    else if (!strcmp(lower, "~test on") || !strcmp(lower, "~test off")) {
        s_test = !strcmp(lower, "~test on");
        printf("#test mode %s\n", s_test ? "on: track info changes every 2 s" : "off");
    } else if (!strcmp(lower, "~connectable on") || !strcmp(lower, "~connectable off")) {
        bool on = !strcmp(lower, "~connectable on");
        bt_set_connectable(on);
        printf("#incoming connections %s\n", on ? "allowed" : "off");
    } else if (!strncmp(lower, "~flashpeer", 10)) {
        unsigned long baud = strtoul(arg, NULL, 10);
        bt_hold(true);   // inquiry/paging delays UART interrupts enough to lose bytes
        phone_flash_bridge(baud ? baud : 115200);
        bt_hold(false);
    } else if (!strcmp(lower, "~gpstest")) {
        extern uint32_t g_no_bt_once;
        g_no_bt_once = 0x6E6F6274;
        restart("GPS test: next boot without Bluetooth");
    } else if (!strcmp(lower, "~resetpeer")) {
        phone_reset(false);
        printf("#phone side restarted\n");
    } else if (lower[0] == '~') printf("#unknown command (try ~help): %s\n", line);
}

static void console_task(void *arg)
{
    static char line[128];
    size_t len = 0;
    uint8_t c;
    for (;;) {
        if (uart_read_bytes(UART_NUM_0, &c, 1, portMAX_DELAY) != 1) continue;
        if (c == '\n' || c == '\r') {
            line[len] = 0;
            if (len) handle(line);
            len = 0;
        } else if (len < sizeof line - 1 && c >= 32) {
            line[len++] = c;
        }
    }
}

void console_start(void)
{
    xTaskCreatePinnedToCore(console_task, "console", 4096, NULL, 4, NULL, 0);
}
