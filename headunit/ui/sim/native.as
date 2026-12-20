// ============================================================================
//  Desktop only: a rough model of the native side, enough to click through
//  every SOEKUL page. Answers BIDs with the events the head unit sends.
//
//  Keys: 1 FM  2 AM  3 CD  4 Bluetooth  c incoming call  t text alert
//        b reverse camera  g SD caution  u software update  v volume
//        n navigation data  m picture viewer  x no phone
// ============================================================================

var SN = {mode: "17", alt: 0, msg: 0, stat: 0, statInf1: 0, statInf2: 0, view: 0, playing: true, fm: 2,
   phone: true, dial: "", call: -1, callSecs: 0, hist: "IN", mute: false, devices: ["Pixel 8", "Work phone"], connected: 0, btLock: false};

function SN_com()
{
   var f = [0, SN.mode, 2, "0", 7, "0", 8, SN.alt, 9, "0", 10, "0", 17, SN.stat, 21, "0", 23, SN.msg,
      25, SN.statInf1, 26, SN.statInf2, 30, "1", 31, "1", 39, SN_clock(), 49, SN.mute ? "1" : "0", 55, "1",
      59, SN.mode == "17" ? "1" : "0"];
   SIM_fire("Com", f, 60);
}

function SN_clock()
{
   var d = new Date();
   return U_pad2(d.getHours()) + ":" + U_pad2(d.getMinutes());
}

function SN_go(mode)
{
   SN.mode = String(mode);
   SN_com();
   SN_screen_events();
}

function SN_screen_events()
{
   var m = SN.mode;
   if (m == "1" || m == "2" || m == "3")
      SIM_fire("Fm", [25, " 98.1", 27, SN.fm, 34, "Triple J", 35, "ABC Classic", 36, " 96.5", 37, "Gold", 38, "", 39, "Nova", 47, "Now: Some song", 51, "1"], 69);
   else if (m == "4")
      SIM_fire("Am", [24, " 774", 26, "1", 33, "ABC 774", 34, "3AW", 35, "SEN", 36, "", 37, "", 38, ""], 64);
   else if (m == "5")
      SIM_fire("Cd", [16, "4", 17, "12", 18, "0", 19, "1", 20, "23", 27, "Fourth track", 28, "Some band"], 53);
   else if (m == "17")
      SIM_fire("Bta", [1, SN.playing ? "1" : "0", 2, SN.playing ? "0" : "1", 23, "Album name", 24, "A song that has quite a long title",
         25, "The artist", 52, SN.phone ? "Pixel 8" : "", 53, "3", 54, "14", 55, "0", 56, "1", 57, "07", 68, SN.phone ? "1" : "3"], 78);
   else if (m == "101")
      SIM_fire("HfDin", [8, SN.phone ? "0" : "1", 9, "Pixel 8", 10, SN.dial], 20);
   else if (m == "121")
      SIM_fire("HfHst", [8, SN.hist == "OUT" ? "2" : "1", 9, SN.hist == "IN" ? "2" : "1", 23, "Mum", 24, "0412 345 678", 25, "Work",
         28, "0398765432", 29, "0412345678", 30, "0390001111", 42, "18/12", 47, "9:41", 52, "AM"], 62);
   else if (m == "120")
      SIM_fire("HfPbl", [31, "Alex", 32, "Bea", 33, "Chris", 34, "Dana", 35, "Eli", 49, "mobile", 50, "home", 51, "work", 52, "mobile"], 61);
   else if (m == "123")
      SIM_fire("HfRcv", [20, "Mum", 21, "Alex", 25, "19/12", 26, "18/12"], 57);
   else if (m == "126")
      SIM_fire("HfMsg", [11, "Are you coming for dinner tonight? Bring the thing.", 12, "Mum", 13, "19/12", 14, "6:02", 15, "PM"], 32);
   else if (m == "102")
      SIM_fire("HfTel", [10, SN.call, 12, "Mum", 13, "0412 345 678", 14, "mobile", 16, "0", 17, "0", 18, U_pad2(SN.callSecs)], 40);
   else if (m == "100")
   {
      var f = [18, SN.view, 1, "1", 10, "1", 11, "1", 12, "1"];
      var off = (SN.view == 1 || SN.view == 2) ? 16 : 0;
      for (var i = 0; i < SN.devices.length; i++)
      {
         f.push(19 + off + i, SN.devices[i]);
         f.push(24 + off + i, i == SN.connected ? "0" : "3");
         f.push((off ? 13 : 4) + i, i == SN.sel ? "2" : "1");
      }
      SIM_fire("HfDmn", f, 59);
   }
   else if (m == "50")
      SIM_fire("InTop", [7, SN.btLock ? "3" : "1", 17, "Bluetooth"], 18);
   else if (m == "109")
      SIM_fire("HfCnf", [0, "1", 2, "1", 4, "1", 12, "Recent call", 13, "Mobile", 15, "0412 345 678", 16, "Mum", 17, "Delete", 19, "Add to speed dial", 20, "1"], 21);
   else if (m == "103")
      SIM_fire("HfCon", [0, "0", 1, "CAR MULTIMEDIA", 2, "00:11:22:33:44:55", 3, "0000", 4, "Pairing", 15, "Pair from your phone"], 18);
   else if (m == "26")
      SIM_fire("AgrSde", [3, "OK", 4, "Do not show again", 5, "Do not remove the SD card", 6, "while the map is in use.", 13, "SD card"], 14);
   else if (m == "20")
      SIM_fire("Sud", [48, "+2", 49, "+1", 50, "0", 51, "0", 52, "0", 53, "+1", 54, "+3", 58, "F2", 59, "C"], 80);
}

function SN_bid(b, nargs)
{
   var n = parseInt(b, 10);
   if (isNaN(n)) return;           // acks and version strings
   var m = SN.mode;
   if (n == 412) SN_go(17);
   else if (n == 401) SN_go(1);
   else if (n == 400) SN_go(4);
   else if (n == 405) SN_go(5);
   else if (n == 411) SN_go(101);
   else if (n == 416) SN_go(50);
   else if (n == 100) SN_go(20);
   else if (n == 3500 && m == "20") SN_go(17);
   else if (n == 2783 && m == "50" && !SN.btLock) SN_go(71);
   else if (n >= 2784 && n <= 2786 && m == "71") { SN.view = n - 2784; SN_go(100); }
   else if (n == 2200 && m == "100") SN_go(71);
   else if (n >= 2216 && n <= 2220 && m == "100") { SN.sel = n - 2216; if (SN.view == 0) SN.view = 2; SN_screen_events(); }
   else if (n == 2214 && m == "100") { SN.connected = SN.sel; SN_screen_events(); }
   else if (n == 2213 && m == "100") SN_go(103);
   else if (n == 2145 && m == "103") SN_go(100);
   else if (n == 2115 && m == "101") SN_go(121);
   else if (n == 2130 && (m == "121" || m == "120")) { SN.hist = "IN"; SN_go(121); }
   else if (n == 2129 && (m == "121" || m == "120")) { SN.hist = "OUT"; SN_go(121); }
   else if (n == 2128 && (m == "121" || m == "108")) SN_go(120);
   else if (n == 2118 && (m == "121" || m == "120" || m == "108")) SN_go(101);
   else if (n >= 2119 && n <= 2123 && (m == "121" || m == "120" || m == "108")) { SN.cnfFrom = m; SN_go(109); }
   else if (n == 2118 && m == "109") SN_go(parseInt(SN.cnfFrom, 10));
   else if (n == 2132 && m == "109") SN_go(parseInt(SN.cnfFrom, 10));
   else if (n == 2100 && m == "109") { SN.call = 1; SN_go(102); }
   else if (n == 2116 && m == "101") SN_go(123);
   else if (n >= 2301 && n <= 2305 && m == "123") SN_go(126);
   else if (n == 2300 && m == "126") SN_go(123);
   else if (n == 2300 && m == "123") SN_go(101);
   else if (n >= 2102 && n <= 2113 && m == "101") { SN.dial = SN.dial + "1234567890*#".charAt(n - 2102); SN_screen_events(); }
   else if (n == 2114 && m == "101") { SN.dial = SN.dial.substr(0, SN.dial.length - 1); SN_screen_events(); }
   else if (n == 2100 && (m == "101" || m == "102")) { SN.call = m == "101" ? 1 : 2; SN_go(102); }
   else if (n == 2101 && m == "102") { SN.call = -1; SN_go(101); }
   else if (n == 2136 && m == "102") { SN.call = 5; SN_screen_events(); }
   else if (n == 2118 && m == "102") { SN.call = 2; SN_screen_events(); }
   else if (n == 1910 || n == 1911) { SN.playing = n == 1910; SN_screen_events(); }
   else if ((n >= 4300 && n <= 4306) || (n >= 5300 && n <= 5302)) { SN.alt = 0; SN_com(); }
   else if ((n == 4130 || n == 4131 || n == 4100 || n == 4102) && !SN.stuck) SN_go(17);
   else if (n == 4200 && m == "27") SN_go(17);
}
_root.SIM_native = SN_bid;

var SN_keys = new Object();
SN_keys.onKeyDown = function ()
{
   var k = String.fromCharCode(Key.getAscii()).toLowerCase();
   if (k == "1") SN_go(1);
   else if (k == "2") SN_go(4);
   else if (k == "3") SN_go(5);
   else if (k == "4") SN_go(17);
   else if (k == "c") { SN.call = 0; SN_go(102); }
   else if (k == "e") { SN.cnfFrom = "121"; SN_go(109); }
   else if (k == "t") { SN.alt = 63; SN_com(); SIM_fire("Alt", [3, "63", 9, "New text from Mum", 14, "READ", 17, "CALL", 20, "IGNORE"], 23); }
   else if (k == "b") SN_go(SN.mode == "27" ? 17 : 27);
   else if (k == "g") SN_go(26);
   else if (k == "l") SN.btLock = !SN.btLock;          // INFO › BLUETOOTH greyed out (car moving)
   else if (k == "u") { SN.stat = SN.stat == 3 ? 0 : 3; SN.statInf1 = 4; SN.statInf2 = 42; SN_com(); }
   else if (k == "v") SIM_fire("VolCtl", [0, "18", 1, "45", 2, "40"], 3);
   else if (k == "n") SN_nav();
   else if (k == "m") SN_go(80);
   else if (k == "x") { SN.phone = !SN.phone; SN_screen_events(); }
};
Key.addListener(SN_keys);

var SN_navStep = 0;
function SN_nav()
{
   SN_navStep++;
   var lat = -37.8136 - SN_navStep * 0.0004;
   var lng = 144.9631 + SN_navStep * 0.0003;
   var album = "G:" + lat + "," + lng + ",150|T:" + (400 - SN_navStep * 30) + ",R,Flinders Street|M:1~Bridge song~Bridge artist";
   SIM_fire("Bta", [1, "1", 23, album, 24, "", 25, "", 52, "SOEKUL BRIDGE", 68, "1"], 78);
   SIM_fire("Bta", [1, "1", 23, "R:" + lat + "," + lng + "," + (lat - 0.004) + "," + (lng + 0.002) + "," + (lat - 0.006) + "," + (lng + 0.008), 52, "SOEKUL BRIDGE", 68, "1"], 78);
}

// the native side starts on Bluetooth audio
SN_go(17);
