# Modding the firmware

## 1. Extract the reference DATs

```sh
make extract
make verify
```

This writes the four original DATs to `workspace/original`. Treat them as
read-only.

## 2. Stage a working copy

```sh
make stage
```

This copies the DATs to `workspace/build/DATs`. Edit those copies only.

## 3. Modify a DAT

List files:

```sh
python3 tools/gavn.py list workspace/build/DATs/MM.DAT
```

Extract the ROMFS:

```sh
python3 tools/gavn.py extract workspace/build/DATs/MM.DAT workspace/extracted/MM
```

Replace a file (the new file may be larger than the original):

```sh
python3 tools/gavn.py replace workspace/build/DATs/MM.DAT Contents_10GAVN.swf new.swf
```

Add a new file (MM only; `info` must report `add safe: yes`):

```sh
python3 tools/gavn.py add workspace/build/DATs/MM.DAT custom/hello.txt hello.txt
```

After any change:

```sh
python3 tools/gavn.py verify workspace/build/DATs/MM.DAT
```

## 4. Edit the Flash UI

The main UI is `Contents_10GAVN.swf` in MM.DAT. It is an uncompressed SWF
(`FWS`) using ActionScript 2. It exposes navigation, Bluetooth, media, and
settings screens.

Fetch JPEXS and export the SWF:

```sh
make swf-export
```

The exported sources and frames go to `workspace/build/swf`. Useful starting
points:

- `scripts/frame_1/DoAction.as`: global string table and constants.
- `scripts/frame_40/DoAction.as`: top-level buttons including Bluetooth.
- `scripts/frame_68/DoAction.as`: hands-free status text.
- `scripts/frame_96/DoAction.as`: Bluetooth-related scripts.
- `frame_*.png`: exported frame renders (dynamic content may be blank).

Edit the `.as`/assets in JPEXS, save the SWF, then replace it in MM.DAT with
`tools/gavn.py replace`. The new SWF may be larger than the original; the
tool appends it and updates the FILES entry.

The UI calls native functions through `MFExt.command(...)` with `BID_*`
constants. Bluetooth HFP/PBAP and Bluetooth Audio (A2DP/AVRCP) commands are
present in the UI. iPhone pairing may work through the existing screens; a
new native driver cannot be built here without an SH-4 WinCE toolchain.

## 5. Build a card image

```sh
make card
```

This copies the original full-card image to
`workspace/build/gavn-custom.img`, installs the staged DATs into the FAT32
partition with `mcopy`, and re-extracts and verifies the result.

## 6. Write a spare SD card

```sh
make flash DEVICE=/dev/sdX
```

The writer refuses non-removable devices, devices smaller than the image, and
requires `YES` unless `CONFIRM=YES` is set.

Restore the original image with:

```sh
make restore DEVICE=/dev/sdX
```

## 7. What is testable without hardware

The generated image can be verified completely offline:

- DAT magic and bases
- sparse CRC for every DAT
- ROMHDR `physlast`
- file table pointers and sizes
- FAT32 placement of the DATs

The first hardware test should use a harmless added file (`make test`) before
replacing the SWF or validation code.

## 8. Native modules

Native `.exe`/DLL modules in MM.DAT are compressed WinCE XIP modules. The
toolkit lists module names and addresses but does not decompress them. Doing
so needs a `CEDecompress` implementation or an existing WinCE ROM tool.

No SH-4 WinCE compiler is installed, so new native applications cannot be
built in this environment. The practical near-term customisation path is the
Flash UI plus ROMFS file replacement.
