// ============================================================================
//  UI tests: run in the desktop player against the native model in sim/.
//  headunit/ui/tests/run.sh builds the test movie, runs it and reads the
//  trace output: one "PASS"/"FAIL" line per check, then "TESTS DONE".
// ============================================================================

var T = {steps: [], at: 0, pass: 0, fail: 0, mark: 0};

function T_ok(cond, what)
{
   if (cond) { T.pass++; trace("PASS " + what); }
   else { T.fail++; trace("FAIL " + what); }
}

// commands sent since the last T_mark()
function T_mark() { T.mark = _global.SIM_sent.length; }
function T_sent() { return _global.SIM_sent.slice(T.mark); }
function T_has(cmd)
{
   var s = T_sent();
   for (var i = 0; i < s.length; i++) if (s[i] == cmd) return true;
   return false;
}

function T_press(path)
{
   var b = eval(path);
   if (b == undefined || b.onPress == undefined) { T_ok(false, "button exists: " + path); return; }
   b.onPress();
}

// step: [wait ms before it, function]
function T_add(wait, fn) { T.steps.push([wait, fn]); }

// ---- pure functions ---------------------------------------------------------
T_add(0, function ()
{
   T_ok(_root.boot._visible && _root.boot.ver.text == "version " + SOEKUL_RELEASE && SOEKUL_RELEASE.length == 7, "start-up screen shows the version");
   T_ok(U_one_arg("00401") && U_one_arg("00500") && U_one_arg("01100"), "radio and CD BIDs go alone");
   T_ok(U_one_arg("02783") && U_one_arg("04100") && U_one_arg("04200") && U_one_arg("04304"), "INFO, agree, camera, alert BIDs go alone");
   T_ok(!U_one_arg("02213") && !U_one_arg("01910") && !U_one_arg("00412") && !U_one_arg("02900"), "Bluetooth, phone, picture BIDs go with 0");
   T_ok(U_bid(2119 + 3) == "02122", "BIDs are 5-digit strings");
   T_ok(U_trim("  98.1 ") == "98.1", "trim");
   T_ok(N_dist_text(250) == "250 m" && N_dist_text(1234) == "1.2 km" && N_dist_text(42) == "40 m", "distance text");
   T_ok(N_dist_text("1.2km") == "1.2 km" && N_dist_text("350m") == "350 m", "distance text, old units");
   T_ok(N_take_data("G:-37.81000,144.96000,90|T:250,R,Main St, Carlton|M:1~Song~Artist"), "data string taken");
   T_ok(Math.abs(N.lat + 37.81) < 1e-9 && Math.abs(N.lng - 144.96) < 1e-9 && N.heading == 90, "position parsed");
   T_ok(N.turnDist == "250" && N.turnDir == "R" && N.turnStreet == "Main St, Carlton", "turn parsed, commas kept in street");
   T_ok(N.mTitle == "Song" && N.mArtist == "Artist" && N.mPlaying, "song parsed");
   N_take_data("G:-37.81100,144.96100");
   T_ok(N.turnDist == "", "position without a turn ends guidance");
   N_take_data("R:-37.8,144.9,-37.9,145.0,bad");
   T_ok(N.route.length == 2, "route parsed, odd tail ignored");
   T_ok(!N_take_data("Greatest Hits"), "ordinary album text is not data");
   var f = N_find("BRUN");
   T_ok(f.length > 0 && f[0][0] == "BRUNSWICK", "place search by prefix");
   f = N_find("MELBOURNE");
   var word = false;
   for (var i = 0; i < f.length; i++) if (f[i][0] == "NORTH MELBOURNE") word = true;
   T_ok(word, "place search by word");
   if (typeof (R_PLACES) == "object")
   {
      f = N_find("MILDU");
      T_ok(f.length > 0 && f[0][0] == "MILDURA" && f[0][1] < -34 && f[0][1] > -34.4, "all of Victoria: Mildura found");
      f = N_find("LORNE");
      T_ok(f.length > 0 && f[0][0] == "LORNE", "all of Victoria: Lorne found");
      T_ok(N_places().length > 2500, "over 2500 places (" + N_places().length + ")");
   }
   var d = N_distance(-37.8136, 144.9631, -37.8243, 144.9656);
   T_ok(d > 1100 && d < 1300, "distance Melbourne-Southbank about 1.2 km (" + Math.round(d) + ")");
});

// ---- start --------------------------------------------------------------------
T_add(300, function ()
{
   var s = _global.SIM_sent;
   T_ok(s[0] == "SWF Version Start" && s[2] == "SWF Version End", "version handshake first");
   T_ok(R.screen == "MUSIC", "starts on MUSIC");
   T_ok(R.content.title.text == "A song that has quite a long title", "song title shown");
   T_ok(R.content.artist.text == "The artist", "artist shown");
   var ack = false;
   for (var i = 0; i < s.length; i++) if (s[i].substr(0, 3) == "100" && s[i].length > 8) ack = true;
   T_ok(ack, "screen-drawn acknowledgement sent");
   T_mark();
   T_press("R.content.play");
});
T_add(200, function ()
{
   T_ok(T_has("01911,0"), "play/pause sends PAUSE while playing");
   T_ok(S.btPlaying == false, "play state from the PLAY/PAUSE button attributes");
});

// ---- bridge song when the phone sends none --------------------------------------
T_add(100, function ()
{
   SIM_fire("Bta", [2, "1", 23, "G:-37.8,144.9|M:1~Bridge song~Bridge artist", 24, "", 25, "", 68, "1"], 78);
});
T_add(200, function ()
{
   T_ok(R.content.title.text == "Bridge song", "bridge song used when the title is empty");
   T_ok(R.content.album.text == "", "data string not shown as album");
   SN_go(17);
});

// ---- a parked car's position arrives once and stays valid ---------------------------
T_add(100, function () { SIM_fire("Bta", [2, "1", 23, "G:-37.90659,145.13896|M:1~Song~Artist", 68, "1"], 78); });
T_add(10500, function ()
{
   T_ok(N_have_pos() && N.lat < -37.9, "position still valid after 10 s with no new data");
   T_ok(M_title() == "Song" && M_artist() == "Artist", "bridge song still shown after 10 s with no new data");
   SIM_fire("Bta", [2, "1", 23, "G:|M:1~Song~Artist", 68, "1"], 78);
});
T_add(100, function ()
{
   T_ok(!N_have_pos(), "bridge data without a position: no position");
   SN_go(17);
});

// ---- the data string arrives in the artist (album empty) or the title -------------------
T_add(100, function ()
{
   N.last = "";
   SIM_fire("Bta", [2, "1", 23, "", 24, "Real title", 25, "G:-37.5,145.5|M:1~Real title~Real artist", 68, "1"], 78);
});
T_add(200, function ()
{
   T_ok(N_have_pos() && N.lat == -37.5, "position taken from the artist field");
   T_ok(M_title() == "Real title" && M_artist() == "Real artist", "artist from inside the data, title as sent");
   SIM_fire("Bta", [2, "1", 23, "", 24, "G:-37.6,145.6|M:1~Title two~Artist two", 25, "", 68, "1"], 78);
});
T_add(200, function ()
{
   T_ok(N_have_pos() && N.lat == -37.6, "position taken from the title field");
   T_ok(M_title() == "Title two" && M_artist() == "Artist two", "title and artist from inside the data");
   SIM_fire("Bta", [2, "1", 23, "G:-37.7,145.7|M:1~T3~A3", 24, "T3", 25, "G:-37.7,145.7|M:1~T3", 68, "1"], 78);
});
T_add(200, function ()
{
   T_ok(N.lat == -37.7 && M_artist() == "A3", "the longer copy wins over the cut artist copy");
   SIM_fire("Bta", [2, "1", 23, "Plain album", 24, "Phone title", 25, "Phone artist", 68, "1"], 78);
});
T_add(200, function ()
{
   T_ok(!N.posLive && M_title() == "Phone title" && M_artist() == "Phone artist", "plain fields again: phone song, position no longer live");
   SN_go(17);
});

var RD_T = 0;
// ---- NAV roads: drawn around the car, moved with it, drawn again near the edge -------------
T_add(100, function ()
{
   N.scale = 1;
   SIM_fire("Bta", [2, "1", 23, "G:-37.81360,144.96310|M:1~Song~Artist", 68, "1"], 78);
   SN_go(17);
   R_show("NAV");
});
T_add(1500, function ()
{
   if (!RD_have()) { T_ok(true, "roads: none built in (make roads), skipped"); return; }
   T_ok(RD.queue.length == 0 && RD.drawn > 5, "roads around the CBD drawn (" + RD.drawn + " tiles)");
   T_ok(RD.mc.C._width > 200 && RD.mc.A._width > 200, "minor and major roads at 10 m/px");
   T_ok(Math.abs(RD.lat0 - N.lat) < 1e-9 && Math.abs(N.lat + 37.8136) < 1e-9, "anchored at the car (" + RD.lat0 + " / " + N.lat + ")");
   RD_T = RD.mc._x;
   SIM_fire("Bta", [2, "1", 23, "G:-37.81360,144.96410|M:1~Song~Artist", 68, "1"], 78);   // ~88 m east
});
T_add(300, function ()
{
   if (!RD_have()) return;
   T_ok(RD.lng0 == 144.9631 && Math.abs(RD.mc._x - (RD_T - 8.8)) < 0.5, "a short move only moves the roads");
   SIM_fire("Bta", [2, "1", 23, "G:-37.81360,144.97910|M:1~Song~Artist", 68, "1"], 78);   // ~1.4 km east
});
T_add(1500, function ()
{
   if (!RD_have()) return;
   T_ok(RD.lng0 == 144.9791 && RD.queue.length == 0, "near the edge: drawn again around the car");
   T_ok(RD_status().indexOf("done in") > 0, "SYSTEM shows the drawing time");
   N.scale = 4;
   S.dirty = true;
});
T_add(1500, function ()
{
   if (!RD_have()) return;
   T_ok(RD.mpp == 120 && RD.mc.C._width == 0 && RD.mc.A._width > 200, "zoomed out: major roads only");
   N.scale = 1;
   SN_go(17);
});

// ---- auto zoom: out with speed, back in when slow; + / - take over ----------------------------
T_add(100, function ()
{
   N_AUTO_HOLD = 300;
   N.auto = true;
   N.scale = 1;
   R_show("NAV");
   SIM_fire("Bta", [2, "1", 23, "G:-37.81360,144.96310,90|S:100|M:1~Song~Artist", 68, "1"], 78);
});
T_add(1500, function ()
{
   SIM_fire("Bta", [2, "1", 23, "G:-37.81370,144.96310,90|S:100|M:1~Song~Artist", 68, "1"], 78);
});
T_add(1500, function ()
{
   T_ok(N.scale == 3, "100 km/h: zoomed out to main roads (" + N_SCALES[N.scale] + " m/px)");
   SIM_fire("Bta", [2, "1", 23, "G:-37.81380,144.96310,90|S:88|M:1~Song~Artist", 68, "1"], 78);
});
T_add(1500, function ()
{
   T_ok(N.scale == 3, "88 km/h: stays out (no hunting)");
   SIM_fire("Bta", [2, "1", 23, "G:-37.81390,144.96310,90|S:30|M:1~Song~Artist", 68, "1"], 78);
});
T_add(1500, function ()
{
   SIM_fire("Bta", [2, "1", 23, "G:-37.81400,144.96310,90|S:30|M:1~Song~Artist", 68, "1"], 78);
});
T_add(1500, function ()
{
   T_ok(N.scale == 1, "30 km/h: back to street level");
   T_ok(N_auto_target(50, 1) == 1 && N_auto_target(60, 1) == 2 && N_auto_target(50, 2) == 2 &&
        N_auto_target(90, 2) == 2 && N_auto_target(100, 2) == 3 && N_auto_target(80, 3) == 2,
        "thresholds clear of speed limits (50 town, 60 mid, 100 far)");
   T_ok(R.content.auto.style == "on", "AUTO shown on");
   T_press("R.content.in");
});
T_add(300, function ()
{
   T_ok(!N.auto && N.scale == 0 && R.content.auto.style == "plain", "+ takes the zoom over, AUTO off");
   SIM_fire("Bta", [2, "1", 23, "G:-37.81410,144.96310,90|S:100|M:1~Song~Artist", 68, "1"], 78);
});
T_add(1500, function ()
{
   T_ok(N.scale == 0, "manual zoom kept at speed");
   T_press("R.content.auto");
   N.scale = 1;
   N_AUTO_HOLD = 4000;
   SN_go(17);
});

// ---- radio ---------------------------------------------------------------------
T_add(200, function () { T_mark(); R_rail_press("RADIO"); });
T_add(300, function ()
{
   T_ok(T_has("00401"), "RADIO sends FM alone");
   T_ok(R.screen == "RADIO", "radio screen");
   T_ok(R.content.freq.text == "98.1", "frequency shown");
   T_mark();
   T_press("R.content.p1");
   T_press("R.content.up");
});
T_add(200, function ()
{
   T_ok(T_has("00705") && T_has("00701"), "preset 2 and seek up");
   T_mark();
   T_press("R.content.am");
});
T_add(300, function ()
{
   T_ok(T_has("00400") && S.mode == "4" && R.content.freq.text == "774", "AM band");
});

// ---- alerts -----------------------------------------------------------------------
T_add(100, function ()
{
   SN.alt = 63;
   SN_com();
   SIM_fire("Alt", [3, "63", 9, "New text from Mum", 14, "READ", 17, "CALL", 20, "IGNORE"], 23);
});
T_add(200, function ()
{
   var a = L_popup.alt;
   T_ok(a != undefined && a.b0 != undefined && a.b1 != undefined && a.b2 != undefined, "text alert has 3 buttons");
   T_ok(a.b0.t.text == "READ", "alert button text from the native side");
   T_mark();
   a.b0.onPress();
});
T_add(200, function ()
{
   T_ok(T_has("04304"), "READ answers with 04304 alone");
   T_ok(L_popup.alt == undefined, "alert closes");
   SN.alt = 21;
   SN_com();
   SIM_fire("Alt", [3, "21"], 23);
});
T_add(200, function ()
{
   T_ok(L_popup.alt.b0.bid == "05300" && L_popup.alt.b1.bid == "05301" && L_popup.alt.b2 == undefined, "alert 21 has the 2 NAV buttons");
   SN.alt = 15;
   SN_com();
});
T_add(200, function ()
{
   T_ok(L_popup.alt != undefined && L_popup.alt.b0 == undefined, "alert 15 (no buttons in the table) has none");
   SN.alt = 0;
   SN_com();
});

// ---- caution screen ----------------------------------------------------------------
T_add(200, function () { T_mark(); SN_go(26); });
T_add(150, function ()
{
   T_ok(R.takeover == "" && L_shell._visible, "SD caution screen never shown");
   T_ok(!T_has("04131") && !T_has("04100") && !T_has("04102"), "no answer in the first moments of the mode");
});
T_add(600, function ()
{
   T_ok(T_has("04131") && S.mode == "17", "SD caution answered with do-not-show-again");
   T_mark();
   SN.stuck = true;                       // a unit that ignores the answer
   SN_go(22);
});
T_add(8500, function ()
{
   var n = 0;
   var sent = T_sent();
   for (var i = 0; i < sent.length; i++) if (sent[i] == "04100") n++;
   T_ok(n == 5, "start-up caution: AGREE tried 5 times");
   T_ok(R.takeover == "AGREE", "then shown so it can be answered by hand");
   SN.stuck = false;
   L_take.c.ok.onPress();
});
T_add(300, function ()
{
   T_ok(S.mode == "17" && R.takeover == "" && L_shell._visible, "back to the shell");
});

// ---- Bluetooth menu walk -------------------------------------------------------------
T_add(100, function () { SN.btLock = true; R_show("BTDEV"); B_open("02786"); });
T_add(4600, function ()
{
   T_ok(WK.result == "greyed" && S.inBt == 3 && WK.trail.indexOf("bt3") > 0, "greyed-out BLUETOOTH reported, not retried forever");
   T_ok(R.content.note.text.indexOf("greyed out") >= 0, "note says the button is greyed out");
   SN.btLock = false;
   SN_go(17);
});
T_add(300, function () { T_mark(); R_show("BTDEV"); B_open("02786"); });
T_add(3500, function ()
{
   T_ok(_root.boot == undefined && getTimer() > 3400, "start-up screen gone after 3.4 s");
   T_ok(T_has("00416,0") && T_has("02783") && T_has("02786"), "walk INFO > BLUETOOTH > CONNECT PLAYER");
   T_ok(S.mode == "100" && S.dmnView == 2 && R.screen == "BTDEV", "device page in the player view");
   T_ok(R.content.row0._visible && R.content.row0.t.text == "Pixel 8", "paired devices listed");
   T_ok(R.content.con._visible, "CONNECT offered in the select view");
   T_mark();
   R.content.row1.onPress();
});
T_add(200, function ()
{
   T_ok(T_has("02217,0"), "row 2 selects device 2");
   T_mark();
   T_press("R.content.con");
});
T_add(200, function ()
{
   T_ok(T_has("02214,0"), "CONNECT");
   T_mark();
   T_press("R.content.add");
});
T_add(300, function ()
{
   T_ok(T_has("02213,0") && S.mode == "103" && L_popup.con != undefined, "PAIR opens the pairing popup");
   T_ok(L_popup.con.pass.text == "0000", "passkey shown");
   T_mark();
   T_press("L_popup.con.cancel");
});
T_add(300, function () { T_ok(T_has("02145,0") && L_popup.con == undefined, "pairing cancel"); });

// ---- phone -------------------------------------------------------------------------------
T_add(100, function () { T_mark(); R_rail_press("PHONE"); });
T_add(300, function ()
{
   T_ok(T_has("00411,0") && S.mode == "101" && R.screen == "PHONE", "PHONE opens the dial page");
   T_mark();
   T_press("R.content.key4");
   T_press("R.content.key10");
});
T_add(200, function ()
{
   T_ok(T_has("02106,0") && T_has("02111,0"), "keypad 5 and 0");
   T_ok(R.content.number.text == "50", "typed number shown");
   T_mark();
   T_press("R.content.call");
});
T_add(300, function ()
{
   T_ok(T_has("02100,0"), "CALL sends OFFHOOK (as the stock dial pad)");
   T_ok(R.screen == "CALL", "call screen");
   T_mark();
   T_press("R.content.keys");
});
T_add(300, function ()
{
   T_ok(T_has("02136,0") && R.content.view == "TONES", "in-call keypad");
   T_mark();
   T_press("R.content.close");
});
T_add(300, function ()
{
   T_ok(T_has("02118,0") && !T_has("02101,0"), "closing the in-call keypad does not hang up");
   T_mark();
   T_press("R.content.end");
});
T_add(300, function () { T_ok(T_has("02101,0") && S.mode == "101", "END hangs up"); PH_go("RECENT"); });
T_add(2200, function ()
{
   T_ok(S.mode == "121" && R.screen == "PHONE" && R.content.tab == "RECENT", "recent calls page");
   T_ok(R.content.row0.t.text == "Mum", "call history rows");
   T_mark();
   R.content.row0.onPress();
});
T_add(400, function ()
{
   T_ok(T_has("02119,0") && S.mode == "109" && R.screen == "ENTRY", "a recent call opens its entry (mode 109)");
   T_ok(R.content.name.text == "Mum" && R.content.num.text == "0412 345 678", "entry shows name and number");
   T_ok(R.content.del.label == "DELETE" && R.content.spd.label == "SPEED DIAL", "entry labels fit their buttons");
   T_mark();
   T_press("R.content.back");
});
T_add(400, function ()
{
   T_ok(T_has("02118,0") && S.mode == "121" && R.screen == "PHONE", "BACK leaves the entry");
   PH_go("TEXTS");
});
T_add(2200, function ()
{
   T_ok(S.mode == "123" && R.content.tab == "TEXTS", "texts page");
   T_mark();
   R.content.row0.onPress();
});
T_add(300, function ()
{
   T_ok(T_has("02301,0") && R.screen == "SMS", "open a text");
   T_ok(R.content.body.text.indexOf("dinner") >= 0, "text body shown");
   T_ok(R.content.from.text == "Mum", "sender shown");
});

// ---- incoming call over the camera -----------------------------------------------
T_add(100, function () { SN_go(27); });
T_add(200, function ()
{
   T_ok(R.takeover == "CAMERA", "reverse camera full screen");
   SN.call = 0;
   SIM_fire("HfTel", [10, "0", 12, "Mum"], 40);
});
T_add(200, function ()
{
   T_ok(R.takeover == "CAMERA", "a call event does not cover the camera");
   T_mark();
   L_take.c.exit.onPress();
});
T_add(300, function () { T_ok(T_has("04200") && R.takeover == "", "camera EXIT"); });

// ---- software update ----------------------------------------------------------------
T_add(100, function () { SN.stat = 3; SN.statInf1 = 4; SN.statInf2 = 42; SN_com(); });
T_add(200, function ()
{
   T_ok(R.takeover == "UPDATE" && L_take.c.title.text.indexOf("42%") >= 0, "update progress shown");
   SN.stat = 0;
   SN_com();
});

// ---- navigation and map pages ----------------------------------------------------------
T_add(200, function ()
{
   T_ok(R.takeover == "", "update screen closes");
   SN_nav();
   R_rail_press("NAV");
});
T_add(300, function ()
{
   T_ok(R.screen == "NAV" && R.content.dist.text == "370 m", "turn distance on NAV");
   T_ok(R.content.street.text == "Flinders Street", "turn street on NAV");
   T_ok(N.route.length == 3, "route received");
   T_press("R.content.go");
});
T_add(200, function ()
{
   T_ok(R.screen == "PLACES", "destination page");
   R.content.k0_1.onPress();       // B
   R.content.k2_3.onPress();       // R
   R.content.k3_0.onPress();       // V? no: row 3 is VWXYZ
});
T_add(200, function ()
{
   T_ok(N_typed == "BRV", "typing");
   R.content.del.onPress();
   R.content.k2_6.onPress();       // U
});
T_add(200, function ()
{
   T_ok(N_typed == "BRU" && R.content.h0._visible && R.content.h0.t.text == "BRUNSWICK", "match offered");
   R.content.h0.onPress();
});
T_add(200, function ()
{
   T_ok(R.screen == "NAV" && N.dest.name == "BRUNSWICK", "GO by tapping a match");
   T_ok(R.content.dest.text.indexOf("BRUNSWICK") == 0, "destination line shown");
   T_mark();
   SN_go(80);
});
T_add(300, function ()
{
   T_ok(R.screen == "MAP" && T_has("02900,0"), "picture viewer opens the map and drives the list");
   S.pic.names = ["MAPS", "OTHER", "", "", "", ""];
   T_mark();
   M_picture_event();
   S.pic.names = ["Z1", "Z13", "Z14", "", "", ""];
   M_picture_event();
});
T_add(100, function ()
{
   T_ok(T_has("02917,0") && T_has("02918,0"), "map folder chosen by exact name (Z13, not Z1)");
   S.pic.load1 = "2";
   S.pic.serial1 = "7";
   T_mark();
   M_picture_event();
});
T_add(100, function () { T_ok(T_has("[FLX]-->pct:1)7"), "picture slot 1 acknowledged"); SN_go(17); });

// ---- sound -----------------------------------------------------------------------------
T_add(200, function () { R_show("MORE"); T_mark(); T_press("R.content.i1"); });
T_add(1200, function ()
{
   T_ok(T_has("00100,0") && R.screen == "SOUND", "SOUND page");
   T_ok(T_has("03501,0"), "tone page opened");
   T_ok(R.content.v0.text == "+2", "bass level shown");
});

// ---- turn by turn: the destination goes to the bridge as track skips ----------------------
function T_skips()
{
   var out = "";
   var s = T_sent();
   for (var i = 0; i < s.length; i++)
   {
      if (s[i].indexOf("01900") == 0) out += "1";
      else if (s[i].indexOf("01901") == 0) out += "0";
   }
   return out;
}
T_add(100, function ()
{
   T.lorne = N_place_index("LORNE");
   T_ok(T.lorne > 0 && N_places()[T.lorne][0] == "LORNE", "place index for the bridge (" + T.lorne + ")");
   var k = NS_code(1, 5);
   T_ok(k.length == 20 && k.slice(0, 4).join() == "01901,01900,01901,01900", "code: start pattern, then 16 presses");
   // 1, 5 -> 01 000000000101, two 1s besides the command's -> three 1s -> check 11
   var bits = "";
   for (var i = 4; i < 20; i++) bits += k[i] == "01900" ? "1" : "0";
   T_ok(bits == "0100000000010111", "code bits " + bits);
   N_take_data("G:-37.81000,144.96000,90|S:40");
   NS_GAP = 0;                     // one press per timer tick: Ruffle's timer runs slow
   T_mark();
   N_set_dest(N_places()[T.lorne]);
   T_ok(R.screen == "NAV" && R.content.dist.text == "Sending destination", "NAV says it is sending");
});
T_add(7000, function ()
{
   var want = "0101";
   var v = (1 << 12) | T.lorne;
   var ones = 0;
   for (var b = 0; b < 14; b++) if ((v >> b) & 1) ones++;
   v = (v << 2) | (ones & 3);
   for (var k = 15; k >= 0; k--) want += ((v >> k) & 1) ? "1" : "0";
   T_ok(T_skips() == want, "20 skips carry the place (" + T_skips() + ")");
   // the bridge echoes it, routes, guides
   N_take_data("G:-37.81000,144.96000,90|S:40|T:350,L,Flinders Street|N:6," + T.lorne + "," + R_PLACES_VER + ",142000,6300");
   T_ok(NS.heard, "echo heard");
   T_ok(N.navState == 6 && N.navLeft == 142000, "route status parsed");
});
T_add(300, function ()
{
   T_ok(R.content.dist.text == "350 m" && R.content.street.text == "Flinders Street", "turn shown");
   T_ok(R.content.dest.text.indexOf("LORNE") == 0 && R.content.dest.text.indexOf("142 km") > 0 && R.content.dest.text.indexOf("1 h 45 min") > 0,
        "distance and time left: " + R.content.dest.text);
   N_take_data("G:-37.81000,144.96000,90|S:40|N:5," + T.lorne + "," + R_PLACES_VER + ",142300,6310");
});
T_add(300, function ()
{
   T_ok(R.content.dist.text == "Head for the route", "approach state shown: " + R.content.dist.text);
   N_take_data("G:-37.81000,144.96000,90|S:40|T:0,ARR,|N:8," + T.lorne + "," + R_PLACES_VER + ",0,0");
});
T_add(300, function ()
{
   T_ok(N.turnDir == "ARR" && R.content.dist.text == "0 m", "arrival shown");
   // no echo at all: three tries, then a message
   T_mark();
   NS_send(1, 7);
   NS_TRIES_SAVED = NS_WAIT;
   NS_WAIT = 300;
});
T_add(21000, function ()
{
   T_ok(T_skips().length == 60, "no echo: sent three times (" + T_skips().length + " skips)");
   T_ok(NS.failed && NS_text() == "Bridge did not answer", "then says the bridge did not answer");
   NS_WAIT = NS_TRIES_SAVED;
   T_mark();
   R_show("PLACES");
});
T_add(300, function ()
{
   N_typed = "";
   T_press("R.content.clear");     // no text: forgets the destination and stops the route
});
T_add(7000, function ()
{
   NS_GAP = 320;
   T_ok(N.dest == null && T_skips() == "01010010000000000000".substr(0, 4) + "1000000000000001", "CLEAR sends stop (" + T_skips() + ")");
});

// ---- every command in the right form -----------------------------------------------------
T_add(100, function ()
{
   var s = _global.SIM_sent;
   var bad = [];
   for (var i = 0; i < s.length; i++)
   {
      var p = s[i].split(",");
      if (p[0].length != 5 || isNaN(Number(p[0]))) continue;
      if ((p.length == 1) != U_one_arg(p[0])) bad.push(s[i]);
   }
   T_ok(bad.length == 0, "every BID sent in the stock form " + bad.join(" "));
   trace("TESTS DONE pass=" + T.pass + " fail=" + T.fail);
});

var T_timer = setInterval(function ()
{
   if (T.steps.length == 0) { clearInterval(T_timer); return; }
   if (getTimer() - T.at < T.steps[0][0]) return;
   var s = T.steps.shift();
   T.at = getTimer();
   s[1]();
}, 20);
T.at = getTimer();
