# Agent instructions

Read `README.md` and `docs/FORMAT.md` before changing anything.

## Non-negotiable invariants

- `workspace/original/*.DAT` is read-only reference material.
- Every DAT header checksum must be recomputed after any image change.
- The checksum is sparse CRC-32, not a normal CRC over the whole file.
- `physlast` must equal `base + len(image)`.
- The DAT header size must equal `len(image)`.
- Do not move the ROMHDR or the module TOC.
- File data and name pointers are little-endian absolute virtual addresses.
- `add` is only safe when the trailing region is owned by the FILES table;
  `tools/gavn.py info` reports `add safe`.
- Never flash an image to a device unless the user explicitly asks and has
  confirmed the installed head unit model.

## Standard loop

```sh
make verify
make stage
# edit files under workspace/build/DATs or workspace/extracted
make card
make verify-image
```

Use `python3 tools/gavn.py info <dat>` and `verify <dat>` after every edit.
Use a spare SD card and `make restore DEVICE=/dev/sdX` to roll back.

## What is still missing

- No SH-4 WinCE compiler/toolchain is installed, so new native `.exe`/DLL
  modules cannot be built here.
- WinCE ROM modules are compressed; extracting them needs a `CEDecompress`
  implementation or an existing WinCE ROM tool.
- The Flash UI is ActionScript 2; use JPEXS (`make swf-export`).
- No GPS hardware is present on the non-navigation Ascent Sport Display Audio.
- Map data is iGO/Navteq `.FBL`/`.HNR`; the card's deleted North American
  maps are recoverable but are not Australian maps.
