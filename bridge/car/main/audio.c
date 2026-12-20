// I2S slave receive -> ring buffer -> A2DP source.
//
// Single producer (I2S task) and single consumer (Bluetooth task pulling frames for the
// SBC encoder), lock-free. The phone side's I2S clock and the head unit's A2DP clock
// drift apart slowly, so the consumer keeps the fill level near TARGET by dropping or
// repeating one frame per pull. One frame in ~1000 is inaudible; an underrun is not.
//
// The encoder pauses when the radio link is busy (hundreds of ms in the car), then
// catches up: Bluedroid keeps count of what it owes and pulls the backlog over the
// next ticks. So the ring must hold a pause's worth, and the consumer must not skip
// ahead after one (that threw away the audio the stack was about to catch up on:
// the cuts heard every couple of seconds). It skips only when the ring is all but
// full, e.g. after running with no car connected.

#include "audio.h"

#include <stdatomic.h>
#include <string.h>

#include "bridge/pins.h"
#include "driver/i2s_std.h"
#include "freertos/FreeRTOS.h"
#include "freertos/task.h"
#include "esp_heap_caps.h"
#include "esp_timer.h"

#define RING    8192u   // frames (~186 ms), power of two. Bigger does not fit: at 12288
                        // Bluedroid was left 7 KB of heap and stalled for seconds.
#define TARGET  2048u   // ~46 ms: above one 30 ms encoder tick (1323 frames), and leaves
                        // ~140 ms of room for a link pause before anything is lost
#define SLACK   1024u

static uint32_t s_ring[RING];                 // one 16-bit stereo frame per word
static atomic_uint s_w, s_r;
static i2s_chan_handle_t s_rx;
static volatile uint32_t s_i2s_frames, s_out_frames, s_under, s_over, s_drops, s_dups;
static volatile uint32_t s_jumps, s_jump_frames, s_stalls, s_max_stall_ms, s_last_pull_ms;

static void i2s_task(void *arg)
{
    static uint32_t buf[256];
    for (;;) {
        size_t n = 0;
        if (i2s_channel_read(s_rx, buf, sizeof buf, &n, 100) != ESP_OK || n == 0) continue;
        uint32_t frames = n / 4;
        s_i2s_frames += frames;
        uint32_t w = atomic_load_explicit(&s_w, memory_order_relaxed);
        uint32_t r = atomic_load_explicit(&s_r, memory_order_acquire);
        for (uint32_t i = 0; i < frames; i++, w++) {
            if (w - r >= RING) { s_over++; break; }   // full: drop the newest
            s_ring[w & (RING - 1)] = buf[i];
        }
        atomic_store_explicit(&s_w, w, memory_order_release);
    }
}

bool audio_start(void)
{
    i2s_chan_config_t cc = I2S_CHANNEL_DEFAULT_CONFIG(I2S_NUM_0, I2S_ROLE_SLAVE);
    cc.dma_desc_num = 8;
    cc.dma_frame_num = 256;
    if (i2s_new_channel(&cc, NULL, &s_rx) != ESP_OK) return false;
    i2s_std_config_t sc = {
        .clk_cfg = I2S_STD_CLK_DEFAULT_CONFIG(AUDIO_RATE),
        .slot_cfg = I2S_STD_PHILIPS_SLOT_DEFAULT_CONFIG(I2S_DATA_BIT_WIDTH_16BIT, I2S_SLOT_MODE_STEREO),
        .gpio_cfg = {.mclk = I2S_GPIO_UNUSED, .bclk = PIN_I2S_BCK, .ws = PIN_I2S_WS,
                     .dout = I2S_GPIO_UNUSED, .din = PIN_I2S_DATA},
    };
    if (i2s_channel_init_std_mode(s_rx, &sc) != ESP_OK || i2s_channel_enable(s_rx) != ESP_OK) return false;
    return xTaskCreatePinnedToCore(i2s_task, "i2s_in", 3072, NULL, 10, NULL, 1) == pdPASS;
}

int32_t audio_pull(uint8_t *data, int32_t len)
{
    if (!data || len <= 0) return 0;
    uint32_t *out = (uint32_t *)data;
    uint32_t want = (uint32_t)len / 4;
    uint32_t r = atomic_load_explicit(&s_r, memory_order_relaxed);
    uint32_t avail = atomic_load_explicit(&s_w, memory_order_acquire) - r;

    uint32_t now = (uint32_t)(esp_timer_get_time() / 1000);
    uint32_t gap = now - s_last_pull_ms;
    if (s_last_pull_ms && gap > 60 && gap < 5000) {
        s_stalls++;
        if (gap > s_max_stall_ms) s_max_stall_ms = gap;
    }
    s_last_pull_ms = now;

    if (avail > RING - SLACK) {                       // all but full: e.g. no car was connected
        s_jumps++;
        s_jump_frames += avail - TARGET;
        r += avail - TARGET;
        avail = TARGET;
    } else if (avail > TARGET + SLACK && avail > want) {
        r++;                                          // running ahead: skip one frame
        avail--;
        s_drops++;
    }
    bool repeat = avail > 0 && avail < TARGET - SLACK; // running behind: play one frame twice

    uint32_t i = 0;
    for (; i < want && avail > 0; i++) {
        out[i] = s_ring[r & (RING - 1)];
        if (repeat) { repeat = false; s_dups++; continue; }
        r++;
        avail--;
    }
    if (i < want) {
        s_under++;
        memset(out + i, 0, (want - i) * 4);
    }
    atomic_store_explicit(&s_r, r, memory_order_release);
    s_out_frames += want;
    return len;
}

void audio_stats(audio_stats_t *o)
{
    o->i2s_frames = s_i2s_frames;
    o->out_frames = s_out_frames;
    o->fill = atomic_load(&s_w) - atomic_load(&s_r);
    o->underruns = s_under;
    o->overruns = s_over;
    o->drops = s_drops;
    o->dups = s_dups;
    o->jumps = s_jumps;
    o->jump_frames = s_jump_frames;
    o->stalls = s_stalls;
    o->max_stall_ms = s_max_stall_ms;
}
