# The movie ↔ native interface

Everything the UI movie can do on this unit, found by reading the stock
movie's scripts. Those are JPEXS exports of `Contents_10GAVN.swf`: frame_1's
DoAction scripts define the constants, the BID table and every event handler,
and the per-frame scripts are the individual screens. Unless something is
marked *in car*, it comes from the stock code, not from observation.

Full tables: [reference/bids.md](reference/bids.md) (every BID and its form)
and [reference/events.md](reference/events.md) (every event's argument order).

## Host objects

**`MFExt.command(s)` / `MFExt.command(s, 0)`.** The only way to the native side.
`s` is a string: usually a 5-digit BID, sometimes a protocol string (below).
The second argument, when present, is always the number 0. **The form
matters:** a BID sent in the wrong form is silently ignored (*in car*: with
the wrong form, PAIR, CONNECT and device select did nothing).

- One-argument BIDs (stock form): 00000, 00001, 00300, 00400, 00401, 00417,
  00418, 00500–00511, 00520–00524, 00700–00712, 00721–00726, 01100–01119,
  02126, 02133, 02134, 02247, 02324, 02700–02799, 04100–04131, 04200, 04300–04306,
  04900, 04901, 05000–05004, 05300–05302.
- Everything else takes `, 0`. A few BIDs appear both ways in stock (00000;
  02200 is one-arg only as "back" on two screens). SOEKUL uses the majority
  form. `U_one_arg` in `00-core.as` is the rule, and a UI test checks every
  BID the UI sends against it.
- `MFExt.doGC()`: stock calls it every 60th tick and after heavy redraws.

**`ExtendedEvents.fav_com_<Name>`.** One broadcaster per event. Attach an
object with `onEvent` via `addListener`. All arguments are **strings**. The
picture viewer's event is `fav_com_StsUpdPicture` (`fav_com_StsUpdPct` does
not exist). `fav_com_CauCtl` is registered by stock but has no handler, and its
arguments are unknown.

**Images.** `loadMovie("PICFULL.jpg200")` / `"PICFULL.jpg201"` are the picture
viewer's two slots. `ALBUMART.jpg300` is album art; stock only uses it for
iPod/USB, never Bluetooth. `OPENING.jpg400` is the opening logo.

**Not used by stock:** `Key`, `fscommand`, `getURL`, `SharedObject`,
`LoadVars`, `XMLSocket`. Their availability on the unit is unverified. SOEKUL
uses `SharedObject` (recent destinations) inside try/catch only.

## Protocol strings

| String | When | Meaning |
|---|---|---|
| `"SWF Version Start"`, `"XX.0300 11/03/10 0:00"`, `"SWF Version End"` | once at load | version handshake |
| `"100"+ANMREQ+pad2(PICMOD)+MLTMOD+SMLMOD+pad2(ALTMOD)+pad3(DSPMSG)+SALMOD` | after the Com event changed the screen, raised an animation request, closed the camera, or brought a new ALTMOD or DSPMSG | "screen drawn" acknowledgement (prefix `120` during a slide animation) |
| `"[FLX]-->pct:0)"+serial` / `"[FLX]-->pct:1)"+serial` | picture slot 0/1 loaded | picture acknowledgement |
| `"300"+n`, `"301"+n`, `"302"+n` | text scroll start/stop/end | stock's scrolling titles (SOEKUL doesn't scroll) |

SOEKUL sends the handshake at boot and the draw acknowledgement with the same
triggers as stock. The old custom UI sent neither. Whether the native side
waits for them is unknown, but BIDs sent right after a mode change were
ignored *in car* back then.

## Display modes (Com argument 0, DSPBAS)

The native side decides which screen is current and says so in every
`fav_com_StsUpdCom` (60 arguments). The values are strings.

| DSPBAS | Screen | SOEKUL |
|---|---|---|
| 1–3 / 4 | FM / AM | RADIO |
| 5 / 6 | CD / MP3 disc | CD |
| 7–16 | iPod, USB, AUX, … | NATIVE fallback |
| 17 / 18 | Bluetooth audio / audio off | MUSIC |
| 20 | sound settings | SOUND |
| 21 | opening animation | ignored |
| 22–26 | agreement / caution screens | answered automatically, not shown |
| 28 | agreement progress | AGREE takeover |
| 27 | reverse camera | CAMERA takeover |
| 30–47 | per-source settings | NATIVE fallback |
| 50 / 71 | INFO menu / INFO › Bluetooth | steps of the Bluetooth walk |
| 51–74 | other INFO pages | NATIVE fallback |
| 80 | picture viewer | MAP (map atlas) |
| 100 | Bluetooth device manager | BLUETOOTH |
| 101 / 102 | phone dial-in / call | PHONE / CALL |
| 103 | pairing / connecting (slides over the current screen) | pairing popup |
| 105 | passkey change | NATIVE fallback |
| 107 | hands-free preferences | walk step |
| 108 | speed dial ("one-touch dial") | PHONE |
| 109 | entry opened from a list (call / delete / add to speed dial; HfCnf) | ENTRY |
| 120 / 121 | phone book / call history | PHONE, CONTACTS / RECENT |
| 123 / 126 | message inbox / message reader | PHONE TEXTS / SMS |
| 128 | Bluetooth settings (unit's own name, passcode, phone/player on/off) | NATIVE fallback |

The internal `N_MODE_*` numbers in the stock code differ from DSPBAS from 110
up. Don't use them.

### Other Com arguments

| # | Name | Use |
|---|---|---|
| 8 | ALTMOD | 0 = no alert, else an index into the alert table |
| 17 | STATMOD | 2 needs the card, 3 installing (STATINF1 25 = step 0 PWR … 6 IPL, STATINF2 26 = percent), 4 done (STATINF1 0 OK / 1 NG), 5/6 applying |
| 19 | D_NMOD | 0/2 day, 1/3 night (SOEKUL stays dark) |
| 23 | DSPMSG | native message number; the text comes in `fav_com_StsUpdMsg` |
| 39 | RTCTIM | `"HH:MM"` 24 h (hour may be space-padded); `"**:**"` = not set. 30 CLKAVA 1 = show, 31 CLKTYP 0 = 12 h |
| 49 | MUTE | `"1"` = muted |
| 55 | SDMOUNT | `"0"` = card removed: stock drops loaded pictures |
| 59 | BTAMOD | the Bluetooth-audio sub-screen (1 top, 3 no device, 4 connecting); **not a play state** |

## Alerts (Com ALTMOD, `fav_com_StsUpdAlt`)

While ALTMOD ≠ 0 the native side **waits for an answer**. Its alert table has
72 entries with gaps; the gaps matter.

| ALTMOD | Buttons (one-arg) |
|---|---|
| 1, 2, 3, 5, 7, 8, 10, 11, 51–55, 57–59, 62, 68–71 | 04300 YES, 04301 NO |
| 4, 6, 56 | none (message only) |
| 9, 60, 66 | 04302 CANCEL |
| 61 | 04303 RETRY, 04302 CANCEL |
| 63 (new text message) | 04304 READ, 04305 CALL, 04306 IGNORE |
| 20 / 21 / 22 | 05300 / +05301 / +05302 |
| 12–19, 23–50, 64, 65, 67 | not used |

Text: Alt argument 3 = ALTMOD, 9–13 = lines, 14/15, 17/18, 20/21 = button
labels. SOEKUL draws the native labels when given, else its defaults.

## Agreement screens (DSPBAS 22–28)

The caution screen after start-up, and the screens before Bluetooth or
picture use. Answer with 04100 AGREE (04130 / 04131 for the SD-card variant)
or 04102 back. The text comes in `fav_com_StsUpdAgrTop`, `AgrSde` and `AgrVup`.
SOEKUL answers them automatically and never shows them: 04100 on the
start-up caution (22), 04131 "do not show again" on the SD notice (26), 04102
on 23–25. It waits 400 ms, retries every 1.5 s, and shows the page for a
manual answer only if five tries fail. Mode 28 (progress) is still shown.
The old UI showed its home screen instead. *In car* the first Bluetooth
attempt's trail started at mode 26, which was this screen, unanswered.

## Bluetooth

**Getting to the device manager (100).** No BID opens it directly from audio.
The stock route is INFO 00416 → (50) → 02783 BLUETOOTH → (71) → one of:

- 02784: registered devices (list view);
- 02785: connect phone (select view, phones);
- 02786: connect portable player (select view, audio).

INFO's buttons come with `fav_com_StsUpdInTop` (18 args; 7 = BLUETOOTH
attribute, 17 = its label). Attribute 3 means greyed out: the stock button
still sends 02783 and the unit ignores it (*in car* 20 Dec: three presses,
no mode 71). SOEKUL reads it, presses once, then reports "greyed out".

Each opens mode 100. *In car:* 02784 sent the instant mode 71 arrived did
nothing. SOEKUL waits 700 ms after each mode, retries a door after 2.5 s,
tries the next door, and gives up after 3.5 s without progress. It also
answers agreement screens and alerts on the way.

**Device manager (`fav_com_StsUpdHfDmn`, 59 args).**

- Argument 18 STS_MODE: 0 list, 1 phone select, 2 audio select, 3 detail.
- List view rows: 19–23 names, 24–28 PRO, 29–33 icon attrs.
- Select view rows: 35–39 names, 40–44 PRO, 45–49 icon attrs.
- PRO is an enum: **0 phone+audio connected, 1 phone, 2 audio, 3 none.**
- BIDs (two-arg, only in mode 100):
  - 02213 ADD NEW (pair), 02216–02220 select row;
  - 02214 CONNECT, 02215 DISCONNECT (select views only);
  - 02248 delete, 02249 detail.

**Pairing / connecting (103, `fav_com_StsUpdHfCon`, 18 args).** Argument 0 is
the mode: 0 entry, 1 connecting, 2 phonebook transfer.

- In mode 0: name 1, address 2, passkey 3.
- In mode 1: name **6**, address **7**.
- 15–17 are text lines. 02145 cancels.

## Phone (hands-free)

| Mode | Event | BIDs (two-arg) |
|---|---|---|
| 101 dial | HfDin: 8 0 = phone / 1 = none, 9 matched name, 10 typed number | digits 1–9 = 02102–02110, 0 = 02111, `*` 02112, `#` 02113, clear 02114, **call 02100** |
| 102 call | HfTel: 10 mode (0 incoming, 1 outgoing, 2 talking, 4 mic level, 5 tones), 12 name, 13 number, 16–18 time | answer 02100, end 02101, tones 02136, transfer 02135, close a sub-view 02118 |
| 108 speed dial | HfOdl: rows 23–27 / 28–32 | rows 02119+n |
| 120 contacts | HfPbl: names 31–35, details 49–53 | rows 02119+n |
| 121 recents | HfHst: names 23–27, numbers 28–32, tabs 8/9 | rows 02119+n; 02129 outgoing, 02130 incoming |
| 109 entry | HfCnf: 16 name, 15 number, 13 kind, 12 title; attrs 0 delete, 2 call, 4 speed dial | call 02100, delete 02132, add to speed dial 02144, back 02118 |
| 123 inbox | HfRcv: rows 20–24, dates 25–29 | rows 02301+n, scroll 02322/02323 |
| 126 reader | HfMsg: **11 body**, 12 sender, 13 date, 14 time, 16 subject | read aloud 02327, stop 02328, back 02300, call 02329 |

A row of any list opens mode 109 for that entry; the native side stays there
until one of its buttons is pressed.

Entry: 00411 PHONE, then 02115 opens the lists. 02127–02130 switch list (speed
dial / contacts / outgoing / incoming), and 02116 opens messages. 02118 is back.
The dial pad's call key is 02100 (02146 SEND is only valid in a call).

## Audio sources

| | BIDs | Event |
|---|---|---|
| FM | 00401 (one-arg); seek 00700/00701; presets 00704–00709 | Fm: 25 frequency `" 98.1"`, 27 preset, 34–39 preset labels, 47 RDS text, 51 stereo |
| AM | 00400 (one-arg); seek 00500/00501; presets 00504–00509 | Am: 24 frequency, 26 preset, 33–38 labels |
| CD | 00405; track 01100/01101 (one-arg) | Cd: 16 track, 17 count, 18–20 time, 27 title, 28 artist |
| Bluetooth | 00412; prev 01901, next 01900, play 01910, pause 01911 | Bta: **1 BTN_PAUSE / 2 BTN_PLAY attributes** (whichever is not 0 is shown: PAUSE visible = playing), 23 album, 24 title, 25 artist, 52 device, 55–57 time |
| Sound | 00100 → mode 20; 03501 EQ page, 03502 then 03536 fader/balance, 03500 back | Sud: EQ 48–54, fader 58, balance 59 |

Sound BIDs: EQ band i up 03511+2i, down 03512+2i; flat 03530; fader
front/rear 03537/03538; balance right/left 03539/03540; centre 03541.

Volume: `fav_com_VolCtl` (level, percent, max). Stock hides it while muted
and 2 s after the last change.

## Reverse camera (27)

The video hardware shows the camera wherever the frame is exactly **#FF00FF**.
SOEKUL fills the screen with that colour (no alpha, no gradient), draws guide
lines over it, and offers EXIT 04200 (one-arg). A call or alert must not cover
it.

## Picture viewer (80) and the map atlas

Mode 80 browses folders on the SD card and shows JPEGs full screen.
`fav_com_StsUpdPicture` (81 args):

- 22–27: list names; 28–33: types (1 file, 2 folder);
- 54: view (0 full screen, 4 list);
- 58/60: slot 0 load state and serial; 59/61: slot 1.

BIDs: 02900 list, 02917+i open row i, 02924 up, 02923 down, 02908 back.

When a slot's load state becomes "2" with a new serial, load
`PICFULL.jpg200` (or `…201`) and acknowledge with `[FLX]-->pct:N)serial`. The
native side alternates slots. The atlas
(`MAPS/Z<zoom>/B<bx>_<by>/X<gx>_Y<gy>.jpg`, 480×272 Web Mercator pages)
is navigated by opening one folder per step.

How the car enters mode 80 is not known: there is no picture button, and no
stock BID found opens it. Until that is found, the MAP screen works only if
the native side is already in mode 80.

## Software update (STATMOD 2–6)

The movie draws the "insert card / installing / done" screens itself from
Com STATMOD. A movie that ignores it shows nothing while an update runs.
SOEKUL draws it as a takeover with the step name and percent.

## Gotchas

- Hardware keys (volume, seek, source, steering wheel) never reach the movie.
  Only their effects arrive, as new events.
- Only `x < 360` is touchable on this screen (the right quarter is dead).
- Fonts: device font `Tahoma`, `embedFonts = false`. Device text vanishes
  inside a mask.
- Stock's `STR_FRAME_*` constants are frame labels. Patching them in the stock
  movie broke screens. (This doesn't apply to a from-scratch movie.)
