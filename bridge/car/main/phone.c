#include "phone.h"

#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#include "bridge/pins.h"
#include "driver/gpio.h"
#include "driver/uart.h"
#include "esp_timer.h"
#include "freertos/FreeRTOS.h"
#include "freertos/semphr.h"
#include "freertos/task.h"

#define LINK_UART UART_NUM_1
#define USB_UART  UART_NUM_0
#define BRIDGE_END "~~~BRIDGE-END~~~"

static SemaphoreHandle_t s_lock;
static phone_t s_st;
static uint32_t s_heard_at, s_album_at;
static volatile bool s_bridging;

static uint32_t now_ms(void) { return (uint32_t)(esp_timer_get_time() / 1000); }

static void send(const char *payload)
{
    char frame[LINK_LINE_MAX + 8];
    size_t n = link_frame(payload, frame, sizeof frame);
    if (n && !s_bridging) uart_write_bytes(LINK_UART, frame, n);
}

void phone_key(const char *key)
{
    char p[32];
    snprintf(p, sizeof p, "KEY %s", key);
    send(p);
}

static void set_field(char *dst, const char *text)
{
    link_clean_text(text, dst, LINK_TEXT_MAX + 1);
}

static void on_message(const char *m)
{
    xSemaphoreTake(s_lock, portMAX_DELAY);
    s_heard_at = now_ms();
    if (!strncmp(m, "STATE ", 6)) {
        char play[12] = "";
        int phone = 0;
        unsigned long rate = 0;
        if (sscanf(m + 6, "%d %11s %lu", &phone, play, &rate) >= 2) {
            s_st.phone = phone;
            s_st.playing = !strcmp(play, "playing");
            if (rate) s_st.rate = rate;
            if (!phone) s_st.title[0] = s_st.artist[0] = s_st.album[0] = 0;
        }
    } else if (!strncmp(m, "TITLE ", 6) || !strcmp(m, "TITLE")) {
        set_field(s_st.title, m + (m[5] ? 6 : 5));
    } else if (!strncmp(m, "ARTIST ", 7) || !strcmp(m, "ARTIST")) {
        set_field(s_st.artist, m + (m[6] ? 7 : 6));
    } else if (!strncmp(m, "ALBUM ", 6) || !strcmp(m, "ALBUM")) {
        char tmp[LINK_TEXT_MAX + 1];
        set_field(tmp, m + (m[5] ? 6 : 5));
        if (strcmp(tmp, s_st.album)) {
            strcpy(s_st.album, tmp);
            s_album_at = now_ms();
        }
    } else if (!strncmp(m, "HELLO ", 6)) {
        strlcpy(s_st.fw, m + 6, sizeof s_st.fw);
        xSemaphoreGive(s_lock);
        send("STATE?");
        return;
    }
    xSemaphoreGive(s_lock);
}

static void link_task(void *arg)
{
    static link_reader_t rd;
    char msg[LINK_LINE_MAX + 1];
    uint8_t buf[128];
    for (;;) {
        if (s_bridging) { vTaskDelay(pdMS_TO_TICKS(20)); continue; }
        int n = uart_read_bytes(LINK_UART, buf, sizeof buf, pdMS_TO_TICKS(20));
        for (int i = 0; i < n; i++) {
            if (!link_reader_feed(&rd, (char)buf[i]) || !rd.buf[0]) continue;
            if (link_parse(rd.buf, msg, sizeof msg)) on_message(msg);
            else printf("[phone] %s\n", rd.buf);   // the phone side's own log lines
        }
    }
}

void phone_start(void)
{
    s_lock = xSemaphoreCreateMutex();
    s_st.rate = AUDIO_RATE;
    gpio_reset_pin(PIN_PEER_BOOT);
    gpio_reset_pin(PIN_PEER_EN);
    phone_reset(false);    // also releases both pins (high impedance)
    uart_config_t cfg = {.baud_rate = LINK_BAUD, .data_bits = UART_DATA_8_BITS, .parity = UART_PARITY_DISABLE,
                         .stop_bits = UART_STOP_BITS_1, .flow_ctrl = UART_HW_FLOWCTRL_DISABLE,
                         .source_clk = UART_SCLK_DEFAULT};
    uart_driver_install(LINK_UART, 4096, 2048, 0, NULL, 0);
    uart_param_config(LINK_UART, &cfg);
    uart_set_pin(LINK_UART, PIN_LINK_TX, PIN_LINK_RX, UART_PIN_NO_CHANGE, UART_PIN_NO_CHANGE);
    xTaskCreatePinnedToCore(link_task, "phone_link", 4096, NULL, 6, NULL, 0);
    send("STATE?");
}

void phone_get(phone_t *out)
{
    xSemaphoreTake(s_lock, portMAX_DELAY);
    *out = s_st;
    uint32_t t = now_ms();
    out->board = s_heard_at && t - s_heard_at < 6000;
    if (!out->board) out->phone = out->playing = false;
    out->album_changed_ms = s_album_at ? t - s_album_at : UINT32_MAX;
    xSemaphoreGive(s_lock);
}

// Open-drain style: drive low to assert, otherwise high impedance (the phone side's
// pull-ups keep it running normally).
static void pin_low(gpio_num_t pin, bool low)
{
    if (low) {
        gpio_set_level(pin, 0);
        gpio_set_direction(pin, GPIO_MODE_OUTPUT);
    } else {
        gpio_set_direction(pin, GPIO_MODE_INPUT);
    }
}

void phone_reset(bool download_mode)
{
    pin_low(PIN_PEER_BOOT, download_mode);
    pin_low(PIN_PEER_EN, true);
    vTaskDelay(pdMS_TO_TICKS(100));
    pin_low(PIN_PEER_EN, false);
    vTaskDelay(pdMS_TO_TICKS(100));
    pin_low(PIN_PEER_BOOT, false);
}

// GPS interference test: keep the phone-side board switched off (EN low)
void phone_hold_off(void) { pin_low(PIN_PEER_EN, true); }

bool phone_bridging(void) { return s_bridging; }

void phone_flash_bridge(uint32_t baud)
{
    s_bridging = true;
    vTaskDelay(pdMS_TO_TICKS(60));            // let link_task leave its read
    printf("#bridge baud %lu\n", (unsigned long)baud);
    fflush(stdout);
    uart_wait_tx_done(USB_UART, pdMS_TO_TICKS(200));
    uart_set_baudrate(USB_UART, baud);
    uart_set_baudrate(LINK_UART, baud);
    phone_reset(true);
    vTaskDelay(pdMS_TO_TICKS(300));
    uart_flush_input(LINK_UART);
    printf("#BRIDGE READY\n");
    fflush(stdout);

    static uint8_t buf[512];
    size_t match = 0;
    uint32_t last = now_ms();
    bool ended = false;
    while (!ended && now_ms() - last < 120000) {
        int n = uart_read_bytes(USB_UART, buf, sizeof buf, 0);
        if (n > 0) {
            for (int i = 0; i < n; i++) {
                match = buf[i] == BRIDGE_END[match] ? match + 1 : (buf[i] == BRIDGE_END[0]);
                if (match == sizeof(BRIDGE_END) - 1) ended = true;
            }
            uart_write_bytes(LINK_UART, buf, n);
            last = now_ms();
        }
        n = uart_read_bytes(LINK_UART, buf, sizeof buf, pdMS_TO_TICKS(1));
        if (n > 0) {
            uart_write_bytes(USB_UART, buf, n);
            last = now_ms();
        }
    }
    uart_wait_tx_done(USB_UART, pdMS_TO_TICKS(500));
    uart_set_baudrate(USB_UART, 115200);
    uart_set_baudrate(LINK_UART, LINK_BAUD);
    phone_reset(false);
    s_bridging = false;
    printf("\n#BRIDGE END\n");
}
