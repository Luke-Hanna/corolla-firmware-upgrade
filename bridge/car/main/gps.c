#include "gps.h"

#include <string.h>

#include "bridge/pins.h"
#include "driver/uart.h"
#include "esp_timer.h"
#include "freertos/FreeRTOS.h"
#include "freertos/semphr.h"
#include "freertos/task.h"

#define GPS_UART      UART_NUM_2
#define FAST_BAUD     115200
#define SEARCH_MS     1000        // 1 Hz until the first fix: more time per measurement for weak signals
#define FIXED_MS      200         // then 5 Hz

// UBX-CFG-VALSET keys (u-blox M10 interface description). Bits 28..30 give the size.
#define CFG_UART1_BAUDRATE           0x40520001u   // U4
#define CFG_RATE_MEAS                0x30210001u   // U2 ms
#define CFG_RATE_NAV                 0x30210002u   // U2
#define CFG_MSGOUT_UBX_NAV_PVT_UART1 0x20910007u   // U1
#define CFG_MSGOUT_UBX_NAV_SAT_UART1 0x20910016u   // U1, every N epochs
#define CFG_MSGOUT_UBX_MON_RF_UART1  0x2091035au   // U1, every N epochs
#define CFG_UART1OUTPROT_NMEA        0x10740002u   // L

static SemaphoreHandle_t s_lock;
static gps_fix_t s_fix;
static bool s_have;
static uint32_t s_fix_at;
static gps_stats_t s_stats;
static volatile uint16_t s_rate_ms = SEARCH_MS;

static uint32_t now_ms(void) { return (uint32_t)(esp_timer_get_time() / 1000); }

// ------------------------------------------------------------------ UBX framing
typedef struct {
    uint8_t state, cls, id, ck_a, ck_b, rx_a;
    uint16_t len, pos;
    uint8_t buf[8 + 12 * 64];      // fits NAV-SAT with 64 satellites
} ubx_t;

static bool ubx_feed(ubx_t *u, uint8_t c)
{
    switch (u->state) {
    case 0: u->state = c == 0xB5; break;
    case 1: u->state = c == 0x62 ? 2 : (c == 0xB5); break;
    case 2: u->cls = u->ck_a = u->ck_b = c; u->state = 3; break;
    case 3: u->id = c; u->ck_a += c; u->ck_b += u->ck_a; u->state = 4; break;
    case 4: u->len = c; u->ck_a += c; u->ck_b += u->ck_a; u->state = 5; break;
    case 5:
        u->len |= c << 8; u->ck_a += c; u->ck_b += u->ck_a; u->pos = 0;
        u->state = u->len > sizeof u->buf ? 0 : (u->len ? 6 : 7);
        break;
    case 6:
        u->buf[u->pos++] = c; u->ck_a += c; u->ck_b += u->ck_a;
        if (u->pos == u->len) u->state = 7;
        break;
    case 7: u->rx_a = c; u->state = 8; break;
    case 8: u->state = 0; return u->rx_a == u->ck_a && c == u->ck_b;
    }
    return false;
}

static void ubx_send(uint8_t cls, uint8_t id, const uint8_t *payload, uint16_t len)
{
    uint8_t hdr[6] = {0xB5, 0x62, cls, id, (uint8_t)len, (uint8_t)(len >> 8)};
    uint8_t a = 0, b = 0;
    for (int i = 2; i < 6; i++) { a += hdr[i]; b += a; }
    for (int i = 0; i < len; i++) { a += payload[i]; b += a; }
    uint8_t ck[2] = {a, b};
    uart_write_bytes(GPS_UART, hdr, 6);
    uart_write_bytes(GPS_UART, payload, len);
    uart_write_bytes(GPS_UART, ck, 2);
}

static size_t put_key(uint8_t *p, uint32_t key, uint32_t val)
{
    size_t n = 0;
    for (int i = 0; i < 4; i++) p[n++] = key >> (8 * i);
    int size = (key >> 28) & 7;               // 1 bit, 2 U1, 3 U2, 4 U4
    int bytes = size == 4 ? 4 : size == 3 ? 2 : 1;
    for (int i = 0; i < bytes; i++) p[n++] = val >> (8 * i);
    return n;
}

static void send_config(void)
{
    uint8_t p[64] = {0, 0x01 /* RAM layer */, 0, 0};
    size_t n = 4;
    uint16_t rate = s_rate_ms;
    n += put_key(p + n, CFG_RATE_MEAS, rate);
    n += put_key(p + n, CFG_RATE_NAV, 1);
    n += put_key(p + n, CFG_MSGOUT_UBX_NAV_PVT_UART1, 1);
    n += put_key(p + n, CFG_MSGOUT_UBX_NAV_SAT_UART1, 1000 / rate);    // once a second
    n += put_key(p + n, CFG_MSGOUT_UBX_MON_RF_UART1, 1000 / rate);
    n += put_key(p + n, CFG_UART1OUTPROT_NMEA, 0);
    ubx_send(0x06, 0x8A, p, n);
}

static bool wait_ack(ubx_t *u, uint32_t ms)
{
    uint32_t t0 = now_ms();
    uint8_t c;
    while (now_ms() - t0 < ms) {
        if (uart_read_bytes(GPS_UART, &c, 1, pdMS_TO_TICKS(10)) == 1 && ubx_feed(u, c) &&
            u->cls == 0x05 && u->len >= 2 && u->buf[0] == 0x06 && u->buf[1] == 0x8A)
            return u->id == 0x01;           // ACK-ACK (0x00 = NAK)
    }
    return false;
}

static bool configure(void)
{
    ubx_t u = {0};
    for (int attempt = 0; attempt < 3; attempt++) {
        uart_set_baudrate(GPS_UART, FAST_BAUD);     // already configured (ESP32-only reset)?
        uart_flush_input(GPS_UART);
        send_config();
        if (wait_ack(&u, 400)) { s_stats.baud = FAST_BAUD; return true; }
        // not yet: tell it to switch, at the SAM-M10Q's factory 9600 (other M10
        // modules ship at 38400, tried on the second round)
        uart_set_baudrate(GPS_UART, attempt == 1 ? 38400 : 9600);
        uint8_t p[16] = {0, 0x01, 0, 0};
        size_t n = 4 + put_key(p + 4, CFG_UART1_BAUDRATE, FAST_BAUD);
        ubx_send(0x06, 0x8A, p, n);
        uart_wait_tx_done(GPS_UART, pdMS_TO_TICKS(100));
        vTaskDelay(pdMS_TO_TICKS(100));
    }
    uart_set_baudrate(GPS_UART, FAST_BAUD);   // the last attempt may still have switched it
    return false;
}

// ------------------------------------------------------------------ decoding
static uint32_t u4(const uint8_t *p) { return p[0] | p[1] << 8 | p[2] << 16 | (uint32_t)p[3] << 24; }

static void on_message(const ubx_t *u)
{
    const uint8_t *p = u->buf;
    if (u->cls == 0x0A && u->id == 0x38 && u->len >= 4 + 24) {    // MON-RF, first RF block
        const uint8_t *b = p + 4;
        xSemaphoreTake(s_lock, portMAX_DELAY);
        s_stats.rf = true;
        s_stats.jam = b[1] & 3;
        s_stats.ant = b[2];
        s_stats.noise = b[12] | b[13] << 8;
        s_stats.agc = b[14] | b[15] << 8;
        s_stats.jam_ind = b[16];
        xSemaphoreGive(s_lock);
        return;
    }
    if (u->cls != 0x01) return;
    if (u->id == 0x35 && u->len >= 8) {             // NAV-SAT
        gps_stats_t k = s_stats;
        k.tracked = k.used = k.strong = k.best_cno = 0;
        for (int i = 0; i < p[5] && 8 + 12 * i + 12 <= u->len; i++) {
            const uint8_t *sv = p + 8 + 12 * i;
            if (sv[2]) k.tracked++;
            if (sv[2] >= 30) k.strong++;
            if (sv[2] > k.best_cno) k.best_cno = sv[2];
            if (sv[8] & 0x08) k.used++;
        }
        xSemaphoreTake(s_lock, portMAX_DELAY);
        s_stats.tracked = k.tracked; s_stats.used = k.used;
        s_stats.strong = k.strong; s_stats.best_cno = k.best_cno;
        xSemaphoreGive(s_lock);
    } else if (u->id == 0x07 && u->len == 92) {     // NAV-PVT
        gps_fix_t f = {0};
        f.fix_type = p[20];
        f.ok = f.fix_type >= 2 && (p[21] & 1);
        f.sats = p[23];
        f.lon = (int32_t)u4(p + 24);
        f.lat = (int32_t)u4(p + 28);
        f.h_acc_mm = u4(p + 40);
        f.speed_mm_s = (int32_t)u4(p + 60);
        f.heading_e5 = (int32_t)u4(p + 64);
        xSemaphoreTake(s_lock, portMAX_DELAY);
        s_fix = f;
        s_have = true;
        s_fix_at = now_ms();
        s_stats.pvt_count++;
        xSemaphoreGive(s_lock);
    }
}

static void gps_task(void *arg)
{
    static ubx_t u;
    uint8_t buf[128];
    for (;;) {
        int n = uart_read_bytes(GPS_UART, buf, sizeof buf, pdMS_TO_TICKS(50));
        for (int i = 0; i < n; i++)
            if (ubx_feed(&u, buf[i])) on_message(&u);
        if (s_rate_ms == SEARCH_MS && s_have && s_fix.ok) {    // first fix: speed up
            s_rate_ms = FIXED_MS;
            send_config();
            printf("#GPS fix: now %d Hz\n", 1000 / FIXED_MS);
        }
    }
}

bool gps_start(void)
{
    s_lock = xSemaphoreCreateMutex();
    uart_config_t cfg = {.baud_rate = 9600, .data_bits = UART_DATA_8_BITS, .parity = UART_PARITY_DISABLE,
                         .stop_bits = UART_STOP_BITS_1, .flow_ctrl = UART_HW_FLOWCTRL_DISABLE,
                         .source_clk = UART_SCLK_DEFAULT};
    uart_driver_install(GPS_UART, 4096, 0, 0, NULL, 0);
    uart_param_config(GPS_UART, &cfg);
    uart_set_pin(GPS_UART, PIN_GPS_TX, PIN_GPS_RX, UART_PIN_NO_CHANGE, UART_PIN_NO_CHANGE);
    bool ok = configure();
    xTaskCreatePinnedToCore(gps_task, "gps", 3072, NULL, 5, NULL, 0);
    return ok;
}

bool gps_get(gps_fix_t *out)
{
    xSemaphoreTake(s_lock, portMAX_DELAY);
    bool have = s_have;
    *out = s_fix;
    out->age_ms = now_ms() - s_fix_at;
    xSemaphoreGive(s_lock);
    return have;
}

void gps_stats(gps_stats_t *out)
{
    xSemaphoreTake(s_lock, portMAX_DELAY);
    *out = s_stats;
    xSemaphoreGive(s_lock);
}
