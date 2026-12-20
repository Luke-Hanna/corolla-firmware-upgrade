#include "gpslog.h"

#include <inttypes.h>
#include <stdio.h>
#include <string.h>

#include "config.h"
#include "esp_timer.h"
#include "gps.h"

#define SAMPLES      40          // a sample a minute: the last 40 minutes
#define SAMPLE_MS    60000
#define MAGIC        0x47504C31  // "GPL1"

typedef struct {
    uint16_t t_s;               // seconds since power-on
    uint8_t hz10;               // NAV-PVT messages per second x10, over the last minute
    uint8_t fix_type, sats, tracked;
    uint16_t hacc_dm;           // horizontal accuracy, 0.1 m (capped)
    int32_t lat, lon;           // 1e-7 degrees (0 without a fix)
} sample_t;

typedef struct {
    uint32_t magic;
    uint16_t first_fix_s;       // 0xFFFF: none this session
    uint16_t n;                 // samples written (ring: the last SAMPLES kept)
    sample_t s[SAMPLES];
} glog_t;

static glog_t s_log, s_prev;
static bool s_have_prev, s_dirty;
static uint32_t s_last_sample, s_pvt_then;

static uint32_t now_ms(void) { return (uint32_t)(esp_timer_get_time() / 1000); }

void gpslog_boot(void)
{
    if (config_get_blob("gpslog", &s_prev, sizeof s_prev) && s_prev.magic == MAGIC && s_prev.n > 0) {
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
    if (t - s_last_sample >= SAMPLE_MS) {
        gps_stats_t g;
        gps_stats(&g);
        uint32_t span = s_last_sample ? t - s_last_sample : t;
        sample_t *p = &s_log.s[s_log.n % SAMPLES];
        memset(p, 0, sizeof *p);
        p->t_s = (uint16_t)(t / 1000);
        uint32_t hz10 = span ? (g.pvt_count - s_pvt_then) * 10000u / span : 0;
        p->hz10 = hz10 > 255 ? 255 : (uint8_t)hz10;
        p->tracked = g.tracked;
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
        printf("  %5u s  %2u.%u Hz  tracked %2u", p->t_s, p->hz10 / 10, p->hz10 % 10, p->tracked);
        if (p->fix_type >= 2)
            printf("  %uD fix  %2u sats  +-%u.%u m  %.5f, %.5f\n", p->fix_type, p->sats, p->hacc_dm / 10,
                   p->hacc_dm % 10, p->lat / 1e7, p->lon / 1e7);
        else
            printf("  no fix\n");
    }
}

void gpslog_print(void)
{
    if (s_have_prev) print_log("last session", &s_prev);
    else printf("GPSLOG no earlier session stored\n");
    print_log("this session", &s_log);
}
