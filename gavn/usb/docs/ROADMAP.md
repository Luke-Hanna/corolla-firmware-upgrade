# Roadmap

## Phase 0: preserve and verify

Done.

- Full card imaged with `ddrescue`; hash recorded.
- DATs extracted and checksum-verified.
- Offline DAT/FAT toolkit and card builder working.

## Phase 1: harmless boot test

Blocked on hardware confirmation and a spare SD card.

- Generate an image with only a harmless added file (`make test`).
- Boot it on a bench unit or the correct `11G-AVN` head unit.
- Confirm normal startup, radio/media, Bluetooth pairing, and shutdown.
- Restore the original card if anything is abnormal.

## Phase 2: visible UI customisation

- Edit `Contents_10GAVN.swf` in JPEXS.
- Change a version/string or add a simple screen.
- Replace the SWF in MM.DAT and build a card.
- Verify boot and UI stability before adding more changes.

## Phase 3: Bluetooth / phone integration

- Confirm whether the existing stack supports A2DP/AVRCP.
- Test iPhone pairing through the existing UI.
- If A2DP is missing, investigate `btd.dll` and the Bluetooth module, but note
  that a new native driver needs an SH-4 WinCE toolchain.

## Phase 4: maps

- The card has deleted North American iGO/Navteq maps, not Australian maps.
- A compatible Australian map package is required.
- Map data is proprietary and appears compressed/encrypted. Do not assume
  arbitrary `.FBL` files will load.

## Phase 5: GPS

- The non-nav Display Audio has no GPS receiver.
- An ESP32 could translate a GPS module's NMEA data, but the head unit needs a
  supported input path (serial/Bluetooth/USB) and a nav application.
- This is a separate hardware/firmware project, not achievable by editing the
  existing SD card alone.

## Phase 6: native modules

Blocked.

- Need an SH-4 Windows CE 5.0 compiler/linker and the ability to produce
  compatible XIP modules.
- Until then, customisation is limited to ROMFS files and the Flash UI.
