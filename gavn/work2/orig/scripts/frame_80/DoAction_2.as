function fc_btn_HfRcvMsgLst1PressHdlr()
{
   MFExt.command(BID_MAILREAD_MLST1,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfRcv_Mc.btn_lst1_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfRcv_Mc.fc_mcp_HfpMailRlyMsgLst1ChgCol(_global.nBtnPress);
   _root.All_HfRcv_Mc.btn_lst1_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_HfRcvMsgLst1ReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfRcv_Mc.btn_lst1_mc;
}
function fc_btn_HfRcvMsgLst1ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfRcv_Mc.btn_lst1_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfRcvUpdBtn();
   fc_com_HfRcvUpdSts();
}
function fc_btn_HfRcvMsgLst2PressHdlr()
{
   MFExt.command(BID_MAILREAD_MLST2,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfRcv_Mc.btn_lst2_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfRcv_Mc.fc_mcp_HfpMailRlyMsgLst2ChgCol(_global.nBtnPress);
   _root.All_HfRcv_Mc.btn_lst2_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_HfRcvMsgLst2ReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfRcv_Mc.btn_lst2_mc;
}
function fc_btn_HfRcvMsgLst2ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfRcv_Mc.btn_lst2_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfRcvUpdBtn();
   fc_com_HfRcvUpdSts();
}
function fc_btn_HfRcvMsgLst3PressHdlr()
{
   MFExt.command(BID_MAILREAD_MLST3,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfRcv_Mc.btn_lst3_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfRcv_Mc.fc_mcp_HfpMailRlyMsgLst3ChgCol(_global.nBtnPress);
   _root.All_HfRcv_Mc.btn_lst3_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_HfRcvMsgLst3ReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfRcv_Mc.btn_lst3_mc;
}
function fc_btn_HfRcvMsgLst3ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfRcv_Mc.btn_lst3_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfRcvUpdBtn();
   fc_com_HfRcvUpdSts();
}
function fc_btn_HfRcvMsgLst4PressHdlr()
{
   MFExt.command(BID_MAILREAD_MLST4,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfRcv_Mc.btn_lst4_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfRcv_Mc.fc_mcp_HfpMailRlyMsgLst4ChgCol(_global.nBtnPress);
   _root.All_HfRcv_Mc.btn_lst4_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_HfRcvMsgLst4ReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfRcv_Mc.btn_lst4_mc;
}
function fc_btn_HfRcvMsgLst4ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfRcv_Mc.btn_lst4_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfRcvUpdBtn();
   fc_com_HfRcvUpdSts();
}
function fc_btn_HfRcvMsgLst5PressHdlr()
{
   MFExt.command(BID_MAILREAD_MLST5,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfRcv_Mc.btn_lst5_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfRcv_Mc.fc_mcp_HfpMailRlyMsgLst5ChgCol(_global.nBtnPress);
   _root.All_HfRcv_Mc.btn_lst5_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_HfRcvMsgLst5ReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfRcv_Mc.btn_lst5_mc;
}
function fc_btn_HfRcvMsgLst5ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfRcv_Mc.btn_lst5_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfRcvUpdBtn();
   fc_com_HfRcvUpdSts();
}
function fc_btn_HfRcvMsgTab1PressHdlr()
{
   if(Number(bf_sts_HfRcv.STUP_HFRCV_BTN_SRCTAB1) < DRW_STRATR_LNML)
   {
      MFExt.command(BID_MAILREAD_TXTRSCR1,0);
   }
   else
   {
      MFExt.command(BID_MAILREAD_TXTLSCR1,0);
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfRcv_Mc.btn_tab1_mc.tdn == ON)
   {
      return undefined;
   }
   if(Number(bf_sts_HfRcv.STUP_HFRCV_BTN_SRCTAB1) < DRW_STRATR_LNML)
   {
      _root.All_HfRcv_Mc.fc_mcp_HfpMailRlyMsgTab1ChgCol(_global.nBtnPress + 1);
   }
   else
   {
      _root.All_HfRcv_Mc.fc_mcp_HfpMailRlyMsgTab1ChgCol(_global.nBtnPress + 5);
   }
   _root.startBtnInterval(this,"fc_btn_HfRcvMsgTab1ReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfRcv_Mc.btn_tab1_mc;
}
function fc_btn_HfRcvMsgTab1ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfRcv_Mc.btn_tab1_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfRcvUpdBtn();
   fc_com_HfRcvUpdSts();
}
function fc_btn_HfRcvMsgTab2PressHdlr()
{
   if(Number(bf_sts_HfRcv.STUP_HFRCV_BTN_SRCTAB2) < DRW_STRATR_LNML)
   {
      MFExt.command(BID_MAILREAD_TXTRSCR2,0);
   }
   else
   {
      MFExt.command(BID_MAILREAD_TXTLSCR2,0);
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfRcv_Mc.btn_tab2_mc.tdn == ON)
   {
      return undefined;
   }
   if(Number(bf_sts_HfRcv.STUP_HFRCV_BTN_SRCTAB2) < DRW_STRATR_LNML)
   {
      _root.All_HfRcv_Mc.fc_mcp_HfpMailRlyMsgTab2ChgCol(_global.nBtnPress + 1);
   }
   else
   {
      _root.All_HfRcv_Mc.fc_mcp_HfpMailRlyMsgTab2ChgCol(_global.nBtnPress + 5);
   }
   _root.startBtnInterval(this,"fc_btn_HfRcvMsgTab2ReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfRcv_Mc.btn_tab2_mc;
}
function fc_btn_HfRcvMsgTab2ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfRcv_Mc.btn_tab2_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfRcvUpdBtn();
   fc_com_HfRcvUpdSts();
}
function fc_btn_HfRcvMsgTab3PressHdlr()
{
   if(Number(bf_sts_HfRcv.STUP_HFRCV_BTN_SRCTAB3) < DRW_STRATR_LNML)
   {
      MFExt.command(BID_MAILREAD_TXTRSCR3,0);
   }
   else
   {
      MFExt.command(BID_MAILREAD_TXTLSCR3,0);
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfRcv_Mc.btn_tab3_mc.tdn == ON)
   {
      return undefined;
   }
   if(Number(bf_sts_HfRcv.STUP_HFRCV_BTN_SRCTAB3) < DRW_STRATR_LNML)
   {
      _root.All_HfRcv_Mc.fc_mcp_HfpMailRlyMsgTab3ChgCol(_global.nBtnPress + 1);
   }
   else
   {
      _root.All_HfRcv_Mc.fc_mcp_HfpMailRlyMsgTab3ChgCol(_global.nBtnPress + 5);
   }
   _root.startBtnInterval(this,"fc_btn_HfRcvMsgTab3ReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfRcv_Mc.btn_tab3_mc;
}
function fc_btn_HfRcvMsgTab3ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfRcv_Mc.btn_tab3_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfRcvUpdBtn();
   fc_com_HfRcvUpdSts();
}
function fc_btn_HfRcvMsgTab4PressHdlr()
{
   if(Number(bf_sts_HfRcv.STUP_HFRCV_BTN_SRCTAB4) < DRW_STRATR_LNML)
   {
      MFExt.command(BID_MAILREAD_TXTRSCR4,0);
   }
   else
   {
      MFExt.command(BID_MAILREAD_TXTLSCR4,0);
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfRcv_Mc.btn_tab4_mc.tdn == ON)
   {
      return undefined;
   }
   if(Number(bf_sts_HfRcv.STUP_HFRCV_BTN_SRCTAB4) < DRW_STRATR_LNML)
   {
      _root.All_HfRcv_Mc.fc_mcp_HfpMailRlyMsgTab4ChgCol(_global.nBtnPress + 1);
   }
   else
   {
      _root.All_HfRcv_Mc.fc_mcp_HfpMailRlyMsgTab4ChgCol(_global.nBtnPress + 5);
   }
   _root.startBtnInterval(this,"fc_btn_HfRcvMsgTab4ReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfRcv_Mc.btn_tab4_mc;
}
function fc_btn_HfRcvMsgTab4ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfRcv_Mc.btn_tab4_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfRcvUpdBtn();
   fc_com_HfRcvUpdSts();
}
function fc_btn_HfRcvMsgTab5PressHdlr()
{
   if(Number(bf_sts_HfRcv.STUP_HFRCV_BTN_SRCTAB5) < DRW_STRATR_LNML)
   {
      MFExt.command(BID_MAILREAD_TXTRSCR5,0);
   }
   else
   {
      MFExt.command(BID_MAILREAD_TXTLSCR5,0);
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfRcv_Mc.btn_tab5_mc.tdn == ON)
   {
      return undefined;
   }
   if(Number(bf_sts_HfRcv.STUP_HFRCV_BTN_SRCTAB5) < DRW_STRATR_LNML)
   {
      _root.All_HfRcv_Mc.fc_mcp_HfpMailRlyMsgTab5ChgCol(_global.nBtnPress + 1);
   }
   else
   {
      _root.All_HfRcv_Mc.fc_mcp_HfpMailRlyMsgTab5ChgCol(_global.nBtnPress + 5);
   }
   _root.startBtnInterval(this,"fc_btn_HfRcvMsgTab5ReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfRcv_Mc.btn_tab5_mc;
}
function fc_btn_HfRcvMsgTab5ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfRcv_Mc.btn_tab5_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfRcvUpdBtn();
   fc_com_HfRcvUpdSts();
}
function fc_btn_HfRcvMsgLstUpPressHdlr()
{
   MFExt.command(BID_MAILREAD_MESSCRPRE,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfRcv_Mc.btn_lstUp_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfRcv_Mc.fc_mcp_HfpMailRlyMsgLstUpChgCol(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_HfRcvMsgLstUpReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfRcv_Mc.btn_lstUp_mc;
}
function fc_btn_HfRcvMsgLstUpReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfRcv_Mc.btn_lstUp_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfRcvUpdBtn();
   fc_com_HfRcvUpdSts();
}
function fc_btn_HfRcvMsgLstDnPressHdlr()
{
   MFExt.command(BID_MAILREAD_MESSCRNXT,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfRcv_Mc.btn_lstDn_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfRcv_Mc.fc_mcp_HfpMailRlyMsgLstDnChgCol(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_HfRcvMsgLstDnReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfRcv_Mc.btn_lstDn_mc;
}
function fc_btn_HfRcvMsgLstDnReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfRcv_Mc.btn_lstDn_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfRcvUpdBtn();
   fc_com_HfRcvUpdSts();
}
function fc_btn_HfRcvBackPressHdlr()
{
   MFExt.command(BID_MAILREAD_BACK,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfRcv_Mc.btn_back_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfRcv_Mc.btn_back_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_HfRcvBackReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfRcv_Mc.btn_back_mc;
}
function fc_btn_HfRcvBackReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfRcv_Mc.btn_back_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfRcvUpdBtn();
   fc_com_HfRcvUpdSts();
}
function fc_btn_HfpSetBtnPressHdlr()
{
   MFExt.command(BID_MAILREAD_SETTING,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfRcv_Mc.btn_setting_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfRcv_Mc.btn_setting_mc.gotoAndStop(_global.nBtnPress);
   _root.All_HfRcv_Mc.btn_setting_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_HfpSetBtnReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfRcv_Mc.btn_setting_mc;
}
function fc_btn_HfpSetBtnReleaseHdlr()
{
   _root.tsw_inp = null;
   _root.RlsFlg = ON;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfRcv_Mc.btn_setting_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_HfRcvUpdBtn();
   fc_com_HfRcvUpdSts();
}
function fc_btn_HfpPrevBtnPressHdlr()
{
   MFExt.command(BID_MAILREAD_TABSCRUP,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfRcv_Mc.btn_prev_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfRcv_Mc.btn_prev_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_HfpPrevBtnReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfRcv_Mc.btn_prev_mc;
}
function fc_btn_HfpPrevBtnReleaseHdlr()
{
   _root.tsw_inp = null;
   _root.RlsFlg = ON;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfRcv_Mc.btn_prev_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_HfRcvUpdBtn();
   fc_com_HfRcvUpdSts();
}
function fc_btn_HfpNextBtnPressHdlr()
{
   MFExt.command(BID_MAILREAD_TABSCRDN,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfRcv_Mc.btn_next_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfRcv_Mc.btn_next_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_HfpNextBtnReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfRcv_Mc.btn_next_mc;
}
function fc_btn_HfpNextBtnReleaseHdlr()
{
   _root.tsw_inp = null;
   _root.RlsFlg = ON;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfRcv_Mc.btn_next_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_HfRcvUpdBtn();
   fc_com_HfRcvUpdSts();
}
function fc_btn_HfpMsg1BtnPressHdlr()
{
   MFExt.command(BID_MAILREAD_MSGACONTTAB,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfRcv_Mc.btn_msg1_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfRcv_Mc.btn_msg1_mc.gotoAndStop(_global.nBtnPress);
   _root.All_HfRcv_Mc.btn_msg1_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_HfpMsg1BtnReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfRcv_Mc.btn_msg1_mc;
}
function fc_btn_HfpMsg1BtnReleaseHdlr()
{
   _root.tsw_inp = null;
   _root.RlsFlg = ON;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfRcv_Mc.btn_msg1_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_HfRcvUpdBtn();
   fc_com_HfRcvUpdSts();
}
function fc_btn_HfpMsg2BtnPressHdlr()
{
   MFExt.command(BID_MAILREAD_MSGACONTTAB2,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfRcv_Mc.btn_msg2_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfRcv_Mc.btn_msg2_mc.gotoAndStop(_global.nBtnPress);
   _root.All_HfRcv_Mc.btn_msg2_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_HfpMsg2BtnReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfRcv_Mc.btn_msg2_mc;
}
function fc_btn_HfpMsg2BtnReleaseHdlr()
{
   _root.tsw_inp = null;
   _root.RlsFlg = ON;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfRcv_Mc.btn_msg2_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_HfRcvUpdBtn();
   fc_com_HfRcvUpdSts();
}
function fc_btn_HfpMsg3BtnPressHdlr()
{
   MFExt.command(BID_MAILREAD_MSGACONTTAB3,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfRcv_Mc.btn_msg3_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfRcv_Mc.btn_msg3_mc.gotoAndStop(_global.nBtnPress);
   _root.All_HfRcv_Mc.btn_msg3_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_HfpMsg3BtnReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfRcv_Mc.btn_msg3_mc;
}
function fc_btn_HfpMsg3BtnReleaseHdlr()
{
   _root.tsw_inp = null;
   _root.RlsFlg = ON;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfRcv_Mc.btn_msg3_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_HfRcvUpdBtn();
   fc_com_HfRcvUpdSts();
}
function fc_btn_HfpMsgTrnBtnPressHdlr()
{
   MFExt.command(BID_MAILREAD_MSGTRN,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfRcv_Mc.btn_msgtrn_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfRcv_Mc.btn_msgtrn_mc.gotoAndStop(_global.nBtnPress);
   _root.All_HfRcv_Mc.btn_msgtrn_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_HfpMsgTrnBtnReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfRcv_Mc.btn_msgtrn_mc;
}
function fc_btn_HfpMsgTrnBtnReleaseHdlr()
{
   _root.tsw_inp = null;
   _root.RlsFlg = ON;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfRcv_Mc.btn_msgtrn_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_HfRcvUpdBtn();
   fc_com_HfRcvUpdSts();
}
function fc_btn_HfpSrcBarPressHdlr()
{
   MFExt.command(BID_MAILREAD_MESSCRBAR);
}
