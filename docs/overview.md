# How SOEKUL fits together

## The head unit

Fujitsu TEN 11G-AVN, product string `11G-AVN_CBU_DA` ("Display Audio"),
in a 2014 Corolla. Inside: a Renesas SH7724 running Windows CE 5.0.

- The native programs (`MM_PRO.exe` and others) run the radio, CD, Bluetooth,
  hands-free, camera and the update process.
- The whole screen is one Flash 8 movie, `Contents_10GAVN.swf`, played by the
  unit's own Flash player at 480×272. The stock movie is 1.5 MB with ~115 frames.
- The two sides talk through two host objects:
  - `MFExt.command(bid[, 0])`: the movie presses a "button" (a 5-digit BID).
  - `ExtendedEvents.fav_com_<Name>`: the native side pushes the state of each
    screen as an event with string arguments.
- The Bluetooth radio is a Parrot module. `MM_PRO.exe` drives it with Parrot's
  `AT*P…` text commands. It asks the phone for track info itself
  (`AT*DGED` element attributes, `AT*DGPS` play status), and the stock movie
  shows whatever title, artist and album arrive.
- Updates come from an SD card with four files: `EB.DAT` (boot), `MM.DAT`
  (the main OS image, which holds the movie), `RG.DAT` and `SS.DAT`.
  [headunit.md](headunit.md) describes the formats.

SOEKUL changes **only** the movie inside MM.DAT, plus the version fields the
updater compares. Everything native is stock.

## The UI

A new movie written from scratch in ActionScript 2: `headunit/ui/src/*.as`,
compiled into a minimal SWF by JPEXS. It owns the screen and draws everything
with the drawing API (no authored symbols). It drives the native side with the
same BIDs, in the same one- or two-argument form, that the stock movie used. See
[ui.md](ui.md) and [native-interface.md](native-interface.md).

Screens: MUSIC (Bluetooth audio), RADIO (FM/AM/CD), NAV (vector map, turn
arrow, places search), MAP (offline map pages through the native picture
viewer), PHONE (keypad, recents, contacts, texts), CALL, SMS, BLUETOOTH
devices, SOUND (EQ, fader/balance), SYSTEM diagnostics. There are also the
takeovers the native side demands: the agreement/caution screens, the software
update screen, the reverse camera and alerts.

## The bridge

The head unit only shows what its Bluetooth link gives it: the A2DP audio and,
over AVRCP, a title, artist and album. The bridge uses those three strings as a
data channel.

- **Phone-side ESP32** (`bridge/phone`): an A2DP sink and AVRCP controller.
  The phone connects to it like a speaker. It decodes the audio to I2S
  (resampled to 44.1 kHz if needed) and sends the phone's title, artist, album
  and play state over a UART line protocol. It also forwards steering-wheel
  keys to the phone.
- **Car-side ESP32** (`bridge/car`): an A2DP source and AVRCP target towards
  the head unit, with a u-blox M10 GPS. It re-encodes the I2S audio, and
  answers the head unit's track-info requests with:
  - title, artist: the phone's song;
  - album: `G:lat,lon,heading|T:turn|M:playing~title~artist` (and `R:` route
    points), built from its own GPS, or from the phone page's position if it
    has no fix.

  This needs a small ESP-IDF patch (`bridge/patches`): stock Bluedroid
  can't answer GetElementAttributes as a target.

The SOEKUL UI reads the album string ([protocols.md](protocols.md)) and draws
the position, route and next turn. If the bridge is absent, a phone connected
directly with `phone/soekul-nav.html` open sends the same string itself.

```
 phone ──A2DP/AVRCP──▶ phone side ──I2S + UART──▶ car side ──A2DP/AVRCP──▶ head unit ──events──▶ SOEKUL UI
   ▲                    (sink)                    (source, GPS)
   └──────────────── KEY PLAY/PAUSE/NEXT/PREV ◀── steering keys (AVRCP passthrough) ◀──┘
```

## Where things stand

[status.md](status.md) lists what has been verified in the car, what has only
been verified on the desk, and what is unknown.
