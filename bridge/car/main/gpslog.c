#include "gpslog.h"

#include <inttypes.h>
#include <stdio.h>
#include <string.h>

#include "bt.h"
#include "config.h"
#include "esp_timer.h"
#include "gps.h"

#define SAMPLES      40          // a sample a minute: the last 40 minutes
#define SAMPLE_MS    60000       // after the first two, at 15 and 30 s (short sessions)
#define MAGIC        0x47504C33  // "GPL3"

typedef struct {
    uint16_t t_s;               // seconds since power-on
    uint8_t hz10;               // NAV-PVT messages per second x10, over the last minute
    uint8_t fix_type, sats, tracked;
    uint16_t hacc_dm;           // horizontal accuracy, 0.1 m (capped)
    int32_t lat, lon;           // 1e-7 degrees (0 without a fix)
    uint8_t best_cno;           // strongest satellite, dBHz: 0 = no sky at all
    uint8_t agc_pct, jam_ind;   // MON-RF: AGC %, CW jamming 0..255
    uint8_t ant;                // MON-RF antenna status (0xFF: no MON-RF)
} sample_t;

typedef struct {
    uint32_t magic;
    uint16_t first_fix_s;       // 0xFFFF: none this session
    uint16_t n;                 // samples written (ring: the last SAMPLES kept)
    uint8_t car;                // the head unit was connected in this session
    uint8_t pad;
    sample_t s[SAMPLES];
} glog_t;

static glog_t s_log, s_prev, s_car;
static bool s_have_prev, s_have_car, s_dirty;
static uint32_t s_last_sample, s_pvt_then;

static uint32_t now_ms(void) { return (uint32_t)(esp_timer_get_time() / 1000); }

void gpslog_boot(void)
{
    // keep the last session worth keeping: one with a fix or over a minute long, so a
    // few board resets on the desk (each serial connection is one) do not replace a drive
    // the last session in the car is kept on its own: desk sessions never replace it
    bool got = config_get_blob("gpslog", &s_prev, sizeof s_prev) && s_prev.magic == MAGIC;
    if (got && s_prev.car && s_prev.n >= 1) config_set_blob("gpscar", &s_prev, sizeof s_prev);
    s_have_car = config_get_blob("gpscar", &s_car, sizeof s_car) && s_car.magic == MAGIC;
    if (got && (s_prev.first_fix_s != 0xFFFF || s_prev.n >= 3)) {
        config_set_blob("gpsprev", &s_prev, sizeof s_prev);
        s_have_prev = true;
    } else {
        s_have_prev = config_get_blob("gpsprev", &s_prev, sizeof s_prev) && s_prev.magic == MAGIC;
    }
    memset(&s_log, 0, sizeof s_log);
    s_log.magic = MAGIC;
    s_log.first_fix_s = 0xFFFF;
    config_set_blob("gpslog", &s_log, sizeof s_log);
}

void gpslog_tick(void)
{
    uint32_t t = now_ms();
    gps_fix_t f;
    bool have = gps_get(&f) && f.ok && f.age_ms < 2000;
    if (have && s_log.first_fix_s == 0xFFFF) {
        s_log.first_fix_s = (uint16_t)(t / 1000);
        s_dirty = true;
    }
    if (!s_log.car) {
        bt_status_t b;
        bt_status(&b);
        if (b.car) { s_log.car = 1; s_dirty = true; }
    }
    uint32_t every = s_log.n < 2 ? 15000 : SAMPLE_MS;
    if (t - s_last_sample >= every) {
        gps_stats_t g;
        gps_stats(&g);
        uint32_t span = s_last_sample ? t - s_last_sample : t;
        sample_t *p = &s_log.s[s_log.n % SAMPLES];
        memset(p, 0, sizeof *p);
        p->t_s = (uint16_t)(t / 1000);
        uint32_t hz10 = span ? (g.pvt_count - s_pvt_then) * 10000u / span : 0;
        p->hz10 = hz10 > 255 ? 255 : (uint8_t)hz10;
        p->tracked = g.tracked;
        p->best_cno = g.best_cno;
        p->ant = g.rf ? g.ant : 0xFF;
        p->agc_pct = g.rf ? (uint8_t)(g.agc * 100u / 8191u) : 0;
        p->jam_ind = g.jam_ind;
        if (have) {
            p->fix_type = f.fix_type;
            p->sats = f.sats;
            p->hacc_dm = f.h_acc_mm / 100 > 0xFFFF ? 0xFFFF : (uint16_t)(f.h_acc_mm / 100);
            p->lat = f.lat;
            p->lon = f.lon;
        }
        s_log.n++;
        s_pvt_then = g.pvt_count;
        s_last_sample = t;
        s_dirty = true;
    }
    if (s_dirty) {              // at most twice a minute: a fix, then a sample
        config_set_blob("gpslog", &s_log, sizeof s_log);
        s_dirty = false;
    }
}

static void print_log(const char *title, const glog_t *l)
{
    printf("GPSLOG %s: ", title);
    if (l->first_fix_s == 0xFFFF) printf("no fix");
    else printf("first fix %u s after power-on", l->first_fix_s);
    printf(", %u samples\n", l->n);
    unsigned start = l->n > SAMPLES ? l->n - SAMPLES : 0;
    for (unsigned i = start; i < l->n; i++) {
        const sample_t *p = &l->s[i % SAMPLES];
        static const char *ant[] = {"starting", "unknown", "ok", "SHORT", "OPEN"};
        printf("  %5u s  %2u.%u Hz  tracked %2u  best %2u dBHz  agc %2u%%  jam %3u  ant %s", p->t_s, p->hz10 / 10,
               p->hz10 % 10, p->tracked, p->best_cno, p->agc_pct, p->jam_ind, p->ant < 5 ? ant[p->ant] : "-");
        if (p->fix_type >= 2)
            printf("  %uD fix  %2u sats  +-%u.%u m  %.5f, %.5f\n", p->fix_type, p->sats, p->hacc_dm / 10,
                   p->hacc_dm % 10, p->lat / 1e7, p->lon / 1e7);
        else
            printf("  no fix\n");
    }
}

void gpslog_print(void)
{
    if (s_have_car) print_log("last session in the car", &s_car);
    else printf("GPSLOG no session in the car stored yet\n");
    if (s_have_prev) print_log("last session", &s_prev);
    else printf("GPSLOG no earlier session stored\n");
    print_log("this session", &s_log);
}
