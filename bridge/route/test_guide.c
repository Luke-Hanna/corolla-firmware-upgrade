// Host test: drive a computed route with simulated GPS; print the instructions as they change.
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "guide.h"

static uint8_t *load(const char *p, long *len)
{
    FILE *f = fopen(p, "rb");
    if (!f) exit(2);
    fseek(f, 0, SEEK_END);
    *len = ftell(f);
    fseek(f, 0, SEEK_SET);
    uint8_t *b = malloc(*len);
    if (fread(b, 1, *len, f) != (size_t)*len) exit(2);
    fclose(f);
    return b;
}

int main(int argc, char **argv)
{
    long len;
    uint8_t *img = load(argv[1], &len);
    route_map_t m;
    if (!route_open(&m, img, len)) return 1;
    int place = argc > 2 ? atoi(argv[2]) : 1;
    int32_t la, lo;
    route_place(&m, place, &la, &lo);
    uint32_t from = route_nearest(&m, -3781360, 14496310, -1), to = route_nearest(&m, la, lo, -1);
    route_step_t *steps = malloc(sizeof(route_step_t) * 2048);
    uint32_t sec;
    int n = route_find(&m, from, to, steps, 2048, &sec);
    guide_t g;
    if (!guide_start(&g, &m, steps, n, sec, 1)) return 1;
    g.dest_set = true; g.dest_lat = la; g.dest_lon = lo;
    printf("route: %d steps, %u km, %u min, %d instructions\n", n, guide_remaining_m(&g) / 1000, sec / 60, g.nman);
    // drive: 1 s ticks, ~20 m/s, along the straight lines between junctions
    char last[128] = "", t[128];
    uint32_t now = 1000;
    int fails = 0;
    guide_state_t st = GUIDE_APPROACH;
    for (int i = 0; i < n && st != GUIDE_ARRIVED; i++) {
        int32_t a1, o1, a2, o2;
        route_node_pos(&m, steps[i].from, &a1, &o1);
        route_node_pos(&m, steps[i].to, &a2, &o2);
        uint32_t d = route_dist_m(a1, o1, a2, o2);
        int ticks = d / 20 + 1;
        for (int k = 0; k < ticks; k++, now += 1000) {
            int32_t pa = a1 + (int32_t)((int64_t)(a2 - a1) * k / ticks), po = o1 + (int32_t)((int64_t)(o2 - o1) * k / ticks);
            st = guide_update(&g, pa, po, -1, 72, now);
            if (st == GUIDE_OFF) { fails++; printf("  OFF ROUTE at step %d (wrong)\n", i); }
            if (guide_turn(&g, t, sizeof t)) {
                char key[128];
                const char *c = strchr(t, ',');
                snprintf(key, sizeof key, "%s", c ? c : t);
                if (strcmp(key, last)) { printf("  %6.1f km  %s\n", g.at_m / 1000.0, t); strcpy(last, key); }
            }
        }
    }
    st = guide_update(&g, la, lo, -1, 20, now);
    for (int k = 0; k < 3; k++) st = guide_update(&g, la, lo, -1, 20, now += 1000);
    printf("end state %d (3 = arrived)\n", st);
    // off the route: 2 km sideways from the start, moving
    route_step_t *s2 = malloc(sizeof(route_step_t) * 2048);
    n = route_find(&m, from, to, s2, 2048, &sec);
    guide_t g2;
    guide_start(&g2, &m, s2, n, sec, 1);
    int32_t a0, o0;
    route_node_pos(&m, s2[3].to, &a0, &o0);
    for (int k = 0; k < 3; k++) guide_update(&g2, a0, o0, -1, 50, 1000 + k * 1000);
    guide_state_t s_on = g2.state;
    guide_state_t s_off = GUIDE_ON;
    for (int k = 0; k < 8; k++) s_off = guide_update(&g2, a0 + 1800, o0, -1, 50, 5000 + k * 1000);
    printf("on route: %d (0), then 2 km away for 8 s: %d (2 = off)\n", s_on, s_off);
    char ahead[256];
    guide_update(&g, la, lo, -1, 20, now);
    guide_ahead(&g2, a0, o0, ahead, sizeof ahead, 6);
    printf("ahead: %s (%d chars)\n", ahead, (int)strlen(ahead));
    return (fails || st != GUIDE_ARRIVED || s_on != GUIDE_ON || s_off != GUIDE_OFF) ? 1 : 0;
}
