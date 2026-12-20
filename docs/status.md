# Status

As of release 51.0829 (program 4.83), December 2026.

## Verified in the car (earlier releases)

- Card updates install and boot with a replaced movie; BCD versions; same-size DATs.
- Touch on `onPress`; the dead right quarter of the panel.
- Reverse camera chroma key and EXIT.
- INFO › BLUETOOTH (02783) opens mode 71 when sent at the right time.
- Music plays through the bridge.

## Verified on the desk only (this rewrite)

- `gavn`: 13 unit tests; a card built from the stock image passes `verify`
  (all four DATs at 51.0829, checksums OK, only the allowed windows changed).
- UI: 90 scripted checks against the native model, plus a visual review of
  every screen.
- Bridge: both firmwares build against the patched ESP-IDF; link protocol and
  navdata host tests pass; the three AVRCP hooks resolve to the car side's code.
- Phone page: script syntax checked; logic unchanged from the version used
  in the car except the route/turn fixes.

## To test in the car

1. **Start-up:** no caution screen; the shell appears directly (the caution
   is agreed to in the background within ~half a second).
2. **Bluetooth menu:** MORE › BLUETOOTH reaches the device list (the
   SYSTEM page shows the walk's trail if not). Test 20 Dec: INFO opened but
   BLUETOOTH (02783) was ignored three times. The unit greys that button
   out (InTop 7 = 3), e.g. while moving; SOEKUL now reads it and says so,
   and the trail ends with `bt<attr>`.
3. **Pairing the new bridge firmware:** the pairing popup shows the
   name/PIN; the bridge pins the car.
4. **Track info:** the MUSIC page shows the phone's song title and artist
   through the bridge. `~avlog` after the drive shows what the head unit
   asked. Test 20 Dec (AVRCP 1.6 offered): it asked nothing at all.
   Second test 20 Dec (1.3, head unit opens AVRCP): it asked capabilities,
   play status and track info once; registrations were refused (fixed:
   callback order). Audio dropped out about every 2 s (cause open;
   `~avlog` now records audio trouble per 30 s window).
   Third test 20 Dec: titles shown, no audio trouble logged, GPS first fix
   after 51 s at 9.8-9.9 Hz (3D, 6-7 sats, +-0.4-1.2 m), ~21 track-info
   reads. NAV said "No position yet" (fixed in 0831: parked position went
   stale). The atlas button is gone: the native picture viewer said
   "No data" with MAPS on the card, and the user would rather not use it.
   Fourth test 20 Dec: SYSTEM said "data: none yet": the bridge never sent
   the album at all (attribute-id bug, bugs-found.md), so "stale" was not
   the whole story. Fixed in the bridge (bench: album answered with the
   data). UI 51.0832 also reads the data from artist or title, for a head
   unit that never asks for the album, and shows the raw album and artist
   on SYSTEM. GPS that session: 0 satellites tracked after 60 s (a short
   session; the first fix took 51 s on the drive before).
   Fifth test 20 Dec (0832): position reached NAV; head unit asks for the
   album (52 bytes answered). NAV was only a grid, and updated slowly (40
   track-info reads all drive). 0833: road map of all Victoria, place search
   for ~3000 places, speed auto zoom; avlog now times change -> read.
5. **Nav:** with the bridge's GPS (or the phone page), the NAV page shows
   position and heading; with a route on the phone page, the next turn
   stays on screen.
6. **Phone:** recents → tap a row → the ENTRY page → CALL.
7. **SD update screen** on the next card.

## Unknown

- How to enter mode 80 (picture viewer) in this car. Until then the MAP page
  only works if the unit is already in that mode.
- Whether the draw acknowledgement and handshake were what made BIDs get
  ignored after mode changes.
- When the Parrot module asks for track info (its firmware isn't in the update).
- `fav_com_CauCtl`'s arguments; HfTel mode 3; HfDmn row icon meaning.
- Whether `SharedObject` works on the unit (recent destinations fall back to
  memory only).
- Back-door monitor mode 94.

## Repository history

The first three commits (before the rewrite) contain Toyota's stock DAT
files and other binaries. They are left in history unchanged; the rewrite
removes them from the tree and `.gitignore` keeps them out.
