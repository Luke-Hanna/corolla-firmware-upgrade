// ============================================================================
//  Shell: the rail on the left, the content area, the info column on the
//  right, popups, and the screen router.
//
//  +--------+-----------------------------+-------------+
//  | MUSIC  |                             |  12:34      |
//  | RADIO  |     content (288 x 272)     |  next turn  |
//  | NAV    |                             |  or song    |
//  | PHONE  |                             |  status     |
//  | MORE   |                             |  (no touch) |
//  +--------+-----------------------------+-------------+
// ============================================================================

var R = new Object();
R.screen = "";
R.screens = new Object();
R.content = null;
R.takeover = "";        // full-screen page shown instead of the shell
R.modal = "";           // popup over the shell

// layers
var L_shell = _root.createEmptyMovieClip("L_shell", 10);
var L_content = _root.createEmptyMovieClip("L_content", 20);
var L_popup = _root.createEmptyMovieClip("L_popup", 30);
var L_take = _root.createEmptyMovieClip("L_take", 40);
var L_osd = _root.createEmptyMovieClip("L_osd", 50);

// screen registry: rail = which rail button lights up
function R_add(name, rail, build, update)
{
   R.screens[name] = {rail: rail, build: build, update: update};
}

function R_show(name)
{
   var s = R.screens[name];
   if (s == undefined) return;
   if (name != "BTDEV") WK.active = false;     // the user went elsewhere: stop walking to the BT menu
   if (R.content != null) R.content.removeMovieClip();
   R.content = L_content.createEmptyMovieClip("c", 1);
   R.screen = name;
   R.shownAt = getTimer();
   s.build(R.content);
   s.update(R.content);
   R_rail_paint();
}

function R_update()
{
   S.dirty = false;
   R_takeover_check();
   if (R.takeover == "")
   {
      var s = R.screens[R.screen];
      if (s != undefined) s.update(R.content);
      R_side_update();
   }
   else
   {
      R.takeoverUpdate(L_take.c);
   }
   P_update();
}

// ---------------------------------------------------------------------------
// Native mode -> screen
// ---------------------------------------------------------------------------
var R_MODE_SCREEN = {m1: "RADIO", m2: "RADIO", m3: "RADIO", m4: "RADIO", m5: "CD", m6: "CD",
   m17: "MUSIC", m18: "MUSIC", m20: "SOUND", m80: "MAP", m100: "BTDEV", m101: "PHONE", m102: "CALL",
   m108: "PHONE", m109: "ENTRY", m120: "PHONE", m121: "PHONE", m123: "PHONE", m126: "SMS"};

// pages that belong to SOEKUL only: audio source changes do not pull the user out
var R_OWN = {NAV: true, MAP: true, MORE: true, SYSTEM: true, PLACES: true};

function R_is_audio_mode(m)
{
   var n = parseInt(m, 10);
   return (n >= 1 && n <= 16) || n == 17 || n == 18;
}

function R_mode_changed(mode, old)
{
   if (W_on_mode(mode)) return;       // a step of the walk to the Bluetooth menu
   if (mode == "21") return;           // opening animation
   if (mode == "80") { M_on_mode(mode); return; }   // picture viewer: the map atlas
   var name = R_MODE_SCREEN["m" + mode];
   if (R_OWN[R.screen] && (R_is_audio_mode(mode) || name == undefined)) return;
   if (name == undefined)
   {
      if (mode == "103" || mode == "127" || mode == "27") return;   // popups / takeovers
      var n = parseInt(mode, 10);
      if (n >= 22 && n <= 28) return;
      name = "NATIVE";
   }
   R_show(name);
}

// Caution screens (22 start-up caution, 23-25 language / legal pages, 26 SD
// card notice) are answered automatically and never shown: AGREE on the
// start-up caution, "do not show again" on the SD notice, BACK on the rest.
// The first answer waits 400 ms (the unit ignores commands sent the instant
// a mode arrives) and repeats every 1.5 s. If the unit is still there after 5
// tries the page is shown so it can be answered by hand.
var AG = {mode: "", next: 0, tries: 0, gaveUp: false};

function AG_answer(mode)
{
   if (mode == "22") return "04100";      // I agree
   if (mode == "26") return "04131";      // SD notice: do not show again
   return "04102";                        // back
}

function AG_tick()
{
   var n = parseInt(S.mode, 10);
   if (!(n >= 22 && n <= 26)) { AG.mode = ""; return; }
   var now = getTimer();
   if (AG.mode != S.mode)
   {
      AG.mode = S.mode;
      AG.tries = 0;
      AG.gaveUp = false;
      AG.next = now + 400;
   }
   if (AG.gaveUp || S.alt != 0 || now < AG.next) return;
   if (AG.tries >= 5)
   {
      AG.gaveUp = true;
      R_takeover_check();
      return;
   }
   AG.tries++;
   AG.next = now + 1500;
   U_cmd(AG_answer(S.mode));
}

// full-screen pages that replace the shell
function R_takeover_check()
{
   var want = "";
   var n = parseInt(S.mode, 10);
   if (S.stat >= 2 && S.stat <= 6) want = "UPDATE";
   else if (S.mode == "27") want = "CAMERA";
   else if (n == 28 || (n >= 22 && n <= 26 && AG.gaveUp)) want = "AGREE";
   if (want == R.takeover) return;
   L_take.c.removeMovieClip();
   R.takeover = want;
   if (want == "")
   {
      L_shell._visible = true;
      L_content._visible = true;
      R_update();
      return;
   }
   L_shell._visible = false;
   L_content._visible = false;
   var c = L_take.createEmptyMovieClip("c", 1);
   var t = R.screens[want];
   t.build(c);
   R.takeoverUpdate = t.update;
}

// ---------------------------------------------------------------------------
// Rail
// ---------------------------------------------------------------------------
var R_RAIL = [["MUSIC", "@music|MUSIC"], ["RADIO", "@radio|RADIO"], ["NAV", "@nav|NAV"], ["PHONE", "@phone|PHONE"], ["MORE", "@more|MORE"]];
var R_rail = [];

function R_build_shell()
{
   U_vgrad(L_shell, 0, 0, W, H, C_BG2, C_BG);
   U_vgrad(L_shell, 0, 0, RAIL_W, H, 0x19202b, 0x10141b);
   U_line(L_shell, RAIL_W - 1, 0, RAIL_W - 1, H, C_LINE, 1, 70);
   U_vgrad(L_shell, SIDE_X, 0, SIDE_W, H, 0x111721, 0x0a0d12);
   U_line(L_shell, SIDE_X, 0, SIDE_X, H, C_LINE, 1, 70);
   var bh = Math.floor(H / R_RAIL.length);
   for (var i = 0; i < R_RAIL.length; i++)
   {
      var b = U_button(L_shell, "rail" + i, 4, 3 + i * bh, RAIL_W - 9, bh - 6, R_RAIL[i][1], null, "rail", 9);
      b.key = R_RAIL[i][0];
      b.action = function () { R_rail_press(this.key); };
      R_rail.push(b);
   }
   R_side_build();
}

function R_rail_paint()
{
   var s = R.screens[R.screen];
   for (var i = 0; i < R_rail.length; i++)
      U_button_style(R_rail[i], s != undefined && s.rail == R_rail[i].key ? "railon" : "rail");
}

function R_rail_press(key)
{
   if (key == "MUSIC")
   {
      if (S.mode != "17" && S.mode != "18") U_cmd("00412");
      R_show("MUSIC");
   }
   else if (key == "RADIO")
   {
      var n = parseInt(S.mode, 10);
      if (n == 5 || n == 6) { R_show("CD"); return; }
      if (!(n >= 1 && n <= 4)) U_cmd("00401");
      R_show("RADIO");
   }
   else if (key == "NAV") R_show("NAV");
   else if (key == "PHONE")
   {
      if (S.mode != "101") U_cmd("00411");
      R_show("PHONE");
   }
   else R_show("MORE");
}

// ---------------------------------------------------------------------------
// Right column (display only)
// ---------------------------------------------------------------------------
var R_side = new Object();
function R_side_build()
{
   var m = L_shell.createEmptyMovieClip("side", 50);
   var x = SIDE_X + 8;
   var w = SIDE_W - 16;
   R_side.clock = U_text(m, "clock", x, 4, w, 36, "", 27, C_TXT, true, "center");
   R_side.src = U_text(m, "src", x, 38, w, 16, "", 9, C_ACC, true, "center");
   var card = m.createEmptyMovieClip("card", m.getNextHighestDepth());
   U_round(card, x - 2, 60, w + 4, 172, 10, C_EDGE, 60);
   U_round(card, x - 2, 61, w + 4, 171, 10, C_PANEL);
   R_side.art = m.createEmptyMovieClip("art", m.getNextHighestDepth());      // turn arrow / note
   R_side.art._x = SIDE_X + SIDE_W / 2;
   R_side.art._y = 100;
   R_side.big = U_text(m, "big", x, 130, w, 26, "", 18, C_ACC, true, "center");
   R_side.line1 = U_text(m, "l1", x + 2, 156, w - 4, 36, "", 11, C_TXT, true, "center", true);
   R_side.line2 = U_text(m, "l2", x + 2, 192, w - 4, 32, "", 10, C_DIM, false, "center", true);
   R_side.status = U_text(m, "st", x, 238, w, 30, "", 9, C_DIM, false, "center", true);
}

function R_clock_text()
{
   var c = U_trim(S.clock);
   if (c == "" || c.indexOf("*") >= 0) return "";
   var p = c.split(":");
   if (p.length < 2) return c;
   var h = parseInt(p[0], 10);
   if (S.clock24) return U_pad2(h) + ":" + p[1];
   var ampm = h >= 12 ? "pm" : "am";
   h = h % 12;
   if (h == 0) h = 12;
   return h + ":" + p[1] + ampm;
}

function R_side_update()
{
   U_set(R_side.clock, R_clock_text());
   U_set(R_side.src, R_source_name());
   // the NAV page shows the turn itself: the column shows the song there
   var turn = N_fresh() && N.turnDist != "" && R.screen != "NAV";
   if (R_side.turnShown != (turn ? N.turnDir : ""))
   {
      R_side.art.clear();
      if (turn) N_draw_arrow(R_side.art, N.turnDir, 22, C_ACC);
      else
      {
         U_circle(R_side.art, 0, 0, 26, C_RAISE);
         U_icon(R_side.art, "music", 0, 0, 12, C_DIM, C_RAISE);
      }
      R_side.turnShown = turn ? N.turnDir : "";
   }
   R_side.line1._y = turn ? 156 : 138;
   R_side.line2._y = turn ? 192 : 176;
   if (turn)
   {
      U_set(R_side.big, N_dist_text(N.turnDist));
      U_set(R_side.line1, U_cut(N.turnStreet, 34));
      U_set(R_side.line2, N.destName == "" ? "" : "to " + N.destName);
   }
   else
   {
      var t = R_now_playing();
      U_set(R_side.big, "");
      U_set(R_side.line1, U_cut(t[0], 40));
      U_set(R_side.line2, U_cut(t[1], 40));
   }
   var st = [];
   if (S.mute) st.push("MUTED");
   if (S.btDevice != "") st.push(U_cut(S.btDevice, 16));
   st.push(N.gpsAt > 0 && getTimer() - N.gpsAt < 6000 ? "GPS \u25cf" : "GPS \u25cb");
   U_set(R_side.status, st.join("  \u00b7  "));
}

function R_source_name()
{
   var n = parseInt(S.mode, 10);
   if (n >= 1 && n <= 3) return "FM RADIO";
   if (n == 4) return "AM RADIO";
   if (n == 5 || n == 6) return "CD";
   if (n == 17) return "BLUETOOTH";
   if (n == 18) return "AUDIO OFF";
   return "";
}

function R_now_playing()
{
   var n = parseInt(S.mode, 10);
   if (n >= 1 && n <= 3) return [S.fmFreq + " FM", S.fmText];
   if (n == 4) return [S.amFreq + " AM", ""];
   if (n == 5 || n == 6) return [S.cdTitle != "" ? S.cdTitle : "Track " + S.cdTrack, S.cdArtist];
   return [M_title(), M_artist()];
}

// ---------------------------------------------------------------------------
// Popups: native alert (answers with the native buttons), native message
// toast, pairing progress, volume. P_update runs after every refresh.
// ---------------------------------------------------------------------------
// tb_com_Alt from the stock movie: ALTMOD -> button BIDs. Missing = no buttons.
var P_ALT = new Object();
function P_make_alert_table()
{
   var yn = ["04300", "04301"];
   var list = [1, 2, 3, 5, 7, 8, 10, 11, 51, 52, 53, 54, 55, 57, 58, 59, 62, 68, 69, 70, 71];
   for (var i = 0; i < list.length; i++) P_ALT["a" + list[i]] = yn;
   P_ALT.a9 = ["04302"];
   P_ALT.a60 = ["04302"];
   P_ALT.a66 = ["04302"];
   P_ALT.a61 = ["04303", "04302"];
   P_ALT.a63 = ["04304", "04305", "04306"];
   P_ALT.a20 = ["05300"];
   P_ALT.a21 = ["05300", "05301"];
   P_ALT.a22 = ["05300", "05301", "05302"];
}
P_make_alert_table();
var P_ALT_DEFAULT = {b04300: "YES", b04301: "NO", b04302: "CANCEL", b04303: "RETRY", b04304: "READ",
   b04305: "CALL BACK", b04306: "IGNORE", b05300: "OK", b05301: "NO", b05302: "CANCEL"};

var P = {alt: -1, msg: -1, msgAt: 0, con: false, vol: false};

function P_update()
{
   // alert: native waits for an answer; drawn above everything but the camera
   if (S.alt != P.alt)
   {
      P.alt = S.alt;
      L_popup.alt.removeMovieClip();
      if (S.alt != 0 && R.takeover != "CAMERA") P_build_alert();
   }
   else if (S.alt != 0 && L_popup.alt != undefined)
   {
      U_set(L_popup.alt.txt, S.altLines.join("\n"));
   }

   // pairing / connecting
   var con = (S.mode == "103" || S.mode == "127") && R.takeover == "";
   if (con != P.con)
   {
      P.con = con;
      L_popup.con.removeMovieClip();
      if (con) P_build_con();
   }
   if (con) P_con_update();

   // message toast (DSPMSG), 4 s
   if (S.msg != P.msg)
   {
      P.msg = S.msg;
      if (S.msg != 0) P.msgAt = getTimer();
   }
   var showMsg = S.msg != 0 && getTimer() - P.msgAt < 4000 && S.msgLines.length > 0;
   if (showMsg != (L_osd.msg != undefined))
   {
      L_osd.msg.removeMovieClip();
      if (showMsg)
      {
         var m = L_osd.createEmptyMovieClip("msg", 2);
         U_box(m, CX + 8, 196, CW - 16, 64, 0x000000, 8, 85);
         U_text(m, "t", CX + 16, 202, CW - 32, 54, S.msgLines.join("\n"), 12, C_TXT, false, "center", true);
      }
   }

   // volume, 2 s, not while muted (as stock)
   var showVol = getTimer() - S.vol.at < 2000 && !S.mute && R.takeover != "CAMERA";
   if (showVol)
   {
      if (L_osd.vol == undefined)
      {
         var v = L_osd.createEmptyMovieClip("vol", 1);
         v.bar = v.createEmptyMovieClip("bar", 5);
         U_box(v, CX + 24, 8, CW - 48, 40, 0x000000, 8, 85);
         v.t = U_text(v, "t", CX + 32, 12, 70, 30, "", 20, C_TXT, true, "left");
         U_text(v, "l", CX + 32, 32, 70, 14, "VOLUME", 8, C_DIM, false, "left");
      }
      var vv = L_osd.vol;
      U_set(vv.t, S.vol.lvl);
      if (vv.per != S.vol.per)
      {
         vv.per = S.vol.per;
         vv.bar.clear();
         U_rect(vv.bar, CX + 104, 24, CW - 140, 8, C_LINE);
         U_rect(vv.bar, CX + 104, 24, Math.round((CW - 140) * S.vol.per / 100), 8, C_ACC);
      }
   }
   else if (L_osd.vol != undefined) L_osd.vol.removeMovieClip();
}

function P_build_alert()
{
   var m = L_popup.createEmptyMovieClip("alt", 1);
   U_rect(m, 0, 0, W, H, 0x000000, 60);
   m.onPress = function () {};          // the dimmed area swallows taps
   m.useHandCursor = false;
   U_box(m, CX + 8, 40, CW - 16, 192, C_PANEL, 8);
   U_rect(m, CX + 8, 40, CW - 16, 4, C_ACC);
   m.txt = U_text(m, "txt", CX + 20, 52, CW - 40, 112, S.altLines.join("\n"), 14, C_TXT, false, "center", true);
   var bids = P_ALT["a" + S.alt];
   if (bids == undefined)
   {
      // no buttons in the native table for this one: it clears itself
      U_text(m, "w", CX + 20, 180, CW - 40, 20, "please wait\u2026", 11, C_DIM, false, "center");
      return;
   }
   var n = bids.length;
   var gap = 8;
   var bw = Math.floor((CW - 40 - gap * (n - 1)) / n);
   for (var i = 0; i < n; i++)
   {
      var label = S.altButtons[i];
      if (label == undefined || label == "") label = P_ALT_DEFAULT["b" + bids[i]];
      var b = U_button(m, "b" + i, CX + 20 + i * (bw + gap), 176, bw, 44, label, null, i == 0 ? "accent" : "plain", 13);
      b.bid = bids[i];
      b.action = function () { U_cmd(this.bid); };
   }
}

function P_build_con()
{
   var m = L_popup.createEmptyMovieClip("con", 2);
   U_rect(m, 0, 0, W, H, 0x000000, 60);
   m.onPress = function () {};
   m.useHandCursor = false;
   U_box(m, CX + 8, 24, CW - 16, 224, C_PANEL, 8);
   m.title = U_text(m, "title", CX + 20, 32, CW - 40, 22, "", 15, C_TXT, true, "center");
   m.sub = U_text(m, "sub", CX + 20, 54, CW - 40, 34, "", 11, C_DIM, false, "center", true);
   m.pass = U_text(m, "pass", CX + 20, 90, CW - 40, 40, "", 30, C_ACC, true, "center");
   m.info = U_text(m, "info", CX + 20, 132, CW - 40, 60, "", 12, C_TXT, false, "center", true);
   var b = U_button(m, "cancel", CX + 80, 196, CW - 160, 40, "CANCEL", function () { U_cmd("02145"); }, "plain");
}

function P_con_update()
{
   var m = L_popup.con;
   var c = S.con;
   var title = c.title;
   if (title == "") title = c.mode == 0 ? "Pair a device" : (c.mode == 1 ? "Connecting" : "Bluetooth");
   U_set(m.title, title);
   U_set(m.sub, c.sub);
   U_set(m.pass, c.pass);
   var info = [];
   if (c.name != "") info.push(c.name);
   if (c.addr != "") info.push(c.addr);
   if (c.pct >= 0 && c.pct <= 100) info.push(c.pct + "%");
   if (c.mode == 0 && c.pass != "") info.push("Enter this code on the phone");
   U_set(m.info, info.join("\n"));
}

// ---------------------------------------------------------------------------
// Timed command queue: steps run one after another, each after its delay.
// A step is a BID string or a function.
// ---------------------------------------------------------------------------
var Q = {steps: [], at: 0};

function Q_run(steps)
{
   Q.steps = steps;
   Q.at = getTimer();
}

function Q_tick()
{
   if (Q.steps.length == 0 || S.alt != 0) { Q.at = getTimer(); return; }   // an alert is answered first
   var s = Q.steps[0];
   if (getTimer() - Q.at < s[1]) return;
   Q.steps.shift();
   Q.at = getTimer();
   if (typeof s[0] == "function") s[0]();
   else U_cmd(s[0]);
}
