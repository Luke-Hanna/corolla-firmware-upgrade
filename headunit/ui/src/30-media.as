// ============================================================================
//  Music: Bluetooth audio, radio, CD, sound settings
// ============================================================================

// Song text: the head unit's own fields first; when the phone gives none,
// the bridge's copy from the data string (M:playing~title~artist).
function M_title()
{
   if (S.btTitle != "") return S.btTitle;
   if (N_bridge_fresh() && N.mTitle != "") return N.mTitle;
   return "";
}
function M_artist()
{
   if (S.btArtist != "" && S.btArtist != "SOEKUL NAV") return S.btArtist;
   if (N_bridge_fresh()) return N.mArtist;
   return "";
}
function M_playing()
{
   return S.btPlaying;
}

// ---------------------------------------------------------------------------
// MUSIC (Bluetooth audio, native 17)
// ---------------------------------------------------------------------------
R_add("MUSIC", "MUSIC", function (c)
{
   // artwork tile: the head unit gives Bluetooth no album art, so a quiet badge
   var art = c.createEmptyMovieClip("art", c.getNextHighestDepth());
   U_vgrad(art, CX + 14, 14, 92, 92, 0x3a2a12, 0x1a140c, 12);
   U_icon(art, "music", CX + 60, 60, 20, C_ACC, 0x2a1f10);
   c.head = U_text(c, "head", CX + 118, 14, CW - 130, 16, "", 9, C_ACC, true);
   c.title = U_text(c, "title", CX + 118, 30, CW - 130, 52, "", 16, C_TXT, true, "left", true);
   c.artist = U_text(c, "artist", CX + 118, 82, CW - 130, 20, "", 13, C_DIM, false);
   c.album = U_text(c, "album", CX + 14, 114, CW - 28, 18, "", 11, C_DIM, false);
   c.time = U_text(c, "time", CX + 14, 114, CW - 28, 18, "", 11, C_DIM, false, "right");
   U_line(c, CX + 14, 138, CX + CW - 14, 138, C_LINE, 1, 80);
   c.prev = U_button(c, "prev", CX + 34, 168, 60, 60, "@prev", function () { U_cmd("01901"); }, "round");
   c.play = U_button(c, "play", CX + 106, 156, 84, 84, "@play", function ()
   {
      U_cmd(M_playing() ? "01911" : "01910");
   }, "roundacc");
   c.next = U_button(c, "next", CX + 202, 168, 60, 60, "@next", function () { U_cmd("01900"); }, "round");
   c.none = c.createEmptyMovieClip("none", 100);
   U_vgrad(c.none, CX, 0, CW, H, C_BG2, C_BG);
   U_circle(c.none, CX + CW / 2, 62, 30, C_RAISE);
   U_icon(c.none, "bt", CX + CW / 2, 62, 14, C_ACC, C_RAISE);
   U_text(c.none, "t", CX + 12, 104, CW - 24, 50, "No phone is playing.\nConnect one in Bluetooth.", 14, C_TXT, false, "center", true);
   U_button(c.none, "bt", CX + 54, 170, CW - 108, 48, "BLUETOOTH", function () { R_show("BTDEV"); B_open(); }, "accent");
}, function (c)
{
   var off = S.mode == "18";
   c.none._visible = !off && S.btaMode == "3";
   var dev = S.btDevice;
   if (N_take_data(dev)) dev = "SOEKUL bridge";
   U_set(c.head, off ? "AUDIO OFF" : ("BLUETOOTH" + (dev != "" ? "  \u00b7  " + U_cut(dev, 20).toUpperCase() : "")));
   var t = M_title();
   U_set(c.title, t == "" ? (S.btConText != "" ? S.btConText : "\u2014") : t);
   U_set(c.artist, M_artist());
   U_set(c.album, U_cut(S.btAlbum, 34));
   var tm = S.btTime;
   if (S.btTrackNo != "" && S.btTrackNo != "0") tm = S.btTrackNo + (S.btCount != "" && S.btCount != "0" ? "/" + S.btCount : "") + (tm != "" ? "   " + tm : "");
   U_set(c.time, tm);
   U_button_label(c.play, M_playing() ? "@pause" : "@play");
});

// ---------------------------------------------------------------------------
// RADIO (FM 1-3, AM 4)
// ---------------------------------------------------------------------------
function M_is_am() { return S.mode == "4"; }

R_add("RADIO", "RADIO", function (c)
{
   c.fm = U_button(c, "fm", CX + 12, 8, 84, 30, "FM", function () { if (M_is_am()) U_cmd("00401"); }, "ghost");
   c.am = U_button(c, "am", CX + 102, 8, 84, 30, "AM", function () { if (!M_is_am()) U_cmd("00400"); }, "ghost");
   U_button(c, "cd", CX + 192, 8, 84, 30, "CD", function () { U_cmd("00405"); R_show("CD"); }, "ghost");
   c.freq = U_text(c, "freq", CX + 12, 42, CW - 24, 56, "", 44, C_TXT, true, "center");
   c.unit = U_text(c, "unit", CX + 12, 96, CW - 24, 16, "", 11, C_DIM, false, "center");
   c.info = U_text(c, "info", CX + 12, 112, CW - 24, 18, "", 12, C_ACC, false, "center");
   U_button(c, "down", CX + 12, 50, 56, 44, "@left", function () { U_cmd(M_is_am() ? "00500" : "00700"); }, "round", 16);
   U_button(c, "up", CX + CW - 68, 50, 56, 44, "@right", function () { U_cmd(M_is_am() ? "00501" : "00701"); }, "round", 16);
   c.p = [];
   for (var i = 0; i < 6; i++)
   {
      var col = i % 3;
      var row = Math.floor(i / 3);
      var b = U_button(c, "p" + i, CX + 12 + col * 90, 140 + row * 62, 84, 56, "", null, "plain", 12);
      b.n = i;
      b.action = function () { U_cmd(U_bid((M_is_am() ? 504 : 704) + this.n)); };
      c.p.push(b);
   }
}, function (c)
{
   var am = M_is_am();
   U_button_style(c.fm, am ? "ghost" : "on");
   U_button_style(c.am, am ? "on" : "ghost");
   U_set(c.freq, am ? S.amFreq : S.fmFreq);
   U_set(c.unit, am ? "kHz" : "MHz" + (S.stereo ? "   STEREO" : ""));
   U_set(c.info, am ? "" : S.fmText);
   var names = am ? S.amNames : S.fmNames;
   var cur = am ? S.amPreset : S.fmPreset;
   for (var i = 0; i < 6; i++)
   {
      var n = names[i] == "" ? "\u2014" : names[i];
      U_button_label(c.p[i], (i + 1) + "\n" + n);
      U_button_style(c.p[i], cur == i + 1 ? "on" : "plain");
   }
});

// ---------------------------------------------------------------------------
// CD (5, 6)
// ---------------------------------------------------------------------------
R_add("CD", "RADIO", function (c)
{
   U_button(c, "fm", CX + 12, 8, 84, 30, "FM", function () { U_cmd("00401"); R_show("RADIO"); }, "ghost");
   U_button(c, "am", CX + 102, 8, 84, 30, "AM", function () { U_cmd("00400"); R_show("RADIO"); }, "ghost");
   c.cd = U_button(c, "cd", CX + 192, 8, 84, 30, "CD", null, "on");
   c.title = U_text(c, "title", CX + 12, 48, CW - 24, 56, "", 20, C_TXT, true, "left", true);
   c.artist = U_text(c, "artist", CX + 12, 106, CW - 24, 20, "", 14, C_ACC, false);
   c.track = U_text(c, "track", CX + 12, 132, CW - 24, 18, "", 12, C_DIM, false);
   U_button(c, "prev", CX + 12, 190, 128, 64, "@prev", function () { U_cmd("01100"); }, "plain", 18);
   U_button(c, "next", CX + 148, 190, 128, 64, "@next", function () { U_cmd("01101"); }, "plain", 18);
}, function (c)
{
   U_set(c.title, S.cdTitle != "" ? S.cdTitle : (S.cdTrack != "" ? "Track " + S.cdTrack : "No disc"));
   U_set(c.artist, S.cdArtist);
   U_set(c.track, (S.cdTrack != "" ? "Track " + S.cdTrack + (S.cdCount != "" ? " of " + S.cdCount : "") + "   " : "") + S.cdTime);
});

// ---------------------------------------------------------------------------
// SOUND (native 20). The native page has sub-pages: tone (EQ) is opened with
// 03501, balance with 03502 then 03536; 03500 goes back one level.
// ---------------------------------------------------------------------------
var SND = {eq: ["", "", "", "", "", "", ""], fad: "", bal: "", tab: "TONE"};
var SND_BANDS = ["63", "125", "250", "500", "1k", "4k", "12k"];

E_listen("fav_com_StsUpdSud", function (a)
{
   for (var i = 0; i < 7; i++) SND.eq[i] = U_trim(a[48 + i]);
   SND.fad = U_trim(a[58]);
   SND.bal = U_trim(a[59]);
});

function SND_tab(tab)
{
   if (SND.tab == tab) return;
   if (tab == "TONE") Q_run([["03500", 0], ["03500", 600], ["03501", 600]]);
   else Q_run([["03500", 0], ["03502", 600], ["03536", 600]]);
   SND.tab = tab;
   R_show("SOUND");
}

R_add("SOUND", "MORE", function (c)
{
   if (getTimer() - S.modeAt < 1500 && SND.opened != S.modeAt)
   {
      SND.opened = S.modeAt;          // just arrived from 00100: open the tone page
      SND.tab = "TONE";
      Q_run([["03501", 700]]);
   }
   U_button(c, "tone", CX + 12, 8, 84, 30, "TONE", function () { SND_tab("TONE"); }, SND.tab == "TONE" ? "on" : "ghost");
   U_button(c, "bal", CX + 102, 8, 84, 30, "BALANCE", function () { SND_tab("BAL"); }, SND.tab == "BAL" ? "on" : "ghost");
   U_button(c, "back", CX + 192, 8, 84, 30, "DONE", function () { U_cmd("03500"); U_cmd("03500"); U_cmd("03500"); R_show("MORE"); }, "ghost");
   c.v = [];
   if (SND.tab == "TONE")
   {
      for (var i = 0; i < 7; i++)
      {
         var x = CX + 10 + i * 40;
         var up = U_button(c, "u" + i, x, 48, 36, 52, "+", null, "plain", 16);
         var dn = U_button(c, "d" + i, x, 168, 36, 52, "\u2212", null, "plain", 16);
         up.bid = U_bid(3511 + i * 2);
         dn.bid = U_bid(3512 + i * 2);
         up.action = dn.action = function () { U_cmd(this.bid); };
         c.v.push(U_text(c, "v" + i, x, 112, 36, 22, "", 14, C_ACC, true, "center"));
         U_text(c, "l" + i, x, 134, 36, 16, SND_BANDS[i], 9, C_DIM, false, "center");
      }
      U_button(c, "flat", CX + 100, 228, 88, 36, "FLAT", function () { U_cmd("03530"); }, "ghost");
   }
   else
   {
      U_button(c, "f", CX + 104, 48, 80, 48, "FRONT", function () { U_cmd("03537"); });
      U_button(c, "r", CX + 104, 200, 80, 48, "REAR", function () { U_cmd("03538"); });
      U_button(c, "l", CX + 12, 124, 80, 48, "LEFT", function () { U_cmd("03540"); });
      U_button(c, "rr", CX + 196, 124, 80, 48, "RIGHT", function () { U_cmd("03539"); });
      U_button(c, "c", CX + 104, 124, 80, 48, "CENTRE", function () { U_cmd("03541"); }, "accent");
      c.fad = U_text(c, "fad", CX + 12, 100, CW - 24, 18, "", 11, C_DIM, false, "center");
      c.bal = U_text(c, "bal", CX + 12, 176, CW - 24, 18, "", 11, C_DIM, false, "center");
   }
}, function (c)
{
   if (SND.tab == "TONE")
   {
      for (var i = 0; i < 7; i++) U_set(c.v[i], SND.eq[i]);
   }
   else
   {
      U_set(c.fad, "fader " + SND.fad);
      U_set(c.bal, "balance " + SND.bal);
   }
});
