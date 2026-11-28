function fc_btn_InVerBckPressHdlr()
{
   MFExt.command(BID_INFO_BACK);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info2_Setting_Mc.btn_back_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info2_Setting_Mc.btn_back_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_InVerBckReleaseHdlr",null);
   _root.tsw_inp = _root.Info2_Setting_Mc.btn_back_mc;
}
function fc_btn_InVerBckReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info2_Setting_Mc.btn_back_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_InVerUpdChk();
}
function fc_btn_InMapBckPressHdlr()
{
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info2_Setting_Mc.btn_map_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info2_Setting_Mc.btn_map_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_InVerBckReleaseHdlr",null);
   _root.tsw_inp = _root.Info2_Setting_Mc.btn_map_mc;
}
function fc_btn_InVerMapReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info2_Setting_Mc.btn_map_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_InVerUpdChk();
}
