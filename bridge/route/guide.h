// Turn-by-turn guidance along a route from route_find(): the instructions, and
// where the car is on the route as GPS positions come in. Plain C (host-tested).
#pragma once
#include "route.h"

typedef enum { GUIDE_ON, GUIDE_APPROACH, GUIDE_OFF, GUIDE_ARRIVED } guide_state_t;

typedef struct {
    uint16_t step;          // at the end of this step (its "to" node)
    char dir[4];            // L R SL SR UTR STR ARR (the UI's arrow names)
    uint32_t name_edge;     // the street's name comes from this edge
    bool roundabout, ramp;
} guide_man_t;

typedef struct {
    const route_map_t *m;
    route_step_t *steps;    // owned (malloc)
    uint32_t *end_m;        // metres from the start to the end of each step
    guide_man_t *man;
    int n, nman;
    uint32_t seconds;       // travel time of the whole route
    // progress
    int seg, next_man;
    uint32_t at_m;          // metres from the route's start to the car
    uint32_t off_since, approach_at, approach_best;
    guide_state_t state;
    bool dest_set;          // the place itself: arrived within 120 m of it
    int32_t dest_lat, dest_lon;
} guide_t;

// takes over steps (malloc'd, n of them); false when out of memory
bool guide_start(guide_t *g, const route_map_t *m, route_step_t *steps, int n, uint32_t seconds, uint32_t now_ms);
void guide_stop(guide_t *g);
// a new GPS position; returns the state (GUIDE_OFF: route again from here)
guide_state_t guide_update(guide_t *g, int32_t lat, int32_t lon, int heading, int kmh, uint32_t now_ms);
// "metres,dir,street" for the UI's T: field; false when there is nothing to say
bool guide_turn(const guide_t *g, char *out, int cap);
// "lat,lon,lat,lon,..." (4 decimals) for the route ahead, up to pts points
int guide_ahead(const guide_t *g, int32_t lat, int32_t lon, char *out, int cap, int pts);
uint32_t guide_remaining_m(const guide_t *g);
uint32_t guide_remaining_s(const guide_t *g);
