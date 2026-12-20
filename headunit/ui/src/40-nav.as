// ============================================================================
//  Navigation
//
//  Data comes in the Bluetooth album field (docs/protocols.md):
//     G:<lat>,<lon>[,<heading>] | T:<metres>,<dir>,<street> | M:<0|1>~<title>~<artist>
//     R:<lat>,<lon>,<lat>,<lon>,...          (the route, every few seconds)
//  sent by the bridge (its own GPS) or by the phone page in phone/.
//
//  NAV draws position, route and next turn itself, so it works on any native
//  screen. MAP shows the photo atlas on the SD card through the native
//  picture viewer, which only runs in native mode 80.
// ============================================================================

var N = {lat: 0, lng: 0, heading: -1, gpsAt: 0, turnDist: "", turnDir: "", turnStreet: "", turnAt: 0,
   route: [], routeAt: 0, mTitle: "", mArtist: "", mPlaying: false, mAt: 0, last: "",
   dest: null, destName: "", scale: 1, recent: [], posLive: false, mLive: false,
   speed: -1, speedAt: 0, auto: true, autoWant: -1, autoSince: 0, autoPause: 0,
   navState: -1, navPlace: -1, navVer: 0, navLeft: 0, navEta: 0, navAt: 0};
// posLive: the latest data string still carries a position. The head unit passes
// the album on only when it changes, so a parked car's position arrives once and
// then nothing: it stays valid until the bridge sends a string without one (it
// drops the position itself when its fix is over 2 s old).

var N_SCALES = [5, 10, 25, 50, 120, 300];     // metres per pixel

// Takes the data string if `s` is one; returns false for an ordinary text.
function N_is_data(s)
{
   var tag = String(s).substr(0, 2);
   return tag == "G:" || tag == "R:";
}

function N_take_data(s)
{
   s = String(s);
   var tag = s.substr(0, 2);
   if (tag != "G:" && tag != "R:") return false;
   if (s == N.last) return true;
   N.last = s;
   var now = getTimer();
   var parts = s.split("|");
   var sawTurn = false;
   var sawPos = false;
   N.mLive = false;
   for (var i = 0; i < parts.length; i++)
   {
      var p = parts[i];
      var t = p.substr(0, 2);
      var v = p.substr(2);
      if (t == "G:")
      {
         var g = v.split(",");
         var la = parseFloat(g[0]);
         var lo = parseFloat(g[1]);
         if (!isNaN(la) && !isNaN(lo) && !(la == 0 && lo == 0))
         {
            N.lat = la;
            N.lng = lo;
            N.gpsAt = now;
            var hd = parseFloat(g[2]);
            N.heading = isNaN(hd) ? -1 : hd;
            N.posLive = true;
         }
         else N.posLive = false;         // "G:" with no position: the fix is gone
         sawPos = true;
      }
      else if (t == "T:")
      {
         var f = v.split(",");
         N.turnDist = U_trim(f[0]);
         N.turnDir = U_trim(f[1]).toUpperCase();
         f.splice(0, 2);
         N.turnStreet = U_trim(f.join(","));
         N.turnAt = now;
         sawTurn = true;
      }
      else if (t == "S:")                // km/h, from the bridge GPS: the auto zoom
      {
         var kmh = parseFloat(v);
         if (!isNaN(kmh)) { N.speed = kmh; N.speedAt = now; }
      }
      else if (t == "R:")
      {
         var r = v.split(",");
         N.route = [];
         for (var k = 0; k + 1 < r.length; k += 2)
         {
            var a = parseFloat(r[k]);
            var b = parseFloat(r[k + 1]);
            if (!isNaN(a) && !isNaN(b)) N.route.push([a, b]);
         }
         N.routeAt = now;
      }
      else if (t == "N:")                // the bridge's own route: state,place,version,metres,seconds
      {
         var q = v.split(",");
         N.navState = parseInt(q[0]);
         N.navPlace = parseInt(q[1]);
         N.navVer = parseInt(q[2]);
         N.navLeft = parseFloat(q[3]);
         N.navEta = parseFloat(q[4]);
         N.navAt = now;
      }
      else if (t == "M:")
      {
         var m = v.split("~");
         N.mPlaying = m[0] == "1";
         N.mTitle = U_trim(m[1]);
         N.mArtist = U_trim(m[2]);
         N.mAt = now;
         N.mLive = true;
      }
   }
   if (sawPos && !sawTurn) N.turnDist = "";    // position without a turn: no active guidance
   if (sawPos && s.indexOf("|N:") < 0) N.navState = 0;   // the bridge has no route
   NS_heard();
   S.dirty = true;
   return true;
}

// Auto zoom: street level in town, further out as the speed rises. A new zoom must
// be wanted for N_AUTO_HOLD ms first (no hunting at a threshold), and the bands
// overlap (zoom out over 53 / 93 km/h, back in under 45 / 85). No threshold is a
// speed limit (40, 50 ... 110), so holding the limit never sits on one.
var N_AUTO_HOLD = 4000;
function N_auto_target(kmh, cur)
{
   if (kmh > 93 || (cur >= 3 && kmh >= 85)) return 3;     // 50 m/px: main roads
   if (kmh > 53 || (cur >= 2 && kmh >= 45)) return 2;      // 25 m/px
   return 1;                                               // 10 m/px: every street
}

function N_auto_zoom()
{
   var now = getTimer();
   if (!N.auto || N.speedAt == 0 || now - N.speedAt > 10000 || !N_have_pos() || now < N.autoPause) return;
   var want = N_auto_target(N.speed, N.scale);
   if (want == N.scale) { N.autoWant = -1; return; }
   if (want != N.autoWant) { N.autoWant = want; N.autoSince = now; return; }
   if (now - N.autoSince < N_AUTO_HOLD) return;
   N.scale = want;
   N.autoWant = -1;
   N.drawn = "";
}

function N_fresh() { return N.turnAt > 0 && getTimer() - N.turnAt < 15000; }
// like the position: the song stays while the latest data string carries it
function N_bridge_fresh() { return N.mAt > 0 && (N.mLive || getTimer() - N.mAt < 8000); }
function N_have_pos() { return N.gpsAt > 0 && (N.posLive || getTimer() - N.gpsAt < 10000); }

// the album is no longer data (bridge gone, or another player): no live position
function N_data_gone() { N.posLive = false; N.mLive = false; }

function N_dist_text(m)
{
   var raw = String(m).toLowerCase();
   m = parseFloat(raw);
   if (raw.indexOf("km") >= 0) m *= 1000;     // older pages sent "1.2km"
   if (isNaN(m)) return String(m);
   if (m < 950) return (m < 100 ? Math.round(m / 5) * 5 : Math.round(m / 10) * 10) + " m";
   if (m < 9950) return Math.round(m / 100) / 10 + " km";
   return Math.round(m / 1000) + " km";
}

// metres east/north of (lat0, lng0)
function N_local(lat, lng, lat0, lng0)
{
   var e = (lng - lng0) * Math.cos(lat0 * Math.PI / 180) * 111320;
   var n = (lat - lat0) * 110540;
   return [e, n];
}

function N_distance(lat1, lng1, lat2, lng2)
{
   var r = 6371000;
   var dl = (lat2 - lat1) * Math.PI / 180;
   var dg = (lng2 - lng1) * Math.PI / 180;
   var a = Math.sin(dl / 2) * Math.sin(dl / 2) + Math.cos(lat1 * Math.PI / 180) * Math.cos(lat2 * Math.PI / 180) * Math.sin(dg / 2) * Math.sin(dg / 2);
   return 2 * r * Math.atan2(Math.sqrt(a), Math.sqrt(1 - a));
}

function N_bearing_text(lat1, lng1, lat2, lng2)
{
   var p = N_local(lat2, lng2, lat1, lng1);
   var deg = Math.atan2(p[0], p[1]) * 180 / Math.PI;
   if (deg < 0) deg += 360;
   var names = ["N", "NE", "E", "SE", "S", "SW", "W", "NW"];
   return names[Math.round(deg / 45) % 8];
}

// Turn arrow centred on (0, 0), about 2*s high.
function N_draw_arrow(mc, dir, s, color)
{
   mc.lineStyle(Math.max(3, s / 4), color, 100);
   if (dir == "R" || dir == "L" || dir == "SR" || dir == "SL")
   {
      var k = (dir == "R" || dir == "SR") ? 1 : -1;
      var slight = dir == "SR" || dir == "SL";
      mc.moveTo(0, s);
      mc.lineTo(0, 0);
      var ex = slight ? k * s * 0.7 : k * s;
      var ey = slight ? -s * 0.7 : 0;
      mc.lineTo(ex, ey);
      mc.lineStyle();
      // head
      mc.beginFill(color, 100);
      if (slight)
      {
         mc.moveTo(ex + k * s * 0.25, ey - s * 0.25);
         mc.lineTo(ex - k * s * 0.35, ey - s * 0.05);
         mc.lineTo(ex + k * s * 0.05, ey + s * 0.35);
      }
      else
      {
         mc.moveTo(ex + k * s * 0.4, ey);
         mc.lineTo(ex, ey - s * 0.4);
         mc.lineTo(ex, ey + s * 0.4);
      }
      mc.endFill();
   }
   else if (dir == "UTR" || dir == "UTL" || dir == "U")
   {
      var u = dir == "UTL" ? -1 : 1;
      mc.moveTo(-u * s * 0.4, s);
      mc.lineTo(-u * s * 0.4, -s * 0.3);
      mc.curveTo(-u * s * 0.4, -s, 0, -s);
      mc.curveTo(u * s * 0.4, -s, u * s * 0.4, -s * 0.3);
      mc.lineTo(u * s * 0.4, s * 0.2);
      mc.lineStyle();
      mc.beginFill(color, 100);
      mc.moveTo(u * s * 0.4, s * 0.7);
      mc.lineTo(u * s * 0.05, s * 0.2);
      mc.lineTo(u * s * 0.75, s * 0.2);
      mc.endFill();
   }
   else if (dir == "ARR")              // a flag
   {
      mc.moveTo(-s * 0.3, s);
      mc.lineTo(-s * 0.3, -s);
      mc.lineStyle();
      mc.beginFill(color, 100);
      mc.moveTo(-s * 0.3, -s);
      mc.lineTo(s * 0.6, -s * 0.6);
      mc.lineTo(-s * 0.3, -s * 0.2);
      mc.endFill();
   }
   else
   {
      mc.moveTo(0, s);
      mc.lineTo(0, -s * 0.5);
      mc.lineStyle();
      mc.beginFill(color, 100);
      mc.moveTo(0, -s);
      mc.lineTo(-s * 0.4, -s * 0.5);
      mc.lineTo(s * 0.4, -s * 0.5);
      mc.endFill();
   }
   mc.lineStyle();
}

// music note for the info column when there is no guidance
function N_draw_note(mc, color)
{
   mc.beginFill(color, 100);
   mc.moveTo(-10, 12);
   mc.curveTo(-18, 12, -18, 17);
   mc.curveTo(-18, 22, -10, 22);
   mc.curveTo(-3, 22, -3, 15);
   mc.lineTo(-3, -16);
   mc.lineTo(14, -20);
   mc.lineTo(14, -12);
   mc.lineTo(1, -9);
   mc.lineTo(1, 15);
   mc.lineTo(-3, 15);
   mc.curveTo(-3, 12, -10, 12);
   mc.endFill();
}

// ---------------------------------------------------------------------------
// NAV screen
// ---------------------------------------------------------------------------
var NAV_TOP = 58;
var NAV_BOTTOM = 216;

R_add("NAV", "NAV", function (c)
{
   c.banner = c.createEmptyMovieClip("banner", 1);
   U_rect(c.banner, CX, 0, CW, NAV_TOP, C_PANEL);
   c.arrow = c.createEmptyMovieClip("arrow", 2);
   c.arrow._x = CX + 30;
   c.arrow._y = 29;
   c.dist = U_text(c, "dist", CX + 60, 4, CW - 66, 28, "", 20, C_ACC, true);
   c.street = U_text(c, "street", CX + 60, 32, CW - 66, 22, "", 13, C_TXT, false);
   // fixed depths would replace the text fields above: always take the next free one
   // map: background, roads (41-roads.as, moved as the car moves), then route / us
   c.map = c.createEmptyMovieClip("map", c.getNextHighestDepth());
   U_rect(c.map.createEmptyMovieClip("bg", 1), CX, NAV_TOP, CW, NAV_BOTTOM - NAV_TOP, 0x0d1117);
   RD_setup(c.map.createEmptyMovieClip("roads", 2));
   c.map.over = c.map.createEmptyMovieClip("over", 3);
   var mask = c.createEmptyMovieClip("mask", c.getNextHighestDepth());
   U_rect(mask, CX, NAV_TOP, CW, NAV_BOTTOM - NAV_TOP, 0xffffff);
   c.map.setMask(mask);
   c.note = U_text(c, "note", CX + 12, NAV_TOP + 50, CW - 24, 60, "", 12, C_DIM, false, "center", true);
   c.dest = U_text(c, "dest", CX + 8, NAV_BOTTOM - 20, CW - 16, 18, "", 11, C_TXT, false, "right");
   // (device-font text cannot sit inside the masked map clip: it would vanish)
   c.scale = U_text(c, "scale", CX + 8, NAV_BOTTOM - 26, 80, 14, "", 9, C_DIM);
   // + and - take the zoom over; AUTO gives it back to the speed
   U_button(c, "out", CX + 8, 224, 44, 42, "\u2212", function () { N.auto = false; N.scale = Math.min(N_SCALES.length - 1, N.scale + 1); N.drawn = ""; S.dirty = true; }, "plain", 18);
   U_button(c, "in", CX + 56, 224, 44, 42, "+", function () { N.auto = false; N.scale = Math.max(0, N.scale - 1); N.drawn = ""; S.dirty = true; }, "plain", 18);
   c.auto = U_button(c, "auto", CX + 104, 224, 60, 42, "AUTO", function () { N.auto = !N.auto; N.autoWant = -1; S.dirty = true; }, N.auto ? "on" : "plain", 12);
   // no MAP (atlas) button: the atlas needs the head unit's picture button, and the
   // live map here runs on the bridge GPS alone
   c.go = U_button(c, "go", CX + 168, 224, 112, 42, "DESTINATION", function () { R_show("PLACES"); }, "plain", 12);
   N.drawn = "";
   N.bannerDir = "?";
}, function (c)
{
   var turn = N_fresh() && N.turnDist != "";
   if (N.bannerDir != (turn ? N.turnDir : ""))
   {
      c.arrow.clear();
      if (turn) N_draw_arrow(c.arrow, N.turnDir, 18, C_ACC);
      N.bannerDir = turn ? N.turnDir : "";
   }
   if (turn)
   {
      U_set(c.dist, N_dist_text(N.turnDist));
      U_set(c.street, N.turnStreet);
   }
   else if (NS_text() != "")
   {
      U_set(c.dist, NS_text());
      U_set(c.street, NS_detail());
   }
   else
   {
      U_set(c.dist, N_have_pos() ? "No route" : "Waiting for GPS");
      U_set(c.street, N_have_pos() ? "Pick a destination, or start a route on the phone" : "The bridge sends the position");
   }
   if (N.dest != null && NS_routing())
      U_set(c.dest, N.dest.name + "  " + N_dist_text(N.navLeft) + "  " + NS_eta_text(N.navEta));
   else if (N.dest != null && N_have_pos())
   {
      var d = N_distance(N.lat, N.lng, N.dest.lat, N.dest.lng);
      U_set(c.dest, N.dest.name + "  " + N_dist_text(d) + " " + N_bearing_text(N.lat, N.lng, N.dest.lat, N.dest.lng) + (d < 60 ? "  ARRIVED" : ""));
   }
   else U_set(c.dest, N.dest == null ? "" : N.dest.name);
   U_button_label(c.go, N.dest == null ? "DESTINATION" : "CHANGE");

   U_button_style(c.auto, N.auto ? "on" : "plain");
   N_auto_zoom();

   // roads: follow the car (cheap: the clip moves; redrawn near the edge)
   c.map.roads._visible = N_have_pos();
   if (N_have_pos()) RD_place(N.lat, N.lng, N_SCALES[N.scale], CX + CW / 2, NAV_TOP + (NAV_BOTTOM - NAV_TOP) * 0.62);

   // redraw the map only when something it shows changed
   var key = N.lat + "," + N.lng + "," + N.heading + "," + N.routeAt + "," + N.scale + "," + (N.dest == null ? "" : N.dest.name);
   if (key == N.drawn) return;
   N.drawn = key;
   N_draw_map(c.map.over);
   U_set(c.scale, N_have_pos() ? N_dist_text(N_SCALES[N.scale] * 50) : "");
   U_set(c.note, N_have_pos() ? "" : "No position yet.\nThe bridge GPS needs a clear sky view;\nthe phone page also sends one.");
});

function N_draw_map(m)
{
   m.clear();
   if (!N_have_pos()) return;
   var mpp = N_SCALES[N.scale];
   var ox = CX + CW / 2;
   var oy = NAV_TOP + (NAV_BOTTOM - NAV_TOP) * 0.62;

   // no road data built in: a grid every 50 px (the scale bar's length)
   var step = 50;
   if (!RD_have())
   {
      for (var gx = ox % step; gx < CX + CW; gx += step) if (gx > CX) U_line(m, gx, NAV_TOP, gx, NAV_BOTTOM, 0x161c25, 1);
      for (var gy = oy % step; gy < NAV_BOTTOM; gy += step) if (gy > NAV_TOP) U_line(m, CX, gy, CX + CW, gy, 0x161c25, 1);
   }

   // route
   if (N.route.length > 1 && getTimer() - N.routeAt < 120000)
   {
      m.lineStyle(5, C_ACC, 90);
      for (var i = 0; i < N.route.length; i++)
      {
         var p = N_local(N.route[i][0], N.route[i][1], N.lat, N.lng);
         var x = ox + p[0] / mpp;
         var y = oy - p[1] / mpp;
         if (i == 0) m.moveTo(x, y);
         else m.lineTo(x, y);
      }
      m.lineStyle();
   }

   // destination: marker, and a dashed line towards it when it is off the map
   if (N.dest != null)
   {
      var q = N_local(N.dest.lat, N.dest.lng, N.lat, N.lng);
      var dx = q[0] / mpp;
      var dy = -q[1] / mpp;
      var len = Math.sqrt(dx * dx + dy * dy);
      if (len > 1)
      {
         var dash = 8;
         var n = Math.min(Math.floor(len / dash), 400);
         m.lineStyle(2, C_TXT, 60);
         for (var k = 0; k < n; k += 2)
         {
            m.moveTo(ox + dx * k / n, oy + dy * k / n);
            m.lineTo(ox + dx * (k + 1) / n, oy + dy * (k + 1) / n);
         }
         m.lineStyle();
      }
      var tx = ox + dx;
      var ty = oy + dy;
      m.beginFill(C_GOOD, 100);
      m.moveTo(tx, ty - 8);
      m.lineTo(tx + 7, ty);
      m.lineTo(tx, ty + 8);
      m.lineTo(tx - 7, ty);
      m.endFill();
   }

   // us: arrow when the heading is known, else a dot
   if (N.heading >= 0)
   {
      var a = N.heading * Math.PI / 180;
      var sa = Math.sin(a);
      var ca = Math.cos(a);
      var pts = [[0, -13], [8, 9], [0, 4], [-8, 9]];
      m.beginFill(0xffffff, 100);
      m.lineStyle(2, 0x0b0e13, 100);
      for (var j = 0; j < pts.length; j++)
      {
         var px = ox + pts[j][0] * ca - pts[j][1] * sa;
         var py = oy + pts[j][0] * sa + pts[j][1] * ca;
         if (j == 0) m.moveTo(px, py);
         else m.lineTo(px, py);
      }
      m.lineTo(ox + pts[0][0] * ca - pts[0][1] * sa, oy + pts[0][0] * sa + pts[0][1] * ca);
      m.endFill();
      m.lineStyle();
   }
   else
   {
      m.beginFill(0xffffff, 100);
      m.lineStyle(2, 0x0b0e13, 100);
      U_dot(m, ox, oy, 6);
      m.endFill();
      m.lineStyle();
   }

   // scale bar: 50 px (its label is c.scale)
   U_line(m, CX + 8, NAV_BOTTOM - 8, CX + 58, NAV_BOTTOM - 8, C_DIM, 2);
}

function U_dot(m, x, y, r)
{
   var k = 0.4142 * r;
   var d = 0.7071 * r;
   m.moveTo(x + r, y);
   m.curveTo(x + r, y + k, x + d, y + d);
   m.curveTo(x + k, y + r, x, y + r);
   m.curveTo(x - k, y + r, x - d, y + d);
   m.curveTo(x - r, y + k, x - r, y);
   m.curveTo(x - r, y - k, x - d, y - d);
   m.curveTo(x - k, y - r, x, y - r);
   m.curveTo(x + k, y - r, x + d, y - d);
   m.curveTo(x + r, y - k, x + r, y);
}

// ---------------------------------------------------------------------------
// PLACES: type a suburb, tap a match. No network: the list is built in.
// ---------------------------------------------------------------------------
var N_PLACES = [
   ["MELBOURNE CBD", -37.8136, 144.9631], ["SOUTHBANK", -37.8243, 144.9656], ["DOCKLANDS", -37.8146, 144.9422],
   ["CARLTON", -37.8030, 144.9650], ["FITZROY", -37.7980, 144.9780], ["COLLINGWOOD", -37.7900, 145.0000],
   ["RICHMOND", -37.8230, 145.0000], ["BRUNSWICK", -37.7660, 144.9610], ["NORTH MELBOURNE", -37.7980, 144.9490],
   ["WEST MELBOURNE", -37.8060, 144.9400], ["PORT MELBOURNE", -37.8420, 144.9410], ["SOUTH MELBOURNE", -37.8300, 144.9820],
   ["ST KILDA", -37.8670, 144.9740], ["ELWOOD", -37.8900, 144.9900], ["BRIGHTON", -37.9170, 145.0000],
   ["SANDRINGHAM", -37.9520, 145.0010], ["FRANKSTON", -38.1410, 145.1230], ["BOX HILL", -37.8230, 145.1250],
   ["DONCASTER", -37.7800, 145.1540], ["RINGWOOD", -37.8300, 145.2260], ["KNOXFIELD", -37.8780, 145.2650],
   ["DANDENONG", -38.0300, 145.2070], ["CAULFIELD", -37.8770, 145.0200], ["CAMBERWELL", -37.8300, 145.0630],
   ["HAWTHORN", -37.8190, 145.0350], ["KEW", -37.8070, 145.0460], ["BALWYN", -37.7910, 145.0780],
   ["PRESTON", -37.7410, 145.0000], ["RESERVOIR", -37.7130, 145.0040], ["EPPING", -37.6500, 145.0010],
   ["ELTHAM", -37.7130, 145.1470], ["FOOTSCRAY", -37.7990, 144.9020], ["SUNSHINE", -37.7820, 144.8350],
   ["WERRIBEE", -37.9000, 144.6600], ["WILLIAMSTOWN", -37.8600, 144.8870], ["ALTONA", -37.8680, 144.8300],
   ["MOONEE PONDS", -37.7650, 144.9210], ["ESSENDON", -37.7560, 144.9080], ["KEILOR", -37.7170, 144.8300],
   ["BROADMEADOWS", -37.6850, 144.9170], ["CRAIGIEBURN", -37.5960, 144.9420], ["GEELONG", -38.1490, 144.3620],
   ["MELTON", -37.6850, 144.5850], ["LILYDALE", -37.7580, 145.3500], ["CROYDON", -37.7970, 145.2810],
   ["VERMONT", -37.8390, 145.1830], ["GLEN WAVERLEY", -37.8800, 145.1650], ["OAKLEIGH", -37.8990, 145.0880],
   ["CHELTENHAM", -37.9350, 145.0430], ["MENTONE", -37.9720, 145.0620], ["MELBOURNE AIRPORT", -37.6690, 144.8410],
   ["CLAYTON", -37.9150, 145.1290], ["MOORABBIN", -37.9340, 145.0370], ["BUNDOORA", -37.6980, 145.0590],
   ["POINT COOK", -37.9150, 144.7500], ["PAKENHAM", -38.0710, 145.4780], ["BERWICK", -38.0350, 145.3510],
   ["MORNINGTON", -38.2180, 145.0380], ["BALLARAT", -37.5620, 143.8500], ["BENDIGO", -36.7570, 144.2790]
];

// Every Victorian city, town, suburb, village and locality (R_PLACES, built with the
// roads, "NAME|lat|lng;..." biggest first), split into [name, lat, lng] on the first
// search; without it the short list above.
var N_ALL = null;
function N_places()
{
   if (N_ALL != null) return N_ALL;
   if (typeof (R_PLACES) != "object") { N_ALL = N_PLACES; return N_ALL; }
   N_ALL = [];
   for (var c = 0; c < R_PLACES.length; c++)
   {
      var e = R_PLACES[c].split(";");
      for (var i = 0; i < e.length; i++)
      {
         var f = e[i].split("|");
         N_ALL.push([f[0], parseFloat(f[1]), parseFloat(f[2])]);
      }
   }
   return N_ALL;
}

// names that start with the text, then names containing it as a word
function N_find(text)
{
   text = U_trim(text).toUpperCase();
   var out = [];
   if (text.length == 0)
   {
      for (var r = 0; r < N.recent.length && out.length < 4; r++) out.push(N.recent[r]);
      return out;
   }
   var all = N_places();
   for (var i = 0; i < all.length && out.length < 4; i++)
      if (all[i][0].indexOf(text) == 0) out.push(all[i]);
   for (var j = 0; j < all.length && out.length < 4; j++)
      if (all[j][0].indexOf(" " + text) > 0) out.push(all[j]);
   return out;
}

function N_set_dest(p)
{
   N.dest = {name: p[0], lat: p[1], lng: p[2]};
   for (var i = N.recent.length - 1; i >= 0; i--) if (N.recent[i][0] == p[0]) N.recent.splice(i, 1);
   N.recent.unshift(p);
   if (N.recent.length > 4) N.recent.pop();
   N_save();
   // fit the map so we and the destination are both on it (auto zoom waits 10 s)
   if (N_have_pos())
   {
      N.autoPause = getTimer() + 10000;
      var d = N_distance(N.lat, N.lng, p[1], p[2]);
      N.scale = N_SCALES.length - 1;
      for (var k = 0; k < N_SCALES.length; k++)
      {
         if (d / N_SCALES[k] < 120) { N.scale = k; break; }
      }
   }
   N.drawn = "";
   NS_send(1, N_place_index(p[0]));
   R_show("NAV");
}

var N_KEYS = ["ABCDEFG", "HIJKLMN", "OPQRSTU", "VWXYZ"];
var N_typed = "";

R_add("PLACES", "NAV", function (c)
{
   U_box(c, CX + 8, 6, CW - 148, 28, C_PANEL, 4);
   c.input = U_text(c, "input", CX + 14, 9, CW - 160, 24, "", 15, C_TXT, true);
   c.clear = U_button(c, "clear", CX + CW - 136, 6, 60, 28, "CLEAR", function ()
   {
      if (N_typed != "") N_typed = "";
      else { N.dest = null; N.drawn = ""; NS_send(2, 0); R_show("NAV"); return; }
      S.dirty = true;
   }, "ghost", 11);
   U_button(c, "back", CX + CW - 72, 6, 64, 28, "BACK", function () { R_show("NAV"); }, "ghost", 11);
   c.hits = [];
   for (var i = 0; i < 4; i++)
   {
      var b = U_button(c, "h" + i, CX + 8 + (i % 2) * 140, 40 + Math.floor(i / 2) * 32, 136, 28, "", null, "on", 10);
      b.action = function () { if (this.place != undefined) N_set_dest(this.place); };
      c.hits.push(b);
   }
   for (var r = 0; r < N_KEYS.length; r++)
   {
      var row = N_KEYS[r];
      for (var k = 0; k < row.length; k++)
      {
         var key = U_button(c, "k" + r + "_" + k, CX + 8 + k * 40, 108 + r * 40, 38, 38, row.charAt(k), null, "plain", 15);
         key.ch = row.charAt(k);
         key.action = function () { N_typed = (N_typed + this.ch).substr(0, 24); S.dirty = true; };
      }
   }
   U_button(c, "space", CX + 8 + 5 * 40, 228, 38, 38, "\u2423", function () { N_typed = N_typed + " "; S.dirty = true; }, "plain", 15);
   U_button(c, "del", CX + 8 + 6 * 40, 228, 38, 38, "\u232b", function () { N_typed = N_typed.substr(0, N_typed.length - 1); S.dirty = true; }, "plain", 15);
}, function (c)
{
   U_set(c.input, N_typed == "" ? "Type a suburb" : N_typed);
   // CLEAR empties the text, or with no text forgets the destination
   c.clear._visible = N_typed != "" || N.dest != null;
   var found = N_find(N_typed);
   for (var i = 0; i < 4; i++)
   {
      var b = c.hits[i];
      b.place = found[i];
      b._visible = found[i] != undefined;
      if (found[i] != undefined) U_button_label(b, found[i][0]);
   }
   if (found.length == 0 && N_typed != "")
   {
      if (c.none == undefined) c.none = U_text(c, "none", CX + 8, 48, CW - 16, 18, "", 11, C_DIM, false, "center");
      U_set(c.none, "No match in the built-in list");
   }
   else if (c.none != undefined) U_set(c.none, "");
});

// recent destinations survive a restart if the unit allows local storage
function N_save()
{
   try
   {
      var so = SharedObject.getLocal("soekul", "/");
      so.data.recent = N.recent;
      so.flush();
   }
   catch (e) {}
}

function N_load()
{
   try
   {
      var so = SharedObject.getLocal("soekul", "/");
      if (so.data.recent instanceof Array) N.recent = so.data.recent;
   }
   catch (e) {}
}

// ---------------------------------------------------------------------------
// MAP: photo atlas on the SD card (headunit/maps builds it), shown by the
// native picture viewer. Pages are MAPS/Z<z>/B<bx>_<by>/X<gx>_Y<gy>.jpg,
// 480 x 272, Web Mercator; see headunit/maps/build_atlas.py.
// ---------------------------------------------------------------------------
var M = {zoom: 13, gx: -1, gy: -1, queue: [], idx: 0, scrolls: 0, active: false, shown: "", slot: -1, wanted: false};
var M_ZOOMS = [5, 6, 11, 12, 13, 14];

function M_page(lat, lng, z)
{
   var s = 256 * Math.pow(2, z);
   var px = (lng + 180) / 360 * s;
   var rad = lat * Math.PI / 180;
   var py = (1 - Math.log(Math.tan(rad) + 1 / Math.cos(rad)) / Math.PI) / 2 * s;
   var gx = Math.floor(px / 480);
   var gy = Math.floor(py / 272);
   return {gx: gx, gy: gy, x: px - gx * 480, y: py - gy * 272};
}

function M_open_atlas()
{
   M.wanted = true;
   R_show("MAP");
   if (S.mode == "80") M_goto();
}

// walk the native browser to the page under us
function M_goto()
{
   if (!N_have_pos()) return;
   var p = M_page(N.lat, N.lng, M.zoom);
   M.gx = p.gx;
   M.gy = p.gy;
   M.queue = ["MAPS", "Z" + M.zoom, "B" + Math.floor(p.gx / 3) + "_" + Math.floor(p.gy / 3), "X" + p.gx + "_Y" + p.gy];
   M.idx = 0;
   M.scrolls = 0;
   M.active = true;
   U_cmd("02900");       // the browser list
}

function M_zoom(dir)
{
   var i = 0;
   for (var j = 0; j < M_ZOOMS.length; j++) if (M_ZOOMS[j] == M.zoom) i = j;
   i = Math.max(0, Math.min(M_ZOOMS.length - 1, i + dir));
   M.zoom = M_ZOOMS[i];
   if (S.mode == "80") M_goto();
}

// the name in the list without its extension, upper case
function M_entry(name)
{
   name = String(name).toUpperCase();
   var dot = name.lastIndexOf(".");
   return dot > 0 ? name.substr(0, dot) : name;
}

// called with every picture event
function M_picture_event()
{
   var p = S.pic;
   // a page arrived in one of the two slots: show it, confirm it (as stock)
   if (p.load0 == "2" && p.serial0 != M.serial0)
   {
      M.serial0 = p.serial0;
      M_show_slot(0, p.serial0);
   }
   if (p.load1 == "2" && p.serial1 != M.serial1)
   {
      M.serial1 = p.serial1;
      M_show_slot(1, p.serial1);
   }
   if (!M.active || M.idx >= M.queue.length) return;
   var target = M.queue[M.idx];
   for (var i = 0; i < p.names.length; i++)
   {
      if (M_entry(p.names[i]) == target)
      {
         U_cmd(U_bid(2917 + i));
         M.idx++;
         M.scrolls = 0;
         if (M.idx >= M.queue.length) M.active = false;
         return;
      }
   }
   if (M.scrolls >= 60 || p.names[0] == "")
   {
      M.active = false;
      M.failed = target;
      S.dirty = true;
      return;
   }
   M.scrolls++;
   U_cmd(target < M_entry(p.names[0]) ? "02924" : "02923");
}

function M_show_slot(slot, serial)
{
   M.slot = slot;
   M.slotAt = getTimer();
   if (R.screen == "MAP") M_load_page(R.content);
   MFExt.command("[FLX]-->pct:" + slot + ")" + serial);
}

function M_load_page(c)
{
   if (M.slot < 0 || c.page == undefined) return;
   var h = c.page.createEmptyMovieClip("img", 1);
   h.loadMovie("PICFULL.jpg" + (200 + M.slot));
}

R_add("MAP", "NAV", function (c)
{
   U_rect(c, 0, 0, W, H, 0x000000);
   c.page = c.createEmptyMovieClip("page", 1);
   c.over = c.createEmptyMovieClip("over", 2);
   c.note = U_text(c, "note", 90, 90, 300, 90, "", 13, C_TXT, false, "center", true);
   U_button(c, "back", 6, 6, 64, 36, "BACK", function () { M.wanted = false; R_show("NAV"); }, "plain", 12);
   U_button(c, "zo", 6, 186, 44, 38, "\u2212", function () { M_zoom(-1); }, "plain", 18);
   U_button(c, "zi", 6, 228, 44, 38, "+", function () { M_zoom(1); }, "plain", 18);
   U_button(c, "here", 76, 6, 64, 36, "HERE", function () { M_goto(); }, "plain", 12);
   M_load_page(c);
}, function (c)
{
   var msg = "";
   if (S.mode != "80") msg = "The map pages are shown by the head unit's picture viewer.\nOpen it with the unit's picture / SD button; SOEKUL then finds the page.";
   else if (!N_have_pos()) msg = "Waiting for a position\u2026";
   else if (M.failed != undefined && !M.active) msg = "This area is not in the map pages on the SD card (" + M.failed + ").";
   else if (M.slot < 0) msg = "Loading\u2026";
   U_set(c.note, msg);
   c.note._visible = msg != "";
   // position marker on the page, when the page shown is ours
   var key = N.lat + "," + N.lng + "," + M.gx + "," + M.gy + "," + M.slotAt;
   if (key == M.shown) return;
   M.shown = key;
   c.over.clear();
   if (!N_have_pos() || M.slot < 0) return;
   var p = M_page(N.lat, N.lng, M.zoom);
   if (p.gx != M.gx || p.gy != M.gy) return;
   c.over.beginFill(0xffffff, 100);
   c.over.lineStyle(2, 0x0b0e13, 100);
   U_dot(c.over, p.x, p.y, 7);
   c.over.endFill();
   c.over.lineStyle();
});

// when the picture viewer opens (native 80) and the map was asked for, or
// the viewer was opened by hand, drive it to our page
function M_on_mode(mode)
{
   if (mode == "80")
   {
      if (R.screen != "MAP") R_show("MAP");
      M_goto();
   }
}

// ---------------------------------------------------------------------------
// Destination to the bridge (it routes; docs/protocols.md "destination code").
// The only way from here to the bridge is the track-skip buttons: four presses
// PREV NEXT PREV NEXT, then 16 bits (PREV 0, NEXT 1): 2-bit command (1 route,
// 2 stop), 12-bit place index in R_PLACES order, 2-bit check (number of 1s in
// the 14 bits, mod 4). The bridge echoes the place in N:; no echo in NS_WAIT ms
// and the code goes again, NS_TRIES times. Bluetooth audio must be the source.
// ---------------------------------------------------------------------------
var NS = {queue: [], next: 0, cmd: 0, place: -1, tries: 0, sentAt: 0, failed: false, heard: false};
var NS_GAP = 320;         // ms between presses
var NS_WAIT = 7000;
var NS_TRIES = 3;
var NS_STATES = ["", "No road map on the bridge", "Waiting for GPS", "Finding a route", "No route found",
   "Head for the route", "", "Finding a new route", "Arrived", "Place not on the bridge"];

function N_place_index(name)
{
   var all = N_places();
   if (all == N_PLACES) return -1;      // the built-in list only: the bridge has no index for it
   for (var i = 0; i < all.length; i++) if (all[i][0] == name) return i;
   return -1;
}

function NS_code(cmd, place)
{
   var v = (cmd << 12) | (place & 0xFFF);
   var ones = 0;
   for (var b = 0; b < 14; b++) if ((v >> b) & 1) ones++;
   v = (v << 2) | (ones & 3);
   var keys = ["01901", "01900", "01901", "01900"];
   for (var k = 15; k >= 0; k--) keys.push(((v >> k) & 1) ? "01900" : "01901");
   return keys;
}

function NS_send(cmd, place)
{
   NS.cmd = cmd;
   NS.place = place;
   NS.failed = false;
   NS.heard = false;
   NS.tries = 0;
   if (cmd == 1 && place < 0) { NS.failed = true; NS.queue = []; S.dirty = true; return; }
   NS_go();
}

function NS_go()
{
   NS.queue = NS_code(NS.cmd, NS.place);
   NS.tries++;
   NS.next = getTimer();
   NS.sentAt = 0;
}

// from the 100 ms timer
function NS_tick()
{
   var now = getTimer();
   if (NS.queue.length > 0)
   {
      if (now < NS.next) return;
      U_cmd(NS.queue.shift());
      NS.next = now + NS_GAP;
      if (NS.queue.length == 0) NS.sentAt = now;
      return;
   }
   if (NS.sentAt == 0 || NS.heard || NS.failed) return;
   if (now - NS.sentAt < NS_WAIT) return;
   if (NS.tries < NS_TRIES) NS_go();
   else { NS.failed = true; S.dirty = true; }
}

// a data string arrived: did the bridge take the code?
function NS_heard()
{
   if (NS.sentAt == 0 || NS.heard) return;
   var ok = NS.cmd == 1 ? (N.navPlace == NS.place && N.navState > 0) : N.navState <= 0;
   if (ok) { NS.heard = true; S.dirty = true; }
}

function NS_routing() { return N.navState >= 5 && N.navState <= 8 && N.navAt > 0 && getTimer() - N.navAt < 15000; }

function NS_text()
{
   if (NS.queue.length > 0) return "Sending destination";
   if (NS.failed && NS.place < 0 && NS.cmd == 1) return "No route to this place";
   if (NS.failed) return "Bridge did not answer";
   if (N.dest == null || N.navState <= 0 || N.navState >= NS_STATES.length) return NS.sentAt > 0 && !NS.heard ? "Sending destination" : "";
   if (N.navVer > 0 && typeof (R_PLACES_VER) == "number" && N.navVer != R_PLACES_VER) return "Bridge map is a different version";
   return NS_STATES[N.navState];
}

function NS_detail()
{
   if (NS.queue.length > 0 || (NS.sentAt > 0 && !NS.heard && !NS.failed)) return "Track skips carry it: keep Bluetooth audio on";
   if (NS.failed && NS.place < 0) return "Not in the bridge's place list";
   if (NS.failed) return "Switch the source to Bluetooth audio, then pick it again";
   if (N.navState == 2) return "The bridge GPS needs a clear sky view";
   if (N.navState == 5) return "Drive onto the first road of the route";
   if (N.navState == 8) return N.dest == null ? "" : N.dest.name;
   return "";
}

function NS_eta_text(s)
{
   var m = Math.round(s / 60);
   return m < 60 ? m + " min" : Math.floor(m / 60) + " h " + (m % 60) + " min";
}
