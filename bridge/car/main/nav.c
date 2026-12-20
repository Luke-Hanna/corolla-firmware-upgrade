#include "nav.h"

#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#include "avlog.h"
#include "esp_heap_caps.h"
#include "esp_system.h"
#include "esp_partition.h"
#include "esp_timer.h"
#include "freertos/FreeRTOS.h"
#include "gps.h"
#include "guide.h"
#include "keycode.h"
#include "route.h"

#define ROUTE_STEPS   1024        // longest route (Victoria: ~400 steps)
#define REROUTE_MS    10000       // at most one new route per this
#define GPS_WAIT_MS   90000

static route_map_t s_map;
static bool s_have_map;
static guide_t s_g;
static nav_state_t s_state = NAV_IDLE;
static int s_place = -1;
static uint32_t s_state_at, s_last_route, s_routes, s_route_ms;
static bool s_want_route;

// ------------------------------------------------------------------ keys
static portMUX_TYPE s_kmux = portMUX_INITIALIZER_UNLOCKED;
static struct { uint8_t key; uint32_t at; } s_kq[16];
static volatile int s_kh, s_kt;

void nav_key(uint8_t key)
{
    uint32_t t = (uint32_t)(esp_timer_get_time() / 1000);
    portENTER_CRITICAL(&s_kmux);
    int n = (s_kh + 1) % 16;
    if (n != s_kt) { s_kq[s_kh].key = key; s_kq[s_kh].at = t; s_kh = n; }
    portEXIT_CRITICAL(&s_kmux);
}

static keycode_t s_kc;
static uint32_t s_codes_ok, s_codes_bad;

static void decode(uint8_t key, uint32_t at, void (*forward)(uint8_t))
{
    uint32_t v = 0;
    kc_result_t r = keycode_feed(&s_kc, key, at, forward, &v);
    if (r == KC_CODE) {
        int cmd = v >> 14 & 3, place = v >> 2 & 0xFFF;
        s_codes_ok++;
        avlog_add(AV_NAV, (uint8_t)cmd, 0, 0, (uint32_t)place);
        nav_request(cmd, place);
    } else if (r == KC_BAD) {
        s_codes_bad++;
        avlog_add(AV_NAV, 0xEE, 0, 0, v);
    } else if (r == KC_CUT) {
        s_codes_bad++;
        avlog_add(AV_NAV, 0xEF, (uint8_t)v, 0, 0);
    }
}

// ------------------------------------------------------------------ routing
void nav_start(void)
{
    const esp_partition_t *p = esp_partition_find_first(ESP_PARTITION_TYPE_DATA, 0x40, "route");
    const void *ptr;
    esp_partition_mmap_handle_t h;
    if (!p || esp_partition_mmap(p, 0, p->size, ESP_PARTITION_MMAP_DATA, &ptr, &h) != ESP_OK ||
        !route_open(&s_map, ptr, p->size)) {
        printf("#route map: none (make route; flash-route)\n");
        s_have_map = false;
        return;
    }
    s_have_map = true;
    printf("#route map: %lu junctions, %lu places (version %lu)\n", (unsigned long)s_map.nodes,
           (unsigned long)s_map.places, (unsigned long)s_map.places_ver);
}

static void set_state(nav_state_t st)
{
    if (st != s_state) {
        s_state = st;
        s_state_at = (uint32_t)(esp_timer_get_time() / 1000);
        avlog_add(AV_NAV, 0x80 | st, 0, 0, (uint32_t)s_place);
    }
}

void nav_request(int cmd, int place)
{
    if (cmd == 2) {
        guide_stop(&s_g);
        s_place = -1;
        s_want_route = false;
        set_state(NAV_IDLE);
        return;
    }
    if (!s_have_map) { set_state(NAV_NO_MAP); return; }
    if (place < 0 || (uint32_t)place >= s_map.places) { s_place = place; set_state(NAV_BAD_PLACE); return; }
    guide_stop(&s_g);
    s_place = place;
    s_want_route = true;
    s_last_route = 0;
    set_state(NAV_WAIT_GPS);
}

static bool fix_now(int32_t *lat, int32_t *lon, int *heading, int *kmh)
{
    gps_fix_t f;
    if (!gps_get(&f) || !f.ok || f.age_ms > 2000) return false;
    *lat = f.lat / 100;
    *lon = f.lon / 100;
    *kmh = (int)(f.speed_mm_s * 36 / 10000);
    *heading = f.speed_mm_s >= 1500 ? (int)(f.heading_e5 / 100000) : -1;
    return true;
}

static void compute(int32_t lat, int32_t lon, int heading, uint32_t now)
{
    int32_t pla, plo;
    route_place(&s_map, (uint32_t)s_place, &pla, &plo);
    uint32_t from = route_nearest(&s_map, lat, lon, heading), to = route_nearest(&s_map, pla, plo, -1);
    route_step_t *steps = malloc(sizeof(route_step_t) * ROUTE_STEPS);
    if (!steps) return;                          // short of memory (audio): next time
    uint32_t sec = 0, t0 = (uint32_t)(esp_timer_get_time() / 1000);
    int n = route_find(&s_map, from, to, steps, ROUTE_STEPS, &sec);
    s_route_ms = (uint32_t)(esp_timer_get_time() / 1000) - t0;
    s_last_route = now ? now : 1;
    s_routes++;
    if (n < 0) { free(steps); return; }          // out of room: try again later
    if (n == 0) { free(steps); s_want_route = false; set_state(NAV_NO_ROUTE); return; }
    route_step_t *fit = realloc(steps, sizeof(route_step_t) * n);
    guide_stop(&s_g);
    if (!guide_start(&s_g, &s_map, fit ? fit : steps, n, sec, now)) return;
    s_g.dest_set = true;
    s_g.dest_lat = pla;
    s_g.dest_lon = plo;
    s_want_route = false;
    avlog_add(AV_NAV, 0x40, (uint8_t)(s_route_ms > 255 ? 255 : s_route_ms), 0, (uint32_t)n);
    set_state(NAV_APPROACH);
}

void nav_tick(uint32_t now, void (*forward)(uint8_t))
{
    for (;;) {
        uint8_t key;
        uint32_t at;
        portENTER_CRITICAL(&s_kmux);
        bool any = s_kt != s_kh;
        if (any) { key = s_kq[s_kt].key; at = s_kq[s_kt].at; s_kt = (s_kt + 1) % 16; }
        portEXIT_CRITICAL(&s_kmux);
        if (!any) break;
        decode(key, at, forward);
    }
    keycode_idle(&s_kc, now, forward);

    static uint32_t last;
    if (now - last < 1000) return;              // routing and guidance once a second
    last = now;
    if (s_state == NAV_IDLE || s_state == NAV_NO_MAP || s_state == NAV_BAD_PLACE || s_state == NAV_NO_ROUTE) return;
    int32_t lat, lon;
    int heading, kmh;
    bool fix = fix_now(&lat, &lon, &heading, &kmh);
    if (s_want_route) {
        if (!fix) {
            if (now - s_state_at > GPS_WAIT_MS && s_state == NAV_WAIT_GPS) { /* keep waiting, shown */ }
            return;
        }
        if (s_state == NAV_WAIT_GPS) set_state(NAV_ROUTING);
        if (!s_last_route || now - s_last_route > 2000) compute(lat, lon, heading, now);
        return;
    }
    if (!fix || !s_g.steps) return;
    guide_state_t g = guide_update(&s_g, lat, lon, heading, kmh, now);
    if (g == GUIDE_ARRIVED) set_state(NAV_ARRIVED);
    else if (g == GUIDE_OFF) {
        if (now - s_last_route > REROUTE_MS) {
            set_state(NAV_REROUTING);
            compute(lat, lon, heading, now);
        }
    } else set_state(g == GUIDE_APPROACH ? NAV_APPROACH : NAV_GUIDING);
}

void nav_fields(char *turn, size_t tcap, char *status, size_t scap, char *ahead, size_t acap)
{
    turn[0] = status[0] = ahead[0] = 0;
    if (s_state == NAV_IDLE) return;
    bool g = s_g.steps && (s_state == NAV_APPROACH || s_state == NAV_GUIDING || s_state == NAV_ARRIVED ||
                           s_state == NAV_REROUTING);
    snprintf(status, scap, "%d,%d,%lu,%lu,%lu", (int)s_state, s_place, (unsigned long)s_map.places_ver,
             (unsigned long)(g ? guide_remaining_m(&s_g) : 0), (unsigned long)(g ? guide_remaining_s(&s_g) : 0));
    if (!g) return;
    guide_turn(&s_g, turn, (int)tcap);
    int32_t lat, lon;
    int heading, kmh;
    if (s_state != NAV_ARRIVED && fix_now(&lat, &lon, &heading, &kmh)) guide_ahead(&s_g, lat, lon, ahead, (int)acap, 5);
}

void nav_print(void)
{
    static const char *names[] = {"idle", "no route map", "waiting for GPS", "routing", "no route", "heading for the route",
                                  "guiding", "routing again", "arrived", "unknown place"};
    printf("  nav    %s", names[s_state]);
    if (s_place >= 0) printf(", place %d", s_place);
    if (s_g.steps) printf(", %lu m / %lu s left, step %d of %d", (unsigned long)guide_remaining_m(&s_g),
                          (unsigned long)guide_remaining_s(&s_g), s_g.seg, s_g.n);
    printf("; %lu routes (last %lu ms); codes %lu ok, %lu bad; map %s\n", (unsigned long)s_routes,
           (unsigned long)s_route_ms, (unsigned long)s_codes_ok, (unsigned long)s_codes_bad,
           s_have_map ? "yes" : "none");
    char t[96], st[48], ah[128];
    nav_fields(t, sizeof t, st, sizeof st, ah, sizeof ah);
    if (st[0]) printf("  nav    N:%s  T:%s\n", st, t);
}

// bench: a route from the Melbourne CBD to a place, timed, with its first instructions
void nav_try(int place)
{
    int32_t la, lo;
    if (!s_have_map || !route_place(&s_map, (uint32_t)place, &la, &lo)) { printf("#no map or no such place\n"); return; }
    route_step_t *steps = malloc(sizeof(route_step_t) * ROUTE_STEPS);
    if (!steps) { printf("#no memory\n"); return; }
    uint32_t heap0 = esp_get_free_heap_size();
    int64_t t0 = esp_timer_get_time();
    uint32_t from = route_nearest(&s_map, -3781360, 14496310, -1), to = route_nearest(&s_map, la, lo, -1);
    int64_t t1 = esp_timer_get_time();
    uint32_t sec = 0;
    int n = route_find(&s_map, from, to, steps, ROUTE_STEPS, &sec);
    int64_t t2 = esp_timer_get_time();
    printf("#route to place %d: %d steps, %lu min; nearest %lld ms, search %lld ms; heap %lu free before\n", place, n,
           (unsigned long)(sec / 60), (t1 - t0) / 1000, (t2 - t1) / 1000, (unsigned long)heap0);
    if (n <= 0) { free(steps); return; }
    guide_t g;
    if (!guide_start(&g, &s_map, steps, n, sec, 1)) return;
    printf("#  %lu m, %d instructions:", (unsigned long)guide_remaining_m(&g), g.nman);
    for (int i = 0; i < g.nman && i < 6; i++) {
        int l;
        const char *nm = route_name(&s_map, g.man[i].name_edge, &l);
        printf(" %s %.*s;", g.man[i].dir, l > 30 ? 30 : l, nm);
    }
    printf("\n");
    guide_stop(&g);
}
