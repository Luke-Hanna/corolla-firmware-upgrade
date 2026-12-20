// ============================================================================
//  Bluetooth devices (native 100, "Device Manage")
//
//  The connect / pair commands only act while the native side shows mode 100,
//  and CONNECT / DISCONNECT only in its select views. The native menu is
//  entered through INFO > Bluetooth, the way a finger would:
//     INFO 00416 -> 50 -> BLUETOOTH 02783 -> 71 -> one of three doors -> 100
//        02784 registered devices (list view 0)
//        02785 connect phone      (select view 1)
//        02786 connect player     (select view 2)
//  Each step waits 0.7 s after the mode arrives and is retried after 2.5 s
//  (a command sent the instant a mode arrives was ignored in the car).
// ============================================================================

var WK = {active: false, door: "02786", queue: [], mode: "", modeAt: 0, sentAt: 0, tries: 0, trail: "", result: ""};
var W_DOOR_VIEW = {d02784: 0, d02785: 1, d02786: 2};

function W_start(door, queue)
{
   WK.door = door;
   WK.queue = queue == undefined ? [] : queue;
   WK.trail = S.mode;
   if (AG.mode != "") WK.trail = WK.trail + "(answered " + AG.tries + "x" + (AG.gaveUp ? ", gave up" : "") + ")";
   WK.result = "";
   WK.active = true;
   WK.mode = "";
   W_arrive(S.mode);
   if (WK.mode == "") W_send("00416");        // not on the way yet: INFO
}

// bookkeeping first: the answer (a new mode) may arrive inside U_cmd
function W_send(bid)
{
   WK.trail = WK.trail + ">" + bid.substr(3, 2);
   WK.sentAt = getTimer();
   WK.tries++;
   U_cmd(bid);
}

// a mode on the way: remember it, its first command goes out from W_tick
function W_arrive(mode)
{
   var known = mode == "50" || mode == "71" || mode == "100";
   WK.mode = known ? mode : "";
   WK.modeAt = getTimer();
   WK.sentAt = 0;
   WK.tries = 0;
   return known;
}

// from R_mode_changed: true = do not switch screens for this mode
function W_on_mode(mode)
{
   if (!WK.active) return false;
   WK.trail = WK.trail + ">" + mode;
   var known = W_arrive(mode);
   if (mode == "100") return false;
   // calls, pairing, the camera and caution screens always get through
   if (mode == "102" || mode == "103" || mode == "27") return false;
   return true;                         // other modes: stay on the current page
}

function W_tick()
{
   if (!WK.active) return;
   var now = getTimer();
   if (S.alt != 0 || R.takeover != "") { WK.modeAt = now; WK.sentAt = now; return; }  // answered first
   var since = WK.sentAt == 0 ? now - WK.modeAt : now - WK.sentAt;
   if (WK.mode == "100")
   {
      if (since < 700) return;
      var want = W_DOOR_VIEW["d" + WK.door];
      if (WK.door != "02784" && S.dmnView != want && WK.tries < 2)
      {
         W_send("02200");              // wrong view: back to 71, the right door from there
         return;
      }
      WK.active = false;
      WK.result = "ok";
      var q = WK.queue;
      WK.queue = [];
      var steps = [];
      for (var i = 0; i < q.length; i++) steps.push([q[i], i == 0 ? 0 : 900]);
      Q_run(steps);
      S.dirty = true;
      return;
   }
   if (WK.mode == "50" || WK.mode == "71")
   {
      var doors = WK.mode == "50" ? ["02783", "02783", "02783"] : [WK.door, WK.door, "02784"];
      if (WK.sentAt == 0 && since >= 700) { W_send(doors[0]); return; }
      // greyed out: one press to be sure, then stop (no point pressing again)
      if (WK.mode == "50" && S.inBt == 3 && WK.sentAt != 0 && since >= 2500) since = 3500;
      else if (WK.sentAt != 0 && since >= 2500 && WK.tries < doors.length) { W_send(doors[WK.tries]); return; }
      if (WK.sentAt != 0 && since < 2500) return;
   }
   if (since >= 3500)
   {
      WK.active = false;
      WK.result = S.inBt == 3 ? "greyed" : "failed";
      WK.trail = WK.trail + " bt" + S.inBt;
      S.dirty = true;
   }
}

// open the device page from anywhere
function B_open(door)
{
   if (door == undefined) door = "02786";
   if (S.mode == "100" && (door == "02784" || S.dmnView == W_DOOR_VIEW["d" + door])) return;
   W_start(door, []);
}

var B_PRO = ["phone + audio", "phone", "audio", "not connected"];

R_add("BTDEV", "MORE", function (c)
{
   c.tabs = [];
   var tabs = [["AUDIO", "02786"], ["PHONE", "02785"], ["PAIRED", "02784"]];
   for (var i = 0; i < 3; i++)
   {
      var b = U_button(c, "t" + i, CX + 8 + i * 70, 6, 66, 30, tabs[i][0], null, "ghost", 11);
      b.door = tabs[i][1];
      b.action = function () { B_open(this.door); S.dirty = true; };
      c.tabs.push(b);
   }
   c.add = U_button(c, "add", CX + 218, 6, 62, 30, "PAIR", function ()
   {
      if (S.mode == "100") U_cmd("02213");
      else W_start("02784", ["02213"]);
   }, "accent", 11);
   c.rows = [];
   for (var r = 0; r < 5; r++)
   {
      var m = c.createEmptyMovieClip("row" + r, 30 + r);
      m._x = CX + 8;
      m._y = 42 + r * 36;
      m.bg = m.createEmptyMovieClip("bg", 1);
      m.t = U_text(m, "t", 8, 0, 200, 18, "", 13, C_TXT, true);
      m.d = U_text(m, "d", 8, 16, 200, 16, "", 10, C_DIM, false);
      m.onPress = function () { if (this.dev != undefined) U_cmd(U_bid(2216 + this.dev.i)); };
      c.rows.push(m);
   }
   c.con = U_button(c, "con", CX + 8, 226, 132, 40, "CONNECT", function () { U_cmd("02214"); }, "good", 13);
   c.dis = U_button(c, "dis", CX + 148, 226, 132, 40, "DISCONNECT", function () { U_cmd("02215"); }, "plain", 13);
   c.note = U_text(c, "note", CX + 12, 70, CW - 24, 120, "", 12, C_DIM, false, "center", true);
}, function (c)
{
   var here = S.mode == "100";
   for (var i = 0; i < 3; i++)
   {
      var on = here && S.dmnView == W_DOOR_VIEW["d" + c.tabs[i].door];
      U_button_style(c.tabs[i], on ? "on" : "ghost");
   }
   var sel = here && (S.dmnView == 1 || S.dmnView == 2);
   for (var r = 0; r < 5; r++)
   {
      var m = c.rows[r];
      var d = here ? S.devices[r] : undefined;
      m._visible = d != undefined;
      m.dev = d;
      if (d == undefined) continue;
      var picked = d.btn == 2 || d.btn == 6;
      if (m.picked != picked || m.bg.drawn != true)
      {
         m.bg.clear();
         U_box(m.bg, 0, 0, 272, 32, picked ? C_ACC_D : C_PANEL, 4);
         m.bg.drawn = true;
         m.picked = picked;
      }
      U_set(m.t, d.name);
      U_set(m.d, B_PRO[d.pro] == undefined ? "" : B_PRO[d.pro]);
   }
   c.con._visible = sel;
   c.dis._visible = sel;
   if (sel)
   {
      U_button_enable(c.con, E_visible(S.devConnect) && S.devConnect != 3);
      U_button_enable(c.dis, E_visible(S.devDisconnect) && S.devDisconnect != 3);
   }
   var note = "";
   if (WK.active) note = "Opening the Bluetooth menu\u2026";
   else if (!here && WK.result == "greyed") note = "The head unit has greyed out its Bluetooth button, so it ignored it. "
      + "Toyota locks Bluetooth setup while the car is moving: stop, then tap a tab to try again.\n\n" + WK.trail;
   else if (!here && WK.result == "failed") note = "The head unit did not open its Bluetooth menu.\n\n" + WK.trail + "\n\nTap a tab to try again.";
   else if (!here) note = "Tap a tab to open the head unit's Bluetooth menu.";
   else if (S.devices.length == 0) note = "No paired devices.\nTap PAIR, then pair from the phone.";
   else if (sel) note = "";
   U_set(c.note, note);
   c.note._visible = note != "";
});
