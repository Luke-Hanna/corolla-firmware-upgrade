#include "avlog.h"

#include <inttypes.h>
#include <stdbool.h>
#include <stdio.h>
#include <string.h>

#include "config.h"
#include "esp_timer.h"
#include "freertos/FreeRTOS.h"

#define MAGIC  0x33415641u    // "AVA3" (meta summary added); older records are ignored
#define EVENTS 48
#define KINDS  12

typedef struct {
    uint32_t ms;
    uint8_t kind, a, b, c;
    uint32_t d;
} entry_t;

typedef struct {
    uint32_t magic, boot;
    uint16_t n, dropped;
    uint8_t saw_car, pad[3];
    entry_t e[EVENTS];
    struct { uint8_t ctype, pdu; uint16_t count; } kinds[KINDS];
    // track info: how fast does a change reach the head unit?
    uint32_t until_ms;          // session seen until (last save)
    uint16_t data_changes;      // the data string changed
    uint16_t sent;              // TRACK_CHANGED sent
    uint16_t answered;          // ...and the head unit then read the track info
    uint16_t delay[5];          // CHANGED -> read: <0.5 s, <1 s, <2 s, <5 s, more
    uint16_t delay_max_ms;
    uint16_t blocked;           // a change waited because the unit had not re-registered
} log_t;

static log_t s_log;
static bool s_dirty;
static portMUX_TYPE s_mux = portMUX_INITIALIZER_UNLOCKED;

static uint32_t now_ms(void) { return (uint32_t)(esp_timer_get_time() / 1000); }

void avlog_add(av_kind_t kind, uint8_t a, uint8_t b, uint8_t c, uint32_t d)
{
    portENTER_CRITICAL_SAFE(&s_mux);
    if (s_log.n < EVENTS) s_log.e[s_log.n++] = (entry_t){now_ms(), kind, a, b, c, d};
    else s_log.dropped++;
    if (kind == AV_A2DP && a) s_log.saw_car = 1;
    s_dirty = true;
    portEXIT_CRITICAL_SAFE(&s_mux);
}

void avlog_pdu(uint8_t ctype, uint32_t company, uint8_t pdu, uint8_t arg)
{
    bool first = false;
    portENTER_CRITICAL_SAFE(&s_mux);
    int i = 0;
    while (i < KINDS && s_log.kinds[i].count && !(s_log.kinds[i].ctype == ctype && s_log.kinds[i].pdu == pdu)) i++;
    if (i < KINDS) {
        first = s_log.kinds[i].count == 0;
        s_log.kinds[i].ctype = ctype;
        s_log.kinds[i].pdu = pdu;
        if (s_log.kinds[i].count < 0xFFFF) s_log.kinds[i].count++;
    }
    s_dirty = true;
    portEXIT_CRITICAL_SAFE(&s_mux);
    if (first) avlog_add(AV_PDU, ctype, pdu, arg, company);
}

static void inc16(uint16_t *v) { if (*v < 0xFFFF) (*v)++; }

void avlog_meta(av_meta_t what, uint32_t ms)
{
    portENTER_CRITICAL_SAFE(&s_mux);
    switch (what) {
    case AVM_DATA:    inc16(&s_log.data_changes); break;
    case AVM_SENT:    inc16(&s_log.sent); break;
    case AVM_BLOCKED: inc16(&s_log.blocked); break;
    case AVM_ANSWERED:
        inc16(&s_log.answered);
        inc16(&s_log.delay[ms < 500 ? 0 : ms < 1000 ? 1 : ms < 2000 ? 2 : ms < 5000 ? 3 : 4]);
        if (ms > s_log.delay_max_ms) s_log.delay_max_ms = ms > 0xFFFF ? 0xFFFF : ms;
        break;
    }
    s_dirty = true;
    portEXIT_CRITICAL_SAFE(&s_mux);
}

void avlog_boot(void)
{
    static log_t old;   // static: too big for the stack
    bool had = config_get_blob("avlog", &old, sizeof old) && old.magic == MAGIC;
    if (had && old.saw_car) config_set_blob("avprev", &old, sizeof old);
    memset(&s_log, 0, sizeof s_log);
    s_log.magic = MAGIC;
    s_log.boot = had ? old.boot + 1 : 1;
    avlog_add(AV_BOOT, 0, 0, 0, s_log.boot);
}

// Few flash writes: new events after 5 s, counter-only changes every 2 minutes.
void avlog_save(void)
{
    static uint32_t last_at;
    static uint16_t last_n;
    static log_t copy;
    uint32_t t = now_ms();
    if (!s_dirty) return;
    bool events = s_log.n != last_n;
    if (!(events && t - last_at >= 5000) && t - last_at < 120000) return;
    portENTER_CRITICAL(&s_mux);
    s_log.until_ms = t;
    copy = s_log;
    s_dirty = false;
    portEXIT_CRITICAL(&s_mux);
    config_set_blob("avlog", &copy, sizeof copy);
    last_at = t;
    last_n = copy.n;
}

static const char *pdu_name(uint8_t p)
{
    switch (p) {
    case 0x10: return "GetCapabilities";
    case 0x11: return "ListPlayerAppAttributes";
    case 0x12: return "ListPlayerAppValues";
    case 0x13: return "GetPlayerAppValue";
    case 0x15: return "GetPlayerAppAttributeText";
    case 0x17: return "InformDisplayableCharset";
    case 0x18: return "InformBatteryStatus";
    case 0x20: return "GetElementAttributes";
    case 0x30: return "GetPlayStatus";
    case 0x31: return "RegisterNotification";
    case 0x40: return "RequestContinuingResponse";
    case 0x41: return "AbortContinuingResponse";
    case 0x50: return "SetAbsoluteVolume";
    case 0x60: return "SetAddressedPlayer";
    default: return "?";
    }
}

static void print_one(const log_t *l, const char *title)
{
    printf("AVLOG %s: boot #%" PRIu32 ", car seen: %s, %u events (+%u not kept)\n", title, l->boot,
           l->saw_car ? "yes" : "no", l->n, l->dropped);
    for (int i = 0; i < l->n && i < EVENTS; i++) {
        const entry_t *e = &l->e[i];
        printf("  %7.1f s  ", e->ms / 1000.0);
        switch (e->kind) {
        case AV_BOOT: printf("power on\n"); break;
        case AV_A2DP: printf("audio link %s\n", e->a ? "CONNECTED" : "disconnected"); break;
        case AV_RC: printf("AVRCP control link %s\n", e->a ? "connected" : "disconnected"); break;
        case AV_FEATURES: printf("head unit AVRCP features: mask 0x%" PRIx32 ", flags 0x%04x\n", e->d, e->a | e->b << 8); break;
        case AV_PDU: printf("head unit sent %s (pdu 0x%02x, ctype %u, arg 0x%02x)\n", pdu_name(e->b), e->b, e->a, e->c); break;
        case AV_REGISTER: printf("head unit registered for event %u\n", e->a); break;
        case AV_QUERY: printf("track info query #%u answered\n", e->a); break;
        case AV_CHANGED: printf("track-changed #%u sent\n", e->a); break;
        case AV_KEY: printf("button 0x%02x from the head unit\n", e->a); break;
        case AV_STREAM: printf("audio stream %s\n", e->a ? "started" : "suspended"); break;
        case AV_ATTR: {
            static const char *names[] = {"?", "title", "artist", "album", "track no", "tracks", "genre", "time"};
            printf("head unit asked for %s (attribute %u): answered %u bytes\n", e->a < 8 ? names[e->a] : "?", e->a, e->b);
            break;
        }
        case AV_AUDIO: printf("audio trouble in the last 30 s: %u cuts, %u underruns, %u overflows, %" PRIu32 " stalls (longest so far %" PRIu32 " ms)%s\n",
                              e->c >> 1, e->a, e->b, e->d >> 16, e->d & 0xFFFF, (e->c & 1) ? ", NO input from the phone side" : ""); break;
        case AV_RC_INIT:
            if (e->a == 1) printf("bridge reopened AVRCP after the head unit dropped it (try %u)\n", e->b);
            else printf("bridge opened AVRCP itself (head unit had not, after %" PRIu32 " s)\n", e->d / 1000);
            break;
        case AV_NAV: {
            static const char *st[] = {"idle", "no route map", "waiting for GPS", "routing", "no route", "heading for the route",
                                       "guiding", "routing again", "arrived", "unknown place"};
            if (e->a == 1) printf("nav: destination code, place %" PRIu32 "\n", e->d);
            else if (e->a == 2) printf("nav: stop code\n");
            else if (e->a == 0xEE) printf("nav: destination code with a bad check (0x%04" PRIx32 ")\n", e->d);
            else if (e->a == 0xEF) printf("nav: destination code cut short after %u presses\n", e->b);
            else if (e->a == 0x40) printf("nav: route made, %" PRIu32 " steps, %u ms\n", e->d, e->b);
            else if (e->a & 0x80) printf("nav: %s\n", (e->a & 0x7F) < 10 ? st[e->a & 0x7F] : "?");
            break;
        }
        default: printf("? kind %u\n", e->kind);
        }
    }
    for (int i = 0; i < KINDS && l->kinds[i].count; i++)
        printf("  total: %s (pdu 0x%02x, ctype %u) x%u\n", pdu_name(l->kinds[i].pdu), l->kinds[i].pdu,
               l->kinds[i].ctype, l->kinds[i].count);
    printf("  track info over %" PRIu32 " s: data changed %u x, change sent %u x (%u waited for the unit), read after %u\n",
           l->until_ms / 1000, l->data_changes, l->sent, l->blocked, l->answered);
    printf("  change -> read: <0.5 s %u, <1 s %u, <2 s %u, <5 s %u, longer %u; longest %u ms\n", l->delay[0], l->delay[1],
           l->delay[2], l->delay[3], l->delay[4], l->delay_max_ms);
}

void avlog_print(void)
{
    static log_t prev, cur;
    if (config_get_blob("avprev", &prev, sizeof prev) && prev.magic == MAGIC) print_one(&prev, "last session with the car");
    else printf("AVLOG: no earlier session with the car stored\n");
    portENTER_CRITICAL(&s_mux);
    cur = s_log;
    portEXIT_CRITICAL(&s_mux);
    print_one(&cur, "this session");
}

void avlog_clear(void)
{
    config_erase("avprev");
    config_erase("avlog");
    printf("AVLOG cleared\n");
}
