// Car-side board: the head unit's Bluetooth music source.
//
//   phone-side board --I2S--> audio.c ring --A2DP--> head unit          (bt.c)
//   head unit --AVRCP buttons--> link KEY --> phone-side board --> phone (phone.c)
//   GPS + phone track info --> navdata.c --> AVRCP track info --> head unit screen
//
// USB (UART0) is the console: ~help. docs/bridge.md describes the whole bridge.

#include <stdio.h>

#include "audio.h"
#include "avlog.h"
#include "bt.h"
#include "config.h"
#include "console.h"
#include "driver/uart.h"
#include "driver/uart_vfs.h"
#include "esp_attr.h"
#include "esp_log.h"
#include "esp_timer.h"
#include "freertos/FreeRTOS.h"
#include "freertos/task.h"
#include "gps.h"
#include "gpslog.h"
#include "nav.h"
#include "navdata.h"
#include "nvs_flash.h"
#include "phone.h"

#define FW_VERSION "car-2.0"

// AVRCP button codes (AV/C panel subunit operation ids)
#define KEY_PLAY     0x44
#define KEY_STOP     0x45
#define KEY_PAUSE    0x46
#define KEY_FORWARD  0x4B
#define KEY_BACKWARD 0x4C

// a skip that is not part of a destination code (nav.c), or any other button
static void key_to_phone(uint8_t key)
{
    switch (key) {
    case KEY_PLAY: phone_key("PLAY"); bt_start_stream(); break;
    case KEY_PAUSE:
    case KEY_STOP: phone_key("PAUSE"); break;
    case KEY_FORWARD: phone_key("NEXT"); break;
    case KEY_BACKWARD: phone_key("PREV"); break;
    default: printf("#head unit button 0x%02x (not used)\n", key); return;
    }
}

static void on_car_key(uint8_t key)
{
    if (key == KEY_FORWARD || key == KEY_BACKWARD) nav_key(key);   // maybe a destination code
    else key_to_phone(key);
}

// "~gpstest": one boot without the Bluetooth radio, to see whether it disturbs the
// GPS (survives the software restart only; a power-on clears it)
RTC_NOINIT_ATTR uint32_t g_no_bt_once;
#define NO_BT_MAGIC 0x6E6F6274

void app_main(void)
{
    bool no_bt = g_no_bt_once == NO_BT_MAGIC;
    g_no_bt_once = 0;
    esp_err_t e = nvs_flash_init();
    if (e == ESP_ERR_NVS_NO_FREE_PAGES || e == ESP_ERR_NVS_NEW_VERSION_FOUND) {
        nvs_flash_erase();
        nvs_flash_init();
    }
    uart_driver_install(UART_NUM_0, 4096, 4096, 0, NULL, 0);
    uart_vfs_dev_use_driver(UART_NUM_0);
    setvbuf(stdout, NULL, _IOLBF, 0);
    esp_log_level_set("*", ESP_LOG_WARN);
    printf("\n#SOEKUL bridge %s (car side)\n", FW_VERSION);

    config_t cfg;
    config_load(&cfg);
    avlog_boot();
    gpslog_boot();
    phone_start();
    printf("#GPS %s\n", gps_start() ? "configured: 1 Hz until a fix, then 5 Hz" : "NOT ANSWERING");
    nav_start();
    printf("#I2S input %s\n", audio_start() ? "running" : "FAILED");
    if (no_bt) {
        phone_hold_off();
        printf("#GPS TEST: Bluetooth radio OFF and the phone-side board held OFF this boot (restart to undo)\n");
    }
    else bt_start(&cfg, on_car_key);
    console_start();

    uint32_t last_meta = 0, last_report = 0, last_audio = 0;
    audio_stats_t a0 = {0};
    for (;;) {
        uint32_t t = (uint32_t)(esp_timer_get_time() / 1000);
        if (t - last_meta >= 200 && !phone_bridging()) {   // 5 Hz
            navdata_t m;
            navdata_build(&m, console_test_mode());
            if (!no_bt) bt_set_meta(&m);
            last_meta = t;
        }
        if (!no_bt) bt_tick();
        nav_tick(t, key_to_phone);
        if (t - last_audio >= 30000) {     // flight recorder: audio trouble while streaming
            audio_stats_t a1;
            bt_status_t b;
            audio_stats(&a1);
            bt_status(&b);
            uint32_t under = a1.underruns - a0.underruns, over = a1.overruns - a0.overruns;
            bool no_input = a1.i2s_frames == a0.i2s_frames;
            uint32_t jumps = a1.jumps - a0.jumps, stalls = a1.stalls - a0.stalls;
            if (b.streaming && last_audio && (under || over || no_input || jumps))
                avlog_add(AV_AUDIO, under > 255 ? 255 : under, over > 255 ? 255 : over,
                          (no_input ? 1 : 0) | (jumps > 127 ? 127 : jumps) << 1,
                          (stalls > 0xFFFF ? 0xFFFF : stalls) << 16 | (a1.max_stall_ms > 0xFFFF ? 0xFFFF : a1.max_stall_ms));
            a0 = a1;
            last_audio = t;
        }
        avlog_save();
        gpslog_tick();
        if (t - last_report >= 30000 && !phone_bridging()) {
            console_report();
            last_report = t;
        }
        vTaskDelay(pdMS_TO_TICKS(20));
    }
}
