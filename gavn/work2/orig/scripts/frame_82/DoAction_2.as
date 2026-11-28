function fc_btn_HfpSetBckPressHdlr()
{
   MFExt.command(BID_MAILREADSET_BACK);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfmSet_Mc.btn_back_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfmSet_Mc.btn_back_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_HfpSetBckReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfmSet_Mc.btn_back_mc;
}
function fc_btn_HfpSetBckReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfmSet_Mc.btn_back_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfmSetUpdBtn();
   fc_com_HfmSetUpdSts();
}
function fc_btn_HfpSetTransOnPressHdlr()
{
   MFExt.command(BID_MAILREADSET_AUTOTRANSON,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfmSet_Mc.btn_transOn_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfmSet_Mc.fc_mcp_HfpMsgSetTransOnChgCol(_global.nBtnPress);
   _root.All_HfmSet_Mc.btn_transOn_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_HfpSetTransOnReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfmSet_Mc.btn_transOn_mc;
}
function fc_btn_HfpSetTransOnReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfmSet_Mc.btn_transOn_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfmSetUpdBtn();
   fc_com_HfmSetUpdSts();
}
function fc_btn_HfpSetTransOffPressHdlr()
{
   MFExt.command(BID_MAILREADSET_AUTOTRANSOFF,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfmSet_Mc.btn_transOff_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfmSet_Mc.fc_mcp_HfpMsgSetTransOffChgCol(_global.nBtnPress);
   _root.All_HfmSet_Mc.btn_transOff_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_HfpSetTransOffReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfmSet_Mc.btn_transOff_mc;
}
function fc_btn_HfpSetTransOffReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfmSet_Mc.btn_transOff_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfmSetUpdBtn();
   fc_com_HfmSetUpdSts();
}
function fc_btn_HfpSetPopOnPressHdlr()
{
   MFExt.command(BID_MAILREADSET_NEWACQON,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfmSet_Mc.btn_popOn_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfmSet_Mc.fc_mcp_HfpMsgSetPopOnChgCol(_global.nBtnPress);
   _root.All_HfmSet_Mc.btn_popOn_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_HfpSetPopOnReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfmSet_Mc.btn_popOn_mc;
}
function fc_btn_HfpSetPopOnReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfmSet_Mc.btn_popOn_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfmSetUpdBtn();
   fc_com_HfmSetUpdSts();
}
function fc_btn_HfpSetPopOffPressHdlr()
{
   MFExt.command(BID_MAILREADSET_NEWACQOFF,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfmSet_Mc.btn_popOff_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfmSet_Mc.fc_mcp_HfpMsgSetPopOffChgCol(_global.nBtnPress);
   _root.All_HfmSet_Mc.btn_popOff_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_HfpSetPopOffReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfmSet_Mc.btn_popOff_mc;
}
function fc_btn_HfpSetPopOffReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfmSet_Mc.btn_popOff_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfmSetUpdBtn();
   fc_com_HfmSetUpdSts();
}
function fc_btn_HfpSetAuRdOnPressHdlr()
{
   MFExt.command(BID_MAILREADSET_AUTOSETON,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfmSet_Mc.btn_auRdOn_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfmSet_Mc.fc_mcp_HfpMsgSetAuRdOnChgCol(_global.nBtnPress);
   _root.All_HfmSet_Mc.btn_auRdOn_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_HfpSetAuRdOnReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfmSet_Mc.btn_auRdOn_mc;
}
function fc_btn_HfpSetAuRdOnReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfmSet_Mc.btn_auRdOn_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfmSetUpdBtn();
   fc_com_HfmSetUpdSts();
}
function fc_btn_HfpSetAuRdOffPressHdlr()
{
   MFExt.command(BID_MAILREADSET_AUTOSETOFF,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfmSet_Mc.btn_auRdOff_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfmSet_Mc.fc_mcp_HfpMsgSetAuRdOffChgCol(_global.nBtnPress);
   _root.All_HfmSet_Mc.btn_auRdOff_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_HfpSetAuRdOffReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfmSet_Mc.btn_auRdOff_mc;
}
function fc_btn_HfpSetAuRdOffReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfmSet_Mc.btn_auRdOff_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfmSetUpdBtn();
   fc_com_HfmSetUpdSts();
}
function fc_btn_HfpMsgVolSetPressHdlr()
{
   MFExt.command(BID_MAILREADSET_VOLSET,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfmSet_Mc.btn_volume_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfmSet_Mc.btn_volume_mc.gotoAndStop(_global.nBtnPress);
   _root.All_HfmSet_Mc.btn_volume_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_HfpMsgVolSetReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfmSet_Mc.btn_volume_mc;
}
function fc_btn_HfpMsgVolSetReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfmSet_Mc.btn_volume_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfmSetUpdBtn();
   fc_com_HfmSetUpdSts();
}
function fc_btn_HfmVolDfltPressHdlr()
{
   MFExt.command(BID_MAILREADSET_DEFAULT);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfmSet_Mc.btn_default_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfmSet_Mc.btn_default_mc.gotoAndStop(_global.nBtnPress);
   _root.All_HfmSet_Mc.btn_default_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_HfmVolDfltReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfmSet_Mc.btn_default_mc;
}
function fc_btn_HfmVolDfltReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfmSet_Mc.btn_default_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfmSetUpdBtn();
   fc_com_HfmSetUpdSts();
}
