function fc_btn_InTopSetPressHdlr()
{
   MFExt.command(BID_INFO_SETTING);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_All_Mc.btn_setting_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_All_Mc.btn_setting_mc.gotoAndStop(_global.nBtnPress);
   _root.Info_All_Mc.btn_setting_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_InTopSetReleaseHdlr",null);
   _root.tsw_inp = _root.Info_All_Mc.btn_setting_mc;
}
function fc_btn_InTopSetReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_All_Mc.btn_setting_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_InTopUpdSts();
}
function fc_btn_InTopVerPressHdlr()
{
   MFExt.command(BID_INFO_AVSWVER);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_All_Mc.btn_avswversion_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_All_Mc.btn_avswversion_mc.gotoAndStop(_global.nBtnPress);
   _root.Info_All_Mc.btn_avswversion_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_InTopVerReleaseHdlr",null);
   _root.tsw_inp = _root.Info_All_Mc.btn_avswversion_mc;
}
function fc_btn_InTopVerReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_All_Mc.btn_avswversion_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_InTopUpdSts();
}
function fc_btn_InTopDivxPressHdlr()
{
   MFExt.command(BID_INFO_DIVXVOD);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_All_Mc.btn_divxvod_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_All_Mc.btn_divxvod_mc.gotoAndStop(_global.nBtnPress);
   _root.Info_All_Mc.btn_divxvod_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.Info_All_Mc.btn_divxvod_mc.btn_1_text.textColor = N_TXTCOLOR_BLACK;
   _root.Info_All_Mc.btn_divxvod_mc.btn_2_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_InTopDivxReleaseHdlr",null);
   _root.tsw_inp = _root.Info_All_Mc.btn_divxvod_mc;
}
function fc_btn_InTopDivxReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_All_Mc.btn_divxvod_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_InTopUpdSts();
}
function fc_btn_InTopChkPressHdlr()
{
   MFExt.command(BID_INFO_SYSTEM);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_All_Mc.btn_syschk_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_All_Mc.btn_syschk_mc.gotoAndStop(_global.nBtnPress);
   _root.Info_All_Mc.btn_syschk_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_InTopChkReleaseHdlr",null);
   _root.tsw_inp = _root.Info_All_Mc.btn_syschk_mc;
}
function fc_btn_InTopChkReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_All_Mc.btn_syschk_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_InTopUpdSts();
}
function fc_btn_InTopLngPressHdlr()
{
   MFExt.command(BID_INFO_LANGUAGE);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_All_Mc.btn_language_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_All_Mc.btn_language_mc.gotoAndStop(_global.nBtnPress);
   _root.Info_All_Mc.btn_language_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_InTopLngReleaseHdlr",null);
   _root.tsw_inp = _root.Info_All_Mc.btn_language_mc;
}
function fc_btn_InTopLngReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_All_Mc.btn_language_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_InTopUpdSts();
}
function fc_btn_InTopSecPressHdlr()
{
   MFExt.command(BID_INFO_SECURITY);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_All_Mc.btn_security_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_All_Mc.btn_security_mc.gotoAndStop(_global.nBtnPress);
   _root.Info_All_Mc.btn_security_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_InTopSecReleaseHdlr",null);
   _root.tsw_inp = _root.Info_All_Mc.btn_security_mc;
}
function fc_btn_InTopSecReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_All_Mc.btn_security_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_InTopUpdSts();
}
function fc_btn_InTopSdPressHdlr()
{
   MFExt.command(BID_INFO_SDEJECT);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_All_Mc.btn_sdeject_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_All_Mc.btn_sdeject_mc.gotoAndStop(_global.nBtnPress);
   _root.Info_All_Mc.btn_sdeject_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_InTopSdReleaseHdlr",null);
   _root.tsw_inp = _root.Info_All_Mc.btn_sdeject_mc;
}
function fc_btn_InTopSdReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_All_Mc.btn_sdeject_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_InTopUpdSts();
}
function fc_btn_InTopBtPressHdlr()
{
   MFExt.command(BID_INFO_BLUETOOTH);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_All_Mc.btn_bluetooth_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_All_Mc.btn_bluetooth_mc.gotoAndStop(_global.nBtnPress);
   _root.Info_All_Mc.btn_bluetooth_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_InTopBtReleaseHdlr",null);
   _root.tsw_inp = _root.Info_All_Mc.btn_bluetooth_mc;
}
function fc_btn_InTopBtReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_All_Mc.btn_bluetooth_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_InTopUpdSts();
}
function fc_btn_InSet1BckPressHdlr()
{
   MFExt.command(BID_INFO_BACK);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_back_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_Setting_Mc.btn_back_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_InSet1BckReleaseHdlr",null);
   _root.tsw_inp = _root.Info_Setting_Mc.btn_back_mc;
}
function fc_btn_InSet1BckReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_back_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_InSet1UpdSts();
}
function fc_btn_InSet1LupPressHdlr()
{
   MFExt.command(BID_INFO_PAGEUP);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_listup1_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_Setting_Mc.btn_listup1_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_InSet1LupReleaseHdlr",null);
   _root.tsw_inp = _root.Info_Setting_Mc.btn_listup1_mc;
}
function fc_btn_InSet1LupReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_listup1_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_InSet1UpdSts();
}
function fc_btn_InSet1LdnPressHdlr()
{
   MFExt.command(BID_INFO_PAGEDOWN);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_listdn1_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_Setting_Mc.btn_listdn1_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_InSet1LdnReleaseHdlr",null);
   _root.tsw_inp = _root.Info_Setting_Mc.btn_listdn1_mc;
}
function fc_btn_InSet1LdnReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_listdn_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_InSet1UpdSts();
}
function fc_btn_InSet1DelPressHdlr()
{
   MFExt.command(BID_INFO_DELPERSONDATA);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_deletepersondata_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_Setting_Mc.btn_deletepersondata_mc.gotoAndStop(_global.nBtnPress);
   _root.Info_Setting_Mc.btn_deletepersondata_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_InSet1DelReleaseHdlr",null);
   _root.tsw_inp = _root.Info_Setting_Mc.btn_deletepersondata_mc;
}
function fc_btn_InSet1DelReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_deletepersondata_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_InSet1UpdSts();
}
function fc_btn_InSet1IniPressHdlr()
{
   MFExt.command(BID_INFO_DEFAULT1);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_default_bottom_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_Setting_Mc.btn_default_bottom_mc.gotoAndStop(_global.nBtnPress);
   _root.Info_Setting_Mc.btn_default_bottom_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_InSet1IniReleaseHdlr",null);
   _root.tsw_inp = _root.Info_Setting_Mc.btn_default_bottom_mc;
}
function fc_btn_InSet1IniReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_default_bottom_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_InSet1UpdSts();
}
function fc_btn_InSet1ColGrnPressHdlr()
{
   MFExt.command(BID_INFO_GREEN);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_green_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_Setting_Mc.btn_green_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_InSet1ColGrnReleaseHdlr",null);
   _root.tsw_inp = _root.Info_Setting_Mc.btn_green_mc;
}
function fc_btn_InSet1ColGrnReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_green_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_InSet1UpdSts();
}
function fc_btn_InSet1ColAmbPressHdlr()
{
   MFExt.command(BID_INFO_AMBER);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_amber_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_Setting_Mc.btn_amber_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_InSet1ColAmbReleaseHdlr",null);
   _root.tsw_inp = _root.Info_Setting_Mc.btn_amber_mc;
}
function fc_btn_InSet1ColAmbReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_amber_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_InSet1UpdSts();
}
function fc_btn_InSet1ColBluPressHdlr()
{
   MFExt.command(BID_INFO_BLUE);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_blue_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_Setting_Mc.btn_blue_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_InSet1ColBluReleaseHdlr",null);
   _root.tsw_inp = _root.Info_Setting_Mc.btn_blue_mc;
}
function fc_btn_InSet1ColBluReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_blue_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_InSet1UpdSts();
}
function fc_btn_InSet1ColBlkPressHdlr()
{
   MFExt.command(BID_INFO_WHITE);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_balck_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_Setting_Mc.btn_balck_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_InSet1ColBlkReleaseHdlr",null);
   _root.tsw_inp = _root.Info_Setting_Mc.btn_balck_mc;
}
function fc_btn_InSet1ColBlkReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_balck_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_InSet1UpdSts();
}
function fc_btn_InSet1OpnCstPressHdlr()
{
   MFExt.command(BID_INFO_CUSTOM);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_customized_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_Setting_Mc.btn_customized_mc.gotoAndStop(_global.nBtnPress);
   _root.Info_Setting_Mc.btn_customized_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_InSet1OpnCstReleaseHdlr",null);
   _root.tsw_inp = _root.Info_Setting_Mc.btn_customized_mc;
}
function fc_btn_InSet1OpnCstReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_customized_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_InSet1UpdSts();
}
function fc_btn_InSet1OpnDftPressHdlr()
{
   MFExt.command(BID_INFO_DEFAULT);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_default_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_Setting_Mc.btn_default_mc.gotoAndStop(_global.nBtnPress);
   _root.Info_Setting_Mc.btn_default_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_InSet1OpnDftReleaseHdlr",null);
   _root.tsw_inp = _root.Info_Setting_Mc.btn_default_mc;
}
function fc_btn_InSet1OpnDftReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_default_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_InSet1UpdSts();
}
function fc_btn_InSet1ClkOnPressHdlr()
{
   MFExt.command(BID_INFO_WATCHCHGON);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_clockon_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_Setting_Mc.btn_clockon_mc.gotoAndStop(_global.nBtnPress);
   _root.Info_Setting_Mc.btn_clockon_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_InSet1ClkOnReleaseHdlr",null);
   _root.tsw_inp = _root.Info_Setting_Mc.btn_clockon_mc;
}
function fc_btn_InSet1ClkOnReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_clockon_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_InSet1UpdSts();
}
function fc_btn_InSet1ClkOffPressHdlr()
{
   MFExt.command(BID_INFO_WATCHCHGOFF);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_clockoff_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_Setting_Mc.btn_clockoff_mc.gotoAndStop(_global.nBtnPress);
   _root.Info_Setting_Mc.btn_clockoff_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_InSet1ClkOffReleaseHdlr",null);
   _root.tsw_inp = _root.Info_Setting_Mc.btn_clockoff_mc;
}
function fc_btn_InSet1ClkOffReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_clockoff_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_InSet1UpdSts();
}
function fc_btn_InSet1Tim12PressHdlr()
{
   MFExt.command(BID_INFO_TIMEDISP12);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_timedisp12_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_Setting_Mc.btn_timedisp12_mc.gotoAndStop(_global.nBtnPress);
   _root.Info_Setting_Mc.btn_timedisp12_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_InSet1Tim12ReleaseHdlr",null);
   _root.tsw_inp = _root.Info_Setting_Mc.btn_timedisp12_mc;
}
function fc_btn_InSet1Tim12ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_timedisp12_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_InSet1UpdSts();
}
function fc_btn_InSet1Tim24PressHdlr()
{
   MFExt.command(BID_INFO_TIMEDISP24);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_timedisp24_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_Setting_Mc.btn_timedisp24_mc.gotoAndStop(_global.nBtnPress);
   _root.Info_Setting_Mc.btn_timedisp24_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_InSet1Tim24ReleaseHdlr",null);
   _root.tsw_inp = _root.Info_Setting_Mc.btn_timedisp24_mc;
}
function fc_btn_InSet1Tim24ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_timedisp24_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_InSet1UpdSts();
}
function fc_btn_InSet1TznSetPressHdlr()
{
   MFExt.command(BID_INFO_TIMEZONESET);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_zeroset_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_Setting_Mc.btn_zeroset_mc.gotoAndStop(_global.nBtnPress);
   _root.Info_Setting_Mc.btn_zeroset_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_InSet1TznSetReleaseHdlr",null);
   _root.tsw_inp = _root.Info_Setting_Mc.btn_zeroset_mc;
}
function fc_btn_InSet1TznSetReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_zeroset_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_InSet1UpdSts();
}
function fc_btn_InSet1SbrPressHdlr()
{
   MFExt.command(BID_INFO_PAGESCR);
}
function fc_btn_InSet2BckPressHdlr()
{
   MFExt.command(BID_INFO_BACK);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_back_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_Setting_Mc.btn_back_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_InSet2BckReleaseHdlr",null);
   _root.tsw_inp = _root.Info_Setting_Mc.btn_back_mc;
}
function fc_btn_InSet2BckReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_back_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_InSet2UpdSts();
}
function fc_btn_InSet2LupPressHdlr()
{
   MFExt.command(BID_INFO_PAGEUP);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_listup_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_Setting_Mc.btn_listup_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_InSet2LupReleaseHdlr",null);
   _root.tsw_inp = _root.Info_Setting_Mc.btn_listup_mc;
}
function fc_btn_InSet2LupReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_listup_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_InSet2UpdSts();
}
function fc_btn_InSet2LdnPressHdlr()
{
   MFExt.command(BID_INFO_PAGEDOWN);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_listdn_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_Setting_Mc.btn_listdn_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_InSet2LdnReleaseHdlr",null);
   _root.tsw_inp = _root.Info_Setting_Mc.btn_listdn_mc;
}
function fc_btn_InSet2LdnReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_listdn_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_InSet2UpdSts();
}
function fc_btn_InSet2DelPressHdlr()
{
   MFExt.command(BID_INFO_DELPERSONDATA);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_deletepersondata_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_Setting_Mc.btn_deletepersondata_mc.gotoAndStop(_global.nBtnPress);
   _root.Info_Setting_Mc.btn_deletepersondata_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_InSet2DelReleaseHdlr",null);
   _root.tsw_inp = _root.Info_Setting_Mc.btn_deletepersondata_mc;
}
function fc_btn_InSet2DelReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_deletepersondata_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_InSet2UpdSts();
}
function fc_btn_InSet2IniPressHdlr()
{
   MFExt.command(BID_INFO_DEFAULT1);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_default_bottom_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_Setting_Mc.btn_default_bottom_mc.gotoAndStop(_global.nBtnPress);
   _root.Info_Setting_Mc.btn_default_bottom_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_InSet2IniReleaseHdlr",null);
   _root.tsw_inp = _root.Info_Setting_Mc.btn_default_bottom_mc;
}
function fc_btn_InSet2IniReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_default_bottom_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_InSet2UpdSts();
}
function fc_btn_InSet2DnHedPressHdlr()
{
   MFExt.command(BID_INFO_HEADLIGHT);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_headlight_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_Setting_Mc.btn_headlight_mc.gotoAndStop(_global.nBtnPress);
   _root.Info_Setting_Mc.btn_headlight_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_InSet2DnHedReleaseHdlr",null);
   _root.tsw_inp = _root.Info_Setting_Mc.btn_headlight_mc;
}
function fc_btn_InSet2DnHedReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_headlight_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_InSet2UpdSts();
}
function fc_btn_InSet2DnTimPressHdlr()
{
   MFExt.command(BID_INFO_TIME);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_time_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_Setting_Mc.btn_time_mc.gotoAndStop(_global.nBtnPress);
   _root.Info_Setting_Mc.btn_time_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_InSet2DnTimReleaseHdlr",null);
   _root.tsw_inp = _root.Info_Setting_Mc.btn_time_mc;
}
function fc_btn_InSet2DnTimReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_time_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_InSet2UpdSts();
}
function fc_btn_InSet2DnNonPressHdlr()
{
   MFExt.command(BID_INFO_NONE);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_none_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_Setting_Mc.btn_none_mc.gotoAndStop(_global.nBtnPress);
   _root.Info_Setting_Mc.btn_none_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_InSet2DnNonReleaseHdlr",null);
   _root.tsw_inp = _root.Info_Setting_Mc.btn_none_mc;
}
function fc_btn_InSet2DnNonReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_none_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_InSet2UpdSts();
}
function fc_btn_InSet2DnSetPressHdlr()
{
   MFExt.command(BID_INFO_DNCHANGE);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_set_middle_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_Setting_Mc.btn_set_middle_mc.gotoAndStop(_global.nBtnPress);
   _root.Info_Setting_Mc.btn_set_middle_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_InSet2DnSetReleaseHdlr",null);
   _root.tsw_inp = _root.Info_Setting_Mc.btn_set_middle_mc;
}
function fc_btn_InSet2DnSetReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_set_middle_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_InSet2UpdSts();
}
function fc_btn_InSet2DnDayPressHdlr()
{
   MFExt.command(BID_INFO_DNDAY);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_set_day_mc == ON)
   {
      return undefined;
   }
   _root.Info_Setting_Mc.btn_set_day_mc.gotoAndStop(_global.nBtnPress);
   _root.Info_Setting_Mc.btn_set_day_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_InSet2DnDayReleaseHdlr",null);
   _root.tsw_inp = _root.Info_Setting_Mc.btn_set_day_mc;
}
function fc_btn_InSet2DnDayReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_set_day_mc == ON)
   {
      return undefined;
   }
   fc_com_InSet2UpdSts();
}
function fc_btn_InSet2DnNgtPressHdlr()
{
   MFExt.command(BID_INFO_DNNIGHT);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_set_night_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_Setting_Mc.btn_set_night_mc.gotoAndStop(_global.nBtnPress);
   _root.Info_Setting_Mc.btn_set_night_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_InSet2DnNgtReleaseHdlr",null);
   _root.tsw_inp = _root.Info_Setting_Mc.btn_set_night_mc;
}
function fc_btn_InSet2DnNgtReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_set_night_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_InSet2UpdSts();
}
function fc_btn_InSet2VrcPressHdlr()
{
   MFExt.command(BID_INFO_VOICEREC);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_voice_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_Setting_Mc.btn_voice_mc.gotoAndStop(_global.nBtnPress);
   _root.Info_Setting_Mc.btn_voice_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_InSet2VrcReleaseHdlr",null);
   _root.tsw_inp = _root.Info_Setting_Mc.btn_voice_mc;
}
function fc_btn_InSet2VrcReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_voice_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_InSet2UpdSts();
}
function fc_btn_InSet2OpeOnPressHdlr()
{
   MFExt.command(BID_INFO_GUIDETONEON);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_guidetoneon_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_Setting_Mc.btn_guidetoneon_mc.gotoAndStop(_global.nBtnPress);
   _root.Info_Setting_Mc.btn_guidetoneon_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_InSet2OpeOnReleaseHdlr",null);
   _root.tsw_inp = _root.Info_Setting_Mc.btn_guidetoneon_mc;
}
function fc_btn_InSet2OpeOnReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_guidetoneon_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_InSet2UpdSts();
}
function fc_btn_InSet2OpeOffPressHdlr()
{
   MFExt.command(BID_INFO_GUIDETONEOFF);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_guidetoneoff_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_Setting_Mc.btn_guidetoneoff_mc.gotoAndStop(_global.nBtnPress);
   _root.Info_Setting_Mc.btn_guidetoneoff_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_InSet2OpeOffReleasesHdlr",null);
   _root.tsw_inp = _root.Info_Setting_Mc.btn_guidetoneoff_mc;
}
function fc_btn_InSet2OpeOffReleasesHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_guidetoneoff_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_InSet2UpdSts();
}
function fc_btn_InSet2SbrPressHdlr()
{
   MFExt.command(BID_INFO_PAGESCR);
}
function fc_btn_InTimBckPressHdlr()
{
   MFExt.command(BID_INFO_BACK);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_back_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_Setting_Mc.btn_back_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_InTimBckReleaseHdlr",null);
   _root.tsw_inp = _root.Info_Setting_Mc.btn_back_mc;
}
function fc_btn_InTimBckReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_back_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_InTimUpdSts();
}
function fc_btn_InTimDonPressHdlr()
{
   MFExt.command(BID_INFO_DONE);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_timedndone_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_Setting_Mc.btn_timedndone_mc.gotoAndStop(_global.nBtnPress);
   _root.Info_Setting_Mc.btn_timedndone_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_InTimDonReleaseHdlr",null);
   _root.tsw_inp = _root.Info_Setting_Mc.btn_timedndone_mc;
}
function fc_btn_InTimDonReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_timedndone_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_InTimUpdSts();
}
function fc_btn_InTimStaHupPressHdlr()
{
   MFExt.command(BID_INFO_DAYTIMESETUP);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_dhourup_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_Setting_Mc.btn_dhourup_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_InTimStaHupReleaseHdlr",null);
   _root.tsw_inp = _root.Info_Setting_Mc.btn_dhourup_mc;
}
function fc_btn_InTimStaHupReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_dhourup_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_InTimUpdSts();
}
function fc_btn_InTimStaHdnPressHdlr()
{
   MFExt.command(BID_INFO_DAYTIMESETDOWN);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_dhourdn_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_Setting_Mc.btn_dhourdn_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_InTimStaHdnReleaseHdlr",null);
   _root.tsw_inp = _root.Info_Setting_Mc.btn_dhourdn_mc;
}
function fc_btn_InTimStaHdnReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_dhourdn_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_InTimUpdSts();
}
function fc_btn_InTimStaMupPressHdlr()
{
   MFExt.command(BID_INFO_DAYMINSETUP);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_dminuteup_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_Setting_Mc.btn_dminuteup_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_InTimStaMupReleaseHdlr",null);
   _root.tsw_inp = _root.Info_Setting_Mc.btn_dminuteup_mc;
}
function fc_btn_InTimStaMupReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_dminuteup_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_InTimUpdSts();
}
function fc_btn_InTimStaMdnPressHdlr()
{
   MFExt.command(BID_INFO_DAYMINSETDOWN);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_dminutedn_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_Setting_Mc.btn_dminutedn_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_InTimStaMdnReleaseHdlr",null);
   _root.tsw_inp = _root.Info_Setting_Mc.btn_dminutedn_mc;
}
function fc_btn_InTimStaMdnReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_dminutedn_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_InTimUpdSts();
}
function fc_btn_InTimEndHupPressHdlr()
{
   MFExt.command(BID_INFO_NIGTIMESETUP);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_nhourup_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_Setting_Mc.btn_nhourup_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_InTimEndHupReleaseHdlr",null);
   _root.tsw_inp = _root.Info_Setting_Mc.btn_nhourup_mc;
}
function fc_btn_InTimEndHupReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_nhourup_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_InTimUpdSts();
}
function fc_btn_InTimEndHdnPressHdlr()
{
   MFExt.command(BID_INFO_NIGTIMESETDOWN);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_nhourdn_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_Setting_Mc.btn_nhourdn_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_InTimEndHdnReleaseHdlr",null);
   _root.tsw_inp = _root.Info_Setting_Mc.btn_nhourdn_mc;
}
function fc_btn_InTimEndHdnReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_nhourdn_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_InTimUpdSts();
}
function fc_btn_InTimEndMupPressHdlr()
{
   MFExt.command(BID_INFO_NIGMINSETUP);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_nminuteup_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_Setting_Mc.btn_nminuteup_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_InTimEndMupReleaseHdlr",null);
   _root.tsw_inp = _root.Info_Setting_Mc.btn_nminuteup_mc;
}
function fc_btn_InTimEndMupReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_nminuteup_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_InTimUpdSts();
}
function fc_btn_InTimEndMdnPressHdlr()
{
   MFExt.command(BID_INFO_NIGMINSETDOWN);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_nminutedn_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_Setting_Mc.btn_nminutedn_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_InTimEndMdnReleaseHdlr",null);
   _root.tsw_inp = _root.Info_Setting_Mc.btn_nminutedn_mc;
}
function fc_btn_InTimEndMdnReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_nminutedn_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_InTimUpdSts();
}
function fc_btn_InDixRegPressHdlr()
{
   MFExt.command(BID_INFO_REGISTER);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_register_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_Setting_Mc.btn_register_mc.gotoAndStop(_global.nBtnPress);
   _root.Info_Setting_Mc.btn_register_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_InDixRegReleaseHdlr",null);
   _root.tsw_inp = _root.Info_Setting_Mc.btn_register_mc;
}
function fc_btn_InDixRegReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_register_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_InDx1UpdSts();
}
function fc_btn_InDixDerPressHdlr()
{
   MFExt.command(BID_INFO_DEREGISTER);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_deregister_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_Setting_Mc.btn_deregister_mc.gotoAndStop(_global.nBtnPress);
   _root.Info_Setting_Mc.btn_deregister_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_InDixDerReleaseHdlr",null);
   _root.tsw_inp = _root.Info_Setting_Mc.btn_deregister_mc;
}
function fc_btn_InDixDerReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_deregister_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_InDx1UpdSts();
}
function fc_btn_InDixOkPressHdlr()
{
   MFExt.command(BID_INFO_OK);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_ok_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_Setting_Mc.btn_ok_mc.gotoAndStop(_global.nBtnPress);
   _root.Info_Setting_Mc.btn_ok_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_InDixOkReleaseHdlr",null);
   _root.tsw_inp = _root.Info_Setting_Mc.btn_ok_mc;
}
function fc_btn_InDixOkReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_ok_mc.tdn == ON)
   {
      return undefined;
   }
   switch(nCurrentMode)
   {
      case N_MODE_INDX2:
         fc_com_InDx2UpdSts();
         return;
      case N_MODE_INDX4:
         fc_com_InDx4UpdSts();
         return;
      default:
         return;
   }
}
function fc_btn_InDixYesPressHdlr()
{
   MFExt.command(BID_INFO_YES);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_yes_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_Setting_Mc.btn_yes_mc.gotoAndStop(_global.nBtnPress);
   _root.Info_Setting_Mc.btn_yes_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_InDixYesReleaseHdlr",null);
   _root.tsw_inp = _root.Info_Setting_Mc.btn_yes_mc;
}
function fc_btn_InDixYesReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_yes_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_InDx3UpdSts();
}
function fc_btn_InDixNoPressHdlr()
{
   MFExt.command(BID_INFO_CANCEL);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_no_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_Setting_Mc.btn_no_mc.gotoAndStop(_global.nBtnPress);
   _root.Info_Setting_Mc.btn_no_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_InDixNoReleaseHdlr",null);
   _root.tsw_inp = _root.Info_Setting_Mc.btn_no_mc;
}
function fc_btn_InDixNoReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_no_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_InDx3UpdSts();
}
function fc_btn_InDixDonPressHdlr()
{
   MFExt.command(BID_INFO_DONE1);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_done_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_Setting_Mc.btn_done_mc.gotoAndStop(_global.nBtnPress);
   _root.Info_Setting_Mc.btn_done_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_InDixDonReleaseHdlr",null);
   _root.tsw_inp = _root.Info_Setting_Mc.btn_done_mc;
}
function fc_btn_InDixDonReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_done_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_InDx4UpdSts();
}
function fc_btn_InDixBckPressHdlr()
{
   MFExt.command(BID_INFO_BACK);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_back_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_Setting_Mc.btn_back_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_InDixBckReleaseHdlr",null);
   _root.tsw_inp = _root.Info_Setting_Mc.btn_back_mc;
}
function fc_btn_InDixBckReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_back_mc.tdn == ON)
   {
      return undefined;
   }
   switch(nCurrentMode)
   {
      case N_MODE_INDX1:
         fc_com_InDx1UpdSts();
         return;
      case N_MODE_INDX2:
         fc_com_InDx2UpdSts();
         return;
      case N_MODE_INDX3:
         fc_com_InDx3UpdSts();
         return;
      case N_MODE_INDX4:
         fc_com_InDx4UpdSts();
         return;
      default:
         return;
   }
}
function fc_btn_InChkBckPressHdlr()
{
   MFExt.command(BID_INFO_BACK);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_back_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_Setting_Mc.btn_back_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_InChkBckReleaseHdlr",null);
   _root.tsw_inp = _root.Info_Setting_Mc.btn_back_mc;
}
function fc_btn_InChkBckReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_back_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_InChkUpdSts();
}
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
function fc_btn_InVrcBckPressHdlr()
{
   MFExt.command(BID_INFO_BACK);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_back_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_Setting_Mc.btn_back_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_InVrcBckReleaseHdlr",null);
   _root.tsw_inp = _root.Info_Setting_Mc.btn_back_mc;
}
function fc_btn_InVrcBckReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_back_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_InVrcUpdSts();
}
function fc_btn_InVrcIniPressHdlr()
{
   MFExt.command(BID_INFO_DEFAULT1,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_defaultvol_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_Setting_Mc.btn_defaultvol_mc.gotoAndStop(_global.nBtnPress);
   _root.Info_Setting_Mc.btn_defaultvol_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_InVrcIniReleaseHdlr",null);
   _root.tsw_inp = _root.Info_Setting_Mc.btn_defaultvol_mc;
}
function fc_btn_InVrcIniReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_defaultvol_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_InVrcUpdSts();
}
function fc_btn_InVrcVolUpPressHdlr()
{
   MFExt.command(BID_INFO_VOLUMEUP);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_volup1_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_Setting_Mc.btn_volup1_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_InVrcVolUpReleaseHdlr",null);
   _root.tsw_inp = _root.Info_Setting_Mc.btn_volup1_mc;
}
function fc_btn_InVrcVolUpReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_volup1_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_InVrcUpdSts();
}
function fc_btn_InVrcVolDnPressHdlr()
{
   MFExt.command(BID_INFO_VOLUMEDOWN);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_voldn1_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_Setting_Mc.btn_voldn1_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_InVrcVolDnReleaseHdlr",null);
   _root.tsw_inp = _root.Info_Setting_Mc.btn_voldn1_mc;
}
function fc_btn_InVrcVolDnReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_voldn1_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_InVrcUpdSts();
}
function fc_btn_InTznBckPressHdlr()
{
   MFExt.command(BID_INFO_BACK);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_back_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_Setting_Mc.btn_back_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_InTznBckReleaseHdlr",null);
   _root.tsw_inp = _root.Info_Setting_Mc.btn_back_mc;
}
function fc_btn_InTznBckReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_back_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_InTznUpdSts();
}
function fc_btn_InTznDonPressHdlr()
{
   MFExt.command(BID_INFO_DONE);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_tzdone_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_Setting_Mc.btn_tzdone_mc.gotoAndStop(_global.nBtnPress);
   _root.Info_Setting_Mc.btn_tzdone_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_InTznDonReleaseHdlr",null);
   _root.tsw_inp = _root.Info_Setting_Mc.btn_tzdone_mc;
}
function fc_btn_InTznDonReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_tzdone_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_InTznUpdSts();
}
function fc_btn_InTznAutOnPressHdlr()
{
   MFExt.command(BID_INFO_AUTOTIMEZONON);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_timezoneon_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_Setting_Mc.btn_timezoneon_mc.gotoAndStop(_global.nBtnPress);
   _root.Info_Setting_Mc.btn_timezoneon_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_InTznAutOnReleaseHdlr",null);
   _root.tsw_inp = _root.Info_Setting_Mc.btn_timezoneon_mc;
}
function fc_btn_InTznAutOnReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_timezoneon_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_InTznUpdSts();
}
function fc_btn_InTznAutOffPressHdlr()
{
   MFExt.command(BID_INFO_AUTOTIMEZONOFF);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_timezoneoff_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_Setting_Mc.btn_timezoneoff_mc.gotoAndStop(_global.nBtnPress);
   _root.Info_Setting_Mc.btn_timezoneoff_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_InTznAutOffReleaseHdlr",null);
   _root.tsw_inp = _root.Info_Setting_Mc.btn_timezoneoff_mc;
}
function fc_btn_InTznAutOffReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_timezoneoff_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_InTznUpdSts();
}
function fc_btn_InTznMnlUpPressHdlr()
{
   MFExt.command(BID_INFO_MANUTIMEZONPLS);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_plus_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_Setting_Mc.btn_plus_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_InTznMnlUpReleaesHdlr",null);
   _root.tsw_inp = _root.Info_Setting_Mc.btn_plus_mc;
}
function fc_btn_InTznMnlUpReleaesHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_plus_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_InTznUpdSts();
}
function fc_btn_InTznMnlDnPressHdlr()
{
   MFExt.command(BID_INFO_MANUTIMEZONMIN);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_minus_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_Setting_Mc.btn_minus_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_InTznMnlDnReleaseHdlr",null);
   _root.tsw_inp = _root.Info_Setting_Mc.btn_minus_mc;
}
function fc_btn_InTznMnlDnReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_minus_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_InTznUpdSts();
}
function fc_btn_InDelBckPressHdlr()
{
   MFExt.command(BID_INFO_BACK);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_back_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_Setting_Mc.btn_back_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_InDelBckReleaseHdlr",null);
   _root.tsw_inp = _root.Info_Setting_Mc.btn_back_mc;
}
function fc_btn_InDelBckReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_back_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_InDelUpdSts();
}
function fc_btn_InDelDelPressHdlr()
{
   MFExt.command(BID_INFO_DELETE);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_delete_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_Setting_Mc.btn_delete_mc.gotoAndStop(_global.nBtnPress);
   _root.Info_Setting_Mc.btn_delete_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_InDelDelReleaseHdlr",null);
   _root.tsw_inp = _root.Info_Setting_Mc.btn_delete_mc;
}
function fc_btn_InDelDelReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_delete_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_InDelUpdSts();
}
function fc_btn_InDelNotPressHdlr()
{
   MFExt.command(BID_INFO_NOTDELETE);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_notdelete_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_Setting_Mc.btn_notdelete_mc.gotoAndStop(_global.nBtnPress);
   _root.Info_Setting_Mc.btn_notdelete_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_InDelNotReleaseHdlr",null);
   _root.tsw_inp = _root.Info_Setting_Mc.btn_notdelete_mc;
}
function fc_btn_InDelNotReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_notdelete_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_InDelUpdSts();
}
function fc_btn_InLnaBckPressHdlr()
{
   MFExt.command(BID_INFO_BACK);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_back_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_Setting_Mc.btn_back_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_InLnaBckReleaseHdlr",null);
   _root.tsw_inp = _root.Info_Setting_Mc.btn_back_mc;
}
function fc_btn_InLnaBckReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_back_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_InLnaUpdChk();
}
function fc_btn_InLnaLng1PressHdlr()
{
   MFExt.command(BID_INFO_LANGUAGESEL1);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_text1_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_Setting_Mc.btn_text1_mc.gotoAndStop(_global.nBtnPress);
   _root.Info_Setting_Mc.btn_text1_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_InLnaLng1ReleaseHdlr",null);
   _root.tsw_inp = _root.Info_Setting_Mc.btn_text1_mc;
}
function fc_btn_InLnaLng1ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_text1_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_InLnaUpdSts();
}
function fc_btn_InLnaLng2PressHdlr()
{
   MFExt.command(BID_INFO_LANGUAGESEL2);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_text2_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_Setting_Mc.btn_text2_mc.gotoAndStop(_global.nBtnPress);
   _root.Info_Setting_Mc.btn_text2_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_InLnaLng2ReleaseHdlr",null);
   _root.tsw_inp = _root.Info_Setting_Mc.btn_text2_mc;
}
function fc_btn_InLnaLng2ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_text2_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_InLnaUpdSts();
}
function fc_btn_InLnaLng3PressHdlr()
{
   MFExt.command(BID_INFO_LANGUAGESEL3);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_text3_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_Setting_Mc.btn_text3_mc.gotoAndStop(_global.nBtnPress);
   _root.Info_Setting_Mc.btn_text3_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_InLnaLng3ReleaseHdlr",null);
   _root.tsw_inp = _root.Info_Setting_Mc.btn_text3_mc;
}
function fc_btn_InLnaLng3ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_text3_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_InLnaUpdSts();
}
function fc_btn_InLe1BckPressHdlr()
{
   MFExt.command(BID_INFO_BACK);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_back_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_Setting_Mc.btn_back_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_InLe1BckReleaseHdlr",null);
   _root.tsw_inp = _root.Info_Setting_Mc.btn_back_mc;
}
function fc_btn_InLe1BckReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_back_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_InLe1UpdSts();
}
function fc_btn_InLe1PupPressHdlr()
{
   MFExt.command(BID_INFO_PAGEUP);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_listup_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_Setting_Mc.btn_listup_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_InLe1PupReleaseHdlr",null);
   _root.tsw_inp = _root.Info_Setting_Mc.btn_listup_mc;
}
function fc_btn_InLe1PupReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_back_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_InLe1UpdSts();
}
function fc_btn_InLe1PdnPressHdlr()
{
   MFExt.command(BID_INFO_PAGEDOWN);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_listdn_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_Setting_Mc.btn_listdn_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_InLe1PdnReleaseHdlr",null);
   _root.tsw_inp = _root.Info_Setting_Mc.btn_listdn_mc;
}
function fc_btn_InLe1PdnReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_listdn_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_InLe1UpdSts();
}
function fc_btn_InLe1DspPressHdlr()
{
   MFExt.command(BID_INFO_LANGUAGE1);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_language1_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_Setting_Mc.btn_language1_mc.gotoAndStop(_global.nBtnPress);
   _root.Info_Setting_Mc.btn_language1_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_InLe1DspReleaseHdlr",null);
   _root.tsw_inp = _root.Info_Setting_Mc.btn_language1_mc;
}
function fc_btn_InLe1DspReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_language1_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_InLe1UpdSts();
}
function fc_btn_InLe1VrcPressHdlr()
{
   MFExt.command(BID_INFO_ADDOTHLANGUAGE);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_addotherlanguage_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_Setting_Mc.btn_addotherlanguage_mc.gotoAndStop(_global.nBtnPress);
   _root.Info_Setting_Mc.btn_addotherlanguage_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_InLe1VrcReleaseHdlr",null);
   _root.tsw_inp = _root.Info_Setting_Mc.btn_addotherlanguage_mc;
}
function fc_btn_InLe1VrcReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_addotherlanguage_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_InLe1UpdSts();
}
function fc_btn_InLe1Lng1PressHdlr()
{
   MFExt.command(BID_INFO_LANGUAGESEL1);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_text1_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_Setting_Mc.btn_text1_mc.gotoAndStop(_global.nBtnPress);
   _root.Info_Setting_Mc.btn_text1_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_InLe1Lng1ReleaseHdlr",null);
   _root.tsw_inp = _root.Info_Setting_Mc.btn_text1_mc;
}
function fc_btn_InLe1Lng1ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_text1_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_InLe1UpdSts();
}
function fc_btn_InLe1Lng2PressHdlr()
{
   MFExt.command(BID_INFO_LANGUAGESEL2);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_text2_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_Setting_Mc.btn_text2_mc.gotoAndStop(_global.nBtnPress);
   _root.Info_Setting_Mc.btn_text2_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_InLe1Lng2ReleaseHdlr",null);
   _root.tsw_inp = _root.Info_Setting_Mc.btn_text2_mc;
}
function fc_btn_InLe1Lng2ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_text2_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_InLe1UpdSts();
}
function fc_btn_InLe1Lng3PressHdlr()
{
   MFExt.command(BID_INFO_LANGUAGESEL3);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_text3_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_Setting_Mc.btn_text3_mc.gotoAndStop(_global.nBtnPress);
   _root.Info_Setting_Mc.btn_text3_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_InLe1Lng3ReleaseHdlr",null);
   _root.tsw_inp = _root.Info_Setting_Mc.btn_text3_mc;
}
function fc_btn_InLe1Lng3ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_text3_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_InLe1UpdSts();
}
function fc_btn_InLe1Lng4PressHdlr()
{
   MFExt.command(BID_INFO_LANGUAGESEL4);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_text4_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_Setting_Mc.btn_text4_mc.gotoAndStop(_global.nBtnPress);
   _root.Info_Setting_Mc.btn_text4_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_InLe1Lng4ReleaseHdlr",null);
   _root.tsw_inp = _root.Info_Setting_Mc.btn_text4_mc;
}
function fc_btn_InLe1Lng4ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_text4_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_InLe1UpdSts();
}
function fc_btn_InLe1Lng5PressHdlr()
{
   MFExt.command(BID_INFO_LANGUAGESEL5);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_text5_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_Setting_Mc.btn_text5_mc.gotoAndStop(_global.nBtnPress);
   _root.Info_Setting_Mc.btn_text5_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_InLe1Lng5ReleaseHdlr",null);
   _root.tsw_inp = _root.Info_Setting_Mc.btn_text5_mc;
}
function fc_btn_InLe1Lng5ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_text5_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_InLe1UpdSts();
}
function fc_btn_InLe1Lng6PressHdlr()
{
   MFExt.command(BID_INFO_LANGUAGESEL6);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_text6_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_Setting_Mc.btn_text6_mc.gotoAndStop(_global.nBtnPress);
   _root.Info_Setting_Mc.btn_text6_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_InLe1Lng6ReleaseHdlr",null);
   _root.tsw_inp = _root.Info_Setting_Mc.btn_text6_mc;
}
function fc_btn_InLe1Lng6ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_text6_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_InLe1UpdSts();
}
function fc_btn_InLe1Lng7PressHdlr()
{
   MFExt.command(BID_INFO_LANGUAGESEL7);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_text7_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_Setting_Mc.btn_text7_mc.gotoAndStop(_global.nBtnPress);
   _root.Info_Setting_Mc.btn_text7_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_InLe1Lng7ReleaseHdlr",null);
   _root.tsw_inp = _root.Info_Setting_Mc.btn_text7_mc;
}
function fc_btn_InLe1Lng7ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_text7_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_InLe1UpdSts();
}
function fc_btn_InLe1Lng8PressHdlr()
{
   MFExt.command(BID_INFO_LANGUAGESEL8);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_text8_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_Setting_Mc.btn_text8_mc.gotoAndStop(_global.nBtnPress);
   _root.Info_Setting_Mc.btn_text8_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_InLe1Lng8ReleaseHdlr",null);
   _root.tsw_inp = _root.Info_Setting_Mc.btn_text8_mc;
}
function fc_btn_InLe1Lng8ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_text8_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_InLe1UpdSts();
}
function fc_btn_InLe1Lng9PressHdlr()
{
   MFExt.command(BID_INFO_LANGUAGESEL9);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_text9_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_Setting_Mc.btn_text9_mc.gotoAndStop(_global.nBtnPress);
   _root.Info_Setting_Mc.btn_text9_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_InLe1Lng9ReleaseHdlr",null);
   _root.tsw_inp = _root.Info_Setting_Mc.btn_text9_mc;
}
function fc_btn_InLe1Lng9ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_text9_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_InLe1UpdSts();
}
function fc_btn_InLe1Lng10PressHdlr()
{
   MFExt.command(BID_INFO_LANGUAGESEL10);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_text10_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_Setting_Mc.btn_text10_mc.gotoAndStop(_global.nBtnPress);
   _root.Info_Setting_Mc.btn_text10_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_InLe1Lng10ReleaseHdlr",null);
   _root.tsw_inp = _root.Info_Setting_Mc.btn_text10_mc;
}
function fc_btn_InLe1Lng10ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_text10_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_InLe1UpdSts();
}
function fc_btn_InLe1LstSbrPressHdlr()
{
   MFExt.command(BID_INFO_PAGESCR);
}
function fc_btn_InLe2BckPressHdlr()
{
   MFExt.command(BID_INFO_BACK);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_back_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_Setting_Mc.btn_back_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_InLe2BckReleaseHdlr",null);
   _root.tsw_inp = _root.Info_Setting_Mc.btn_back_mc;
}
function fc_btn_InLe2BckReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_back_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_InLe2UpdSts();
}
function fc_btn_InLe2PupPressHdlr()
{
   MFExt.command(BID_INFO_PAGEUP);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_listup_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_Setting_Mc.btn_listup_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_InLe2PupReleaseHdlr",null);
   _root.tsw_inp = _root.Info_Setting_Mc.btn_listup_mc;
}
function fc_btn_InLe2PupReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_back_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_InLe2UpdSts();
}
function fc_btn_InLe2PdnPressHdlr()
{
   MFExt.command(BID_INFO_PAGEDOWN);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_listdn_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_Setting_Mc.btn_listdn_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_InLe2PdnReleaseHdlr",null);
   _root.tsw_inp = _root.Info_Setting_Mc.btn_listdn_mc;
}
function fc_btn_InLe2PdnReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_listdn_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_InLe2UpdSts();
}
function fc_btn_InLe2DspPressHdlr()
{
   MFExt.command(BID_INFO_LANGUAGE1);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_language1_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_Setting_Mc.btn_language1_mc.gotoAndStop(_global.nBtnPress);
   _root.Info_Setting_Mc.btn_language1_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_InLe2DspReleaseHdlr",null);
   _root.tsw_inp = _root.Info_Setting_Mc.btn_language1_mc;
}
function fc_btn_InLe2DspReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_language1_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_InLe2UpdSts();
}
function fc_btn_InLe2VrcPressHdlr()
{
   MFExt.command(BID_INFO_ADDOTHLANGUAGE);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_addotherlanguage_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_Setting_Mc.btn_addotherlanguage_mc.gotoAndStop(_global.nBtnPress);
   _root.Info_Setting_Mc.btn_addotherlanguage_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_InLe2VrcReleaseHdlr",null);
   _root.tsw_inp = _root.Info_Setting_Mc.btn_addotherlanguage_mc;
}
function fc_btn_InLe2VrcReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_addotherlanguage_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_InLe2UpdSts();
}
function fc_btn_InLe2Lng1PressHdlr()
{
   MFExt.command(BID_INFO_LANGUAGESEL1);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_text1_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_Setting_Mc.btn_text1_mc.gotoAndStop(_global.nBtnPress);
   _root.Info_Setting_Mc.btn_text1_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_InLe2Lng1ReleaseHdlr",null);
   _root.tsw_inp = _root.Info_Setting_Mc.btn_text1_mc;
}
function fc_btn_InLe2Lng1ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_text1_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_InLe2UpdSts();
}
function fc_btn_InLe2Lng2PressHdlr()
{
   MFExt.command(BID_INFO_LANGUAGESEL2);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_text2_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_Setting_Mc.btn_text2_mc.gotoAndStop(_global.nBtnPress);
   _root.Info_Setting_Mc.btn_text2_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_InLe2Lng2ReleaseHdlr",null);
   _root.tsw_inp = _root.Info_Setting_Mc.btn_text2_mc;
}
function fc_btn_InLe2Lng2ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_text2_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_InLe2UpdSts();
}
function fc_btn_InLe2Lng3PressHdlr()
{
   MFExt.command(BID_INFO_LANGUAGESEL3);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_text3_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_Setting_Mc.btn_text3_mc.gotoAndStop(_global.nBtnPress);
   _root.Info_Setting_Mc.btn_text3_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_InLe2Lng3ReleaseHdlr",null);
   _root.tsw_inp = _root.Info_Setting_Mc.btn_text3_mc;
}
function fc_btn_InLe2Lng3ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_text3_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_InLe2UpdSts();
}
function fc_btn_InLe2Lng4PressHdlr()
{
   MFExt.command(BID_INFO_LANGUAGESEL4);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_text4_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_Setting_Mc.btn_text4_mc.gotoAndStop(_global.nBtnPress);
   _root.Info_Setting_Mc.btn_text4_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_InLe2Lng4ReleaseHdlr",null);
   _root.tsw_inp = _root.Info_Setting_Mc.btn_text4_mc;
}
function fc_btn_InLe2Lng4ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_text4_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_InLe2UpdSts();
}
function fc_btn_InLe2Lng5PressHdlr()
{
   MFExt.command(BID_INFO_LANGUAGESEL5);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_text5_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_Setting_Mc.btn_text5_mc.gotoAndStop(_global.nBtnPress);
   _root.Info_Setting_Mc.btn_text5_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_InLe2Lng5ReleaseHdlr",null);
   _root.tsw_inp = _root.Info_Setting_Mc.btn_text5_mc;
}
function fc_btn_InLe2Lng5ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_text5_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_InLe2UpdSts();
}
function fc_btn_InLe2Lng6PressHdlr()
{
   MFExt.command(BID_INFO_LANGUAGESEL6);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_text6_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_Setting_Mc.btn_text6_mc.gotoAndStop(_global.nBtnPress);
   _root.Info_Setting_Mc.btn_text6_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_InLe2Lng6ReleaseHdlr",null);
   _root.tsw_inp = _root.Info_Setting_Mc.btn_text6_mc;
}
function fc_btn_InLe2Lng6ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_text6_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_InLe2UpdSts();
}
function fc_btn_InLe2Lng7PressHdlr()
{
   MFExt.command(BID_INFO_LANGUAGESEL7);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_text7_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_Setting_Mc.btn_text7_mc.gotoAndStop(_global.nBtnPress);
   _root.Info_Setting_Mc.btn_text7_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_InLe2Lng7ReleaseHdlr",null);
   _root.tsw_inp = _root.Info_Setting_Mc.btn_text7_mc;
}
function fc_btn_InLe2Lng7ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_text7_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_InLe2UpdSts();
}
function fc_btn_InLe2Lng8PressHdlr()
{
   MFExt.command(BID_INFO_LANGUAGESEL8);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_text8_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_Setting_Mc.btn_text8_mc.gotoAndStop(_global.nBtnPress);
   _root.Info_Setting_Mc.btn_text8_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_InLe2Lng8ReleaseHdlr",null);
   _root.tsw_inp = _root.Info_Setting_Mc.btn_text8_mc;
}
function fc_btn_InLe2Lng8ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_text8_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_InLe2UpdSts();
}
function fc_btn_InLe2Lng9PressHdlr()
{
   MFExt.command(BID_INFO_LANGUAGESEL9);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_text9_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_Setting_Mc.btn_text9_mc.gotoAndStop(_global.nBtnPress);
   _root.Info_Setting_Mc.btn_text9_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_InLe2Lng9ReleaseHdlr",null);
   _root.tsw_inp = _root.Info_Setting_Mc.btn_text9_mc;
}
function fc_btn_InLe2Lng9ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_text9_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_InLe2UpdSts();
}
function fc_btn_InLe2Lng10PressHdlr()
{
   MFExt.command(BID_INFO_LANGUAGESEL10);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_text10_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_Setting_Mc.btn_text10_mc.gotoAndStop(_global.nBtnPress);
   _root.Info_Setting_Mc.btn_text10_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_InLe2Lng10ReleaseHdlr",null);
   _root.tsw_inp = _root.Info_Setting_Mc.btn_text10_mc;
}
function fc_btn_InLe2Lng10ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_text10_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_InLe2UpdSts();
}
function fc_btn_InLe2LstSbrPressHdlr()
{
   MFExt.command(BID_INFO_PAGESCR);
}
function fc_btn_InLe3BckPressHdlr()
{
   MFExt.command(BID_INFO_BACK);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_back_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_Setting_Mc.btn_back_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_InLe3BckReleaseHdlr",null);
   _root.tsw_inp = _root.Info_Setting_Mc.btn_back_mc;
}
function fc_btn_InLe3BckReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_back_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_InLe3UpdSts();
}
function fc_btn_InLe3DspPressHdlr()
{
   MFExt.command(BID_INFO_LANGUAGE1);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_language1_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_Setting_Mc.btn_language1_mc.gotoAndStop(_global.nBtnPress);
   _root.Info_Setting_Mc.btn_language1_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_InLe3DspReleaseHdlr",null);
   _root.tsw_inp = _root.Info_Setting_Mc.btn_language1_mc;
}
function fc_btn_InLe3DspReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_language1_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_InLe3UpdSts();
}
function fc_btn_InLe3VrcPressHdlr()
{
   MFExt.command(BID_INFO_ADDOTHLANGUAGE);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_addotherlanguage_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_Setting_Mc.btn_addotherlanguage_mc.gotoAndStop(_global.nBtnPress);
   _root.Info_Setting_Mc.btn_addotherlanguage_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_InLe3VrcReleaseHdlr",null);
   _root.tsw_inp = _root.Info_Setting_Mc.btn_addotherlanguage_mc;
}
function fc_btn_InLe3VrcReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_addotherlanguage_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_InLe3UpdSts();
}
function fc_btn_InLe3Lng1PressHdlr()
{
   MFExt.command(BID_INFO_LANGUAGESEL1);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_text1_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_Setting_Mc.btn_text1_mc.gotoAndStop(_global.nBtnPress);
   _root.Info_Setting_Mc.btn_text1_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_InLe3Lng1ReleaseHdlr",null);
   _root.tsw_inp = _root.Info_Setting_Mc.btn_text1_mc;
}
function fc_btn_InLe3Lng1ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_text1_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_InLe3UpdSts();
}
function fc_btn_InLe3Lng2PressHdlr()
{
   MFExt.command(BID_INFO_LANGUAGESEL2);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_text2_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_Setting_Mc.btn_text2_mc.gotoAndStop(_global.nBtnPress);
   _root.Info_Setting_Mc.btn_text2_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_InLe3Lng2ReleaseHdlr",null);
   _root.tsw_inp = _root.Info_Setting_Mc.btn_text2_mc;
}
function fc_btn_InLe3Lng2ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_text2_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_InLe3UpdSts();
}
function fc_btn_InLe3Lng3PressHdlr()
{
   MFExt.command(BID_INFO_LANGUAGESEL3);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_text3_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_Setting_Mc.btn_text3_mc.gotoAndStop(_global.nBtnPress);
   _root.Info_Setting_Mc.btn_text3_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_InLe3Lng3ReleaseHdlr",null);
   _root.tsw_inp = _root.Info_Setting_Mc.btn_text3_mc;
}
function fc_btn_InLe3Lng3ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_text3_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_InLe3UpdSts();
}
function fc_btn_InLe3Lng4PressHdlr()
{
   MFExt.command(BID_INFO_LANGUAGESEL4);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_text4_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_Setting_Mc.btn_text4_mc.gotoAndStop(_global.nBtnPress);
   _root.Info_Setting_Mc.btn_text4_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_InLe3Lng4ReleaseHdlr",null);
   _root.tsw_inp = _root.Info_Setting_Mc.btn_text4_mc;
}
function fc_btn_InLe3Lng4ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_text4_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_InLe3UpdSts();
}
function fc_btn_InLe3Lng5PressHdlr()
{
   MFExt.command(BID_INFO_LANGUAGESEL5);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_text5_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_Setting_Mc.btn_text5_mc.gotoAndStop(_global.nBtnPress);
   _root.Info_Setting_Mc.btn_text5_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_InLe3Lng5ReleaseHdlr",null);
   _root.tsw_inp = _root.Info_Setting_Mc.btn_text5_mc;
}
function fc_btn_InLe3Lng5ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_text5_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_InLe3UpdSts();
}
function fc_btn_InLe3Lng6PressHdlr()
{
   MFExt.command(BID_INFO_LANGUAGESEL6);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_text6_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_Setting_Mc.btn_text6_mc.gotoAndStop(_global.nBtnPress);
   _root.Info_Setting_Mc.btn_text6_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_InLe3Lng6ReleaseHdlr",null);
   _root.tsw_inp = _root.Info_Setting_Mc.btn_text6_mc;
}
function fc_btn_InLe3Lng6ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_text6_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_InLe3UpdSts();
}
function fc_btn_InLe3Lng7PressHdlr()
{
   MFExt.command(BID_INFO_LANGUAGESEL7);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_text7_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_Setting_Mc.btn_text7_mc.gotoAndStop(_global.nBtnPress);
   _root.Info_Setting_Mc.btn_text7_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_InLe3Lng7ReleaseHdlr",null);
   _root.tsw_inp = _root.Info_Setting_Mc.btn_text7_mc;
}
function fc_btn_InLe3Lng7ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_text7_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_InLe3UpdSts();
}
function fc_btn_InSecBckPressHdlr()
{
   MFExt.command(BID_INFOVERSEC_BACK);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_back_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_Setting_Mc.btn_back_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_InSecBckReleaseHdlr",null);
   _root.tsw_inp = _root.Info_Setting_Mc.btn_back_mc;
}
function fc_btn_InSecBckReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_back_mc.tdn == ON)
   {
      return undefined;
   }
   switch(nCurrentMode)
   {
      case N_MODE_INSEC1:
         fc_com_InSec1UpdSts();
         return;
      case N_MODE_INSEC2:
         fc_com_InSec2UpdSts();
         return;
      case N_MODE_INSEC3:
         fc_com_InSec3UpdSts();
         return;
      case N_MODE_INSEC4:
         fc_com_InSec4UpdSts();
         return;
      default:
         return;
   }
}
function fc_btn_InSecSecOnPressHdlr()
{
   MFExt.command(BID_INFOVERSEC_SECMODEON);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_on_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_Setting_Mc.btn_on_mc.gotoAndStop(_global.nBtnPress);
   _root.Info_Setting_Mc.btn_on_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_InSecSecOnReleaseHdlr",null);
   _root.tsw_inp = _root.Info_Setting_Mc.btn_on_mc;
}
function fc_btn_InSecSecOnReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_on_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_InSec1UpdSts();
}
function fc_btn_InSecSecOffPressHdlr()
{
   MFExt.command(BID_INFOVERSEC_SECMODEOFF);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_off_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_Setting_Mc.btn_off_mc.gotoAndStop(_global.nBtnPress);
   _root.Info_Setting_Mc.btn_off_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_InSecSecOffReleaseHdlr",null);
   _root.tsw_inp = _root.Info_Setting_Mc.btn_off_mc;
}
function fc_btn_InSecSecOffReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_off_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_InSec1UpdSts();
}
function fc_btn_InSecNum0PressHdlr()
{
   MFExt.command(BID_INFOVERSEC_0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_num0_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_Setting_Mc.btn_num0_mc.gotoAndStop(_global.nBtnPress);
   _root.Info_Setting_Mc.btn_num0_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_InSecNum0ReleaseHdlr",null);
   _root.tsw_inp = _root.Info_Setting_Mc.btn_num0_mc;
}
function fc_btn_InSecNum0ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_num0_mc.tdn == ON)
   {
      return undefined;
   }
   switch(nCurrentMode)
   {
      case N_MODE_INSEC2:
         fc_com_InSec2UpdSts();
         return;
      case N_MODE_INSEC3:
         fc_com_InSec3UpdSts();
         return;
      case N_MODE_INSEC4:
         fc_com_InSec4UpdSts();
         return;
      default:
         return;
   }
}
function fc_btn_InSecNum1PressHdlr()
{
   MFExt.command(BID_INFOVERSEC_1);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_num1_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_Setting_Mc.btn_num1_mc.gotoAndStop(_global.nBtnPress);
   _root.Info_Setting_Mc.btn_num1_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_InSecNum1ReleaseHdlr",null);
   _root.tsw_inp = _root.Info_Setting_Mc.btn_num1_mc;
}
function fc_btn_InSecNum1ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_num1_mc.tdn == ON)
   {
      return undefined;
   }
   switch(nCurrentMode)
   {
      case N_MODE_INSEC2:
         fc_com_InSec2UpdSts();
         return;
      case N_MODE_INSEC3:
         fc_com_InSec3UpdSts();
         return;
      case N_MODE_INSEC4:
         fc_com_InSec4UpdSts();
         return;
      default:
         return;
   }
}
function fc_btn_InSecNum2PressHdlr()
{
   MFExt.command(BID_INFOVERSEC_2);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_num2_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_Setting_Mc.btn_num2_mc.gotoAndStop(_global.nBtnPress);
   _root.Info_Setting_Mc.btn_num2_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_InSecNum2ReleaseHdlr",null);
   _root.tsw_inp = _root.Info_Setting_Mc.btn_num2_mc;
}
function fc_btn_InSecNum2ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_num2_mc.tdn == ON)
   {
      return undefined;
   }
   switch(nCurrentMode)
   {
      case N_MODE_INSEC2:
         fc_com_InSec2UpdSts();
         return;
      case N_MODE_INSEC3:
         fc_com_InSec3UpdSts();
         return;
      case N_MODE_INSEC4:
         fc_com_InSec4UpdSts();
         return;
      default:
         return;
   }
}
function fc_btn_InSecNum3PressHdlr()
{
   MFExt.command(BID_INFOVERSEC_3);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_num3_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_Setting_Mc.btn_num3_mc.gotoAndStop(_global.nBtnPress);
   _root.Info_Setting_Mc.btn_num3_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_InSecNum3ReleaseHdlr",null);
   _root.tsw_inp = _root.Info_Setting_Mc.btn_num3_mc;
}
function fc_btn_InSecNum3ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_num3_mc.tdn == ON)
   {
      return undefined;
   }
   switch(nCurrentMode)
   {
      case N_MODE_INSEC2:
         fc_com_InSec2UpdSts();
         return;
      case N_MODE_INSEC3:
         fc_com_InSec3UpdSts();
         return;
      case N_MODE_INSEC4:
         fc_com_InSec4UpdSts();
         return;
      default:
         return;
   }
}
function fc_btn_InSecNum4PressHdlr()
{
   MFExt.command(BID_INFOVERSEC_4);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_num4_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_Setting_Mc.btn_num4_mc.gotoAndStop(_global.nBtnPress);
   _root.Info_Setting_Mc.btn_num4_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_InSecNum4ReleaseHdlr",null);
   _root.tsw_inp = _root.Info_Setting_Mc.btn_num4_mc;
}
function fc_btn_InSecNum4ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_num4_mc.tdn == ON)
   {
      return undefined;
   }
   switch(nCurrentMode)
   {
      case N_MODE_INSEC2:
         fc_com_InSec2UpdSts();
         return;
      case N_MODE_INSEC3:
         fc_com_InSec3UpdSts();
         return;
      case N_MODE_INSEC4:
         fc_com_InSec4UpdSts();
         return;
      default:
         return;
   }
}
function fc_btn_InSecNum5PressHdlr()
{
   MFExt.command(BID_INFOVERSEC_5);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_num5_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_Setting_Mc.btn_num5_mc.gotoAndStop(_global.nBtnPress);
   _root.Info_Setting_Mc.btn_num5_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_InSecNum5ReleaseHdlr",null);
   _root.tsw_inp = _root.Info_Setting_Mc.btn_num5_mc;
}
function fc_btn_InSecNum5ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_num5_mc.tdn == ON)
   {
      return undefined;
   }
   switch(nCurrentMode)
   {
      case N_MODE_INSEC2:
         fc_com_InSec2UpdSts();
         return;
      case N_MODE_INSEC3:
         fc_com_InSec3UpdSts();
         return;
      case N_MODE_INSEC4:
         fc_com_InSec4UpdSts();
         return;
      default:
         return;
   }
}
function fc_btn_InSecNum6PressHdlr()
{
   MFExt.command(BID_INFOVERSEC_6);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_num6_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_Setting_Mc.btn_num6_mc.gotoAndStop(_global.nBtnPress);
   _root.Info_Setting_Mc.btn_num6_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_InSecNum6ReleaseHdlr",null);
   _root.tsw_inp = _root.Info_Setting_Mc.btn_num6_mc;
}
function fc_btn_InSecNum6ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_num6_mc.tdn == ON)
   {
      return undefined;
   }
   switch(nCurrentMode)
   {
      case N_MODE_INSEC2:
         fc_com_InSec2UpdSts();
         return;
      case N_MODE_INSEC3:
         fc_com_InSec3UpdSts();
         return;
      case N_MODE_INSEC4:
         fc_com_InSec4UpdSts();
         return;
      default:
         return;
   }
}
function fc_btn_InSecNum7PressHdlr()
{
   MFExt.command(BID_INFOVERSEC_7);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_num7_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_Setting_Mc.btn_num7_mc.gotoAndStop(_global.nBtnPress);
   _root.Info_Setting_Mc.btn_num7_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_InSecNum7ReleaseHdlr",null);
   _root.tsw_inp = _root.Info_Setting_Mc.btn_num7_mc;
}
function fc_btn_InSecNum7ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_num7_mc.tdn == ON)
   {
      return undefined;
   }
   switch(nCurrentMode)
   {
      case N_MODE_INSEC2:
         fc_com_InSec2UpdSts();
         return;
      case N_MODE_INSEC3:
         fc_com_InSec3UpdSts();
         return;
      case N_MODE_INSEC4:
         fc_com_InSec4UpdSts();
         return;
      default:
         return;
   }
}
function fc_btn_InSecNum8PressHdlr()
{
   MFExt.command(BID_INFOVERSEC_8);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_num8_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_Setting_Mc.btn_num8_mc.gotoAndStop(_global.nBtnPress);
   _root.Info_Setting_Mc.btn_num8_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_InSecNum8ReleaseHdlr",null);
   _root.tsw_inp = _root.Info_Setting_Mc.btn_num8_mc;
}
function fc_btn_InSecNum8ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_num8_mc.tdn == ON)
   {
      return undefined;
   }
   switch(nCurrentMode)
   {
      case N_MODE_INSEC2:
         fc_com_InSec2UpdSts();
         return;
      case N_MODE_INSEC3:
         fc_com_InSec3UpdSts();
         return;
      case N_MODE_INSEC4:
         fc_com_InSec4UpdSts();
         return;
      default:
         return;
   }
}
function fc_btn_InSecNum9PressHdlr()
{
   MFExt.command(BID_INFOVERSEC_9);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_num9_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_Setting_Mc.btn_num9_mc.gotoAndStop(_global.nBtnPress);
   _root.Info_Setting_Mc.btn_num9_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_InSecNum9ReleaseHdlr",null);
   _root.tsw_inp = _root.Info_Setting_Mc.btn_num9_mc;
}
function fc_btn_InSecNum9ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_num9_mc.tdn == ON)
   {
      return undefined;
   }
   switch(nCurrentMode)
   {
      case N_MODE_INSEC2:
         fc_com_InSec2UpdSts();
         return;
      case N_MODE_INSEC3:
         fc_com_InSec3UpdSts();
         return;
      case N_MODE_INSEC4:
         fc_com_InSec4UpdSts();
         return;
      default:
         return;
   }
}
function fc_btn_InSecBsPressHdlr()
{
   MFExt.command(BID_INFOVERSEC_BS);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_numbs_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_Setting_Mc.btn_numbs_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_InSecBsReleaseHdlr",null);
   _root.tsw_inp = _root.Info_Setting_Mc.btn_numbs_mc;
}
function fc_btn_InSecBsReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_numbs_mc.tdn == ON)
   {
      return undefined;
   }
   switch(nCurrentMode)
   {
      case N_MODE_INSEC2:
         fc_com_InSec2UpdSts();
         return;
      case N_MODE_INSEC3:
         fc_com_InSec3UpdSts();
         return;
      case N_MODE_INSEC4:
         fc_com_InSec4UpdSts();
         return;
      default:
         return;
   }
}
function fc_btn_InSecDonPressHdlr()
{
   MFExt.command(BID_INFOVERSEC_DONE);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_numdon_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_Setting_Mc.btn_numdon_mc.gotoAndStop(_global.nBtnPress);
   _root.Info_Setting_Mc.btn_numdon_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_InSecDonReleaseHdlr",null);
   _root.tsw_inp = _root.Info_Setting_Mc.btn_numdon_mc;
}
function fc_btn_InSecDonReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_numdon_mc.tdn == ON)
   {
      return undefined;
   }
   switch(nCurrentMode)
   {
      case N_MODE_INSEC2:
         fc_com_InSec2UpdSts();
         return;
      case N_MODE_INSEC3:
         fc_com_InSec3UpdSts();
         return;
      case N_MODE_INSEC4:
         fc_com_InSec4UpdSts();
         return;
      default:
         return;
   }
}
function fc_btn_InBltRdPressHdlr()
{
   MFExt.command(BID_INFO_BLTRD);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_rd_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_Setting_Mc.btn_rd_mc.gotoAndStop(_global.nBtnPress);
   _root.Info_Setting_Mc.btn_rd_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.Info_Setting_Mc.btn_rd_mc.btn_text1.textColor = N_TXTCOLOR_BLACK;
   _root.Info_Setting_Mc.btn_rd_mc.btn_text2.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_InBltRdReleaseHdlr",null);
   _root.tsw_inp = _root.Info_Setting_Mc.btn_rd_mc;
}
function fc_btn_InBltRdReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_rd_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_InBltUpdSts();
}
function fc_btn_InBltCpPressHdlr()
{
   MFExt.command(BID_INFO_BLTCP);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_cp_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_Setting_Mc.btn_cp_mc.gotoAndStop(_global.nBtnPress);
   _root.Info_Setting_Mc.btn_cp_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.Info_Setting_Mc.btn_cp_mc.btn_text1.textColor = N_TXTCOLOR_BLACK;
   _root.Info_Setting_Mc.btn_cp_mc.btn_text2.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_InBltCpReleaseHdlr",null);
   _root.tsw_inp = _root.Info_Setting_Mc.btn_cp_mc;
}
function fc_btn_InBltCpReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_cp_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_InBltUpdSts();
}
function fc_btn_InBltCppPressHdlr()
{
   MFExt.command(BID_INFO_BLTCPP);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_cpp_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_Setting_Mc.btn_cpp_mc.gotoAndStop(_global.nBtnPress);
   _root.Info_Setting_Mc.btn_cpp_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.Info_Setting_Mc.btn_cpp_mc.btn_text1.textColor = N_TXTCOLOR_BLACK;
   _root.Info_Setting_Mc.btn_cpp_mc.btn_text2.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_InBltCppReleaseHdlr",null);
   _root.tsw_inp = _root.Info_Setting_Mc.btn_cpp_mc;
}
function fc_btn_InBltCppReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_cpp_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_InBltUpdSts();
}
function fc_btn_InBltDbsPressHdlr()
{
   MFExt.command(BID_INFO_BLTDBS);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_dbs_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_Setting_Mc.btn_dbs_mc.gotoAndStop(_global.nBtnPress);
   _root.Info_Setting_Mc.btn_dbs_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.Info_Setting_Mc.btn_dbs_mc.btn_text1.textColor = N_TXTCOLOR_BLACK;
   _root.Info_Setting_Mc.btn_dbs_mc.btn_text2.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_InBltDbsReleaseHdlr",null);
   _root.tsw_inp = _root.Info_Setting_Mc.btn_dbs_mc;
}
function fc_btn_InBltDbsReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_dbs_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_InBltUpdSts();
}
function fc_btn_InBltPsPressHdlr()
{
   MFExt.command(BID_INFO_BLTPS);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_ps_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_Setting_Mc.btn_ps_mc.gotoAndStop(_global.nBtnPress);
   _root.Info_Setting_Mc.btn_ps_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.Info_Setting_Mc.btn_ps_mc.btn_text1.textColor = N_TXTCOLOR_BLACK;
   _root.Info_Setting_Mc.btn_ps_mc.btn_text2.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_InBltPsReleaseHdlr",null);
   _root.tsw_inp = _root.Info_Setting_Mc.btn_ps_mc;
}
function fc_btn_InBltPsReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_ps_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_InBltUpdSts();
}
function fc_btn_InBltBckPressHdlr()
{
   MFExt.command(BID_INFO_BACK);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_back_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_Setting_Mc.btn_back_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_InBltBckReleaseHdlr",null);
   _root.tsw_inp = _root.Info_Setting_Mc.btn_back_mc;
}
function fc_btn_InBltBckReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_back_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_InBltUpdSts();
}
function fc_btn_InSetD1BckPressHdlr()
{
   MFExt.command(BID_INFO_BACK);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_back_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_Setting_Mc.btn_back_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_InSetD1BckReleaseHdlr",null);
   _root.tsw_inp = _root.Info_Setting_Mc.btn_back_mc;
}
function fc_btn_InSetD1BckReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_back_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_InSetD1UpdSts();
}
function fc_btn_InSetD1LupPressHdlr()
{
   MFExt.command(BID_INFO_PAGEUP);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_listup1_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_Setting_Mc.btn_listup1_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_InSetD1LupReleaseHdlr",null);
   _root.tsw_inp = _root.Info_Setting_Mc.btn_listup1_mc;
}
function fc_btn_InSetD1LupReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_listup1_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_InSetD1UpdSts();
}
function fc_btn_InSetD1LdnPressHdlr()
{
   MFExt.command(BID_INFO_PAGEDOWN);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_listdn1_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_Setting_Mc.btn_listdn1_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_InSetD1LdnReleaseHdlr",null);
   _root.tsw_inp = _root.Info_Setting_Mc.btn_listdn1_mc;
}
function fc_btn_InSetD1LdnReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_listdn_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_InSetD1UpdSts();
}
function fc_btn_InSetD1DelPressHdlr()
{
   MFExt.command(BID_INFO_DELPERSONDATA);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_deletepersondata_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_Setting_Mc.btn_deletepersondata_mc.gotoAndStop(_global.nBtnPress);
   _root.Info_Setting_Mc.btn_deletepersondata_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_InSetD1DelReleaseHdlr",null);
   _root.tsw_inp = _root.Info_Setting_Mc.btn_deletepersondata_mc;
}
function fc_btn_InSetD1DelReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_deletepersondata_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_InSetD1UpdSts();
}
function fc_btn_InSetD1IniPressHdlr()
{
   MFExt.command(BID_INFO_DEFAULT1);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_default_bottom_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_Setting_Mc.btn_default_bottom_mc.gotoAndStop(_global.nBtnPress);
   _root.Info_Setting_Mc.btn_default_bottom_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_InSetD1IniReleaseHdlr",null);
   _root.tsw_inp = _root.Info_Setting_Mc.btn_default_bottom_mc;
}
function fc_btn_InSetD1IniReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_default_bottom_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_InSetD1UpdSts();
}
function fc_btn_InSetD1ColGrnPressHdlr()
{
   MFExt.command(BID_INFO_GREEN);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_green_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_Setting_Mc.btn_green_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_InSetD1ColGrnReleaseHdlr",null);
   _root.tsw_inp = _root.Info_Setting_Mc.btn_green_mc;
}
function fc_btn_InSetD1ColGrnReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_green_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_InSetD1UpdSts();
}
function fc_btn_InSetD1ColAmbPressHdlr()
{
   MFExt.command(BID_INFO_AMBER);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_amber_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_Setting_Mc.btn_amber_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_InSetD1ColAmbReleaseHdlr",null);
   _root.tsw_inp = _root.Info_Setting_Mc.btn_amber_mc;
}
function fc_btn_InSetD1ColAmbReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_amber_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_InSetD1UpdSts();
}
function fc_btn_InSetD1ColBluPressHdlr()
{
   MFExt.command(BID_INFO_BLUE);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_blue_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_Setting_Mc.btn_blue_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_InSetD1ColBluReleaseHdlr",null);
   _root.tsw_inp = _root.Info_Setting_Mc.btn_blue_mc;
}
function fc_btn_InSetD1ColBluReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_blue_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_InSetD1UpdSts();
}
function fc_btn_InSetD1ColBlkPressHdlr()
{
   MFExt.command(BID_INFO_WHITE);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_balck_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_Setting_Mc.btn_balck_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_InSetD1ColBlkReleaseHdlr",null);
   _root.tsw_inp = _root.Info_Setting_Mc.btn_balck_mc;
}
function fc_btn_InSetD1ColBlkReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_balck_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_InSetD1UpdSts();
}
function fc_btn_InSetD1OpnCstPressHdlr()
{
   MFExt.command(BID_INFO_CUSTOM);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_customized_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_Setting_Mc.btn_customized_mc.gotoAndStop(_global.nBtnPress);
   _root.Info_Setting_Mc.btn_customized_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_InSetD1OpnCstReleaseHdlr",null);
   _root.tsw_inp = _root.Info_Setting_Mc.btn_customized_mc;
}
function fc_btn_InSetD1OpnCstReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_customized_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_InSetD1UpdSts();
}
function fc_btn_InSetD1OpnDftPressHdlr()
{
   MFExt.command(BID_INFO_DEFAULT);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_default_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_Setting_Mc.btn_default_mc.gotoAndStop(_global.nBtnPress);
   _root.Info_Setting_Mc.btn_default_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_InSetD1OpnDftReleaseHdlr",null);
   _root.tsw_inp = _root.Info_Setting_Mc.btn_default_mc;
}
function fc_btn_InSetD1OpnDftReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_default_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_InSetD1UpdSts();
}
function fc_btn_InSetD1DnHedPressHdlr()
{
   MFExt.command(BID_INFO_HEADLIGHT);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_headlight_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_Setting_Mc.btn_headlight_mc.gotoAndStop(_global.nBtnPress);
   _root.Info_Setting_Mc.btn_headlight_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_InSetD1DnHedReleaseHdlr",null);
   _root.tsw_inp = _root.Info_Setting_Mc.btn_headlight_mc;
}
function fc_btn_InSetD1DnHedReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_headlight_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_InSetD1UpdSts();
}
function fc_btn_InSetD1DnTimPressHdlr()
{
   MFExt.command(BID_INFO_TIME);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_time_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_Setting_Mc.btn_time_mc.gotoAndStop(_global.nBtnPress);
   _root.Info_Setting_Mc.btn_time_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_InSetD1DnTimReleaseHdlr",null);
   _root.tsw_inp = _root.Info_Setting_Mc.btn_time_mc;
}
function fc_btn_InSetD1DnTimReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_time_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_InSetD1UpdSts();
}
function fc_btn_InSetD1DnNonPressHdlr()
{
   MFExt.command(BID_INFO_NONE);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_none_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_Setting_Mc.btn_none_mc.gotoAndStop(_global.nBtnPress);
   _root.Info_Setting_Mc.btn_none_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_InSetD1DnNonReleaseHdlr",null);
   _root.tsw_inp = _root.Info_Setting_Mc.btn_none_mc;
}
function fc_btn_InSetD1DnNonReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_none_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_InSetD1UpdSts();
}
function fc_btn_InSetD1DnSetPressHdlr()
{
   MFExt.command(BID_INFO_DNCHANGE);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_set_middle_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_Setting_Mc.btn_set_middle_mc.gotoAndStop(_global.nBtnPress);
   _root.Info_Setting_Mc.btn_set_middle_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_InSetD1DnSetReleaseHdlr",null);
   _root.tsw_inp = _root.Info_Setting_Mc.btn_set_middle_mc;
}
function fc_btn_InSetD1DnSetReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_set_middle_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_InSetD1UpdSts();
}
function fc_btn_InSetD1DnDayPressHdlr()
{
   MFExt.command(BID_INFO_DNDAY);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_set_day_mc == ON)
   {
      return undefined;
   }
   _root.Info_Setting_Mc.btn_set_day_mc.gotoAndStop(_global.nBtnPress);
   _root.Info_Setting_Mc.btn_set_day_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_InSetD1DnDayReleaseHdlr",null);
   _root.tsw_inp = _root.Info_Setting_Mc.btn_set_day_mc;
}
function fc_btn_InSetD1DnDayReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_set_day_mc == ON)
   {
      return undefined;
   }
   fc_com_InSetD1UpdSts();
}
function fc_btn_InSetD1DnNgtPressHdlr()
{
   MFExt.command(BID_INFO_DNNIGHT);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_set_night_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_Setting_Mc.btn_set_night_mc.gotoAndStop(_global.nBtnPress);
   _root.Info_Setting_Mc.btn_set_night_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_InSetD1DnNgtReleaseHdlr",null);
   _root.tsw_inp = _root.Info_Setting_Mc.btn_set_night_mc;
}
function fc_btn_InSetD1DnNgtReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_set_night_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_InSetD1UpdSts();
}
function fc_btn_InSetD1VrcPressHdlr()
{
   MFExt.command(BID_INFO_VOICEREC);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_voice_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_Setting_Mc.btn_voice_mc.gotoAndStop(_global.nBtnPress);
   _root.Info_Setting_Mc.btn_voice_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_InSetD1VrcReleaseHdlr",null);
   _root.tsw_inp = _root.Info_Setting_Mc.btn_voice_mc;
}
function fc_btn_InSetD1VrcReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_voice_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_InSetD1UpdSts();
}
function fc_btn_InSetD1SbrPressHdlr()
{
   MFExt.command(BID_INFO_PAGESCR);
}
function fc_btn_InSetD2BckPressHdlr()
{
   MFExt.command(BID_INFO_BACK);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_back_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_Setting_Mc.btn_back_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_InSetD2BckReleaseHdlr",null);
   _root.tsw_inp = _root.Info_Setting_Mc.btn_back_mc;
}
function fc_btn_InSetD2BckReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_back_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_InSetD2UpdSts();
}
function fc_btn_InSetD2LupPressHdlr()
{
   MFExt.command(BID_INFO_PAGEUP);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_listup_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_Setting_Mc.btn_listup_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_InSetD2LupReleaseHdlr",null);
   _root.tsw_inp = _root.Info_Setting_Mc.btn_listup_mc;
}
function fc_btn_InSetD2LupReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_listup_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_InSetD2UpdSts();
}
function fc_btn_InSetD2LdnPressHdlr()
{
   MFExt.command(BID_INFO_PAGEDOWN);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_listdn_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_Setting_Mc.btn_listdn_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_InSetD2LdnReleaseHdlr",null);
   _root.tsw_inp = _root.Info_Setting_Mc.btn_listdn_mc;
}
function fc_btn_InSetD2LdnReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_listdn_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_InSetD2UpdSts();
}
function fc_btn_InSetD2DelPressHdlr()
{
   MFExt.command(BID_INFO_DELPERSONDATA);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_deletepersondata_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_Setting_Mc.btn_deletepersondata_mc.gotoAndStop(_global.nBtnPress);
   _root.Info_Setting_Mc.btn_deletepersondata_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_InSetD2DelReleaseHdlr",null);
   _root.tsw_inp = _root.Info_Setting_Mc.btn_deletepersondata_mc;
}
function fc_btn_InSetD2DelReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_deletepersondata_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_InSetD2UpdSts();
}
function fc_btn_InSetD2IniPressHdlr()
{
   MFExt.command(BID_INFO_DEFAULT1);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_default_bottom_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_Setting_Mc.btn_default_bottom_mc.gotoAndStop(_global.nBtnPress);
   _root.Info_Setting_Mc.btn_default_bottom_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_InSetD2IniReleaseHdlr",null);
   _root.tsw_inp = _root.Info_Setting_Mc.btn_default_bottom_mc;
}
function fc_btn_InSetD2IniReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_default_bottom_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_InSetD2UpdSts();
}
function fc_btn_InSetD2OpeOnPressHdlr()
{
   MFExt.command(BID_INFO_GUIDETONEON);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_guidetoneon_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_Setting_Mc.btn_guidetoneon_mc.gotoAndStop(_global.nBtnPress);
   _root.Info_Setting_Mc.btn_guidetoneon_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_InSetD2OpeOnReleaseHdlr",null);
   _root.tsw_inp = _root.Info_Setting_Mc.btn_guidetoneon_mc;
}
function fc_btn_InSetD2OpeOnReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_guidetoneon_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_InSetD2UpdSts();
}
function fc_btn_InSetD2OpeOffPressHdlr()
{
   MFExt.command(BID_INFO_GUIDETONEOFF);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_guidetoneoff_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Info_Setting_Mc.btn_guidetoneoff_mc.gotoAndStop(_global.nBtnPress);
   _root.Info_Setting_Mc.btn_guidetoneoff_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_InSetD2OpeOffReleasesHdlr",null);
   _root.tsw_inp = _root.Info_Setting_Mc.btn_guidetoneoff_mc;
}
function fc_btn_InSetD2OpeOffReleasesHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Info_Setting_Mc.btn_guidetoneoff_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_InSetD2UpdSts();
}
function fc_btn_InSetD2SbrPressHdlr()
{
   MFExt.command(BID_INFO_PAGESCR);
}
