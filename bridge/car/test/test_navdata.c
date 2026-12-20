// Host test for navdata.c: what the head unit's album says for given phone / GPS input.
// Run with `make test-bridge` from the repository root.
#include <stdio.h>
#include <string.h>

#include "gps.h"
#include "navdata.h"
#include "phone.h"

// ---- stubs -------------------------------------------------------------------------
static int64_t s_now_us;
static phone_t s_phone;
static uint32_t s_album_at;          // ms; 0 = never
static gps_fix_t s_fix;
static bool s_have_fix;

int64_t esp_timer_get_time(void) { return s_now_us; }
void phone_get(phone_t *out)
{
    *out = s_phone;
    uint32_t t = (uint32_t)(s_now_us / 1000);
    out->album_changed_ms = s_album_at ? t - s_album_at : UINT32_MAX;
}
bool gps_get(gps_fix_t *out) { *out = s_fix; return s_have_fix; }
// nav.c stand-in: what the route would add
static char s_nturn[96], s_nstat[48], s_nahead[128];
void nav_fields(char *turn, size_t tc, char *st, size_t sc, char *ah, size_t ac)
{
    snprintf(turn, tc, "%s", s_nturn);
    snprintf(st, sc, "%s", s_nstat);
    snprintf(ah, ac, "%s", s_nahead);
}

static void at_ms(uint32_t ms) { s_now_us = (int64_t)ms * 1000; }
static void album(const char *a) { strcpy(s_phone.album, a); s_album_at = (uint32_t)(s_now_us / 1000); }

// ---- checks --------------------------------------------------------------------------
static int fails;
#define CHECK(cond, what) do { if (cond) printf("ok   %s\n", what); else { printf("FAIL %s\n", what); fails++; } } while (0)

static navdata_t build(void) { navdata_t d; navdata_build(&d, false); return d; }

int main(void)
{
    char buf[32];
    navdata_fmt_deg(buf, sizeof buf, -378136049L);
    CHECK(!strcmp(buf, "-37.81360"), "degrees: 5 decimals, rounded, sign");
    navdata_fmt_deg(buf, sizeof buf, 1449631000L);
    CHECK(!strcmp(buf, "144.96310"), "degrees: positive");
    navdata_fmt_deg(buf, sizeof buf, -5L);
    CHECK(!strcmp(buf, "-0.00000"), "degrees: tiny negative keeps no garbage");

    s_phone.board = s_phone.phone = true;
    s_phone.playing = true;
    strcpy(s_phone.title, "Song");
    strcpy(s_phone.artist, "SOEKUL NAV");

    // nothing from the page, no fix: only the music field
    at_ms(1000);
    navdata_t d = build();
    CHECK(!strcmp(d.album, "G:|M:1~Song~"), "no position: empty G: plus music");
    CHECK(d.artist[0] == 0, "the page's placeholder artist is not shown");

    // the page sends a position and a turn
    at_ms(2000);
    album("G:-37.81000,144.96000,90|T:250,L,Main St");
    d = build();
    CHECK(!strcmp(d.album, "G:-37.81000,144.96000,90|T:250,L,Main St|M:1~Song~"), "page position and turn pass through");
    CHECK(!strcmp(d.source, "phone"), "source phone");

    // then a route message: position and turn must stay
    at_ms(4000);
    album("R:-37.81000,144.96000,-37.81100,144.96100");
    int routes = 0, kept = 0;
    for (int i = 0; i < 10; i++) {
        at_ms(4000 + 200 * i);
        d = build();
        if (!strncmp(d.album, "R:", 2)) routes++;
        else if (strstr(d.album, "G:-37.81000,144.96000,90|T:250,L,Main St")) kept++;
    }
    CHECK(routes == 2 && kept == 8, "route every 5th message; the turn survives between");

    // a G: without a turn clears it
    at_ms(6000);
    album("G:-37.81010,144.96010,90");
    d = build();
    CHECK(!strcmp(d.album, "G:-37.81010,144.96010,90|M:1~Song~"), "G: without T: clears the turn");

    // the page goes quiet: the position expires after 8 s
    at_ms(6000 + 7900);
    d = build();
    CHECK(strstr(d.album, "G:-37.81010") != NULL, "page position kept for 8 s");
    at_ms(6000 + 8100);
    d = build();
    CHECK(!strncmp(d.album, "G:|", 3), "page position dropped after 8 s");

    // own GPS wins over the page; heading only when moving
    at_ms(20000);
    album("G:-1.00000,1.00000|T:100,R,Other St");
    s_have_fix = true;
    s_fix = (gps_fix_t){.fix_type = 3, .ok = true, .sats = 9, .lat = -378136049L, .lon = 1449631000L,
                        .speed_mm_s = 500, .heading_e5 = 9000000, .age_ms = 100};
    d = build();
    CHECK(!strncmp(d.album, "G:-37.81360,144.96310|S:1|T:100,R,Other St", 42), "own GPS position, speed, no heading when slow");
    CHECK(!strcmp(d.source, "gps"), "source gps");
    s_fix.speed_mm_s = 5000;
    d = build();
    CHECK(!strncmp(d.album, "G:-37.81360,144.96310,90|S:18|", 30), "heading and speed (km/h) when moving");

    // separators in song text never break the string
    strcpy(s_phone.title, "A|B~C");
    strcpy(s_phone.artist, "D~E");
    d = build();
    CHECK(strstr(d.album, "|M:1~A B C~D E") != NULL, "| and ~ stripped from the music field");
    CHECK(strlen(d.album) <= META_ALBUM_MAX, "album within its cap");

    // the bridge's route: its turn wins, then N: and R: while they fit, the song last
    strcpy(s_phone.title, "Song");
    strcpy(s_phone.artist, "Band");
    strcpy(s_nturn, "4333,SL,ramp to Western Ring Road");
    strcpy(s_nstat, "6,1234,52889,113000,4680");
    strcpy(s_nahead, "-37.8163,144.9640,-37.8169,144.9617,-37.8174,144.9619,-37.8186,144.9625,-37.8189,144.9626");
    d = build();
    CHECK(strstr(d.album, "|T:4333,SL,ramp to Western Ring Road|N:6,1234,52889,113000,4680|R:-37.8163") != NULL,
          "route turn, status and road ahead in the data string");
    CHECK(strlen(d.album) <= META_ALBUM_MAX, "still within the album cap");
    CHECK(!strstr(d.album, "|T:100,R,Other St"), "the phone page's turn gives way to the route");
    strcpy(s_nahead, "");
    d = build();
    CHECK(strstr(d.album, "|M:") != NULL, "the song back when there is room");
    s_nturn[0] = s_nstat[0] = 0;

    printf(fails ? "%d FAILED\n" : "all navdata checks passed\n", fails);
    return fails != 0;
}
