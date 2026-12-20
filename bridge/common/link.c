#include "bridge/link.h"

#include <stdio.h>
#include <stdlib.h>
#include <string.h>

static unsigned char xor_of(const char *s, size_t n)
{
    unsigned char x = 0;
    for (size_t i = 0; i < n; i++) x ^= (unsigned char)s[i];
    return x;
}

size_t link_frame(const char *payload, char *out, size_t cap)
{
    size_t n = strlen(payload);
    if (n + 6 > cap) return 0;  // "@" payload "*XX\n" NUL
    int w = snprintf(out, cap, "@%s*%02X\n", payload, xor_of(payload, n));
    return (w > 0 && (size_t)w < cap) ? (size_t)w : 0;
}

bool link_parse(const char *line, char *out, size_t cap)
{
    size_t n = strlen(line);
    if (n < 4 || line[0] != '@' || line[n - 3] != '*') return false;
    size_t plen = n - 4;
    char hex[3] = {line[n - 2], line[n - 1], 0};
    char *end;
    unsigned long want = strtoul(hex, &end, 16);
    if (*end || want != xor_of(line + 1, plen) || plen + 1 > cap) return false;
    memcpy(out, line + 1, plen);
    out[plen] = 0;
    return true;
}

bool link_reader_feed(link_reader_t *r, char c)
{
    if (c == '\n') {
        r->buf[r->len] = 0;
        r->len = 0;
        return true;
    }
    if ((unsigned char)c < 32) return false;  // \r and other control bytes
    if (r->len < LINK_LINE_MAX) r->buf[r->len++] = c;
    return false;
}

void link_clean_text(const char *text, char *out, size_t cap)
{
    if (cap == 0) return;
    while (*text && ((unsigned char)*text <= ' ')) text++;   // leading blanks and control bytes
    size_t n = 0;
    for (; text[n] && n < cap - 1; n++)
        out[n] = (unsigned char)text[n] < 32 ? ' ' : text[n];
    // Cut short? text[n] is the first byte left out. If it continues a UTF-8
    // character, back up to that character's lead byte so it is left out whole.
    if (text[n])
        while (n > 0 && ((unsigned char)text[n] & 0xC0) == 0x80) n--;
    while (n > 0 && out[n - 1] == ' ') n--;
    out[n] = 0;
}
