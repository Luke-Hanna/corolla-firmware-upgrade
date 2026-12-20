# The UI movie

`headunit/ui/src/*.as` is ActionScript 2. `build.py` concatenates the files in
name order into frame 1 of a generated SWF 8 skeleton (480×272, 20 fps, dark
background) and compiles it with JPEXS (`ffdec.jar -importScript`). There are
no library symbols: everything is drawn with the drawing API and device-font
text fields.

```sh
python3 headunit/ui/build.py            # build/ui/soekul.swf       (the car)
python3 headunit/ui/build.py --sim      # build/ui/soekul-sim.swf   (+ simulator)
python3 headunit/ui/build.py --test     # build/ui/soekul-test.swf  (+ simulator + tests)
python3 headunit/ui/build.py --sim --with my-state.as -o /tmp/x.swf
```

Each build also writes the exact compiled source next to the SWF (`.as`). Compile
errors give line numbers in that file.

## Files

| File | Prefix | Contents |
|---|---|---|
| `00-core.as` | `U_` | palette, layout constants, `U_cmd` (every BID goes through it), `U_one_arg`, drawing and text helpers, buttons |
| `10-events.as` | `E_`, state `S` | one handler per native event; all native state lives in `S`; the draw ack |
| `20-shell.as` | `R_`, `P_`, `Q_` | router: layers, mode → screen map, rail, right info column, takeovers, alerts, popups, volume, timed command queue |
| `30-media.as` | `M_` | MUSIC, RADIO, CD, SOUND |
| `40-nav.as` | `N_` | data string parser, NAV map, PLACES search, MAP atlas browsing |
| `50-phone.as` | `PH_` | PHONE (keypad / recent / contacts / texts), ENTRY, CALL, SMS |
| `60-bluetooth.as` | `WK`, `B_` | the walk to the device manager; BLUETOOTH screen |
| `70-system.as` | | AGREE, UPDATE, CAMERA, MORE, SYSTEM, NATIVE fallback |
| `90-boot.as` | | handshake, build the shell, start listeners and the 100 ms tick |
| `sim/host.as` | `SIM_` | stand-in `MFExt` and `ExtendedEvents` (records what is sent) |
| `sim/native.as` | `SN_` | a model of the native side: answers BIDs with mode changes and events; desktop keys |
| `tests/ui_tests.as` | `T_` | scripted checks; print `PASS`/`FAIL` via `trace` |

## Layout

```
 0        72                         360           480
 ┌────────┬───────────────────────────┬─────────────┐
 │ rail   │ content (CX, CW = 288)    │ info column │  272
 │ MUSIC  │                           │ clock       │
 │ RADIO  │                           │ source      │
 │ NAV    │                           │ next turn / │
 │ PHONE  │                           │ now playing │
 │ MORE   │                           │ (no touch)  │
 └────────┴───────────────────────────┴─────────────┘
```

The right quarter of this screen doesn't respond to touch, so nothing
interactive goes right of x = 360. Buttons act on `onPress` (proven in the
car); the press flash is cosmetic.

Layers (`_root` depths): shell 10, content 20, popups 30, takeovers 40, OSD 50.
Takeovers (UPDATE, CAMERA, AGREE) hide the shell and content. Caution
screens are answered automatically (`AG_tick` in `20-shell.as`); AGREE only
appears if that fails five times.

## Screens and native modes

The native side owns the "current mode" (Com DSPBAS). When it changes,
`R_mode_changed` picks the screen from `R_MODE_SCREEN`. Native pages without
a SOEKUL screen get NATIVE, a placeholder naming the page. Some screens are
SOEKUL's own (NAV, MAP, MORE, SYSTEM, PLACES). An audio-source change doesn't
pull the user out of those; only phone, Bluetooth and takeovers do.

Rail presses send the source BID or open the screen; e.g. PHONE sends 00411
and lets mode 101 bring up the PHONE screen. A screen is a pair of functions
registered with `R_add(name, rail, build, update)`. `build(c)` draws it once
into a fresh clip. `update(c)` runs on every 100 ms tick while something is
dirty, and once a second regardless. It only writes text that changed.

## Talking to the native side

- `U_cmd(bid)` sends in the stock form (one- or two-argument, see
  [native-interface.md](native-interface.md)). Use `U_bid(n)` to make a
  5-digit string from a number.
- Sequences that need the native side to move between steps (the Bluetooth
  walk, the sound page's fader tab, the map atlas) wait for the mode or event
  they need. There are no blind delays, except `Q_run`'s small timed queue,
  which holds while an alert is up.
- After every Com event that changes what's on screen, `E_send_ack` sends the
  stock "screen drawn" acknowledgement.

## Navigation display

`N_take_data` reads the data string ([protocols.md](protocols.md)) from the
Bluetooth album, wherever it comes from (bridge or phone page).

- **NAV** draws a north-up/heading-up vector map: the route, the destination
  and a heading arrow, inside a mask. The scale text sits outside the mask,
  because device text vanishes inside one.
- The info column shows the next turn (arrow, distance, street) while one is
  fresh, otherwise the song.
- **PLACES:** an on-screen keyboard searching 60 built-in places plus
  recently used destinations (kept in a SharedObject when the unit allows).
  Picking one sets the destination: the map then draws the straight line and
  distance to it.
- **MAP** browses the offline atlas through the native picture viewer
  (mode 80), opening `MAPS/Z/B/X_Y` folders a step at a time.

## Conventions that matter on this player

See [lessons.md](lessons.md) for why. In short:

- Number parsing: `parseInt(s, 10)` or `parseFloat`, never `Number(s)`
  ("0430" is octal to AVM1).
- One `var` per statement. No numeric keys in object literals. No
  immediately invoked function expressions. JPEXS mis-compiles all three.
- New clips at `getNextHighestDepth()`, never a fixed depth that may hold a text
  field.
- No text inside masks. Text fields `embedFonts = false`, font `Tahoma`.
- Keep per-tick work small. The SH7724 is slow, so redraw only what changed.
