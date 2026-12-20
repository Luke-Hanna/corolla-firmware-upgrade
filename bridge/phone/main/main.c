// Phone-side board: the phone's Bluetooth speaker.
//
//   phone --A2DP--> [this board: A2DP sink] --I2S (clock master)--> car-side board
//   phone <-AVRCP-- play/pause/next/prev, track info, play state
//
// UART0 is the link to the car-side board (bridge/common/include/bridge/link.h). Logs share
// it: anything that is not an "@...*XX" line is just printed by the car side.
//
// Audio is passed through at full level. The phone's volume slider is accepted (AVRCP
// absolute volume) but not applied, so the head unit's knob alone sets loudness.

#include <inttypes.h>
#include <stdio.h>
#include <string.h>

#include "driver/i2s_std.h"
#include "driver/uart.h"
#include "driver/uart_vfs.h"
#include "esp_a2dp_api.h"
#include "esp_avrc_api.h"
#include "esp_bt.h"
#include "esp_bt_main.h"
#include "esp_gap_bt_api.h"
#include "esp_log.h"
#include "esp_system.h"
#include "esp_timer.h"
#include "freertos/FreeRTOS.h"
#include "freertos/ringbuf.h"
#include "freertos/semphr.h"
#include "freertos/task.h"
#include "nvs.h"
#include "nvs_flash.h"

#include "bridge/link.h"
#include "bridge/pins.h"

#define FW_VERSION "phone-2.0"
#define BT_NAME "Corolla Bridge"
#define NVS_NS "bridge"
#define NVS_LAST_PHONE "phone"

static const char *TAG = "phone";

// ------------------------------------------------------------------ shared state
typedef enum { PLAY_STOPPED, PLAY_PLAYING, PLAY_PAUSED } play_t;
static const char *const PLAY_NAMES[] = {"stopped", "playing", "paused"};

static SemaphoreHandle_t s_lock;          // guards s_st and serialises link output
static struct {
    bool phone;                           // A2DP connected
    play_t play;
    bool play_known;                      // AVRCP told us; otherwise use the audio state
    bool streaming;                       // A2DP audio started
    uint32_t rate;
    char title[LINK_TEXT_MAX + 1], artist[LINK_TEXT_MAX + 1], album[LINK_TEXT_MAX + 1];
    bool dirty_state, dirty_meta;
    uint32_t volume;                      // last absolute volume from the phone (not applied)
} s_st = {.rate = AUDIO_RATE, .volume = 0x7f};

static volatile uint32_t s_frames, s_dropped;
static esp_bd_addr_t s_phone_addr;

static uint32_t now_ms(void) { return (uint32_t)(esp_timer_get_time() / 1000); }

// ------------------------------------------------------------------ link to the car side
static void link_send(const char *fmt, ...)
{
    char payload[LINK_LINE_MAX - 8], frame[LINK_LINE_MAX + 8];
    va_list ap;
    va_start(ap, fmt);
    vsnprintf(payload, sizeof payload, fmt, ap);
    va_end(ap);
    if (!link_frame(payload, frame, sizeof frame)) return;
    xSemaphoreTake(s_lock, portMAX_DELAY);
    fputs(frame, stdout);
    fflush(stdout);
    xSemaphoreGive(s_lock);
}

static void send_state(void)
{
    xSemaphoreTake(s_lock, portMAX_DELAY);
    play_t p = s_st.play_known ? s_st.play : (s_st.streaming ? PLAY_PLAYING : PLAY_STOPPED);
    bool phone = s_st.phone;
    uint32_t rate = s_st.rate;
    s_st.dirty_state = false;
    xSemaphoreGive(s_lock);
    link_send("STATE %d %s %" PRIu32, phone, PLAY_NAMES[phone ? p : PLAY_STOPPED], rate);
}

static void send_meta(void)
{
    char t[LINK_TEXT_MAX + 1], a[LINK_TEXT_MAX + 1], l[LINK_TEXT_MAX + 1];
    xSemaphoreTake(s_lock, portMAX_DELAY);
    strcpy(t, s_st.title);
    strcpy(a, s_st.artist);
    strcpy(l, s_st.album);
    s_st.dirty_meta = false;
    xSemaphoreGive(s_lock);
    link_send("TITLE %s", t);
    link_send("ARTIST %s", a);
    link_send("ALBUM %s", l);
}

static void mark(bool state, bool meta)
{
    xSemaphoreTake(s_lock, portMAX_DELAY);
    s_st.dirty_state |= state;
    s_st.dirty_meta |= meta;
    xSemaphoreGive(s_lock);
}

// ------------------------------------------------------------------ audio out (I2S master)
static i2s_chan_handle_t s_i2s;
static RingbufHandle_t s_ring;

static void i2s_start(void)
{
    i2s_chan_config_t cc = I2S_CHANNEL_DEFAULT_CONFIG(I2S_NUM_0, I2S_ROLE_MASTER);
    cc.dma_desc_num = 8;
    cc.dma_frame_num = 256;
    cc.auto_clear = true;  // keep clocking zeros when no audio: the car side stays in sync
    ESP_ERROR_CHECK(i2s_new_channel(&cc, &s_i2s, NULL));
    i2s_std_config_t sc = {
        .clk_cfg = I2S_STD_CLK_DEFAULT_CONFIG(AUDIO_RATE),
        .slot_cfg = I2S_STD_PHILIPS_SLOT_DEFAULT_CONFIG(I2S_DATA_BIT_WIDTH_16BIT, I2S_SLOT_MODE_STEREO),
        .gpio_cfg = {.mclk = I2S_GPIO_UNUSED, .bclk = PIN_I2S_BCK, .ws = PIN_I2S_WS,
                     .dout = PIN_I2S_DATA, .din = I2S_GPIO_UNUSED},
    };
    ESP_ERROR_CHECK(i2s_channel_init_std_mode(s_i2s, &sc));
    ESP_ERROR_CHECK(i2s_channel_enable(s_i2s));
}

// The link to the car side always runs at AUDIO_RATE (the car side encodes at that
// rate). A phone that sends another rate (some pick 48 kHz) is resampled here:
// linear interpolation in 16.16 fixed point, state kept across calls.
static struct {
    uint32_t in_rate;
    uint32_t step;          // input frames per output frame, 16.16
    uint32_t pos;           // position of the next output frame between prev and the next input, 16.16
    int16_t prev[2];
} s_rs = {.in_rate = AUDIO_RATE, .step = 1u << 16};

static void resample_set(uint32_t rate)
{
    s_rs.in_rate = rate;
    s_rs.step = (uint32_t)(((uint64_t)rate << 16) / AUDIO_RATE);
    s_rs.pos = 0;
    s_rs.prev[0] = s_rs.prev[1] = 0;
}

// in: n stereo frames; out: room for max frames. Returns frames written.
static size_t resample(const int16_t *in, size_t n, int16_t *out, size_t max)
{
    size_t o = 0;
    for (size_t i = 0; i < n; i++) {
        // output frames that fall between prev (t=0) and in[i] (t=1)
        while (s_rs.pos < (1u << 16) && o < max) {
            uint32_t f = s_rs.pos;
            for (int c = 0; c < 2; c++)
                out[2 * o + c] = (int16_t)((s_rs.prev[c] * (int32_t)((1u << 16) - f) + in[2 * i + c] * (int32_t)f) >> 16);
            o++;
            s_rs.pos += s_rs.step;
        }
        s_rs.pos -= 1u << 16;
        s_rs.prev[0] = in[2 * i];
        s_rs.prev[1] = in[2 * i + 1];
    }
    return o;
}

// Decoded PCM arrives on the Bluetooth task; never block it. A writer task drains the ring.
static void on_pcm(const uint8_t *data, uint32_t len)
{
    s_frames += len / 4;
    if (s_rs.in_rate == AUDIO_RATE) {
        if (xRingbufferSend(s_ring, data, len, 0) != pdTRUE) s_dropped += len / 4;
        return;
    }
    // 512 input frames make at most 512 * 44100 / 16000 = 1412 output frames
    static int16_t out[2 * 1500];
    const int16_t *in = (const int16_t *)data;
    size_t frames = len / 4;
    while (frames) {
        size_t chunk = frames > 512 ? 512 : frames;
        size_t o = resample(in, chunk, out, sizeof out / 4);
        if (xRingbufferSend(s_ring, out, o * 4, 0) != pdTRUE) s_dropped += o;
        in += 2 * chunk;
        frames -= chunk;
    }
}

static void i2s_writer(void *arg)
{
    for (;;) {
        size_t n = 0;
        uint8_t *p = xRingbufferReceiveUpTo(s_ring, &n, portMAX_DELAY, 2048);
        if (!p) continue;
        size_t w;
        i2s_channel_write(s_i2s, p, n, &w, portMAX_DELAY);
        vRingbufferReturnItem(s_ring, p);
    }
}

// ------------------------------------------------------------------ AVRCP controller (to the phone)
enum { TL_META = 1, TL_CAPS, TL_RN_TRACK, TL_RN_PLAY, TL_KEY };

static void request_meta(void)
{
    esp_avrc_ct_send_metadata_cmd(TL_META, ESP_AVRC_MD_ATTR_TITLE | ESP_AVRC_MD_ATTR_ARTIST | ESP_AVRC_MD_ATTR_ALBUM);
}

static void register_notifications(uint16_t evt_set)
{
    if (evt_set & (1 << ESP_AVRC_RN_TRACK_CHANGE))
        esp_avrc_ct_send_register_notification_cmd(TL_RN_TRACK, ESP_AVRC_RN_TRACK_CHANGE, 0);
    if (evt_set & (1 << ESP_AVRC_RN_PLAY_STATUS_CHANGE))
        esp_avrc_ct_send_register_notification_cmd(TL_RN_PLAY, ESP_AVRC_RN_PLAY_STATUS_CHANGE, 0);
}

static void set_text(char *dst, const uint8_t *src, int len)
{
    char tmp[LINK_TEXT_MAX + 1];
    int n = len < LINK_TEXT_MAX ? len : LINK_TEXT_MAX;
    memcpy(tmp, src, n);
    tmp[n] = 0;
    xSemaphoreTake(s_lock, portMAX_DELAY);
    link_clean_text(tmp, dst, LINK_TEXT_MAX + 1);
    xSemaphoreGive(s_lock);
}

static void avrc_ct_cb(esp_avrc_ct_cb_event_t ev, esp_avrc_ct_cb_param_t *p)
{
    switch (ev) {
    case ESP_AVRC_CT_CONNECTION_STATE_EVT:
        if (p->conn_stat.connected) esp_avrc_ct_send_get_rn_capabilities_cmd(TL_CAPS);
        break;
    case ESP_AVRC_CT_PASSTHROUGH_RSP_EVT:
        // the phone's answer to a key: 9 ACCEPTED, 8 NOT_IMPLEMENTED, 10 REJECTED
        if (p->psth_rsp.key_state == ESP_AVRC_PT_CMD_STATE_PRESSED)
            ESP_LOGW(TAG, "key 0x%02x answered %d", p->psth_rsp.key_code, p->psth_rsp.rsp_code);
        break;
    case ESP_AVRC_CT_GET_RN_CAPABILITIES_RSP_EVT:
        register_notifications(p->get_rn_caps_rsp.evt_set.bits);
        request_meta();
        break;
    case ESP_AVRC_CT_METADATA_RSP_EVT: {
        const uint8_t *t = p->meta_rsp.attr_text;
        int n = p->meta_rsp.attr_length;
        if (p->meta_rsp.attr_id == ESP_AVRC_MD_ATTR_TITLE) set_text(s_st.title, t, n);
        else if (p->meta_rsp.attr_id == ESP_AVRC_MD_ATTR_ARTIST) set_text(s_st.artist, t, n);
        else if (p->meta_rsp.attr_id == ESP_AVRC_MD_ATTR_ALBUM) set_text(s_st.album, t, n);
        mark(false, true);
        break;
    }
    case ESP_AVRC_CT_CHANGE_NOTIFY_EVT:
        if (p->change_ntf.event_id == ESP_AVRC_RN_TRACK_CHANGE) {
            request_meta();
            register_notifications(1 << ESP_AVRC_RN_TRACK_CHANGE);
        } else if (p->change_ntf.event_id == ESP_AVRC_RN_PLAY_STATUS_CHANGE) {
            uint8_t ps = p->change_ntf.event_parameter.playback;
            xSemaphoreTake(s_lock, portMAX_DELAY);
            s_st.play = ps == ESP_AVRC_PLAYBACK_PLAYING ? PLAY_PLAYING
                      : ps == ESP_AVRC_PLAYBACK_PAUSED ? PLAY_PAUSED : PLAY_STOPPED;
            s_st.play_known = true;
            s_st.dirty_state = true;
            xSemaphoreGive(s_lock);
            request_meta();  // some players change the album text with the play state
            register_notifications(1 << ESP_AVRC_RN_PLAY_STATUS_CHANGE);
        }
        break;
    default:
        break;
    }
}

static void press(uint8_t key)
{
    esp_avrc_ct_send_passthrough_cmd(TL_KEY, key, ESP_AVRC_PT_CMD_STATE_PRESSED);
    vTaskDelay(pdMS_TO_TICKS(30));
    esp_avrc_ct_send_passthrough_cmd(TL_KEY, key, ESP_AVRC_PT_CMD_STATE_RELEASED);
}

// ------------------------------------------------------------------ AVRCP target (phone's volume)
static void avrc_tg_cb(esp_avrc_tg_cb_event_t ev, esp_avrc_tg_cb_param_t *p)
{
    esp_avrc_rn_param_t rn = {0};
    switch (ev) {
    case ESP_AVRC_TG_PROF_STATE_EVT:
        // init completes asynchronously in IDF 6; capabilities can only be set after it
        if (p->avrc_tg_init_stat.state == ESP_AVRC_INIT_SUCCESS) {
            esp_avrc_rn_evt_cap_mask_t caps = {0};
            esp_avrc_rn_evt_bit_mask_operation(ESP_AVRC_BIT_MASK_OP_SET, &caps, ESP_AVRC_RN_VOLUME_CHANGE);
            esp_avrc_tg_set_rn_evt_cap(&caps);
        }
        break;
    case ESP_AVRC_TG_SET_ABSOLUTE_VOLUME_CMD_EVT:
        s_st.volume = p->set_abs_vol.volume & 0x7f;  // remembered, not applied
        break;
    case ESP_AVRC_TG_REGISTER_NOTIFICATION_EVT:
        if (p->reg_ntf.event_id == ESP_AVRC_RN_VOLUME_CHANGE) {
            rn.volume = s_st.volume;
            esp_avrc_tg_send_rn_rsp(ESP_AVRC_RN_VOLUME_CHANGE, ESP_AVRC_RN_RSP_INTERIM, &rn);
        }
        break;
    default:
        break;
    }
}

// ------------------------------------------------------------------ A2DP sink
static uint32_t sbc_rate(const esp_a2d_mcc_t *mcc)
{
    if (mcc->type != ESP_A2D_MCT_SBC) return AUDIO_RATE;
    uint8_t oct0 = mcc->cie.sbc_info.samp_freq;
    if (oct0 & ESP_A2D_SBC_CIE_SF_16K) return 16000;
    if (oct0 & ESP_A2D_SBC_CIE_SF_32K) return 32000;
    if (oct0 & ESP_A2D_SBC_CIE_SF_48K) return 48000;
    return 44100;
}

static void save_phone(const uint8_t *addr)
{
    nvs_handle_t h;
    if (nvs_open(NVS_NS, NVS_READWRITE, &h) != ESP_OK) return;
    uint8_t old[6];
    size_t n = sizeof old;
    if (nvs_get_blob(h, NVS_LAST_PHONE, old, &n) != ESP_OK || memcmp(old, addr, 6)) {
        nvs_set_blob(h, NVS_LAST_PHONE, addr, 6);
        nvs_commit(h);
    }
    nvs_close(h);
}

static void a2d_cb(esp_a2d_cb_event_t ev, esp_a2d_cb_param_t *p)
{
    switch (ev) {
    case ESP_A2D_CONNECTION_STATE_EVT: {
        bool up = p->conn_stat.state == ESP_A2D_CONNECTION_STATE_CONNECTED;
        bool down = p->conn_stat.state == ESP_A2D_CONNECTION_STATE_DISCONNECTED;
        if (!up && !down) break;
        xSemaphoreTake(s_lock, portMAX_DELAY);
        s_st.phone = up;
        s_st.streaming = false;
        s_st.play_known = false;
        s_st.play = PLAY_STOPPED;
        if (down) s_st.title[0] = s_st.artist[0] = s_st.album[0] = 0;
        s_st.dirty_state = s_st.dirty_meta = true;
        xSemaphoreGive(s_lock);
        if (up) {
            memcpy(s_phone_addr, p->conn_stat.remote_bda, 6);
            save_phone(s_phone_addr);
        }
        // stay discoverable only while no phone is connected
        esp_bt_gap_set_scan_mode(ESP_BT_CONNECTABLE, up ? ESP_BT_NON_DISCOVERABLE : ESP_BT_GENERAL_DISCOVERABLE);
        ESP_LOGW(TAG, "phone %s", up ? "connected" : "disconnected");
        break;
    }
    case ESP_A2D_AUDIO_STATE_EVT:
        xSemaphoreTake(s_lock, portMAX_DELAY);
        s_st.streaming = p->audio_stat.state == ESP_A2D_AUDIO_STATE_STARTED;
        s_st.dirty_state = true;
        xSemaphoreGive(s_lock);
        break;
    case ESP_A2D_AUDIO_CFG_EVT: {
        uint32_t rate = sbc_rate(&p->audio_cfg.mcc);
        if (rate != s_st.rate) {
            resample_set(rate);
            s_st.rate = rate;
            mark(true, false);
            if (rate != AUDIO_RATE) ESP_LOGW(TAG, "phone sends %" PRIu32 " Hz; resampling to %d", rate, AUDIO_RATE);
        }
        break;
    }
    default:
        break;
    }
}

static void gap_cb(esp_bt_gap_cb_event_t ev, esp_bt_gap_cb_param_t *p)
{
    if (ev == ESP_BT_GAP_CFM_REQ_EVT) esp_bt_gap_ssp_confirm_reply(p->cfm_req.bda, true);
}

static void bt_start(void)
{
    ESP_ERROR_CHECK(esp_bt_controller_mem_release(ESP_BT_MODE_BLE));
    esp_bt_controller_config_t cc = BT_CONTROLLER_INIT_CONFIG_DEFAULT();
    ESP_ERROR_CHECK(esp_bt_controller_init(&cc));
    ESP_ERROR_CHECK(esp_bt_controller_enable(ESP_BT_MODE_CLASSIC_BT));
    esp_bluedroid_config_t bc = BT_BLUEDROID_INIT_CONFIG_DEFAULT();
    bc.ssp_en = true;
    ESP_ERROR_CHECK(esp_bluedroid_init_with_cfg(&bc));
    ESP_ERROR_CHECK(esp_bluedroid_enable());

    esp_bt_gap_register_callback(gap_cb);
    esp_bt_gap_set_device_name(BT_NAME);
    esp_bt_io_cap_t io = ESP_BT_IO_CAP_NONE;  // "just works", as the old firmware paired
    esp_bt_gap_set_security_param(ESP_BT_SP_IOCAP_MODE, &io, sizeof io);

    esp_avrc_ct_init();
    esp_avrc_ct_register_callback(avrc_ct_cb);
    esp_avrc_tg_init();
    esp_avrc_tg_register_callback(avrc_tg_cb);

    esp_a2d_register_callback(a2d_cb);
    esp_a2d_sink_register_data_callback(on_pcm);
    esp_a2d_sink_init();
    esp_bt_gap_set_scan_mode(ESP_BT_CONNECTABLE, ESP_BT_GENERAL_DISCOVERABLE);
}

// After a power cycle, ask the last phone to reconnect for two minutes (phones do not
// always reconnect to a speaker on their own).
static void reconnect_task(void *arg)
{
    nvs_handle_t h;
    uint8_t addr[6];
    size_t n = sizeof addr;
    bool have = nvs_open(NVS_NS, NVS_READONLY, &h) == ESP_OK && nvs_get_blob(h, NVS_LAST_PHONE, addr, &n) == ESP_OK;
    if (have) nvs_close(h);
    for (int i = 0; have && i < 12 && !s_st.phone; i++) {
        esp_a2d_sink_connect(addr);
        vTaskDelay(pdMS_TO_TICKS(10000));
    }
    vTaskDelete(NULL);
}

// ------------------------------------------------------------------ main loop
static void handle_command(const char *msg)
{
    static const struct { const char *cmd; uint8_t key; } keys[] = {
        {"KEY PLAY", ESP_AVRC_PT_CMD_PLAY}, {"KEY PAUSE", ESP_AVRC_PT_CMD_PAUSE},
        {"KEY NEXT", ESP_AVRC_PT_CMD_FORWARD}, {"KEY PREV", ESP_AVRC_PT_CMD_BACKWARD},
    };
    for (size_t i = 0; i < sizeof keys / sizeof keys[0]; i++)
        if (!strcmp(msg, keys[i].cmd)) {
            if (!s_st.phone) { link_send("ERR no phone"); return; }
            press(keys[i].key);
            link_send("OK %s", msg);
            return;
        }
    if (!strcmp(msg, "STATE?")) { send_state(); send_meta(); return; }
    link_send("ERR unknown %s", msg);
}

void app_main(void)
{
    s_lock = xSemaphoreCreateMutex();
    esp_err_t e = nvs_flash_init();
    if (e == ESP_ERR_NVS_NO_FREE_PAGES || e == ESP_ERR_NVS_NEW_VERSION_FOUND) {
        nvs_flash_erase();
        nvs_flash_init();
    }
    // UART0 is console and link: route stdio through the driver so reads and writes share it
    ESP_ERROR_CHECK(uart_driver_install(UART_NUM_0, 2048, 2048, 0, NULL, 0));
    uart_vfs_dev_use_driver(UART_NUM_0);
    setvbuf(stdout, NULL, _IOLBF, 0);
    esp_log_level_set("*", ESP_LOG_WARN);

    // Bluetooth delivers audio in bursts (several packets at once after a radio
    // hiccup); 16 KB (90 ms) overflowed several times a minute. 64 KB rides out
    // ~370 ms bursts. The writer drains it continuously, so in steady play it
    // sits near empty and adds no latency.
    s_ring = xRingbufferCreate(64 * 1024, RINGBUF_TYPE_BYTEBUF);
    i2s_start();
    xTaskCreatePinnedToCore(i2s_writer, "i2s_out", 3072, NULL, 10, NULL, 1);
    bt_start();
    xTaskCreate(reconnect_task, "reconnect", 3072, NULL, 3, NULL);
    link_send("HELLO %s", FW_VERSION);

    link_reader_t rd = {0};
    uint32_t last_state = 0, last_meta = 0, last_report = 0, last_ask = 0, frames_then = 0;
    char msg[LINK_LINE_MAX + 1];
    for (;;) {
        uint8_t buf[64];
        int n = uart_read_bytes(UART_NUM_0, buf, sizeof buf, pdMS_TO_TICKS(20));
        for (int i = 0; i < n; i++)
            if (link_reader_feed(&rd, (char)buf[i]) && link_parse(rd.buf, msg, sizeof msg)) handle_command(msg);

        uint32_t t = now_ms();
        if (s_st.dirty_state || t - last_state >= 2000) { send_state(); last_state = t; }
        if (s_st.dirty_meta || t - last_meta >= 10000) { send_meta(); last_meta = t; }
        // The SOEKUL phone page changes only the album (its live position) and phones do
        // not always announce that, so ask every second while it is active.
        bool nav = !strncmp(s_st.album, "G:", 2) || !strncmp(s_st.album, "R:", 2);
        if (s_st.phone && t - last_ask >= (nav ? 1000u : 15000u)) { request_meta(); last_ask = t; }
        if (t - last_report >= 10000) {
            uint32_t f = s_frames;
            printf("report: audio %" PRIu32 " frames/s, %" PRIu32 " dropped, ring %u bytes free, heap %u\n",
                   (f - frames_then) / 10, s_dropped, (unsigned)xRingbufferGetCurFreeSize(s_ring),
                   (unsigned)esp_get_free_heap_size());
            frames_then = f;
            last_report = t;
        }
    }
}
