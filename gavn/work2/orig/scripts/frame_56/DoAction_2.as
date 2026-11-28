function fc_btn_VtrSetPressHdlr()
{
   MFExt.command(BID_EXT_SETTING);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Vtr_All_Mc.btn_setting_mc.tdn == ON)
   {
      return undefined;
   }
   __root.Vtr_All_Mc.btn_setting_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_VtrSetReleaseHdlr",null);
   _root.tsw_inp = _root.Vtr_All_Mc.btn_setting_mc;
}
function fc_btn_VtrSetReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Vtr_All_Mc.btn_setting_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_VtrUpdSts();
}
function fc_btn_VtrSmlWinPressHdlr()
{
   MFExt.command(BID_EXT_SMLWIN);
}
