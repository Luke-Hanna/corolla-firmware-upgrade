function fc_btn_AmSetClsPressHdlr()
{
   MFExt.command(BID_AMSET_BAK);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Am_Setting_Mc.btn_close_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Am_Setting_Mc.btn_close_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_AmSetClsReleaseHdlr",null);
   _root.tsw_inp = _root.Am_Setting_Mc.btn_close_mc;
}
function fc_btn_AmSetClsReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Am_Setting_Mc.btn_close_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_AmSetUpdSts();
}
function fc_btn_AmSetBakPressHdlr()
{
   MFExt.command(BID_AMSET_BAK);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Am_Setting_Mc.btn_back_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Am_Setting_Mc.btn_back_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_AmSetBakReleaseHdlr",null);
   _root.tsw_inp = _root.Am_Setting_Mc.btn_back_mc;
}
function fc_btn_AmSetBakReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Am_Setting_Mc.btn_back_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_AmSetUpdSts();
}
function fc_btn_AmSetAutpPressHdlr()
{
   MFExt.command(BID_AMSET_AUTP);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Am_Setting_Mc.btn_autoP_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Am_Setting_Mc.btn_autoP_mc.gotoAndStop(_global.nBtnPress);
   _root.Am_Setting_Mc.btn_autoP_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_AmSetAutpReleaseHdlr",null);
   _root.tsw_inp = _root.Am_Setting_Mc.btn_autoP_mc;
}
function fc_btn_AmSetAutpReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Am_Setting_Mc.btn_autoP_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_AmSetUpdSts();
}
function fc_btn_AmSetRidPressHdlr()
{
   MFExt.command(BID_AMSET_RID);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Am_Setting_Mc.btn_radioId_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Am_Setting_Mc.btn_radioId_mc.gotoAndStop(_global.nBtnPress);
   _root.Am_Setting_Mc.btn_radioId_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_AmSetRidReleaseHdlr",null);
   _root.tsw_inp = _root.Am_Setting_Mc.btn_radioId_mc;
}
function fc_btn_AmSetRidReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Am_Setting_Mc.btn_radioId_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_AmSetUpdSts();
}
function fc_btn_AmSetAllPressHdlr()
{
   MFExt.command(BID_AMSET_AUT1);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Am_Setting_Mc.btn_ALL_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Am_Setting_Mc.btn_ALL_mc.gotoAndStop(_global.nBtnPress);
   _root.Am_Setting_Mc.btn_ALL_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_AmSetAllReleaseHdlr",NULL);
   _root.tsw_inp = _root.Am_Setting_Mc.btn_ALL_mc;
}
function fc_btn_AmSetAllReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Am_Setting_Mc.btn_ALL_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_AmSetUpdSts();
}
function fc_btn_AmSetHdPressHdlr()
{
   MFExt.command(BID_AMSET_AUT2);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Am_Setting_Mc.btn_HD_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Am_Setting_Mc.btn_HD_mc.gotoAndStop(_global.nBtnPress);
   _root.Am_Setting_Mc.btn_HD_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_AmSetHdReleaseHdlr",null);
   _root.tsw_inp = _root.Am_Setting_Mc.btn_HD_mc;
}
function fc_btn_AmSetHdReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Am_Setting_Mc.btn_HD_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_AmSetUpdSts();
}
function fc_btn_AmSetAnaPressHdlr()
{
   MFExt.command(BID_AMSET_OFF);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Am_Setting_Mc.btn_ANALOG_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Am_Setting_Mc.btn_ANALOG_mc.gotoAndStop(_global.nBtnPress);
   _root.Am_Setting_Mc.btn_ANALOG_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_AmSetAnaReleaseHdlr",null);
   _root.tsw_inp = _root.Am_Setting_Mc.btn_ANALOG_mc;
}
function fc_btn_AmSetAnaReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Am_Setting_Mc.btn_ANALOG_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_AmSetUpdSts();
}
