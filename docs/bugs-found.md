# Bugs found during the rewrite

Found by reading the old code against the stock movie and the ESP-IDF
sources, and by the new tests. All are fixed in this rewrite unless marked.

## Head unit UI (old `night-ui.as`)

| # | Bug | Effect |
|---|---|---|
| 1 | Agreement / caution screens (modes 22–28) were never answered: the UI jumped to its home screen | native side stuck behind an invisible screen; likely why the Bluetooth menu never opened (the car trail started at 26) |
| 2 | `Number()` on zero-padded strings is octal in AVM1 | the one-/two-argument choice was wrong for most BIDs; event values like "08" misread |
| 3 | Alert button table collapsed the stock table's gaps | from ALTMOD 12 on, the wrong or no buttons; every Bluetooth alert 51–71 (incl. 63 "new message") had none, and the native side stayed blocked |
| 4 | No "screen drawn" acknowledgement, no version handshake | stock sends both; BIDs sent right after mode changes were ignored in the car |
| 5 | SMS body thrown away (HfMsg arg 11 taken as an unread count) | texts always empty |
| 6 | HfCon name/address read from the entry-mode slots while connecting | wrong device shown while connecting |
| 7 | HfDmn PRO treated as a flag | "phone + audio" (0) and "audio only" (2) shown as not connected; wrong CONNECT/DISCONNECT |
| 8 | Dial-pad CALL sent 02146 (SEND, only valid mid-call) | dialling did nothing; stock uses 02100 |
| 9 | Modes 108 (speed dial) and 121 (call history) swapped | wrong list under each tab |
| 10 | Mode 109 (the entry a list row opens) ignored | tapping a recent call or contact appeared to do nothing; the native side waited on a page nobody could see *(found during the rewrite's own review)* |
| 11 | Modes 105/128 drawn as a "device" screen | passkey and settings pages misread |
| 12 | Picture slot 1 (`PICFULL.jpg201`) ignored | every other map page never appeared or was acknowledged |
| 13 | Bluetooth-audio CURMOD used as play state | play/pause button wrong; it is a sub-screen number |
| 14 | In-call tone/mic views fell through to a branch whose CANCEL sent 02101 | closing the keypad hung up the call |
| 15 | Call screen took over the reverse camera | incoming call hid the camera while reversing |
| 16 | CD "TRACK" button sent 01104 (scroll title right) | did nothing useful; CD screen also showed Bluetooth titles |
| 17 | Dashed line to the destination drawn 8× too long | line overshot the destination |
| 18 | Map page match by prefix | `Z1` matched `Z13`; wrong folder opened |
| 19 | Boot forced the Bluetooth source (00412) | overrode the source the unit resumed with |
| 20 | STATMOD ignored | blank screen during an SD update; no progress or error |
| 21 | Volume overlay shown while muted | stock hides it |
| 22 | SMS "back" sent 02337 (a cursor key) | back didn't work |
| 23 | GO in the suburb search sent a picture-viewer BID outside mode 80 | "go" after typing a suburb did nothing (the in-car report) |

## Card tools and atlas

| # | Bug | Effect |
|---|---|---|
| 24 | Old DAT tooling could grow a DAT | updater rejects a size change |
| 25 | Atlas pages stride 272 px but drew 258 px of map + a 14 px strip | a 14 px band of every page never shown |
| 26 | No product check | a card could be built from another unit's firmware *(now refused)* |

## Bridge (old Arduino firmware)

| # | Bug | Effect |
|---|---|---|
| 27 | VOLUME_CHANGED registration never answered | strict controllers stop asking for track info |
| 28 | Notification capabilities set before the AVRCP target was initialised | silently discarded |
| 29 | Discovery filter on class of device only | connected to phones as if they were the car |
| 30 | Track info only via the Bluetooth device name (no AVRCP metadata) | name changes aren't re-read while connected: titles stayed blank |
| 31 | Phone-side state scraped from log lines | broke whenever a log message changed |
| 32 | GPS configure failure left the UART at 9600 | the module, already at 115200, was never read |
| 33 | The phone page's coordinates parsed with `sscanf("%f")` into 32-bit floats | ~1.5 m of error at the 5th decimal |

Found in the new code during the rewrite and fixed before commit:

- `Number()` octal parsing (as in UI #2), caught by the BID-form test.
- Listeners registered inside an immediately invoked function never existed
  (JPEXS miscompiles them), so no events at all reached the UI.
- The Bluetooth walk recorded its state after sending, so a synchronous reply
  overtook it, and a stale walk swallowed later mode changes.
- A fixed-depth map clip replaced the NAV text fields.
- A global `W` (the walk) overwrote the layout width `W`.
- **The data string never reached the head unit.** The track-info hook
  switched on `ESP_AVRC_MD_ATTR_*`, which are bit flags (title 1, artist 2,
  album 4), while the stack passes AVRCP attribute ids (1, 2, 3). Album
  requests (3) got nothing and the data went out as the track number (4).
  Titles worked only because title is 1 in both. Every "no GPS" on NAV traced
  back to this (SYSTEM page: "data: none yet"). Found with the PC as the
  AVRCP controller and the new per-attribute avlog entries.
- The NAV page said "No position yet" with a good bridge fix: the head unit
  passes the album to the movie only when it changes, so a parked car's
  position arrived once and went "stale" after 10 s. The position now stays
  valid while the latest data string carries one (the bridge drops it itself
  when its fix is over 2 s old).
- Audio dropouts every couple of seconds (car and bench): Bluedroid's A2DP
  source queues up to 27 packets while the link is busy, and allocated 4 KB
  for each (110 KB) with ~84 KB of heap free. Every short link pause ran the
  heap dry (44 bytes left), which turned into seconds-long stalls. On top,
  the car side skipped ahead after each pause, throwing away the audio the
  stack was about to catch up on. Fixed: 1200-byte packet buffers (patch;
  the packet size follows the buffer), skip only when the ring is full,
  target fill 46 ms. Bench: lowest heap 19.5 KB instead of 44 bytes.
- The car side registered its AVRCP target callback after `esp_avrc_tg_init`.
  Init finishes on the BT task, so the "init done" event (where the
  notification capabilities are set) could be lost: `notify OFF`, and the
  stack refused the head unit's PLAY_STATUS / TRACK_CHANGE registrations.
  *In car*: it read track info once and never again (no position on the map).
- The phone side's 16 KB audio buffer overflowed several times a minute
  (Bluetooth delivers bursts of up to ~43 KB), which would be heard as small
  skips. Found on the bench after flashing; now 64 KB, 0 drops.
- With a phone streaming 48 kHz, the phone side re-clocked the I2S link while
  the car side encoded at 44.1 kHz: ~9% slow audio and a flooded buffer. Now
  resampled.

- The car side lost the phone page's turn and position whenever the page sent
  a route message. The turn arrow blinked off 2 s in every 6. Now kept with
  its own timestamp (`navdata.c`, host-tested).
- An old-style turn distance (`"1.2km"`) rendered as `0 m`.
- Bluetooth status prints could interleave with esptool traffic while
  flashing the phone side through the car side.

## AVRCP dropped mid-drive, never reopened (drive 6, 51.0834)

The head unit closed the AVRCP control link 58 s into the drive while A2DP (the
music) stayed up. The bridge opened AVRCP only once, after A2DP connected, so for
the rest of the drive no track info reached the movie: SYSTEM showed 8 updates in
all and the first one's data string (`G:` with no position) stayed on screen.
Fix: `esp_avrc_soekul_reopen_rc()` (stack patch, `BTA_AvOpenRc` on the live
handle); `bt_tick` calls it 3 s after such a drop, then every 10 s (30 tries),
logged as "bridge reopened AVRCP". Also: the GPS log now keeps the last session
in the car apart, so plugging the board into a PC no longer replaces it.
