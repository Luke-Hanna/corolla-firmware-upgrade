function fc_mcp_CdListChgCol(col)
{
   this.btn_cd_list_mc.gotoAndStop(col);
}
function fc_mcp_CdPreChgCol(col)
{
   this.btn_cd_pre_mc.gotoAndStop(col);
}
function fc_mcp_CdpAlbumScrChgCol(col)
{
   this.Cd_Album_Txt_mc.gotoAndStop(col);
}
function fc_mcp_CdpTrackScrChgCol(col)
{
   this.Cd_Track_Txt_mc.gotoAndStop(col);
}
function fc_mcp_CdpArtistScrChgCol(col)
{
   this.Cd_Artist_Txt_mc.gotoAndStop(col);
}
function fc_mcp_CdpPlyAllTimSet(sts, plymin, plysec, allmin, allsec)
{
   var _loc3_;
   if(sts == _root.N_STS_CD_CSTS_PLAY || sts == _root.N_STS_CD_CSTS_FAST)
   {
      _root.Cd_All_Mc.cd_plymin_txt.text = plymin;
      _root.Cd_All_Mc.cd_plysec_txt.text = plysec;
      _root.Cd_All_Mc.cd_allmin_txt.text = allmin;
      _root.Cd_All_Mc.cd_allsec_txt.text = allsec;
      this.cd_plymin.gotoAndStop(2);
      this.cd_plysec.gotoAndStop(2);
      this.cd_allmin.gotoAndStop(2);
      this.cd_allsec.gotoAndStop(2);
      if(Number(allmin) * 60 + Number(allsec) == 0)
      {
         this.cd_timebar.gotoAndStop(1);
         return undefined;
      }
      _loc3_ = (Number(plymin) * 60 + Number(plysec)) / (Number(allmin) * 60 + Number(allsec));
      if(_loc3_ > 1 || _loc3_ < 0)
      {
         this.cd_timebar.gotoAndStop(1);
         return undefined;
      }
      this.cd_timebar.gotoAndStop(2);
      this.cd_timebar._width = _loc3_ * 262;
   }
   else
   {
      this.cd_plymin_txt.text = "";
      this.cd_plysec_txt.text = "";
      this.cd_allmin_txt.text = "";
      this.cd_allsec_txt.text = "";
      this.cd_plymin.gotoAndStop(1);
      this.cd_plysec.gotoAndStop(1);
      this.cd_allmin.gotoAndStop(1);
      this.cd_allsec.gotoAndStop(1);
      this.cd_timebar.gotoAndStop(1);
   }
}
function fc_mcp_CdpSetPlyTtl(plyttl1_str, plyttl2_str, plyttl3_str)
{
   if(plyttl2_str == "0")
   {
      _root.cd_album_scrstr = "";
   }
   else
   {
      _root.cd_album_scrstr = plyttl2_str;
   }
   if(_root.cd_album_scrstr.length <= DISP_MAX_TXTNUM)
   {
      this.Cd_Album_Txt_mc.gotoAndStop(9);
      this.cd_album_txt.text = _root.cd_album_scrstr;
   }
   else if(_root.ins != true)
   {
      this.cd_album_txt.text = _root.cd_album_scrstr.substr(0,DISP_MAX_TXTNUM);
   }
   if(plyttl3_str == "0")
   {
      _root.cd_track_scrstr = "";
   }
   else
   {
      _root.cd_track_scrstr = plyttl3_str;
   }
   if(_root.cd_track_scrstr.length <= DISP_MAX_TXTNUM)
   {
      this.Cd_Track_Txt_mc.gotoAndStop(9);
      this.cd_track_txt.text = _root.cd_track_scrstr;
   }
   else if(_root.ins != true)
   {
      this.cd_track_txt.text = _root.cd_track_scrstr.substr(0,DISP_MAX_TXTNUM);
   }
   if(plyttl1_str == "0")
   {
      _root.cd_artist_scrstr = "";
   }
   else
   {
      _root.cd_artist_scrstr = plyttl1_str;
   }
   if(_root.cd_artist_scrstr.length <= DISP_MAX_TXTNUM)
   {
      this.Cd_Artist_Txt_mc.gotoAndStop(9);
      this.cd_artist_txt.text = _root.cd_artist_scrstr;
   }
   else if(_root.ins != true)
   {
      this.cd_artist_txt.text = _root.cd_artist_scrstr.substr(0,DISP_MAX_TXTNUM);
   }
}
var DISP_MAX_TXTNUM = 13;
stop();
_root.ins = false;
var bf_mcp_CdAllTxt16BL = new TextFormat();
bf_mcp_CdAllTxt16BL.font = "Tahoma";
bf_mcp_CdAllTxt16BL.size = 16;
bf_mcp_CdAllTxt16BL.bold = true;
bf_mcp_CdAllTxt16BL.align = "left";
bf_mcp_CdAllTxt16BL.color = 16777215;
var bf_mcp_CdAllNum14RR = new TextFormat();
bf_mcp_CdAllNum14RR.font = "Tahoma";
bf_mcp_CdAllNum14RR.size = 14;
bf_mcp_CdAllNum14RR.bold = false;
bf_mcp_CdAllNum14RR.align = "right";
bf_mcp_CdAllNum14RR.color = 16777215;
var bf_mcp_CdAllBtn14BC = new TextFormat();
bf_mcp_CdAllBtn14BC.font = "Tahoma";
bf_mcp_CdAllBtn14BC.size = 14;
bf_mcp_CdAllBtn14BC.bold = true;
bf_mcp_CdAllBtn14BC.align = "center";
bf_mcp_CdAllBtn14BC.color = 16777215;
var bf_mcp_CdAllBtn12BC = new TextFormat();
bf_mcp_CdAllBtn12BC.font = "Tahoma";
bf_mcp_CdAllBtn12BC.size = 12;
bf_mcp_CdAllBtn12BC.bold = true;
bf_mcp_CdAllBtn12BC.align = "center";
bf_mcp_CdAllBtn12BC.color = 16777215;
