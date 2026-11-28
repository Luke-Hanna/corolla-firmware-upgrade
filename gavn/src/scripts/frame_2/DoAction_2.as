function TextScrollEnd()
{
   clearInterval(this.IntervalID);
   this.Start = 0;
}
function fc_btn_AmTneDnPressHdlr()
{
   MFExt.command(BID_AM_TND);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Av_Mult_Mc.btn_am_tuneDn_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Av_Mult_Mc.btn_am_tuneDn_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_AmTneDnReleaseHdlr",null);
   _root.tsw_inp = _root.Av_Mult_Mc.btn_am_tuneDn_mc;
}
function fc_btn_AmTneDnReleaseHdlr()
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
   fc_com_AmUpdSts();
}
function fc_btn_AmTneUpPressHdlr()
{
   MFExt.command(BID_AM_TNU);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Av_Mult_Mc.btn_am_tuneUp_mc.tdn == ON)
   {
      return undefined;
   }
   _root.tsw_inp = _root.Av_Mult_Mc.btn_am_tuneUp_mc;
   _root.Av_Mult_Mc.btn_am_tuneUp_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_AmTneUpReleaseHdlr",null);
}
function fc_btn_AmTneUpReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Av_Mult_Mc.btn_am_tuneUp_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_AmUpdSts();
}
function fc_btn_AmPchDnPressHdlr()
{
   MFExt.command(BID_AM_PCHD);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Av_Mult_Mc.btn_am_PchDn_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Av_Mult_Mc.btn_am_PchDn_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_AmPchDnReleaseHdlr",null);
   _root.tsw_inp = _root.Av_Mult_Mc.btn_am_PchDn_mc;
}
function fc_btn_AmPchDnReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Av_Mult_Mc.btn_am_PchDn_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_AmUpdSts();
}
function fc_btn_AmPchUpPressHdlr()
{
   MFExt.command(BID_AM_PCHU);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Av_Mult_Mc.btn_am_PchUp_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Av_Mult_Mc.btn_am_PchUp_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_AmPchUpReleaseHdlr",null);
   _root.tsw_inp = _root.Av_Mult_Mc.btn_am_PchUp_mc;
}
function fc_btn_AmPchUpReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Av_Mult_Mc.btn_am_PchUp_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_AmUpdSts();
}
function fc_btn_AmPch1PressHdlr()
{
   MFExt.command(BID_AM_PCH1);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Am_All_Mc.btn_list0_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Am_All_Mc.btn_list0_mc.gotoAndStop(_global.nBtnPress);
   _root.Am_All_Mc.btn_list0_mc.num_txt.textColor = N_TXTCOLOR_BLACK;
   _root.Am_All_Mc.btn_list0_mc.list_txt.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_AmPch1ReleaseHdlr",null);
   _root.tsw_inp = _root.Am_All_Mc.btn_list0_mc;
}
function fc_btn_AmPch1ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Am_All_Mc.btn_list0_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_AmUpdSts();
}
function fc_btn_AmPch2PressHdlr()
{
   MFExt.command(BID_AM_PCH2);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Am_All_Mc.btn_list1_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Am_All_Mc.btn_list1_mc.gotoAndStop(_global.nBtnPress);
   _root.Am_All_Mc.btn_list1_mc.num_txt.textColor = N_TXTCOLOR_BLACK;
   _root.Am_All_Mc.btn_list1_mc.list_txt.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_AmPch2ReleaseHdlr",null);
   _root.tsw_inp = _root.Am_All_Mc.btn_list1_mc;
}
function fc_btn_AmPch2ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Am_All_Mc.btn_list1_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_AmUpdSts();
}
function fc_btn_AmPch3PressHdlr()
{
   MFExt.command(BID_AM_PCH3);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Am_All_Mc.btn_list2_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Am_All_Mc.btn_list2_mc.gotoAndStop(_global.nBtnPress);
   _root.Am_All_Mc.btn_list2_mc.num_txt.textColor = N_TXTCOLOR_BLACK;
   _root.Am_All_Mc.btn_list2_mc.list_txt.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_AmPch3ReleaseHdlr",null);
   _root.tsw_inp = _root.Am_All_Mc.btn_list2_mc;
}
function fc_btn_AmPch3ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Am_All_Mc.btn_list2_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_AmUpdSts();
}
function fc_btn_AmPch4PressHdlr()
{
   MFExt.command(BID_AM_PCH4);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Am_All_Mc.btn_list3_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Am_All_Mc.btn_list3_mc.gotoAndStop(_global.nBtnPress);
   _root.Am_All_Mc.btn_list3_mc.num_txt.textColor = N_TXTCOLOR_BLACK;
   _root.Am_All_Mc.btn_list3_mc.list_txt.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_AmPch4ReleaseHdlr",null);
   _root.tsw_inp = _root.Am_All_Mc.btn_list3_mc;
}
function fc_btn_AmPch4ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Am_All_Mc.btn_list3_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_AmUpdSts();
}
function fc_btn_AmPch5PressHdlr()
{
   MFExt.command(BID_AM_PCH5);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Am_All_Mc.btn_list4_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Am_All_Mc.btn_list4_mc.gotoAndStop(_global.nBtnPress);
   _root.Am_All_Mc.btn_list4_mc.num_txt.textColor = N_TXTCOLOR_BLACK;
   _root.Am_All_Mc.btn_list4_mc.list_txt.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_AmPch5ReleaseHdlr",null);
   _root.tsw_inp = _root.Am_All_Mc.btn_list4_mc;
}
function fc_btn_AmPch5ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Am_All_Mc.btn_list4_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_AmUpdSts();
}
function fc_btn_AmPch6PressHdlr()
{
   MFExt.command(BID_AM_PCH6);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Am_All_Mc.btn_list5_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Am_All_Mc.btn_list5_mc.gotoAndStop(_global.nBtnPress);
   _root.Am_All_Mc.btn_list5_mc.num_txt.textColor = N_TXTCOLOR_BLACK;
   _root.Am_All_Mc.btn_list5_mc.list_txt.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_AmPch6ReleaseHdlr",null);
   _root.tsw_inp = _root.Am_All_Mc.btn_list5_mc;
}
function fc_btn_AmPch6ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Am_All_Mc.btn_list5_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_AmUpdSts();
}
function fc_btn_AmTagPressHdlr()
{
   MFExt.command(BID_AM_TAG);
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
   _root.startBtnInterval(this,"fc_btn_AmTagReleaseHdlr",null);
   _root.tsw_inp = _root.Av_Mult_Mc.btn_tag_mc;
}
function fc_btn_AmTagReleaseHdlr()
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
   fc_com_AmUpdSts();
}
function fc_btn_AmTtlPressHdlr()
{
   MFExt.command(BID_AM_TTL);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Am_All_Mc.btn_title_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Am_All_Mc.btn_title_mc.gotoAndStop(_global.nBtnPress);
   _root.Am_All_Mc.btn_title_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_AmTtlReleaseHdlr",null);
   _root.tsw_inp = _root.Am_All_Mc.btn_title_mc;
}
function fc_btn_AmTtlReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Am_All_Mc.btn_title_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_AmUpdSts();
}
function fc_btn_AmPstPressHdlr()
{
   MFExt.command(BID_AM_PSET);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Am_All_Mc.btn_preset_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Av_Mult_Mc.btn_preset_mc.gotoAndStop(_global.nBtnPress);
   _root.Av_Mult_Mc.btn_preset_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_AmPstReleaseHdlr",null);
   _root.tsw_inp = _root.Am_All_Mc.btn_preset_mc;
}
function fc_btn_AmPstReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Am_All_Mc.btn_preset_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_AmUpdSts();
}
function fc_btn_AmHdrPressHdlr()
{
   MFExt.command(BID_AM_HDR);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Am_All_Mc.btn_HDRadio_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Am_All_Mc.btn_HDRadio_mc.gotoAndStop(_global.nBtnPress);
   _root.Am_All_Mc.btn_HDRadio_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_AmHdrReleaseHdlr",null);
   _root.tsw_inp = _root.Am_All_Mc.btn_HDRadio_mc;
}
function fc_btn_AmHdrReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Am_All_Mc.btn_HDRadio_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_AmUpdSts();
}
function fc_btn_AmSetPressHdlr()
{
   MFExt.command(BID_AM_PFE);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Am_All_Mc.btn_setting_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Am_All_Mc.btn_setting_mc.gotoAndStop(_global.nBtnPress);
   _root.Am_All_Mc.btn_setting_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_AmSetReleaseHdlr",null);
   _root.tsw_inp = _root.Am_All_Mc.btn_setting_mc;
}
function fc_btn_AmSetReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Am_All_Mc.btn_setting_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_AmUpdSts();
}
function fc_btn_AmAbmScrPressHdlr()
{
   if(Number(bf_sts_Am.STUP_AM_BTN_ALBUMSCR) < DRW_STRATR_LNML)
   {
      MFExt.command(_root.BID_AM_ALBSR,0);
   }
   else
   {
      MFExt.command(_root.BID_AM_ALBSL,0);
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Am_All_Mc.Am_Album_Txt_mc.tdn == ON)
   {
      return undefined;
   }
   if(Number(bf_sts_Am.STUP_AM_BTN_ALBUMSCR) < DRW_STRATR_LNML)
   {
      _root.Am_All_Mc.Am_Album_Txt_mc.gotoAndStop(3);
   }
   else
   {
      _root.Am_All_Mc.Am_Album_Txt_mc.gotoAndStop(7);
   }
   _root.startBtnInterval(this,"fc_btn_AmAbmScrReleaseHdlr",null);
   _root.tsw_inp = _root.Am_All_Mc.Am_Album_Txt_mc;
}
function fc_btn_AmAbmScrReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Am_All_Mc.Am_Album_Txt_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_AmUpdSts();
}
function fc_btn_AmTtlScrPressHdlr()
{
   if(Number(bf_sts_Am.STUP_AM_BTN_TITLESCR) < DRW_STRATR_LNML)
   {
      MFExt.command(_root.BID_AM_TTLSR,0);
   }
   else
   {
      MFExt.command(_root.BID_AM_TTLSL,0);
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Am_All_Mc.Am_Title_Txt_mc.tdn == ON)
   {
      return undefined;
   }
   _root.tsw_inp = _root.Am_All_Mc.Am_Title_Txt_mc;
   if(Number(bf_sts_Am.STUP_AM_BTN_TITLESCR) < DRW_STRATR_LNML)
   {
      _root.Am_All_Mc.Am_Title_Txt_mc.gotoAndStop(3);
   }
   else
   {
      _root.Am_All_Mc.Am_Title_Txt_mc.gotoAndStop(7);
   }
   _root.startBtnInterval(this,"fc_btn_AmTtlScrReleaseHdlr",null);
}
function fc_btn_AmTtlScrReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Am_All_Mc.Am_Title_Txt_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_AmUpdSts();
}
function fc_btn_AmArtScrPressHdlr()
{
   if(Number(bf_sts_Am.STUP_AM_BTN_ARTISTSCR) < DRW_STRATR_LNML)
   {
      MFExt.command(_root.BID_AM_ARTSR,0);
   }
   else
   {
      MFExt.command(_root.BID_AM_ARTSL,0);
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Am_All_Mc.Am_Artist_Txt_mc.tdn == ON)
   {
      return undefined;
   }
   _root.tsw_inp = _root.Am_All_Mc.Am_Artist_Txt_mc;
   if(Number(bf_sts_Am.STUP_AM_BTN_ARTISTSCR) < DRW_STRATR_LNML)
   {
      _root.Am_All_Mc.Am_Artist_Txt_mc.gotoAndStop(3);
   }
   else
   {
      _root.Am_All_Mc.Am_Artist_Txt_mc.gotoAndStop(7);
   }
   _root.startBtnInterval(this,"fc_btn_AmArtScrReleaseHdlr",null);
}
function fc_btn_AmArtScrReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Am_All_Mc.Am_Artist_Txt_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_AmUpdSts();
}
function fc_btn_AmGnrScrPressHdlr()
{
   if(Number(bf_sts_Am.STUP_AM_BTN_GENRESCR) < DRW_STRATR_LNML)
   {
      MFExt.command(_root.BID_AM_GNRSR,0);
   }
   else
   {
      MFExt.command(_root.BID_AM_GNRSL,0);
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Am_All_Mc.Am_Genre_Txt_mc.tdn == ON)
   {
      return undefined;
   }
   _root.tsw_inp = _root.Am_All_Mc.Am_Genre_Txt_mc;
   if(Number(bf_sts_Am.STUP_AM_BTN_GENRESCR) < DRW_STRATR_LNML)
   {
      _root.Am_All_Mc.Am_Genre_Txt_mc.gotoAndStop(3);
   }
   else
   {
      _root.Am_All_Mc.Am_Genre_Txt_mc.gotoAndStop(7);
   }
   _root.startBtnInterval(this,"fc_btn_AmGnrScrReleaseHdlr",null);
}
function fc_btn_AmGnrScrReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Am_All_Mc.Am_Genre_Txt_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_AmUpdSts();
}
function fc_btn_AmLUPressHdlr()
{
   MFExt.command(BID_AM_LU);
}
function fc_btn_AmRUPressHdlr()
{
   MFExt.command(BID_AM_RU);
}
