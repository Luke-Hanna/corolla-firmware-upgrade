# Building, testing, installing

## Requirements

| For | Needs |
|---|---|
| card tools (`gavn`) | Python 3.9+; `mtools` to add the map atlas |
| UI | Java 17+, JPEXS FFDec 26.5.0 (`tools/get-ffdec.sh`, or set `FFDEC=/path/ffdec.jar`) |
| UI tests / simulator | Ruffle desktop (`RUFFLE=/path/ruffle`, default `~/toyota-gavn-usb-package/ruffle`) |
| map atlas | Python 3 with Pillow; network once (tiles are cached) |
| bridge | ESP-IDF v6.1.1 + `bridge/patches`, a C compiler for the host tests |
| flashing the bridge | `pyserial`, `esptool` (both come with ESP-IDF) |

## Tests

```sh
make test          # all of the below
make test-gavn     # DAT / version / build checks on synthetic data (+ the stock card if GAVN_STOCK_CARD is set)
make test-bridge   # link protocol, navdata, skip codes; with build/route/route.bin also the router
                   # (300 trips against Dijkstra) and a simulated drive with guidance
make test-ui       # builds the test movie, runs it in Ruffle, checks every PASS/FAIL line
```

The UI tests drive the real movie against `sim/native.as`. They cover:

- every screen;
- the Bluetooth walk, including retries and agreement screens;
- alerts (every ALTMOD in the table gets its buttons);
- calls (answer / end / tones without hanging up), the entry page;
- radio, sound, the map atlas (both picture slots);
- the data-string parser;
- that every BID the UI sends is in the stock argument form.

## The card

1. Make an image of the **stock** update card once and keep it:
   `sudo dd if=/dev/sdX of=sd-original.img bs=4M status=progress`, then
   `cmp` it against the card.
2. Bump `headunit/release.json`: `header` must be higher than the installed
   version, with BCD digits only.
3. `make atlas` (optional, slow the first time), then
   `make card STOCK=/path/sd-original.img`. This builds the UI, writes
   `build/card-<version>.img`, and runs `gavn verify`.
4. Write the image to the card. Unmount it first.
   - Usually: `make sd DEV=/dev/sdX`. It writes only the 4 MiB chunks that
     differ from the image last written (`build/sd-last`), after checking
     those chunks on the card still hold that image. It saves them first
     (`SD_BACKUP`, restore with `tools/sdwrite.py --restore`) and reads them
     back. About a minute; 0830→0831 was 17 chunks in 14 s.
   - The first time, or if `make sd` refuses: the full copy,
     `sudo dd if=build/card-0833.img of=/dev/sdX bs=4M conv=fsync status=progress`,
     then `echo build/card-0833.img > build/sd-last`.
   **Check `/dev/sdX` with `lsblk` first.** `sdwrite.py` refuses any device
   that is not exactly the image's size, but `dd` destroys whatever it's given.
5. In the car: insert the card with the engine running. Accept the update,
   wait for the reboot, and remove the card when asked.

`gavn` refuses to build from a stock image that is not clean or not an
11G-AVN_CBU_DA, and refuses to overwrite an existing output.

Other `gavn` commands, run from `headunit/`:

```sh
python3 -m gavn info MM.DAT                 # header, versions, checksum state
python3 -m gavn files MM.DAT                # files in the ROM image
python3 -m gavn extract MM.DAT out/           # every uncompressed file (the movie among them)
python3 -m gavn card-extract sd.img out/    # the four DATs from a card image
python3 -m gavn verify card.img --stock sd-original.img [--ui soekul.swf]
```

## Building on another machine

`make sd` needs the image last written to the card (`build/sd-last`). To carry it
without 4 GB: `tools/carddelta.py make --base <stock> --image build/card-NNNN.img
--out card-NNNN.delta` (only the changed 4 MiB chunks, ~80 MB), then on the other
machine `tools/carddelta.py apply --base <stock> --delta card-NNNN.delta --out
build/card-NNNN.img` and `echo build/card-NNNN.img > build/sd-last`. The result is
checked byte for byte (sha1). Copy `build/maps/roads.as` and `places.txt` too:
then no OSM extract is needed for the card.

## Turn-by-turn (the bridge's route image)

```sh
make roads                      # the movie's map and build/maps/places.txt (the place order)
make route                      # build/route/route.bin (~3.2 MB, a few minutes) + test trips
make test-bridge                # router and guidance checks on that image
make flash-car                  # app + the partition table with the "route" partition
make flash-route                # the image alone, at 0xD0000
```

Rebuild the movie and the route image from the same `make roads`: the UI sends
place indexes, and the bridge reports its list's version in `N:`; a mismatch shows
on NAV. Partitions (`bridge/car/partitions.csv`): app 768 KB, route 3.2 MB; NVS
stays at 0x9000, so the pinned car and the Bluetooth bonds survive.

## The map atlas

```sh
python3 headunit/maps/build_atlas.py --out build/atlas --cache ~/.cache/soekul-tiles [--offline]
```

- Pages are 480×272 Web Mercator JPEGs, cut from OpenStreetMap tiles.
- Attribution is drawn on the page itself; the full height is map.
- Coverage: Melbourne at zoom 11–14; Sydney, Brisbane, Perth and Adelaide at
  12; Australia at 5–6. About 1100 pages.
- Tiles come from tile.openstreetmap.de, fetched slowly (`--delay`) and
  cached. `--offline` uses only the cache. Respect the tile server's usage
  policy: this is meant for a one-time personal download.

## The phone page

`phone/soekul-nav.html` is a single file with no dependencies. Open it on the
phone from any HTTPS host (location needs HTTPS), or from a local file. Load
music, type a destination, press START.
