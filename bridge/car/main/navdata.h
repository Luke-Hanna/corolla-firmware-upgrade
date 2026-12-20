// What the head unit is told, built from the bridge's GPS and the phone side's state.
//
// Track info sent over AVRCP (see bt.c):
//   title  = the phone's song title
//   artist = the phone's song artist
//   album  = the data string the SOEKUL UI parses (docs/protocols.md):
//              G:<lat>,<lon>[,<heading>] | T:<dist>,<dir>,<street> | M:<0|1>~<title>~<artist>
//            or, every 5th update while the phone page has a route, R:<lat>,<lon>,...
#pragma once
#include <stdbool.h>
#include <stddef.h>

#define META_TITLE_MAX  120   // the three together stay under one 512-byte AVRCP packet,
#define META_ARTIST_MAX 80    // so the head unit never has to ask for continuation frames
#define META_ALBUM_MAX  200

typedef struct {
    char title[META_TITLE_MAX + 1];
    char artist[META_ARTIST_MAX + 1];
    char album[META_ALBUM_MAX + 1];
    bool playing;
    char source[8];           // where the position came from: "gps", "phone" or "-"
} navdata_t;

// Called a few times a second. test_mode: fake song + slowly moving position (bench).
void navdata_build(navdata_t *out, bool test_mode);

// Formats a coordinate in 1e-7 degrees with 5 decimals ("-37.81360"). Exposed for tests.
size_t navdata_fmt_deg(char *out, size_t cap, long e7);
