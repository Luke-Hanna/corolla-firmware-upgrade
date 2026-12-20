// The board-to-board line protocol.
//
// A message is one line: "@<payload>*<XX>\n", where XX is the hex XOR of the payload
// bytes. Anything else on the wire (ROM boot text, ESP-IDF logs) is not a message,
// so the phone side keeps logging on the same UART and the car side forwards those
// lines to USB unchanged.
//
// phone -> car
//   HELLO <firmware version>             after boot
//   STATE <phone 0|1> <play stopped|playing|paused> <rate>
//                                        on change and every 2 s
//   TITLE <text>   ARTIST <text>   ALBUM <text>
//                                        on change and every 10 s
//   OK <command>   ERR <reason>
//
// car -> phone
//   KEY PLAY | KEY PAUSE | KEY NEXT | KEY PREV
//   STATE?                               ask for STATE/TITLE/ARTIST/ALBUM now
//
// Text fields are UTF-8 with tabs and control characters replaced by spaces.
#pragma once
#include <stdbool.h>
#include <stddef.h>

#define LINK_LINE_MAX 300     // longest line kept; longer ones are cut (and fail the checksum)
#define LINK_TEXT_MAX 240     // longest text field

// Writes the framed message (with "\n") into out. Returns its length, 0 if it did not fit.
size_t link_frame(const char *payload, char *out, size_t cap);

// True if line (without "\n") is a valid message; its payload is copied to out.
bool link_parse(const char *line, char *out, size_t cap);

// Collects bytes into lines: strips "\r", drops other control bytes, caps the length.
typedef struct {
    char buf[LINK_LINE_MAX + 1];
    size_t len;
} link_reader_t;

// Returns true when c completed a line; the line is in r->buf until the next call.
bool link_reader_feed(link_reader_t *r, char c);

// Copies text into out (cap bytes incl. NUL): control characters become spaces,
// leading/trailing spaces are dropped, and a cut never splits a UTF-8 character.
void link_clean_text(const char *text, char *out, size_t cap);
