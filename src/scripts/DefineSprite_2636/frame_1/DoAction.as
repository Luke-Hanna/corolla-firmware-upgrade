function fc_mcp_SelectChgCol(col)
{
   this.btn_sel_mc.gotoAndStop(col);
}
function fc_mcp_VideoChgCol(col)
{
   this.btn_video_mc.gotoAndStop(col);
}
function fc_mcp_MusicChgCol(col)
{
   this.btn_music_mc.gotoAndStop(col);
}
function fc_mcp_PrefenceChgCol(col)
{
   this.btn_prefence_mc.gotoAndStop(col);
}
function fc_mcp_Tab1ChgCol(col)
{
   this.btn_tab1_mc.gotoAndStop(col);
}
function fc_mcp_Tab2ChgCol(col)
{
   this.btn_tab2_mc.gotoAndStop(col);
}
function fc_mcp_Tab3ChgCol(col)
{
   this.btn_tab3_mc.gotoAndStop(col);
}
function fc_mcp_IpdSetPlyTtl(title_str, artist_str, album_str)
{
   _root.iPod_All_Mc.title_text.text = title_str;
   _root.iPod_All_Mc.artist_text.text = artist_str;
   _root.iPod_All_Mc.album_text.text = album_str;
}
function fc_mcp_IpdFilTimSet(hour_str, min_str, sec_str, fHour_str, fMin_str, fSec_str)
{
   var _loc3_;
   this.playHour_text.text = hour_str;
   this.playMin_text.text = min_str;
   this.playSec_text.text = sec_str;
   this.sumHour_text.text = fHour_str;
   this.sumMin_text.text = fMin_str;
   this.sumSec_text.text = fSec_str;
   _loc3_ = _root.fc_com_GetTimeBarInf(Number(fHour_str) * 3600 + Number(fMin_str) * 60 + Number(fSec_str),Number(hour_str) * 3600 + Number(min_str) * 60 + Number(sec_str),262);
   if(_loc3_.siz > 262)
   {
      _loc3_.siz = 262;
   }
   this.timebar_mc._width = _loc3_.siz;
}
function fc_mcp_IpdMusLstChgDsp(totalList_str, listPos_str, listTitle, listSts)
{
   var _loc3_ = 0;
   while(_loc3_ < _root.N_LISTCNT_6)
   {
      switch(Number(listSts[_loc3_]))
      {
         case _root.DRW_BTNATR_NML:
            this.tab_music_mc.ArrayListBtn[_loc3_].mc.list_txt.textColor = _root.N_TXTCOLOR_WHITE;
            this.tab_music_mc.ArrayListBtn[_loc3_].mc.list_txt.text = listTitle[_loc3_];
            break;
         case _root.DRW_BTNATR_SEL:
            this.tab_music_mc.ArrayListBtn[_loc3_].mc.list_txt.textColor = _root.N_TXTCOLOR_BLACK;
            this.tab_music_mc.ArrayListBtn[_loc3_].mc.list_txt.text = listTitle[_loc3_];
            break;
         default:
            this.tab_music_mc.ArrayListBtn[_loc3_].mc.list_txt.text = "";
      }
      _loc3_ = _loc3_ + 1;
   }
}
function fc_mcp_IpdVidLstChgDsp(totalList_str, listPos_str, listTitle, listSts)
{
   var _loc3_ = 0;
   while(_loc3_ < _root.N_LISTCNT_6)
   {
      switch(Number(listSts[_loc3_]))
      {
         case _root.DRW_BTNATR_NML:
            this.tab_video_mc.ArrayListBtn[_loc3_].mc.list_txt.textColor = _root.N_TXTCOLOR_WHITE;
            this.tab_video_mc.ArrayListBtn[_loc3_].mc.list_txt.text = listTitle[_loc3_];
            break;
         case _root.DRW_BTNATR_SEL:
            this.tab_video_mc.ArrayListBtn[_loc3_].mc.list_txt.textColor = _root.N_TXTCOLOR_BLACK;
            this.tab_video_mc.ArrayListBtn[_loc3_].mc.list_txt.text = listTitle[_loc3_];
            break;
         default:
            this.tab_video_mc.ArrayListBtn[_loc3_].mc.list_txt.text = "";
      }
      _loc3_ = _loc3_ + 1;
   }
}
function fc_mcp_IpodBackChgCol(col)
{
   this.bck_btn_mc.gotoAndStop(col);
}
function fc_mcp_IpodVideoBckChgCol(col)
{
   this.btn_back_mc.gotoAndStop(col);
}
var text16BLFnt = new TextFormat();
text16BLFnt.bold = true;
text16BLFnt.font = "Tahoma";
text16BLFnt.size = 16;
text16BLFnt.align = "Left";
var text14RLFnt = new TextFormat();
text14RLFnt.bold = false;
text14RLFnt.font = "Tahoma";
text14RLFnt.color = 16777215;
text14RLFnt.size = 14;
text14RLFnt.align = "left";
stop();
