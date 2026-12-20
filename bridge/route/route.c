// Routing over the contraction-hierarchy image: see route.h for the format.
#include "route.h"

#include <math.h>
#include <stdlib.h>
#include <string.h>

static uint32_t rd32(const uint8_t *p) { return p[0] | p[1] << 8 | p[2] << 16 | (uint32_t)p[3] << 24; }
static uint32_t rd24(const uint8_t *p) { return p[0] | p[1] << 8 | (uint32_t)p[2] << 16; }
static uint16_t rd16(const uint8_t *p) { return p[0] | p[1] << 8; }

bool route_open(route_map_t *m, const uint8_t *img, size_t len)
{
    memset(m, 0, sizeof *m);
    if (len < 96 || memcmp(img, "SRT1", 4) || rd32(img + 4) != 1) return false;
    m->img = img;
    m->places_ver = rd32(img + 8);
    m->nodes = rd32(img + 12);
    m->recs = rd32(img + 16);
    m->edges = rd32(img + 20);
    m->names = rd32(img + 24);
    m->places = rd32(img + 28);
    m->lat0 = (int32_t)rd32(img + 32);
    m->lon0 = (int32_t)rd32(img + 36);
    m->cell = rd32(img + 40);
    m->gw = rd32(img + 44);
    m->gh = rd32(img + 48);
    for (int i = 0; i < 8; i++) m->off[i] = rd32(img + 52 + 4 * i);
    // the last section must end inside the image
    return m->off[7] + 8 * m->places <= len && m->nodes > 0;
}

// ------------------------------------------------------------------ nodes, records
static uint32_t cell_first(const route_map_t *m, uint32_t c) { return rd32(m->img + m->off[0] + 4 * c); }
static uint32_t node_first(const route_map_t *m, uint32_t n) { return rd24(m->img + m->off[1] + 3 * n); }

static uint32_t node_cell(const route_map_t *m, uint32_t n)
{
    uint32_t lo = 0, hi = m->gw * m->gh - 1;    // last cell whose first node <= n
    while (lo < hi) {
        uint32_t mid = (lo + hi + 1) / 2;
        if (cell_first(m, mid) <= n) lo = mid;
        else hi = mid - 1;
    }
    return lo;
}

void route_node_pos(const route_map_t *m, uint32_t n, int32_t *lat, int32_t *lon)
{
    uint32_t c = node_cell(m, n);
    const uint8_t *p = m->img + m->off[2] + 4 * n;
    *lat = m->lat0 + (int32_t)((c / m->gw) * m->cell) + rd16(p);
    *lon = m->lon0 + (int32_t)((c % m->gw) * m->cell) + rd16(p + 2);
}

typedef struct {
    uint32_t other, ref, w;
    bool fwd, bwd, sc, from_low;
} rec_t;

static rec_t rec(const route_map_t *m, uint32_t r)
{
    const uint8_t *p = m->img + m->off[3] + 7 * r;
    uint64_t v = 0;
    for (int i = 6; i >= 0; i--) v = v << 8 | p[i];
    rec_t x = {
        .other = v & 0x1FFFF, .fwd = v >> 17 & 1, .bwd = v >> 18 & 1, .sc = v >> 19 & 1, .from_low = v >> 20 & 1,
        .ref = v >> 21 & 0x1FFFF, .w = v >> 38 & 0x7FFF,
    };
    return x;
}

static uint32_t rec_owner(const route_map_t *m, uint32_t r)
{
    uint32_t lo = 0, hi = m->nodes - 1;     // last node whose first record <= r
    while (lo < hi) {
        uint32_t mid = (lo + hi + 1) / 2;
        if (node_first(m, mid) <= r) lo = mid;
        else hi = mid - 1;
    }
    return lo;
}

// ------------------------------------------------------------------ geometry
uint32_t route_dist_m(int32_t lat1, int32_t lon1, int32_t lat2, int32_t lon2)
{
    double k = cos((lat1 + lat2) * 0.5e-5 * M_PI / 180);
    double dy = (lat2 - lat1) * 1.1054, dx = (lon2 - lon1) * 1.1132 * k;
    return (uint32_t)sqrt(dx * dx + dy * dy);
}

uint32_t route_nearest(const route_map_t *m, int32_t lat, int32_t lon, int heading)
{
    int cy = (int)((lat - m->lat0) / (int32_t)m->cell), cx = (int)((lon - m->lon0) / (int32_t)m->cell);
    // metres per 1e-5 degree, squared terms in float (the ESP32 has no double hardware)
    float ky = 1.1054f, kx = 1.1132f * cosf(lat * 1e-5f * 3.14159265f / 180);
    float hx = 0, hy = 0;
    if (heading >= 0) { hx = sinf(heading * 3.14159265f / 180); hy = cosf(heading * 3.14159265f / 180); }
    uint32_t best = UINT32_MAX;
    float best_score = 1e30f;
    for (int r = 1; r <= 4 && best == UINT32_MAX; r += 3) {       // 3x3 cells, then 9x9
        for (int y = cy - r; y <= cy + r; y++) {
            for (int x = cx - r; x <= cx + r; x++) {
                if (y < 0 || x < 0 || y >= (int)m->gh || x >= (int)m->gw) continue;
                uint32_t c = (uint32_t)y * m->gw + (uint32_t)x;
                int32_t clat = m->lat0 + y * (int32_t)m->cell, clon = m->lon0 + x * (int32_t)m->cell;
                for (uint32_t n = cell_first(m, c); n < cell_first(m, c + 1); n++) {
                    const uint8_t *p = m->img + m->off[2] + 4 * n;     // the cell is known: no search
                    float dy = (clat + rd16(p) - lat) * ky, dx = (clon + rd16(p + 2) - lon) * kx;
                    float s = dx * dx + dy * dy;                       // metres squared
                    if (s >= best_score) continue;
                    if (heading >= 0 && s > 900) {                     // over 30 m and behind us: a detour back
                        float d = sqrtf(s);
                        if ((dx * hx + dy * hy) / d < -0.17f) {        // more than ~100 degrees off
                            d += 500;
                            s = d * d;
                            if (s >= best_score) continue;
                        }
                    }
                    best_score = s;
                    best = n;
                }
            }
        }
    }
    return best == UINT32_MAX ? 0 : best;
}

bool route_place(const route_map_t *m, uint32_t i, int32_t *lat, int32_t *lon)
{
    if (i >= m->places) return false;
    const uint8_t *p = m->img + m->off[7] + 8 * i;
    *lat = (int32_t)rd32(p);
    *lon = (int32_t)rd32(p + 4);
    return true;
}

// ------------------------------------------------------------------ edges
static const uint8_t *edge_p(const route_map_t *m, uint32_t e) { return m->img + m->off[4] + 5 * e; }

const char *route_name(const route_map_t *m, uint32_t e, int *len)
{
    uint32_t id = rd16(edge_p(m, e)) & 0x1FFF;
    const uint8_t *idx = m->img + m->off[5];
    uint32_t a = rd32(idx + 4 * id), b = rd32(idx + 4 * id + 4);
    *len = (int)(b - a);
    return (const char *)m->img + m->off[6] + a;
}

int route_class(const route_map_t *m, uint32_t e) { return rd16(edge_p(m, e)) >> 13 & 3; }
bool route_roundabout(const route_map_t *m, uint32_t e) { return rd16(edge_p(m, e)) >> 15 & 1; }

int route_bearing_out(const route_map_t *m, const route_step_t *s)
{
    const uint8_t *p = edge_p(m, s->edge);
    int b = s->along ? p[2] : (p[3] + 128) & 255;
    return b * 360 / 256;
}

int route_bearing_in(const route_map_t *m, const route_step_t *s)
{
    const uint8_t *p = edge_p(m, s->edge);
    int b = s->along ? p[3] : (p[2] + 128) & 255;
    return b * 360 / 256;
}

uint32_t route_step_metres(const route_map_t *m, const route_step_t *s)
{
    int32_t a1, o1, a2, o2;
    route_node_pos(m, s->from, &a1, &o1);
    route_node_pos(m, s->to, &a2, &o2);
    return route_dist_m(a1, o1, a2, o2) * (64u + edge_p(m, s->edge)[4]) / 64u;
}

// ------------------------------------------------------------------ search
#define SLOTS 1024                  // per direction: searches settle ~300 nodes each
#define HEAP 512                    // Victoria: at most ~440 nodes and ~170 queued per side
int route_peak_heap, route_peak_slots;     // largest search seen (sizing SLOTS / HEAP)
typedef struct { uint32_t node, dist, rec; } slot_t;
typedef struct { uint32_t dist, slot; } hitem_t;
typedef struct {
    slot_t s[SLOTS];
    hitem_t h[HEAP];
    int hn, used;
} side_t;

static int slot_find(side_t *d, uint32_t node, bool add)
{
    uint32_t i = (node * 2654435761u) & (SLOTS - 1);
    for (int k = 0; k < SLOTS; k++, i = (i + 1) & (SLOTS - 1)) {
        if (d->s[i].node == node) return (int)i;
        if (d->s[i].node == UINT32_MAX) {
            if (!add) return -1;
            d->s[i].node = node;
            d->used++;
            if (d->used > route_peak_slots) route_peak_slots = d->used;
            d->s[i].dist = UINT32_MAX;
            d->s[i].rec = UINT32_MAX;
            return (int)i;
        }
    }
    return -2;                       // full
}

static bool heap_push(side_t *d, uint32_t dist, uint32_t slot)
{
    if (d->hn >= HEAP) return false;
    int i = d->hn++;
    if (d->hn > route_peak_heap) route_peak_heap = d->hn;
    while (i > 0 && d->h[(i - 1) / 2].dist > dist) { d->h[i] = d->h[(i - 1) / 2]; i = (i - 1) / 2; }
    d->h[i] = (hitem_t){dist, slot};
    return true;
}

static hitem_t heap_pop(side_t *d)
{
    hitem_t top = d->h[0], last = d->h[--d->hn];
    int i = 0;
    for (;;) {
        int c = 2 * i + 1;
        if (c >= d->hn) break;
        if (c + 1 < d->hn && d->h[c + 1].dist < d->h[c].dist) c++;
        if (d->h[c].dist >= last.dist) break;
        d->h[i] = d->h[c];
        i = c;
    }
    if (d->hn > 0) d->h[i] = last;
    return top;
}

// upward Dijkstra; fwd: arcs low->high (from the start), else high->low reversed (to the target)
static bool search(const route_map_t *m, side_t *d, uint32_t start, bool fwd)
{
    memset(d->s, 0xFF, sizeof d->s);
    d->hn = 0;
    d->used = 0;
    int i = slot_find(d, start, true);
    d->s[i].dist = 0;
    heap_push(d, 0, (uint32_t)i);
    while (d->hn > 0) {
        hitem_t t = heap_pop(d);
        slot_t *a = &d->s[t.slot];
        if (t.dist > a->dist) continue;
        uint32_t r0 = node_first(m, a->node), r1 = node_first(m, a->node + 1);
        for (uint32_t r = r0; r < r1; r++) {
            rec_t x = rec(m, r);
            if (fwd ? !x.fwd : !x.bwd) continue;
            uint32_t nd = t.dist + x.w;
            int j = slot_find(d, x.other, true);
            if (j < 0) return false;
            if (nd < d->s[j].dist) {
                d->s[j].dist = nd;
                d->s[j].rec = r;
                if (!heap_push(d, nd, (uint32_t)j)) return false;
            }
        }
    }
    return true;
}

// the record at node x for the arc other->x (into x from above) or x->other
static bool rec_at(const route_map_t *m, uint32_t x, uint32_t other, bool into_x, uint32_t *out, rec_t *xr)
{
    uint32_t best = UINT32_MAX, bw = UINT32_MAX;
    for (uint32_t r = node_first(m, x); r < node_first(m, x + 1); r++) {
        rec_t t = rec(m, r);
        if (t.other == other && (into_x ? t.bwd : t.fwd) && t.w < bw) { best = r; bw = t.w; *xr = t; }
    }
    *out = best;
    return best != UINT32_MAX;
}

// expand one arc (record r at its low end, driven low->high or high->low) into steps
static int unpack(const route_map_t *m, uint32_t r, bool up, route_step_t *steps, int n, int max)
{
    struct { uint32_t r; bool up; } st[64];
    int sp = 0;
    st[sp].r = r; st[sp].up = up; sp++;
    while (sp > 0) {
        sp--;
        uint32_t cr = st[sp].r;
        bool cup = st[sp].up;
        rec_t x = rec(m, cr);
        uint32_t low = rec_owner(m, cr), high = x.other;
        uint32_t a = cup ? low : high, b = cup ? high : low;
        if (!x.sc) {
            if (n >= max) return -1;
            steps[n++] = (route_step_t){a, b, x.ref, cup ? x.from_low : !x.from_low};
            continue;
        }
        uint32_t mid = x.ref, r1, r2;
        rec_t t1, t2;
        // a->mid is stored at mid, into it from a (higher); mid->b at mid, out to b
        if (!rec_at(m, mid, a, true, &r1, &t1) || !rec_at(m, mid, b, false, &r2, &t2) || sp + 2 > 64) return -1;
        st[sp].r = r2; st[sp].up = true; sp++;      // pushed first: expanded last
        st[sp].r = r1; st[sp].up = false; sp++;
    }
    return n;
}

int route_find(const route_map_t *m, uint32_t from, uint32_t to, route_step_t *steps, int max, uint32_t *seconds)
{
    if (from == to) { *seconds = 0; return 0; }
    side_t *f = malloc(sizeof *f), *b = malloc(sizeof *b);
    int n = -1;
    if (!f || !b) goto out;
    if (!search(m, f, from, true) || !search(m, b, to, false)) goto out;
    uint32_t best = UINT32_MAX, meet = UINT32_MAX;
    for (int i = 0; i < SLOTS; i++) {
        if (f->s[i].node == UINT32_MAX || f->s[i].dist == UINT32_MAX) continue;
        int j = slot_find(b, f->s[i].node, false);
        if (j >= 0 && b->s[j].dist != UINT32_MAX && f->s[i].dist + b->s[j].dist < best) {
            best = f->s[i].dist + b->s[j].dist;
            meet = f->s[i].node;
        }
    }
    n = 0;
    if (meet == UINT32_MAX) goto out;
    *seconds = best * 2;
    // forward chain: meet back to from (arcs driven up), reversed into driving order
    uint32_t chain[256];
    int c = 0;
    for (uint32_t node = meet; node != from;) {
        int i = slot_find(f, node, false);
        if (i < 0 || c >= 256) { n = -1; goto out; }
        chain[c++] = f->s[i].rec;
        node = rec_owner(m, f->s[i].rec);
    }
    while (c > 0) {
        n = unpack(m, chain[--c], true, steps, n, max);
        if (n < 0) goto out;
    }
    // backward chain: meet down to the target (arcs driven high->low)
    for (uint32_t node = meet; node != to;) {
        int i = slot_find(b, node, false);
        if (i < 0) { n = -1; goto out; }
        uint32_t r = b->s[i].rec;
        n = unpack(m, r, false, steps, n, max);
        if (n < 0) goto out;
        node = rec_owner(m, r);
    }
out:
    free(f);
    free(b);
    return n;
}
