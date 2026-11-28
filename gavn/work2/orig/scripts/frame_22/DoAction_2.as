function fc_btn_IpdTrkUpPressHdlr()
{
   MFExt.command(BID_IPD_TRACKUP);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Av_Mult_Mc.btn_ipodTrkUp_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Av_Mult_Mc.btn_ipodTrkUp_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_IpdTrkUpReleaseHdlr",null);
   _root.tsw_inp = _root.Av_Mult_Mc.btn_ipodTrkUp_mc;
}
function fc_btn_IpdTrkUpReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Av_Mult_Mc.btn_ipodTrkUp_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_IpdUpdSts();
}
function fc_btn_IpdTrkDnPressHdlr()
{
   MFExt.command(BID_IPD_TRACKDN);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Av_Mult_Mc.btn_ipodTrkDn_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Av_Mult_Mc.btn_ipodTrkDn_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_IpdTrkDnReleaseHdlr",null);
   _root.tsw_inp = _root.Av_Mult_Mc.btn_ipodTrkDn_mc;
}
function fc_btn_IpdTrkDnReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Av_Mult_Mc.btn_ipodTrkDn_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_IpdUpdSts();
}
function fc_btn_IpdShlSngPressHdlr()
{
   MFExt.command(BID_IPD_SHFSNG);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Av_Mult_Mc.btn_shufflesongs_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Av_Mult_Mc.btn_shufflesongs_mc.gotoAndStop(_global.nBtnPress);
   _root.Av_Mult_Mc.btn_shufflesongs_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_IpdShlSngReleaseHdlr",null);
   _root.tsw_inp = _root.Av_Mult_Mc.btn_shufflesongs_mc;
}
function fc_btn_IpdShlSngReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Av_Mult_Mc.btn_shufflesongs_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_IpdUpdSts();
}
function fc_btn_IpdLstUpPressHdlr()
{
   MFExt.command(BID_IPD_LSTUP);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.iPod_All_Mc.tab_music_mc.tBtn_ListUp_mc.tdn == ON)
   {
      return undefined;
   }
   _root.iPod_All_Mc.tab_music_mc.tBtn_ListUp_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_IpdLstUpReleaseHdlr",null);
   _root.tsw_inp = _root.iPod_All_Mc.tab_music_mc.tBtn_ListUp_mc;
}
function fc_btn_IpdLstUpReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.iPod_All_Mc.tab_music_mc.tBtn_ListUp_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_IpdUpdSts();
}
function fc_btn_IpdLstDnPressHdlr()
{
   MFExt.command(BID_IPD_LSTDN);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.iPod_All_Mc.tab_music_mc.tBtn_ListDown_mc.tdn == ON)
   {
      return undefined;
   }
   _root.iPod_All_Mc.tab_music_mc.tBtn_ListDown_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_IpdLstDnReleaseHdlr",null);
   _root.tsw_inp = _root.iPod_All_Mc.tab_music_mc.tBtn_ListDown_mc;
}
function fc_btn_IpdLstDnReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.iPod_All_Mc.tab_music_mc.tBtn_ListDown_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_IpdUpdSts();
}
function fc_btn_IpdAlhUpPressHdlr()
{
   MFExt.command(BID_IPD_SRHUP);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.iPod_All_Mc.tab_music_mc.tBtn_SearchUp_mc.tdn == ON)
   {
      return undefined;
   }
   _root.iPod_All_Mc.tab_music_mc.tBtn_SearchUp_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_IpdAlhUpReleaseHdlr",null);
   _root.tsw_inp = _root.iPod_All_Mc.tab_music_mc.tBtn_SearchUp_mc;
}
function fc_btn_IpdAlhUpReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.iPod_All_Mc.tab_music_mc.tBtn_SearchUp_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_IpdUpdSts();
}
function fc_btn_IpdAlhDnPressHdlr()
{
   MFExt.command(BID_IPD_SRHDN);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.iPod_All_Mc.tab_music_mc.tBtn_SearchDown_mc.tdn == ON)
   {
      return undefined;
   }
   _root.iPod_All_Mc.tab_music_mc.tBtn_SearchDown_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_IpdAlhDnReleaseHdlr",null);
   _root.tsw_inp = _root.iPod_All_Mc.tab_music_mc.tBtn_SearchDown_mc;
}
function fc_btn_IpdAlhDnReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.iPod_All_Mc.tab_music_mc.tBtn_SearchDown_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_IpdUpdSts();
}
function fc_btn_IpdLst1PressHdlr()
{
   MFExt.command(BID_IPD_SEL1);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.iPod_All_Mc.tab_music_mc.tBtn_List1_mc.tdn == ON)
   {
      return undefined;
   }
   _root.iPod_All_Mc.tab_music_mc.tBtn_List1_mc.gotoAndStop(_global.nBtnPress);
   _root.iPod_All_Mc.tab_music_mc.tBtn_List1_mc.list_txt.textColor = N_TXTCOLOR_BLACK;
   _root.iPod_All_Mc.tab_music_mc.tBtn_List1_mc.num_txt.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_IpdLst1ReleaseHdlr",null);
   _root.tsw_inp = _root.iPod_All_Mc.tab_music_mc.tBtn_List1_mc;
}
function fc_btn_IpdLst1ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.iPod_All_Mc.tab_music_mc.tBtn_List1_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_IpdUpdSts();
}
function fc_btn_IpdLst2PressHdlr()
{
   MFExt.command(BID_IPD_SEL2);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.iPod_All_Mc.tab_music_mc.tBtn_List2_mc.tdn == ON)
   {
      return undefined;
   }
   _root.iPod_All_Mc.tab_music_mc.tBtn_List2_mc.gotoAndStop(_global.nBtnPress);
   _root.iPod_All_Mc.tab_music_mc.tBtn_List2_mc.list_txt.textColor = N_TXTCOLOR_BLACK;
   _root.iPod_All_Mc.tab_music_mc.tBtn_List2_mc.num_txt.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_IpdLst2ReleaseHdlr",null);
   _root.tsw_inp = _root.iPod_All_Mc.tab_music_mc.tBtn_List2_mc;
}
function fc_btn_IpdLst2ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.iPod_All_Mc.tab_music_mc.tBtn_List2_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_IpdUpdSts();
}
function fc_btn_IpdLst3PressHdlr()
{
   MFExt.command(BID_IPD_SEL3);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.iPod_All_Mc.tab_music_mc.tBtn_List3_mc.tdn == ON)
   {
      return undefined;
   }
   _root.iPod_All_Mc.tab_music_mc.tBtn_List3_mc.gotoAndStop(_global.nBtnPress);
   _root.iPod_All_Mc.tab_music_mc.tBtn_List3_mc.list_txt.textColor = N_TXTCOLOR_BLACK;
   _root.iPod_All_Mc.tab_music_mc.tBtn_List3_mc.num_txt.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_IpdLst3ReleaseHdlr",null);
   _root.tsw_inp = _root.iPod_All_Mc.tab_music_mc.tBtn_List3_mc;
}
function fc_btn_IpdLst3ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.iPod_All_Mc.tab_music_mc.tBtn_List3_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_IpdUpdSts();
}
function fc_btn_IpdLst4PressHdlr()
{
   MFExt.command(BID_IPD_SEL4);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.iPod_All_Mc.tab_music_mc.tBtn_List4_mc.tdn == ON)
   {
      return undefined;
   }
   _root.iPod_All_Mc.tab_music_mc.tBtn_List4_mc.gotoAndStop(_global.nBtnPress);
   _root.iPod_All_Mc.tab_music_mc.tBtn_List4_mc.list_txt.textColor = N_TXTCOLOR_BLACK;
   _root.iPod_All_Mc.tab_music_mc.tBtn_List4_mc.num_txt.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_IpdLst4ReleaseHdlr",null);
   _root.tsw_inp = _root.iPod_All_Mc.tab_music_mc.tBtn_List4_mc;
}
function fc_btn_IpdLst4ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.iPod_All_Mc.tab_music_mc.tBtn_List4_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_IpdUpdSts();
}
function fc_btn_IpdLst5PressHdlr()
{
   MFExt.command(BID_IPD_SEL5);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.iPod_All_Mc.tab_music_mc.tBtn_List5_mc.tdn == ON)
   {
      return undefined;
   }
   _root.iPod_All_Mc.tab_music_mc.tBtn_List5_mc.gotoAndStop(_global.nBtnPress);
   _root.iPod_All_Mc.tab_music_mc.tBtn_List5_mc.list_txt.textColor = N_TXTCOLOR_BLACK;
   _root.iPod_All_Mc.tab_music_mc.tBtn_List5_mc.num_txt.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_IpdLst5ReleaseHdlr",null);
   _root.tsw_inp = _root.iPod_All_Mc.tab_music_mc.tBtn_List5_mc;
}
function fc_btn_IpdLst5ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.iPod_All_Mc.tab_music_mc.tBtn_List5_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_IpdUpdSts();
}
function fc_btn_IpdLst6PressHdlr()
{
   MFExt.command(BID_IPD_SEL6);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.iPod_All_Mc.tab_music_mc.tBtn_List6_mc.tdn == ON)
   {
      return undefined;
   }
   _root.iPod_All_Mc.tab_music_mc.tBtn_List6_mc.gotoAndStop(_global.nBtnPress);
   _root.iPod_All_Mc.tab_music_mc.tBtn_List6_mc.list_txt.textColor = N_TXTCOLOR_BLACK;
   _root.iPod_All_Mc.tab_music_mc.tBtn_List6_mc.num_txt.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_IpdLst6ReleaseHdlr",null);
   _root.tsw_inp = _root.iPod_All_Mc.tab_music_mc.tBtn_List6_mc;
}
function fc_btn_IpdLst6ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.iPod_All_Mc.tab_music_mc.tBtn_List6_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_IpdUpdSts();
}
function fc_btn_IpdTabPlyPressHdlr()
{
   MFExt.command(BID_IPD_PLAYLISTS);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.iPod_All_Mc.tab_btn_mc.tBtn_playList_mc.tdn == ON)
   {
      return undefined;
   }
   _root.iPod_All_Mc.tab_btn_mc.tBtn_playList_mc.gotoAndStop(_global.nBtnPress);
   _root.iPod_All_Mc.tab_btn_mc.tBtn_playList_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.iPod_All_Mc.tab_btn_mc.tBtn_playList_mc.btn_text1.textColor = N_TXTCOLOR_BLACK;
   _root.iPod_All_Mc.tab_btn_mc.tBtn_playList_mc.btn_text2.textColor = N_TXTCOLOR_BLACK;
   switch(Number(bf_sts_com.STUP_COM_DSPLNG))
   {
      case M_SET_LNG_DUT:
         _root.iPod_All_Mc.tab_btn_mc.tBtn_playList_mc.mullan_mc.gotoAndStop(2);
         break;
      case M_SET_LNG_SLO:
         _root.iPod_All_Mc.tab_btn_mc.tBtn_playList_mc.mullan_mc.gotoAndStop(3);
         break;
      default:
         _root.iPod_All_Mc.tab_btn_mc.tBtn_playList_mc.mullan_mc.gotoAndStop(1);
   }
   _root.startBtnInterval(this,"fc_btn_IpdTabPlyReleaseHdlr",null);
   _root.tsw_inp = _root.iPod_All_Mc.tab_btn_mc.tBtn_playList_mc;
}
function fc_btn_IpdTabPlyReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.iPod_All_Mc.tab_btn_mc.tBtn_playList_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_IpdUpdSts();
}
function fc_btn_IpdTabAbmPressHdlr()
{
   MFExt.command(BID_IPD_ALBUMS);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.iPod_All_Mc.tab_btn_mc.tBtn_album_mc.tdn == ON)
   {
      return undefined;
   }
   _root.iPod_All_Mc.tab_btn_mc.tBtn_album_mc.gotoAndStop(_global.nBtnPress);
   _root.iPod_All_Mc.tab_btn_mc.tBtn_album_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.iPod_All_Mc.tab_btn_mc.tBtn_album_mc.btn_text1.textColor = N_TXTCOLOR_BLACK;
   _root.iPod_All_Mc.tab_btn_mc.tBtn_album_mc.btn_text2.textColor = N_TXTCOLOR_BLACK;
   switch(Number(bf_sts_com.STUP_COM_DSPLNG))
   {
      case M_SET_LNG_ESP_NA:
         _root.iPod_All_Mc.tab_btn_mc.tBtn_album_mc.mullan_mc.gotoAndStop(3);
         break;
      case M_SET_LNG_ESP_EU:
         _root.iPod_All_Mc.tab_btn_mc.tBtn_album_mc.mullan_mc.gotoAndStop(5);
         break;
      case M_SET_LNG_RUS:
         _root.iPod_All_Mc.tab_btn_mc.tBtn_album_mc.mullan_mc.gotoAndStop(4);
         break;
      case M_SET_LNG_HUN:
         _root.iPod_All_Mc.tab_btn_mc.tBtn_album_mc.mullan_mc.gotoAndStop(2);
         break;
      default:
         _root.iPod_All_Mc.tab_btn_mc.tBtn_album_mc.mullan_mc.gotoAndStop(1);
   }
   _root.startBtnInterval(this,"fc_btn_IpdTabAbmReleaseHdlr",null);
   _root.tsw_inp = _root.iPod_All_Mc.tab_btn_mc.tBtn_album_mc;
}
function fc_btn_IpdTabAbmReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.iPod_All_Mc.tab_btn_mc.tBtn_album_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_IpdUpdSts();
}
function fc_btn_IpdTabArtPressHdlr()
{
   MFExt.command(BID_IPD_ARTISTS);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.iPod_All_Mc.tab_btn_mc.tBtn_artist_mc.tdn == ON)
   {
      return undefined;
   }
   _root.iPod_All_Mc.tab_btn_mc.tBtn_artist_mc.gotoAndStop(_global.nBtnPress);
   _root.iPod_All_Mc.tab_btn_mc.tBtn_artist_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.iPod_All_Mc.tab_btn_mc.tBtn_artist_mc.btn_text1.textColor = N_TXTCOLOR_BLACK;
   _root.iPod_All_Mc.tab_btn_mc.tBtn_artist_mc.btn_text2.textColor = N_TXTCOLOR_BLACK;
   var _loc0_;
   if((_loc0_ = Number(bf_sts_com.STUP_COM_DSPLNG)) !== M_SET_LNG_RUS)
   {
      _root.iPod_All_Mc.tab_btn_mc.tBtn_artist_mc.mullan_mc.gotoAndStop(1);
   }
   else
   {
      _root.iPod_All_Mc.tab_btn_mc.tBtn_artist_mc.mullan_mc.gotoAndStop(2);
   }
   _root.startBtnInterval(this,"fc_btn_IpdTabArtReleaseHdlr",null);
   _root.tsw_inp = _root.iPod_All_Mc.tab_btn_mc.tBtn_artist_mc;
}
function fc_btn_IpdTabArtReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.iPod_All_Mc.tab_btn_mc.tBtn_artist_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_IpdUpdSts();
}
function fc_btn_IpdTabSngPressHdlr()
{
   MFExt.command(BID_IPD_GENRES);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.iPod_All_Mc.tab_btn_mc.tBtn_genre_mc.tdn == ON)
   {
      return undefined;
   }
   _root.iPod_All_Mc.tab_btn_mc.tBtn_genre_mc.gotoAndStop(_global.nBtnPress);
   _root.iPod_All_Mc.tab_btn_mc.tBtn_genre_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.iPod_All_Mc.tab_btn_mc.tBtn_genre_mc.btn_text1.textColor = N_TXTCOLOR_BLACK;
   _root.iPod_All_Mc.tab_btn_mc.tBtn_genre_mc.btn_text2.textColor = N_TXTCOLOR_BLACK;
   switch(Number(bf_sts_com.STUP_COM_DSPLNG))
   {
      case M_SET_LNG_ESP_NA:
         _root.iPod_All_Mc.tab_btn_mc.tBtn_genre_mc.mullan_mc.gotoAndStop(3);
         break;
      case M_SET_LNG_ESP_EU:
         _root.iPod_All_Mc.tab_btn_mc.tBtn_genre_mc.mullan_mc.gotoAndStop(2);
         break;
      default:
         _root.iPod_All_Mc.tab_btn_mc.tBtn_genre_mc.mullan_mc.gotoAndStop(1);
   }
   _root.startBtnInterval(this,"fc_btn_IpdTabSngReleaseHdlr",null);
   _root.tsw_inp = _root.iPod_All_Mc.tab_btn_mc.tBtn_genre_mc;
}
function fc_btn_IpdTabSngReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.iPod_All_Mc.tab_btn_mc.tBtn_genre_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_IpdUpdSts();
}
function fc_btn_IpdTabOthPressHdlr()
{
   MFExt.command(BID_IPD_OTHERS);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.iPod_All_Mc.tab_btn_mc.tBtn_other_mc.tdn == ON)
   {
      return undefined;
   }
   _root.iPod_All_Mc.tab_btn_mc.tBtn_other_mc.gotoAndStop(_global.nBtnPress);
   _root.iPod_All_Mc.tab_btn_mc.tBtn_other_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.iPod_All_Mc.tab_btn_mc.tBtn_other_mc.btn_text1.textColor = N_TXTCOLOR_BLACK;
   _root.iPod_All_Mc.tab_btn_mc.tBtn_other_mc.btn_text2.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_IpdTabOthReleaseHdlr",null);
   _root.tsw_inp = _root.iPod_All_Mc.tab_btn_mc.tBtn_other_mc;
}
function fc_btn_IpdTabOthReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.iPod_All_Mc.tab_btn_mc.tBtn_other_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_IpdUpdSts();
}
function fc_btn_IpdSrhPressHdlr()
{
   MFExt.command(BID_IPD_SELECT);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.iPod_All_Mc.btn_sel_mc.tdn == ON)
   {
      return undefined;
   }
   _root.iPod_All_Mc.btn_sel_mc.gotoAndStop(_global.nBtnPress);
   _root.iPod_All_Mc.btn_sel_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   if(Number(bf_sts_com.STUP_COM_DSPLNG) == M_SET_LNG_POL)
   {
      _root.iPod_All_Mc.btn_sel_mc.mullan_mc.gotoAndStop(2);
   }
   else
   {
      _root.iPod_All_Mc.btn_sel_mc.mullan_mc.gotoAndStop(1);
   }
   _root.startBtnInterval(this,"fc_btn_IpdSrhReleaseHdlr",null);
   _root.tsw_inp = _root.iPod_All_Mc.btn_sel_mc;
}
function fc_btn_IpdSrhReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.iPod_All_Mc.btn_sel_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_IpdUpdSts();
}
function fc_btn_IpdVdoPressHdlr()
{
   MFExt.command(BID_IPD_VIDEO);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.iPod_All_Mc.btn_video_mc.tdn == ON)
   {
      return undefined;
   }
   _root.iPod_All_Mc.btn_video_mc.gotoAndStop(_global.nBtnPress);
   _root.iPod_All_Mc.btn_video_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_IpdVdoReleaseHdlr",null);
   _root.tsw_inp = _root.iPod_All_Mc.btn_video_mc;
}
function fc_btn_IpdVdoReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.iPod_All_Mc.btn_video_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_IpdUpdSts();
}
function fc_btn_IpdSetPressHdlr()
{
   MFExt.command(BID_IPD_PREFERENCE);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.iPod_All_Mc.btn_prefence_mc.tdn == ON)
   {
      return undefined;
   }
   _root.iPod_All_Mc.btn_prefence_mc.gotoAndStop(_global.nBtnPress);
   _root.iPod_All_Mc.btn_prefence_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_IpdSetReleaseHdlr",null);
   _root.tsw_inp = _root.iPod_All_Mc.btn_prefence_mc;
}
function fc_btn_IpdSetReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.iPod_All_Mc.btn_prefence_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_IpdUpdSts();
}
function fc_btn_IpdAbmScrPressHdlr()
{
   if(Number(bf_sts_Ipd.STUP_IPD_BTN_ABMSCR) < DRW_STRATR_LNML)
   {
      MFExt.command(BID_IPD_ALBUMR);
   }
   else
   {
      MFExt.command(BID_IPD_ALBUML);
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.iPod_All_Mc.btn_tab1_mc.tdn == ON)
   {
      return undefined;
   }
   if(Number(bf_sts_Ipd.STUP_IPD_BTN_ABMSCR) < DRW_STRATR_LNML)
   {
      _root.iPod_All_Mc.btn_tab1_mc.gotoAndStop(3);
   }
   else
   {
      _root.iPod_All_Mc.btn_tab1_mc.gotoAndStop(7);
   }
   _root.startBtnInterval(this,"fc_btn_IpdAbmScrReleaseHdlr",null);
   _root.tsw_inp = _root.iPod_All_Mc.btn_tab1_mc;
}
function fc_btn_IpdAbmScrReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.iPod_All_Mc.btn_tab1_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_IpdUpdSts();
}
function fc_btn_IpdSngScrPressHdlr()
{
   if(Number(bf_sts_Ipd.STUP_IPD_BTN_SNGSCR) < DRW_STRATR_LNML)
   {
      MFExt.command(BID_IPD_SONGR);
   }
   else
   {
      MFExt.command(BID_IPD_SONGL);
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.iPod_All_Mc.btn_tab2_mc.tdn == ON)
   {
      return undefined;
   }
   if(Number(bf_sts_Ipd.STUP_IPD_BTN_SNGSCR) < DRW_STRATR_LNML)
   {
      _root.iPod_All_Mc.btn_tab2_mc.gotoAndStop(3);
   }
   else
   {
      _root.iPod_All_Mc.btn_tab2_mc.gotoAndStop(7);
   }
   _root.startBtnInterval(this,"fc_btn_IpdSngScrReleaseHdlr",null);
   _root.tsw_inp = _root.iPod_All_Mc.btn_tab2_mc;
}
function fc_btn_IpdSngScrReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.iPod_All_Mc.btn_tab2_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_IpdUpdSts();
}
function fc_btn_IpdArtScrPressHdlr()
{
   if(Number(bf_sts_Ipd.STUP_IPD_BTN_ARTSCR) < DRW_STRATR_LNML)
   {
      MFExt.command(BID_IPD_ARTISTR);
   }
   else
   {
      MFExt.command(BID_IPD_ARTISTL);
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.iPod_All_Mc.btn_tab3_mc.tdn == ON)
   {
      return undefined;
   }
   if(Number(bf_sts_Ipd.STUP_IPD_BTN_ARTSCR) < DRW_STRATR_LNML)
   {
      _root.iPod_All_Mc.btn_tab3_mc.gotoAndStop(3);
   }
   else
   {
      _root.iPod_All_Mc.btn_tab3_mc.gotoAndStop(7);
   }
   _root.startBtnInterval(this,"fc_btn_IpdArtScrReleaseHdlr",null);
   _root.tsw_inp = _root.iPod_All_Mc.btn_tab3_mc;
}
function fc_btn_IpdArtScrReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.iPod_All_Mc.btn_tab3_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_IpdUpdSts();
}
function fc_btn_IpdBckPressHdlr()
{
   MFExt.command(BID_IPD_BACK);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.iPod_All_Mc.bck_btn_mc.tdn == ON)
   {
      return undefined;
   }
   _root.iPod_All_Mc.bck_btn_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_IpdBckReleaseHdlr",null);
   _root.tsw_inp = _root.iPod_All_Mc.bck_btn_mc;
}
function fc_btn_IpdBckReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.iPod_All_Mc.bck_btn_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_IpdUpdSts();
}
function fc_btn_IpdSbrPressHdlr()
{
   MFExt.command(BID_IPD_SRCBAR);
}
