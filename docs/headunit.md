# Update card and DAT format

Everything here is implemented in `headunit/gavn` and checked by
`headunit/tests/test_gavn.py`.

## The card

The stock update card is MBR-partitioned with one FAT32 partition at byte
offset 32256 (sector 63). Its root holds only `EB.DAT`, `MM.DAT`, `RG.DAT`
and `SS.DAT`. (`MM_PRO.exe` also knows a `BluetoothVUP\BTMDL.plf` path for
Parrot module firmware; the stock card has none.) With a card inserted, the
unit compares versions, asks, installs, and reboots.

`python3 -m gavn build` takes an image of the **stock** card and writes a new
image:

- `MM.DAT`: `Contents_10GAVN.swf` is replaced by the SOEKUL movie, in place.
- All four DATs: the release version, program version and date are stamped.
- Checksums are recomputed.
- `MAPS/` is copied onto the FAT partition (with mtools), if given.

Then every DAT is re-read from the new image. It must be the stock file except
in the allowed windows: the header's checksum, version and date fields; the
movie's file record and data in MM; the `gavn_version.dat` fields. `gavn
verify` repeats those checks on any image.

The stock image must be clean (checksums OK) and for product
`11G-AVN_CBU_DA`; anything else is refused.

## DAT layout

| Offset | Size | Field |
|---|---|---|
| 0x00 | 4 | magic: `tObE` (EB), `nIaM` (MM), `sOgR` (RG), `pAnS` (SS) |
| 0x04 | 4 | checksum (below) |
| 0x08 | 4 | image base virtual address (e.g. 0x8C000000) |
| 0x14 | 16 | product, `11G-AVN_CBU_DA` |
| 0x26 | 2 | release version, BCD: `08 29` → shown as `51.0829` |
| 0x28 | 3 | build date, BCD `YY MM DD` |
| 0x200 | … | the image |

**Checksum:** CRC-32 over only the first 4 bytes of each 4 KiB block of the
image. A change elsewhere in a block doesn't change it, which is why the tool
recomputes it from scratch rather than trusting a diff.

**Image:** a Windows CE ROM image. At the image's ROMHDR pointer is the table of
modules and files. A file entry gives its virtual address and size; the bytes
are stored uncompressed when the entry's compressed flag is clear (true for
the movie). `gavn files MM.DAT` lists them; `gavn extract` pulls one out.

**Replacing a file** happens in place. The new movie must fit in the space the
stock one used (1.5 MB; SOEKUL's is ~80 KB). The rest of the old slot is zeroed,
and the entry's size becomes the new length. The DAT never grows: the in-car
updater rejects a DAT whose size differs from the version it expects. Older
tooling that appended data broke this.

## Versions

| Where | Format | Example |
|---|---|---|
| header 0x26 | 2 bytes BCD | `08 29` |
| header 0x28 | `YY MM DD` BCD | `26 12 20` |
| MM/RG `gavn_version.dat` 0x12 | program version, BCD `major minor` | `04 83` |
| `gavn_version.dat` 0x14 / 0x17 | date `YY MM DD`, time `HH MM` BCD | |

`headunit/release.json` holds the next release:

```json
{"header": "0829", "program": "4.83", "date": "2026-12-20", "time": "12:00"}
```

Every digit must be 0-9. A version like `080A` (hex digits in a BCD field)
was accepted by the updater, but left the unit asking for the card on every
boot until a valid version was installed. `Release` refuses such values. Each
new card needs a higher version than the installed one, or the unit offers
nothing.

## The movie inside

`Contents_10GAVN.swf` in MM.DAT. Stock: uncompressed SWF 8, 480×272, 10 fps,
magenta (#FF00FF) background. The magenta is the camera chroma key, see
[native-interface.md](native-interface.md). SOEKUL's movie is SWF 8, 20 fps,
dark background, one frame.
