function fc_btn_BtaPausePressHdlr()
{
   MFExt.command(BID_BTAUDIO_PAUSE,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Av_Mult_Mc.btn_bta_pause_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Av_Mult_Mc.fc_mcp_BtaPauseChgCol(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_BtaPauseReleaseHdlr",null);
   _root.tsw_inp = _root.Av_Mult_Mc.btn_bta_pause_mc;
}
function fc_btn_BtaPauseReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Av_Mult_Mc.btn_am_tuneDn_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_BtaUpdBtn();
   fc_com_BtaUpdSts();
}
function fc_btn_BtaPlayPressHdlr()
{
   MFExt.command(BID_BTAUDIO_PLAY,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Av_Mult_Mc.btn_bta_play_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Av_Mult_Mc.fc_mcp_BtaPlayChgCol(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_BtaPlayReleaseHdlr",null);
   _root.tsw_inp = _root.Av_Mult_Mc.btn_bta_play_mc;
}
function fc_btn_BtaPlayReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Av_Mult_Mc.btn_bta_play_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_BtaUpdBtn();
   fc_com_BtaUpdSts();
}
function fc_btn_BtaTrkDPressHdlr()
{
   MFExt.command(BID_BTAUDIO_TRACKDOWN,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Av_Mult_Mc.btn_bta_trkdn_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Av_Mult_Mc.fc_mcp_BtaTrkDnChgCol(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_BtaTrkDReleaseHdlr",null);
   _root.tsw_inp = _root.Av_Mult_Mc.btn_bta_trkdn_mc;
}
function fc_btn_BtaTrkDReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Av_Mult_Mc.btn_bta_trkdn_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_BtaUpdBtn();
   fc_com_BtaUpdSts();
}
function fc_btn_BtaTrkUPressHdlr()
{
   MFExt.command(BID_BTAUDIO_TRACKUP,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Av_Mult_Mc.btn_bta_trkup_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Av_Mult_Mc.fc_mcp_BtaTrkUpChgCol(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_BtaTrkUReleaseHdlr",null);
   _root.tsw_inp = _root.Av_Mult_Mc.btn_bta_trkup_mc;
}
function fc_btn_BtaTrkUReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Av_Mult_Mc.btn_bta_trkup_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_BtaUpdBtn();
   fc_com_BtaUpdSts();
}
function fc_btn_BtaAbmDPressHdlr()
{
   MFExt.command(BID_BTAUDIO_FOLDERDOWN,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Av_Mult_Mc.btn_bta_abmdn_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Av_Mult_Mc.fc_mcp_BtaAbmDnChgCol(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_BtaAbmDReleaseHdlr",null);
   _root.tsw_inp = _root.Av_Mult_Mc.btn_bta_abmdn_mc;
}
function fc_btn_BtaAbmDReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Av_Mult_Mc.btn_bta_abmdn_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_BtaMultUpdBtn();
   fc_com_BtaUpdSts();
}
function fc_btn_BtaAbmUPressHdlr()
{
   MFExt.command(BID_BTAUDIO_FOLDERUP,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Av_Mult_Mc.btn_bta_abmup_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Av_Mult_Mc.fc_mcp_BtaAbmUpChgCol(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_BtaAbmUReleaseHdlr",null);
   _root.tsw_inp = _root.Av_Mult_Mc.btn_bta_abmup_mc;
}
function fc_btn_BtaAbmUReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Av_Mult_Mc.btn_bta_abmup_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_BtaUpdBtn();
   fc_com_BtaUpdSts();
}
function fc_btn_BtaSchPressHdlr()
{
   MFExt.command(BID_BTAUDIO_SELECT,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Bta_All_Mc.btn_search_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Bta_All_Mc.fc_mcp_BtaSchChgCol(_global.nBtnPress);
   _root.Bta_All_Mc.btn_search_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   if(Number(bf_sts_com.STUP_COM_DSPLNG) == M_SET_LNG_POL)
   {
      _root.Bta_All_Mc.btn_search_mc.mullan_mc.gotoAndStop(2);
   }
   else
   {
      _root.Bta_All_Mc.btn_search_mc.mullan_mc.gotoAndStop(1);
   }
   _root.startBtnInterval(this,"fc_btn_BtaSchReleaseHdlr",null);
   _root.tsw_inp = _root.Bta_All_Mc.btn_search_mc;
}
function fc_btn_BtaSchReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Bta_All_Mc.btn_search_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_BtaNmlUpdBtn();
   fc_com_BtaUpdSts();
}
function fc_btn_BtaTrkPressHdlr()
{
   MFExt.command(BID_BTAUDIO_TRACKS,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Bta_All_Mc.btn_tracks_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Bta_All_Mc.fc_mcp_BtaTrkChgCol(_global.nBtnPress);
   _root.Bta_All_Mc.btn_tracks_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_BtaTrkReleaseHdlr",null);
   _root.tsw_inp = _root.Bta_All_Mc.btn_tracks_mc;
}
function fc_btn_BtaTrkReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Bta_All_Mc.btn_tracks_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_BtaNmlUpdBtn();
   fc_com_BtaUpdSts();
}
function fc_btn_BtaSetPressHdlr()
{
   MFExt.command(BID_BTAUDIO_PREFRENCE,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Bta_All_Mc.btn_setting_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Bta_All_Mc.fc_mcp_BtaSetChgCol(_global.nBtnPress);
   _root.Bta_All_Mc.btn_setting_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_BtaSetReleaseHdlr",null);
   _root.tsw_inp = _root.Bta_All_Mc.btn_setting_mc;
}
function fc_btn_BtaSetReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Bta_All_Mc.btn_setting_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_BtaUpdBtn();
   fc_com_BtaUpdSts();
}
function fc_btn_BtaAbmScrPressHdlr()
{
   if(Number(bf_sts_Bta.STUP_BTA_BTN_ABMSCR) < DRW_STRATR_LNML)
   {
      MFExt.command(BID_BTAUDIO_ALBUMRIGHT,0);
   }
   else
   {
      MFExt.command(BID_BTAUDIO_ALBUMLEFT,0);
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Bta_All_Mc.btn_AbmScr_mc.tdn == ON)
   {
      return undefined;
   }
   if(Number(bf_sts_Bta.STUP_BTA_BTN_ABMSCR) < DRW_STRATR_LNML)
   {
      _root.Bta_All_Mc.fc_mcp_BtaAbmScrChgCol(3);
   }
   else
   {
      _root.Bta_All_Mc.fc_mcp_BtaAbmScrChgCol(7);
   }
   _root.startBtnInterval(this,"fc_btn_BtaAbmScrReleaseHdlr",null);
   _root.tsw_inp = _root.Bta_All_Mc.btn_AbmScr_mc;
}
function fc_btn_BtaAbmScrReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Bta_All_Mc.btn_AbmScr_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_BtaNmlUpdBtn();
   fc_com_BtaUpdSts();
}
function fc_btn_BtaTtlScrPressHdlr()
{
   if(Number(bf_sts_Bta.STUP_BTA_BTN_TRKSCR) < DRW_STRATR_LNML)
   {
      MFExt.command(BID_BTAUDIO_TRACKRIGHT,0);
   }
   else
   {
      MFExt.command(BID_BTAUDIO_TRACKLEFT,0);
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Bta_All_Mc.btn_TtlScr_mc.tdn == ON)
   {
      return undefined;
   }
   if(Number(bf_sts_Bta.STUP_BTA_BTN_TRKSCR) < DRW_STRATR_LNML)
   {
      _root.Bta_All_Mc.fc_mcp_BtaTtlScrChgCol(3);
   }
   else
   {
      _root.Bta_All_Mc.fc_mcp_BtaTtlScrChgCol(7);
   }
   _root.startBtnInterval(this,"fc_btn_BtaTtlScrReleaseHdlr",null);
   _root.tsw_inp = _root.Bta_All_Mc.btn_TtlScr_mc;
}
function fc_btn_BtaTtlScrReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Bta_All_Mc.btn_TtlScr_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_BtaNmlUpdBtn();
   fc_com_BtaUpdSts();
}
function fc_btn_BtaArtScrPressHdlr()
{
   if(Number(bf_sts_Bta.STUP_BTA_BTN_ARTSCR) < DRW_STRATR_LNML)
   {
      MFExt.command(BID_BTAUDIO_ARTISTRIGHT,0);
   }
   else
   {
      MFExt.command(BID_BTAUDIO_ARTISTLEFT,0);
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Bta_All_Mc.btn_ArtScr_mc.tdn == ON)
   {
      return undefined;
   }
   if(Number(bf_sts_Bta.STUP_BTA_BTN_ARTSCR) < DRW_STRATR_LNML)
   {
      _root.Bta_All_Mc.fc_mcp_BtaArtScrChgCol(3);
   }
   else
   {
      _root.Bta_All_Mc.fc_mcp_BtaArtScrChgCol(7);
   }
   _root.startBtnInterval(this,"fc_btn_BtaArtScrReleaseHdlr",null);
   _root.tsw_inp = _root.Bta_All_Mc.btn_ArtScr_mc;
}
function fc_btn_BtaArtScrReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Bta_All_Mc.btn_ArtScr_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_BtaNmlUpdBtn();
   fc_com_BtaUpdSts();
}
function fc_btn_BtaLst0PressHdlr()
{
   MFExt.command(BID_BTAUDIO_LST1,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Bta_All_Mc.btn_lst0_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Bta_All_Mc.fc_mcp_BtaLst0ChgCol(_global.nBtnPress);
   _root.Bta_All_Mc.btn_lst0_mc.num_txt.textColor = N_TXTCOLOR_BLACK;
   _root.Bta_All_Mc.btn_lst0_mc.list_txt.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_BtaLst0ReleaseHdlr",null);
   _root.tsw_inp = _root.Bta_All_Mc.btn_lst0_mc;
}
function fc_btn_BtaLst0ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Bta_All_Mc.btn_lst0_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_BtaUpdBtn();
   fc_com_BtaUpdSts();
}
function fc_btn_BtaLst1PressHdlr()
{
   MFExt.command(BID_BTAUDIO_LST2,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Bta_All_Mc.btn_lst1_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Bta_All_Mc.fc_mcp_BtaLst1ChgCol(_global.nBtnPress);
   _root.Bta_All_Mc.btn_lst1_mc.num_txt.textColor = N_TXTCOLOR_BLACK;
   _root.Bta_All_Mc.btn_lst1_mc.list_txt.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_BtaLst1ReleaseHdlr",null);
   _root.tsw_inp = _root.Bta_All_Mc.btn_lst1_mc;
}
function fc_btn_BtaLst1ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Bta_All_Mc.btn_lst1_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_BtaUpdBtn();
   fc_com_BtaUpdSts();
}
function fc_btn_BtaLst2PressHdlr()
{
   MFExt.command(BID_BTAUDIO_LST3,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Bta_All_Mc.btn_lst2_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Bta_All_Mc.fc_mcp_BtaLst2ChgCol(_global.nBtnPress);
   _root.Bta_All_Mc.btn_lst2_mc.num_txt.textColor = N_TXTCOLOR_BLACK;
   _root.Bta_All_Mc.btn_lst2_mc.list_txt.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_BtaLst2ReleaseHdlr",null);
   _root.tsw_inp = _root.Bta_All_Mc.btn_lst2_mc;
}
function fc_btn_BtaLst2ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Bta_All_Mc.btn_lst2_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_BtaUpdBtn();
   fc_com_BtaUpdSts();
}
function fc_btn_BtaLst3PressHdlr()
{
   MFExt.command(BID_BTAUDIO_LST4,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Bta_All_Mc.btn_lst3_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Bta_All_Mc.fc_mcp_BtaLst3ChgCol(_global.nBtnPress);
   _root.Bta_All_Mc.btn_lst3_mc.num_txt.textColor = N_TXTCOLOR_BLACK;
   _root.Bta_All_Mc.btn_lst3_mc.list_txt.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_BtaLst3ReleaseHdlr",null);
   _root.tsw_inp = _root.Bta_All_Mc.btn_lst3_mc;
}
function fc_btn_BtaLst3ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Bta_All_Mc.btn_lst3_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_BtaUpdBtn();
   fc_com_BtaUpdSts();
}
function fc_btn_BtaLst4PressHdlr()
{
   MFExt.command(BID_BTAUDIO_LST5,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Bta_All_Mc.btn_lst4_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Bta_All_Mc.fc_mcp_BtaLst4ChgCol(_global.nBtnPress);
   _root.Bta_All_Mc.btn_lst4_mc.num_txt.textColor = N_TXTCOLOR_BLACK;
   _root.Bta_All_Mc.btn_lst4_mc.list_txt.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_BtaLst4ReleaseHdlr",null);
   _root.tsw_inp = _root.Bta_All_Mc.btn_lst4_mc;
}
function fc_btn_BtaLst4ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Bta_All_Mc.btn_lst4_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_BtaUpdBtn();
   fc_com_BtaUpdSts();
}
function fc_btn_BtaLst5PressHdlr()
{
   MFExt.command(BID_BTAUDIO_LST6,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Bta_All_Mc.btn_lst5_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Bta_All_Mc.fc_mcp_BtaLst5ChgCol(_global.nBtnPress);
   _root.Bta_All_Mc.btn_lst5_mc.num_txt.textColor = N_TXTCOLOR_BLACK;
   _root.Bta_All_Mc.btn_lst5_mc.list_txt.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_BtaLst5ReleaseHdlr",null);
   _root.tsw_inp = _root.Bta_All_Mc.btn_lst5_mc;
}
function fc_btn_BtaLst5ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Bta_All_Mc.btn_lst5_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_BtaUpdBtn();
   fc_com_BtaUpdSts();
}
function fc_btn_BtaBackPressHdlr()
{
   MFExt.command(BID_BTAUDIO_BACK,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Bta_All_Mc.btn_back_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Bta_All_Mc.fc_mcp_BtaBackChgCol(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_BtaBackReleaseHdlr",null);
   _root.tsw_inp = _root.Bta_All_Mc.btn_back_mc;
}
function fc_btn_BtaBackReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Bta_All_Mc.btn_back_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_BtaUpdBtn();
   fc_com_BtaUpdSts();
}
function fc_btn_BtaLstUpPressHdlr()
{
   MFExt.command(BID_BTAUDIO_LSTUP,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Bta_All_Mc.btn_lstup_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Bta_All_Mc.fc_mcp_BtaLstUpChgCol(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_BtaLstUpReleaseHdlr",null);
   _root.tsw_inp = _root.Bta_All_Mc.btn_lstup_mc;
}
function fc_btn_BtaLstUpReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Bta_All_Mc.btn_lstup_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_BtaUpdBtn();
   fc_com_BtaUpdSts();
}
function fc_btn_BtaLstDnPressHdlr()
{
   MFExt.command(BID_BTAUDIO_LSTDOWN,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Bta_All_Mc.btn_lstdn_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Bta_All_Mc.fc_mcp_BtaLstDnChgCol(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_BtaLstDnReleaseHdlr",null);
   _root.tsw_inp = _root.Bta_All_Mc.btn_lstdn_mc;
}
function fc_btn_BtaLstDnReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Bta_All_Mc.btn_lstdn_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_BtaUpdBtn();
   fc_com_BtaUpdSts();
}
function fc_btn_BtaSrcBarPressHdlr()
{
   MFExt.command(BID_BTAUDIO_SCROLLBAR,0);
}
