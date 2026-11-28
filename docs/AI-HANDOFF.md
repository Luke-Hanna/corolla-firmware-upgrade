# AI handoff

## Mission

Produce a working custom firmware SD card for an `11G-AVN_CBU_DA` Fujitsu TEN
Toyota navigation unit, and leave a generalisable workbench so another agent
can continue safely.

The immediate goal is not a new native operating system. It is verified
replacement/customisation of the existing Windows CE 5.0 image:

- replace or add ROMFS files,
- edit the ActionScript 2 Flash UI,
- optionally adjust strings/assets,
- rebuild the SD image,
- verify every checksum and pointer before writing.

## Current state

- Original full card image:
  `/home/lukeh/toyota-sd-backup/sd-original.img`
- SHA-256:
  `167e7a6c93bb182ca99a7fe3112456229cbb4dfaecbcf8c3b736270d2286f629`
- Original DATs:
  `workspace/original/{EB,MM,RG,SS}.DAT` (all sparse CRCs verified).
- Toolkit:
  `tools/gavn.py` (standard library only).
- Test image:
  `workspace/build/gavn-custom.img` built from a staged MM.DAT with
  `custom/hello.txt` added. All four DATs extracted back out and verified.
- Nothing has been flashed to a car or spare card yet.

## Hardware caution

The user's 2014 Corolla Ascent Sport factory Display Audio is non-navigation:
no GPS receiver, no nav application. These images are for an `11G-AVN` nav
unit. Confirm the installed head unit before flashing. Do not assume the
presence of the original card means the car has the matching nav unit.

## Verified technical facts

- DAT header is 512 bytes; image is `file[512:]`.
- Sparse CRC-32: reflected poly `0xEDB88320`, init/final `0xFFFFFFFF`, over
  the first 4 bytes of each 4096-byte block.
- Checksums: EB `0xd96166f2`, MM `0xd3eb30f2`, RG `0x8edd5a9a`,
  SS `0x5e9c50c8`.
- Bases: EB `0x88000000`, MM `0x8a900000`, RG `0x96700000`,
  SS `0x96a00000`.
- ROMHDR pointer at image `0x44`; offset is `ptr - base`.
- ROMHDR fields: physfirst `+8`, physlast `+12`, nummods `+16`,
  numfiles `+48`; TOC at `+84`.
- MM has 141 modules, 31 files. RG has 4 modules, 2 files. EB has 1 module.
  SS has no ROMHDR.
- MM allows adding files; RG/EB have unowned trailing data and do not.
- The UI is `Contents_10GAVN.swf`, uncompressed FWS, ActionScript 2.
- The UI calls native code using `MFExt.command(BID_*)`.
- Existing Bluetooth UI covers HFP/PBAP and Bluetooth Audio. Native A2DP/AVRCP
  support is not confirmed from MM strings.
- Deleted North American iGO/Navteq maps are present in the old FAT32 image:
  `BASEMAP.FBL`, `CANADA.FBL`, `NORTHA*.HNR`, many `USA_*.FBL`.
  Directory bytes begin at offset `0x3ec8000` in
  `/home/lukeh/Downloads/sda1-001.img`. Map payload is high entropy.
- No SH-4 WinCE toolchain is installed; no new native modules can be built
  here. r2ghidra has no SH-4 decompiler; Ghidra 12.2 headless works.

## Safe workflow

```sh
make verify
make stage
# edit workspace/build/DATs or workspace/extracted
make card
make verify-image
```

Only then, on a spare card:

```sh
make flash DEVICE=/dev/sdX
```

Restore:

```sh
make restore DEVICE=/dev/sdX
```

## What another agent should do next

1. Confirm the car's installed head-unit model, or test on a bench/spare unit.
2. Boot the harmless test image on a spare SD card and confirm normal startup.
3. Make a small visible SWF change (e.g. a version string) and re-test.
4. Add a real feature only after the image boots and the UI still works.
5. Keep the original card and image untouched.

## Open problems

- No SH-4 WinCE compiler/linker.
- WinCE XIP modules are compressed and not unpacked by this toolkit.
- No Australian map data; map format is proprietary iGO.
- iPhone raw GPS over Bluetooth is not possible (no SPP/NMEA); USB serial GPS
  is not supported by the nav firmware.
- Non-nav Display Audio has no GPS hardware.
- A2DP/AVRCP native support needs confirmation from the Bluetooth module or a
  bench test.
