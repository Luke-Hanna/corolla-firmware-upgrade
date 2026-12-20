// The phone-side board, as seen from the car side: its state (from link messages),
// media keys to it, and the pass-through used to flash it from the PC.
#pragma once
#include <stdbool.h>
#include <stdint.h>

#include "bridge/link.h"

typedef struct {
    bool board;                 // phone-side board heard from in the last 6 s
    bool phone;                 // a phone is connected to it
    bool playing;
    uint32_t rate;              // sample rate the phone sends
    char fw[24];
    char title[LINK_TEXT_MAX + 1], artist[LINK_TEXT_MAX + 1], album[LINK_TEXT_MAX + 1];
    uint32_t album_changed_ms;  // age of the last *change* of the album text
} phone_t;

void phone_start(void);
void phone_get(phone_t *out);
void phone_key(const char *key);            // "PLAY", "PAUSE", "NEXT", "PREV"
void phone_reset(bool download_mode);
void phone_hold_off(void);           // ~gpstest: phone side off until the next restart
// Relays the USB console to the phone side's ROM bootloader until "~~~BRIDGE-END~~~"
// arrives or nothing happens for 2 minutes. Called from the console task.
void phone_flash_bridge(uint32_t baud);
bool phone_bridging(void);
