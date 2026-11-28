function fc_btn_PctFulScrPressHdlr()
{
   MFExt.command(BID_PICTURE_OPRSCREEN,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Pct_All_Mc.btn_screen_mc.tdn == ON)
   {
      return undefined;
   }
   _root.startBtnInterval(this,"fc_btn_PctFulScrReleaseHdlr",null);
   _root.tsw_inp = _root.Pct_All_Mc.btn_screen_mc;
}
function fc_btn_PctFulScrReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Pct_All_Mc.btn_screen_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_PctUpdBtn();
   fc_com_PctUpdSts();
}
function fc_btn_PctMenuPressHdlr()
{
   MFExt.command(BID_PICTURE_MENUE,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   _root.Pct_All_Mc.btn_menu_mc.gotoAndStop(_global.nBtnPress);
   _root.Pct_All_Mc.btn_menu_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_PctMenuReleaseHdlr",null);
   _root.tsw_inp = _root.Pct_All_Mc.btn_menu_mc;
}
function fc_btn_PctMenuReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_PctUpdBtn();
   fc_com_PctUpdSts();
}
function fc_btn_PctRewindPressHdlr()
{
   MFExt.command(BID_PICTURE_FASTBACK,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Pct_All_Mc.btn_rewind_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Pct_All_Mc.btn_rewind_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_PctMenuReleaseHdlr",null);
   _root.tsw_inp = _root.Pct_All_Mc.btn_rewind_mc;
}
function fc_btn_PctRewindReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Pct_All_Mc.btn_rewind_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_PctUpdBtn();
   fc_com_PctUpdSts();
}
function fc_btn_PctFastforPressHdlr()
{
   MFExt.command(BID_PICTURE_FASTFOR,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Pct_All_Mc.btn_fastfoward_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Pct_All_Mc.btn_fastfoward_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_PctFastforReleaseHdlr",null);
   _root.tsw_inp = _root.Pct_All_Mc.btn_fastfoward_mc;
}
function fc_btn_PctFastforReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Pct_All_Mc.btn_fastfoward_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_PctUpdBtn();
   fc_com_PctUpdSts();
}
function fc_btn_PctPlayPressHdlr()
{
   if(bf_sts_Pct.STUP_PCT_STS_PCTSTS == PCT_LOAD_ON)
   {
      MFExt.command(BID_PICTURE_SLIDEOVER,0);
   }
   else
   {
      MFExt.command(BID_PICTURE_SLIDESHOW,0);
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Pct_All_Mc.btn_play_mc.tdn == ON)
   {
      return undefined;
   }
   if(bf_sts_Pct.STUP_PCT_STS_PCTSTS == PCT_LOAD_ON)
   {
      _root.Pct_All_Mc.btn_play_mc.gotoAndStop(_global.nBtnPress + 4);
   }
   else
   {
      _root.Pct_All_Mc.btn_play_mc.gotoAndStop(_global.nBtnPress);
   }
   _root.startBtnInterval(this,"fc_btn_PctPlayReleaseHdlr",null);
   _root.tsw_inp = _root.Pct_All_Mc.btn_play_mc;
}
function fc_btn_PctPlayReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Pct_All_Mc.btn_play_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_PctUpdBtn();
   fc_com_PctUpdSts();
}
function fc_btn_PctStartUpPressHdlr()
{
   MFExt.command(BID_PICTURE_OPENIMAGESET,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Pct_All_Mc.btn_startup_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Pct_All_Mc.btn_startup_mc.gotoAndStop(_global.nBtnPress);
   _root.Pct_All_Mc.btn_startup_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_PctStartUpReleaseHdlr",null);
   _root.tsw_inp = _root.Pct_All_Mc.btn_startup_mc;
}
function fc_btn_PctStartUpReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Pct_All_Mc.btn_startup_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_PctUpdBtn();
   fc_com_PctUpdSts();
}
function fc_btn_PctSplitPressHdlr()
{
   MFExt.command(BID_PICTURE_SPLIT,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   _root.Pct_All_Mc.btn_split_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_PctSplitReleaseHdlr",null);
   _root.Pct_All_Mc.btn_split_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.tsw_inp = _root.Pct_All_Mc.btn_split_mc;
}
function fc_btn_PctSplitReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_PctUpdBtn();
   fc_com_PctUpdSts();
}
function fc_btn_PctSelPressHdlr()
{
   MFExt.command(BID_PICTURE_SELECT,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Pct_All_Mc.btn_select_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Pct_All_Mc.btn_select_mc.gotoAndStop(_global.nBtnPress);
   _root.Pct_All_Mc.btn_select_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_PctSelReleaseHdlr",null);
   _root.tsw_inp = _root.Pct_All_Mc.btn_select_mc;
}
function fc_btn_PctSelReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Pct_All_Mc.btn_select_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_PctUpdBtn();
   fc_com_PctUpdSts();
}
function fc_btn_PctConfigPressHdlr()
{
   MFExt.command(BID_PICTURE_CONFIGURATION,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Pct_All_Mc.btn_config_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Pct_All_Mc.btn_config_mc.gotoAndStop(_global.nBtnPress);
   _root.Pct_All_Mc.btn_config_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_PctConfigReleaseHdlr",null);
   _root.tsw_inp = _root.Pct_All_Mc.btn_config_mc;
}
function fc_btn_PctConfigReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Pct_All_Mc.btn_config_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_PctUpdBtn();
   fc_com_PctUpdSts();
}
function fc_btn_PctMinusPressHdlr()
{
   MFExt.command(BID_PICTURE_MINUS,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Pct_All_Mc.btn_minus_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Pct_All_Mc.btn_minus_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_PctMinusReleaseHdlr",null);
   _root.tsw_inp = _root.Pct_All_Mc.btn_minus_mc;
}
function fc_btn_PctMinusReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Pct_All_Mc.btn_minus_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_PctUpdBtn();
   fc_com_PctUpdSts();
}
function fc_btn_PctAddPressHdlr()
{
   MFExt.command(BID_PICTURE_PLUS,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Pct_All_Mc.btn_add_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Pct_All_Mc.btn_add_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_PctAddReleaseHdlr",null);
   _root.tsw_inp = _root.Pct_All_Mc.btn_add_mc;
}
function fc_btn_PctAddReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Pct_All_Mc.btn_add_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_PctUpdBtn();
   fc_com_PctUpdSts();
}
function fc_btn_PctPrePressHdlr()
{
   MFExt.command(BID_PICTURE_LESS,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Pct_All_Mc.btn_prev_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Pct_All_Mc.btn_prev_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_PctPreReleaseHdlr",null);
   _root.tsw_inp = _root.Pct_All_Mc.btn_prev_mc;
}
function fc_btn_PctPreReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Pct_All_Mc.btn_prev_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_PctUpdBtn();
   fc_com_PctUpdSts();
}
function fc_btn_PctNxtPressHdlr()
{
   MFExt.command(BID_PICTURE_MORE,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Pct_All_Mc.btn_next_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Pct_All_Mc.btn_next_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_PctNxtReleaseHdlr",null);
   _root.tsw_inp = _root.Pct_All_Mc.btn_next_mc;
}
function fc_btn_PctNxtReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Pct_All_Mc.btn_next_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_PctUpdBtn();
   fc_com_PctUpdSts();
}
function fc_btn_PctLst1PressHdlr()
{
   MFExt.command(BID_PICTURE_FOLDERFILE1SEL,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Pct_All_Mc.btn_list1_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Pct_All_Mc.btn_list1_mc.gotoAndStop(_global.nBtnPress);
   _root.Pct_All_Mc.btn_list1_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.Pct_All_Mc.btn_list1_mc.btn_text1.textColor = N_TXTCOLOR_BLACK;
   _root.Pct_All_Mc.btn_list1_mc.btn_text2.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_PctLst1ReleaseHdlr",null);
   _root.tsw_inp = _root.Pct_All_Mc.btn_list1_mc;
}
function fc_btn_PctLst1ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Pct_All_Mc.btn_list1_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_PctUpdBtn();
   fc_com_PctUpdSts();
}
function fc_btn_PctLst2PressHdlr()
{
   MFExt.command(BID_PICTURE_FOLDERFILE2SEL,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Pct_All_Mc.btn_list2_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Pct_All_Mc.btn_list2_mc.gotoAndStop(_global.nBtnPress);
   _root.Pct_All_Mc.btn_list2_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.Pct_All_Mc.btn_list2_mc.btn_text1.textColor = N_TXTCOLOR_BLACK;
   _root.Pct_All_Mc.btn_list2_mc.btn_text2.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_PctLst2ReleaseHdlr",null);
   _root.tsw_inp = _root.Pct_All_Mc.btn_list2_mc;
}
function fc_btn_PctLst2ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Pct_All_Mc.btn_list2_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_PctUpdBtn();
   fc_com_PctUpdSts();
}
function fc_btn_PctLst3PressHdlr()
{
   MFExt.command(BID_PICTURE_FOLDERFILE3SEL,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Pct_All_Mc.btn_list3_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Pct_All_Mc.btn_list3_mc.gotoAndStop(_global.nBtnPress);
   _root.Pct_All_Mc.btn_list3_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.Pct_All_Mc.btn_list3_mc.btn_text1.textColor = N_TXTCOLOR_BLACK;
   _root.Pct_All_Mc.btn_list3_mc.btn_text2.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_PctLst3ReleaseHdlr",null);
   _root.tsw_inp = _root.Pct_All_Mc.btn_list3_mc;
}
function fc_btn_PctLst3ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Pct_All_Mc.btn_list3_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_PctUpdBtn();
   fc_com_PctUpdSts();
}
function fc_btn_PctLst4PressHdlr()
{
   MFExt.command(BID_PICTURE_FOLDERFILE4SEL,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Pct_All_Mc.btn_list4_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Pct_All_Mc.btn_list4_mc.gotoAndStop(_global.nBtnPress);
   _root.Pct_All_Mc.btn_list4_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.Pct_All_Mc.btn_list4_mc.btn_text1.textColor = N_TXTCOLOR_BLACK;
   _root.Pct_All_Mc.btn_list4_mc.btn_text2.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_PctLst4ReleaseHdlr",null);
   _root.tsw_inp = _root.Pct_All_Mc.btn_list4_mc;
}
function fc_btn_PctLst4ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Pct_All_Mc.btn_list4_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_PctUpdBtn();
   fc_com_PctUpdSts();
}
function fc_btn_PctLst5PressHdlr()
{
   MFExt.command(BID_PICTURE_FOLDERFILE5SEL,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Pct_All_Mc.btn_list5_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Pct_All_Mc.btn_list5_mc.gotoAndStop(_global.nBtnPress);
   _root.Pct_All_Mc.btn_list5_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.Pct_All_Mc.btn_list5_mc.btn_text1.textColor = N_TXTCOLOR_BLACK;
   _root.Pct_All_Mc.btn_list5_mc.btn_text2.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_PctLst5ReleaseHdlr",null);
   _root.tsw_inp = _root.Pct_All_Mc.btn_list5_mc;
}
function fc_btn_PctLst5ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Pct_All_Mc.btn_list5_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_PctUpdBtn();
   fc_com_PctUpdSts();
}
function fc_btn_PctLst6PressHdlr()
{
   MFExt.command(BID_PICTURE_FOLDERFILE6SEL,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Pct_All_Mc.btn_list6_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Pct_All_Mc.btn_list6_mc.gotoAndStop(_global.nBtnPress);
   _root.Pct_All_Mc.btn_list6_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.Pct_All_Mc.btn_list6_mc.btn_text1.textColor = N_TXTCOLOR_BLACK;
   _root.Pct_All_Mc.btn_list6_mc.btn_text2.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_PctLst6ReleaseHdlr",null);
   _root.tsw_inp = _root.Pct_All_Mc.btn_list6_mc;
}
function fc_btn_PctLst6ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Pct_All_Mc.btn_list6_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_PctUpdBtn();
   fc_com_PctUpdSts();
}
function fc_btn_PctLstUpPressHdlr()
{
   MFExt.command(BID_PICTURE_LISTUP,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Pct_All_Mc.btn_lstup_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Pct_All_Mc.btn_lstup_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_PctLstUpReleaseHdlr",null);
   _root.tsw_inp = _root.Pct_All_Mc.btn_lstup_mc;
}
function fc_btn_PctLstUpReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Pct_All_Mc.btn_lstup_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_PctUpdBtn();
   fc_com_PctUpdSts();
}
function fc_btn_PctLstDnPressHdlr()
{
   MFExt.command(BID_PICTURE_LISTDOWN,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Pct_All_Mc.btn_lstdn_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Pct_All_Mc.btn_lstdn_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_PctLstDnReleaseHdlr",null);
   _root.tsw_inp = _root.Pct_All_Mc.btn_lstdn_mc;
}
function fc_btn_PctLstDnReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Pct_All_Mc.btn_lstdn_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_PctUpdBtn();
   fc_com_PctUpdSts();
}
function fc_btn_PctSmlWinPressHdlr()
{
   MFExt.command(BID_PICTURE_THUMBNAIL,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Pct_All_Mc.img_mc.tdn == ON)
   {
      return undefined;
   }
   _root.startBtnInterval(this,"fc_btn_PctSmlWinReleaseHdlr",null);
   _root.tsw_inp = _root.Pct_All_Mc.img_mc;
}
function fc_btn_PctSmlWinReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Pct_All_Mc.img_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_PctUpdBtn();
   fc_com_PctUpdSts();
}
function fc_btn_PctBackPressHdlr()
{
   MFExt.command(BID_PICTURE_BACK,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   _root.Pct_All_Mc.btn_back_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_PctBackReleaseHdlr",null);
   _root.tsw_inp = _root.Pct_All_Mc.btn_back_mc;
}
function fc_btn_PctBackReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_PctUpdBtn();
   fc_com_PctUpdSts();
}
function fc_btn_PctThum1PressHdlr()
{
   MFExt.command(BID_PICTURE_FOLDERFILE1SEL,0);
}
function fc_btn_PctThum2PressHdlr()
{
   MFExt.command(BID_PICTURE_FOLDERFILE2SEL,0);
}
function fc_btn_PctThum3PressHdlr()
{
   MFExt.command(BID_PICTURE_FOLDERFILE3SEL,0);
}
function fc_btn_PctThum4PressHdlr()
{
   MFExt.command(BID_PICTURE_FOLDERFILE4SEL,0);
}
function fc_btn_PctThum5PressHdlr()
{
   MFExt.command(BID_PICTURE_FOLDERFILE5SEL,0);
}
function fc_btn_PctThum6PressHdlr()
{
   MFExt.command(BID_PICTURE_FOLDERFILE6SEL,0);
}
function fc_btn_PctThum7PressHdlr()
{
   MFExt.command(BID_PICTURE_FOLDERFILE7SEL,0);
}
function fc_btn_PctThum8PressHdlr()
{
   MFExt.command(BID_PICTURE_FOLDERFILE8SEL,0);
}
function fc_btn_PctScrbarPressHdlr()
{
   MFExt.command(BID_PICTURE_SCRBAR,0);
}
