// Host test: route.bin + cases (from to weight-in-2s-units, from ch.py --cases).
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <time.h>
#include "route.h"

int main(int argc, char **argv)
{
    if (argc < 3) { fprintf(stderr, "usage: test_route route.bin cases.txt\n"); return 2; }
    FILE *f = fopen(argv[1], "rb");
    if (!f) return 2;
    fseek(f, 0, SEEK_END);
    long len = ftell(f);
    fseek(f, 0, SEEK_SET);
    uint8_t *img = malloc(len);
    if (fread(img, 1, len, f) != (size_t)len) return 2;
    fclose(f);
    route_map_t m;
    if (!route_open(&m, img, len)) { printf("FAIL open\n"); return 1; }
    printf("map: %u nodes, %u records, %u places\n", m.nodes, m.recs, m.places);
    FILE *c = fopen(argv[2], "r");
    unsigned a, b;
    long want;
    int bad = 0, total = 0, maxsteps = 0;
    static route_step_t steps[4096];
    clock_t t0 = clock();
    while (fscanf(c, "%u %u %ld", &a, &b, &want) == 3) {
        uint32_t sec = 0;
        int n = route_find(&m, a, b, steps, 4096, &sec);
        total++;
        bool ok;
        if (want < 0) ok = n == 0;
        else if (a == b) ok = n == 0;
        else {
            ok = n > 0 && sec == (uint32_t)want * 2 && steps[0].from == a && steps[n - 1].to == b;
            for (int i = 1; ok && i < n; i++) ok = steps[i].from == steps[i - 1].to;
            for (int i = 0; ok && i < n; i++) ok = steps[i].edge < m.edges;
        }
        if (n > maxsteps) maxsteps = n;
        if (!ok) { bad++; if (bad < 5) printf("FAIL %u -> %u: n %d, %u s, want %ld\n", a, b, n, sec, want * 2); }
    }
    extern int route_peak_heap, route_peak_slots;
    printf("peak per side: %d heap items, %d nodes reached\n", route_peak_heap, route_peak_slots);
    printf("%d / %d trips wrong; longest %d steps; %.2f ms per trip\n", bad, total, maxsteps,
           (clock() - t0) * 1000.0 / CLOCKS_PER_SEC / total);
    // a real trip: from near the CBD to place 1 (Ballarat), with names
    uint32_t s0 = route_nearest(&m, -3781360, 14496310, -1);
    int32_t la, lo;
    route_place(&m, 1, &la, &lo);
    uint32_t t = route_nearest(&m, la, lo, -1);
    uint32_t sec;
    int n = route_find(&m, s0, t, steps, 4096, &sec);
    uint32_t metres = 0;
    for (int i = 0; i < n; i++) metres += route_step_metres(&m, &steps[i]);
    printf("CBD -> place 1: %d steps, %u km, %u min\n", n, metres / 1000, sec / 60);
    const char *last = "";
    int lastlen = 0;
    for (int i = 0; i < n; i++) {
        int l;
        const char *nm = route_name(&m, steps[i].edge, &l);
        if (l != lastlen || strncmp(nm, last, l)) { printf("  %.*s\n", l, nm); last = nm; lastlen = l; }
    }
    return bad ? 1 : 0;
}
