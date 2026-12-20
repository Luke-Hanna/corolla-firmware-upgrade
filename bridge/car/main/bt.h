// Bluetooth to the head unit: A2DP source (the music) and AVRCP target (the head unit's
// buttons, and track info for its screen).
#pragma once
#include <stdbool.h>
#include <stdint.h>

#include "config.h"
#include "navdata.h"

// AVRCP button from the head unit (pressed only; releases are not reported)
typedef void (*bt_key_fn)(uint8_t key);

typedef struct {
    bool car;                 // A2DP connected to the head unit
    bool rc;                  // AVRCP control link up (track info travels here)
    bool streaming;           // audio stream started
    bool pinned;
    uint8_t car_addr[6];
    bool searching;           // no car pinned yet: looking for one
    bool notify_ok;           // notification capabilities accepted by the stack
    bool track_waiting;       // head unit is registered for track-changed
    uint32_t queries, registrations, changes, keys;
    uint8_t car_volume;       // AVRCP absolute volume the head unit last set
} bt_status_t;

void bt_start(const config_t *cfg, bt_key_fn on_key);
void bt_set_meta(const navdata_t *meta);   // new track info; notifies the head unit if it changed
void bt_tick(void);                        // call every ~20 ms from the main loop
void bt_status(bt_status_t *out);
void bt_hold(bool hold);                   // stop connecting/searching (phone-side flashing)
void bt_set_connectable(bool on);          // bench tests: let a PC connect to us
void bt_start_stream(void);                // e.g. after the head unit pressed PLAY
