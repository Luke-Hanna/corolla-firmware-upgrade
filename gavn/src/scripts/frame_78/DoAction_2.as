function fc_btn_HfRlyMsgLst1PressHdlr()
{
   MFExt.command(BID_MAILREAD_MLST1,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfRly_Mc.btn_lst1_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfRly_Mc.fc_mcp_HfpMailRlyMsgLst1ChgCol(_global.nBtnPress);
   _root.All_HfRly_Mc.btn_lst1_mc.num_txt.textColor = N_TXTCOLOR_BLACK;
   _root.All_HfRly_Mc.btn_lst1_mc.list_txt.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_HfRlyMsgLst1ReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfRly_Mc.btn_lst1_mc;
}
function fc_btn_HfRlyMsgLst1ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfRly_Mc.btn_lst1_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfRlyUpdBtn();
   fc_com_HfRlyUpdSts();
}
function fc_btn_HfRlyMsgLst2PressHdlr()
{
   MFExt.command(BID_MAILREAD_MLST2,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfRly_Mc.btn_lst2_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfRly_Mc.fc_mcp_HfpMailRlyMsgLst2ChgCol(_global.nBtnPress);
   _root.All_HfRly_Mc.btn_lst2_mc.num_txt.textColor = N_TXTCOLOR_BLACK;
   _root.All_HfRly_Mc.btn_lst2_mc.list_txt.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_HfRlyMsgLst2ReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfRly_Mc.btn_lst2_mc;
}
function fc_btn_HfRlyMsgLst2ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfRly_Mc.btn_lst2_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfRlyUpdBtn();
   fc_com_HfRlyUpdSts();
}
function fc_btn_HfRlyMsgLst3PressHdlr()
{
   MFExt.command(BID_MAILREAD_MLST3,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfRly_Mc.btn_lst3_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfRly_Mc.fc_mcp_HfpMailRlyMsgLst3ChgCol(_global.nBtnPress);
   _root.All_HfRly_Mc.btn_lst3_mc.num_txt.textColor = N_TXTCOLOR_BLACK;
   _root.All_HfRly_Mc.btn_lst3_mc.list_txt.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_HfRlyMsgLst3ReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfRly_Mc.btn_lst3_mc;
}
function fc_btn_HfRlyMsgLst3ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfRly_Mc.btn_lst3_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfRlyUpdBtn();
   fc_com_HfRlyUpdSts();
}
function fc_btn_HfRlyMsgLst4PressHdlr()
{
   MFExt.command(BID_MAILREAD_MLST4,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfRly_Mc.btn_lst4_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfRly_Mc.fc_mcp_HfpMailRlyMsgLst4ChgCol(_global.nBtnPress);
   _root.All_HfRly_Mc.btn_lst4_mc.num_txt.textColor = N_TXTCOLOR_BLACK;
   _root.All_HfRly_Mc.btn_lst4_mc.list_txt.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_HfRlyMsgLst4ReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfRly_Mc.btn_lst4_mc;
}
function fc_btn_HfRlyMsgLst4ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfRly_Mc.btn_lst4_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfRlyUpdBtn();
   fc_com_HfRlyUpdSts();
}
function fc_btn_HfRlyMsgLst5PressHdlr()
{
   MFExt.command(BID_MAILREAD_MLST5,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfRly_Mc.btn_lst5_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfRly_Mc.fc_mcp_HfpMailRlyMsgLst5ChgCol(_global.nBtnPress);
   _root.All_HfRly_Mc.btn_lst5_mc.num_txt.textColor = N_TXTCOLOR_BLACK;
   _root.All_HfRly_Mc.btn_lst5_mc.list_txt.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_HfRlyMsgLst5ReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfRly_Mc.btn_lst5_mc;
}
function fc_btn_HfRlyMsgLst5ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfRly_Mc.btn_lst5_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfRlyUpdBtn();
   fc_com_HfRlyUpdSts();
}
function fc_btn_HfRlyMsgLst6PressHdlr()
{
   MFExt.command(BID_MAILREAD_MLST6,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfRly_Mc.btn_lst6_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfRly_Mc.fc_mcp_HfpMailRlyMsgLst6ChgCol(_global.nBtnPress);
   _root.All_HfRly_Mc.btn_lst6_mc.num_txt.textColor = N_TXTCOLOR_BLACK;
   _root.All_HfRly_Mc.btn_lst6_mc.list_txt.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_HfRlyMsgLst6ReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfRly_Mc.btn_lst6_mc;
}
function fc_btn_HfRlyMsgLst6ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfRly_Mc.btn_lst6_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfRlyUpdBtn();
   fc_com_HfRlyUpdSts();
}
function fc_btn_HfRlyMsgTab1PressHdlr()
{
   if(Number(bf_sts_HfRly.STUP_HFRLY_BTN_SRCTAB1) < DRW_STRATR_LNML)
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
   if(_root.All_HfRly_Mc.btn_tab1_mc.tdn == ON)
   {
      return undefined;
   }
   if(Number(bf_sts_HfRly.STUP_HFRLY_BTN_SRCTAB1) < DRW_STRATR_LNML)
   {
      _root.All_HfRly_Mc.btn_tab1_mc.gotoAndStop(3);
   }
   else
   {
      _root.All_HfRly_Mc.btn_tab1_mc.gotoAndStop(7);
   }
   _root.startBtnInterval(this,"fc_btn_HfRlyMsgTab1ReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfRly_Mc.btn_tab1_mc;
}
function fc_btn_HfRlyMsgTab1ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfRly_Mc.btn_tab1_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfRlyUpdBtn();
   fc_com_HfRlyUpdSts();
}
function fc_btn_HfRlyMsgTab2PressHdlr()
{
   if(Number(bf_sts_HfRly.STUP_HFRLY_BTN_SRCTAB2) < DRW_STRATR_LNML)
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
   if(_root.All_HfRly_Mc.btn_tab2_mc.tdn == ON)
   {
      return undefined;
   }
   if(Number(bf_sts_HfRly.STUP_HFRLY_BTN_SRCTAB2) < DRW_STRATR_LNML)
   {
      _root.All_HfRly_Mc.btn_tab2_mc.gotoAndStop(3);
   }
   else
   {
      _root.All_HfRly_Mc.btn_tab2_mc.gotoAndStop(7);
   }
   _root.startBtnInterval(this,"fc_btn_HfRlyMsgTab2ReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfRly_Mc.btn_tab2_mc;
}
function fc_btn_HfRlyMsgTab2ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfRly_Mc.btn_tab2_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfRlyUpdBtn();
   fc_com_HfRlyUpdSts();
}
function fc_btn_HfRlyMsgTab3PressHdlr()
{
   if(Number(bf_sts_HfRly.STUP_HFRLY_BTN_SRCTAB3) < DRW_STRATR_LNML)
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
   if(_root.All_HfRly_Mc.btn_tab3_mc.tdn == ON)
   {
      return undefined;
   }
   if(Number(bf_sts_HfRly.STUP_HFRLY_BTN_SRCTAB3) < DRW_STRATR_LNML)
   {
      _root.All_HfRly_Mc.btn_tab3_mc.gotoAndStop(3);
   }
   else
   {
      _root.All_HfRly_Mc.btn_tab3_mc.gotoAndStop(7);
   }
   _root.startBtnInterval(this,"fc_btn_HfRlyMsgTab3ReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfRly_Mc.btn_tab3_mc;
}
function fc_btn_HfRlyMsgTab3ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfRly_Mc.btn_tab3_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfRlyUpdBtn();
   fc_com_HfRlyUpdSts();
}
function fc_btn_HfRlyMsgTab4PressHdlr()
{
   if(Number(bf_sts_HfRly.STUP_HFRLY_BTN_SRCTAB4) < DRW_STRATR_LNML)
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
   if(_root.All_HfRly_Mc.btn_tab4_mc.tdn == ON)
   {
      return undefined;
   }
   if(Number(bf_sts_HfRly.STUP_HFRLY_BTN_SRCTAB4) < DRW_STRATR_LNML)
   {
      _root.All_HfRly_Mc.btn_tab4_mc.gotoAndStop(3);
   }
   else
   {
      _root.All_HfRly_Mc.btn_tab4_mc.gotoAndStop(7);
   }
   _root.startBtnInterval(this,"fc_btn_HfRlyMsgTab4ReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfRly_Mc.btn_tab4_mc;
}
function fc_btn_HfRlyMsgTab4ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfRly_Mc.btn_tab4_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfRlyUpdBtn();
   fc_com_HfRlyUpdSts();
}
function fc_btn_HfRlyMsgTab5PressHdlr()
{
   if(Number(bf_sts_HfRly.STUP_HFRLY_BTN_SRCTAB5) < DRW_STRATR_LNML)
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
   if(_root.All_HfRly_Mc.btn_tab5_mc.tdn == ON)
   {
      return undefined;
   }
   if(Number(bf_sts_HfRly.STUP_HFRLY_BTN_SRCTAB5) < DRW_STRATR_LNML)
   {
      _root.All_HfRly_Mc.btn_tab5_mc.gotoAndStop(3);
   }
   else
   {
      _root.All_HfRly_Mc.btn_tab5_mc.gotoAndStop(7);
   }
   _root.startBtnInterval(this,"fc_btn_HfRlyMsgTab5ReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfRly_Mc.btn_tab5_mc;
}
function fc_btn_HfRlyMsgTab5ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfRly_Mc.btn_tab5_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfRlyUpdBtn();
   fc_com_HfRlyUpdSts();
}
function fc_btn_HfRlyMsgTab6PressHdlr()
{
   if(Number(bf_sts_HfRly.STUP_HFRLY_BTN_SRCTAB6) < DRW_STRATR_LNML)
   {
      MFExt.command(BID_MAILREAD_TXTRSCR6,0);
   }
   else
   {
      MFExt.command(BID_MAILREAD_TXTLSCR6,0);
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfRly_Mc.btn_tab6_mc.tdn == ON)
   {
      return undefined;
   }
   if(Number(bf_sts_HfRly.STUP_HFRLY_BTN_SRCTAB6) < DRW_STRATR_LNML)
   {
      _root.All_HfRly_Mc.btn_tab6_mc.gotoAndStop(3);
   }
   else
   {
      _root.All_HfRly_Mc.btn_tab6_mc.gotoAndStop(7);
   }
   _root.startBtnInterval(this,"fc_btn_HfRlyMsgTab6ReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfRly_Mc.btn_tab6_mc;
}
function fc_btn_HfRlyMsgTab6ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfRly_Mc.btn_tab6_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfRlyUpdBtn();
   fc_com_HfRlyUpdSts();
}
function fc_btn_HfRlyMsgLstUpPressHdlr()
{
   MFExt.command(BID_MAILREAD_MESSCRPRE,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfRly_Mc.btn_lstUp_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfRly_Mc.fc_mcp_HfpMailRlyMsgLstUpChgCol(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_HfRlyMsgLstUpReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfRly_Mc.btn_lstUp_mc;
}
function fc_btn_HfRlyMsgLstUpReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfRly_Mc.btn_lstUp_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfRlyUpdBtn();
   fc_com_HfRlyUpdSts();
}
function fc_btn_HfRlyMsgLstDnPressHdlr()
{
   MFExt.command(BID_MAILREAD_MESSCRNXT,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfRly_Mc.btn_lstDn_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfRly_Mc.fc_mcp_HfpMailRlyMsgLstDnChgCol(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_HfRlyMsgLstDnReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfRly_Mc.btn_lstDn_mc;
}
function fc_btn_HfRlyMsgLstDnReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfRly_Mc.btn_lstDn_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfRlyUpdBtn();
   fc_com_HfRlyUpdSts();
}
function fc_btn_HfRlyMsgEditPressHdlr()
{
   MFExt.command(BID_MAILREAD_EDIT,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfRly_Mc.btn_edit_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfRly_Mc.fc_mcp_HfpMailRlyMsgEditChgCol(_global.nBtnPress);
   _root.All_HfRly_Mc.btn_edit_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_HfRlyMsgEditReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfRly_Mc.btn_edit_mc;
}
function fc_btn_HfRlyMsgEditReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfRly_Mc.btn_edit_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfRlyUpdBtn();
   fc_com_HfRlyUpdSts();
}
function fc_btn_HfRlyMsgSendPressHdlr()
{
   MFExt.command(BID_MAILREAD_SEND,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfRly_Mc.btn_send_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfRly_Mc.fc_mcp_HfpMailRlyMsgSendChgCol(_global.nBtnPress);
   _root.All_HfRly_Mc.btn_send_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_HfRlyMsgSendReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfRly_Mc.btn_send_mc;
}
function fc_btn_HfRlyMsgSendReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfRly_Mc.btn_send_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfRlyUpdBtn();
   fc_com_HfRlyUpdSts();
}
function fc_btn_HfRlyMsgFreePressHdlr()
{
   MFExt.command(BID_MAILREAD_FREE,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfRly_Mc.btn_free_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfRly_Mc.btn_free_mc.gotoAndStop(_global.nBtnPress);
   _root.All_HfRly_Mc.btn_free_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_HfRlyMsgFreeReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfRly_Mc.btn_free_mc;
}
function fc_btn_HfRlyMsgFreeReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfRly_Mc.btn_free_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfRlyUpdBtn();
   fc_com_HfRlyUpdSts();
}
function fc_btn_HfRlyBackPressHdlr()
{
   MFExt.command(BID_MAILREAD_BACK,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfRly_Mc.btn_back_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfRly_Mc.btn_back_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_HfRlyBackReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfRly_Mc.btn_back_mc;
}
function fc_btn_HfRlyBackReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfRly_Mc.btn_back_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfRlyUpdBtn();
   fc_com_HfRlyUpdSts();
}
function fc_btn_HfpSrcBarPressHdlr()
{
   MFExt.command(BID_MAILREAD_MESSCRBAR);
}
