// Bluetooth to the head unit.
//
// Connection: the head unit's address is pinned in NVS after the first connection. With a
// pinned car we page it every few seconds while disconnected (the car may be off for
// days; paging is cheap). Without one we search for the closest audio sink and pair:
// the head unit must be in its "Add New" device screen, PIN 0000 or numeric comparison.
//
// Audio: the stack's SBC encoder pulls PCM from audio_pull(). Once connected we ask to
// start the stream; if the head unit suspends it (e.g. switched to FM) we wait for its
// PLAY button, or retry quietly when it was not the head unit's doing.
//
// Track info: stock Bluedroid cannot answer GetElementAttributes as a target. The patch
// in bridge/patches routes it to esp_avrc_tg_soekul_elem_attr() below, lets us advertise
// TRACK_CHANGED / PLAY_STATUS_CHANGED, and accepts the AVRCP 1.3 handshake commands strict
// controllers send. After every change we send TRACK_CHANGED (at most once a second) so
// the head unit asks again. All of it runs on the AVRCP control channel: the audio
// stream is never touched.

#include "bt.h"

#include <stdio.h>
#include <string.h>

#include "audio.h"
#include "avlog.h"
#include "phone.h"
#include "esp_a2dp_api.h"
#include "esp_avrc_api.h"
#include "esp_bt.h"
#include "esp_bt_main.h"
#include "esp_gap_bt_api.h"
#include "esp_timer.h"
#include "freertos/FreeRTOS.h"

#define PAGE_INTERVAL_MS   4000
#define STREAM_RETRY_MS    3000
#define NOTIFY_MIN_MS      1000
#define CAR_NAME           "CAR MULTIMEDIA"   // how the head unit shows up in a search
#define SIBLING_NAME       "Corolla Bridge"   // our own phone-side board: also an audio sink

typedef enum { LINK_DOWN, LINK_CONNECTING, LINK_UP } link_t;

static struct {
    bt_key_fn on_key;
    char pin[17];
    bool have_car;
    uint8_t car[6];
    volatile link_t link;
    volatile bool rc, streaming, remote_suspended, media_busy, hold, connectable, searching;
    uint32_t last_page, last_media;
    volatile bool notify_ok, track_reg, play_reg;
    volatile uint32_t queries, registrations, changes, keys;
    volatile uint8_t car_volume;
    volatile uint32_t rc_lost_at;           // AVRCP dropped while A2DP stayed up (0: not lost)
    uint8_t rc_reopens;                     // tries since it dropped
    volatile uint32_t changed_at;           // last TRACK_CHANGED, until the unit reads the info (0 after)
    volatile bool blocked_noted;
} s = {.car_volume = 0x7f};

// current track info; read by the Bluetooth task through the hooks
static portMUX_TYPE s_meta_mux = portMUX_INITIALIZER_UNLOCKED;
static navdata_t s_meta;
static bool s_meta_dirty, s_play_dirty;
static uint32_t s_last_change;

static uint32_t now_ms(void) { return (uint32_t)(esp_timer_get_time() / 1000); }

// status lines for the USB console; silent while USB carries the phone side's flashing
#define SAY(...) do { if (!phone_bridging()) printf(__VA_ARGS__); } while (0)

static const char *addr_str(const uint8_t *a)
{
    static char buf[18];
    snprintf(buf, sizeof buf, "%02X:%02X:%02X:%02X:%02X:%02X", a[0], a[1], a[2], a[3], a[4], a[5]);
    return buf;
}

// ------------------------------------------------------------------ hooks for the patched stack
// AVRCP media attribute ids (AVRCP 1.3, 26.1), as the head unit sends them and as the
// patched stack passes them to the hook. Not ESP_AVRC_MD_ATTR_*: those are bit flags
// (ALBUM = 4 = "track number" here). Using them sent the data string, which goes in
// the album, as the track number: the movie never got it ("data: none yet").
enum { ATTR_TITLE = 1, ATTR_ARTIST = 2, ATTR_ALBUM = 3 };

// The data string goes in the album. A head unit that never asks for the album gets
// it in the artist instead (or, asking for neither, in the title): the real title
// and artist travel inside it ("M:1~title~artist") and the movie reads any field.
// Decided from the fields asked for in earlier requests (a request asks for the
// title first, so "earlier" = everything seen before this title).
#define ARTIST_DATA_MAX 100     // title + artist + album stay in one 512-byte packet
static uint8_t s_attr_seen, s_attr_before;

static bool meta_is_data(void)
{
    return !strncmp(s_meta.album, "G:", 2) || !strncmp(s_meta.album, "R:", 2);
}

int esp_avrc_tg_soekul_elem_attr(uint32_t id, char *buf, int max)
{
    static uint8_t asked;                   // attributes already logged (bit per id)
    const char *src;
    int cap;
    if (id == ATTR_TITLE) s_attr_before = s_attr_seen;
    if (id < 8) s_attr_seen |= 1u << id;
    bool known = s_attr_before & 1u << ATTR_TITLE;      // at least one earlier request
    bool album = s_attr_before & 1u << ATTR_ALBUM;
    bool artist = s_attr_before & 1u << ATTR_ARTIST;
    portENTER_CRITICAL(&s_meta_mux);
    bool data = meta_is_data();
    switch (id) {
    case ATTR_TITLE:
        s.queries++;
        if (data && known && !album && !artist) { src = s_meta.album; cap = META_TITLE_MAX; }
        else { src = s_meta.title; cap = META_TITLE_MAX; }
        break;
    case ATTR_ARTIST:
        if (data && known && !album) { src = s_meta.album; cap = ARTIST_DATA_MAX; }
        else { src = s_meta.artist; cap = META_ARTIST_MAX; }
        break;
    case ATTR_ALBUM:  src = s_meta.album;  cap = META_ALBUM_MAX;  break;
    default:          src = NULL;          cap = 0;               break;  // left out
    }
    int n = -1;
    if (src) {
        if (max < cap) cap = max;
        n = strnlen(src, cap);
        memcpy(buf, src, n);
    }
    portEXIT_CRITICAL(&s_meta_mux);
    if (id == ATTR_TITLE && s.queries <= 3) avlog_add(AV_QUERY, (uint8_t)s.queries, 0, 0, 0);
    if (id == ATTR_TITLE && s.changed_at) {
        avlog_meta(AVM_ANSWERED, now_ms() - s.changed_at);
        s.changed_at = 0;
    }
    if (id < 8 && !(asked & 1u << id)) {    // which fields the head unit reads, and what it got
        asked |= 1u << id;
        avlog_add(AV_ATTR, (uint8_t)id, n < 0 ? 0 : n > 255 ? 255 : (uint8_t)n, 0, 0);
    }
    return n;
}

int esp_avrc_tg_soekul_play_status(void)
{
    return s_meta.playing ? ESP_AVRC_PLAYBACK_PLAYING : ESP_AVRC_PLAYBACK_PAUSED;
}

// Called by the patched stack while it builds the AVRCP target SDP record.
uint16_t esp_avrc_soekul_tg_version(void) { return config_avrcp(); }

// Called by the patched stack when the audio stream is up and AVRCP is not.
static uint32_t s_rcwait_ms = DEFAULT_RCWAIT * 1000;
uint32_t esp_avrc_soekul_rc_wait_ms(void) { return s_rcwait_ms; }
void esp_avrc_soekul_rc_initiated(void) { avlog_add(AV_RC_INIT, 0, 0, 0, s_rcwait_ms); }

void esp_avrc_soekul_vendor_rx(uint8_t ctype, uint32_t company, uint8_t pdu, uint8_t arg, uint32_t local_features)
{
    (void)local_features;
    avlog_pdu(ctype, company, pdu, arg);
}

// ------------------------------------------------------------------ GAP: search and pairing
static bool eir_name(uint8_t *eir, char *out, size_t cap)
{
    uint8_t len = 0;
    uint8_t *p = esp_bt_gap_resolve_eir_data(eir, ESP_BT_EIR_TYPE_CMPL_LOCAL_NAME, &len);
    if (!p) p = esp_bt_gap_resolve_eir_data(eir, ESP_BT_EIR_TYPE_SHORT_LOCAL_NAME, &len);
    if (!p) return false;
    if (len >= cap) len = cap - 1;
    memcpy(out, p, len);
    out[len] = 0;
    return true;
}

static void on_found(esp_bt_gap_cb_param_t *p)
{
    uint32_t cod = 0;
    int rssi = -129;
    char name[64] = "";
    for (int i = 0; i < p->disc_res.num_prop; i++) {
        esp_bt_gap_dev_prop_t *pr = &p->disc_res.prop[i];
        if (pr->type == ESP_BT_GAP_DEV_PROP_COD) cod = *(uint32_t *)pr->val;
        else if (pr->type == ESP_BT_GAP_DEV_PROP_RSSI) rssi = *(int8_t *)pr->val;
        else if (pr->type == ESP_BT_GAP_DEV_PROP_EIR) eir_name(pr->val, name, sizeof name);
        else if (pr->type == ESP_BT_GAP_DEV_PROP_BDNAME && !name[0])
            snprintf(name, sizeof name, "%.*s", pr->len, (char *)pr->val);
    }
    // Head units are Audio/Video major class or advertise the Rendering service; a 2012
    // unit may send no extended inquiry response at all, so a name is not required.
    bool av = ((cod >> 8) & 0x1f) == 0x04;
    bool render = esp_bt_gap_get_cod_srvc(cod) & ESP_BT_COD_SRVC_RENDERING;
    bool sibling = !strncmp(name, SIBLING_NAME, strlen(SIBLING_NAME));
    bool car = !strncmp(name, CAR_NAME, strlen(CAR_NAME));
    bool ok = (av || render) && !sibling && rssi > (car ? -90 : -70);
    SAY("#found %s \"%s\" cod %06lx %d dBm -> %s\n", addr_str(p->disc_res.bda), name,
           (unsigned long)cod, rssi, ok ? "connect" : "skip");
    if (!ok || s.link != LINK_DOWN) return;
    esp_bt_gap_cancel_discovery();
    s.link = LINK_CONNECTING;
    s.last_page = now_ms();
    esp_a2d_source_connect(p->disc_res.bda);
}

static void gap_cb(esp_bt_gap_cb_event_t ev, esp_bt_gap_cb_param_t *p)
{
    switch (ev) {
    case ESP_BT_GAP_DISC_RES_EVT:
        if (!s.have_car) on_found(p);
        break;
    case ESP_BT_GAP_DISC_STATE_CHANGED_EVT:
        s.searching = p->disc_st_chg.state == ESP_BT_GAP_DISCOVERY_STARTED;
        break;
    case ESP_BT_GAP_PIN_REQ_EVT: {
        esp_bt_pin_code_t code = {0};
        size_t n = strlen(s.pin);
        memcpy(code, s.pin, n);
        esp_bt_gap_pin_reply(p->pin_req.bda, true, n, code);
        SAY("#pairing: PIN %s sent to %s\n", s.pin, addr_str(p->pin_req.bda));
        break;
    }
    case ESP_BT_GAP_CFM_REQ_EVT:
        SAY("#pairing: confirming code %06lu\n", (unsigned long)p->cfm_req.num_val);
        esp_bt_gap_ssp_confirm_reply(p->cfm_req.bda, true);
        break;
    case ESP_BT_GAP_AUTH_CMPL_EVT:
        SAY("#pairing with %s %s\n", addr_str(p->auth_cmpl.bda),
               p->auth_cmpl.stat == ESP_BT_STATUS_SUCCESS ? "done" : "FAILED");
        break;
    default:
        break;
    }
}

// ------------------------------------------------------------------ A2DP source
static void request_stream(void)
{
    if (s.media_busy) return;
    s.media_busy = true;
    s.last_media = now_ms();
    esp_a2d_media_ctrl(ESP_A2D_MEDIA_CTRL_CHECK_SRC_RDY);
}

static void a2d_cb(esp_a2d_cb_event_t ev, esp_a2d_cb_param_t *p)
{
    switch (ev) {
    case ESP_A2D_CONNECTION_STATE_EVT:
        switch (p->conn_stat.state) {
        case ESP_A2D_CONNECTION_STATE_CONNECTING:
            s.link = LINK_CONNECTING;
            break;
        case ESP_A2D_CONNECTION_STATE_CONNECTED:
            s.link = LINK_UP;
            s.streaming = s.remote_suspended = s.media_busy = false;
            avlog_add(AV_A2DP, 1, 0, 0, 0);
            SAY("#car connected: %s\n", addr_str(p->conn_stat.remote_bda));
            if (!s.have_car) {
                memcpy(s.car, p->conn_stat.remote_bda, 6);
                s.have_car = true;
                config_set_car(s.car);
                SAY("#car pinned (forget it with ~car forget)\n");
            }
            request_stream();
            break;
        case ESP_A2D_CONNECTION_STATE_DISCONNECTED:
            if (s.link == LINK_UP) {
                avlog_add(AV_A2DP, 0, 0, 0, 0);
                SAY("#car disconnected\n");
            }
            s.link = LINK_DOWN;
            s.rc_lost_at = 0;
            s.rc_reopens = 0;
            s.streaming = s.media_busy = false;
            s.last_page = now_ms();
            break;
        default:
            break;
        }
        break;
    case ESP_A2D_AUDIO_STATE_EVT:
        s.streaming = p->audio_stat.state == ESP_A2D_AUDIO_STATE_STARTED;
        s.remote_suspended = !s.streaming;
        s.media_busy = false;
        avlog_add(AV_STREAM, s.streaming, 0, 0, 0);
        break;
    case ESP_A2D_MEDIA_CTRL_ACK_EVT: {
        bool ok = p->media_ctrl_stat.status == ESP_A2D_MEDIA_CTRL_ACK_SUCCESS;
        if (p->media_ctrl_stat.cmd == ESP_A2D_MEDIA_CTRL_CHECK_SRC_RDY && ok)
            esp_a2d_media_ctrl(ESP_A2D_MEDIA_CTRL_START);
        else
            s.media_busy = false;   // START acked (the AUDIO_STATE event follows) or a failure: retry later
        break;
    }
    default:
        break;
    }
}

static int32_t a2d_data(uint8_t *buf, int32_t len) { return audio_pull(buf, len); }

// ------------------------------------------------------------------ AVRCP target
static void answer_registration(uint8_t event_id)
{
    esp_avrc_rn_param_t rn = {0};
    switch (event_id) {
    case ESP_AVRC_RN_TRACK_CHANGE:          // elm_id all zero: "a track is selected"
        esp_avrc_tg_send_rn_rsp(ESP_AVRC_RN_TRACK_CHANGE, ESP_AVRC_RN_RSP_INTERIM, &rn);
        s.track_reg = true;
        break;
    case ESP_AVRC_RN_PLAY_STATUS_CHANGE:
        rn.playback = esp_avrc_tg_soekul_play_status();
        esp_avrc_tg_send_rn_rsp(ESP_AVRC_RN_PLAY_STATUS_CHANGE, ESP_AVRC_RN_RSP_INTERIM, &rn);
        s.play_reg = true;
        break;
    case ESP_AVRC_RN_VOLUME_CHANGE:         // must be answered within 1 s or strict controllers stall
        rn.volume = s.car_volume;
        esp_avrc_tg_send_rn_rsp(ESP_AVRC_RN_VOLUME_CHANGE, ESP_AVRC_RN_RSP_INTERIM, &rn);
        break;
    default:
        break;
    }
}

static void tg_cb(esp_avrc_tg_cb_event_t ev, esp_avrc_tg_cb_param_t *p)
{
    switch (ev) {
    case ESP_AVRC_TG_PROF_STATE_EVT:
        // init finishes asynchronously in IDF 6: capabilities can only be set now
        if (p->avrc_tg_init_stat.state == ESP_AVRC_INIT_SUCCESS) {
            esp_avrc_rn_evt_cap_mask_t caps = {0};
            esp_avrc_rn_evt_bit_mask_operation(ESP_AVRC_BIT_MASK_OP_SET, &caps, ESP_AVRC_RN_VOLUME_CHANGE);
            esp_avrc_rn_evt_bit_mask_operation(ESP_AVRC_BIT_MASK_OP_SET, &caps, ESP_AVRC_RN_TRACK_CHANGE);
            esp_avrc_rn_evt_bit_mask_operation(ESP_AVRC_BIT_MASK_OP_SET, &caps, ESP_AVRC_RN_PLAY_STATUS_CHANGE);
            s.notify_ok = esp_avrc_tg_set_rn_evt_cap(&caps) == ESP_OK;
        }
        break;
    case ESP_AVRC_TG_CONNECTION_STATE_EVT:
        s.rc = p->conn_stat.connected;
        avlog_add(AV_RC, s.rc, 0, 0, 0);
        // the head unit dropped track info but kept the music: open it again (bt_tick)
        if (!s.rc && s.link == LINK_UP) { s.rc_lost_at = now_ms(); if (!s.rc_lost_at) s.rc_lost_at = 1; }
        if (s.rc) s.rc_lost_at = 0, s.rc_reopens = 0;
        s.track_reg = s.play_reg = false;   // registrations end with the link
        s.changed_at = 0;
        if (s.rc) {
            esp_avrc_psth_bit_mask_t keys = {0};
            esp_avrc_tg_get_psth_cmd_filter(ESP_AVRC_PSTH_FILTER_ALLOWED_CMD, &keys);
            esp_avrc_tg_set_psth_cmd_filter(ESP_AVRC_PSTH_FILTER_SUPPORTED_CMD, &keys);
        }
        break;
    case ESP_AVRC_TG_REMOTE_FEATURES_EVT:
        avlog_add(AV_FEATURES, p->rmt_feats.ct_feat_flag & 0xff, p->rmt_feats.ct_feat_flag >> 8, 0,
                  p->rmt_feats.feat_mask);
        break;
    case ESP_AVRC_TG_PASSTHROUGH_CMD_EVT:
        if (p->psth_cmd.key_state == ESP_AVRC_PT_CMD_STATE_PRESSED) {
            s.keys++;
            avlog_add(AV_KEY, p->psth_cmd.key_code, 0, 0, 0);
            if (s.on_key) s.on_key(p->psth_cmd.key_code);
        }
        break;
    case ESP_AVRC_TG_SET_ABSOLUTE_VOLUME_CMD_EVT:
        s.car_volume = p->set_abs_vol.volume & 0x7f;
        break;
    case ESP_AVRC_TG_REGISTER_NOTIFICATION_EVT:
        s.registrations++;
        avlog_add(AV_REGISTER, p->reg_ntf.event_id, 0, 0, 0);
        answer_registration(p->reg_ntf.event_id);
        break;
    default:
        break;
    }
}

static void ct_cb(esp_avrc_ct_cb_event_t ev, esp_avrc_ct_cb_param_t *p) { (void)ev; (void)p; }

// ------------------------------------------------------------------ public
void bt_start(const config_t *cfg, bt_key_fn on_key)
{
    s.on_key = on_key;
    s_rcwait_ms = config_rcwait() * 1000u;   // read before the stack can ask
    strcpy(s.pin, cfg->pin);
    s.have_car = cfg->have_car;
    memcpy(s.car, cfg->car, 6);
    s.last_page = now_ms() - PAGE_INTERVAL_MS + 1500;   // first page 1.5 s after boot

    ESP_ERROR_CHECK(esp_bt_controller_mem_release(ESP_BT_MODE_BLE));
    esp_bt_controller_config_t cc = BT_CONTROLLER_INIT_CONFIG_DEFAULT();
    ESP_ERROR_CHECK(esp_bt_controller_init(&cc));
    ESP_ERROR_CHECK(esp_bt_controller_enable(ESP_BT_MODE_CLASSIC_BT));
    esp_bluedroid_config_t bc = BT_BLUEDROID_INIT_CONFIG_DEFAULT();
    bc.ssp_en = true;
    ESP_ERROR_CHECK(esp_bluedroid_init_with_cfg(&bc));
    ESP_ERROR_CHECK(esp_bluedroid_enable());

    esp_bt_gap_register_callback(gap_cb);
    esp_bt_gap_set_device_name(cfg->name);
    // Display Yes/No + auto-confirm: the head unit shows a code and asks its user to confirm
    esp_bt_io_cap_t io = ESP_BT_IO_CAP_IO;
    esp_bt_gap_set_security_param(ESP_BT_SP_IOCAP_MODE, &io, sizeof io);
    esp_bt_pin_code_t code = {0};
    memcpy(code, s.pin, strlen(s.pin));
    esp_bt_gap_set_pin(ESP_BT_PIN_TYPE_FIXED, strlen(s.pin), code);

    // callbacks first: init completes on the BT task, and its "init done" event
    // (where the notification capabilities are set) is lost if nobody listens yet.
    // Lost, the stack refused the head unit's PLAY_STATUS / TRACK_CHANGE
    // registrations, so it read the track info (and the position) only once.
    esp_avrc_ct_register_callback(ct_cb);
    esp_avrc_ct_init();
    esp_avrc_tg_register_callback(tg_cb);
    esp_avrc_tg_init();

    esp_a2d_register_callback(a2d_cb);
    esp_a2d_source_register_data_callback(a2d_data);
    esp_a2d_source_init();
    // We call the car; nobody needs to find or call us (bench tests: bt_set_connectable)
    esp_bt_gap_set_scan_mode(ESP_BT_NON_CONNECTABLE, ESP_BT_NON_DISCOVERABLE);
    SAY("#bluetooth up as \"%s\"; %s\n", cfg->name,
           s.have_car ? "car pinned" : "no car pinned: open Add New on the head unit");
}

void bt_set_meta(const navdata_t *m)
{
    portENTER_CRITICAL(&s_meta_mux);
    bool changed = strcmp(m->title, s_meta.title) || strcmp(m->artist, s_meta.artist) ||
                   strcmp(m->album, s_meta.album);
    bool play = m->playing != s_meta.playing;
    s_meta = *m;
    if (changed) s_meta_dirty = true;
    if (play) s_play_dirty = true;
    portEXIT_CRITICAL(&s_meta_mux);
    if (changed) avlog_meta(AVM_DATA, 0);
}

static void send_notifications(void)
{
    if (!s.rc) return;
    esp_avrc_rn_param_t rn = {0};
    if (s_play_dirty && s.play_reg) {
        s.play_reg = false;                 // first: the re-registration can arrive at once
        s_play_dirty = false;
        rn.playback = esp_avrc_tg_soekul_play_status();
        esp_avrc_tg_send_rn_rsp(ESP_AVRC_RN_PLAY_STATUS_CHANGE, ESP_AVRC_RN_RSP_CHANGED, &rn);
    }
    uint32_t t = now_ms();
    if (s_meta_dirty && !s.track_reg && s.rc && !s.blocked_noted) {
        s.blocked_noted = true;             // once per change: the unit has not re-registered yet
        avlog_meta(AVM_BLOCKED, 0);
    }
    if (s_meta_dirty && s.track_reg && t - s_last_change >= NOTIFY_MIN_MS) {
        s.track_reg = false;
        s.blocked_noted = false;
        s.changed_at = t ? t : 1;
        avlog_meta(AVM_SENT, 0);
        s_meta_dirty = false;
        s_last_change = t;
        s.changes++;
        if (s.changes <= 3) avlog_add(AV_CHANGED, (uint8_t)s.changes, 0, 0, 0);
        memset(&rn, 0, sizeof rn);
        esp_avrc_tg_send_rn_rsp(ESP_AVRC_RN_TRACK_CHANGE, ESP_AVRC_RN_RSP_CHANGED, &rn);
    }
}

void bt_tick(void)
{
    uint32_t t = now_ms();
    send_notifications();
    if (s.hold) return;
    // AVRCP gone with A2DP still up: without it no track info (and no position)
    // reaches the screen for the rest of the drive. Reopen after 3 s, then every 10 s.
    if (s.link == LINK_UP && !s.rc && s.rc_lost_at &&
        t - s.rc_lost_at >= (s.rc_reopens ? 10000u : 3000u) && s.rc_reopens < 30) {
        s.rc_reopens++;
        s.rc_lost_at = t ? t : 1;
        avlog_add(AV_RC_INIT, 1, s.rc_reopens, 0, 0);
        SAY("#AVRCP dropped by the head unit: reopening (try %u)\n", s.rc_reopens);
        esp_avrc_soekul_reopen_rc();
    }
    if (s.link == LINK_UP) {
        // keep the stream running unless the head unit itself suspended it
        if (!s.streaming && !s.remote_suspended && t - s.last_media >= STREAM_RETRY_MS) {
            s.media_busy = false;
            request_stream();
        }
        return;
    }
    if (s.link == LINK_CONNECTING && t - s.last_page > 15000) s.link = LINK_DOWN;  // no answer: try again
    if (s.link != LINK_DOWN) return;
    if (s.have_car) {
        if (t - s.last_page >= PAGE_INTERVAL_MS) {
            s.last_page = t;
            s.link = LINK_CONNECTING;
            if (esp_a2d_source_connect(s.car) != ESP_OK) s.link = LINK_DOWN;
        }
    } else if (!s.searching && t - s.last_page >= 2000) {
        s.last_page = t;
        esp_bt_gap_start_discovery(ESP_BT_INQ_MODE_GENERAL_INQUIRY, 8, 0);   // 8 x 1.28 s
    }
}

void bt_start_stream(void)
{
    s.remote_suspended = false;
    if (s.link == LINK_UP && !s.streaming) {
        s.media_busy = false;
        request_stream();
    }
}

void bt_hold(bool hold)
{
    s.hold = hold;
    if (hold && s.searching) esp_bt_gap_cancel_discovery();
}

void bt_set_connectable(bool on)
{
    s.connectable = on;
    esp_bt_gap_set_scan_mode(on ? ESP_BT_CONNECTABLE : ESP_BT_NON_CONNECTABLE, ESP_BT_NON_DISCOVERABLE);
}

void bt_status(bt_status_t *o)
{
    memset(o, 0, sizeof *o);
    o->car = s.link == LINK_UP;
    o->rc = s.rc;
    o->streaming = s.streaming;
    o->pinned = s.have_car;
    memcpy(o->car_addr, s.car, 6);
    o->searching = s.searching;
    o->notify_ok = s.notify_ok;
    o->track_waiting = s.track_reg;
    o->queries = s.queries;
    o->registrations = s.registrations;
    o->changes = s.changes;
    o->keys = s.keys;
    o->car_volume = s.car_volume;
}
