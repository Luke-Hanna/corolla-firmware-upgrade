// Audio in: I2S from the phone-side board into a ring that the A2DP source drains.
#pragma once
#include <stdbool.h>
#include <stdint.h>

typedef struct {
    uint32_t i2s_frames;    // frames received from the phone side
    uint32_t out_frames;    // frames handed to the A2DP encoder
    uint32_t fill;          // frames waiting in the ring
    uint32_t underruns;     // encoder asked for more than there was (silence inserted)
    uint32_t overruns;      // ring was full (newest audio dropped)
    uint32_t drops, dups;   // single-frame clock-drift corrections
    uint32_t jumps;         // buffer far too full: skipped ahead (an audible cut)
    uint32_t jump_frames;   // frames thrown away by those jumps
    uint32_t stalls;        // the encoder did not pull for > 60 ms
    uint32_t max_stall_ms;  // longest such pause
} audio_stats_t;

bool audio_start(void);
// A2DP source data callback: fills len bytes of 16-bit stereo PCM. Never blocks.
int32_t audio_pull(uint8_t *data, int32_t len);
void audio_stats(audio_stats_t *out);
