// AVRCP flight recorder: what the head unit did over Bluetooth, kept in NVS across
// power-off so it can be read at the desk after a drive (console: ~avlog).
//
// Two records: this power-on session, and the last earlier session that saw the car.
#pragma once
#include <stdint.h>

typedef enum {
    AV_BOOT = 1,    // d = boot number
    AV_A2DP,        // a = connected
    AV_RC,          // a = AVRCP control link connected
    AV_FEATURES,    // a/b = controller feature flags (lo/hi), d = feature mask
    AV_PDU,         // first message of each kind: a = ctype, b = PDU, c = first arg, d = company
    AV_REGISTER,    // a = event id the head unit registered for
    AV_QUERY,       // a = n-th track info query answered
    AV_CHANGED,     // a = n-th track-changed notification sent
    AV_KEY,         // a = AVRCP button code
    AV_STREAM,      // a = audio stream started (1) / suspended (0)
    AV_RC_INIT,     // we opened AVRCP ourselves; d = ms we waited for the head unit to
    AV_ATTR,        // first request for a track-info attribute: a = id, b = bytes answered (capped)
    AV_AUDIO,       // a 30 s window with audio trouble: a = underruns, b = overflows (capped
                    // at 255), c = bit 0 phone-side input missing, bits 1-7 jumps (cuts),
                    // d = encoder stalls > 60 ms << 16 | longest stall so far (ms)
    AV_NAV,         // navigation: a = 1 route / 2 stop (code from the unit, d = place), 0xEE bad
                    // check, 0xEF code cut short; 0x40 route made (b = ms capped, d = steps);
                    // 0x80 | state (nav.h nav_state_t), d = place
} av_kind_t;

void avlog_boot(void);                                       // call once after NVS is up
void avlog_add(av_kind_t kind, uint8_t a, uint8_t b, uint8_t c, uint32_t d);

typedef enum { AVM_DATA, AVM_SENT, AVM_BLOCKED, AVM_ANSWERED } av_meta_t;
// track-info timing summary (ms: for AVM_ANSWERED, CHANGED -> GetElementAttributes)
void avlog_meta(av_meta_t what, uint32_t ms);
void avlog_pdu(uint8_t ctype, uint32_t company, uint8_t pdu, uint8_t arg);  // every vendor message
void avlog_save(void);                                       // call from the main loop
void avlog_print(void);
void avlog_clear(void);
