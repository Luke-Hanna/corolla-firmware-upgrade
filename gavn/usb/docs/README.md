# Toyota GAVN firmware workbench

Read-only analysis, verified repacking, and SD-card image building for the
Fujitsu TEN GAVN navigation unit used in some Toyota vehicles.

This repository is deliberately self-contained: the parser/repacker uses only
the Python standard library, and every generated image is checksum-verified.

## Hardware warning

The 2014 Toyota Corolla Ascent Sport factory unit is the non-navigation
Display Audio. It has no GPS receiver and does not run this firmware.

The images in `workspace/original` are from an `11G-AVN_CBU_DA` navigation
unit (Windows CE 5.0, Hitachi SH-4). Confirm the installed head unit is an
`11G-AVN` or a directly compatible variant before writing a generated card.
Do not flash this image into a non-navigation Display Audio.

## What is known

- DAT container header: 512 bytes.
- Image magic values: `tObE` (EB), `nIaM` (MM), `sOgR` (RG), `pAnS` (SS).
- Load bases: EB `0x88000000`, MM `0x8a900000`, RG `0x96700000`,
  SS `0x96a00000`.
- Header checksum is a sparse CRC-32 over the first 4 bytes of every
  4096-byte block of `file[512:]`.
- ROMHDR follows an `ECEC` record at image offset `0x40`.
- The ROM filesystem table follows the module TOC after the ROMHDR.
- MM.DAT contains the shell, media stack, Bluetooth stack, and the Flash UI.
- RG.DAT contains the boot/validation code.
- SS.DAT has no ROMHDR; it is a signed/validated secondary image.
- The UI is an uncompressed SWF (`Contents_10GAVN.swf`, ActionScript 2).

## Quick start

```sh
make extract      # extract DATs from the backed-up card image
make verify       # verify all four DAT checksums
make info         # show headers, ROMHDR fields, and add-safety
make stage        # copy DATs into workspace/build/DATs
make test         # add a harmless test file to MM.DAT and verify
make card         # build workspace/build/gavn-custom.img and re-verify it
make swf-export   # fetch JPEXS and export scripts/images from the UI SWF
```

Then, with a spare SD card and the correct device path:

```sh
make flash DEVICE=/dev/sdX
```

`make restore DEVICE=/dev/sdX` writes the untouched original image back.

## Layout

```text
tools/gavn.py        DAT + FAT32 toolkit
scripts/make-card.sh replace DATs inside a copy of the SD image
scripts/flash-card.sh guarded image writer
scripts/get-ffdec.sh fetch JPEXS for SWF work
scripts/recover-maps.sh recover deleted iGO/Navteq maps with sleuthkit
Makefile             reproducible workflow
workspace/original   untouched DATs extracted from the backed-up card
workspace/extracted  extracted ROMFS files
workspace/build      staged DATs, test files, generated card images
docs/                format, modding, maps, and AI handoff notes
```

## Dependencies

Required: Python 3, `make`, `mtools` (`mcopy`/`mdir`), `dd`, `blockdev`.
Optional: `sleuthkit`, `ddrescue`, Java + JPEXS for Flash editing.

The original card was imaged with `ddrescue`; the image and map file are in
`/home/lukeh/toyota-sd-backup`.

## Safety rules

1. Never edit files in `workspace/original`; they are the recovery reference.
2. Always run `make verify` after changing a DAT.
3. Always use a spare SD card; keep the original card untouched.
4. `make card` verifies the DATs extracted back out of the generated image.
5. Do not use `make flash` until the head unit model is confirmed.

## Current status

The offline pipeline is working: the original DATs verify, a test MM.DAT with
an added file verifies, and `workspace/build/gavn-custom.img` re-extracts to
four valid DATs. Nothing has been flashed. The next step is a harmless boot
test on a spare SD card once the installed head unit is confirmed.
