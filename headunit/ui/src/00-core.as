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

// Touch only works reliably left of x = 360 on this unit's panel: everything
// pressable lives in the rail and the content area; the right column only shows.
var RAIL_W = 72;
var CX = 72;          // content area
var CW = 288;
var SIDE_X = 360;     // right column (display only)
var SIDE_W = 120;

// palette: dark, warm accent (readable at night, no glare)
var C_BG = 0x0b0e13;
var C_PANEL = 0x161b23;
var C_RAISE = 0x202733;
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
   U_text(b, "t", 2, 0, w - 4, h, label, size == undefined ? 13 : size, C_TXT, true, "center", false);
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

function U_button_paint(b, pressed)
{
   var bg = b.bg;
   bg.clear();
   var c = C_RAISE;
   var tc = C_TXT;
   if (b.style == "accent") { c = C_ACC; tc = 0x1a1206; }
   else if (b.style == "on") { c = C_ACC_D; tc = C_ACC; }
   else if (b.style == "danger") { c = C_BAD; }
   else if (b.style == "good") { c = C_GOOD; tc = 0x08200f; }
   else if (b.style == "ghost") { c = C_PANEL; tc = C_DIM; }
   if (!b.enabled2) { c = C_PANEL; tc = 0x4a5260; }
   if (pressed) c = C_ACC;
   U_box(bg, 0, 0, b.w, b.h, c, 5);
   var f = b.t.getTextFormat();
   f.color = pressed ? 0x1a1206 : tc;
   b.t.setTextFormat(f);
   b.t.setNewTextFormat(f);
   // vertically centre one or two lines
   b.t._y = Math.max(0, Math.floor((b.h - b.t.textHeight - 4) / 2));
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
   b.label = label;
   b.t.text = label;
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
