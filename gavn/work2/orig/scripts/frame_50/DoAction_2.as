function fc_btn_BtaSetClosePressHdlr()
{
   MFExt.command(BID_BTAUDIOSET_BACK,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Bta_Setting_Mc.btn_close_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Bta_Setting_Mc.fc_mcp_BtaSetCloseChgCol(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_BtaSetCloseReleaseHdlr",null);
   _root.tsw_inp = _root.Bta_Setting_Mc.btn_close_mc;
}
function fc_btn_BtaSetCloseReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Bta_Setting_Mc.btn_close_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_BtaSetUpdBtn();
   fc_com_BtaSetUpdSts();
}
function fc_btn_BtaSetRptOnPressHdlr()
{
   MFExt.command(BID_BTAUDIOSET_REPON,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Bta_Setting_Mc.btn_RptOn_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Bta_Setting_Mc.fc_mcp_BtaSetRptOnChgCol(_global.nBtnPress);
   _root.Bta_Setting_Mc.btn_RptOn_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_BtaSetRptOnReleaseHdlr",null);
   _root.tsw_inp = _root.Bta_Setting_Mc.btn_RptOn_mc;
}
function fc_btn_BtaSetRptOnReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Bta_Setting_Mc.btn_RptOn_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_BtaSetUpdBtn();
   fc_com_BtaSetUpdSts();
}
function fc_btn_BtaSetRptOffPressHdlr()
{
   MFExt.command(BID_BTAUDIOSET_REPOFF,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Bta_Setting_Mc.btn_RptOff_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Bta_Setting_Mc.fc_mcp_BtaSetRptOffChgCol(_global.nBtnPress);
   _root.Bta_Setting_Mc.btn_RptOff_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_BtaSetRptOffReleaseHdlr",null);
   _root.tsw_inp = _root.Bta_Setting_Mc.btn_RptOff_mc;
}
function fc_btn_BtaSetRptOffReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Bta_Setting_Mc.btn_RptOff_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_BtaSetUpdBtn();
   fc_com_BtaSetUpdSts();
}
function fc_btn_BtaSetRadOnPressHdlr()
{
   MFExt.command(BID_BTAUDIOSET_RANDON,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Bta_Setting_Mc.btn_RadOn_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Bta_Setting_Mc.fc_mcp_BtaSetRadOnChgCol(_global.nBtnPress);
   _root.Bta_Setting_Mc.btn_RadOn_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_BtaSetRadOnReleaseHdlr",null);
   _root.tsw_inp = _root.Bta_Setting_Mc.btn_RadOn_mc;
}
function fc_btn_BtaSetRadOnReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Bta_Setting_Mc.btn_RadOn_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_BtaSetUpdBtn();
   fc_com_BtaSetUpdSts();
}
function fc_btn_BtaSetRadOffPressHdlr()
{
   MFExt.command(BID_BTAUDIOSET_RANDOFF,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Bta_Setting_Mc.btn_RadOff_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Bta_Setting_Mc.fc_mcp_BtaSetRadOffChgCol(_global.nBtnPress);
   _root.Bta_Setting_Mc.btn_RadOff_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_BtaSetRadOffReleaseHdlr",null);
   _root.tsw_inp = _root.Bta_Setting_Mc.btn_RadOff_mc;
}
function fc_btn_BtaSetRadOffReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Bta_Setting_Mc.btn_RadOff_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_BtaSetUpdBtn();
   fc_com_BtaSetUpdSts();
}
function fc_btn_BtaSetAtOnPressHdlr()
{
   MFExt.command(BID_BTAUDIOSET_AUTOON,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Bta_Setting_Mc.btn_AtOn_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Bta_Setting_Mc.fc_mcp_BtaSetAtOnChgCol(_global.nBtnPress);
   _root.Bta_Setting_Mc.btn_AtOn_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_BtaSetAtOnReleaseHdlr",null);
   _root.tsw_inp = _root.Bta_Setting_Mc.btn_AtOn_mc;
}
function fc_btn_BtaSetAtOnReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Bta_Setting_Mc.btn_AtOn_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_BtaSetUpdBtn();
   fc_com_BtaSetUpdSts();
}
function fc_btn_BtaSetAtOffPressHdlr()
{
   MFExt.command(BID_BTAUDIOSET_AUTOOFF,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Bta_Setting_Mc.btn_AtOff_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Bta_Setting_Mc.fc_mcp_BtaSetAtOffChgCol(_global.nBtnPress);
   _root.Bta_Setting_Mc.btn_AtOff_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_BtaSetAtOffReleaseHdlr",null);
   _root.tsw_inp = _root.Bta_Setting_Mc.btn_AtOff_mc;
}
function fc_btn_BtaSetAtOffReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Bta_Setting_Mc.btn_AtOff_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_BtaSetUpdBtn();
   fc_com_BtaSetUpdSts();
}
function fc_btn_BtaSetBtOnPressHdlr()
{
   MFExt.command(BID_BTAUDIOSET_BTON,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Bta_Setting_Mc.btn_BtOn_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Bta_Setting_Mc.fc_mcp_BtaSetBtOnChgCol(_global.nBtnPress);
   _root.Bta_Setting_Mc.btn_BtOn_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_BtaSetBtOnReleaseHdlr",null);
   _root.tsw_inp = _root.Bta_Setting_Mc.btn_BtOn_mc;
}
function fc_btn_BtaSetBtOnReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Bta_Setting_Mc.btn_BtOn_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_BtaSetUpdBtn();
   fc_com_BtaSetUpdSts();
}
function fc_btn_BtaSetBtOffPressHdlr()
{
   MFExt.command(BID_BTAUDIOSET_BTOFF,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Bta_Setting_Mc.btn_BtOff_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Bta_Setting_Mc.fc_mcp_BtaSetBtOffChgCol(_global.nBtnPress);
   _root.Bta_Setting_Mc.btn_BtOff_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_BtaSetBtOffReleaseHdlr",null);
   _root.tsw_inp = _root.Bta_Setting_Mc.btn_BtOff_mc;
}
function fc_btn_BtaSetBtOffReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Bta_Setting_Mc.btn_BtOff_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_BtaSetUpdBtn();
   fc_com_BtaSetUpdSts();
}
function fc_btn_BtaSetConnectPressHdlr()
{
   MFExt.command(BID_BTAUDIOSET_CONNECTION,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Bta_Setting_Mc.btn_connection_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Bta_Setting_Mc.fc_mcp_BtaSetConnectChgCol(_global.nBtnPress);
   _root.Bta_Setting_Mc.btn_connection_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_BtaSetConnectReleaseHdlr",null);
   _root.tsw_inp = _root.Bta_Setting_Mc.btn_connection_mc;
}
function fc_btn_BtaSetConnectReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Bta_Setting_Mc.btn_connection_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_BtaSetUpdBtn();
   fc_com_BtaSetUpdSts();
}
function fc_btn_BtaSetNonPressHdlr()
{
   MFExt.command("00000");
}
