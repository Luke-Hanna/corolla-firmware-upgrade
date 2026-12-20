// ============================================================================
//  System pages: caution screens, software update, reverse camera, MORE,
//  SYSTEM (diagnostics) and the fallback for native pages without a screen.
// ============================================================================

var SOEKUL_VERSION = "SOEKUL 2.0  \u00b7  " + SOEKUL_RELEASE;

// ---------------------------------------------------------------------------
// AGREE: native caution screens 22-28 must be answered, or the native side
// stays on them (and ignores other commands).
// ---------------------------------------------------------------------------
R_add("AGREE", "", function (c)
{
   U_rect(c, 0, 0, W, H, C_BG);
   c.title = U_text(c, "title", 20, 12, 320, 24, "", 15, C_TXT, true);
   c.body = U_text(c, "body", 20, 40, 440, 150, "", 12, C_TXT, false, "left", true);
   c.bar = c.createEmptyMovieClip("bar", 10);
   c.ok = U_button(c, "ok", 20, 206, 150, 52, "OK", function ()
   {
      var m = S.mode;
      if (m == "22") U_cmd("04100");          // I agree
      else if (m == "26") U_cmd("04130");     // SD card notice: OK
      else U_cmd("04102");                    // language / legal pages: back
   }, "accent", 15);
   c.other = U_button(c, "other", 184, 206, 160, 52, "", function () { U_cmd("04131"); }, "plain", 12);
}, function (c)
{
   var m = S.mode;
   U_set(c.title, S.agree.title != undefined && S.agree.title != "" ? S.agree.title : "Caution");
   U_set(c.body, S.agree.lines.join("\n"));
   var vup = m == "28";
   c.ok._visible = !vup;
   U_button_label(c.ok, m == "22" || m == "26" ? (S.agree.ok != "" ? S.agree.ok : "OK") : "BACK");
   c.other._visible = m == "26";
   if (m == "26") U_button_label(c.other, S.agree.other != "" ? S.agree.other : "Do not show again");
   c.bar.clear();
   if (vup && S.agree.progress >= 0)
   {
      U_rect(c.bar, 20, 220, 440, 10, C_LINE);
      U_rect(c.bar, 20, 220, Math.round(440 * Math.min(100, S.agree.progress) / 100), 10, C_ACC);
   }
});

// ---------------------------------------------------------------------------
// UPDATE: software update from the SD card (Com STATMOD 2-6)
// ---------------------------------------------------------------------------
var UPD_STEPS = ["power", "boot loader", "RG", "snapshot", "main program", "GPS", "IPL"];

R_add("UPDATE", "", function (c)
{
   U_rect(c, 0, 0, W, H, C_BG);
   U_text(c, "brand", 20, 14, 440, 20, "SOFTWARE UPDATE", 12, C_DIM, true, "center");
   c.title = U_text(c, "title", 20, 60, 440, 30, "", 20, C_TXT, true, "center");
   c.sub = U_text(c, "sub", 20, 96, 440, 60, "", 13, C_DIM, false, "center", true);
   c.bar = c.createEmptyMovieClip("bar", 10);
   U_text(c, "warn", 20, 236, 440, 20, "Keep the engine running and do not remove the SD card.", 11, C_ACC, false, "center");
}, function (c)
{
   var t = "";
   var s = "";
   c.bar.clear();
   if (S.stat == 2) { t = "Program loading is necessary"; s = "Please insert the SD card with the update."; }
   else if (S.stat == 3)
   {
      t = "Installing\u2026 " + S.statInf2 + "%";
      s = UPD_STEPS[S.statInf1] == undefined ? "" : "Writing " + UPD_STEPS[S.statInf1];
      U_rect(c.bar, 40, 170, 400, 12, C_LINE);
      U_rect(c.bar, 40, 170, Math.round(400 * Math.min(100, S.statInf2) / 100), 12, C_ACC);
   }
   else if (S.stat == 4)
   {
      if (S.statInf1 == 0) { t = "Update complete"; s = "Remove the SD card and restart the car."; }
      else { t = "Update failed"; s = "Error " + S.statCode + " " + S.statE1 + " " + S.statE2; }
   }
   else { t = "Preparing\u2026"; s = ""; }
   U_set(c.title, t);
   U_set(c.sub, s);
});

// ---------------------------------------------------------------------------
// CAMERA (native 27): the video shows through wherever the frame is exactly
// #FF00FF, so the whole screen is filled with it; guides drawn on top.
// ---------------------------------------------------------------------------
R_add("CAMERA", "", function (c)
{
   U_rect(c, 0, 0, W, H, C_KEY);
   var g = c.createEmptyMovieClip("g", 2);
   U_line(g, 176, 88, 54, 266, 0xffcc33, 3, 90);
   U_line(g, 304, 88, 426, 266, 0xffcc33, 3, 90);
   U_line(g, 176, 88, 304, 88, 0x52c47a, 2, 80);
   U_line(g, 151, 124, 329, 124, 0xffcc33, 2, 80);
   U_line(g, 112, 182, 368, 182, 0xe0524f, 2, 80);
   U_button(c, "exit", 8, 8, 74, 32, "EXIT", function () { U_cmd("04200"); }, "plain", 12);
}, function (c) {});

// ---------------------------------------------------------------------------
// MORE
// ---------------------------------------------------------------------------
R_add("MORE", "MORE", function (c)
{
   var items = [
      ["@bt|BLUETOOTH", function () { R_show("BTDEV"); B_open(); }],
      ["@sound|SOUND", function () { U_cmd("00100"); }],
      ["@system|SYSTEM", function () { R_show("SYSTEM"); }]
   ];
   for (var i = 0; i < items.length; i++)
   {
      U_button(c, "i" + i, CX + 10 + (i % 2) * 138, 10 + Math.floor(i / 2) * 100, 130, 92, items[i][0], items[i][1], "plain", 12);
   }
   U_text(c, "ver", CX + 8, 216, CW - 16, 50, SOEKUL_VERSION + "\nTap SYSTEM for diagnostics.", 9, C_DIM, false, "center", true);
}, function (c) {});

// ---------------------------------------------------------------------------
// SYSTEM: what the native side says, what we sent, what the bridge sends
// ---------------------------------------------------------------------------
R_add("SYSTEM", "MORE", function (c)
{
   c.t = U_text(c, "t", CX + 8, 6, CW - 16, 222, "", 10, C_TXT, false, "left", true);
   U_button(c, "back", CX + 8, 230, 80, 36, "BACK", function () { R_show("MORE"); }, "ghost", 11);
}, function (c)
{
   var now = getTimer();
   var lines = [];
   lines.push(SOEKUL_VERSION + (SIM ? " (desktop)" : ""));
   lines.push("native mode " + S.mode + "  alert " + S.alt + "  msg " + S.msg + "  update " + S.stat);
   lines.push("listening to " + E_names.length + " events");
   lines.push("sent: " + U_log.slice(-8).join(" "));
   lines.push("bluetooth: " + (S.btDevice == "" ? "-" : S.btDevice) + "  page " + S.btaMode);
   lines.push("bluetooth menu walk: " + (WK.trail == "" ? "-" : WK.trail + " " + WK.result));
   lines.push("data: " + (N.last == "" ? "none yet" : U_cut(N.last, 60)));
   lines.push("position: " + (N_have_pos() ? Math.round(N.lat * 100000) / 100000 + ", " + Math.round(N.lng * 100000) / 100000 + "  " + Math.round((now - N.gpsAt) / 1000) + " s old" : "none"));
   lines.push("song from bridge: " + (N_bridge_fresh() ? N.mTitle : "-"));
   lines.push("from unit (" + S.btaEvents + "): album " + S.rawAlbum.length + " \"" + U_cut(S.rawAlbum, 34) + "\"");
   lines.push("   artist " + S.rawArtist.length + " \"" + U_cut(S.rawArtist, 40) + "\"");
   lines.push("map: zoom " + M.zoom + "  page " + M.gx + "," + M.gy + (M.failed != undefined ? "  missing " + M.failed : ""));
   U_set(c.t, lines.join("\n"));
});

// ---------------------------------------------------------------------------
// NATIVE: a native page SOEKUL has no screen for (rare: setup pages). The
// rail still works; the head unit's own buttons too.
// ---------------------------------------------------------------------------
var NATIVE_NAMES = {m19: "Picture off", m50: "Setup", m71: "Bluetooth setup", m90: "Security", m93: "Voice",
   m94: "Back door camera", m104: "Phone volume", m105: "Bluetooth passkey", m106: "Text editor",
   m107: "Hands-free setup", m109: "Confirm", m122: "Reply", m124: "Text volume", m125: "Text setup",
   m128: "Bluetooth setup", m129: "Device detail", m130: "Audio select"};

R_add("NATIVE", "", function (c)
{
   c.t = U_text(c, "t", CX + 12, 60, CW - 24, 120, "", 13, C_DIM, false, "center", true);
}, function (c)
{
   var name = NATIVE_NAMES["m" + S.mode];
   U_set(c.t, (name == undefined ? "Head unit page " + S.mode : name) + "\n\nThis page is not part of SOEKUL.\nPick a page on the left.");
});
