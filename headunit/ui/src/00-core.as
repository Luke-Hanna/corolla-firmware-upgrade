// ============================================================================
//  SOEKUL 2 - replacement UI movie for the Fujitsu TEN 11G-AVN head unit
//
//  One frame; everything is drawn by script. The native side talks to the
//  movie through two host objects:
//    MFExt.command(bid[, 0])           button presses out (see U_cmd)
//    ExtendedEvents.<name>.onEvent      state in (see 20-events.as)
//  docs/native-interface.md is the reference for every number used here.
//
//  Files are concatenated in name order by headunit/ui/build.py.
// ============================================================================

var W = 480;
var H = 272;

_focusrect = false;    // no yellow keyboard-focus boxes

// Touch only works reliably left of x = 360 on this unit's panel: everything
// pressable lives in the rail and the content area; the right column only shows.
var RAIL_W = 72;
var CX = 72;          // content area
var CW = 288;
var SIDE_X = 360;     // right column (display only)
var SIDE_W = 120;

// palette: dark, warm accent (readable at night, no glare)
var C_BG = 0x0b0e13;
var C_BG2 = 0x121823;  // top of the background gradient
var C_PANEL = 0x161b23;
var C_RAISE = 0x222a37;
var C_EDGE = 0x313b4b; // top highlight of raised things
var C_LINE = 0x2a3240;
var C_TXT = 0xedf0f4;
var C_DIM = 0x8a94a3;
var C_ACC = 0xffa62b;
var C_ACC_D = 0x4a3410;
var C_GOOD = 0x52c47a;
var C_BAD = 0xe0524f;
var C_KEY = 0xff00ff;  // the reverse camera picture shows wherever the frame is exactly this

var FONT = "Tahoma";   // ROM font; not embedded

// ---------------------------------------------------------------------------
// Native commands.
// The native side ignores a BID sent in the wrong form, so U_cmd uses the
// form the stock movie uses for each BID: radio, CD, INFO menu, agreement,
// camera and alert buttons are sent alone, everything else with a 0.
// ---------------------------------------------------------------------------
var SIM = (_global.MFExt == undefined);

function U_bid(n)
{
   var s = String(n);
   while (s.length < 5) s = "0" + s;
   return s;
}

// Note: AVM1 reads a string with a leading zero as octal (Number("04304")
// is 2244), so numbers from strings always go through parseInt(s, 10).
function U_one_arg(bid)
{
   var n = parseInt(String(bid), 10);
   if (n == 0 || n == 1 || n == 300 || n == 400 || n == 401 || n == 417 || n == 418) return true;
   if (n >= 500 && n <= 511) return true;
   if (n >= 520 && n <= 524) return true;
   if (n >= 700 && n <= 712) return true;
   if (n >= 721 && n <= 726) return true;
   if (n >= 1100 && n <= 1119) return true;
   if (n == 2126 || n == 2133 || n == 2134 || n == 2247 || n == 2324) return true;
   if (n >= 2700 && n <= 2799) return true;
   if (n >= 4100 && n <= 4131) return true;
   if (n == 4200 || n == 4900 || n == 4901) return true;
   if (n >= 4300 && n <= 4306) return true;
   if (n >= 5000 && n <= 5004) return true;
   if (n >= 5300 && n <= 5302) return true;
   return false;
}

var U_log = [];       // last commands, newest last (SYSTEM screen, tests)
function U_cmd(bid)
{
   bid = U_bid(bid);
   if (U_one_arg(bid)) MFExt.command(bid);
   else MFExt.command(bid, 0);
   U_log.push(bid);
   if (U_log.length > 24) U_log.shift();
}

// ---------------------------------------------------------------------------
// Drawing helpers. Everything is a movie clip under a parent; screens are
// rebuilt from scratch when they change (cheap at this size) and update
// their text fields in place otherwise.
// ---------------------------------------------------------------------------
var U_depth = 100;
function U_next() { U_depth++; return U_depth; }

function U_rect(mc, x, y, w, h, color, alpha)
{
   mc.beginFill(color, alpha == undefined ? 100 : alpha);
   mc.moveTo(x, y);
   mc.lineTo(x + w, y);
   mc.lineTo(x + w, y + h);
   mc.lineTo(x, y + h);
   mc.lineTo(x, y);
   mc.endFill();
}

// rectangle with corners cut by r (reads as rounded at this size, cheap)
function U_box(mc, x, y, w, h, color, r, alpha)
{
   if (r == undefined) r = 4;
   mc.beginFill(color, alpha == undefined ? 100 : alpha);
   mc.moveTo(x + r, y);
   mc.lineTo(x + w - r, y);
   mc.lineTo(x + w, y + r);
   mc.lineTo(x + w, y + h - r);
   mc.lineTo(x + w - r, y + h);
   mc.lineTo(x + r, y + h);
   mc.lineTo(x, y + h - r);
   mc.lineTo(x, y + r);
   mc.lineTo(x + r, y);
   mc.endFill();
}

// properly rounded rectangle
function U_round(mc, x, y, w, h, r, color, alpha)
{
   r = Math.min(r, Math.floor(Math.min(w, h) / 2));
   mc.beginFill(color, alpha == undefined ? 100 : alpha);
   mc.moveTo(x + r, y);
   mc.lineTo(x + w - r, y);
   mc.curveTo(x + w, y, x + w, y + r);
   mc.lineTo(x + w, y + h - r);
   mc.curveTo(x + w, y + h, x + w - r, y + h);
   mc.lineTo(x + r, y + h);
   mc.curveTo(x, y + h, x, y + h - r);
   mc.lineTo(x, y + r);
   mc.curveTo(x, y, x + r, y);
   mc.endFill();
}

// vertical gradient fill, top colour to bottom colour
function U_vgrad(mc, x, y, w, h, top, bottom, r)
{
   var m = {matrixType: "box", x: x, y: y, w: w, h: h, r: Math.PI / 2};
   mc.beginGradientFill("linear", [top, bottom], [100, 100], [0, 255], m);
   if (r == undefined || r == 0)
   {
      mc.moveTo(x, y); mc.lineTo(x + w, y); mc.lineTo(x + w, y + h); mc.lineTo(x, y + h); mc.lineTo(x, y);
   }
   else
   {
      mc.moveTo(x + r, y);
      mc.lineTo(x + w - r, y);
      mc.curveTo(x + w, y, x + w, y + r);
      mc.lineTo(x + w, y + h - r);
      mc.curveTo(x + w, y + h, x + w - r, y + h);
      mc.lineTo(x + r, y + h);
      mc.curveTo(x, y + h, x, y + h - r);
      mc.lineTo(x, y + r);
      mc.curveTo(x, y, x + r, y);
   }
   mc.endFill();
}

function U_circle(mc, cx, cy, r, color, alpha)
{
   var k = 0.4142 * r;
   var d = 0.7071 * r;
   mc.beginFill(color, alpha == undefined ? 100 : alpha);
   mc.moveTo(cx + r, cy);
   mc.curveTo(cx + r, cy + k, cx + d, cy + d);
   mc.curveTo(cx + k, cy + r, cx, cy + r);
   mc.curveTo(cx - k, cy + r, cx - d, cy + d);
   mc.curveTo(cx - r, cy + k, cx - r, cy);
   mc.curveTo(cx - r, cy - k, cx - d, cy - d);
   mc.curveTo(cx - k, cy - r, cx, cy - r);
   mc.curveTo(cx + k, cy - r, cx + d, cy - d);
   mc.curveTo(cx + r, cy - k, cx + r, cy);
   mc.endFill();
}

function U_poly(mc, pts, color)
{
   mc.beginFill(color, 100);
   mc.moveTo(pts[0], pts[1]);
   for (var i = 2; i < pts.length; i += 2) mc.lineTo(pts[i], pts[i + 1]);
   mc.lineTo(pts[0], pts[1]);
   mc.endFill();
}

// Vector icons, centred on (cx, cy), about 2s across.
function U_icon(mc, name, cx, cy, s, color, hole)
{
   if (hole == undefined) hole = C_BG;     // colour behind the icon, for cut-outs
   var t = s * 0.28;              // stroke-ish thickness
   if (name == "play") U_poly(mc, [cx - s * 0.6, cy - s, cx + s, cy, cx - s * 0.6, cy + s], color);
   else if (name == "pause")
   {
      U_round(mc, cx - s * 0.8, cy - s, s * 0.6, s * 2, 2, color);
      U_round(mc, cx + s * 0.2, cy - s, s * 0.6, s * 2, 2, color);
   }
   else if (name == "next" || name == "prev")
   {
      var d = name == "next" ? 1 : -1;
      U_poly(mc, [cx - d * s, cy - s * 0.8, cx, cy, cx - d * s, cy + s * 0.8], color);
      U_poly(mc, [cx, cy - s * 0.8, cx + d * s, cy, cx, cy + s * 0.8], color);
      U_rect(mc, d > 0 ? cx + s : cx - s - t, cy - s * 0.8, t, s * 1.6, color);
   }
   else if (name == "left") U_poly(mc, [cx + s * 0.5, cy - s * 0.8, cx - s * 0.6, cy, cx + s * 0.5, cy + s * 0.8], color);
   else if (name == "right") U_poly(mc, [cx - s * 0.5, cy - s * 0.8, cx + s * 0.6, cy, cx - s * 0.5, cy + s * 0.8], color);
   else if (name == "up") U_poly(mc, [cx - s * 0.8, cy + s * 0.5, cx, cy - s * 0.6, cx + s * 0.8, cy + s * 0.5], color);
   else if (name == "down") U_poly(mc, [cx - s * 0.8, cy - s * 0.5, cx, cy + s * 0.6, cx + s * 0.8, cy - s * 0.5], color);
   else if (name == "music")
   {
      U_circle(mc, cx - s * 0.45, cy + s * 0.6, s * 0.4, color);
      U_rect(mc, cx - s * 0.13, cy - s, t * 0.8, s * 1.6, color);
      U_poly(mc, [cx - s * 0.13, cy - s, cx + s * 0.75, cy - s * 0.55, cx + s * 0.75, cy - s * 0.15, cx - s * 0.13, cy - s * 0.55], color);
   }
   else if (name == "radio")
   {
      U_line(mc, cx - s * 0.6, cy - s * 0.35, cx + s * 0.5, cy - s, color, t * 0.7);
      U_round(mc, cx - s, cy - s * 0.4, s * 2, s * 1.4, 3, color);
      U_circle(mc, cx + s * 0.4, cy + s * 0.3, s * 0.35, hole);
      U_rect(mc, cx - s * 0.75, cy - s * 0.05, s * 0.7, t * 0.5, hole);
      U_rect(mc, cx - s * 0.75, cy + s * 0.35, s * 0.7, t * 0.5, hole);
   }
   else if (name == "nav") U_poly(mc, [cx, cy - s, cx + s * 0.8, cy + s, cx, cy + s * 0.45, cx - s * 0.8, cy + s], color);
   else if (name == "phone")
   {
      mc.lineStyle(t * 1.3, color, 100);
      mc.moveTo(cx - s * 0.55, cy - s * 0.8);
      mc.curveTo(cx - s * 0.9, cy + s * 0.55, cx + s * 0.6, cy + s * 0.8);
      mc.lineStyle();
      U_circle(mc, cx - s * 0.5, cy - s * 0.78, s * 0.3, color);
      U_circle(mc, cx + s * 0.62, cy + s * 0.68, s * 0.3, color);
   }
   else if (name == "more")
   {
      var q = s * 0.8;
      U_round(mc, cx - s, cy - s, q, q, 2, color);
      U_round(mc, cx + s - q, cy - s, q, q, 2, color);
      U_round(mc, cx - s, cy + s - q, q, q, 2, color);
      U_round(mc, cx + s - q, cy + s - q, q, q, 2, color);
   }
   else if (name == "bt")
   {
      mc.lineStyle(t * 0.8, color, 100);
      mc.moveTo(cx - s * 0.5, cy - s * 0.45);
      mc.lineTo(cx + s * 0.5, cy + s * 0.45);
      mc.lineTo(cx, cy + s);
      mc.lineTo(cx, cy - s);
      mc.lineTo(cx + s * 0.5, cy - s * 0.45);
      mc.lineTo(cx - s * 0.5, cy + s * 0.45);
      mc.lineStyle();
   }
   else if (name == "sound")
   {
      var xs = [-0.7, 0, 0.7];
      var ks = [0.3, -0.45, 0.15];
      for (var i = 0; i < 3; i++)
      {
         U_rect(mc, cx + xs[i] * s - t * 0.3, cy - s, t * 0.6, s * 2, color);
         U_round(mc, cx + xs[i] * s - s * 0.25, cy + ks[i] * s - s * 0.15, s * 0.5, s * 0.3, 2, color);
      }
   }
   else if (name == "map")
   {
      U_poly(mc, [cx - s, cy - s * 0.7, cx - s * 0.35, cy - s, cx - s * 0.35, cy + s * 0.7, cx - s, cy + s], color);
      U_poly(mc, [cx - s * 0.25, cy - s, cx + s * 0.3, cy - s * 0.7, cx + s * 0.3, cy + s, cx - s * 0.25, cy + s * 0.7], color);
      U_poly(mc, [cx + s * 0.4, cy - s * 0.7, cx + s, cy - s, cx + s, cy + s * 0.7, cx + s * 0.4, cy + s], color);
   }
   else if (name == "system")
   {
      U_circle(mc, cx, cy, s, color);
      U_circle(mc, cx, cy, s * 0.72, hole);
      U_rect(mc, cx - t * 0.4, cy - s * 0.15, t * 0.8, s * 0.6, color);
      U_circle(mc, cx, cy - s * 0.4, t * 0.5, color);
   }
}

function U_line(mc, x1, y1, x2, y2, color, width, alpha)
{
   mc.lineStyle(width == undefined ? 1 : width, color, alpha == undefined ? 100 : alpha);
   mc.moveTo(x1, y1);
   mc.lineTo(x2, y2);
   mc.lineStyle();
}

function U_fmt(size, color, bold, align)
{
   var f = new TextFormat();
   f.font = FONT;
   f.size = size;
   f.color = color == undefined ? C_TXT : color;
   f.bold = bold == true;
   f.align = align == undefined ? "left" : align;
   return f;
}

// text field; returns it so callers can update .text later
function U_text(mc, name, x, y, w, h, text, size, color, bold, align, multiline)
{
   var d = mc.getNextHighestDepth();
   mc.createTextField(name, d, x, y, w, h);
   var t = mc[name];
   t.embedFonts = false;
   t.selectable = false;
   t.multiline = multiline == true;
   t.wordWrap = multiline == true;
   t.setNewTextFormat(U_fmt(size, color, bold, align));
   t.text = text == undefined ? "" : String(text);
   return t;
}

// sets text only when it changed (text layout is slow on this CPU)
function U_set(t, s)
{
   s = s == undefined ? "" : String(s);
   if (t.text != s) t.text = s;
}

// Button: a clip with a background, a label and an action on press (the
// panel reports presses reliably; releases less so). `style`: "plain",
// "accent", "ghost", "danger", "on".
function U_button(parent, name, x, y, w, h, label, action, style, size)
{
   var b = parent.createEmptyMovieClip(name, parent.getNextHighestDepth());
   b._x = x;
   b._y = y;
   b.w = w;
   b.h = h;
   b.style = style == undefined ? "plain" : style;
   b.label = label;
   b.enabled2 = true;
   b.bg = b.createEmptyMovieClip("bg", 1);
   b.ic = b.createEmptyMovieClip("ic", 2);
   b.tabEnabled = false;
   b._focusrect = false;
   U_text(b, "t", 2, 0, w - 4, h, "", size == undefined ? 13 : size, C_TXT, true, "center", false);
   U_button_take_label(b, label);
   U_button_paint(b, false);
   b.action = action;
   b.onPress = function ()
   {
      if (!this.enabled2) return;
      U_button_paint(this, true);
      this.pressAt = getTimer();
      U_flash_list.push(this);
      this.action();
   };
   return b;
}

// "@icon" draws an icon; "@icon|TEXT" an icon with text under it; anything
// else is plain text
function U_button_take_label(b, label)
{
   b.label = label;
   var s = label == undefined ? "" : String(label);
   b.icon = "";
   if (s.charAt(0) == "@")
   {
      var p = s.substr(1).split("|");
      b.icon = p[0];
      s = p.length > 1 ? p[1] : "";
   }
   b.t.text = s;
}

// styles: plain, accent, on, good, danger, ghost, rail, round, roundacc
function U_button_paint(b, pressed)
{
   var bg = b.bg;
   bg.clear();
   b.ic.clear();
   var st = b.style;
   var c = C_RAISE;
   var tc = C_TXT;
   var edge = true;
   if (st == "accent" || st == "roundacc") { c = C_ACC; tc = 0x1a1206; edge = false; }
   else if (st == "on") { c = C_ACC_D; tc = C_ACC; edge = false; }
   else if (st == "danger") { c = C_BAD; edge = false; }
   else if (st == "good") { c = C_GOOD; tc = 0x08200f; edge = false; }
   else if (st == "ghost") { c = C_PANEL; tc = C_DIM; edge = false; }
   else if (st == "rail") { c = -1; tc = C_DIM; edge = false; }
   else if (st == "railon") { c = C_RAISE; tc = C_ACC; edge = false; }
   if (!b.enabled2) { c = C_PANEL; tc = 0x4a5260; edge = false; }
   if (pressed) { c = C_ACC; tc = 0x1a1206; edge = false; }
   var w = b.w;
   var h = b.h;
   if (st == "round" || st == "roundacc")
   {
      var r = Math.min(w, h) / 2;
      if (edge) U_circle(bg, w / 2, h / 2, r, C_EDGE);
      U_circle(bg, w / 2, h / 2 + (edge ? 1 : 0), r - (edge ? 1 : 0), c);
   }
   else if (c >= 0)
   {
      var rr = Math.min(10, Math.floor(h / 4));
      if (edge) U_round(bg, 0, 0, w, h, rr, C_EDGE);
      U_round(bg, 0, edge ? 1 : 0, w, h - (edge ? 1 : 0), rr, c);
   }
   if (st == "railon" && !pressed) U_round(bg, 0, h * 0.2, 3, h * 0.6, 1, C_ACC);
   var f = b.t.getTextFormat();
   f.color = tc;
   b.t.setTextFormat(f);
   b.t.setNewTextFormat(f);
   if (b.icon != "")
   {
      if (b.t.text == "")
      {
         U_icon(b.ic, b.icon, w / 2, h / 2, Math.min(w, h) * 0.2, tc, c >= 0 ? c : C_PANEL);
      }
      else
      {
         var is = Math.min(11, h * 0.15);
         var gap = 6;
         var th = b.t.textHeight;
         var top = Math.floor((h - (2 * is + gap + th)) / 2);
         U_icon(b.ic, b.icon, w / 2, top + is, is, tc, c >= 0 ? c : C_PANEL);
         b.t._y = top + 2 * is + gap - 2;
      }
   }
   if (b.icon == "" || b.t.text == "")
      b.t._y = Math.max(0, Math.floor((h - b.t.textHeight - 4) / 2));
}

function U_button_style(b, style)
{
   if (b.style == style) return;
   b.style = style;
   U_button_paint(b, false);
}

function U_button_enable(b, on)
{
   if (b.enabled2 == on) return;
   b.enabled2 = on;
   U_button_paint(b, false);
}

function U_button_label(b, label)
{
   if (b.label == label) return;
   U_button_take_label(b, label);
   U_button_paint(b, false);
}

// pressed buttons light up for 150 ms
var U_flash_list = [];
function U_flash_tick()
{
   var now = getTimer();
   for (var i = U_flash_list.length - 1; i >= 0; i--)
   {
      var b = U_flash_list[i];
      if (now - b.pressAt > 150)
      {
         if (b.bg != undefined) U_button_paint(b, false);
         U_flash_list.splice(i, 1);
      }
   }
}

// "  98.1" -> "98.1"; trims spaces both ends
function U_trim(s)
{
   s = s == undefined ? "" : String(s);
   var a = 0;
   var b = s.length;
   while (a < b && s.charCodeAt(a) <= 32) a++;
   while (b > a && s.charCodeAt(b - 1) <= 32) b--;
   return s.substring(a, b);
}

function U_pad2(n)
{
   n = Math.floor(parseFloat(String(n)));
   return (n < 10 ? "0" : "") + n;
}

// first `n` characters with an ellipsis
function U_cut(s, n)
{
   s = String(s);
   return s.length > n ? s.substr(0, n - 1) + "\u2026" : s;
}
