// Host test for keycode.c: codes decode, ordinary skips still reach the phone.
#include <stdio.h>
#include <string.h>
#include "keycode.h"

static char fwd[64];
static int nf;
static void forward(uint8_t k) { fwd[nf++] = k == KC_NEXT ? 'N' : 'P'; fwd[nf] = 0; }
static int fails;
#define CHECK(c, what) do { if (!(c)) { printf("FAIL %s\n", what); fails++; } } while (0)

static uint32_t encode(int cmd, int place)
{
    uint32_t v = (uint32_t)cmd << 12 | (uint32_t)place;
    return v << 2 | (__builtin_popcount(v) & 3);
}

// presses from a string of N/P, gap ms apart; returns the last non-NONE result
static kc_result_t press(keycode_t *k, const char *s, uint32_t *t, uint32_t gap, uint32_t *code)
{
    kc_result_t r = KC_NONE;
    for (; *s; s++) {
        kc_result_t x = keycode_feed(k, *s == 'N' ? KC_NEXT : KC_PREV, *t, forward, code);
        if (x != KC_NONE) r = x;
        *t += gap;
    }
    return r;
}

static void code_str(char *out, uint32_t v)
{
    strcpy(out, "PNPN");
    for (int i = 15; i >= 0; i--) out[4 + 15 - i] = (v >> i & 1) ? 'N' : 'P';
    out[20] = 0;
}

int main(void)
{
    keycode_t k = {0};
    uint32_t t = 1000, code = 0;
    char s[32];
    nf = 0;
    code_str(s, encode(1, 2970));
    CHECK(press(&k, s, &t, 320, &code) == KC_CODE && code == encode(1, 2970) && nf == 0, "code for place 2970, nothing to the phone");
    code_str(s, encode(2, 0));
    t += 3000;
    CHECK(press(&k, s, &t, 600, &code) == KC_CODE && (code >> 14) == 2, "stop code at 600 ms gaps");
    code_str(s, encode(1, 5) ^ 1);
    t += 3000;
    CHECK(press(&k, s, &t, 320, &code) == KC_BAD, "bad check refused");
    // ordinary use: NEXT goes at once, a lone PREV once the pattern cannot follow
    nf = 0; t += 3000;
    press(&k, "N", &t, 0, &code);
    CHECK(!strcmp(fwd, "N"), "NEXT at once");
    press(&k, "P", &t, 0, &code);
    CHECK(!strcmp(fwd, "N"), "PREV held");
    keycode_idle(&k, t + 1100, forward);
    CHECK(!strcmp(fwd, "NP"), "PREV handed on after a second");
    // PREV PREV (restart, then back a song): both reach the phone, in order
    nf = 0; t += 3000;
    press(&k, "PP", &t, 300, &code);
    keycode_idle(&k, t + 1100, forward);
    CHECK(!strcmp(fwd, "PP"), "PREV PREV both handed on");
    // PREV NEXT quickly (not a code): both on, in order
    nf = 0; t += 3000;
    press(&k, "PNN", &t, 300, &code);
    keycode_idle(&k, t + 1100, forward);
    CHECK(!strcmp(fwd, "PNN"), "PREV NEXT NEXT handed on in order");
    // a code cut short is dropped, and the next press works again
    nf = 0; t += 3000;
    CHECK(press(&k, "PNPNNNP", &t, 300, &code) == KC_NONE, "half a code");
    t += 5000;
    CHECK(press(&k, "N", &t, 0, &code) == KC_CUT && code == 3 && !strcmp(fwd, "N"), "cut short after 3; NEXT on");
    printf("%s\n", fails ? "keycode checks FAILED" : "all keycode checks passed");
    return fails != 0;
}
