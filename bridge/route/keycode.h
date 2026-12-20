// Destination codes in track-skip presses (docs/protocols.md): PREV NEXT PREV NEXT,
// each within KC_START_GAP_MS, then 16 presses (PREV 0, NEXT 1, most significant
// first): 2-bit command, 12-bit place, 2-bit check = number of 1s in the 14 bits
// before it, mod 4. Presses that turn out not to be a code are handed on.
#pragma once
#include <stdbool.h>
#include <stdint.h>

#define KC_NEXT 0x4B
#define KC_PREV 0x4C
#define KC_START_GAP_MS 1000
#define KC_CODE_GAP_MS  2000

typedef struct {
    uint8_t held[4];
    int nheld;
    bool in_code;
    uint32_t bits, nbits, last_at;
} keycode_t;

typedef enum { KC_NONE, KC_CODE, KC_BAD, KC_CUT } kc_result_t;

// one press at time `at` (ms); *code gets the 16 bits on KC_CODE / KC_BAD (KC_CUT: presses so far)
kc_result_t keycode_feed(keycode_t *k, uint8_t key, uint32_t at, void (*forward)(uint8_t), uint32_t *code);
// call often: hands held presses on once no pattern can follow
void keycode_idle(keycode_t *k, uint32_t now, void (*forward)(uint8_t));
