function fc_btn_VtrSetAspPressHdlr()
{
   MFExt.command(BID_EXS_ASP);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Vtr_Setting_Mc.btn_aspect_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Vtr_Setting_Mc.btn_aspect_mc.gotoAndStop(_global.nBtnPress);
   _root.Vtr_Setting_Mc.btn_aspect_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_VtrSetAspReleaseHdlr",null);
   _root.tsw_inp = _root.Vtr_Setting_Mc.btn_aspect_mc;
}
function fc_btn_VtrSetAspReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Vtr_Setting_Mc.btn_aspect_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_VtrSet1UpdSts();
}
function fc_btn_VtrSetNmlPressHdlr()
{
   MFExt.command(BID_EXS_NML);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Vtr_Setting_Mc.btn_normal_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Vtr_Setting_Mc.btn_normal_mc.gotoAndStop(_global.nBtnPress);
   _root.Vtr_Setting_Mc.btn_normal_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_VtrSetNmlReleaseHdlr",null);
   _root.tsw_inp = _root.Vtr_Setting_Mc.btn_normal_mc;
}
function fc_btn_VtrSetNmlReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Vtr_Setting_Mc.btn_normal_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_VtrSet2UpdSts();
}
function fc_btn_VtrSetWid1PressHdlr()
{
   MFExt.command(BID_EXS_WID1);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Usv_Setting_Mc.btn_wide1_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Vtr_Setting_Mc.btn_wide1_mc.gotoAndStop(_global.nBtnPress);
   _root.Vtr_Setting_Mc.btn_wide1_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_VtrSetWid1ReleaseHdlr",null);
   _root.tsw_inp = _root.Vtr_Setting_Mc.btn_wide1_mc;
}
function fc_btn_VtrSetWid1ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Usv_Setting_Mc.btn_wide1_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_VtrSet2UpdSts();
}
function fc_btn_VtrSetWid2PressHdlr()
{
   MFExt.command(BID_EXS_WID2);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Usv_Setting_Mc.btn_wide2_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Vtr_Setting_Mc.btn_wide2_mc.gotoAndStop(_global.nBtnPress);
   _root.Vtr_Setting_Mc.btn_wide2_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_VtrSetWid2ReleaseHdlr",null);
   _root.tsw_inp = _root.Vtr_Setting_Mc.btn_wide2_mc;
}
function fc_btn_VtrSetWid2ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Vtr_Setting_Mc.btn_wide2_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_VtrSet2UpdSts();
}
function fc_btn_VtrSetBckPressHdlr()
{
   MFExt.command(BID_EXS_BACK);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Vtr_Setting_Mc.btn_back_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Vtr_Setting_Mc.btn_back_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_VtrSetBckReleaseHdlr",null);
   _root.tsw_inp = _root.Vtr_Setting_Mc.btn_back_mc;
}
function fc_btn_VtrSetBckReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Vtr_Setting_Mc.btn_back_mc.tdn == ON)
   {
      return undefined;
   }
   switch(nCurrentMode)
   {
      case N_MODE_VTRSET1:
         fc_com_VtrSet1UpdSts();
         return;
      case N_MODE_VTRSET2:
         fc_com_VtrSet2UpdSts();
         return;
      default:
         return;
   }
}
