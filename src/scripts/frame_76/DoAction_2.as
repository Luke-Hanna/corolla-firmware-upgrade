function fc_btn_HfConCanPressHdlr()
{
   MFExt.command(BID_BTHF_CANCEL,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfCon_Mc.btn_cancel_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfCon_Mc.fc_mcp_CancelChgCol(_global.nBtnPress);
   _root.All_HfCon_Mc.btn_cancel_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_HfConCanReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfCon_Mc.btn_cancel_mc;
}
function fc_btn_HfConCanReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfCon_Mc.btn_cancel_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfCon_Mc.fc_mcp_CancelChgCol(_global.nBtnNormal);
   _root.All_HfCon_Mc.btn_cancel_mc.btn_text.textColor = N_TXTCOLOR_WHITE;
}
