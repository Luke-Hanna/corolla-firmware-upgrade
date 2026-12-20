# Lessons learned

Things that cost time, and the rule that came out of each.

## The head unit

- **BCD versions only.** `080A` was accepted by the updater and then left
  the unit asking for the card at every boot. `Release` validates every digit.
- **Same-size DATs.** The updater compares sizes. Replace files in place,
  never append.
- **The checksum only covers 4 bytes per 4 KiB block.** A broken image can
  still "pass", so `gavn verify` compares against stock window by window.
- **The old repo's working copies of the stock scripts had patched
  `STR_FRAME_*` values.** Those are frame labels, not text, and patching
  them broke whole screens. Read stock behaviour from an untouched export.
- **The native side waits for answers.** Agreement screens (22–28) and
  alerts (ALTMOD ≠ 0) block it until a BID answers them. A UI that shows
  something else instead leaves the unit stuck. The first pairing attempt
  in the car died exactly there (trail started at mode 26).
- **Argument form matters.** `MFExt.command(bid)` and
  `MFExt.command(bid, 0)` aren't interchangeable. The wrong one is silently
  ignored. Copy the stock form for every BID (a test enforces it).
- **Don't trust names in the stock code.** CURMOD isn't a play state.
  HfMsg argument 11 isn't an unread count, it's the body. 01104 isn't
  "track", it scrolls the title right. Read what the stock screen *does* with
  a value, not what it's called.
- **A row in a phone list opens a page** (mode 109) that waits for CALL,
  DELETE, SPEED DIAL or BACK. Every native page needs a screen, or at least
  a way out.
- **Only x < 360 is touchable** on this unit's panel.

## ActionScript 2 on this player (and JPEXS)

All of these pass a desktop glance and fail in use:

- `Number("04304")` is **2244**: a leading zero means octal in AVM1. BIDs
  and event values are zero-padded strings. Use `parseInt(s, 10)` or
  `parseFloat(s)` everywhere.
- JPEXS's compiler:
  - rejects `var a = 1, b = 2;`;
  - rejects numeric keys in object literals (`{1: "x"}`);
  - **silently miscompiles** an immediately invoked function
    `(function () {...})()`. Listeners registered inside one never existed.
- Device-font text inside a masked clip disappears.
- `createEmptyMovieClip(name, fixedDepth)` replaces whatever is at that
  depth, including a text field. Use `getNextHighestDepth()`.
- An object named `W` clobbered the layout constant `W`. Everything shares
  one namespace. Prefix every module's globals.
- If state is recorded *after* sending a command, a synchronous reply
  overtakes it. Record first, then send.

## Bluetooth and the bridge

- Stock Bluedroid can't answer GetElementAttributes as an AVRCP target. The
  head unit asks, gets "not implemented", and shows nothing. A small
  Bluedroid patch with weak hooks fixed it without forking the stack.
- Watch the heap while streaming, not at idle. Idle had 84 KB free; a link
  pause filled Bluedroid's A2DP queue (27 x 4 KB) and left 44 bytes. Bigger
  app buffers make it worse; smaller stack packets fixed it.
- Let the car open AVRCP. Bluedroid opens it itself 3.5 s after the audio
  stream; the head unit then never read our record and used us as a plain
  remote (PLAY only). Check `~avlog` for who opened it.
- What the target's SDP record claims decides whether a car asks for track
  info at all. A 1.6 record with a browsing channel but only category 1
  features got no metadata request from the head unit; offer 1.3 first.
  Read the record from a PC (raw SDP over L2CAP PSM 1) to see what's really
  advertised.
- Register every notification the controller asks for and answer it with an
  INTERIM (VOLUME_CHANGED too). Strict controllers drop metadata support
  after one unanswered registration.
- Set the notification capabilities *after* `esp_avrc_tg_init`, or they're
  silently discarded.
- Filter discovery by what the device *is* (audio sink class / rendering
  service, signal strength), and pin the first match. A loose filter
  connected the car side to phones.
- The head unit's Bluetooth is a Parrot module driven by `AT*P…` text
  commands from `MM_PRO.exe`. The stock software asks it for element
  attributes (`AT*DGED`) and play status (`AT*DGPS`). When to ask is decided
  in the Parrot firmware, which isn't in the update files.
- Phones may stream at 48 kHz. The I2S link must stay at one rate, so the
  phone side resamples. Re-clocking the link instead made the car side play
  9% slow and overflow.
- Keep coordinates as integers (1e-7 degrees, as UBX gives them) or text.
  A 32-bit float holds only ~7 digits: 144.96310 is off by up to ~1.5 m.
- When a UART device fails to configure, leave the port at the baud you
  expect it to be at next, not at the probe baud.
- Keep the phone side's logs and the link on one UART with a framed protocol,
  and let the car side forward non-message lines to USB. One cable then shows
  both boards.

## Process

- Verify on the desk first: the simulator, the tests, `gavn verify`. Every
  car test should have a written expectation of what the screen shows.
- Keep a flight recorder in NVS. Many questions were only answerable from
  what the head unit actually sent during a drive.
- Back up the card byte for byte before writing it, and verify the backup.
- Check what crosses an interface with the far end in the loop. A PC as the
  AVRCP controller (`busctl` on the BlueZ player, plus the bridge's avlog)
  showed in one run that the album went out as the track number: a constant
  from the wrong numbering (ESP bit flags vs AVRCP ids) that no test caught.
