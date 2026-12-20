// Host test for the link protocol: cc -I../include ../link.c test_link.c && ./a.out
#include <assert.h>
#include <stdio.h>
#include <string.h>
#include "bridge/link.h"

static void clean(const char *in, size_t cap, const char *want)
{
    char out[64];
    link_clean_text(in, out, cap);
    if (strcmp(out, want)) { printf("clean(%s,%zu) = [%s], want [%s]\n", in, cap, out, want); assert(0); }
}

int main(void)
{
    char f[64], p[64];
    assert(link_frame("KEY PLAY", f, sizeof f) == strlen(f));
    assert(f[strlen(f) - 1] == '\n');
    f[strlen(f) - 1] = 0;
    assert(link_parse(f, p, sizeof p) && !strcmp(p, "KEY PLAY"));
    f[3] ^= 1;
    assert(!link_parse(f, p, sizeof p));                 // corrupted byte
    assert(!link_parse("hello world", p, sizeof p));     // log line
    assert(!link_parse("@", p, sizeof p));
    assert(link_frame("x", f, 5) == 0);                  // does not fit

    link_reader_t r = {0};
    const char *wire = "boot\r\n@A*41\n";
    int lines = 0;
    for (const char *c = wire; *c; c++)
        if (link_reader_feed(&r, *c)) {
            lines++;
            if (lines == 1) assert(!strcmp(r.buf, "boot"));
            if (lines == 2) assert(link_parse(r.buf, p, sizeof p) && !strcmp(p, "A"));
        }
    assert(lines == 2);

    clean("  hi\tthere  ", 64, "hi there");
    clean("abcdef", 4, "abc");
    clean("ab\xc3\xa9z", 4, "ab");          // "é" would be cut in half: dropped
    clean("ab\xc3\xa9z", 5, "ab\xc3\xa9");
    clean("\xe6\x97\xa5\xe6\x9c\xac", 6, "\xe6\x97\xa5");  // 2nd kanji cut: dropped whole
    clean("", 8, "");
    printf("link tests passed\n");
    return 0;
}
