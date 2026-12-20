// ---------------------------------------------------------------------------
// Roads for the NAV page, from build/maps/roads.as (headunit/maps/roads.py:
// OpenStreetMap, three layers of tiles, polyline-encoded). Without that file
// R_DATA is undefined and NAV keeps its plain grid.
//
// The roads are drawn once around an anchor position into their own clips and
// then only moved as the car moves; they are drawn again when the car nears
// the edge of what was drawn, or the scale changes. Drawing is spread over the
// 100 ms ticks (RD_tick: at most RD_BUDGET ms each, nearest tiles first), so
// a slow unit fills the map in gradually instead of freezing.
// ---------------------------------------------------------------------------
var RD = {mc: null, lat0: 0, lng0: 0, mpp: 0, kx: 1, queue: [], drawn: 0, at: 0, took: -1, draws: 0, busy: 0};
var RD_BUDGET = 40;
var RD_KY = 110540;                 // metres per degree of latitude
var RD_HX = 260;                    // half-size of the drawn area, px (map is 288 x 158)
var RD_HY = 190;
// class: [width, colour] (class "0" motorway/trunk, "1" primary, "2" secondary/tertiary, "3" minor)
var RD_STYLE = [[4, 0xc98b3a], [3, 0x9c8550], [2.5, 0x55606f], [2, 0x2f3846]];

function RD_have() { return typeof (R_DATA) == "object"; }

// A tile's data string, or undefined. Chunks ("key:data key:data ...", in key order)
// are found by binary search on R_FIRST and split on first use; a few are kept.
var RD_cache = [];          // [{L, i, tiles}], most recent first
function RD_tile(L, iy, ix)
{
   var k = iy * 100000 + ix;
   var f = R_FIRST[L];
   var lo = 0;
   var hi = f.length - 1;
   if (hi < 0 || k < f[0]) return undefined;
   while (lo < hi)
   {
      var mid = Math.ceil((lo + hi) / 2);
      if (f[mid] <= k) lo = mid;
      else hi = mid - 1;
   }
   var c = null;
   for (var j = 0; j < RD_cache.length; j++)
   {
      if (RD_cache[j].L == L && RD_cache[j].i == lo) { c = RD_cache[j]; break; }
   }
   if (c == null)
   {
      c = {L: L, i: lo, tiles: {}};
      var parts = R_DATA[L][lo].split(" ");
      for (var p = 0; p < parts.length; p++)
      {
         var at = parts[p].indexOf(":");
         c.tiles[parts[p].substr(0, at)] = parts[p].substr(at + 1);
      }
      RD_cache.unshift(c);
      if (RD_cache.length > 6) RD_cache.pop();
   }
   return c.tiles[k];
}

// layers shown at this scale (metres per pixel), drawn major first
function RD_layers(mpp)
{
   var l = ["A"];
   if (mpp <= 50) l.push("B");
   if (mpp <= 10) l.push("C");
   return l;
}

// mc: a clip with children "C", "B", "A" stacked minor under major
function RD_setup(mc)
{
   mc.createEmptyMovieClip("C", 1);
   mc.createEmptyMovieClip("B", 2);
   mc.createEmptyMovieClip("A", 3);
   RD.mc = mc;
   RD.mpp = 0;
   RD.queue = [];
}

// Place the roads under the car at screen (ox, oy); start a new drawing if needed.
function RD_place(lat, lng, mpp, ox, oy)
{
   if (RD.mc == null || !RD_have()) return;
   var dx = (lng - RD.lng0) * RD.kx / mpp;
   var dy = -(lat - RD.lat0) * RD_KY / mpp;
   if (mpp != RD.mpp || Math.abs(dx) > RD_HX - 150 || Math.abs(dy) > RD_HY - 105)
   {
      RD_start(lat, lng, mpp);
      dx = 0;
      dy = 0;
   }
   RD.mc._x = ox - dx;
   RD.mc._y = oy - dy;
}

function RD_start(lat, lng, mpp)
{
   RD.lat0 = lat;
   RD.lng0 = lng;
   RD.mpp = mpp;
   RD.kx = 111320 * Math.cos(lat * Math.PI / 180);
   RD.mc.A.clear();
   RD.mc.B.clear();
   RD.mc.C.clear();
   RD.queue = [];
   RD.drawn = 0;
   RD.at = getTimer();
   RD.busy = 0;
   RD.draws++;
   var dLat = RD_HY * mpp / RD_KY;
   var dLng = RD_HX * mpp / RD.kx;
   var layers = RD_layers(mpp);
   for (var li = 0; li < layers.length; li++)
   {
      var L = layers[li];
      var size = R_TILE[L];
      var tiles = [];
      for (var iy = Math.floor((lat - dLat) / size); iy <= Math.floor((lat + dLat) / size); iy++)
      {
         for (var ix = Math.floor((lng - dLng) / size); ix <= Math.floor((lng + dLng) / size); ix++)
         {
            if (RD_tile(L, iy, ix) == undefined) continue;
            var cy = (iy + 0.5) * size - lat;
            var cx = ((ix + 0.5) * size - lng) * RD.kx / RD_KY;
            tiles.push({L: L, iy: iy, ix: ix, d: cx * cx + cy * cy});
         }
      }
      tiles.sortOn("d", Array.NUMERIC);
      for (var t = 0; t < tiles.length; t++) RD.queue.push(tiles[t]);
   }
}

function RD_tick()
{
   if (RD.queue.length == 0) return;
   if (RD.mc == null || RD.mc._parent == undefined) { RD.queue = []; RD.mc = null; return; }
   var t0 = getTimer();
   while (RD.queue.length > 0 && getTimer() - t0 < RD_BUDGET)
   {
      var t = RD.queue.shift();
      RD_draw_tile(RD.mc[t.L], RD_tile(t.L, t.iy, t.ix), t.iy * R_TILE[t.L], t.ix * R_TILE[t.L]);
      RD.drawn++;
   }
   RD.busy += getTimer() - t0;
   if (RD.queue.length == 0) RD.took = getTimer() - RD.at;
}

// for the SYSTEM page: how the unit copes
function RD_status()
{
   if (!RD_have()) return "roads: none built in";
   return "roads: " + RD.draws + " draws, last " + RD.drawn + " tiles" + (RD.queue.length > 0 ? " (" + RD.queue.length + " to go)" : "") +
      (RD.took >= 0 ? ", done in " + RD.took + " ms (" + RD.busy + " ms drawing)" : "");
}

// One tile: class characters ("0".."3") start a road; then polyline numbers,
// each a delta from the point before (from the tile corner at first), in R_UNIT degrees.
function RD_draw_tile(m, s, lat, lng)
{
   var mpp = RD.mpp;
   var tx = (lng - RD.lng0) * RD.kx / mpp;
   var ty = -(lat - RD.lat0) * RD_KY / mpp;
   var sx = RD.kx * R_UNIT / mpp;
   var sy = -RD_KY * R_UNIT / mpp;
   var wk = mpp <= 5 ? 1.5 : (mpp >= 120 ? 0.6 : 1);
   var n = s.length;
   var i = 0;
   var X = 0;
   var Y = 0;
   var first = true;
   while (i < n)
   {
      var c = s.charCodeAt(i);
      if (c < 63)
      {
         var st = RD_STYLE[c - 48];
         m.lineStyle(st[0] * wk, st[1], 100);
         first = true;
         i++;
         continue;
      }
      var r = 0;
      var sh = 0;
      var b;
      do { b = s.charCodeAt(i++) - 63; r |= (b & 31) << sh; sh += 5; } while (b >= 32);
      var vy = (r & 1) ? ~(r >> 1) : (r >> 1);
      r = 0;
      sh = 0;
      do { b = s.charCodeAt(i++) - 63; r |= (b & 31) << sh; sh += 5; } while (b >= 32);
      var vx = (r & 1) ? ~(r >> 1) : (r >> 1);
      Y += vy;          // every point is a delta, a road's first from the last road's end
      X += vx;
      if (first)
      {
         m.moveTo(tx + X * sx, ty + Y * sy);
         first = false;
      }
      else m.lineTo(tx + X * sx, ty + Y * sy);
   }
}
