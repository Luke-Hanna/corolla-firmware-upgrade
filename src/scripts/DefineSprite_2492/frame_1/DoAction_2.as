function fc_mcp_Mp3PlyAllTimSet(sts, plymin, plysec, allmin, allsec)
{
   var _loc3_;
   if(sts != _root.N_STS_CD_CSTS_PLAY && sts != _root.N_STS_CD_CSTS_FAST)
   {
      this.play_min.text = "";
      this.play_sec.text = "";
      this.all_min.text = "";
      this.all_sec.text = "";
      this.play_min_mc.gotoAndStop(1);
      this.play_sec_mc.gotoAndStop(1);
      this.all_min_mc.gotoAndStop(1);
      this.all_sec_mc.gotoAndStop(1);
      this.ind_timebar_mc.gotoAndStop(1);
      return undefined;
   }
   bf_mcp_mp3AllNum14R.align = "right";
   this.play_min.text = plymin;
   this.play_sec.text = plysec;
   this.all_min.text = allmin;
   this.all_sec.text = allsec;
   this.play_min_mc.gotoAndStop(2);
   this.play_sec_mc.gotoAndStop(2);
   this.all_min_mc.gotoAndStop(2);
   this.all_sec_mc.gotoAndStop(2);
   if(Number(allmin) * 60 + Number(allsec) == 0)
   {
      this.ind_timebar_mc.gotoAndStop(1);
      return undefined;
   }
   _loc3_ = (Number(plymin) * 60 + Number(plysec)) / (Number(allmin) * 60 + Number(allsec));
   if(_loc3_ > 1 || _loc3_ < 0)
   {
      this.ind_timebar_mc.gotoAndStop(1);
      return undefined;
   }
   this.ind_timebar_mc.gotoAndStop(2);
   this.ind_timebar_mc._width = _loc3_ * 262;
}
function fc_mcp_Mp3SetPlyTtl(artist_str, album_str, title_str)
{
   if(artist_str == "0")
   {
      _root.Mp3_All_Mc.mp3_artist.text = "";
   }
   else
   {
      _root.Mp3_All_Mc.mp3_artist.text = artist_str;
   }
   if(album_str == "0")
   {
      _root.Mp3_All_Mc.mp3_album.text = "";
   }
   else
   {
      _root.Mp3_All_Mc.mp3_album.text = album_str;
   }
   if(title_str == "0")
   {
      _root.Mp3_All_Mc.mp3_title.text = "";
   }
   else
   {
      _root.Mp3_All_Mc.mp3_title.text = title_str;
   }
}
function fc_mcp_Mp3SelChgCol(col)
{
   this.btn_sel_mc.gotoAndStop(col);
}
function fc_mcp_Mp3SettingChgCol(col)
{
   this.btn_setting_mc.gotoAndStop(col);
}
function fc_mcp_Mp3DttlScrChgCol(col)
{
   this.btn_dttlscr_mc.gotoAndStop(col);
}
function fc_mcp_Mp3TttlScrChgCol(col)
{
   this.btn_tttlscr_mc.gotoAndStop(col);
}
function fc_mcp_Mp3ArtScrChgCol(col)
{
   this.btn_artscr_mc.gotoAndStop(col);
}
var bf_mcp_mp3AllLstTxt = new TextFormat();
bf_mcp_mp3AllLstTxt.font = "Tahoma";
bf_mcp_mp3AllLstTxt.size = 16;
bf_mcp_mp3AllLstTxt.bold = true;
bf_mcp_mp3AllLstTxt.align = "left";
bf_mcp_mp3AllLstTxt.color = 16777215;
var bf_mcp_mp3AllBtn14BC = new TextFormat();
bf_mcp_mp3AllBtn14BC.font = "Tahoma";
bf_mcp_mp3AllBtn14BC.size = 14;
bf_mcp_mp3AllBtn14BC.bold = true;
bf_mcp_mp3AllBtn14BC.align = "center";
bf_mcp_mp3AllBtn14BC.color = 16777215;
var bf_mcp_mp3AllNum14R = new TextFormat();
bf_mcp_mp3AllNum14R.font = "Tahoma";
bf_mcp_mp3AllNum14R.size = 14;
bf_mcp_mp3AllNum14R.bold = false;
bf_mcp_mp3AllNum14R.color = 16777215;
var bf_mcp_mp3AllBtn12BC = new TextFormat();
bf_mcp_mp3AllBtn12BC.font = "Tahoma";
bf_mcp_mp3AllBtn12BC.size = 12;
bf_mcp_mp3AllBtn12BC.bold = true;
bf_mcp_mp3AllBtn12BC.align = "center";
bf_mcp_mp3AllBtn12BC.color = 16777215;
stop();
bf_mcp_mp3AllNum14R.align = "right";
bf_mcp_mp3AllNum14R.align = "right";
bf_mcp_mp3AllNum14R.align = "right";
bf_mcp_mp3AllNum14R.align = "right";
