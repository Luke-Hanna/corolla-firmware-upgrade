function fc_btn_IpvPlyPressHdlr()
{
   if(Number(bf_sts_Ipv.STUP_IPV_BTN_PLAY) < _root.DRW_BTNATR_NML1)
   {
      MFExt.command(BID_IPD_PLAY);
   }
   else
   {
      MFExt.command(BID_IPD_PAUSE);
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Av_Mult_Mc.btn_play_mc.tdn == ON)
   {
      return undefined;
   }
   if(Number(bf_sts_Ipv.STUP_IPV_BTN_PLAY) < _root.DRW_BTNATR_NML1)
   {
      _root.Av_Mult_Mc.btn_play_mc.gotoAndStop(_global.nBtnPress);
   }
   else
   {
      _root.Av_Mult_Mc.btn_play_mc.gotoAndStop(_global.nBtnPress + 4);
   }
   _root.startBtnInterval(this,"fc_btn_IpvPlyReleaseHdlr",null);
   _root.tsw_inp = _root.Av_Mult_Mc.btn_play_mc;
}
function fc_btn_IpvPlyReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Av_Mult_Mc.btn_play_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_IpvUpdSts();
}
function fc_btn_IpvTrkUpPressHdlr()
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
   _root.startBtnInterval(this,"fc_btn_IpvTrkUpReleaseHdlr",null);
   _root.tsw_inp = _root.Av_Mult_Mc.btn_ipodTrkUp_mc;
}
function fc_btn_IpvTrkUpReleaseHdlr()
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
   fc_com_IpvUpdSts();
}
function fc_btn_IpvTrkDnPressHdlr()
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
   _root.startBtnInterval(this,"fc_btn_IpvTrkDnReleaseHdlr",null);
   _root.tsw_inp = _root.Av_Mult_Mc.btn_ipodTrkDn_mc;
}
function fc_btn_IpvTrkDnReleaseHdlr()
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
   fc_com_IpvUpdSts();
}
function fc_btn_IpvLstUpPressHdlr()
{
   MFExt.command(BID_IPD_LSTUP);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Ipv_All_Mc.tab_video_mc.tBtn_ListUp_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Ipv_All_Mc.tab_video_mc.tBtn_ListUp_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_IpvLstUpReleaseHdlr",null);
   _root.tsw_inp = _root.Ipv_All_Mc.tab_video_mc.tBtn_ListUp_mc;
}
function fc_btn_IpvLstUpReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Ipv_All_Mc.tab_vidoec_mc.tBtn_ListUp_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_IpvUpdSts();
}
function fc_btn_IpvLstDnPressHdlr()
{
   MFExt.command(BID_IPD_LSTDN);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Ipv_All_Mc.tab_video_mc.tBtn_ListDown_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Ipv_All_Mc.tab_video_mc.tBtn_ListDown_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_IpvLstDnReleaseHdlr",null);
   _root.tsw_inp = _root.Ipv_All_Mc.tab_video_mc.tBtn_ListDown_mc;
}
function fc_btn_IpvLstDnReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Ipv_All_Mc.tab_video_mc.tBtn_ListDown_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_IpvUpdSts();
}
function fc_btn_IpvAlhUpPressHdlr()
{
   MFExt.command(BID_IPD_SRHUP);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Ipv_All_Mc.tab_video_mc.tBtn_SearchUp_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Ipv_All_Mc.tab_video_mc.tBtn_SearchUp_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_IpvAlhUpReleaseHdlr",null);
   _root.tsw_inp = _root.Ipv_All_Mc.tab_video_mc.tBtn_SearchUp_mc;
}
function fc_btn_IpvAlhUpReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Ipv_All_Mc.tab_video_mc.tBtn_SearchUp_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_IpvUpdSts();
}
function fc_btn_IpvAlhDnPressHdlr()
{
   MFExt.command(BID_IPD_SRHDN);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Ipv_All_Mc.tab_video_mc.tBtn_SearchDown_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Ipv_All_Mc.tab_video_mc.tBtn_SearchDown_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_IpvAlhDnReleaseHdlr",null);
   _root.tsw_inp = _root.Ipv_All_Mc.tab_video_mc.tBtn_SearchDown_mc;
}
function fc_btn_IpvAlhDnReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Ipv_All_Mc.tab_video_mc.tBtn_SearchDown_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_IpvUpdSts();
}
function fc_btn_IpvLst1PressHdlr()
{
   MFExt.command(BID_IPD_SEL1);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Ipv_All_Mc.tab_video_mc.tBtn_List1_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Ipv_All_Mc.tab_video_mc.tBtn_List1_mc.gotoAndStop(_global.nBtnPress);
   _root.Ipv_All_Mc.tab_video_mc.tBtn_List1_mc.list_txt.textColor = N_TXTCOLOR_BLACK;
   _root.Ipv_All_Mc.tab_video_mc.tBtn_List1_mc.num_txt.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_IpvLst1ReleaseHdlr",null);
   _root.tsw_inp = _root.Ipv_All_Mc.tab_video_mc.tBtn_List1_mc;
}
function fc_btn_IpvLst1ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Ipv_All_Mc.tab_video_mc.tBtn_List1_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_IpvUpdSts();
}
function fc_btn_IpvLst2PressHdlr()
{
   MFExt.command(BID_IPD_SEL2);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Ipv_All_Mc.tab_video_mc.tBtn_List2_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Ipv_All_Mc.tab_video_mc.tBtn_List2_mc.gotoAndStop(_global.nBtnPress);
   _root.Ipv_All_Mc.tab_video_mc.tBtn_List2_mc.list_txt.textColor = N_TXTCOLOR_BLACK;
   _root.Ipv_All_Mc.tab_video_mc.tBtn_List2_mc.num_txt.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_IpvLst2ReleaseHdlr",null);
   _root.tsw_inp = _root.Ipv_All_Mc.tab_video_mc.tBtn_List2_mc;
}
function fc_btn_IpvLst2ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Ipv_All_Mc.tab_video_mc.tBtn_List2_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_IpvUpdSts();
}
function fc_btn_IpvLst3PressHdlr()
{
   MFExt.command(BID_IPD_SEL3);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Ipv_All_Mc.tab_video_mc.tBtn_List3_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Ipv_All_Mc.tab_video_mc.tBtn_List3_mc.gotoAndStop(_global.nBtnPress);
   _root.Ipv_All_Mc.tab_video_mc.tBtn_List3_mc.list_txt.textColor = N_TXTCOLOR_BLACK;
   _root.Ipv_All_Mc.tab_video_mc.tBtn_List3_mc.num_txt.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_IpvLst3ReleaseHdlr",null);
   _root.tsw_inp = _root.Ipv_All_Mc.tab_video_mc.tBtn_List3_mc;
}
function fc_btn_IpvLst3ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Ipv_All_Mc.tab_video_mc.tBtn_List3_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_IpvUpdSts();
}
function fc_btn_IpvLst4PressHdlr()
{
   MFExt.command(BID_IPD_SEL4);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Ipv_All_Mc.tab_video_mc.tBtn_List4_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Ipv_All_Mc.tab_video_mc.tBtn_List4_mc.gotoAndStop(_global.nBtnPress);
   _root.Ipv_All_Mc.tab_video_mc.tBtn_List4_mc.list_txt.textColor = N_TXTCOLOR_BLACK;
   _root.Ipv_All_Mc.tab_video_mc.tBtn_List4_mc.num_txt.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_IpvLst4ReleaseHdlr",null);
   _root.tsw_inp = _root.Ipv_All_Mc.tab_video_mc.tBtn_List4_mc;
}
function fc_btn_IpvLst4ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Ipv_All_Mc.tab_video_mc.tBtn_List4_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_IpvUpdSts();
}
function fc_btn_IpvLst5PressHdlr()
{
   MFExt.command(BID_IPD_SEL5);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Ipv_All_Mc.tab_video_mc.tBtn_List5_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Ipv_All_Mc.tab_video_mc.tBtn_List5_mc.gotoAndStop(_global.nBtnPress);
   _root.Ipv_All_Mc.tab_video_mc.tBtn_List5_mc.list_txt.textColor = N_TXTCOLOR_BLACK;
   _root.Ipv_All_Mc.tab_video_mc.tBtn_List5_mc.num_txt.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_IpvLst5ReleaseHdlr",null);
   _root.tsw_inp = _root.Ipv_All_Mc.tab_video_mc.tBtn_List5_mc;
}
function fc_btn_IpvLst5ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Ipv_All_Mc.tab_video_mc.tBtn_List5_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_IpvUpdSts();
}
function fc_btn_IpvLst6PressHdlr()
{
   MFExt.command(BID_IPD_SEL6);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Ipv_All_Mc.tab_video_mc.tBtn_List6_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Ipv_All_Mc.tab_video_mc.tBtn_List6_mc.gotoAndStop(_global.nBtnPress);
   _root.Ipv_All_Mc.tab_video_mc.tBtn_List6_mc.list_txt.textColor = N_TXTCOLOR_BLACK;
   _root.Ipv_All_Mc.tab_video_mc.tBtn_List6_mc.num_txt.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_IpvLst6ReleaseHdlr",null);
   _root.tsw_inp = _root.Ipv_All_Mc.tab_video_mc.tBtn_List6_mc;
}
function fc_btn_IpvLst6ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Ipv_All_Mc.tab_video_mc.tBtn_List6_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_IpvUpdSts();
}
function fc_btn_IpvTabPlyPressHdlr()
{
   MFExt.command(BID_IPD_PLAYLISTS);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Ipv_All_Mc.tab_btn_mc.tBtn_playList_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Ipv_All_Mc.tab_btn_mc.tBtn_playList_mc.gotoAndStop(_global.nBtnPress);
   _root.Ipv_All_Mc.tab_btn_mc.tBtn_playList_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.Ipv_All_Mc.tab_btn_mc.tBtn_playList_mc.btn_text1.textColor = N_TXTCOLOR_BLACK;
   _root.Ipv_All_Mc.tab_btn_mc.tBtn_playList_mc.btn_text2.textColor = N_TXTCOLOR_BLACK;
   switch(Number(bf_sts_com.STUP_COM_DSPLNG))
   {
      case M_SET_LNG_DUT:
         _root.Ipv_All_Mc.tab_btn_mc.tBtn_playList_mc.mullan_mc.gotoAndStop(2);
         break;
      case M_SET_LNG_SLO:
         _root.Ipv_All_Mc.tab_btn_mc.tBtn_playList_mc.mullan_mc.gotoAndStop(3);
         break;
      default:
         _root.Ipv_All_Mc.tab_btn_mc.tBtn_playList_mc.mullan_mc.gotoAndStop(1);
   }
   _root.startBtnInterval(this,"fc_btn_IpvTabPlyReleaseHdlr",null);
   _root.tsw_inp = _root.Ipv_All_Mc.tab_btn_mc.tBtn_playList_mc;
}
function fc_btn_IpvTabPlyReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Ipv_All_Mc.tab_btn_mc.tBtn_playList_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_IpvUpdSts();
}
function fc_btn_IpvTabPodPressHdlr()
{
   MFExt.command(BID_IPD_ALBUMS);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Ipv_All_Mc.tab_btn_mc.tBtn_podcast_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Ipv_All_Mc.tab_btn_mc.tBtn_podcast_mc.gotoAndStop(_global.nBtnPress);
   _root.Ipv_All_Mc.tab_btn_mc.tBtn_podcast_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.Ipv_All_Mc.tab_btn_mc.tBtn_podcast_mc.btn_text1.textColor = N_TXTCOLOR_BLACK;
   _root.Ipv_All_Mc.tab_btn_mc.tBtn_podcast_mc.btn_text2.textColor = N_TXTCOLOR_BLACK;
   var _loc0_;
   if((_loc0_ = Number(bf_sts_com.STUP_COM_DSPLNG)) !== M_SET_LNG_RUS)
   {
      _root.Ipv_All_Mc.tab_btn_mc.tBtn_podcast_mc.mullan_mc.gotoAndStop(1);
   }
   else
   {
      _root.Ipv_All_Mc.tab_btn_mc.tBtn_podcast_mc.mullan_mc.gotoAndStop(2);
   }
   _root.startBtnInterval(this,"fc_btn_IpvTabPodReleaseHdlr",null);
   _root.tsw_inp = _root.Ipv_All_Mc.tab_btn_mc.tBtn_podcast_mc;
}
function fc_btn_IpvTabPodReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Ipv_All_Mc.tab_btn_mc.tBtn_podcast_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_IpvUpdSts();
}
function fc_btn_IpvTabTvsPressHdlr()
{
   MFExt.command(BID_IPD_ARTISTS);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Ipv_All_Mc.tab_btn_mc.tBtn_tvshow_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Ipv_All_Mc.tab_btn_mc.tBtn_tvshow_mc.gotoAndStop(_global.nBtnPress);
   _root.Ipv_All_Mc.tab_btn_mc.tBtn_tvshow_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.Ipv_All_Mc.tab_btn_mc.tBtn_tvshow_mc.btn_text1.textColor = N_TXTCOLOR_BLACK;
   _root.Ipv_All_Mc.tab_btn_mc.tBtn_tvshow_mc.btn_text2.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_IpvTabTvsReleaseHdlr",null);
   _root.tsw_inp = _root.Ipv_All_Mc.tab_btn_mc.tBtn_tvshow_mc;
}
function fc_btn_IpvTabTvsReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Ipv_All_Mc.tab_btn_mc.tBtn_tvshow_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_IpvUpdSts();
}
function fc_btn_IpvTabMscPressHdlr()
{
   MFExt.command(BID_IPD_GENRES);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Ipv_All_Mc.tab_btn_mc.tBtn_mscvdo_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Ipv_All_Mc.tab_btn_mc.tBtn_mscvdo_mc.gotoAndStop(_global.nBtnPress);
   _root.Ipv_All_Mc.tab_btn_mc.tBtn_mscvdo_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.Ipv_All_Mc.tab_btn_mc.tBtn_mscvdo_mc.btn_text1.textColor = N_TXTCOLOR_BLACK;
   _root.Ipv_All_Mc.tab_btn_mc.tBtn_mscvdo_mc.btn_text2.textColor = N_TXTCOLOR_BLACK;
   var _loc0_;
   if((_loc0_ = Number(bf_sts_com.STUP_COM_DSPLNG)) !== M_SET_LNG_GER)
   {
      _root.Ipv_All_Mc.tab_btn_mc.tBtn_mscvdo_mc.mullan_mc.gotoAndStop(1);
   }
   else
   {
      _root.Ipv_All_Mc.tab_btn_mc.tBtn_mscvdo_mc.mullan_mc.gotoAndStop(2);
   }
   _root.startBtnInterval(this,"fc_btn_IpvTabMscReleaseHdlr",null);
   _root.tsw_inp = _root.Ipv_All_Mc.tab_btn_mc.tBtn_mscvdo_mc;
}
function fc_btn_IpvTabMscReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Ipv_All_Mc.tab_btn_mc.tBtn_mscvdo_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_IpvUpdSts();
}
function fc_btn_IpvTabOthPressHdlr()
{
   MFExt.command(BID_IPD_OTHERS);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Ipv_All_Mc.tab_btn_mc.tBtn_other_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Ipv_All_Mc.tab_btn_mc.tBtn_other_mc.gotoAndStop(_global.nBtnPress);
   _root.Ipv_All_Mc.tab_btn_mc.tBtn_other_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.Ipv_All_Mc.tab_btn_mc.tBtn_other_mc.btn_text1.textColor = N_TXTCOLOR_BLACK;
   _root.Ipv_All_Mc.tab_btn_mc.tBtn_other_mc.btn_text2.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_IpvTabOthReleaseHdlr",null);
   _root.tsw_inp = _root.Ipv_All_Mc.tab_btn_mc.tBtn_other_mc;
}
function fc_btn_IpvTabOthReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Ipv_All_Mc.tab_btn_mc.tBtn_other_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_IpvUpdSts();
}
function fc_btn_IpvSrhPressHdlr()
{
   MFExt.command(BID_IPD_SELECT);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Ipv_All_Mc.btn_sel_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Ipv_All_Mc.btn_sel_mc.gotoAndStop(_global.nBtnPress);
   _root.Ipv_All_Mc.btn_sel_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   if(Number(bf_sts_com.STUP_COM_DSPLNG) == M_SET_LNG_POL)
   {
      _root.Ipv_All_Mc.btn_sel_mc.mullan_mc.gotoAndStop(2);
   }
   else
   {
      _root.Ipv_All_Mc.btn_sel_mc.mullan_mc.gotoAndStop(1);
   }
   _root.startBtnInterval(this,"fc_btn_IpvSrhReleaseHdlr",null);
   _root.tsw_inp = _root.Ipv_All_Mc.btn_sel_mc;
}
function fc_btn_IpvSrhReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Ipv_All_Mc.btn_sel_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_IpvUpdSts();
}
function fc_btn_IpvMscPressHdlr()
{
   MFExt.command(BID_IPD_MUSIC);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Ipv_All_Mc.btn_music_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Ipv_All_Mc.btn_music_mc.gotoAndStop(_global.nBtnPress);
   _root.Ipv_All_Mc.btn_music_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_IpvMscReleaseHdlr",null);
   _root.tsw_inp = _root.Ipv_All_Mc.btn_music_mc;
}
function fc_btn_IpvMscReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Ipv_All_Mc.btn_music_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_IpvUpdSts();
}
function fc_btn_IpvSetPressHdlr()
{
   MFExt.command(BID_IPD_PREFERENCE);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Ipv_All_Mc.btn_prefence_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Ipv_All_Mc.btn_prefence_mc.gotoAndStop(_global.nBtnPress);
   _root.Ipv_All_Mc.btn_prefence_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_IpvSetReleaseHdlr",null);
   _root.tsw_inp = _root.Ipv_All_Mc.btn_prefence_mc;
}
function fc_btn_IpvSetReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Ipv_All_Mc.btn_prefence_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_IpvUpdSts();
}
function fc_btn_IpvBckPressHdlr()
{
   MFExt.command(BID_IPD_BACK);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Ipv_All_Mc.bck_btn_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Ipv_All_Mc.bck_btn_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_IpvBckReleaseHdlr",null);
   _root.tsw_inp = _root.Ipv_All_Mc.bck_btn_mc;
}
function fc_btn_IpvBckReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Ipv_All_Mc.bck_btn_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_IpvUpdSts();
}
function fc_btn_IpvSbrPressHdlr()
{
   MFExt.command(BID_IPD_SRCBAR);
}
function fc_btn_IpvSmlWinPressHdlr()
{
   MFExt.command(BID_IPD_SMLWINDOW);
}
