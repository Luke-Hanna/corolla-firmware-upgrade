// Wiring shared by both boards (all soldered; see docs/bridge.md for the table).
#pragma once

// I2S audio, phone-side board -> car-side board. The phone side is the clock master.
#define PIN_I2S_BCK   22
#define PIN_I2S_WS    21
#define PIN_I2S_DATA  23
#define AUDIO_RATE    44100   // the car link always runs at this rate

// Board-to-board UART. The phone side uses its UART0 (the same pins as its ROM
// bootloader), so the car side can also flash it through this link.
#define PIN_LINK_TX   18      // car-side TX -> phone-side RX0 (GPIO3)
#define PIN_LINK_RX   19      // car-side RX <- phone-side TX0 (GPIO1)
#define LINK_BAUD     115200

// Car side controls the phone side's boot pins: low on BOOT during reset = download mode.
#define PIN_PEER_BOOT 4       // -> phone-side GPIO0
#define PIN_PEER_EN   32      // -> phone-side EN (low = reset)

// Car side only: u-blox SAM-M10Q GPS on UART2.
#define PIN_GPS_RX    16      // ESP32 RX <- GPS TX
#define PIN_GPS_TX    17      // ESP32 TX -> GPS RX
