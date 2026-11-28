function fc_btn_FmSetClsPressHdlr()
{
   MFExt.command(BID_FMSET_BAK);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Fm_Setting_Mc.btn_close_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Fm_Setting_Mc.btn_close_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_FmSetClsReleaseHdlr",null);
   _root.tsw_inp = _root.Fm_Setting_Mc.btn_close_mc;
}
function fc_btn_FmSetClsReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Fm_Setting_Mc.btn_close_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_FmSetUpdSts();
}
function fc_btn_FmSetBakPressHdlr()
{
   MFExt.command(BID_FMSET_BAK);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Fm_Setting_Mc.btn_back_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Fm_Setting_Mc.btn_back_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_FmSetBakReleaseHdlr",null);
   _root.tsw_inp = _root.Fm_Setting_Mc.btn_back_mc;
}
function fc_btn_FmSetBakReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Fm_Setting_Mc.btn_back_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_FmSetUpdSts();
}
function fc_btn_FmSetAutpPressHdlr()
{
   MFExt.command(BID_FMSET_AUTP);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Fm_Setting_Mc.btn_autoP_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Fm_Setting_Mc.btn_autoP_mc.gotoAndStop(_global.nBtnPress);
   _root.Fm_Setting_Mc.btn_autoP_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_FmSetAutpReleaseHdlr",null);
   _root.tsw_inp = _root.Fm_Setting_Mc.btn_autoP_mc;
}
function fc_btn_FmSetAutpReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Fm_Setting_Mc.btn_autoP_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_FmSetUpdSts();
}
function fc_btn_FmSetRidPressHdlr()
{
   MFExt.command(BID_FMSET_RDOID);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Fm_Setting_Mc.btn_radioId_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Fm_Setting_Mc.btn_radioId_mc.gotoAndStop(_global.nBtnPress);
   _root.Fm_Setting_Mc.btn_radioId_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_FmSetRidReleaseHdlr",null);
   _root.tsw_inp = _root.Fm_Setting_Mc.btn_radioId_mc;
}
function fc_btn_FmSetRidReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Fm_Setting_Mc.btn_radioId_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_FmSetUpdSts();
}
function fc_btn_FmSetAllPressHdlr()
{
   MFExt.command(BID_FMSET_AUT1);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Fm_Setting_Mc.btn_ALL_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Fm_Setting_Mc.btn_ALL_mc.gotoAndStop(_global.nBtnPress);
   _root.Fm_Setting_Mc.btn_ALL_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_FmSetAllReleaseHdlr",null);
   _root.tsw_inp = _root.Fm_Setting_Mc.btn_ALL_mc;
}
function fc_btn_FmSetAllReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Fm_Setting_Mc.btn_ALL_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_FmSetUpdSts();
}
function fc_btn_FmSetHdPressHdlr()
{
   MFExt.command(BID_FMSET_AUT2);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Fm_Setting_Mc.btn_HD_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Fm_Setting_Mc.btn_HD_mc.gotoAndStop(_global.nBtnPress);
   _root.Fm_Setting_Mc.btn_HD_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_FmSetHdReleaseHdlr",null);
   _root.tsw_inp = _root.Fm_Setting_Mc.btn_HD_mc;
}
function fc_btn_FmSetHdReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Fm_Setting_Mc.btn_HD_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_FmSetUpdSts();
}
function fc_btn_FmSetAnaPressHdlr()
{
   MFExt.command(BID_FMSET_OFF);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Fm_Setting_Mc.btn_ANALOG_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Fm_Setting_Mc.btn_ANALOG_mc.gotoAndStop(_global.nBtnPress);
   _root.Fm_Setting_Mc.btn_ANALOG_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_FmSetAnaReleaseHdlr",null);
   _root.tsw_inp = _root.Fm_Setting_Mc.btn_ANALOG_mc;
}
function fc_btn_FmSetAnaReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Fm_Setting_Mc.btn_ANALOG_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_FmSetUpdSts();
}
