# SOEKUL

Custom firmware for the Fujitsu TEN 11G-AVN "Display Audio" head unit in a
2014 Toyota Corolla, plus a two-board ESP32 bridge that puts the phone's song
titles, the car's GPS position and turn-by-turn directions on its screen.

```
 phone ──A2DP/AVRCP──▶ phone-side ESP32 ──I2S audio + UART link──▶ car-side ESP32 ──A2DP/AVRCP──▶ head unit
 (music, nav page)      (A2DP sink)                                  (A2DP source, GPS)          (SOEKUL UI)
```

The head unit runs Windows CE with a Flash 8 movie as its whole UI. SOEKUL
replaces that movie (and nothing else) on the update card. The native side
still does the radio, Bluetooth, phone and camera; the UI talks to it with the
same commands and events the stock movie used.

## What's here

| Path | What |
|---|---|
| `headunit/gavn/` | Python package: reads, checks and builds the update card (DAT files, FAT32 image, versions) |
| `headunit/ui/` | The UI: ActionScript 2 sources, desktop simulator, tests, build script |
| `headunit/maps/` | Builds the offline map atlas the unit's picture viewer shows |
| `headunit/release.json` | Version stamped into the next card |
| `bridge/car/`, `bridge/phone/` | ESP-IDF firmware for the two boards |
| `bridge/common/` | The board-to-board line protocol (with a host test) |
| `bridge/patches/` | The ESP-IDF patch that lets the car side answer track-info requests |
| `bridge/tools/` | Flash the phone side through the car side; watch the console |
| `phone/soekul-nav.html` | Phone page: plays music and sends position and route to the car |
| `docs/` | How all of it works, what was learned, what's still unknown |

## Quick start

```sh
make test                  # gavn unit tests, link protocol test, UI tests (Ruffle)
make sim                   # desktop simulator build of the UI
make card                  # card image from the stock card image (STOCK=...)
make bridge                # both ESP32 firmwares (needs the patched ESP-IDF)
```

Details: [docs/building.md](docs/building.md). Start reading at
[docs/overview.md](docs/overview.md).

## Safety rules

- Only flash a card to a head unit after confirming the installed model is the
  11G-AVN (`11G-AVN_CBU_DA`). The card refuses to build from any other stock image.
- Firmware versions are BCD. A version with hex digits (`080A`) left the unit
  asking for the card at every boot. `release.json` is checked.
- Every DAT on a SOEKUL card keeps its stock size; the in-car updater checks it.
- Toyota's firmware is not in this repository and must not be added.
  (The first three commits of the history contain stock DATs; they predate this
  layout.)
