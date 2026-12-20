// Guidance: instructions from a route, and progress along it. See guide.h.
#include "guide.h"

#include <math.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#define OFF_MS        4000      // this long beyond the route's corridor: off the route
#define APPROACH_MS   45000     // getting onto the route may take a while (a side street)
#define WINDOW        12        // steps searched ahead of the last position

static int turn_deg(int in, int out)
{
    int d = (out - in + 540) % 360 - 180;   // -180..180, + is right
    return d;
}

static const char *dir_of(int d)
{
    int a = abs(d);
    if (a <= 35) return "STR";
    if (a <= 65) return d > 0 ? "SR" : "SL";
    if (a <= 155) return d > 0 ? "R" : "L";
    return "UTR";
}

static bool same_name(const route_map_t *m, uint32_t e1, uint32_t e2)
{
    int l1, l2;
    const char *a = route_name(m, e1, &l1), *b = route_name(m, e2, &l2);
    return l1 == l2 && !memcmp(a, b, l1);
}

static bool named(const route_map_t *m, uint32_t e)
{
    int l;
    route_name(m, e, &l);
    return l > 0;
}

// a ramp: a link road, or a road named like one (Melbourne's ramps are often
// mapped as motorway named "... Onramp" / "... Out Ramp")
static bool is_ramp(const route_map_t *m, uint32_t e)
{
    if (route_class(m, e) == 3) return true;
    int l;
    const char *n = route_name(m, e, &l);
    for (int i = 0; i + 3 < l; i++)
        if ((n[i] == 'r' || n[i] == 'R') && n[i + 1] == 'a' && n[i + 2] == 'm' && n[i + 3] == 'p') return true;
    return false;
}

static void add(guide_t *g, int step, const char *dir, uint32_t name_edge, bool rb, bool ramp)
{
    guide_man_t *x = &g->man[g->nman++];
    x->step = (uint16_t)step;
    strncpy(x->dir, dir, sizeof x->dir - 1);
    x->dir[sizeof x->dir - 1] = 0;
    x->name_edge = name_edge;
    x->roundabout = rb;
    x->ramp = ramp;
}

static void build_instructions(guide_t *g)
{
    const route_map_t *m = g->m;
    route_step_t *s = g->steps;
    for (int i = 0; i + 1 < g->n; i++) {
        bool la = is_ramp(m, s[i].edge), lb = is_ramp(m, s[i + 1].edge);
        bool ra = route_roundabout(m, s[i].edge), rb = route_roundabout(m, s[i + 1].edge);
        int d = turn_deg(route_bearing_in(m, &s[i]), route_bearing_out(m, &s[i + 1]));
        if (rb && !ra) {                    // into a roundabout: announce the way out
            int j = i + 1;
            while (j < g->n && route_roundabout(m, s[j].edge)) j++;
            if (j >= g->n) j = g->n - 1;
            int d2 = turn_deg(route_bearing_in(m, &s[i]), route_bearing_out(m, &s[j]));
            add(g, i, dir_of(d2), s[j].edge, true, false);
            continue;
        }
        if (ra) continue;                   // on / leaving the roundabout: said already
        if (lb && !la) {                    // onto a ramp: say where it goes
            int j = i + 1;
            while (j < g->n && is_ramp(m, s[j].edge)) j++;
            if (j >= g->n) j = g->n - 1;
            add(g, i, abs(d) <= 35 ? (d >= 0 ? "SR" : "SL") : dir_of(d), s[j].edge, false, true);
            continue;
        }
        if (la && lb) {
            if (abs(d) > 65) add(g, i, dir_of(d), s[i + 1].edge, false, true);   // a sharp split on the ramp
            continue;
        }
        if (la && !lb) {                    // off the ramp: a merge needs nothing, a turn does
            if (abs(d) > 35) add(g, i, dir_of(d), s[i + 1].edge, false, false);
            continue;
        }
        if (rb) continue;
        bool same = same_name(m, s[i].edge, s[i + 1].edge);
        if (same && named(m, s[i].edge)) {
            if (abs(d) > 60) add(g, i, dir_of(d), s[i + 1].edge, false, false);   // turning, same road
            continue;
        }
        if (abs(d) > 35 || (named(m, s[i + 1].edge) && !same)) add(g, i, dir_of(d), s[i + 1].edge, false, false);
    }
    add(g, g->n - 1, "ARR", s[g->n - 1].edge, false, false);
}

bool guide_start(guide_t *g, const route_map_t *m, route_step_t *steps, int n, uint32_t seconds, uint32_t now_ms)
{
    memset(g, 0, sizeof *g);
    if (n <= 0) { free(steps); return false; }
    g->m = m;
    g->steps = steps;
    g->n = n;
    g->seconds = seconds;
    g->end_m = malloc(sizeof(uint32_t) * n);
    g->man = malloc(sizeof(guide_man_t) * (n + 1));
    if (!g->end_m || !g->man) { guide_stop(g); return false; }
    uint32_t t = 0;
    for (int i = 0; i < n; i++) {
        t += route_step_metres(m, &steps[i]);
        g->end_m[i] = t;
    }
    build_instructions(g);
    g->state = GUIDE_APPROACH;
    g->approach_at = now_ms;
    g->approach_best = UINT32_MAX;
    return true;
}

void guide_stop(guide_t *g)
{
    free(g->steps);
    free(g->end_m);
    free(g->man);
    memset(g, 0, sizeof *g);
}

// distance from p to segment a-b (metres, local flat), and the fraction along it
static double seg_dist(int32_t plat, int32_t plon, int32_t alat, int32_t alon, int32_t blat, int32_t blon, double *t)
{
    double k = cos(plat * 1e-5 * M_PI / 180);
    double ax = (alon - plon) * 1.1132 * k, ay = (alat - plat) * 1.1054;
    double bx = (blon - plon) * 1.1132 * k, by = (blat - plat) * 1.1054;
    double dx = bx - ax, dy = by - ay, l2 = dx * dx + dy * dy;
    double u = l2 > 0 ? -(ax * dx + ay * dy) / l2 : 0;
    if (u < 0) u = 0;
    if (u > 1) u = 1;
    *t = u;
    double x = ax + u * dx, y = ay + u * dy;
    return sqrt(x * x + y * y);
}

// how far a road may stray from the straight line between its junctions
static double corridor(const guide_t *g, int i, double chord)
{
    double len = g->end_m[i] - (i ? g->end_m[i - 1] : 0);
    double extra = len > chord ? sqrt(chord * (len - chord) * 0.375) : 0;   // the bow of a bent road
    return 45 + extra;
}

guide_state_t guide_update(guide_t *g, int32_t lat, int32_t lon, int heading, int kmh, uint32_t now_ms)
{
    (void)heading;
    if (!g->steps || g->state == GUIDE_ARRIVED) return g->state;
    int best = -1;
    double best_ratio = 1e9, best_t = 0;
    int hi = g->seg + WINDOW < g->n ? g->seg + WINDOW : g->n;
    for (int i = g->seg; i < hi; i++) {
        int32_t a1, o1, a2, o2;
        route_node_pos(g->m, g->steps[i].from, &a1, &o1);
        route_node_pos(g->m, g->steps[i].to, &a2, &o2);
        double t, d = seg_dist(lat, lon, a1, o1, a2, o2, &t);
        double r = d / corridor(g, i, route_dist_m(a1, o1, a2, o2));
        if (r < best_ratio - 0.05) { best_ratio = r; best = i; best_t = t; }
    }
    if (best >= 0 && best_ratio <= 1) {
        g->seg = best;
        uint32_t start = best ? g->end_m[best - 1] : 0;
        g->at_m = start + (uint32_t)((g->end_m[best] - start) * best_t);
        while (g->next_man < g->nman && g->man[g->next_man].step < best) g->next_man++;
        g->off_since = 0;
        g->state = GUIDE_ON;
        uint32_t left = g->end_m[g->n - 1] - g->at_m;
        if (left < 40 || (best == g->n - 1 && best_t > 0.98)) g->state = GUIDE_ARRIVED;
        if (g->dest_set && route_dist_m(lat, lon, g->dest_lat, g->dest_lon) < 120) g->state = GUIDE_ARRIVED;
        return g->state;
    }
    if (g->state == GUIDE_APPROACH) {   // still getting onto the route
        int32_t a, o;
        route_node_pos(g->m, g->steps[0].from, &a, &o);
        uint32_t d = route_dist_m(lat, lon, a, o);
        if (d < g->approach_best) g->approach_best = d;
        if (now_ms - g->approach_at > APPROACH_MS && d > g->approach_best + 300) g->state = GUIDE_OFF;
        return g->state;
    }
    if (kmh < 8) return g->state;       // standing still: GPS wander
    if (!g->off_since) g->off_since = now_ms ? now_ms : 1;
    if (now_ms - g->off_since > OFF_MS) g->state = GUIDE_OFF;
    return g->state;
}

uint32_t guide_remaining_m(const guide_t *g) { return g->n ? g->end_m[g->n - 1] - g->at_m : 0; }

uint32_t guide_remaining_s(const guide_t *g)
{
    if (!g->n || !g->end_m[g->n - 1]) return 0;
    return (uint32_t)((uint64_t)g->seconds * guide_remaining_m(g) / g->end_m[g->n - 1]);
}

bool guide_turn(const guide_t *g, char *out, int cap)
{
    if (!g->steps) return false;
    if (g->state == GUIDE_APPROACH) {   // head for the route's first road
        int l;
        const char *nm = route_name(g->m, g->steps[0].edge, &l);
        uint32_t d = g->approach_best == UINT32_MAX ? 0 : g->approach_best;
        snprintf(out, cap, "%u,STR,%.*s", (unsigned)d, l > 60 ? 60 : l, nm);
        return true;
    }
    if (g->state == GUIDE_ARRIVED) {
        snprintf(out, cap, "0,ARR,");
        return true;
    }
    if (g->next_man >= g->nman) return false;
    const guide_man_t *x = &g->man[g->next_man];
    uint32_t at = g->end_m[x->step];
    uint32_t d = at > g->at_m ? at - g->at_m : 0;
    int l;
    const char *nm = x->dir[0] == 'A' ? "" : route_name(g->m, x->name_edge, &l);
    if (x->dir[0] == 'A') l = 0;
    char street[80];
    if (x->roundabout) snprintf(street, sizeof street, "roundabout, %.*s", l > 60 ? 60 : l, nm);
    else if (x->ramp) snprintf(street, sizeof street, "ramp to %.*s", l > 60 ? 60 : l, nm);
    else snprintf(street, sizeof street, "%.*s", l > 70 ? 70 : l, nm);
    for (char *c = street; *c; c++) if (*c == '|' || *c == '~') *c = ' ';   // the data string's separators
    snprintf(out, cap, "%u,%s,%s", (unsigned)d, x->dir, street);
    return true;
}

int guide_ahead(const guide_t *g, int32_t lat, int32_t lon, char *out, int cap, int pts)
{
    if (!g->steps || g->state == GUIDE_ARRIVED) return 0;
    int n = snprintf(out, cap, "%.4f,%.4f", lat * 1e-5, lon * 1e-5);
    int k = 1;
    int32_t last_lat = lat, last_lon = lon;
    for (int i = g->seg; i < g->n && k < pts && n < cap - 24; i++) {
        int32_t a, o;
        route_node_pos(g->m, g->steps[i].to, &a, &o);
        if (route_dist_m(last_lat, last_lon, a, o) < 40 && i + 1 < g->n) continue;   // too close to bother
        n += snprintf(out + n, cap - n, ",%.4f,%.4f", a * 1e-5, o * 1e-5);
        last_lat = a;
        last_lon = o;
        k++;
    }
    return k;
}
