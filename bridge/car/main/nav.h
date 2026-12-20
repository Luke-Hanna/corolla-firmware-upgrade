// Turn-by-turn navigation on the bridge: the route map in the "route" flash
// partition (bridge/route, make route), destinations sent by the head unit as a
// burst of track-skip presses, and guidance into the data string.
//
// Destination code: see bridge/route/keycode.h (command 1 route to a place,
// 2 stop; place = index in the UI's R_PLACES order). A lone PREV reaches the
// phone up to KC_START_GAP_MS late (it could start a code); NEXT goes at once.
#pragma once
#include <stdbool.h>
#include <stddef.h>
#include <stdint.h>

typedef enum {
    NAV_IDLE, NAV_NO_MAP, NAV_WAIT_GPS, NAV_ROUTING, NAV_NO_ROUTE, NAV_APPROACH, NAV_GUIDING, NAV_REROUTING,
    NAV_ARRIVED, NAV_BAD_PLACE,
} nav_state_t;

void nav_start(void);
// a skip from the head unit (BT task): queued, decoded in nav_tick
void nav_key(uint8_t key);
// main loop, often: decode keys (forward ordinary skips), route, guide
void nav_tick(uint32_t now_ms, void (*forward)(uint8_t key));
void nav_request(int cmd, int place);       // 1 route to place, 2 stop (console / decoder)
// data-string fields, "" when none: T: turn, N: status, R: route ahead
void nav_fields(char *turn, size_t tcap, char *status, size_t scap, char *ahead, size_t acap);
void nav_print(void);
void nav_try(int place);                    // bench: route from the CBD, timed
