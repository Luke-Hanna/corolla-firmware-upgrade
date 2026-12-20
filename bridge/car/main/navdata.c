#include "navdata.h"

#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#include "bridge/link.h"
#include "esp_timer.h"
#include "gps.h"
#include "nav.h"
#include "phone.h"

#define MIN_HEADING_SPEED 1500     // mm/s: below ~5 km/h the heading of motion is noise
#define GPS_MAX_AGE       2000     // ms
#define PHONE_POS_MAX_AGE 8000     // the page changes the album at least every ~4 s
#define PHONE_TURN_MAX_AGE 10000
#define PHONE_ROUTE_MAX_AGE 15000

size_t navdata_fmt_deg(char *out, size_t cap, long e7)
{
    long v = e7 < 0 ? -e7 : e7;
    v = (v + 50) / 100;            // 1e-5 degrees, rounded
    int n = snprintf(out, cap, "%s%ld.%05ld", e7 < 0 ? "-" : "", v / 100000, v % 100000);
    return n > 0 ? (size_t)n : 0;
}

// Text for inside the data string: no field separators.
static void strip_seps(char *s)
{
    for (; *s; s++)
        if (*s == '|' || *s == '~') *s = ' ';
}

static void copy_cut(char *dst, const char *src, size_t cap)
{
    link_clean_text(src, dst, cap);
}

static uint32_t now_ms(void) { return (uint32_t)(esp_timer_get_time() / 1000); }

// The phone page alternates "G:...|T:..." with "R:..." in its album. What its
// last G: message said is kept here, so a route message in between does not
// make the position or the next turn disappear for a couple of seconds.
static struct {
    char pos[48];           // "lat,lon[,heading]" as the page sent it
    char turn[72];          // "T:dist,dir,street", or "" when the page had no turn
    uint32_t at;            // when that G: message arrived (ms), 0 = never
} s_page;

static void remember_page(const phone_t *ph)
{
    if (strncmp(ph->album, "G:", 2)) return;
    uint32_t at = now_ms() - ph->album_changed_ms;
    if (at == s_page.at) return;
    s_page.at = at ? at : 1;
    const char *alb = ph->album;
    const char *end = strchr(alb, '|');
    size_t len = end ? (size_t)(end - alb - 2) : strlen(alb + 2);
    s_page.pos[0] = 0;
    if (len < sizeof s_page.pos) {
        memcpy(s_page.pos, alb + 2, len);
        s_page.pos[len] = 0;
    }
    s_page.turn[0] = 0;
    const char *t = strstr(alb, "|T:");
    if (t) {
        copy_cut(s_page.turn, t + 1, sizeof s_page.turn);
        char *bar = strchr(s_page.turn, '|');
        if (bar) *bar = 0;
    }
}

void navdata_build(navdata_t *o, bool test_mode)
{
    memset(o, 0, sizeof *o);
    if (test_mode) {
        unsigned n = (unsigned)(esp_timer_get_time() / 2000000);
        char lon[16];
        navdata_fmt_deg(lon, sizeof lon, 1449631000L + (long)n * 5000L);
        snprintf(o->title, sizeof o->title, "SOEKUL test %u", n);
        strcpy(o->artist, "bench");
        snprintf(o->album, sizeof o->album, "G:-37.81360,%s,90|S:%u|M:1~%s~bench", lon, 20 + (n * 7) % 100, o->title);
        o->playing = true;
        strcpy(o->source, "test");
        return;
    }

    static unsigned tick;
    tick++;
    phone_t ph;
    phone_get(&ph);
    gps_fix_t fix;
    bool have_fix = gps_get(&fix) && fix.ok && fix.age_ms < GPS_MAX_AGE;

    copy_cut(o->title, ph.title, sizeof o->title);
    if (strcmp(ph.artist, "SOEKUL NAV"))   // the phone nav page's placeholder artist
        copy_cut(o->artist, ph.artist, sizeof o->artist);
    o->playing = ph.playing;

    // the phone nav page puts its own position / next turn / route in the album
    remember_page(&ph);
    uint32_t page_age = s_page.at ? now_ms() - s_page.at : UINT32_MAX;
    const char *alb = ph.album;
    if (!strncmp(alb, "R:", 2) && ph.album_changed_ms < PHONE_ROUTE_MAX_AGE && tick % 5 == 0) {
        copy_cut(o->album, alb, sizeof o->album);
        strcpy(o->source, "route");
        return;
    }

    char pos[48] = "";
    long kmh = -1;                      // speed for the map's auto zoom (bridge GPS only)
    if (have_fix) {
        kmh = (long)((fix.speed_mm_s > 0 ? fix.speed_mm_s : 0) * 36 / 10000);
        size_t n = navdata_fmt_deg(pos, sizeof pos, fix.lat);
        pos[n++] = ',';
        n += navdata_fmt_deg(pos + n, sizeof pos - n, fix.lon);
        if (fix.speed_mm_s >= MIN_HEADING_SPEED)
            snprintf(pos + n, sizeof pos - n, ",%ld", (long)(fix.heading_e5 / 100000));
        strcpy(o->source, "gps");
    } else if (page_age < PHONE_POS_MAX_AGE && s_page.pos[0]) {
        strcpy(pos, s_page.pos);        // as sent: already 5 decimals
        strcpy(o->source, "phone");
    } else {
        strcpy(o->source, "-");
    }

    char turn[100] = "";
    if (page_age < PHONE_TURN_MAX_AGE) strcpy(turn, s_page.turn);
    // the bridge's own route (nav.c) wins over the phone page's
    char nturn[96], nstat[48], nahead[128];
    nav_fields(nturn, sizeof nturn, nstat, sizeof nstat, nahead, sizeof nahead);
    if (nstat[0]) {
        if (nturn[0]) snprintf(turn, sizeof turn, "T:%s", nturn);
        else turn[0] = 0;
    }

    bool music = ph.phone && (ph.title[0] || ph.playing);
    if (!pos[0] && !turn[0] && !music && !nstat[0]) return;   // nothing to say: album stays empty

    char mt[44], ma[28];
    copy_cut(mt, o->title, sizeof mt);
    copy_cut(ma, o->artist, sizeof ma);
    strip_seps(mt);
    strip_seps(ma);
    int n = snprintf(o->album, sizeof o->album, "G:%s", pos);
    if (kmh >= 0 && n < (int)sizeof o->album) n += snprintf(o->album + n, sizeof o->album - n, "|S:%ld", kmh);
    if (turn[0] && n < (int)sizeof o->album) n += snprintf(o->album + n, sizeof o->album - n, "|%s", turn);
    // then whole fields only, while they fit: route status, the road ahead, the song
    char part[160];
    int k;
    if (nstat[0] && (k = snprintf(part, sizeof part, "|N:%s", nstat)) < (int)sizeof o->album - n) {
        strcpy(o->album + n, part);
        n += k;
    }
    if (nahead[0] && (k = snprintf(part, sizeof part, "|R:%s", nahead)) < (int)sizeof o->album - n) {
        strcpy(o->album + n, part);
        n += k;
    }
    if (music && (k = snprintf(part, sizeof part, "|M:%d~%s~%s", o->playing, mt, ma)) < (int)sizeof o->album - n)
        strcpy(o->album + n, part);
}
