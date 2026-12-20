// ============================================================================
//  State from the native side.
//
//  Every event handler copies what it needs into S and marks S.dirty; the
//  screen refresh (30-shell.as) picks it up on its next tick. Arguments arrive
//  as strings; indexes are documented in docs/native-interface.md.
// ============================================================================

var S = new Object();
S.dirty = true;
S.mode = "";            // Com DSPBAS: the native screen mode
S.modeAt = 0;
S.alt = 0;              // Com ALTMOD: native alert waiting for an answer (0 = none)
S.msg = 0;              // Com DSPMSG: native message popup
S.stat = 0;             // Com STATMOD: 0 idle, 2..6 software update states
S.statInf1 = 0; S.statInf2 = 0; S.statCode = ""; S.statE1 = ""; S.statE2 = "";
S.clock = "";
S.clock24 = true;
S.mute = false;
S.sd = true;
S.btaMode = "";         // Com BTAMOD / Bta CURMOD: which BT audio page (not play state)

// radio
S.fmFreq = ""; S.amFreq = ""; S.fmPreset = 0; S.amPreset = 0; S.stereo = false;
S.fmNames = ["", "", "", "", "", ""]; S.amNames = ["", "", "", "", "", ""];
S.fmText = "";

// CD
S.cdTrack = ""; S.cdCount = ""; S.cdTime = ""; S.cdTitle = ""; S.cdArtist = ""; S.cdDisc = "";

// Bluetooth audio
S.btTitle = ""; S.btArtist = ""; S.btAlbum = ""; S.btDevice = "";
// what the unit passed, for the SYSTEM page (where does the bridge data arrive?)
S.rawAlbum = ""; S.rawArtist = ""; S.btaEvents = 0;
S.btPlaying = false; S.btTime = ""; S.btTrackNo = ""; S.btCount = "";
S.btSignal = ""; S.btBattery = ""; S.btConnected = false; S.btConText = "";

// phone
S.callMode = -1;        // HfTel MOD: 0 incoming, 1 dialling, 2 talking, 3 receiving, 4 mic level, 5 tones
S.callName = ""; S.callNum = ""; S.callTime = ""; S.callKind = ""; S.callTones = "";
S.dialInput = ""; S.dialMode = 0; S.phoneName = "";
// the entry a list row opened (mode 109, HfCnf): call / delete / add to speed dial
S.cnf = {name: "", num: "", kind: "", title: "", del: "", spd: "", delOn: false, spdOn: false, callOn: false};
// INFO › BLUETOOTH button as the unit draws it (InTop 7): 1 normal, 3 greyed out
// (the unit then ignores 02783), -1 not seen yet
S.inBt = -1;
S.rows = [];            // current native list (history / contacts / inbox): {t, d}
S.rowsKind = "";        // "HST", "PBL", "ODL", "RCV"
S.histTab = "";         // "OUT" / "IN" from the HfHst tab buttons
S.sms = {from: "", subject: "", body: "", date: "", time: ""};

// Bluetooth device manager (native mode 100)
S.dmnView = 0;          // 0 list, 1 phone select, 2 audio select, 3 detail
S.devices = [];         // {name, pro (0 phone+audio, 1 phone, 2 audio, 3 none), btn}
S.devAddNew = 0;
S.devConnect = 0; S.devDisconnect = 0;
S.devCurrent = "";

// pairing / connecting (native 103)
S.con = {mode: -1, name: "", addr: "", pass: "", title: "", sub: "", pct: 255, lines: ""};

// INFO > Bluetooth page buttons (for the walk to the device manager)
S.inblt = [0, 0, 0, 0, 0, 0];

// alert and message popups
S.altLines = []; S.altButtons = [];   // native text for the current alert
S.msgLines = [];

// caution ("agree") screens
S.agree = {lines: [], ok: "", other: "", progress: -1};

// volume OSD
S.vol = {lvl: "", per: 0, at: -100000};

// picture browser (map atlas, native 80)
S.pic = {mode: "", names: [], types: [], folder: "", file: "", load0: "", serial0: "", load1: "", serial1: ""};

function E_arg(a, i) { return a[i] == undefined ? "" : String(a[i]); }
// numbers from the native strings: decimal even with leading zeros ("07")
function E_num(a, i) { var n = parseFloat(String(a[i])); return isNaN(n) ? 0 : n; }
function E_visible(attr) { var n = parseInt(String(attr), 10); return !(n == 0 || n == 4 || isNaN(n)); }

// One listener per event; handler errors must never kill the listener.
var E_names = [];
function E_listen(name, fn)
{
   var src = _global.ExtendedEvents[name];
   if (src == undefined) return;
   var o = new Object();
   o.onEvent = function ()
   {
      fn(arguments);
      S.dirty = true;
   };
   src.addListener(o);
   E_names.push(name);
}

// ---------------------------------------------------------------------------
// Com: screen mode, alerts, clock, mute, software update state
// ---------------------------------------------------------------------------
var E_ack = {mode: "", anm: "0", alt: 0, msg: 0};

function E_com(a)
{
   var mode = E_arg(a, 0);
   var alt = E_num(a, 8);
   var msg = E_num(a, 23);
   var anm = E_arg(a, 21);
   var oldMode = S.mode;

   S.alt = alt;
   S.msg = msg;
   S.stat = E_num(a, 17);
   S.statInf1 = E_num(a, 25);
   S.statInf2 = E_num(a, 26);
   S.statCode = E_arg(a, 27);
   S.statE1 = E_arg(a, 28);
   S.statE2 = E_arg(a, 29);
   S.clock24 = E_num(a, 31) == 1;
   S.clock = E_arg(a, 30) == "1" ? E_arg(a, 39) : "";
   S.mute = E_num(a, 49) == 1;
   S.sd = E_arg(a, 55) != "0";
   S.btaMode = E_arg(a, 59);

   if (mode != "" && mode != oldMode)
   {
      S.mode = mode;
      S.modeAt = getTimer();
      R_mode_changed(mode, oldMode);
   }

   // The stock movie confirms to the native side that it has drawn a new
   // screen, alert or message ("100..."); the native side may hold back
   // commands until it hears that, so do the same.
   var send = false;
   if (mode != E_ack.mode) send = true;
   if (anm != "0" && anm != "5" && anm != E_ack.anm) send = true;
   if (alt != 0 && alt != E_ack.alt) send = true;
   if (msg != 0 && msg != E_ack.msg) send = true;
   E_ack.mode = mode;
   E_ack.anm = anm;
   E_ack.alt = alt;
   E_ack.msg = msg;
   if (send) E_send_ack(a);
}

function E_send_ack(a)
{
   var pic = E_arg(a, 2);
   if (parseInt(pic, 10) < 10) pic = "0" + pic;
   var alt = E_arg(a, 8);
   if (parseInt(alt, 10) < 10) alt = "0" + alt;
   var msg = E_arg(a, 23);
   if (parseInt(msg, 10) < 10) msg = "00" + msg;
   else if (parseInt(msg, 10) < 100) msg = "0" + msg;
   MFExt.command("100" + E_arg(a, 21) + pic + E_arg(a, 7) + E_arg(a, 10) + alt + msg + E_arg(a, 9));
}

// ---------------------------------------------------------------------------
// Radio and CD
// ---------------------------------------------------------------------------
function E_fm(a)
{
   S.fmFreq = U_trim(a[25]);
   S.fmPreset = E_num(a, 27);
   for (var i = 0; i < 6; i++) S.fmNames[i] = U_trim(a[34 + i]);
   S.fmText = U_trim(a[47]);
   S.stereo = E_num(a, 51) == 1;
}

function E_am(a)
{
   S.amFreq = U_trim(a[24]);
   S.amPreset = E_num(a, 26);
   for (var i = 0; i < 6; i++) S.amNames[i] = U_trim(a[33 + i]);
}

function E_cd(a)
{
   S.cdTrack = U_trim(a[16]);
   S.cdCount = U_trim(a[17]);
   var h = E_num(a, 18);
   var m = E_num(a, 19);
   var s = E_num(a, 20);
   S.cdTime = (h > 0 ? h + ":" + U_pad2(m) : m) + ":" + U_pad2(s);
   S.cdDisc = U_trim(a[26]);
   S.cdTitle = U_trim(a[27]);
   S.cdArtist = U_trim(a[28]);
}

// ---------------------------------------------------------------------------
// Bluetooth audio. The album field may carry the bridge's data string
// (G:/R: ...) instead of an album: 40-nav.as takes it from there.
// ---------------------------------------------------------------------------
function E_bta(a)
{
   // the PAUSE button is offered while playing, PLAY while paused
   var pause = E_visible(a[1]);
   var play = E_visible(a[2]);
   if (pause != play) S.btPlaying = pause;
   var album = U_trim(a[23]);
   var title = U_trim(a[24]);
   var artist = U_trim(a[25]);
   S.rawAlbum = album;
   S.rawArtist = artist;
   S.btaEvents++;
   // The bridge sends its data string in whichever fields the head unit asks it
   // for (album, artist, or the title if neither); the real title and artist
   // then come from inside it ("M:"). The longest copy wins: the artist's is cut.
   var best = "";
   if (N_is_data(album)) best = album;
   if (N_is_data(artist) && artist.length > best.length) best = artist;
   if (N_is_data(title) && title.length > best.length) best = title;
   if (best != "") N_take_data(best);
   else N_data_gone();
   S.btAlbum = N_is_data(album) ? "" : album;
   S.btArtist = N_is_data(artist) ? "" : artist;
   S.btTitle = N_is_data(title) ? "" : title;
   S.btSignal = E_arg(a, 50);
   S.btBattery = E_arg(a, 51);
   S.btDevice = U_trim(a[52]);
   S.btTrackNo = U_trim(a[53]);
   S.btCount = U_trim(a[54]);
   var h = E_num(a, 55);
   var m = E_num(a, 56);
   var s = E_num(a, 57);
   S.btTime = (a[57] == undefined || U_trim(a[57]) == "") ? "" : (h > 0 ? h + ":" + U_pad2(m) : m) + ":" + U_pad2(s);
   S.btConText = U_trim(a[75]);
   S.btaMode = E_arg(a, 68);
   // CURMOD 3 = no device, 4 = connecting
   S.btConnected = S.btaMode != "3" && S.btaMode != "4" && S.btaMode != "";
   if (S.btaMode == "") S.btConnected = S.btDevice != "";
}

// ---------------------------------------------------------------------------
// Alerts (native Yes/No popups) and messages
// ---------------------------------------------------------------------------
function E_alt(a)
{
   S.alt = E_num(a, 3);
   S.altLines = [];
   for (var i = 0; i < 5; i++)
   {
      var s = U_trim(a[9 + i]);
      if (s != "") S.altLines.push(s);
   }
   S.altButtons = [];
   for (var b = 0; b < 3; b++)
   {
      var l1 = U_trim(a[14 + b * 3]);
      var l2 = U_trim(a[15 + b * 3]);
      S.altButtons.push(l2 == "" ? l1 : l1 + " " + l2);
   }
}

function E_msg(a)
{
   S.msgLines = [];
   for (var i = 1; i <= 5; i++)
   {
      var s = U_trim(a[i]);
      if (s != "") S.msgLines.push(s);
   }
}

function E_vol(a)
{
   S.vol.lvl = U_trim(a[0]);
   S.vol.per = E_num(a, 1);
   S.vol.at = getTimer();
}

// ---------------------------------------------------------------------------
// Caution screens (native 22-28). Top: AGREE / language. SD: OK / do not show.
// Version update: progress only.
// ---------------------------------------------------------------------------
function E_agree_top(a)
{
   S.agree.lines = E_lines(a, 4, 8);
   S.agree.ok = U_trim(a[3]);
   S.agree.other = "";
   S.agree.title = U_trim(a[12]);
}

function E_agree_sd(a)
{
   S.agree.lines = E_lines(a, 5, 8);
   S.agree.ok = U_trim(a[3]);
   S.agree.other = U_trim(a[4]);
   S.agree.title = U_trim(a[13]);
}

function E_agree_vup(a)
{
   S.agree.progress = E_num(a, 0);
   S.agree.lines = E_lines(a, 1, 4);
   S.agree.title = "";
}

function E_lines(a, from, n)
{
   var out = [];
   for (var i = 0; i < n; i++)
   {
      var s = U_trim(a[from + i]);
      if (s != "") out.push(s);
   }
   return out;
}

// ---------------------------------------------------------------------------
// Phone
// ---------------------------------------------------------------------------
function E_tel(a)
{
   S.callMode = E_num(a, 10);
   S.callName = U_trim(a[12]);
   S.callNum = U_trim(a[13]);
   S.callKind = U_trim(a[14]);
   var h = E_num(a, 16);
   var m = E_num(a, 17);
   var s = E_num(a, 18);
   S.callTime = (h > 0 ? h + ":" + U_pad2(m) : m) + ":" + U_pad2(s);
   S.callTones = U_trim(a[26]);
   if (U_trim(a[27]) != "") S.phoneName = U_trim(a[27]);
}

function E_din(a)
{
   S.dialMode = E_num(a, 8);       // 0 ready, 1 no phone connected
   S.phoneName = U_trim(a[9]);
   S.dialInput = U_trim(a[10]);
}

function E_intop(a)
{
   S.inBt = parseInt(a[7], 10);
   if (isNaN(S.inBt)) S.inBt = -1;
}

function E_cnf(a)
{
   S.cnf.name = U_trim(a[16]);
   S.cnf.num = U_trim(a[15]);
   S.cnf.kind = U_trim(a[13]);
   S.cnf.title = U_trim(a[12]);
   S.cnf.del = U_trim(a[17]);
   S.cnf.spd = U_trim(a[19]);
   S.cnf.delOn = E_visible(a[0]);
   S.cnf.callOn = E_visible(a[2]);
   S.cnf.spdOn = E_visible(a[4]);
}

// rows i < ndtl have a second line at dtl + i (contacts have only 4)
function E_rows(kind, a, ttl, dtl, n, ndtl)
{
   if (ndtl == undefined) ndtl = n;
   S.rowsKind = kind;
   S.rows = [];
   for (var i = 0; i < n; i++)
   {
      var t = U_trim(a[ttl + i]);
      var d = (dtl < 0 || i >= ndtl) ? "" : U_trim(a[dtl + i]);
      if (t == "" && d == "") continue;
      S.rows.push({t: t, d: d, i: i});
   }
}

function E_hst(a)
{
   E_rows("HST", a, 23, 28, 5);
   if (E_num(a, 8) == 2) S.histTab = "OUT";
   else if (E_num(a, 9) == 2) S.histTab = "IN";
   for (var i = 0; i < S.rows.length; i++)
   {
      var k = S.rows[i].i;
      var when = U_trim(a[42 + k]) + " " + U_trim(a[47 + k]) + " " + U_trim(a[52 + k]);
      S.rows[i].w = U_trim(when);
   }
}

function E_pbl(a) { E_rows("PBL", a, 31, 49, 5, 4); }
function E_odl(a) { E_rows("ODL", a, 23, 28, 5); }
function E_rcv(a)
{
   E_rows("RCV", a, 20, 25, 5);
}

function E_hfmsg(a)
{
   S.sms.body = E_arg(a, 11);
   S.sms.from = U_trim(a[12]);
   S.sms.date = U_trim(a[13]);
   S.sms.time = U_trim(a[14]) + " " + U_trim(a[15]);
   S.sms.subject = U_trim(a[16]);
}

// ---------------------------------------------------------------------------
// Bluetooth device manager, pairing, INFO > Bluetooth
// ---------------------------------------------------------------------------
function E_dmn(a)
{
   S.dmnView = E_num(a, 18);
   var sel = S.dmnView == 1 || S.dmnView == 2;
   var off = sel ? 16 : 0;
   S.devices = [];
   for (var i = 0; i < 5; i++)
   {
      var name = U_trim(a[19 + off + i]);
      if (name == "") continue;
      var btn = E_num(a, (sel ? 13 : 4) + i);
      S.devices.push({name: name, pro: E_num(a, 24 + off + i), btn: btn, i: i});
   }
   S.devCurrent = U_trim(a[sel ? 50 : 34]);
   S.devAddNew = E_num(a, sel ? 10 : 1);
   S.devConnect = E_num(a, 11);
   S.devDisconnect = E_num(a, 12);
}

function E_con(a)
{
   var mode = E_num(a, 0);
   S.con.mode = mode;
   S.con.title = U_trim(U_trim(a[4]) + " " + U_trim(a[5]));
   S.con.sub = U_trim(U_trim(a[8]) + " " + U_trim(a[9]));
   S.con.pct = E_num(a, 10);
   S.con.lines = U_trim(U_trim(a[15]) + "\n" + U_trim(a[16]) + "\n" + U_trim(a[17]));
   if (mode == 1)
   {
      S.con.name = U_trim(a[6]);      // while connecting the name and address move
      S.con.addr = U_trim(a[7]);
      S.con.pass = "";
   }
   else
   {
      S.con.name = U_trim(a[1]);
      S.con.addr = U_trim(a[2]);
      S.con.pass = U_trim(a[3]);
   }
}

function E_inblt(a)
{
   for (var i = 0; i < 6; i++) S.inblt[i] = E_num(a, i);
}

// ---------------------------------------------------------------------------
// Picture browser (map atlas)
// ---------------------------------------------------------------------------
function E_picture(a)
{
   var p = S.pic;
   p.names = [];
   p.types = [];
   for (var i = 0; i < 6; i++)
   {
      p.names.push(U_trim(a[22 + i]));
      p.types.push(E_num(a, 28 + i));
   }
   p.folder = U_trim(a[52]);
   p.file = U_trim(a[53]);
   p.mode = E_arg(a, 54);
   p.load0 = E_arg(a, 58);
   p.load1 = E_arg(a, 59);
   p.serial0 = E_arg(a, 60);
   p.serial1 = E_arg(a, 61);
   M_picture_event();
}

function E_start()
{
   E_listen("fav_com_StsUpdCom", E_com);
   E_listen("fav_com_StsUpdFm", E_fm);
   E_listen("fav_com_StsUpdAm", E_am);
   E_listen("fav_com_StsUpdCd", E_cd);
   E_listen("fav_com_StsUpdBta", E_bta);
   E_listen("fav_com_StsUpdAlt", E_alt);
   E_listen("fav_com_StsUpdMsg", E_msg);
   E_listen("fav_com_VolCtl", E_vol);
   E_listen("fav_com_StsUpdAgrTop", E_agree_top);
   E_listen("fav_com_StsUpdAgrSde", E_agree_sd);
   E_listen("fav_com_StsUpdAgrVup", E_agree_vup);
   E_listen("fav_com_StsUpdHfTel", E_tel);
   E_listen("fav_com_StsUpdHfDin", E_din);
   E_listen("fav_com_StsUpdHfHst", E_hst);
   E_listen("fav_com_StsUpdHfPbl", E_pbl);
   E_listen("fav_com_StsUpdHfOdl", E_odl);
   E_listen("fav_com_StsUpdHfRcv", E_rcv);
   E_listen("fav_com_StsUpdHfMsg", E_hfmsg);
   E_listen("fav_com_StsUpdHfCnf", E_cnf);
   E_listen("fav_com_StsUpdInTop", E_intop);
   E_listen("fav_com_StsUpdHfDmn", E_dmn);
   E_listen("fav_com_StsUpdHfCon", E_con);
   E_listen("fav_com_StsUpdInBlt", E_inblt);
   E_listen("fav_com_StsUpdPicture", E_picture);
}
