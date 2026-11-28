function fc_btn_FmTneDnPressHdlr()
{
   MFExt.command(BID_FM_TND);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Av_Mult_Mc.btn_fm_tuneDn_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Av_Mult_Mc.btn_fm_tuneDn_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_FmTneDnReleaseHdlr",null);
   _root.tsw_inp = _root.Av_Mult_Mc.btn_fm_tuneDn_mc;
}
function fc_btn_FmTneDnReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Av_Mult_Mc.btn_fm_tuneDn_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_FmUpdSts();
}
function fc_btn_FmTneUpPressHdlr()
{
   MFExt.command(BID_FM_TNU);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Av_Mult_Mc.btn_fm_tuneUp_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Av_Mult_Mc.btn_fm_tuneUp_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_FmTneUpReleaseHdlr",null);
   _root.tsw_inp = _root.Av_Mult_Mc.btn_fm_tuneUp_mc;
}
function fc_btn_FmTneUpReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Av_Mult_Mc.btn_fm_tuneUp_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_FmUpdSts();
}
function fc_btn_FmPchDnPressHdlr()
{
   MFExt.command(BID_FM_PCHD);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Av_Mult_Mc.btn_fm_PchDn_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Av_Mult_Mc.btn_fm_PchDn_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_FmPchDnReleaseHdlr",null);
   _root.tsw_inp = _root.Av_Mult_Mc.btn_fm_PchDn_mc;
}
function fc_btn_FmPchDnReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Av_Mult_Mc.btn_fm_PchDn_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_FmUpdSts();
}
function fc_btn_FmPchUpPressHdlr()
{
   MFExt.command(BID_FM_PCHU);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Av_Mult_Mc.btn_fm_PchUp_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Av_Mult_Mc.btn_fm_PchUp_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_FmPchUpReleaseHdlr",null);
   _root.tsw_inp = _root.Av_Mult_Mc.btn_fm_PchUp_mc;
}
function fc_btn_FmPchUpReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Av_Mult_Mc.btn_fm_PchUp_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_FmUpdSts();
}
function fc_btn_FmPch1PressHdlr()
{
   MFExt.command(BID_FM_PCH1);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Fm_All_Mc.btn_list0_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Fm_All_Mc.btn_list0_mc.gotoAndStop(_global.nBtnPress);
   _root.Fm_All_Mc.btn_list0_mc.num_txt.textColor = N_TXTCOLOR_BLACK;
   _root.Fm_All_Mc.btn_list0_mc.list_txt.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_FmPch1ReleaseHdlr",null);
   _root.tsw_inp = _root.Fm_All_Mc.btn_list0_mc;
}
function fc_btn_FmPch1ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Fm_All_Mc.btn_list0_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_FmUpdSts();
}
function fc_btn_FmPch2PressHdlr()
{
   MFExt.command(BID_FM_PCH2);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Fm_All_Mc.btn_list1_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Fm_All_Mc.btn_list1_mc.gotoAndStop(_global.nBtnPress);
   _root.Fm_All_Mc.btn_list1_mc.num_txt.textColor = N_TXTCOLOR_BLACK;
   _root.Fm_All_Mc.btn_list1_mc.list_txt.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_FmPch2ReleaseHdlr",null);
   _root.tsw_inp = _root.Fm_All_Mc.btn_list1_mc;
}
function fc_btn_FmPch2ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Fm_All_Mc.btn_list1_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_FmUpdSts();
}
function fc_btn_FmPch3PressHdlr()
{
   MFExt.command(BID_FM_PCH3);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Fm_All_Mc.btn_list2_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Fm_All_Mc.btn_list2_mc.gotoAndStop(_global.nBtnPress);
   _root.Fm_All_Mc.btn_list2_mc.num_txt.textColor = N_TXTCOLOR_BLACK;
   _root.Fm_All_Mc.btn_list2_mc.list_txt.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_FmPch3ReleaseHdlr",null);
   _root.tsw_inp = _root.Fm_All_Mc.btn_list2_mc;
}
function fc_btn_FmPch3ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Fm_All_Mc.btn_list2_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_FmUpdSts();
}
function fc_btn_FmPch4PressHdlr()
{
   MFExt.command(BID_FM_PCH4);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Fm_All_Mc.btn_list3_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Fm_All_Mc.btn_list3_mc.gotoAndStop(_global.nBtnPress);
   _root.Fm_All_Mc.btn_list3_mc.num_txt.textColor = N_TXTCOLOR_BLACK;
   _root.Fm_All_Mc.btn_list3_mc.list_txt.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_FmPch4ReleaseHdlr",null);
   _root.tsw_inp = _root.Fm_All_Mc.btn_list3_mc;
}
function fc_btn_FmPch4ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Fm_All_Mc.btn_list3_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_FmUpdSts();
}
function fc_btn_FmPch5PressHdlr()
{
   MFExt.command(BID_FM_PCH5);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Fm_All_Mc.btn_list4_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Fm_All_Mc.btn_list4_mc.gotoAndStop(_global.nBtnPress);
   _root.Fm_All_Mc.btn_list4_mc.num_txt.textColor = N_TXTCOLOR_BLACK;
   _root.Fm_All_Mc.btn_list4_mc.list_txt.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_FmPch5ReleaseHdlr",null);
   _root.tsw_inp = _root.Fm_All_Mc.btn_list4_mc;
}
function fc_btn_FmPch5ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Fm_All_Mc.btn_list4_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_FmUpdSts();
}
function fc_btn_FmPch6PressHdlr()
{
   MFExt.command(BID_FM_PCH6);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Fm_All_Mc.btn_list5_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Fm_All_Mc.btn_list5_mc.gotoAndStop(_global.nBtnPress);
   _root.Fm_All_Mc.btn_list5_mc.num_txt.textColor = N_TXTCOLOR_BLACK;
   _root.Fm_All_Mc.btn_list5_mc.list_txt.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_FmPch6ReleaseHdlr",null);
   _root.tsw_inp = _root.Fm_All_Mc.btn_list5_mc;
}
function fc_btn_FmPch6ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Fm_All_Mc.btn_list5_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_FmUpdSts();
}
function fc_btn_FmTagPressHdlr()
{
   MFExt.command(BID_FM_TAG);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Av_Mult_Mc.btn_tag_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Av_Mult_Mc.btn_tag_mc.gotoAndStop(_global.nBtnPress);
   _root.Av_Mult_Mc.btn_tag_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_FmTagReleaseHdlr",null);
   _root.tsw_inp = _root.Av_Mult_Mc.btn_tag_mc;
}
function fc_btn_FmTagReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Av_Mult_Mc.btn_tag_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_FmUpdSts();
}
function fc_btn_FmSubPressHdlr()
{
   MFExt.command(BID_FM_SCH);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Av_Mult_Mc.btn_subch_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Av_Mult_Mc.btn_subch_mc.gotoAndStop(_global.nBtnPress);
   _root.Av_Mult_Mc.btn_subch_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_FmSubReleaseHdlr",null);
   _root.tsw_inp = _root.Av_Mult_Mc.btn_subch_mc;
}
function fc_btn_FmSubReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Av_Mult_Mc.btn_subch_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_FmUpdSts();
}
function fc_btn_FmTtlPressHdlr()
{
   MFExt.command(BID_FM_TTL);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Fm_All_Mc.btn_title_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Fm_All_Mc.btn_title_mc.gotoAndStop(_global.nBtnPress);
   _root.Fm_All_Mc.btn_title_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_FmTtlReleaseHdlr",null);
   _root.tsw_inp = _root.Fm_All_Mc.btn_title_mc;
}
function fc_btn_FmTtlReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Fm_All_Mc.btn_title_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_FmUpdSts();
}
function fc_btn_FmPstPressHdlr()
{
   MFExt.command(BID_FM_PSET);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Fm_All_Mc.btn_preset_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Fm_All_Mc.btn_preset_mc.gotoAndStop(_global.nBtnPress);
   _root.Fm_All_Mc.btn_preset_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_FmPstReleaseHdlr",null);
   _root.tsw_inp = _root.Fm_All_Mc.btn_preset_mc;
}
function fc_btn_FmPstReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Fm_All_Mc.btn_preset_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_FmUpdSts();
}
function fc_btn_FmHdrPressHdlr()
{
   MFExt.command(BID_FM_HDR);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Fm_All_Mc.btn_HDRadio_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Fm_All_Mc.btn_HDRadio_mc.gotoAndStop(_global.nBtnPress);
   _root.Fm_All_Mc.btn_HDRadio_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_FmHdrReleaseHdlr",null);
   _root.tsw_inp = _root.Fm_All_Mc.btn_HDRadio_mc;
}
function fc_btn_FmHdrReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Fm_All_Mc.btn_HDRadio_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_FmUpdSts();
}
function fc_btn_FmSetPressHdlr()
{
   MFExt.command(BID_FM_PFE);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Fm_All_Mc.btn_setting_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Fm_All_Mc.btn_setting_mc.gotoAndStop(_global.nBtnPress);
   _root.Fm_All_Mc.btn_setting_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_FmSetReleaseHdlr",null);
   _root.tsw_inp = _root.Fm_All_Mc.btn_setting_mc;
}
function fc_btn_FmSetReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Fm_All_Mc.btn_setting_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_FmUpdSts();
}
function fc_btn_FmAbmScrPressHdlr()
{
   if(Number(bf_sts_Fm.STUP_FM_BTN_ALBUMSCR) < DRW_STRATR_LNML)
   {
      MFExt.command(_root.BID_FM_ALBSR,0);
   }
   else
   {
      MFExt.command(_root.BID_FM_ALBSL,0);
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Fm_All_Mc.Fm_Album_Txt_mc.tdn == ON)
   {
      return undefined;
   }
   if(Number(bf_sts_Fm.STUP_FM_BTN_ALBUMSCR) < DRW_STRATR_LNML)
   {
      _root.Fm_All_Mc.Fm_Album_Txt_mc.gotoAndStop(3);
   }
   else
   {
      _root.Fm_All_Mc.Fm_Album_Txt_mc.gotoAndStop(7);
   }
   _root.startBtnInterval(this,"fc_btn_FmAbmScrReleaseHdlr",null);
   _root.tsw_inp = _root.Fm_All_Mc.Fm_Album_Txt_mc;
}
function fc_btn_FmAbmScrReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Fm_All_Mc.Fm_Album_Txt_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_FmUpdSts();
}
function fc_btn_FmTtlScrPressHdlr()
{
   if(Number(bf_sts_Fm.STUP_FM_BTN_TITLESCR) < DRW_STRATR_LNML)
   {
      MFExt.command(_root.BID_FM_TTLSR,0);
   }
   else
   {
      MFExt.command(_root.BID_FM_TTLSL,0);
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Fm_All_Mc.Fm_Title_Txt_mc.tdn == ON)
   {
      return undefined;
   }
   if(Number(bf_sts_Fm.STUP_FM_BTN_TITLESCR) < DRW_STRATR_LNML)
   {
      _root.Fm_All_Mc.Fm_Title_Txt_mc.gotoAndStop(3);
   }
   else
   {
      _root.Fm_All_Mc.Fm_Title_Txt_mc.gotoAndStop(7);
   }
   _root.startBtnInterval(this,"fc_btn_FmTtlScrReleaseHdlr",null);
   _root.tsw_inp = _root.Fm_All_Mc.Fm_Title_Txt_mc;
}
function fc_btn_FmTtlScrReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Fm_All_Mc.Fm_Title_Txt_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_FmUpdSts();
}
function fc_btn_FmArtScrPressHdlr()
{
   if(Number(bf_sts_Fm.STUP_FM_BTN_ARTISTSCR) < DRW_STRATR_LNML)
   {
      MFExt.command(_root.BID_FM_ARTSR,0);
   }
   else
   {
      MFExt.command(_root.BID_FM_ARTSL,0);
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Fm_All_Mc.Fm_Artist_Txt_mc.tdn == ON)
   {
      return undefined;
   }
   if(Number(bf_sts_Fm.STUP_FM_BTN_ARTISTSCR) < DRW_STRATR_LNML)
   {
      _root.Fm_All_Mc.Fm_Artist_Txt_mc.gotoAndStop(3);
   }
   else
   {
      _root.Fm_All_Mc.Fm_Artist_Txt_mc.gotoAndStop(7);
   }
   _root.startBtnInterval(this,"fc_btn_FmArtScrReleaseHdlr",null);
   _root.tsw_inp = _root.Fm_All_Mc.Fm_Artist_Txt_mc;
}
function fc_btn_FmArtScrReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Fm_All_Mc.Fm_Artist_Txt_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_FmUpdSts();
}
function fc_btn_FmGnrScrPressHdlr()
{
   if(Number(bf_sts_Fm.STUP_FM_BTN_GENRESCR) < DRW_STRATR_LNML)
   {
      MFExt.command(_root.BID_FM_GNRSR,0);
   }
   else
   {
      MFExt.command(_root.BID_FM_GNRSL,0);
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Fm_All_Mc.Fm_Genre_Txt_mc.tdn == ON)
   {
      return undefined;
   }
   if(Number(bf_sts_Fm.STUP_FM_BTN_GENRESCR) < DRW_STRATR_LNML)
   {
      _root.Fm_All_Mc.Fm_Genre_Txt_mc.gotoAndStop(3);
   }
   else
   {
      _root.Fm_All_Mc.Fm_Genre_Txt_mc.gotoAndStop(7);
   }
   _root.startBtnInterval(this,"fc_btn_FmGnrScrReleaseHdlr",null);
   _root.tsw_inp = _root.Fm_All_Mc.Fm_Genre_Txt_mc;
}
function fc_btn_FmGnrScrReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Fm_All_Mc.Fm_Genre_Txt_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_FmUpdSts();
}
function fc_btn_FmLUPressHdlr()
{
   MFExt.command(BID_FM_LU);
}
function fc_btn_FmRUPressHdlr()
{
   MFExt.command(BID_FM_RU);
}
