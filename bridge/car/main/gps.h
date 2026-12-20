// u-blox SAM-M10Q on UART2: UBX-NAV-PVT at 1 Hz until the first fix, then 5 Hz; NMEA off.
//
// The module has no flash and no backup battery here, so every power-up is a cold
// start at 9600 baud: gps_start() configures it each boot (RAM layer) and also copes
// with an ESP32-only reset, when the GPS is still at 115200.
#pragma once
#include <stdbool.h>
#include <stdint.h>

typedef struct {
    uint8_t fix_type;       // 0 none, 2 2D, 3 3D
    bool ok;                // gnssFixOK and at least 2D: safe to use
    uint8_t sats;           // satellites used
    int32_t lat, lon;       // 1e-7 degrees
    int32_t speed_mm_s;     // ground speed
    int32_t heading_e5;     // heading of motion, 1e-5 degrees
    uint32_t h_acc_mm;
    uint32_t age_ms;        // since this fix arrived (filled by gps_get)
} gps_fix_t;

typedef struct {
    uint32_t pvt_count;     // NAV-PVT messages decoded
    uint8_t tracked, used, strong, best_cno;  // from NAV-SAT, once a second
    uint32_t baud;
    // from MON-RF, once a second: is it the sky or interference?
    bool rf;                // a MON-RF has arrived
    uint8_t jam;            // 0 unknown, 1 ok, 2 warning, 3 critical
    uint8_t ant;            // 0 init, 1 don't know, 2 ok, 3 short, 4 open
    uint8_t jam_ind;        // CW jamming 0..255
    uint16_t noise;         // noise level per ms
    uint16_t agc;           // AGC monitor, 0..8191
} gps_stats_t;

bool gps_start(void);       // starts the reader task; false if the module did not answer
bool gps_get(gps_fix_t *out);   // latest fix; false if none received yet
void gps_stats(gps_stats_t *out);
