# Data formats between the pieces

## The data string (album field → UI)

The head unit only passes title, artist and album from Bluetooth to the movie
(`fav_com_StsUpdBta` args 24, 25, 23). The album carries the data. If the head
unit's earlier GetElementAttributes requests never asked for the album, the bridge
puts it in the artist instead (cut to 100 bytes), or in the title if it asked for
neither; the real title and artist are inside it (`M:`). The UI (51.0832 on) takes
it from whichever field starts with `G:`/`R:`, the longest copy winning. `~avlog`
records the first request for each attribute and the bytes answered. Fields are
separated by `|`; each starts with a two-character tag:

| Tag | Format | Meaning |
|---|---|---|
| `G:` | `lat,lon[,heading]` | position, decimal degrees (5 places); heading in degrees from north, omitted when unknown (stationary) |
| `S:` | `km/h` | speed from the bridge GPS (whole km/h), right after `G:`; drives the NAV page's auto zoom |
| `T:` | `metres,dir,street` | next turn; dir is `L`, `R`, `SL`, `SR`, `UTR`, `STR`, `ARR`; the street may contain commas (it is everything after the second comma) |
| `M:` | `playing~title~artist` | the phone's own state (`1` playing / `0` not); the car-side bridge adds this because the head unit's own title can lag |
| `R:` | `lat,lon,lat,lon,…` | route ahead, up to ~9 points; sent instead of the usual message every few updates (the phone page), or after `N:` (the bridge's own route, 4 decimals, the junctions ahead) |
| `N:` | `state,place,version,metres,seconds` | the bridge's own route (below): state 1 no road map, 2 waiting for GPS, 3 routing, 4 no route, 5 heading for the route, 6 guiding, 7 routing again, 8 arrived, 9 unknown place; place = the index it was given; version = its place list's `R_PLACES_VER`; distance and time left. No `N:` in a `G:` message: no route |

A string is only taken as data if it starts with `G:` or `R:`, so an ordinary
album name is never misread. A `G:` message without a `T:` clears the turn.

Examples:

```
G:-37.81360,144.96310,92|T:250,L,Flinders St|M:1~Song title~Artist
R:-37.81360,144.96310,-37.81402,144.96550,-37.81460,144.96880
```

Who builds it:

- **Phone page** (`phone/soekul-nav.html`) sets it as the Media Session album
  every 2 s while navigating. It sends `R:` every third update.
- **Car-side bridge** (`bridge/car/main/navdata.c`) builds it 5× a second,
  using its own GPS when it has a fix and the phone page's `G:` otherwise. It
  keeps the phone page's `T:` while fresh (8 s), adds `M:`, and passes the
  page's `R:` through every fifth message. The three AVRCP strings are capped
  (title 120, artist 80, album 200 bytes) so a reply fits one AVRCP packet.

With its own route the bridge's `T:` replaces the phone page's, then `N:` and
`R:` are added while they fit in the 200 bytes, then `M:` (whole fields only).

The UI rejects `0,0` positions. A position is "fresh" for 10 s; after that the
NAV screen says the position is old.

## Destination code (UI → bridge, track-skip presses)

The movie has no way to send the bridge text, but its NEXT / PREV buttons
reach the bridge as AVRCP passthrough keys (with Bluetooth audio the source).
A destination goes as 20 presses about 320 ms apart (`NS_send`, 40-nav.as):

```
PREV NEXT PREV NEXT  b15 … b0        PREV = 0, NEXT = 1
b15-14 command (1 route to a place, 2 stop)   b13-2 place index   b1-0 check
check = number of 1s in b15-2, mod 4
```

The place index is its position in the movie's `R_PLACES` (`build/maps/places.txt`,
the same list the route image carries). The bridge (`bridge/route/keycode.c`)
holds a PREV for up to 1 s, since it may start a code, and passes everything that
turns out not to be a code on to the phone; presses of a code never reach the
phone. A code with gaps over 2 s is dropped. The UI waits for the place in `N:`
and sends again (3 tries), then says the bridge did not answer.

## Route image (`make route`, flash partition `route`)

`bridge/route/build_graph.py` turns the OSM extract into a drivable graph (down
to tertiary roads; ~68k junctions, ~102k road pieces for Victoria);
`bridge/route/ch.py` builds a contraction hierarchy (shortest by travel time,
checked against plain Dijkstra) and writes `build/route/route.bin` (~3.2 MB;
format in `bridge/route/route.h`), flashed at 0xD0000 (`make flash-route`). The
bridge reads it in place (mmap): a route takes a few hundred junctions of search
and ~35 KB of memory for a moment. Off the route for 4 s at over 8 km/h: a new
route, at most every 10 s.

## Board-to-board link (UART, 115200 8N1)

Defined in `bridge/common/include/bridge/link.h`, tested by
`bridge/common/test/test_link.c`.

```
@<payload>*<XX>\n          XX = hex XOR of the payload bytes
```

Anything else on the wire is a log line, not a message. That way the phone
side keeps logging on the same UART, and the car side forwards those lines to
its USB console.

| Direction | Payload | When |
|---|---|---|
| phone → car | `HELLO <fw>` | boot |
| phone → car | `STATE <phone 0/1> <stopped/playing/paused> <rate>` | change, and every 2 s |
| phone → car | `TITLE <t>`, `ARTIST <t>`, `ALBUM <t>` | change, and every 10 s |
| phone → car | `OK <cmd>`, `ERR <reason>` | replies |
| car → phone | `KEY PLAY` / `PAUSE` / `NEXT` / `PREV` | steering keys from the head unit |
| car → phone | `STATE?` | ask for everything now |

Text: UTF-8, control characters replaced by spaces, cut at 240 bytes on a
character boundary.

## Audio (I2S, phone side master)

16-bit stereo Philips I2S at 44.1 kHz:

- BCK GPIO22, WS GPIO21, DATA GPIO23 on both boards.
- The phone side resamples if the phone streams 48 kHz (or 32/16 kHz).
- The phone side keeps clocking zeros when idle, so the car side stays in sync.
- The car side buffers ~70 ms and absorbs clock drift against the head unit's
  A2DP clock by dropping or repeating single frames.

## Other wiring

| Signal | Car side | Phone side |
|---|---|---|
| link TX → RX | GPIO18 → | RX0 (GPIO3) |
| link RX ← TX | GPIO19 ← | TX0 (GPIO1) |
| BOOT | GPIO4 → | GPIO0 |
| EN | GPIO32 → (open drain, low = reset) | EN |
| GPS | GPIO16 RX ← GPS TX, GPIO17 TX → GPS RX | |

## Car-side console (USB, 115200)

Lines starting with `~`:

| Command | Does |
|---|---|
| `~help` | list |
| `~status` | head unit link, AVRCP, phone side and phone, audio buffer, GPS |
| `~phone play` / `pause` / `next` / `prev` | send a media key to the phone |
| `~car` / `~car <MAC>` / `~car forget` | show / set / clear the pinned head unit |
| `~pin <4 digits>`, `~name <text>` | pairing PIN and the bridge's Bluetooth name |
| `~avrcp 1.3` / `1.4` / `1.5` / `1.6` | AVRCP version offered to the head unit (restarts; 1.6 = stock) |
| `~rcwait <seconds>` | how long the head unit gets to open AVRCP before the bridge does (restarts; default 20) |
| `~gpslog` | GPS (the last session in the car, the last session, this one): first fix, then samples at 15 s, 30 s and every minute (measured rate, satellites tracked, strongest signal, MON-RF AGC / jamming / antenna, accuracy, position), this and the last session. "best 0 dBHz" with antenna ok = no view of the sky |
| `~avlog` / `~avlog clear` | the AVRCP flight recorder (this boot and the previous session with the car) |
| `~test on` / `off` | fake song and moving position, for the bench |
| `~nav` / `~nav go <place>` / `~nav stop` | turn-by-turn state; start / stop a route as the UI's code would |
| `~gpstest` | restart once with the Bluetooth radio off (does the radio disturb the GPS? On the desk: no) |
| `~nav try <place>` | bench: a route from the Melbourne CBD, timed, with its first instructions |
| `~connectable on` / `off` | let a PC connect to the car side (bench tests) |
| `~flashpeer [baud]` | USB ↔ phone-side bootloader pass-through (used by `flash_phone.py`) |
| `~resetpeer` | restart the phone side |

The car side also prints a status line every 30 s. Settings live in NVS
namespace `bridge`: `car`, `pin`, `name`, `avlog`, `avprev`. The phone side
keeps `phone` there.
