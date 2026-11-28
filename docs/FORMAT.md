# GAVN DAT and SD-card format

All integers are little-endian unless stated otherwise.

## SD card

The card is an MBR disk with two primary partitions:

| Partition | Contents | Notes |
|-----------|----------|-------|
| 1 | FAT32 firmware partition | contains `EB.DAT`, `MM.DAT`, `RG.DAT`, `SS.DAT` |
| 2 | 303 MB unformatted/blank | starts with `FujitsuTEN_GAVN\0` then `0xFF` |

The first partition starts at LBA 63 on the original card. The FAT32 cluster
size is 32 KiB. Deleted iGO map files (`BASEMAP.FBL`, `CANADA.FBL`,
`NORTHA*.HNR`, `USA_*.FBL`) are still present as orphan directory entries in
the FAT32 image.

## DAT header (512 bytes)

| Offset | Size | Meaning |
|--------|------|---------|
| `0x00` | 4 | magic: `tObE`, `nIaM`, `sOgR`, `pAnS` |
| `0x04` | 4 | sparse CRC-32 checksum |
| `0x08` | 4 | load base address |
| `0x0C` | 4 | image size (`filelen - 512`) |
| `0x10` | 4 | flags |
| `0x14` | 16 | product string, e.g. `11G-AVN_CBU_DA` |
| `0x24` | 1 | type: EB `0x01`, RG `0x02`, MM `0x10`, SS `0x20` |
| `0x25` | 1 | `0x51` |
| `0x26` | 6 | build/date bytes |
| `0x2C` | 468 | padding (`0xFF` or `0x00`) |

`image = file[512:]`.

## Image preamble

| Offset | Meaning |
|--------|---------|
| `0x00` | 64-byte section header (16 dwords) |
| `0x40` | `ECEC` record |
| `0x44` | ROMHDR virtual address |
| `0x48` | ROMHDR image offset |

`ROMHDR image offset = ROMHDR virtual address - base`.

SS.DAT has a zero ROMHDR pointer and no filesystem table.

## ROMHDR

The ROMHDR is 84 bytes: 17 dwords plus CPU/extension fields. The fields used
by this toolkit are:

| Field | Offset | Meaning |
|-------|--------|---------|
| 2 | `+0x08` | physfirst / base |
| 3 | `+0x0C` | physlast = base + image size |
| 4 | `+0x10` | number of modules |
| 12 | `+0x30` | number of files |

The module TOC starts at `ROMHDR + 84`.

## Module TOC entry (32 bytes)

Parsed as 8 dwords. The fields used here:

| Index | Offset | Meaning |
|-------|--------|---------|
| 3 | `+0x0C` | module size |
| 4 | `+0x10` | name pointer |
| 7 | `+0x1C` | data pointer |

Module names are NUL-terminated ASCII at `name_ptr - base`.

## FILES entry (28 bytes)

Parsed as 7 dwords:

| Index | Offset | Meaning |
|-------|--------|---------|
| 0 | `+0x00` | attributes |
| 3 | `+0x0C` | size |
| 4 | `+0x10` | size (duplicate) |
| 5 | `+0x14` | name pointer |
| 6 | `+0x18` | data pointer |

The files table starts at `ROMHDR + 84 + nummods*32` and has
`numfiles*28` bytes.

`data_off = data_ptr - base`. `name_off = name_ptr - base`.

## Checksum

The checksum at DAT header `0x04` is a standard reflected CRC-32
(polynomial `0xEDB88320`, init `0xFFFFFFFF`, final XOR `0xFFFFFFFF`) computed
only over the first 4 bytes of each 4096-byte block of the image. Blocks at
the end shorter than 4 bytes are zero-padded.

`tools/gavn.py verify` recomputes this. `replace`, `add`, and `patch-crc`
rewrite it automatically.

## Add safety

Appending a new FILES entry is only safe when the bytes after the existing
FILES table belong to the FILES table itself (file data/names or zero
padding). `tools/gavn.py info` reports `add safe: yes/no`.

- MM.DAT: safe. The table ends at the image end and the image has free space.
- RG.DAT and EB.DAT: unsafe. They have unowned trailing data after the table.
- SS.DAT: no table.

`add` rebuilds the FILES table and copies current file data/names to the end,
which supports repeated additions. `replace` never moves existing data: it
patches in place when the new file fits, otherwise appends the new data and
updates the pointer.

## Known bases and counts

| Image | Base | Modules | Files |
|-------|------|---------|-------|
| EB | `0x88000000` | 1 | 0 |
| MM | `0x8a900000` | 141 | 31 |
| RG | `0x96700000` | 4 | 2 |
| SS | `0x96a00000` | 0 | 0 |
