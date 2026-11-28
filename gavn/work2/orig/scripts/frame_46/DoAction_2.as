function fc_btn_XmSetClosePressHdlr()
{
   MFExt.command(_root.BID_XMSET_BACK,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Xm_Setting_Mc.btn_close_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Xm_Setting_Mc.fc_mcp_CloseChgCol(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_XmSetCloseReleaseHdlr",null);
   _root.tsw_inp = _root.Xm_Setting_Mc.btn_close_mc;
}
function fc_btn_XmSetCloseReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.Xm_Setting_Mc.btn_close_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_SatSetUpdBtn();
   fc_com_SatSetUpdSts();
}
function fc_btn_XmSetBackPressHdlr()
{
   MFExt.command(_root.BID_XMSET_BACK,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Xm_Setting_Mc.btn_back_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Xm_Setting_Mc.fc_mcp_BackChgCol(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_XmSetBackReleaseHdlr",null);
   _root.tsw_inp = _root.Xm_Setting_Mc.btn_back_mc;
}
function fc_btn_XmSetBackReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.Xm_Setting_Mc.btn_back_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_SatSetUpdBtn();
   fc_com_SatSetUpdSts();
}
function fc_btn_XmSetParentalLockPressHdlr()
{
   MFExt.command(_root.BID_XMSET_PARLOCK,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Xm_Setting_Mc.btn_parentalLock_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Xm_Setting_Mc.fc_mcp_PareLockChgCol(_global.nBtnPress);
   _root.Xm_Setting_Mc.btn_parentalLock_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_XmSetParentalLockReleaseHdlr",null);
   _root.tsw_inp = _root.Xm_Setting_Mc.btn_parentalLock_mc;
}
function fc_btn_XmSetParentalLockReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.Xm_Setting_Mc.btn_parentalLock_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_SatSetUpdBtn();
   fc_com_SatSetUpdSts();
}
function fc_btn_XmSetLockUnlockPressHdlr()
{
   if(bf_sts_SatSet.STUP_XMSET_STS_LOCKSTS == 1)
   {
      MFExt.command(_root.BID_XMSET_LOCK,0);
   }
   else if(bf_sts_SatSet.STUP_XMSET_STS_LOCKSTS == 0)
   {
      MFExt.command(_root.BID_XMSET_UNLOCK,0);
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Xm_Setting_Mc.btn_lockUnlock_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Xm_Setting_Mc.fc_mcp_LockUnLockChgCol(_global.nBtnPress);
   _root.Xm_Setting_Mc.btn_lockUnlock_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_XmSetLockUnlockReleaseHdlr",null);
   _root.tsw_inp = _root.Xm_Setting_Mc.btn_lockUnlock_mc;
}
function fc_btn_XmSetLockUnlockReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.Xm_Setting_Mc.btn_lockUnlock_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_SatSetUpdBtn();
   fc_com_SatSetUpdSts();
}
function fc_btn_XmSetAllUnlockPressHdlr()
{
   MFExt.command(_root.BID_XMSET_ALLUNLOCK,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Xm_Setting_Mc.btn_allunlock_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Xm_Setting_Mc.fc_mcp_AllUnLockChgCol(_global.nBtnPress);
   _root.Xm_Setting_Mc.btn_allunlock_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_XmSetAllUnlockReleaseHdlr",null);
   _root.tsw_inp = _root.Xm_Setting_Mc.btn_allunlock_mc;
}
function fc_btn_XmSetAllUnlockReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.Xm_Setting_Mc.btn_allunlock_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_SatSetUpdBtn();
   fc_com_SatSetUpdSts();
}
function fc_btn_XmSetBsPressHdlr()
{
   MFExt.command(_root.BID_XM_BS,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Xm_Setting_Mc.btn_bs_mc.tdn == ON)
   {
   }
   _root.Xm_Setting_Mc.fc_mcp_BSChgCol(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_XmSetBsReleaseHdlr",null);
   _root.tsw_inp = _root.Xm_Setting_Mc.btn_bs_mc;
}
function fc_btn_XmSetBsReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.Xm_Setting_Mc.btn_bs_mc.tdn == ON)
   {
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_SatSetUpdBtn();
   fc_com_SatSetUpdSts();
}
function fc_btn_XmSetDonePressHdlr()
{
   MFExt.command(_root.BID_XM_DONE,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Xm_Setting_Mc.btn_done_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Xm_Setting_Mc.fc_mcp_DoneChgCol(_global.nBtnPress);
   _root.Xm_Setting_Mc.btn_done_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_XmSetDoneReleaseHdlr",null);
   _root.tsw_inp = _root.Xm_Setting_Mc.btn_done_mc;
}
function fc_btn_XmSetDoneReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.Xm_Setting_Mc.btn_done_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_SatSetUpdBtn();
   fc_com_SatSetUpdSts();
}
function fc_btn_XmSetScrollUpPressHdlr()
{
   MFExt.command(_root.BID_XM_LSTUP,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Xm_Setting_Mc.btn_scrlup_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Xm_Setting_Mc.fc_mcp_LstUpChgCol(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_XmSetScrollUpReleaseHdlr",null);
   _root.tsw_inp = _root.Xm_Setting_Mc.btn_scrlup_mc;
}
function fc_btn_XmSetScrollUpReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.Xm_Setting_Mc.btn_scrlup_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_SatSetUpdBtn();
   fc_com_SatSetUpdSts();
}
function fc_btn_XmSetScrollDownPressHdlr()
{
   MFExt.command(_root.BID_XM_LSTDN,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Xm_Setting_Mc.btn_scrldwn_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Xm_Setting_Mc.fc_mcp_LstDownChgCol(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_XmSetScrollDownReleaseHdlr",null);
   _root.tsw_inp = _root.Xm_Setting_Mc.btn_scrldwn_mc;
}
function fc_btn_XmSetScrollDownReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.Xm_Setting_Mc.btn_scrldwn_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_SatSetUpdBtn();
   fc_com_SatSetUpdSts();
}
function fc_btn_Num1PressHdlr()
{
   MFExt.command(_root.BID_XM_KEY1,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Xm_Setting_Mc.btn_dig1_mc.tdn == ON)
   {
      return undefined;
   }
   _root.tsw_inp = _root.Xm_Setting_Mc.btn_dig1_mc;
   _root.Xm_Setting_Mc.fc_mcp_Num1ChgCol(2);
   _root.Xm_Setting_Mc.btn_dig1_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_Num1ReleaseHdlr",null);
}
function fc_btn_Num1ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Xm_Setting_Mc.btn_dig1_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_SatSetUpdBtn();
   fc_com_SatSetUpdSts();
}
function fc_btn_Num2PressHdlr()
{
   MFExt.command(_root.BID_XM_KEY2,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Xm_Setting_Mc.btn_dig2_mc.tdn == ON)
   {
      return undefined;
   }
   _root.tsw_inp = _root.Xm_Setting_Mc.btn_dig2_mc;
   _root.Xm_Setting_Mc.fc_mcp_Num2ChgCol(2);
   _root.Xm_Setting_Mc.btn_dig2_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_Num2ReleaseHdlr",null);
}
function fc_btn_Num2ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Xm_Setting_Mc.btn_dig2_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_SatSetUpdBtn();
   fc_com_SatSetUpdSts();
}
function fc_btn_Num3PressHdlr()
{
   MFExt.command(_root.BID_XM_KEY3,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Xm_Setting_Mc.btn_dig3_mc.tdn == ON)
   {
      return undefined;
   }
   _root.tsw_inp = _root.Xm_Setting_Mc.btn_dig3_mc;
   _root.Xm_Setting_Mc.fc_mcp_Num3ChgCol(2);
   _root.Xm_Setting_Mc.btn_dig3_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_Num3ReleaseHdlr",null);
}
function fc_btn_Num3ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Xm_Setting_Mc.btn_dig3_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_SatSetUpdBtn();
   fc_com_SatSetUpdSts();
}
function fc_btn_Num4PressHdlr()
{
   MFExt.command(_root.BID_XM_KEY4,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Xm_Setting_Mc.btn_dig4_mc.tdn == ON)
   {
      return undefined;
   }
   _root.tsw_inp = _root.Xm_Setting_Mc.btn_dig4_mc;
   _root.Xm_Setting_Mc.fc_mcp_Num4ChgCol(2);
   _root.Xm_Setting_Mc.btn_dig4_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_Num4ReleaseHdlr",null);
}
function fc_btn_Num4ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Xm_Setting_Mc.btn_dig4_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_SatSetUpdBtn();
   fc_com_SatSetUpdSts();
}
function fc_btn_Num5PressHdlr()
{
   MFExt.command(_root.BID_XM_KEY5,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Xm_Setting_Mc.btn_dig5_mc.tdn == ON)
   {
      return undefined;
   }
   _root.tsw_inp = _root.Xm_Setting_Mc.btn_dig5_mc;
   _root.Xm_Setting_Mc.fc_mcp_Num5ChgCol(2);
   _root.Xm_Setting_Mc.btn_dig5_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_Num5ReleaseHdlr",null);
}
function fc_btn_Num5ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Xm_Setting_Mc.btn_dig5_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_SatSetUpdBtn();
   fc_com_SatSetUpdSts();
}
function fc_btn_Num6PressHdlr()
{
   MFExt.command(_root.BID_XM_KEY6,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Xm_Setting_Mc.btn_dig6_mc.tdn == ON)
   {
      return undefined;
   }
   _root.tsw_inp = _root.Xm_Setting_Mc.btn_dig6_mc;
   _root.Xm_Setting_Mc.fc_mcp_Num6ChgCol(2);
   _root.Xm_Setting_Mc.btn_dig6_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_Num6ReleaseHdlr",null);
}
function fc_btn_Num6ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Xm_Setting_Mc.btn_dig6_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_SatSetUpdBtn();
   fc_com_SatSetUpdSts();
}
function fc_btn_Num7PressHdlr()
{
   MFExt.command(_root.BID_XM_KEY7,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Xm_Setting_Mc.btn_dig7_mc.tdn == ON)
   {
      return undefined;
   }
   _root.tsw_inp = _root.Xm_Setting_Mc.btn_dig7_mc;
   _root.Xm_Setting_Mc.fc_mcp_Num7ChgCol(2);
   _root.Xm_Setting_Mc.btn_dig7_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_Num7ReleaseHdlr",null);
}
function fc_btn_Num7ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Xm_Setting_Mc.btn_dig7_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_SatSetUpdBtn();
   fc_com_SatSetUpdSts();
}
function fc_btn_Num8PressHdlr()
{
   MFExt.command(_root.BID_XM_KEY8,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Xm_Setting_Mc.btn_dig8_mc.tdn == ON)
   {
      return undefined;
   }
   _root.tsw_inp = _root.Xm_Setting_Mc.btn_dig8_mc;
   _root.Xm_Setting_Mc.fc_mcp_Num8ChgCol(2);
   _root.Xm_Setting_Mc.btn_dig8_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_Num8ReleaseHdlr",null);
}
function fc_btn_Num8ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Xm_Setting_Mc.btn_dig8_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_SatSetUpdBtn();
   fc_com_SatSetUpdSts();
}
function fc_btn_Num9PressHdlr()
{
   MFExt.command(_root.BID_XM_KEY9,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Xm_Setting_Mc.btn_dig9_mc.tdn == ON)
   {
      return undefined;
   }
   _root.tsw_inp = _root.Xm_Setting_Mc.btn_dig9_mc;
   _root.Xm_Setting_Mc.fc_mcp_Num9ChgCol(2);
   _root.Xm_Setting_Mc.btn_dig9_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_Num9ReleaseHdlr",null);
}
function fc_btn_Num9ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Xm_Setting_Mc.btn_dig9_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_SatSetUpdBtn();
   fc_com_SatSetUpdSts();
}
function fc_btn_Num0PressHdlr()
{
   MFExt.command(_root.BID_XM_KEY0,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Xm_Setting_Mc.btn_dig0_mc.tdn == ON)
   {
      return undefined;
   }
   _root.tsw_inp = _root.Xm_Setting_Mc.btn_dig0_mc;
   _root.Xm_Setting_Mc.fc_mcp_Num0ChgCol(2);
   _root.Xm_Setting_Mc.btn_dig0_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_Num0ReleaseHdlr",null);
}
function fc_btn_Num0ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Xm_Setting_Mc.btn_dig0_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_SatSetUpdBtn();
   fc_com_SatSetUpdSts();
}
function fc_btn_Lst0PressHdlr()
{
   MFExt.command(_root.BID_XM_PCH1,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Xm_Setting_Mc.btn_lst0_mc.tdn == ON)
   {
      return undefined;
   }
   _root.tsw_inp = _root.Xm_Setting_Mc.btn_lst0_mc;
   _root.Xm_Setting_Mc.fc_mcp_PressLstBtn(0,2);
   _root.Xm_Setting_Mc.btn_lst0_mc.Num_Text.textColor = N_TXTCOLOR_BLACK;
   _root.Xm_Setting_Mc.btn_lst0_mc.Word_Text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_Lst0ReleaseHdlr",null);
}
function fc_btn_Lst0ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Xm_Setting_Mc.btn_lst0_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_SatSetUpdBtn();
   fc_com_SatSetUpdSts();
}
function fc_btn_Lst1PressHdlr()
{
   MFExt.command(_root.BID_XM_PCH2,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Xm_Setting_Mc.btn_lst1_mc.tdn == ON)
   {
      return undefined;
   }
   _root.tsw_inp = _root.Xm_Setting_Mc.btn_lst1_mc;
   _root.Xm_Setting_Mc.fc_mcp_PressLstBtn(1,2);
   _root.Xm_Setting_Mc.btn_lst1_mc.Num_Text.textColor = N_TXTCOLOR_BLACK;
   _root.Xm_Setting_Mc.btn_lst1_mc.Word_Text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_Lst1ReleaseHdlr",null);
}
function fc_btn_Lst1ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Xm_Setting_Mc.btn_lst1_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_SatSetUpdBtn();
   fc_com_SatSetUpdSts();
}
function fc_btn_Lst2PressHdlr()
{
   MFExt.command(_root.BID_XM_PCH3,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Xm_Setting_Mc.btn_lst2_mc.tdn == ON)
   {
      return undefined;
   }
   _root.tsw_inp = _root.Xm_Setting_Mc.btn_lst2_mc;
   _root.Xm_Setting_Mc.fc_mcp_PressLstBtn(2,2);
   _root.Xm_Setting_Mc.btn_lst2_mc.Num_Text.textColor = N_TXTCOLOR_BLACK;
   _root.Xm_Setting_Mc.btn_lst2_mc.Word_Text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_Lst2ReleaseHdlr",null);
}
function fc_btn_Lst2ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Xm_Setting_Mc.btn_lst2_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_SatSetUpdBtn();
   fc_com_SatSetUpdSts();
}
function fc_btn_Lst3PressHdlr()
{
   MFExt.command(_root.BID_XM_PCH4,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Xm_Setting_Mc.btn_lst3_mc.tdn == ON)
   {
      return undefined;
   }
   _root.tsw_inp = _root.Xm_Setting_Mc.btn_lst3_mc;
   _root.Xm_Setting_Mc.fc_mcp_PressLstBtn(3,2);
   _root.Xm_Setting_Mc.btn_lst3_mc.Num_Text.textColor = N_TXTCOLOR_BLACK;
   _root.Xm_Setting_Mc.btn_lst3_mc.Word_Text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_Lst3ReleaseHdlr",null);
}
function fc_btn_Lst3ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Xm_Setting_Mc.btn_lst3_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_SatSetUpdBtn();
   fc_com_SatSetUpdSts();
}
function fc_btn_Lst4PressHdlr()
{
   MFExt.command(_root.BID_XM_PCH5,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Xm_Setting_Mc.btn_lst4_mc.tdn == ON)
   {
      return undefined;
   }
   _root.tsw_inp = _root.Xm_Setting_Mc.btn_lst4_mc;
   _root.Xm_Setting_Mc.fc_mcp_PressLstBtn(4,2);
   _root.Xm_Setting_Mc.btn_lst4_mc.Num_Text.textColor = N_TXTCOLOR_BLACK;
   _root.Xm_Setting_Mc.btn_lst4_mc.Word_Text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_Lst4ReleaseHdlr",null);
}
function fc_btn_Lst4ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Xm_Setting_Mc.btn_lst4_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_SatSetUpdBtn();
   fc_com_SatSetUpdSts();
}
function fc_btn_Lst5PressHdlr()
{
   MFExt.command(_root.BID_XM_PCH6,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Xm_Setting_Mc.btn_lst5_mc.tdn == ON)
   {
      return undefined;
   }
   _root.tsw_inp = _root.Xm_Setting_Mc.btn_lst5_mc;
   _root.Xm_Setting_Mc.fc_mcp_PressLstBtn(5,2);
   _root.Xm_Setting_Mc.btn_lst5_mc.Num_Text.textColor = N_TXTCOLOR_BLACK;
   _root.Xm_Setting_Mc.btn_lst5_mc.Word_Text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_Lst5ReleaseHdlr",null);
}
function fc_btn_Lst5ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Xm_Setting_Mc.btn_lst4_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_SatSetUpdBtn();
   fc_com_SatSetUpdSts();
}
function fc_btn_SrcBarPressHdlr()
{
   MFExt.command(_root.BID_XM_SCRBAR,0);
}
