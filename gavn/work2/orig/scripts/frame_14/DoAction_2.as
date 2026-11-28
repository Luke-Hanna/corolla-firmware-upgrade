function fc_btn_CdTrkUpPressHdlr()
{
   MFExt.command(BID_CD_TRKU);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Av_Mult_Mc.btn_cd_TrackU_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Av_Mult_Mc.btn_cd_TrackU_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_CdTrkUpReleaseHdlr",null);
   _root.tsw_inp = _root.Av_Mult_Mc.btn_cd_TrackU_mc;
}
function fc_btn_CdTrkUpReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Av_Mult_Mc.btn_cd_TrackU_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_CdUpdSts();
}
function fc_btn_CdTrkDnPressHdlr()
{
   MFExt.command(BID_CD_TRKD);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Av_Mult_Mc.btn_cd_TrackD_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Av_Mult_Mc.btn_cd_TrackD_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_CdTrkDnReleaseHdlr",null);
   _root.tsw_inp = _root.Av_Mult_Mc.btn_cd_TrackD_mc;
}
function fc_btn_CdTrkDnReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Av_Mult_Mc.btn_cd_TrackD_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_CdUpdSts();
}
function fc_btn_CdLstUpPressHdlr()
{
   MFExt.command(BID_CD_LSTU);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Cd_All_Mc.lstu_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Cd_All_Mc.lstu_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_CdLstUpReleaseHdlr",null);
   _root.tsw_inp = _root.Cd_All_Mc.lstu_mc;
}
function fc_btn_CdLstUpReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Cd_All_Mc.lstu_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_CdUpdSts();
}
function fc_btn_CdLstDnPressHdlr()
{
   MFExt.command(BID_CD_LSTD);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Cd_All_Mc.lstd_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Cd_All_Mc.lstd_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_CdLstDnReleaseHdlr",null);
   _root.tsw_inp = _root.Cd_All_Mc.lstd_mc;
}
function fc_btn_CdLstDnReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Cd_All_Mc.lstd_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_CdUpdSts();
}
function fc_btn_CdLst1PressHdlr()
{
   MFExt.command(BID_CD_LST1);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Cd_All_Mc.lst1_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Cd_All_Mc.lst1_mc.gotoAndStop(_global.nBtnPress);
   _root.Cd_All_Mc.lst1_mc.num_txt.textColor = N_TXTCOLOR_BLACK;
   _root.Cd_All_Mc.lst1_mc.list_txt.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_CdLst1ReleaseHdlr",null);
   _root.tsw_inp = _root.Cd_All_Mc.lst1_mc;
}
function fc_btn_CdLst1ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Cd_All_Mc.lst1_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_CdUpdSts();
}
function fc_btn_CdLst2PressHdlr()
{
   MFExt.command(BID_CD_LST2);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Cd_All_Mc.lst2_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Cd_All_Mc.lst2_mc.gotoAndStop(_global.nBtnPress);
   _root.Cd_All_Mc.lst2_mc.num_txt.textColor = N_TXTCOLOR_BLACK;
   _root.Cd_All_Mc.lst2_mc.list_txt.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_CdLst2ReleaseHdlr",null);
   _root.tsw_inp = _root.Cd_All_Mc.lst2_mc;
}
function fc_btn_CdLst2ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Cd_All_Mc.lst2_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_CdUpdSts();
}
function fc_btn_CdLst3PressHdlr()
{
   MFExt.command(BID_CD_LST3);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Cd_All_Mc.lst3_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Cd_All_Mc.lst3_mc.gotoAndStop(_global.nBtnPress);
   _root.Cd_All_Mc.lst3_mc.num_txt.textColor = N_TXTCOLOR_BLACK;
   _root.Cd_All_Mc.lst3_mc.list_txt.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_CdLst3ReleaseHdlr",null);
   _root.tsw_inp = _root.Cd_All_Mc.lst3_mc;
}
function fc_btn_CdLst3ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Cd_All_Mc.lst3_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_CdUpdSts();
}
function fc_btn_CdLst4PressHdlr()
{
   MFExt.command(BID_CD_LST4);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Cd_All_Mc.lst4_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Cd_All_Mc.lst4_mc.gotoAndStop(_global.nBtnPress);
   _root.Cd_All_Mc.lst4_mc.num_txt.textColor = N_TXTCOLOR_BLACK;
   _root.Cd_All_Mc.lst4_mc.list_txt.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_CdLst4ReleaseHdlr",null);
   _root.tsw_inp = _root.Cd_All_Mc.lst4_mc;
}
function fc_btn_CdLst4ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Cd_All_Mc.lst4_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_CdUpdSts();
}
function fc_btn_CdLst5PressHdlr()
{
   MFExt.command(BID_CD_LST5);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Cd_All_Mc.lst5_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Cd_All_Mc.lst5_mc.gotoAndStop(_global.nBtnPress);
   _root.Cd_All_Mc.lst5_mc.num_txt.textColor = N_TXTCOLOR_BLACK;
   _root.Cd_All_Mc.lst5_mc.list_txt.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_CdLst5ReleaseHdlr",null);
   _root.tsw_inp = _root.Cd_All_Mc.lst5_mc;
}
function fc_btn_CdLst5ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Cd_All_Mc.lst5_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_CdUpdSts();
}
function fc_btn_CdLst6PressHdlr()
{
   MFExt.command(BID_CD_LST6);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Cd_All_Mc.lst6_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Cd_All_Mc.lst6_mc.gotoAndStop(_global.nBtnPress);
   _root.Cd_All_Mc.lst6_mc.num_txt.textColor = N_TXTCOLOR_BLACK;
   _root.Cd_All_Mc.lst6_mc.list_txt.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_CdLst6ReleaseHdlr",null);
   _root.tsw_inp = _root.Cd_All_Mc.lst6_mc;
}
function fc_btn_CdLst6ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Cd_All_Mc.lst6_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_CdUpdSts();
}
function fc_btn_CdSrhPressHdlr()
{
   MFExt.command(BID_CD_SEL);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Cd_All_Mc.btn_cd_list_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Cd_All_Mc.btn_cd_list_mc.gotoAndStop(_global.nBtnPress);
   _root.Cd_All_Mc.btn_cd_list_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   if(Number(bf_sts_com.STUP_COM_DSPLNG) == M_SET_LNG_POL)
   {
      _root.Cd_All_Mc.btn_cd_list_mc.mullan_mc.gotoAndStop(2);
   }
   else
   {
      _root.Cd_All_Mc.btn_cd_list_mc.mullan_mc.gotoAndStop(1);
   }
   _root.startBtnInterval(this,"fc_btn_CdSrhReleaseHdlr",null);
   _root.tsw_inp = _root.Cd_All_Mc.btn_cd_list_mc;
}
function fc_btn_CdSrhReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Cd_All_Mc.btn_cd_list_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_CdUpdSts();
}
function fc_btn_CdSetPressHdlr()
{
   MFExt.command(BID_CD_PFE);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Cd_All_Mc.btn_cd_pre_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Cd_All_Mc.btn_cd_pre_mc.gotoAndStop(_global.nBtnPress);
   _root.Cd_All_Mc.btn_cd_pre_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_CdSetReleaseHdlr",null);
   _root.tsw_inp = _root.Cd_All_Mc.btn_cd_pre_mc;
}
function fc_btn_CdSetReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Cd_All_Mc.btn_cd_pre_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_CdUpdSts();
}
function fc_btn_CdAbmScrPressHdlr()
{
   if(Number(bf_sts_Cd.STUP_CDP_BTN_DSCSCR) < DRW_STRATR_LNML)
   {
      MFExt.command(BID_CD_DICSR);
   }
   else
   {
      MFExt.command(BID_CD_DICSL);
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Cd_All_Mc.Cd_Album_Txt_mc.tdn == ON)
   {
      return undefined;
   }
   if(Number(bf_sts_Cd.STUP_CDP_BTN_DSCSCR) < DRW_STRATR_LNML)
   {
      _root.Cd_All_Mc.fc_mcp_CdpAlbumScrChgCol(3);
   }
   else
   {
      _root.Cd_All_Mc.fc_mcp_CdpAlbumScrChgCol(7);
   }
   _root.startBtnInterval(this,"fc_btn_CdAbmScrReleaseHdlr",null);
   _root.tsw_inp = _root.Cd_All_Mc.Cd_Album_Txt_mc;
}
function fc_btn_CdAbmScrReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Cd_All_Mc.Cd_Album_Txt_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_CdUpdSts();
}
function fc_btn_CdTrkScrPressHdlr()
{
   if(Number(bf_sts_Cd.STUP_CDP_BTN_TRKSCR) < DRW_STRATR_LNML)
   {
      MFExt.command(BID_CD_TRKSR);
   }
   else
   {
      MFExt.command(BID_CD_TRKSL);
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Cd_All_Mc.Cd_Track_Txt_mc.tdn == ON)
   {
      return undefined;
   }
   if(Number(bf_sts_Cd.STUP_CDP_BTN_TRKSCR) < DRW_STRATR_LNML)
   {
      _root.Cd_All_Mc.fc_mcp_CdpTrackScrChgCol(3);
   }
   else
   {
      _root.Cd_All_Mc.fc_mcp_CdpTrackScrChgCol(7);
   }
   _root.startBtnInterval(this,"fc_btn_CdTrkScrReleaseHdlr",null);
   _root.tsw_inp = _root.Cd_All_Mc.Cd_Track_Txt_mc;
}
function fc_btn_CdTrkScrReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Cd_All_Mc.Cd_Track_Txt_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_CdUpdSts();
}
function fc_btn_CdArtScrPressHdlr()
{
   if(Number(bf_sts_Cd.STUP_CDP_BTN_ARTSCR) < DRW_STRATR_LNML)
   {
      MFExt.command(BID_CD_ARTSR);
   }
   else
   {
      MFExt.command(BID_CD_ARTSL);
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Cd_All_Mc.Cd_Artist_Txt_mc.tdn == ON)
   {
      return undefined;
   }
   if(Number(bf_sts_Cd.STUP_CDP_BTN_ARTSCR) < DRW_STRATR_LNML)
   {
      _root.Cd_All_Mc.fc_mcp_CdpArtistScrChgCol(3);
   }
   else
   {
      _root.Cd_All_Mc.fc_mcp_CdpArtistScrChgCol(7);
   }
   _root.startBtnInterval(this,"fc_btn_CdArtScrReleaseHdlr",null);
   _root.tsw_inp = _root.Cd_All_Mc.Cd_Artist_Txt_mc;
}
function fc_btn_CdArtScrReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Cd_All_Mc.Cd_Track_Txt_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_CdUpdSts();
}
function fc_btn_CdBckPressHdlr()
{
   MFExt.command(BID_CD_BAK);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Cd_All_Mc.btn_back_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Cd_All_Mc.btn_back_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_CdBckReleaseHdlr",null);
   _root.tsw_inp = _root.Cd_All_Mc.btn_back_mc;
}
function fc_btn_CdBckReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Cd_All_Mc.btn_back_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_CdUpdSts();
}
function fc_btn_CdSbrPressHdlr()
{
   MFExt.command(BID_CD_LSTSC);
}
var int_str;
var Cd_Album_TextScroll = ScrollRight;
var Cd_Track_TextScroll = ScrollRight;
var Cd_Artist_TextScroll = ScrollRight;
