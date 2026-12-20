#include "keycode.h"

static const uint8_t START[4] = {KC_PREV, KC_NEXT, KC_PREV, KC_NEXT};

static void flush(keycode_t *k, void (*forward)(uint8_t))
{
    for (int i = 0; i < k->nheld; i++) forward(k->held[i]);
    k->nheld = 0;
}

void keycode_idle(keycode_t *k, uint32_t now, void (*forward)(uint8_t))
{
    if (k->nheld > 0 && now - k->last_at > KC_START_GAP_MS) flush(k, forward);
}

kc_result_t keycode_feed(keycode_t *k, uint8_t key, uint32_t at, void (*forward)(uint8_t), uint32_t *code)
{
    kc_result_t cut = KC_NONE;
    if (k->in_code) {
        if (at - k->last_at <= KC_CODE_GAP_MS) {
            k->bits = k->bits << 1 | (key == KC_NEXT);
            k->last_at = at;
            if (++k->nbits < 16) return KC_NONE;
            k->in_code = false;
            *code = k->bits;
            int ones = __builtin_popcount(k->bits >> 2);
            int cmd = k->bits >> 14;
            return ((ones & 3) == (int)(k->bits & 3) && (cmd == 1 || cmd == 2)) ? KC_CODE : KC_BAD;
        }
        k->in_code = false;          // the code stopped: this press starts afresh
        *code = k->nbits;
        cut = KC_CUT;
    }
    keycode_idle(k, at, forward);
    if (key == START[k->nheld]) {
        k->held[k->nheld++] = key;
        k->last_at = at;
        if (k->nheld == 4) {
            k->nheld = 0;
            k->in_code = true;
            k->bits = k->nbits = 0;
        }
        return cut;
    }
    flush(k, forward);
    if (key == START[0]) {
        k->held[k->nheld++] = key;
        k->last_at = at;
    } else forward(key);
    return cut;
}
