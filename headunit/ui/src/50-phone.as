// ============================================================================
//  Phone (hands-free through the head unit's own Bluetooth)
//
//  Native screens: 101 dial, 102 call, 108 speed dial, 120 contacts,
//  121 call history, 123 text inbox, 126 text reader. List screens are opened
//  from 101 with SELECT (02115) and switch with 02127-02130; BACK (02118)
//  returns to 101. Texts open from 101 with MSG (02116).
// ============================================================================

var PH_LISTS = {m108: true, m120: true, m121: true};

function PH_tab()
{
   var m = S.mode;
   if (m == "121") return "RECENT";
   if (m == "120" || m == "108") return "CONTACTS";
   if (m == "123" || m == "126") return "TEXTS";
   return "KEYPAD";
}

// go to a phone page from wherever the native side is
function PH_go(tab)
{
   var m = S.mode;
   var inList = PH_LISTS["m" + m] == true;
   var steps = [];
   if (m == "123") steps.push(["02300", 0]);                 // inbox back to dial
   else if (inList && tab != "RECENT" && tab != "CONTACTS") steps.push(["02118", 0]);
   else if (m != "101" && !inList) steps.push(["00411", 0]);
   var t = steps.length > 0 ? 900 : 0;
   if (tab == "RECENT" || tab == "CONTACTS")
   {
      if (!inList) { steps.push(["02115", t]); t = 900; }
      steps.push([tab == "RECENT" ? "02130" : "02128", t]);
   }
   else if (tab == "TEXTS") steps.push(["02116", t]);
   Q_run(steps);
}

function PH_tabs(c)
{
   var tabs = ["KEYPAD", "RECENT", "CONTACTS", "TEXTS"];
   var cur = PH_tab();
   for (var i = 0; i < 4; i++)
   {
      var b = U_button(c, "tab" + i, CX + 8 + i * 70, 6, 66, 30, tabs[i], null, tabs[i] == cur ? "on" : "ghost", 10);
      b.tab = tabs[i];
      b.action = function () { if (PH_tab() != this.tab) PH_go(this.tab); };
   }
}

R_add("PHONE", "PHONE", function (c)
{
   PH_tabs(c);
   c.tab = PH_tab();
   if (c.tab == "KEYPAD") PH_build_keypad(c);
   else PH_build_list(c);
}, function (c)
{
   if (c.tab != PH_tab()) { R_show("PHONE"); return; }
   if (c.tab == "KEYPAD") PH_update_keypad(c);
   else PH_update_list(c);
});

// ---- keypad (101) ----------------------------------------------------------
var PH_KEYS = ["1", "2", "3", "4", "5", "6", "7", "8", "9", "*", "0", "#"];
var PH_KEY_BIDS = ["02102", "02103", "02104", "02105", "02106", "02107", "02108", "02109", "02110", "02112", "02111", "02113"];

function PH_keypad(c, x, y, kw, kh)
{
   for (var i = 0; i < 12; i++)
   {
      var b = U_button(c, "key" + i, x + (i % 3) * (kw + 4), y + Math.floor(i / 3) * (kh + 4), kw, kh, PH_KEYS[i], null, "plain", 17);
      b.bid = PH_KEY_BIDS[i];
      b.action = function () { U_cmd(this.bid); };
   }
}

function PH_build_keypad(c)
{
   U_box(c, CX + 8, 42, CW - 16, 32, C_PANEL, 4);
   c.number = U_text(c, "number", CX + 14, 45, CW - 28, 28, "", 18, C_TXT, true, "center");
   PH_keypad(c, CX + 8, 80, 62, 44);
   c.call = U_button(c, "call", CX + 210, 80, 70, 92, "CALL", function () { U_cmd("02100"); }, "good", 14);
   U_button(c, "del", CX + 210, 176, 70, 44, "\u232b", function () { U_cmd("02114"); }, "plain", 16);
   U_button(c, "bt", CX + 210, 224, 70, 44, "PHONES", function () { R_show("BTDEV"); B_open(); }, "ghost", 10);
   c.none = c.createEmptyMovieClip("none", 200);
   U_rect(c.none, CX, 40, CW, H - 40, C_BG);
   U_text(c.none, "t", CX + 12, 80, CW - 24, 50, "No phone connected for calls.", 15, C_TXT, false, "center", true);
   U_button(c.none, "bt", CX + 54, 140, CW - 108, 48, "BLUETOOTH", function () { R_show("BTDEV"); B_open(); }, "accent");
}

function PH_update_keypad(c)
{
   c.none._visible = S.mode == "101" && S.dialMode == 1;
   U_set(c.number, S.dialInput != "" ? S.dialInput : (S.phoneName != "" ? S.phoneName : ""));
}

// ---- lists: history, contacts, speed dial, inbox -------------------------------
function PH_build_list(c)
{
   c.rows = [];
   for (var i = 0; i < 5; i++)
   {
      var b = c.createEmptyMovieClip("row" + i, 20 + i);
      b._x = CX + 8;
      b._y = 42 + i * 38;
      U_box(b, 0, 0, 232, 34, C_PANEL, 4);
      b.t = U_text(b, "t", 8, 1, 216, 18, "", 13, C_TXT, true);
      b.d = U_text(b, "d", 8, 17, 216, 16, "", 10, C_DIM, false);
      b.n = i;
      b.onPress = function ()
      {
         this._alpha = 60;
         U_cmd(U_bid((S.mode == "123" ? 2301 : 2119) + this.n));
      };
      b.onRelease = b.onReleaseOutside = function () { this._alpha = 100; };
      c.rows.push(b);
   }
   var inbox = S.mode == "123";
   U_button(c, "up", CX + 246, 42, 34, 92, "\u25b2", function () { U_cmd(S.mode == "123" ? "02322" : "02124"); }, "plain", 14);
   U_button(c, "dn", CX + 246, 138, 34, 92, "\u25bc", function () { U_cmd(S.mode == "123" ? "02323" : "02125"); }, "plain", 14);
   if (S.mode == "121")
   {
      c.inc = U_button(c, "inc", CX + 8, 236, 114, 30, "RECEIVED", function () { U_cmd("02130"); }, "ghost", 11);
      c.out = U_button(c, "out", CX + 126, 236, 114, 30, "DIALLED", function () { U_cmd("02129"); }, "ghost", 11);
   }
   else if (S.mode == "120" || S.mode == "108")
   {
      c.book = U_button(c, "book", CX + 8, 236, 114, 30, "CONTACTS", function () { U_cmd("02128"); }, "ghost", 11);
      c.fav = U_button(c, "fav", CX + 126, 236, 114, 30, "FAVOURITES", function () { U_cmd("02127"); }, "ghost", 11);
   }
   c.empty = U_text(c, "empty", CX + 8, 110, 232, 40, "", 12, C_DIM, false, "center", true);
}

function PH_update_list(c)
{
   var kinds = {m121: "HST", m120: "PBL", m108: "ODL", m123: "RCV"};
   var want = kinds["m" + S.mode];
   var rows = S.rowsKind == want ? S.rows : [];
   var shown = 0;
   for (var i = 0; i < 5; i++)
   {
      var r = null;
      for (var k = 0; k < rows.length; k++) if (rows[k].i == i) r = rows[k];
      var b = c.rows[i];
      b._visible = r != null;
      if (r == null) continue;
      shown++;
      U_set(b.t, r.t != "" ? r.t : r.d);
      U_set(b.d, r.t != "" ? (r.w != undefined && r.w != "" ? r.d + "   " + r.w : r.d) : "");
   }
   U_set(c.empty, shown > 0 ? "" : (want == undefined ? "Opening\u2026" : "Nothing here"));
   if (c.inc != undefined)
   {
      U_button_style(c.inc, S.histTab == "IN" ? "on" : "ghost");
      U_button_style(c.out, S.histTab == "OUT" ? "on" : "ghost");
   }
   if (c.book != undefined)
   {
      U_button_style(c.book, S.mode == "120" ? "on" : "ghost");
      U_button_style(c.fav, S.mode == "108" ? "on" : "ghost");
   }
}

// ---------------------------------------------------------------------------
// CALL (102). HfTel MOD: 0 incoming, 1 dialling, 2 talking, 3 receiving,
// 4 microphone level, 5 tone keypad (both 4 and 5 are inside a call).
// ---------------------------------------------------------------------------
function C_view()
{
   if (S.callMode == 0) return "IN";
   if (S.callMode == 5) return "TONES";
   if (S.callMode == 4) return "MIC";
   return "TALK";
}

R_add("CALL", "PHONE", function (c)
{
   c.view = C_view();
   c.state = U_text(c, "state", CX + 12, 8, CW - 24, 16, "", 10, C_DIM, true, "center");
   c.name = U_text(c, "name", CX + 12, 26, CW - 24, 30, "", 20, C_TXT, true, "center");
   c.num = U_text(c, "num", CX + 12, 56, CW - 24, 18, "", 13, C_DIM, false, "center");
   c.time = U_text(c, "time", CX + 12, 76, CW - 24, 22, "", 16, C_ACC, true, "center");
   if (c.view == "IN")
   {
      U_button(c, "ans", CX + 12, 170, 128, 84, "ANSWER", function () { U_cmd("02100"); }, "good", 16);
      U_button(c, "dec", CX + 148, 170, 128, 84, "DECLINE", function () { U_cmd("02101"); }, "danger", 16);
   }
   else if (c.view == "TONES")
   {
      PH_keypad(c, CX + 8, 104, 62, 38);
      U_button(c, "close", CX + 210, 104, 70, 80, "CLOSE", function () { U_cmd("02118"); }, "plain", 12);
      U_button(c, "end", CX + 210, 188, 70, 78, "END", function () { U_cmd("02101"); }, "danger", 14);
   }
   else if (c.view == "MIC")
   {
      U_text(c, "m", CX + 12, 110, CW - 24, 20, "Microphone level: use the native controls", 11, C_DIM, false, "center");
      U_button(c, "close", CX + 12, 196, 128, 60, "CLOSE", function () { U_cmd("02118"); }, "plain", 14);
      U_button(c, "end", CX + 148, 196, 128, 60, "END", function () { U_cmd("02101"); }, "danger", 14);
   }
   else
   {
      U_button(c, "keys", CX + 12, 112, 84, 48, "KEYPAD", function () { U_cmd("02136"); }, "plain", 12);
      U_button(c, "hand", CX + 102, 112, 84, 48, "HANDSET", function () { U_cmd("02135"); }, "plain", 12);
      U_button(c, "mic", CX + 192, 112, 84, 48, "MIC", function () { U_cmd("02148"); }, "plain", 12);
      U_button(c, "vd", CX + 12, 196, 60, 60, "VOL\u2212", function () { U_cmd("02134"); }, "plain", 12);
      U_button(c, "vu", CX + 216, 196, 60, 60, "VOL+", function () { U_cmd("02133"); }, "plain", 12);
      U_button(c, "end", CX + 80, 196, 128, 60, "END", function () { U_cmd("02101"); }, "danger", 16);
   }
}, function (c)
{
   if (c.view != C_view()) { R_show("CALL"); return; }
   var states = ["INCOMING CALL", "CALLING", "ON CALL", "ON CALL", "ON CALL", "ON CALL"];
   U_set(c.state, states[S.callMode] == undefined ? "PHONE" : states[S.callMode]);
   U_set(c.name, S.callName != "" ? S.callName : S.callNum);
   U_set(c.num, S.callName != "" ? S.callNum + (S.callKind != "" ? "  " + S.callKind : "") : S.callKind);
   U_set(c.time, S.callMode >= 2 ? S.callTime : "");
   if (c.view == "TONES") U_set(c.time, S.callTones);
});

// ---------------------------------------------------------------------------
// SMS reader (126)
// ---------------------------------------------------------------------------
// ENTRY (mode 109): what a recents / contacts / speed-dial row opens. Stock
// shows the entry with CALL (02100), DELETE (02132), ADD TO SPEED DIAL (02144)
// and BACK (02118); the native side waits here until one is pressed.
R_add("ENTRY", "PHONE", function (c)
{
   c.title = U_text(c, "title", CX + 12, 8, CW - 24, 18, "", 11, C_DIM, false);
   c.name = U_text(c, "name", CX + 12, 34, CW - 24, 30, "", 20, C_TXT, true);
   c.num = U_text(c, "num", CX + 12, 70, CW - 24, 26, "", 17, C_TXT, false);
   c.kind = U_text(c, "kind", CX + 12, 98, CW - 24, 18, "", 11, C_DIM, false);
   c.call = U_button(c, "call", CX + 12, 128, CW - 24, 58, "CALL", function () { U_cmd("02100"); }, "good", 16);
   c.back = U_button(c, "back", CX + 8, 222, 80, 42, "BACK", function () { U_cmd("02118"); }, "ghost", 11);
   c.spd = U_button(c, "spd", CX + 94, 222, 110, 42, "SPEED DIAL", function () { U_cmd("02144"); }, "plain", 10);
   c.del = U_button(c, "del", CX + 210, 222, 70, 42, "DELETE", function () { U_cmd("02132"); }, "plain", 10);
}, function (c)
{
   var e = S.cnf;
   U_set(c.title, e.title);
   U_set(c.name, e.name != "" ? e.name : e.num);
   U_set(c.num, e.name != "" ? e.num : "");
   U_set(c.kind, e.kind);
   U_button_enable(c.call, e.callOn || e.num != "");
   U_button_enable(c.spd, e.spdOn);
   U_button_enable(c.del, e.delOn);
   // native labels when they fit the buttons (they are translated), else ours
   if (e.spd != "" && e.spd.length <= 11) U_button_label(c.spd, e.spd.toUpperCase());
   if (e.del != "" && e.del.length <= 7) U_button_label(c.del, e.del.toUpperCase());
});

R_add("SMS", "PHONE", function (c)
{
   c.from = U_text(c, "from", CX + 12, 6, CW - 24, 22, "", 15, C_TXT, true);
   c.when = U_text(c, "when", CX + 12, 28, CW - 24, 16, "", 10, C_DIM, false);
   U_box(c, CX + 8, 48, CW - 56, 172, C_PANEL, 4);
   c.body = U_text(c, "body", CX + 14, 52, CW - 68, 164, "", 13, C_TXT, false, "left", true);
   U_button(c, "up", CX + CW - 44, 48, 36, 84, "\u25b2", function () { U_cmd("02322"); }, "plain", 14);
   U_button(c, "dn", CX + CW - 44, 136, 36, 84, "\u25bc", function () { U_cmd("02323"); }, "plain", 14);
   U_button(c, "back", CX + 8, 226, 66, 40, "BACK", function () { U_cmd("02300"); }, "ghost", 11);
   U_button(c, "read", CX + 80, 226, 66, 40, "READ\nALOUD", function () { U_cmd("02327"); }, "plain", 10);
   U_button(c, "stop", CX + 152, 226, 60, 40, "STOP", function () { U_cmd("02328"); }, "plain", 11);
   U_button(c, "call", CX + 218, 226, 62, 40, "CALL", function () { U_cmd("02329"); }, "good", 12);
}, function (c)
{
   U_set(c.from, S.sms.from);
   U_set(c.when, U_trim(S.sms.date + "  " + S.sms.time) + (S.sms.subject != "" ? "   " + S.sms.subject : ""));
   U_set(c.body, S.sms.body);
});
