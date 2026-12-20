// Turn-by-turn routing over the image from bridge/route/ch.py (a contraction
// hierarchy of Victoria's roads down to tertiary). Plain C: the bridge maps the
// "route" flash partition and passes it in; the host test reads a file.
//
// Image (little endian, sections 4-byte aligned):
//   header (96 bytes): "SRT1", version 1, places_ver, nodes, records, edges, names,
//     places, lat0, lon0 (1e-5 deg, grid origin), cell (1e-5 deg), gw, gh, then the
//     offsets of the 8 sections below
//   cells      u32[gw*gh+1]  first node of each grid cell (nodes are sorted by cell)
//   node index u24[nodes+1]  first record of each node
//   node pos   u16 dlat, u16 dlon per node, 1e-5 deg from its cell's corner
//   records    7 bytes each, stored at the lower-ranked end of an arc:
//              bits 0-16 other node, 17 fwd (low->high), 18 bwd (high->low),
//              19 shortcut, 20 the edge runs low->high, 21-37 edge index or the
//              shortcut's middle node, 38-52 weight (2-second units)
//   edges      5 bytes: u16 name | flags << 13 (bits 0-1 class 0 motorway/trunk,
//              1 primary, 2 secondary/tertiary, 3 a link / ramp; bit 2 roundabout), u8 bearing at
//              the start, u8 bearing at the end (256 = full circle, along the
//              edge's own direction), u8 stretch (length = straight * (64+s)/64)
//   name index u32[names+1], then the UTF-8 names
//   places     i32 lat, i32 lon (1e-5 deg), in the UI's R_PLACES order
#pragma once
#include <stdbool.h>
#include <stddef.h>
#include <stdint.h>

typedef struct {
    const uint8_t *img;
    uint32_t nodes, recs, edges, names, places, places_ver;
    int32_t lat0, lon0;
    uint32_t cell, gw, gh;
    uint32_t off[8];
} route_map_t;

// one road segment of a route, in driving order
typedef struct {
    uint32_t from, to;      // nodes
    uint32_t edge;
    bool along;             // driven in the edge's own direction
} route_step_t;

bool route_open(route_map_t *m, const uint8_t *img, size_t len);
void route_node_pos(const route_map_t *m, uint32_t node, int32_t *lat, int32_t *lon);
// nearest node to a position; heading in degrees (or <0): prefers nodes ahead
uint32_t route_nearest(const route_map_t *m, int32_t lat, int32_t lon, int heading);
bool route_place(const route_map_t *m, uint32_t i, int32_t *lat, int32_t *lon);
// shortest route; fills steps (up to max), returns the count, 0 when there is none,
// -1 when the search ran out of room. *seconds gets the travel time.
int route_find(const route_map_t *m, uint32_t from, uint32_t to, route_step_t *steps, int max, uint32_t *seconds);
// a step's details
const char *route_name(const route_map_t *m, uint32_t edge, int *len);
int route_class(const route_map_t *m, uint32_t edge);         // 0..2, 3 = link / ramp
bool route_roundabout(const route_map_t *m, uint32_t edge);
int route_bearing_out(const route_map_t *m, const route_step_t *s);   // degrees, leaving s->from
int route_bearing_in(const route_map_t *m, const route_step_t *s);    // degrees, arriving at s->to
uint32_t route_step_metres(const route_map_t *m, const route_step_t *s);
uint32_t route_dist_m(int32_t lat1, int32_t lon1, int32_t lat2, int32_t lon2);
