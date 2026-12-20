# The ESP32 bridge

Two ESP32 boards (classic ESP32: Bluetooth Classic is needed). Each runs
ESP-IDF v6.1.1 with Bluedroid. Formats and wiring are in
[protocols.md](protocols.md).

## Why two boards

An ESP32 can't be an A2DP sink (towards the phone) and an A2DP source
(towards the head unit) at the same time. So one board does each job, and
I2S carries the audio between them.

## Phone side (`bridge/phone`, "phone-2.0")

- Shows up as a Bluetooth speaker: A2DP sink, AVRCP controller and target
  (for absolute volume).
- Pairs "just works" (no PIN, as the earlier firmware did). Remembers the
  last phone (NVS `phone`) and reconnects to it.
- Decoded PCM goes to a 64 KB ring buffer (Bluetooth delivers bursts of
  up to ~43 KB), and a writer task copies it to I2S.
  The Bluetooth task never blocks. Other rates are resampled to 44.1 kHz
  (linear interpolation, 16.16 fixed point).
- Track info: registers for TRACK_CHANGED and PLAY_STATUS_CHANGED, and asks
  for title/artist/album on each change. While the album holds nav data
  (`G:`/`R:`) it asks again every second, because a phone may not signal
  TRACK_CHANGED when only the album changes. Otherwise it asks every 15 s.
- Sends link messages (STATE, TITLE, ARTIST, ALBUM) and executes KEY
  commands as AVRCP passthrough.

## Car side (`bridge/car`, "car-2.0")

| File | Job |
|---|---|
| `main.c` | start-up, steering-key mapping, 5 Hz metadata update |
| `bt.c` | A2DP source + AVRCP target towards the head unit |
| `audio.c` | I2S slave in → ring → A2DP source data callback, drift control |
| `navdata.c` | builds title / artist / album (host-tested in `test/`) |
| `gps.c` | u-blox M10 over UART2: UBX-only, NAV-PVT at 1 Hz until the first fix then 5 Hz, NAV-SAT once a second |
| `phone.c` | the link to the phone side; reset/boot control; flashing pass-through |
| `avlog.c` | flight recorder of what the head unit sent over AVRCP (NVS, survives power-off) |
| `config.c` | NVS settings |
| `console.c` | USB console commands |

### Finding and keeping the head unit

- **First time:** the car side discovers devices and connects to the first
  that looks like a car audio sink:
  - it has an audio major class or the rendering service bit;
  - it isn't the phone-side board;
  - signal is stronger than −70 dBm, or −90 dBm if it's named
    "CAR MULTIMEDIA" (the 11G-AVN's name).

  It pins that address in NVS (`car`).
- **After that:** it only pages the pinned unit, every 4 s while
  disconnected. A 15 s watchdog clears a connection attempt that hangs.
- `~car forget` unpins it; `~connectable` lets a new unit connect to us.
- Pairing: IO capability "display yes/no" with auto-confirm, and a fixed
  legacy PIN (`~pin`, default 0000) for units that ask for one.

### Streaming

When the A2DP link is up, the car side checks the source is ready and
starts the stream. It restarts the stream if it stops without the head unit
having asked (suspend). The data callback pulls from the audio ring. If the
phone side is silent, the ring is fed zeros by its I2S clock, so the head
unit never sees a stalled stream.

### Track info (AVRCP target)

The head unit's Parrot module should ask for GetElementAttributes and
GetPlayStatus. Stock Bluedroid rejects these as a target. The patch in
`bridge/patches` routes them to three weak hooks the car side implements:

- `esp_avrc_tg_soekul_elem_attr`: copies the prepared title, artist, album
  (other attributes are left out).
- `esp_avrc_tg_soekul_play_status`: playing or paused.
- `esp_avrc_soekul_vendor_rx`: logs every vendor-dependent PDU for the flight
  recorder.
- `esp_avrc_soekul_tg_version`: the AVRCP version the target SDP record
  advertises. With cover art enabled, stock advertises 1.6 plus a browsing
  channel while its features say "category 1 only". *In car* (20 Dec 2026),
  with that record, the head unit (its controller is 1.4+ with browsing)
  connected AVRCP, sent PLAY and never asked for metadata or capabilities.
  The car side now offers 1.3 (no browsing) by default; `~avrcp 1.3|1.4|1.5|1.6`
  switches it without reflashing (saved in NVS key `avrcp`).
- `esp_avrc_soekul_rc_wait_ms` / `esp_avrc_soekul_rc_initiated`: how long the
  head unit gets to open AVRCP itself after the audio stream opens (stock
  3.5 s, now 20 s, `~rcwait`), and a log entry when the bridge opens it
  instead. *In car* AVRCP came up 3.7 s after audio, which means the bridge
  opened it. A car kit that opens AVRCP itself reads the peer's SDP record
  first; with a phone (which the head unit connects to) it showed titles.
  `~avlog` says "bridge opened AVRCP itself" if the head unit still doesn't.

The car side also:

- registers VOLUME_CHANGED, TRACK_CHANGED and PLAY_STATUS_CHANGED as
  notification capabilities, and answers each registration with an INTERIM;
- sends TRACK_CHANGED (at most once a second) whenever the strings change,
  so the head unit asks again.

`nm` on the built ELF confirms the three hooks resolve to the car side's
code, not the weak defaults.

### Steering keys

AVRCP passthrough from the head unit:

| Code | Key | Action |
|---|---|---|
| 0x44 | PLAY | phone PLAY, and start the stream |
| 0x46 / 0x45 | PAUSE / STOP | phone PAUSE |
| 0x4B | FORWARD | NEXT |
| 0x4C | BACKWARD | PREV |

### Flight recorder

`~avlog` prints the last 48 AVRCP events:

- connects and disconnects;
- each PDU the head unit sent, with its name;
- what we answered.

The previous session that saw the car is kept separately (`avprev`), so a
log from a drive survives the next power-up on the bench. Flash writes are
rate-limited.

## Building and flashing

ESP-IDF v6.1.1 with the patch applied:

```sh
git -C $IDF_PATH apply /path/to/repo/bridge/patches/esp-idf-v6.1.1-avrc-tg-metadata.patch
make bridge                         # builds into build/esp/{car,phone}
make flash-car PORT=/dev/ttyUSB0    # the car side is the one on USB
make flash-phone                    # through the car side (tools/flash_phone.py)
make flash-phone FULL=1             # first time after the old firmware: bootloader + partitions too
```

The partition tables match the earlier firmware (`nvs` at 0x9000), so the
pinned car, the phone and the Bluetooth bonds survive a reflash.

`bridge/tools/monitor.py 30 --send "~status"` watches the console without
resetting the board.
