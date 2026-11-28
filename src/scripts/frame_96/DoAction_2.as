function fc_btn_HfCnfBackBtnPressHdlr()
{
   MFExt.command(_root.BID_BTHF_BACK,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfCnf_Mc.btn_back_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfCnf_Mc.fc_mcp_HfpBackChgCol(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_HfCnfBackBtnReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfCnf_Mc.btn_back_mc;
}
function fc_btn_HfCnfBackBtnReleaseHdlr()
{
   _root.tsw_inp = null;
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfCnf_Mc.btn_back_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_HfCnfUpdBtn();
   fc_com_HfCnfUpdSts();
}
function fc_btn_HfpHookBtnPressHdlr()
{
   MFExt.command(BID_BTHF_OFFHOOK,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Av_Mult_Mc.btn_offHook_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Av_Mult_Mc.fc_mcp_HfpOffHookChgCol(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_HfpHookBtnReleaseHdlr",null);
   _root.tsw_inp = _root.Av_Mult_Mc.btn_offHook_mc;
}
function fc_btn_HfpHookBtnReleaseHdlr()
{
   _root.tsw_inp = null;
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Av_Mult_Mc.btn_offHook_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_HfCnfUpdBtn();
   fc_com_HfCnfUpdSts();
}
function fc_btn_HfCnfDelBtnPressHdlr()
{
   MFExt.command(_root.BID_BTHF_DEL,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfCnf_Mc.btn_delete_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfCnf_Mc.btn_delete_mc.gotoAndStop(_global.nBtnPress);
   _root.All_HfCnf_Mc.btn_delete_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_HfCnfDelBtnReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfCnf_Mc.btn_delete_mc;
}
function fc_btn_HfCnfDelBtnReleaseHdlr()
{
   _root.tsw_inp = null;
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfCnf_Mc.btn_delete_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_HfCnfUpdBtn();
   fc_com_HfCnfUpdSts();
}
function fc_btn_HfpAddToDalBtnPressHdlr()
{
   MFExt.command(BID_BTHF_ADD,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfCnf_Mc.btn_addToSpdDial_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfCnf_Mc.fc_mcp_HfpAddToDalBtnChgCol(_global.nBtnPress);
   _root.All_HfCnf_Mc.btn_addToSpdDial_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_HfpAddToDalBtnReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfCnf_Mc.btn_addToSpdDial_mc;
}
function fc_btn_HfpAddToDalBtnReleaseHdlr()
{
   _root.tsw_inp = null;
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfCnf_Mc.btn_addToSpdDial_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_HfCnfUpdBtn();
   fc_com_HfCnfUpdSts();
}
