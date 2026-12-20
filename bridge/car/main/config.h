// Settings kept in NVS (namespace "bridge"; the same keys as the first firmware, so a
// pinned car survives the update).
#pragma once
#include <stdbool.h>
#include <stdint.h>

#define DEFAULT_NAME "SOEKUL BRIDGE"
#define DEFAULT_PIN  "0000"

typedef struct {
    bool have_car;
    uint8_t car[6];        // the head unit's Bluetooth address; only this device is used
    char pin[17];          // legacy pairing PIN (if the head unit has no Secure Simple Pairing)
    char name[33];         // our Bluetooth name, shown in the head unit's device list
} config_t;

void config_load(config_t *c);
void config_set_car(const uint8_t addr[6]);
void config_forget_car(void);
void config_set_pin(const char *pin);
void config_set_name(const char *name);

// AVRCP version our target record advertises (0x0103 ...; 0 = the stack's own, 1.6).
// 1.3 by default: the first car test with 1.6 got no metadata request at all.
#define DEFAULT_AVRCP 0x0103
uint16_t config_avrcp(void);

// Seconds to leave the head unit to open AVRCP before we do (stock stack: 3.5).
// A car kit that opens it itself reads our SDP record first; when we opened
// it after 3.5 s the head unit never asked for track info.
#define DEFAULT_RCWAIT 20
uint8_t config_rcwait(void);
void config_set_rcwait(uint8_t seconds);
void config_set_avrcp(uint16_t version);

// small blobs for other modules (avlog)
bool config_get_blob(const char *key, void *buf, size_t len);
void config_set_blob(const char *key, const void *buf, size_t len);
void config_erase(const char *key);
