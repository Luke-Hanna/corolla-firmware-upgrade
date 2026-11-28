function fc_com_InTopSetHdlr()
{
   _root.Info_All_Mc.btn_setting_mc.onPress = fc_btn_InTopSetPressHdlr;
   _root.Info_All_Mc.btn_setting_mc.onRelease = fc_btn_InTopSetReleaseHdlr;
   _root.Info_All_Mc.btn_setting_mc.onReleaseOutside = fc_btn_InTopSetReleaseHdlr;
   _root.Info_All_Mc.btn_avswversion_mc.onPress = fc_btn_InTopVerPressHdlr;
   _root.Info_All_Mc.btn_avswversion_mc.onRelease = fc_btn_InTopVerReleaseHdlr;
   _root.Info_All_Mc.btn_avswversion_mc.onReleaseOutside = fc_btn_InTopVerReleaseHdlr;
   _root.Info_All_Mc.btn_divxvod_mc.onPress = fc_btn_InTopDivxPressHdlr;
   _root.Info_All_Mc.btn_divxvod_mc.onRelease = fc_btn_InTopDivxReleaseHdlr;
   _root.Info_All_Mc.btn_divxvod_mc.onReleaseOutside = fc_btn_InTopDivxReleaseHdlr;
   _root.Info_All_Mc.btn_syschk_mc.onPress = fc_btn_InTopChkPressHdlr;
   _root.Info_All_Mc.btn_syschk_mc.onRelease = fc_btn_InTopChkReleaseHdlr;
   _root.Info_All_Mc.btn_syschk_mc.onReleaseOutside = fc_btn_InTopChkReleaseHdlr;
   _root.Info_All_Mc.btn_language_mc.onPress = fc_btn_InTopLngPressHdlr;
   _root.Info_All_Mc.btn_language_mc.onRelease = fc_btn_InTopLngReleaseHdlr;
   _root.Info_All_Mc.btn_language_mc.onReleaseOutside = fc_btn_InTopLngReleaseHdlr;
   _root.Info_All_Mc.btn_security_mc.onPress = fc_btn_InTopSecPressHdlr;
   _root.Info_All_Mc.btn_security_mc.onRelease = fc_btn_InTopSecReleaseHdlr;
   _root.Info_All_Mc.btn_security_mc.onReleaseOutside = fc_btn_InTopSecReleaseHdlr;
   _root.Info_All_Mc.btn_sdeject_mc.onPress = fc_btn_InTopSdPressHdlr;
   _root.Info_All_Mc.btn_sdeject_mc.onRelease = fc_btn_InTopSdReleaseHdlr;
   _root.Info_All_Mc.btn_sdeject_mc.onReleaseOutside = fc_btn_InTopSdReleaseHdlr;
   _root.Info_All_Mc.btn_bluetooth_mc.onPress = fc_btn_InTopBtPressHdlr;
   _root.Info_All_Mc.btn_bluetooth_mc.onRelease = fc_btn_InTopBtReleaseHdlr;
   _root.Info_All_Mc.btn_bluetooth_mc.onReleaseOutside = fc_btn_InTopBtReleaseHdlr;
   _root.Info_Setting_Mc.non_mc.onPress = fc_btn_NonPressHdlr;
}
function fc_com_AmDelSetHdlr()
{
   _root.tsw_inp = null;
   delete _root.Info_All_Mc.btn_setting_mc.onPress;
   delete _root.Info_All_Mc.btn_setting_mc.onRelease;
   delete _root.Info_All_Mc.btn_setting_mc.onReleaseOutside;
   delete _root.Info_All_Mc.btn_avswversion_mc.onPress;
   delete _root.Info_All_Mc.btn_avswversion_mc.onRelease;
   delete _root.Info_All_Mc.btn_avswversion_mc.onReleaseOutside;
   delete _root.Info_All_Mc.btn_divxvod_mc.onPress;
   delete _root.Info_All_Mc.btn_divxvod_mc.onRelease;
   delete _root.Info_All_Mc.btn_divxvod_mc.onReleaseOutside;
   delete _root.Info_All_Mc.btn_syschk_mc.onPress;
   delete _root.Info_All_Mc.btn_syschk_mc.onRelease;
   delete _root.Info_All_Mc.btn_syschk_mc.onReleaseOutside;
   delete _root.Info_All_Mc.btn_language_mc.onPress;
   delete _root.Info_All_Mc.btn_language_mc.onRelease;
   delete _root.Info_All_Mc.btn_language_mc.onReleaseOutside;
   delete _root.Info_All_Mc.btn_security_mc.onPress;
   delete _root.Info_All_Mc.btn_security_mc.onRelease;
   delete _root.Info_All_Mc.btn_security_mc.onReleaseOutside;
   delete _root.Info_All_Mc.btn_sdeject_mc.onPress;
   delete _root.Info_All_Mc.btn_sdeject_mc.onRelease;
   delete _root.Info_All_Mc.btn_sdeject_mc.onReleaseOutside;
   delete _root.Info_All_Mc.btn_bluetooth_mc.onPress;
   delete _root.Info_All_Mc.btn_bluetooth_mc.onRelease;
   delete _root.Info_All_Mc.btn_bluetooth_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.non_mc.onPress;
}
function fc_com_InTopUpdSts()
{
   fc_com_SetBtn(_root.Info_All_Mc.btn_setting_mc,Number(bf_sts_InTop.STUP_INTOP_BTN_SET));
   fc_com_SetBtn(_root.Info_All_Mc.btn_avswversion_mc,Number(bf_sts_InTop.STUP_INTOP_BTN_VER));
   fc_com_SetBtn(_root.Info_All_Mc.btn_divxvod_mc,Number(bf_sts_InTop.STUP_INTOP_BTN_DIX));
   if(Number(bf_sts_InTop.STUP_INTOP_BTN_DIX) == DRW_BTNATR_NONE)
   {
      _root.Info_All_Mc.btn_syschk_mc._x = 66;
      _root.Info_All_Mc.SkinChg_syschk_mc._x = 66;
      _root.Info_All_Mc.btn_language_mc._x = 204;
      _root.Info_All_Mc.SkinChg_language_mc_x = 204;
      _root.Info_All_Mc.btn_security_mc._x = 204;
      _root.Info_All_Mc.SkinChg_security_mc._x = 204;
   }
   fc_com_SetBtn(_root.Info_All_Mc.btn_syschk_mc,Number(bf_sts_InTop.STUP_INTOP_BTN_CHK));
   fc_com_SetBtn(_root.Info_All_Mc.btn_language_mc,Number(bf_sts_InTop.STUP_INTOP_BTN_LNG));
   fc_com_SetBtn(_root.Info_All_Mc.btn_security_mc,Number(bf_sts_InTop.STUP_INTOP_BTN_SEC));
   fc_com_SetBtn(_root.Info_All_Mc.btn_sdeject_mc,Number(bf_sts_InTop.STUP_INTOP_BTN_SD));
   fc_com_SetBtn(_root.Info_All_Mc.btn_bluetooth_mc,Number(bf_sts_InTop.STUP_INTOP_BTN_BT));
   _root.intop_btn_lng = fc_com_SkinClrBtnUpd(_root.intop_btn_lng,_root.Info_All_Mc.SkinChg_language_mc,Number(bf_sts_InTop.STUP_INTOP_BTN_LNG));
   _root.intop_btn_sec = fc_com_SkinClrBtnUpd(_root.intop_btn_sec,_root.Info_All_Mc.SkinChg_security_mc,Number(bf_sts_InTop.STUP_INTOP_BTN_SEC));
   _root.intop_btn_dix = fc_com_SkinClrBtnUpd(_root.btn_divxvod_mc,_root.Info_All_Mc.SkinChg_divxvod_mc,Number(bf_sts_InTop.STUP_INTOP_BTN_DIX));
   _root.Info_All_Mc.btn_setting_mc.btn_text.text = bf_sts_InTop.STUP_INTOP_STR_BTNSET;
   _root.Info_All_Mc.btn_avswversion_mc.btn_text.text = bf_sts_InTop.STUP_INTOP_STR_BTNVER;
   _root.Info_All_Mc.btn_divxvod_mc.btn_text.text = bf_sts_InTop.STUP_INTOP_STR_BTNDIX1;
   _root.Info_All_Mc.btn_divxvod_mc.btn_1_text.text = bf_sts_InTop.STUP_INTOP_STR_BTNDIX2;
   _root.Info_All_Mc.btn_divxvod_mc.btn_2_text.text = bf_sts_InTop.STUP_INTOP_STR_BTNDIX3;
   _root.Info_All_Mc.btn_syschk_mc.btn_text.text = bf_sts_InTop.STUP_INTOP_STR_BTNCHK;
   _root.Info_All_Mc.btn_language_mc.btn_text.text = bf_sts_InTop.STUP_INTOP_STR_BTNLNG;
   _root.Info_All_Mc.btn_security_mc.btn_text.text = bf_sts_InTop.STUP_INTOP_STR_BTNSEC;
   _root.Info_All_Mc.btn_sdeject_mc.btn_text.text = bf_sts_InTop.STUP_INTOP_STR_BTNSD;
   _root.Info_All_Mc.btn_bluetooth_mc.btn_text.text = bf_sts_InTop.STUP_INTOP_STR_BTNBT;
}
function fc_com_InSet1SetHdlr()
{
   _root.Info_Setting_Mc.btn_back_mc.onPress = fc_btn_InSet1BckPressHdlr;
   _root.Info_Setting_Mc.btn_back_mc.onRelease = fc_btn_InSet1BckReleaseHdlr;
   _root.Info_Setting_Mc.btn_back_mc.onReleaseOutside = fc_btn_InSet1BckReleaseHdlr;
   _root.Info_Setting_Mc.btn_deletepersondata_mc.onPress = fc_btn_InSet1DelPressHdlr;
   _root.Info_Setting_Mc.btn_deletepersondata_mc.onRelease = fc_btn_InSet1DelReleaseHdlr;
   _root.Info_Setting_Mc.btn_deletepersondata_mc.onReleaseOutside = fc_btn_InSet1DelReleaseHdlr;
   _root.Info_Setting_Mc.btn_default_bottom_mc.onPress = fc_btn_InSet1IniPressHdlr;
   _root.Info_Setting_Mc.btn_default_bottom_mc.onRelease = fc_btn_InSet1IniReleaseHdlr;
   _root.Info_Setting_Mc.btn_default_bottom_mc.onReleaseOutside = fc_btn_InSet1IniReleaseHdlr;
   _root.Info_Setting_Mc.btn_listup1_mc.onPress = fc_btn_InSet1LupPressHdlr;
   _root.Info_Setting_Mc.btn_listup1_mc.onRelease = fc_btn_InSet1LupReleaseHdlr;
   _root.Info_Setting_Mc.btn_listup1_mc.onReleaseOutside = fc_btn_InSet1LupReleaseHdlr;
   _root.Info_Setting_Mc.btn_listdn1_mc.onPress = fc_btn_InSet1LdnPressHdlr;
   _root.Info_Setting_Mc.btn_listdn1_mc.onRelease = fc_btn_InSet1LdnReleaseHdlr;
   _root.Info_Setting_Mc.btn_listdn1_mc.onReleaseOutside = fc_btn_InSet1LdnReleaseHdlr;
   _root.Info_Setting_Mc.btn_green_mc.onPress = fc_btn_InSet1ColGrnPressHdlr;
   _root.Info_Setting_Mc.btn_green_mc.onRelease = fc_btn_InSet1ColGrnReleaseHdlr;
   _root.Info_Setting_Mc.btn_green_mc.onReleaseOutside = fc_btn_InSet1ColGrnReleaseHdlr;
   _root.Info_Setting_Mc.btn_amber_mc.onPress = fc_btn_InSet1ColAmbPressHdlr;
   _root.Info_Setting_Mc.btn_amber_mc.onRelease = fc_btn_InSet1ColAmbReleaseHdlr;
   _root.Info_Setting_Mc.btn_amber_mc.onReleaseOutside = fc_btn_InSet1ColAmbReleaseHdlr;
   _root.Info_Setting_Mc.btn_blue_mc.onPress = fc_btn_InSet1ColBluPressHdlr;
   _root.Info_Setting_Mc.btn_blue_mc.onRelease = fc_btn_InSet1ColBluReleaseHdlr;
   _root.Info_Setting_Mc.btn_blue_mc.onReleaseOutside = fc_btn_InSet1ColBluReleaseHdlr;
   _root.Info_Setting_Mc.btn_balck_mc.onPress = fc_btn_InSet1ColBlkPressHdlr;
   _root.Info_Setting_Mc.btn_balck_mc.onRelease = fc_btn_InSet1ColBlkReleaseHdlr;
   _root.Info_Setting_Mc.btn_balck_mc.onReleaseOutside = fc_btn_InSet1ColBlkReleaseHdlr;
   _root.Info_Setting_Mc.btn_default_mc.onPress = fc_btn_InSet1OpnDftPressHdlr;
   _root.Info_Setting_Mc.btn_default_mc.onRelease = fc_btn_InSet1OpnDftReleaseHdlr;
   _root.Info_Setting_Mc.btn_default_mc.onReleaseOutside = fc_btn_InSet1OpnDftReleaseHdlr;
   _root.Info_Setting_Mc.btn_customized_mc.onPress = fc_btn_InSet1OpnCstPressHdlr;
   _root.Info_Setting_Mc.btn_customized_mc.onRelease = fc_btn_InSet1OpnCstReleaseHdlr;
   _root.Info_Setting_Mc.btn_customized_mc.onReleaseOutside = fc_btn_InSet1OpnCstReleaseHdlr;
   _root.Info_Setting_Mc.btn_clockon_mc.onPress = fc_btn_InSet1ClkOnPressHdlr;
   _root.Info_Setting_Mc.btn_clockon_mc.onRelease = fc_btn_InSet1ClkOnReleaseHdlr;
   _root.Info_Setting_Mc.btn_clockon_mc.onReleaseOutside = fc_btn_InSet1ClkOnReleaseHdlr;
   _root.Info_Setting_Mc.btn_clockoff_mc.onPress = fc_btn_InSet1ClkOffPressHdlr;
   _root.Info_Setting_Mc.btn_clockoff_mc.onRelease = fc_btn_InSet1ClkOffReleaseHdlr;
   _root.Info_Setting_Mc.btn_clockoff_mc.onReleaseOutside = fc_btn_InSet1ClkOffReleaseHdlr;
   _root.Info_Setting_Mc.btn_timedisp12_mc.onPress = fc_btn_InSet1Tim12PressHdlr;
   _root.Info_Setting_Mc.btn_timedisp12_mc.onRelease = fc_btn_InSet1Tim12ReleaseHdlr;
   _root.Info_Setting_Mc.btn_timedisp12_mc.onReleaseOutside = fc_btn_InSet1Tim12ReleaseHdlr;
   _root.Info_Setting_Mc.btn_timedisp24_mc.onPress = fc_btn_InSet1Tim24PressHdlr;
   _root.Info_Setting_Mc.btn_timedisp24_mc.onRelease = fc_btn_InSet1Tim24ReleaseHdlr;
   _root.Info_Setting_Mc.btn_timedisp24_mc.onReleaseOutside = fc_btn_InSet1Tim24ReleaseHdlr;
   _root.Info_Setting_Mc.btn_zeroset_mc.onPress = fc_btn_InSet1TznSetPressHdlr;
   _root.Info_Setting_Mc.btn_zeroset_mc.onRelease = fc_btn_InSet1TznSetReleaseHdlr;
   _root.Info_Setting_Mc.btn_zeroset_mc.onReleaseOutside = fc_btn_InSet1TznSetReleaseHdlr;
   _root.Info_Setting_Mc.ind_listbase_mc.onPress = fc_btn_InSet1SbrPressHdlr;
   _root.Info_Setting_Mc.ScrollBar_Mc.onPress = fc_btn_NonPressHdlr;
   _root.Info_Setting_Mc.non_mc.onPress = fc_btn_NonPressHdlr;
}
function fc_com_InSet1DelHdlr()
{
   _root.tsw_inp = null;
   delete _root.Info_Setting_Mc.btn_back_mc.onPress;
   delete _root.Info_Setting_Mc.btn_back_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_back_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_deletepersondata_mc.onPress;
   delete _root.Info_Setting_Mc.btn_deletepersondata_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_deletepersondata_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_default_bottom_mc.onPress;
   delete _root.Info_Setting_Mc.btn_default_bottom_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_default_bottom_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_listup1_mc.onPress;
   delete _root.Info_Setting_Mc.btn_listup1_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_listup1_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_listdn1_mc.onPress;
   delete _root.Info_Setting_Mc.btn_listdn1_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_listdn1_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_green_mc.onPress;
   delete _root.Info_Setting_Mc.btn_green_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_green_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_amber_mc.onPress;
   delete _root.Info_Setting_Mc.btn_amber_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_amber_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_blue_mc.onPress;
   delete _root.Info_Setting_Mc.btn_blue_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_blue_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_balck_mc.onPress;
   delete _root.Info_Setting_Mc.btn_balck_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_balck_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_default_mc.onPress;
   delete _root.Info_Setting_Mc.btn_default_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_default_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_customized_mc.onPress;
   delete _root.Info_Setting_Mc.btn_customized_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_customized_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_clockon_mc.onPress;
   delete _root.Info_Setting_Mc.btn_clockon_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_clockon_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_clockoff_mc.onPress;
   delete _root.Info_Setting_Mc.btn_clockoff_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_clockoff_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_timedisp12_mc.onPress;
   delete _root.Info_Setting_Mc.btn_timedisp12_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_timedisp12_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_timedisp24_mc.onPress;
   delete _root.Info_Setting_Mc.btn_timedisp24_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_timedisp24_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_zeroset_mc.onPress;
   delete _root.Info_Setting_Mc.btn_zeroset_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_zeroset_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.ind_listbase_mc.onPress;
   delete _root.Info_Setting_Mc.non_mc.onPress;
}
function fc_com_InSet1UpdSts()
{
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_back_mc,Number(bf_sts_InSet1.STUP_INSET1_BTN_BACK));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_deletepersondata_mc,Number(bf_sts_InSet1.STUP_INSET1_BTN_DEL));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_default_bottom_mc,Number(bf_sts_InSet1.STUP_INSET1_BTN_SETINI));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_listup1_mc,Number(bf_sts_InSet1.STUP_INSET1_BTN_LUP));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_listdn1_mc,Number(bf_sts_InSet1.STUP_INSET1_BTN_LDN));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_green_mc,Number(bf_sts_InSet1.STUP_INSET1_BTN_GREEN));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_amber_mc,Number(bf_sts_InSet1.STUP_INSET1_BTN_AMBER));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_blue_mc,Number(bf_sts_InSet1.STUP_INSET1_BTN_BLUE));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_balck_mc,Number(bf_sts_InSet1.STUP_INSET1_BTN_BLACK));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_default_mc,Number(bf_sts_InSet1.STUP_INSET1_BTN_OPNDT));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_customized_mc,Number(bf_sts_InSet1.STUP_INSET1_BTN_OPNCM));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_clockon_mc,Number(bf_sts_InSet1.STUP_INSET1_BTN_CLKON));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_clockoff_mc,Number(bf_sts_InSet1.STUP_INSET1_BTN_CLKOFF));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_timedisp12_mc,Number(bf_sts_InSet1.STUP_INSET1_BTN_TIM12));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_timedisp24_mc,Number(bf_sts_InSet1.STUP_INSET1_BTN_TIM24));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_zeroset_mc,Number(bf_sts_InSet1.STUP_INSET1_BTN_TZONE));
   _root.inset1_btn_clkon = fc_com_SkinClrBtnUpd(_root.inset1_btn_clkon,_root.Info_Setting_Mc.SkinChg_clockon_mc,Number(bf_sts_InSet1.STUP_INSET1_BTN_CLKON));
   _root.inset1_btn_clkoff = fc_com_SkinClrBtnUpd(_root.inset1_btn_clkoff,_root.Info_Setting_Mc.SkinChg_clockoff_mc,Number(bf_sts_InSet1.STUP_INSET1_BTN_CLKOFF));
   _root.inset1_btn_tim12 = fc_com_SkinClrBtnUpd(_root.inset1_btn_tim12,_root.Info_Setting_Mc.SkinChg_timedisp12_mc,Number(bf_sts_InSet1.STUP_INSET1_BTN_TIM12));
   _root.inset1_btn_tim24 = fc_com_SkinClrBtnUpd(_root.inset1_btn_tim24,_root.Info_Setting_Mc.SkinChg_timedisp24_mc,Number(bf_sts_InSet1.STUP_INSET1_BTN_TIM24));
   _root.inset1_btn_tzone = fc_com_SkinClrBtnUpd(_root.inset1_btn_tzone,_root.Info_Setting_Mc.SkinChg_zeroset_mc,Number(bf_sts_InSet1.STUP_INSET1_BTN_TZONE));
   _root.Info_Setting_Mc.btn_deletepersondata_mc.btn_text.text = bf_sts_InSet1.STUP_INSET1_STR_BTNDEL;
   _root.Info_Setting_Mc.btn_default_bottom_mc.btn_text.text = bf_sts_InSet1.STUP_INSET1_STR_BTNSETINI;
   _root.Info_Setting_Mc.btn_default_mc.btn_text.text = bf_sts_InSet1.STUP_INSET1_STR_BTNOPNDT;
   _root.Info_Setting_Mc.btn_customized_mc.btn_text.text = bf_sts_InSet1.STUP_INSET1_STR_BTNOPNCM;
   _root.Info_Setting_Mc.btn_clockon_mc.btn_text.text = bf_sts_InSet1.STUP_INSET1_STR_BTNCLKON;
   _root.Info_Setting_Mc.btn_clockoff_mc.btn_text.text = bf_sts_InSet1.STUP_INSET1_STR_BTNCLKOFF;
   _root.Info_Setting_Mc.btn_timedisp12_mc.btn_text.text = bf_sts_InSet1.STUP_INSET1_STR_BTNTIM12;
   _root.Info_Setting_Mc.btn_timedisp24_mc.btn_text.text = bf_sts_InSet1.STUP_INSET1_STR_BTNTIM24;
   _root.Info_Setting_Mc.btn_zeroset_mc.btn_text.text = bf_sts_InSet1.STUP_INSET1_STR_BTNTZONE;
   _root.Info_Setting_Mc.Setting_Text.text = bf_sts_InSet1.STUP_INSET1_STR_TTLBAS;
   _root.Info_Setting_Mc.SkinPattern_Text.text = bf_sts_InSet1.STUP_INSET1_STR_DSPCOL;
   _root.Info_Setting_Mc.StartUp_Text.text = bf_sts_InSet1.STUP_INSET1_STR_DSPOPN;
   _root.Info_Setting_Mc.Clock_Text.text = bf_sts_InSet1.STUP_INSET1_STR_DSPCLK;
   _root.Info_Setting_Mc.TimeDisplay_Text.text = bf_sts_InSet1.STUP_INSET1_STR_DSPTIM;
   _root.Info_Setting_Mc.TimeZoneSetting_Text.text = bf_sts_InSet1.STUP_INSET1_STR_DSPTZN;
}
function fc_com_InSet2SetHdlr()
{
   _root.Info_Setting_Mc.btn_back_mc.onPress = fc_btn_InSet2BckPressHdlr;
   _root.Info_Setting_Mc.btn_back_mc.onRelease = fc_btn_InSet2BckReleaseHdlr;
   _root.Info_Setting_Mc.btn_back_mc.onReleaseOutside = fc_btn_InSet2BckReleaseHdlr;
   _root.Info_Setting_Mc.btn_deletepersondata_mc.onPress = fc_btn_InSet2DelPressHdlr;
   _root.Info_Setting_Mc.btn_deletepersondata_mc.onRelease = fc_btn_InSet2DelReleaseHdlr;
   _root.Info_Setting_Mc.btn_deletepersondata_mc.onReleaseOutside = fc_btn_InSet2DelReleaseHdlr;
   _root.Info_Setting_Mc.btn_default_bottom_mc.onPress = fc_btn_InSet2IniPressHdlr;
   _root.Info_Setting_Mc.btn_default_bottom_mc.onRelease = fc_btn_InSet2IniReleaseHdlr;
   _root.Info_Setting_Mc.btn_default_bottom_mc.onReleaseOutside = fc_btn_InSet2IniReleaseHdlr;
   _root.Info_Setting_Mc.btn_listup_mc.onPress = fc_btn_InSet2LupPressHdlr;
   _root.Info_Setting_Mc.btn_listup_mc.onRelease = fc_btn_InSet2LupReleaseHdlr;
   _root.Info_Setting_Mc.btn_listup_mc.onReleaseOutside = fc_btn_InSet2LupReleaseHdlr;
   _root.Info_Setting_Mc.btn_listdn_mc.onPress = fc_btn_InSet2LdnPressHdlr;
   _root.Info_Setting_Mc.btn_listdn_mc.onRelease = fc_btn_InSet2LdnReleaseHdlr;
   _root.Info_Setting_Mc.btn_listdn_mc.onReleaseOutside = fc_btn_InSet2LdnReleaseHdlr;
   _root.Info_Setting_Mc.btn_headlight_mc.onPress = fc_btn_InSet2DnHedPressHdlr;
   _root.Info_Setting_Mc.btn_headlight_mc.onRelease = fc_btn_InSet2DnHedReleaseHdlr;
   _root.Info_Setting_Mc.btn_headlight_mc.onReleaseOutside = fc_btn_InSet2DnHedReleaseHdlr;
   _root.Info_Setting_Mc.btn_time_mc.onPress = fc_btn_InSet2DnTimPressHdlr;
   _root.Info_Setting_Mc.btn_time_mc.onRelease = fc_btn_InSet2DnTimReleaseHdlr;
   _root.Info_Setting_Mc.btn_time_mc.onReleaseOutside = fc_btn_InSet2DnTimReleaseHdlr;
   _root.Info_Setting_Mc.btn_none_mc.onPress = fc_btn_InSet2DnNonPressHdlr;
   _root.Info_Setting_Mc.btn_none_mc.onRelease = fc_btn_InSet2DnNonReleaseHdlr;
   _root.Info_Setting_Mc.btn_none_mc.onReleaseOutside = fc_btn_InSet2DnNonReleaseHdlr;
   _root.Info_Setting_Mc.btn_set_middle_mc.onPress = fc_btn_InSet2DnSetPressHdlr;
   _root.Info_Setting_Mc.btn_set_middle_mc.onRelease = fc_btn_InSet2DnSetReleaseHdlr;
   _root.Info_Setting_Mc.btn_set_middle_mc.onReleaseOutside = fc_btn_InSet2DnSetReleaseHdlr;
   _root.Info_Setting_Mc.btn_set_day_mc.onPress = fc_btn_InSet2DnDayPressHdlr;
   _root.Info_Setting_Mc.btn_set_day_mc.onRelease = fc_btn_InSet2DnDayReleaseHdlr;
   _root.Info_Setting_Mc.btn_set_day_mc.onReleaseOutside = fc_btn_InSet2DnDayReleaseHdlr;
   _root.Info_Setting_Mc.btn_set_night_mc.onPress = fc_btn_InSet2DnNgtPressHdlr;
   _root.Info_Setting_Mc.btn_set_night_mc.onRelease = fc_btn_InSet2DnNgtReleaseHdlr;
   _root.Info_Setting_Mc.btn_set_night_mc.onReleaseOutside = fc_btn_InSet2DnNgtReleaseHdlr;
   _root.Info_Setting_Mc.btn_voice_mc.onPress = fc_btn_InSet2VrcPressHdlr;
   _root.Info_Setting_Mc.btn_voice_mc.onRelease = fc_btn_InSet2VrcReleaseHdlr;
   _root.Info_Setting_Mc.btn_voice_mc.onReleaseOutside = fc_btn_InSet2VrcReleaseHdlr;
   _root.Info_Setting_Mc.btn_guidetoneon_mc.onPress = fc_btn_InSet2OpeOnPressHdlr;
   _root.Info_Setting_Mc.btn_guidetoneon_mc.onRelease = fc_btn_InSet2OpeOnReleaseHdlr;
   _root.Info_Setting_Mc.btn_guidetoneon_mc.onReleaseOutside = fc_btn_InSet2OpeOnReleaseHdlr;
   _root.Info_Setting_Mc.btn_guidetoneoff_mc.onPress = fc_btn_InSet2OpeOffPressHdlr;
   _root.Info_Setting_Mc.btn_guidetoneoff_mc.onRelease = fc_btn_InSet2OpeOffReleasesHdlr;
   _root.Info_Setting_Mc.btn_guidetoneoff_mc.onReleaseOutside = fc_btn_InSet2OpeOffReleasesHdlr;
   _root.Info_Setting_Mc.ind_listbase_mc.onPress = fc_btn_InSet2SbrPressHdlr;
   _root.Info_Setting_Mc.ScrollBar_Mc.onPress = fc_btn_NonPressHdlr;
   _root.Info_Setting_Mc.non_mc.onPress = fc_btn_NonPressHdlr;
}
function fc_com_InSet1DelHdlr()
{
   _root.tsw_inp = null;
   delete _root.Info_Setting_Mc.btn_back_mc.onPress;
   delete _root.Info_Setting_Mc.btn_back_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_back_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_deletepersondata_mc.onPress;
   delete _root.Info_Setting_Mc.btn_deletepersondata_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_deletepersondata_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_default_bottom_mc.onPress;
   delete _root.Info_Setting_Mc.btn_default_bottom_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_default_bottom_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_listup_mc.onPress;
   delete _root.Info_Setting_Mc.btn_listup_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_listup_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_listdn_mc.onPress;
   delete _root.Info_Setting_Mc.btn_listdn_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_listdn_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_headlight_mc.onPress;
   delete _root.Info_Setting_Mc.btn_headlight_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_headlight_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_time_mc.onPress;
   delete _root.Info_Setting_Mc.btn_time_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_time_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_none_mc.onPress;
   delete _root.Info_Setting_Mc.btn_none_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_none_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_set_middle_mc.onPress;
   delete _root.Info_Setting_Mc.btn_set_middle_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_set_middle_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_set_day_mc.onPress;
   delete _root.Info_Setting_Mc.btn_set_day_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_set_day_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_set_night_mc.onPress;
   delete _root.Info_Setting_Mc.btn_set_night_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_set_night_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_voice_mc.onPress;
   delete _root.Info_Setting_Mc.btn_voice_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_voice_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_guidetoneon_mc.onPress;
   delete _root.Info_Setting_Mc.btn_guidetoneon_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_guidetoneon_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_guidetoneoff_mc.onPress;
   delete _root.Info_Setting_Mc.btn_guidetoneoff_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_guidetoneoff_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.ind_listbase_mc.onPress;
   delete _root.Info_Setting_Mc.non_mc.onPress;
}
function fc_com_InSet2UpdSts()
{
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_back_mc,Number(bf_sts_InSet2.STUP_INSET2_BTN_BACK));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_deletepersondata_mc,Number(bf_sts_InSet2.STUP_INSET2_BTN_DEL));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_default_bottom_mc,Number(bf_sts_InSet2.STUP_INSET2_BTN_SETINI));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_listup_mc,Number(bf_sts_InSet2.STUP_INSET2_BTN_LUP));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_listdn_mc,Number(bf_sts_InSet2.STUP_INSET2_BTN_LDN));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_headlight_mc,Number(bf_sts_InSet2.STUP_INSET2_BTN_DNHED));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_time_mc,Number(bf_sts_InSet2.STUP_INSET2_BTN_DNTIM));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_none_mc,Number(bf_sts_InSet2.STUP_INSET2_BTN_DNNON));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_set_middle_mc,Number(bf_sts_InSet2.STUP_INSET2_BTN_DNSET));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_set_day_mc,Number(bf_sts_InSet2.STUP_INSET2_BTN_DNDAY));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_set_night_mc,Number(bf_sts_InSet2.STUP_INSET2_BTN_DNNGT));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_voice_mc,Number(bf_sts_InSet2.STUP_INSET2_BTN_VRC));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_guidetoneon_mc,Number(bf_sts_InSet2.STUP_INSET2_BTN_OPEON));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_guidetoneoff_mc,Number(bf_sts_InSet2.STUP_INSET2_BTN_OPEOFF));
   _root.inset2_btn_dnset = fc_com_SkinClrBtnUpd(_root.inset2_btn_dnset,_root.Info_Setting_Mc.SkinChg_set_middle_mc,Number(bf_sts_InSet2.STUP_INSET2_BTN_DNSET));
   _root.inset2_btn_dnday = fc_com_SkinClrBtnUpd(_root.inset2_btn_dnday,_root.Info_Setting_Mc.SkinChg_set_day_mc,Number(bf_sts_InSet2.STUP_INSET2_BTN_DNDAY));
   _root.inset2_btn_dnngt = fc_com_SkinClrBtnUpd(_root.inset2_btn_dnngt,_root.Info_Setting_Mc.SkinChg_set_night_mc,Number(bf_sts_InSet2.STUP_INSET2_BTN_DNNGT));
   _root.Info_Setting_Mc.btn_deletepersondata_mc.btn_text.text = bf_sts_InSet2.STUP_INSET2_STR_BTNDEL;
   _root.Info_Setting_Mc.btn_default_bottom_mc.btn_text.text = bf_sts_InSet2.STUP_INSET2_STR_BTNSETINI;
   _root.Info_Setting_Mc.btn_headlight_mc.btn_text.text = bf_sts_InSet2.STUP_INSET2_STR_BTNDNHED;
   _root.Info_Setting_Mc.btn_time_mc.btn_text.text = bf_sts_InSet2.STUP_INSET2_STR_BTNDNTIM;
   _root.Info_Setting_Mc.btn_none_mc.btn_text.text = bf_sts_InSet2.STUP_INSET2_STR_BTNDNNON;
   _root.Info_Setting_Mc.btn_set_middle_mc.btn_text.text = bf_sts_InSet2.STUP_INSET2_STR_BTNDNSET;
   _root.Info_Setting_Mc.btn_set_day_mc.btn_text.text = bf_sts_InSet2.STUP_INSET2_STR_BTNDNDAY;
   _root.Info_Setting_Mc.btn_set_night_mc.btn_text.text = bf_sts_InSet2.STUP_INSET2_STR_BTNDNNGT;
   _root.Info_Setting_Mc.btn_voice_mc.btn_text.text = bf_sts_InSet2.STUP_INSET2_STR_BTNVRC;
   _root.Info_Setting_Mc.btn_guidetoneon_mc.btn_text.text = bf_sts_InSet2.STUP_INSET2_STR_BTNOPEON;
   _root.Info_Setting_Mc.btn_guidetoneoff_mc.btn_text.text = bf_sts_InSet2.STUP_INSET2_STR_BTNOPEOFF;
   _root.Info_Setting_Mc.Setting_Text.text = bf_sts_InSet2.STUP_INSET2_STR_TTLBAS;
   _root.Info_Setting_Mc.LinkToDayNight_Text.text = bf_sts_InSet2.STUP_INSET2_STR_DSPDN1;
   _root.Info_Setting_Mc.LinkToDayNight_1_Text.text = bf_sts_InSet2.STUP_INSET2_STR_DSPDN2;
   _root.Info_Setting_Mc.LinkToDayNight_2_Text.text = bf_sts_InSet2.STUP_INSET2_STR_DSPDN3;
   _root.Info_Setting_Mc.Volumesetting_Text.text = bf_sts_InSet2.STUP_INSET2_STR_DSPVRC1;
   _root.Info_Setting_Mc.Volumesetting_1_Text.text = bf_sts_InSet2.STUP_INSET2_STR_DSPVRC2;
   _root.Info_Setting_Mc.Volumesetting_2_Text.text = bf_sts_InSet2.STUP_INSET2_STR_DSPVRC3;
   _root.Info_Setting_Mc.GuideToneOnOff_Text.text = bf_sts_InSet2.STUP_INSET2_STR_DSPOPE;
}
function fc_com_InTimSetHdlr()
{
   _root.Info_Setting_Mc.btn_back_mc.onPress = fc_btn_InTimBckPressHdlr;
   _root.Info_Setting_Mc.btn_back_mc.onRelease = fc_btn_InTimBckReleaseHdlr;
   _root.Info_Setting_Mc.btn_back_mc.onReleaseOutside = fc_btn_InTimBckReleaseHdlr;
   _root.Info_Setting_Mc.btn_timedndone_mc.onPress = fc_btn_InTimDonPressHdlr;
   _root.Info_Setting_Mc.btn_timedndone_mc.onRelease = fc_btn_InTimDonReleaseHdlr;
   _root.Info_Setting_Mc.btn_timedndone_mc.onReleaseOutside = fc_btn_InTimDonReleaseHdlr;
   _root.Info_Setting_Mc.btn_dhourup_mc.onPress = fc_btn_InTimStaHupPressHdlr;
   _root.Info_Setting_Mc.btn_dhourup_mc.onRelease = fc_btn_InTimStaHupReleaseHdlr;
   _root.Info_Setting_Mc.btn_dhourup_mc.onReleaseOutside = fc_btn_InTimStaHupReleaseHdlr;
   _root.Info_Setting_Mc.btn_dhourdn_mc.onPress = fc_btn_InTimStaHdnPressHdlr;
   _root.Info_Setting_Mc.btn_dhourdn_mc.onRelease = fc_btn_InTimStaHdnReleaseHdlr;
   _root.Info_Setting_Mc.btn_dhourdn_mc.onReleaseOutside = fc_btn_InTimStaHdnReleaseHdlr;
   _root.Info_Setting_Mc.btn_dminuteup_mc.onPress = fc_btn_InTimStaMupPressHdlr;
   _root.Info_Setting_Mc.btn_dminuteup_mc.onRelease = fc_btn_InTimStaMupReleaseHdlr;
   _root.Info_Setting_Mc.btn_dminuteup_mc.onReleaseOutside = fc_btn_InTimStaMupReleaseHdlr;
   _root.Info_Setting_Mc.btn_dminutedn_mc.onPress = fc_btn_InTimStaMdnPressHdlr;
   _root.Info_Setting_Mc.btn_dminutedn_mc.onRelease = fc_btn_InTimStaMdnReleaseHdlr;
   _root.Info_Setting_Mc.btn_dminutedn_mc.onReleaseOutside = fc_btn_InTimStaMdnReleaseHdlr;
   _root.Info_Setting_Mc.btn_nhourup_mc.onPress = fc_btn_InTimEndHupPressHdlr;
   _root.Info_Setting_Mc.btn_nhourup_mc.onRelease = fc_btn_InTimEndHupReleaseHdlr;
   _root.Info_Setting_Mc.btn_nhourup_mc.onReleaseOutside = fc_btn_InTimEndHupReleaseHdlr;
   _root.Info_Setting_Mc.btn_nhourdn_mc.onPress = fc_btn_InTimEndHdnPressHdlr;
   _root.Info_Setting_Mc.btn_nhourdn_mc.onRelease = fc_btn_InTimEndHdnReleaseHdlr;
   _root.Info_Setting_Mc.btn_nhourdn_mc.onReleaseOutside = fc_btn_InTimEndHdnReleaseHdlr;
   _root.Info_Setting_Mc.btn_nminuteup_mc.onPress = fc_btn_InTimEndMupPressHdlr;
   _root.Info_Setting_Mc.btn_nminuteup_mc.onRelease = fc_btn_InTimEndMupReleaseHdlr;
   _root.Info_Setting_Mc.btn_nminuteup_mc.onReleaseOutside = fc_btn_InTimEndMupReleaseHdlr;
   _root.Info_Setting_Mc.btn_nminutedn_mc.onPress = fc_btn_InTimEndMdnPressHdlr;
   _root.Info_Setting_Mc.btn_nminutedn_mc.onRelease = fc_btn_InTimEndMdnReleaseHdlr;
   _root.Info_Setting_Mc.btn_nminutedn_mc.onReleaseOutside = fc_btn_InTimEndMdnReleaseHdlr;
   _root.Info_Setting_Mc.non_mc.onPress = fc_btn_NonPressHdlr;
}
function fc_com_InTimDelHdlr()
{
   _root.tsw_inp = null;
   delete _root.Info_Setting_Mc.btn_back_mc.onPress;
   delete _root.Info_Setting_Mc.btn_back_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_back_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_timedndone_mc.onPress;
   delete _root.Info_Setting_Mc.btn_timedndone_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_timedndone_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_dhourup_mc.onPress;
   delete _root.Info_Setting_Mc.btn_dhourup_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_dhourup_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_dhourdn_mc.onPress;
   delete _root.Info_Setting_Mc.btn_dhourdn_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_dhourdn_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_dminuteup_mc.onPress;
   delete _root.Info_Setting_Mc.btn_dminuteup_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_dminuteup_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_dminutedn_mc.onPress;
   delete _root.Info_Setting_Mc.btn_dminutedn_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_dminutedn_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_nhourup_mc.onPress;
   delete _root.Info_Setting_Mc.btn_nhourup_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_nhourup_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_nhourdn_mc.onPress;
   delete _root.Info_Setting_Mc.btn_nhourdn_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_nhourdn_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_nminuteup_mc.onPress;
   delete _root.Info_Setting_Mc.btn_nminuteup_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_nminuteup_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_nminutedn_mc.onPress;
   delete _root.Info_Setting_Mc.btn_nminutedn_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_nminutedn_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.non_mc.onPress;
}
function fc_com_InTimUpdSts()
{
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_back_mc,Number(bf_sts_InTim.STUP_INTIM_BTN_BACK));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_timedndone_mc,Number(bf_sts_InTim.STUP_INTIM_BTN_DONE));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_dhourup_mc,Number(bf_sts_InTim.STUP_INTIM_BTN_STAHUP));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_dhourdn_mc,Number(bf_sts_InTim.STUP_INTIM_BTN_STAHDN));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_dminuteup_mc,Number(bf_sts_InTim.STUP_INTIM_BTN_STAMUP));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_dminutedn_mc,Number(bf_sts_InTim.STUP_INTIM_BTN_STAMDN));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_nhourup_mc,Number(bf_sts_InTim.STUP_INTIM_BTN_ENDHUP));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_nhourdn_mc,Number(bf_sts_InTim.STUP_INTIM_BTN_ENDHDN));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_nminuteup_mc,Number(bf_sts_InTim.STUP_INTIM_BTN_ENDMUP));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_nminutedn_mc,Number(bf_sts_InTim.STUP_INTIM_BTN_ENDMDN));
   _root.Info_Setting_Mc.PM_HOUR_TEXT.text = bf_sts_InTim.STUP_INTIM_STS_STAHOUR;
   _root.Info_Setting_Mc.PM_MINUTE_TEXT.text = bf_sts_InTim.STUP_INTIM_STS_STAMIN;
   _root.Info_Setting_Mc.AM_HOUR_TEXT.text = bf_sts_InTim.STUP_INTIM_STS_ENDHOUR;
   _root.Info_Setting_Mc.AM_MINUTE_TEXT.text = bf_sts_InTim.STUP_INTIM_STS_ENDMIN;
   _root.Info_Setting_Mc.btn_timedndone_mc.btn_text.text = bf_sts_InTim.STUP_INTIM_STR_BTNDONE;
   _root.Info_Setting_Mc.LinkToDayNight_Text.text = bf_sts_InTim.STUP_INTIM_STR_TTLBAS;
   _root.Info_Setting_Mc.DAY_TEXT.text = bf_sts_InTim.STUP_INTIM_STR_DSPSTA;
   _root.Info_Setting_Mc.NIGHT_TEXT.text = bf_sts_InTim.STUP_INTIM_STR_DSPEND;
}
function fc_com_InDx1SetHdlr()
{
   _root.Info_Setting_Mc.btn_back_mc.onPress = fc_btn_InDixBckPressHdlr;
   _root.Info_Setting_Mc.btn_back_mc.onRelease = fc_btn_InDixBckReleaseHdlr;
   _root.Info_Setting_Mc.btn_back_mc.onReleaseOutside = fc_btn_InDixBckReleaseHdlr;
   _root.Info_Setting_Mc.btn_register_mc.onPress = fc_btn_InDixRegPressHdlr;
   _root.Info_Setting_Mc.btn_register_mc.onRelease = fc_btn_InDixRegReleaseHdlr;
   _root.Info_Setting_Mc.btn_register_mc.onReleaseOutside = fc_btn_InDixRegReleaseHdlr;
   _root.Info_Setting_Mc.btn_deregister_mc.onPress = fc_btn_InDixDerPressHdlr;
   _root.Info_Setting_Mc.btn_deregister_mc.onRelease = fc_btn_InDixDerReleaseHdlr;
   _root.Info_Setting_Mc.btn_deregister_mc.onReleaseOutside = fc_btn_InDixDerReleaseHdlr;
   _root.Info_Setting_Mc.non_mc.onPress = fc_btn_NonPressHdlr;
}
function fc_com_InDx1DelHdlr()
{
   _root.tsw_inp = null;
   delete _root.Info_Setting_Mc.btn_back_mc.onPress;
   delete _root.Info_Setting_Mc.btn_back_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_back_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_register_mc.onPress;
   delete _root.Info_Setting_Mc.btn_register_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_register_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_deregister_mc.onPress;
   delete _root.Info_Setting_Mc.btn_deregister_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_deregister_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.non_mc.onPress;
}
function fc_com_InDx1UpdSts()
{
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_back_mc,Number(bf_sts_InDx1.STUP_INDX1_BTN_BACK));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_register_mc,Number(bf_sts_InDx1.STUP_INDX1_BTN_REG));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_deregister_mc,Number(bf_sts_InDx1.STUP_INDX1_BTN_DER));
   _root.Info_Setting_Mc.btn_register_mc.btn_text.text = bf_sts_InDx1.STUP_INDX1_STR_BTNREG;
   _root.Info_Setting_Mc.btn_deregister_mc.btn_text.text = bf_sts_InDx1.STUP_INDX1_STR_BTNDER;
   _root.Info_Setting_Mc.DivxVodSetUp_Text.text = bf_sts_InDx1.STUP_INDX1_STR_TTLBAS;
}
function fc_com_InDx2SetHdlr()
{
   _root.Info_Setting_Mc.btn_back_mc.onPress = fc_btn_InDixBckPressHdlr;
   _root.Info_Setting_Mc.btn_back_mc.onRelease = fc_btn_InDixBckReleaseHdlr;
   _root.Info_Setting_Mc.btn_back_mc.onReleaseOutside = fc_btn_InDixBckReleaseHdlr;
   _root.Info_Setting_Mc.btn_ok_mc.onPress = fc_btn_InDixOkPressHdlr;
   _root.Info_Setting_Mc.btn_ok_mc.onRelease = fc_btn_InDixOkReleaseHdlr;
   _root.Info_Setting_Mc.btn_ok_mc.onReleaseOutside = fc_btn_InDixOkReleaseHdlr;
   _root.Info_Setting_Mc.non_mc.onPress = fc_btn_NonPressHdlr;
}
function fc_com_InDx2DelHdlr()
{
   _root.tsw_inp = null;
   delete _root.Info_Setting_Mc.btn_back_mc.onPress;
   delete _root.Info_Setting_Mc.btn_back_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_back_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_ok_mc.onPress;
   delete _root.Info_Setting_Mc.btn_ok_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_ok_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.non_mc.onPress;
}
function fc_com_InDx2UpdSts()
{
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_back_mc,Number(bf_sts_InDx2.STUP_INDX2_BTN_BACK));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_ok_mc,Number(bf_sts_InDx2.STUP_INDX2_BTN_OK));
   _root.Info_Setting_Mc.btn_ok_mc.btn_text.text = bf_sts_InDx2.STUP_INDX2_STR_BTNOK;
   _root.Info_Setting_Mc.DivxVodSetUp_Text.text = bf_sts_InDx2.STUP_INDX2_STR_TTLBAS;
   _root.Info_Setting_Mc.Context1_Text.text = bf_sts_InDx2.STUP_INDX2_STR_DSPDIX1;
   _root.Info_Setting_Mc.Context2_Text.text = bf_sts_InDx2.STUP_INDX2_STR_DSPDIX2;
   _root.Info_Setting_Mc.Context3_Text.text = bf_sts_InDx2.STUP_INDX2_STR_DSPDIX3;
   _root.Info_Setting_Mc.Context4_Text.text = bf_sts_InDx2.STUP_INDX2_STR_DSPDIX4;
   switch(Number(bf_sts_InDx2.STUP_INDX2_STS_STRCNT))
   {
      case 1:
         _root.Info_Setting_Mc.Context1_Text._y = 131;
         _root.Info_Setting_Mc.Context2_Text._y = -100;
         _root.Info_Setting_Mc.Context3_Text._y = -100;
         _root.Info_Setting_Mc.Context4_Text._y = -100;
         return;
      case 2:
         _root.Info_Setting_Mc.Context1_Text._y = 119;
         _root.Info_Setting_Mc.Context2_Text._y = 143;
         _root.Info_Setting_Mc.Context3_Text._y = -100;
         _root.Info_Setting_Mc.Context4_Text._y = -100;
         return;
      case 3:
         _root.Info_Setting_Mc.Context1_Text._y = 95;
         _root.Info_Setting_Mc.Context2_Text._y = 119;
         _root.Info_Setting_Mc.Context3_Text._y = 143;
         _root.Info_Setting_Mc.Context4_Text._y = -100;
         return;
      case 4:
         _root.Info_Setting_Mc.Context1_Text._y = 95;
         _root.Info_Setting_Mc.Context2_Text._y = 119;
         _root.Info_Setting_Mc.Context3_Text._y = 143;
         _root.Info_Setting_Mc.Context4_Text._y = 167;
         return;
      default:
         _root.Info_Setting_Mc.Context1_Text._y = -100;
         _root.Info_Setting_Mc.Context2_Text._y = -100;
         _root.Info_Setting_Mc.Context3_Text._y = -100;
         _root.Info_Setting_Mc.Context4_Text._y = -100;
         return;
   }
}
function fc_com_InDx3SetHdlr()
{
   _root.Info_Setting_Mc.btn_back_mc.onPress = fc_btn_InDixBckPressHdlr;
   _root.Info_Setting_Mc.btn_back_mc.onRelease = fc_btn_InDixBckReleaseHdlr;
   _root.Info_Setting_Mc.btn_back_mc.onReleaseOutside = fc_btn_InDixBckReleaseHdlr;
   _root.Info_Setting_Mc.btn_yes_mc.onPress = fc_btn_InDixYesPressHdlr;
   _root.Info_Setting_Mc.btn_yes_mc.onRelease = fc_btn_InDixYesReleaseHdlr;
   _root.Info_Setting_Mc.btn_yes_mc.onReleaseOutside = fc_btn_InDixYesReleaseHdlr;
   _root.Info_Setting_Mc.btn_no_mc.onPress = fc_btn_InDixNoPressHdlr;
   _root.Info_Setting_Mc.btn_no_mc.onRelease = fc_btn_InDixNoReleaseHdlr;
   _root.Info_Setting_Mc.btn_no_mc.onReleaesOutside = fc_btn_InDixNoReleaseHdlr;
   _root.Info_Setting_Mc.non_mc.onPress = fc_btn_NonPressHdlr;
}
function fc_com_InDx3DelHdlr()
{
   _root.tsw_inp = null;
   delete _root.Info_Setting_Mc.btn_back_mc.onPress;
   delete _root.Info_Setting_Mc.btn_back_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_back_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_yes_mc.onPress;
   delete _root.Info_Setting_Mc.btn_yes_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_yes_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_no_mc.onPress;
   delete _root.Info_Setting_Mc.btn_no_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_no_mc.onReleaesOutside;
   delete _root.Info_Setting_Mc.non_mc.onPress;
}
function fc_com_InDx3UpdSts()
{
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_back_mc,Number(bf_sts_InDx3.STUP_INDX3_BTN_BACK));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_yes_mc,Number(bf_sts_InDx3.STUP_INDX3_BTN_YES));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_no_mc,Number(bf_sts_InDx3.STUP_INDX3_BTN_NO));
   _root.Info_Setting_Mc.btn_yes_mc.btn_text.text = bf_sts_InDx3.STUP_INDX3_STR_BTNYES;
   _root.Info_Setting_Mc.btn_no_mc.btn_text.text = bf_sts_InDx3.STUP_INDX3_STR_BTNNO;
   _root.Info_Setting_Mc.DivxVodSetUp_Text.text = bf_sts_InDx3.STUP_INDX3_STR_TTLBAS;
   _root.Info_Setting_Mc.Context1_Text.text = bf_sts_InDx3.STUP_INDX3_STR_DSPDIX1;
   _root.Info_Setting_Mc.Context2_Text.text = bf_sts_InDx3.STUP_INDX3_STR_DSPDIX2;
   _root.Info_Setting_Mc.Context3_Text.text = bf_sts_InDx3.STUP_INDX3_STR_DSPDIX3;
   _root.Info_Setting_Mc.Context4_Text.text = bf_sts_InDx3.STUP_INDX3_STR_DSPDIX4;
   switch(Number(bf_sts_InDx3.STUP_INDX3_STS_STRCNT))
   {
      case 1:
         _root.Info_Setting_Mc.Context1_Text._y = 131;
         _root.Info_Setting_Mc.Context2_Text._y = -100;
         _root.Info_Setting_Mc.Context3_Text._y = -100;
         _root.Info_Setting_Mc.Context4_Text._y = -100;
         return;
      case 2:
         _root.Info_Setting_Mc.Context1_Text._y = 119;
         _root.Info_Setting_Mc.Context2_Text._y = 143;
         _root.Info_Setting_Mc.Context3_Text._y = -100;
         _root.Info_Setting_Mc.Context4_Text._y = -100;
         return;
      case 3:
         _root.Info_Setting_Mc.Context1_Text._y = 95;
         _root.Info_Setting_Mc.Context2_Text._y = 119;
         _root.Info_Setting_Mc.Context3_Text._y = 143;
         _root.Info_Setting_Mc.Context4_Text._y = -100;
         return;
      case 4:
         _root.Info_Setting_Mc.Context1_Text._y = 95;
         _root.Info_Setting_Mc.Context2_Text._y = 119;
         _root.Info_Setting_Mc.Context3_Text._y = 143;
         _root.Info_Setting_Mc.Context4_Text._y = 167;
         return;
      default:
         _root.Info_Setting_Mc.Context1_Text._y = -100;
         _root.Info_Setting_Mc.Context2_Text._y = -100;
         _root.Info_Setting_Mc.Context3_Text._y = -100;
         _root.Info_Setting_Mc.Context4_Text._y = -100;
         return;
   }
}
function fc_com_InDx4SetHdlr()
{
   _root.Info_Setting_Mc.btn_back_mc.onPress = fc_btn_InDixBckPressHdlr;
   _root.Info_Setting_Mc.btn_back_mc.onRelease = fc_btn_InDixBckReleaseHdlr;
   _root.Info_Setting_Mc.btn_back_mc.onReleaseOutside = fc_btn_InDixBckReleaseHdlr;
   _root.Info_Setting_Mc.btn_ok_mc.onPress = fc_btn_InDixOkPressHdlr;
   _root.Info_Setting_Mc.btn_ok_mc.onRelease = fc_btn_InDixOkReleaseHdlr;
   _root.Info_Setting_Mc.btn_ok_mc.onReleaseOutside = fc_btn_InDixOkReleaseHdlr;
   _root.Info_Setting_Mc.non_mc.onPress = fc_btn_NonPressHdlr;
}
function fc_com_InDx4DelHdlr()
{
   _root.tsw_inp = null;
   delete _root.Info_Setting_Mc.btn_back_mc.onPress;
   delete _root.Info_Setting_Mc.btn_back_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_back_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_ok_mc.onPress;
   delete _root.Info_Setting_Mc.btn_ok_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_ok_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.non_mc.onPress;
}
function fc_com_InDx4UpdSts()
{
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_back_mc,Number(bf_sts_InDx4.STUP_INDX4_BTN_BACK));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_ok_mc,Number(bf_sts_InDx4.STUP_INDX4_BTN_OK));
   _root.Info_Setting_Mc.btn_ok_mc.btn_text.text = bf_sts_InDx4.STUP_INDX4_STR_BTNOK;
   _root.Info_Setting_Mc.DivxVodSetUp_Text.text = bf_sts_InDx4.STUP_INDX4_STR_TTLBAS;
   _root.Info_Setting_Mc.Context1_Text.text = bf_sts_InDx4.STUP_INDX4_STR_DSPDIX1;
   _root.Info_Setting_Mc.Context2_Text.text = bf_sts_InDx4.STUP_INDX4_STR_DSPDIX2;
   _root.Info_Setting_Mc.Context3_Text.text = bf_sts_InDx4.STUP_INDX4_STR_DSPDIX3;
   _root.Info_Setting_Mc.Context4_Text.text = bf_sts_InDx4.STUP_INDX4_STR_DSPDIX4;
   switch(Number(bf_sts_InDx4.STUP_INDX4_STS_STRCNT))
   {
      case 1:
         _root.Info_Setting_Mc.Context1_Text._y = 131;
         _root.Info_Setting_Mc.Context2_Text._y = -100;
         _root.Info_Setting_Mc.Context3_Text._y = -100;
         _root.Info_Setting_Mc.Context4_Text._y = -100;
         return;
      case 2:
         _root.Info_Setting_Mc.Context1_Text._y = 119;
         _root.Info_Setting_Mc.Context2_Text._y = 143;
         _root.Info_Setting_Mc.Context3_Text._y = -100;
         _root.Info_Setting_Mc.Context4_Text._y = -100;
         return;
      case 3:
         _root.Info_Setting_Mc.Context1_Text._y = 95;
         _root.Info_Setting_Mc.Context2_Text._y = 119;
         _root.Info_Setting_Mc.Context3_Text._y = 143;
         _root.Info_Setting_Mc.Context4_Text._y = -100;
         return;
      case 4:
         _root.Info_Setting_Mc.Context1_Text._y = 95;
         _root.Info_Setting_Mc.Context2_Text._y = 119;
         _root.Info_Setting_Mc.Context3_Text._y = 143;
         _root.Info_Setting_Mc.Context4_Text._y = 167;
         return;
      default:
         _root.Info_Setting_Mc.Context1_Text._y = -100;
         _root.Info_Setting_Mc.Context2_Text._y = -100;
         _root.Info_Setting_Mc.Context3_Text._y = -100;
         _root.Info_Setting_Mc.Context4_Text._y = -100;
         return;
   }
}
function fc_com_InChkSetHdlr()
{
   _root.Info_Setting_Mc.btn_back_mc.onPress = fc_btn_InChkBckPressHdlr;
   _root.Info_Setting_Mc.btn_back_mc.onRelease = fc_btn_InChkBckReleaseHdlr;
   _root.Info_Setting_Mc.btn_back_mc.onReleaseOutside = fc_btn_InChkBckReleaseHdlr;
   _root.Info_Setting_Mc.non_mc.onPress = fc_btn_NonPressHdlr;
}
function fc_com_InChkDelHdlr()
{
   _root.tsw_inp = null;
   delete _root.Info_Setting_Mc.btn_back_mc.onPress;
   delete _root.Info_Setting_Mc.btn_back_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_back_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.non_mc.onPress;
}
function fc_com_InChkUpdSts()
{
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_back_mc,Number(bf_sts_InChk.STUP_INCHK_BTN_BACK));
   _root.Info_Setting_Mc.GPSNum_Text.text = bf_sts_InChk.STUP_INCHK_STS_GPS;
   if(bf_sts_InChk.STUP_INCHK_STS_GPS == "")
   {
      _root.Info_Setting_Mc.Pat_Base190x26_Mc2._y = 1000;
   }
   _root.Info_Setting_Mc.ParkNum_Text.text = bf_sts_InChk.STUP_INCHK_STS_PKB;
   if(bf_sts_InChk.STUP_INCHK_STS_PKB == "")
   {
      _root.Info_Setting_Mc.Pat_Base190x26_Mc4._y = 1000;
   }
   _root.Info_Setting_Mc.ReverseNum_Text.text = bf_sts_InChk.STUP_INCHK_STS_REV;
   _root.Info_Setting_Mc.SysCHeck_Text.text = bf_sts_InChk.STUP_INCHK_STR_TTLBAS;
   _root.Info_Setting_Mc.GPS_Text.text = bf_sts_InChk.STUP_INCHK_STS_DSPGPS;
   _root.Info_Setting_Mc.ParkBrake_Text.text = bf_sts_InChk.STUP_INCHK_STS_DSPPKB;
   _root.Info_Setting_Mc.Reverse_Text.text = bf_sts_InChk.STUP_INCHK_STS_DSPREV;
}
function fc_com_InVerSetHdlr()
{
   _root.Info2_Setting_Mc.btn_back_mc.onPress = fc_btn_InVerBckPressHdlr;
   _root.Info2_Setting_Mc.btn_back_mc.onRelease = fc_btn_InVerBckReleaseHdlr;
   _root.Info2_Setting_Mc.btn_back_mc.onReleaseOutside = fc_btn_InVerBckReleaseHdlr;
   _root.Info2_Setting_Mc.btn_map_mc.onPress = fc_btn_InVerMapPressHdlr;
   _root.Info2_Setting_Mc.btn_map_mc.onRelease = fc_btn_InVerMapReleaseHdlr;
   _root.Info2_Setting_Mc.btn_map_mc.onReleaseOutside = fc_btn_InVerMapReleaseHdlr;
   _root.Info2_Setting_Mc.non_mc.onPress = fc_btn_NonPressHdlr;
}
function fc_com_AmDelSetHdlr()
{
   _root.tsw_inp = null;
   delete _root.Info2_Setting_Mc.btn_back_mc.onPress;
   delete _root.Info2_Setting_Mc.btn_back_mc.onRelease;
   delete _root.Info2_Setting_Mc.btn_back_mc.onReleaseOutside;
   delete _root.Info2_Setting_Mc.btn_map_mc.onPress;
   delete _root.Info2_Setting_Mc.btn_map_mc.onRelease;
   delete _root.Info2_Setting_Mc.btn_map_mc.onReleaseOutside;
   delete _root.Info2_Setting_Mc.non_mc.onPress;
}
function fc_com_InVerUpdSts()
{
   fc_com_SetBtn(_root.Info2_Setting_Mc.btn_back_mc,Number(bf_sts_InVer.STUP_INVER_BTN_BACK));
   fc_com_SetBtn(_root.Info2_Setting_Mc.btn_map_mc,Number(bf_sts_InVer.STUP_INVER_BTN_MAP));
   _root.Info2_Setting_Mc.NaviDate_text.text = bf_sts_InVer.STUP_INVER_STS_NAVDAY;
   _root.Info2_Setting_Mc.NaviVer_text.text = bf_sts_InVer.STUP_INVER_STS_NAVVER;
   if(bf_sts_InVer.STUP_INVER_STS_NAVDAY == "" && bf_sts_InVer.STUP_INVER_STS_NAVVER == "")
   {
      _root.Info2_Setting_Mc.Pat_Base200x26_Mc1._y = 1000;
   }
   _root.Info2_Setting_Mc.AudioDate_text.text = bf_sts_InVer.STUP_INVER_STS_AUDDAY;
   _root.Info2_Setting_Mc.AudioVer_text.text = bf_sts_InVer.STUP_INVER_STS_AUDVER1 + bf_sts_InVer.STUP_INVER_STS_AUDVER2;
   _root.Info2_Setting_Mc.btn_map_mc.btn_text.text = bf_sts_InVer.STUP_INVER_STR_BTNMAP;
   _root.Info2_Setting_Mc.AVSoftwareVer_Text.text = bf_sts_InVer.STUP_INVER_STR_TTLBAS;
   _root.Info2_Setting_Mc.Navigation_text.text = bf_sts_InVer.STUP_INVER_STR_DSPNAV;
   _root.Info2_Setting_Mc.Audio_text.text = bf_sts_InVer.STUP_INVER_STR_DSPAUD;
}
function fc_com_InVrcSetHdlr()
{
   _root.Info_Setting_Mc.btn_back_mc.onPress = fc_btn_InVrcBckPressHdlr;
   _root.Info_Setting_Mc.btn_back_mc.onRelease = fc_btn_InVrcBckReleaseHdlr;
   _root.Info_Setting_Mc.btn_back_mc.onReleaseOutside = fc_btn_InVrcBckReleaseHdlr;
   _root.Info_Setting_Mc.btn_defaultvol_mc.onPress = fc_btn_InVrcIniPressHdlr;
   _root.Info_Setting_Mc.btn_defaultvol_mc.onRelease = fc_btn_InVrcIniReleaseHdlr;
   _root.Info_Setting_Mc.btn_defaultvol_mc.onReleaseOutside = fc_btn_InVrcIniReleaseHdlr;
   _root.Info_Setting_Mc.btn_volup1_mc.onPress = fc_btn_InVrcVolUpPressHdlr;
   _root.Info_Setting_Mc.btn_volup1_mc.onRelease = fc_btn_InVrcVolUpReleaseHdlr;
   _root.Info_Setting_Mc.btn_volup1_mc.onReleaseOutside = fc_btn_InVrcVolUpReleaseHdlr;
   _root.Info_Setting_Mc.btn_voldn1_mc.onPress = fc_btn_InVrcVolDnPressHdlr;
   _root.Info_Setting_Mc.btn_voldn1_mc.onRelease = fc_btn_InVrcVolDnReleaseHdlr;
   _root.Info_Setting_Mc.btn_voldn1_mc.onReleaseOutside = fc_btn_InVrcVolDnReleaseHdlr;
   _root.Info_Setting_Mc.non_mc.onPress = fc_btn_NonPressHdlr;
}
function fc_com_AmDelSetHdlr()
{
   _root.tsw_inp = null;
   delete _root.Info_Setting_Mc.btn_back_mc.onPress;
   delete _root.Info_Setting_Mc.btn_back_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_back_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_defaultvol_mc.onPress;
   delete _root.Info_Setting_Mc.btn_defaultvol_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_defaultvol_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_volup1_mc.onPress;
   delete _root.Info_Setting_Mc.btn_volup1_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_volup1_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_voldn1_mc.onPress;
   delete _root.Info_Setting_Mc.btn_voldn1_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_voldn1_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.non_mc.onPress;
}
function fc_com_InVrcUpdSts()
{
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_back_mc,Number(bf_sts_InVrc.STUP_INVRC_BTN_BACK));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_defaultvol_mc,Number(bf_sts_InVrc.STUP_INVRC_BTN_INIT));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_volup1_mc,Number(bf_sts_InVrc.STUP_INVRC_BTN_VOLUP));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_voldn1_mc,Number(bf_sts_InVrc.STUP_INVRC_BTN_VOLDN));
   _root.Info_Setting_Mc.vol_indi_mc.gotoAndStop(Number(bf_sts_InVrc.STUP_INVRC_STS_VOL));
   _root.Info_Setting_Mc.btn_defaultvol_mc.btn_text.text = bf_sts_InVrc.STUP_INVRC_STR_BTNINIT;
   _root.Info_Setting_Mc.VoiceRegSet_Text.text = bf_sts_InVrc.STUP_INVRC_STR_TTLBAS;
   _root.Info_Setting_Mc.VoiceRecognition_Text.text = bf_sts_InVrc.STUP_INVRC_STR_DSPVRC;
}
function fc_com_InTznSetHdlr()
{
   _root.Info_Setting_Mc.btn_back_mc.onPress = fc_btn_InTznBckPressHdlr;
   _root.Info_Setting_Mc.btn_back_mc.onRelease = fc_btn_InTznBckReleaseHdlr;
   _root.Info_Setting_Mc.btn_back_mc.onReleaseOutside = fc_btn_InTznBckReleaseHdlr;
   _root.Info_Setting_Mc.btn_tzdone_mc.onPress = fc_btn_InTznDonPressHdlr;
   _root.Info_Setting_Mc.btn_tzdone_mc.onRelease = fc_btn_InTznDonReleaseHdlr;
   _root.Info_Setting_Mc.btn_tzdone_mc.onReleaseOutside = fc_btn_InTznDonReleaseHdlr;
   _root.Info_Setting_Mc.btn_timezoneon_mc.onPress = fc_btn_InTznAutOnPressHdlr;
   _root.Info_Setting_Mc.btn_timezoneon_mc.onRelease = fc_btn_InTznAutOnReleaseHdlr;
   _root.Info_Setting_Mc.btn_timezoneon_mc.onReleaseOutside = fc_btn_InTznAutOnReleaseHdlr;
   _root.Info_Setting_Mc.btn_timezoneoff_mc.onPress = fc_btn_InTznAutOffPressHdlr;
   _root.Info_Setting_Mc.btn_timezoneoff_mc.onRelease = fc_btn_InTznAutOffReleaseHdlr;
   _root.Info_Setting_Mc.btn_timezoneoff_mc.onReleaseOutside = fc_btn_InTznAutOffReleaseHdlr;
   _root.Info_Setting_Mc.btn_plus_mc.onPress = fc_btn_InTznMnlUpPressHdlr;
   _root.Info_Setting_Mc.btn_plus_mc.onRelease = fc_btn_InTznMnlUpReleaesHdlr;
   _root.Info_Setting_Mc.btn_plus_mc.onReleaseOutside = fc_btn_InTznMnlUpReleaesHdlr;
   _root.Info_Setting_Mc.btn_minus_mc.onPress = fc_btn_InTznMnlDnPressHdlr;
   _root.Info_Setting_Mc.btn_minus_mc.onRelease = fc_btn_InTznMnlDnReleaseHdlr;
   _root.Info_Setting_Mc.btn_minus_mc.onReleaseOutside = fc_btn_InTznMnlDnReleaseHdlr;
   _root.Info_Setting_Mc.non_mc.onPress = fc_btn_NonPressHdlr;
}
function fc_com_InTznDelHdlr()
{
   _root.tsw_inp = null;
   delete _root.Info_Setting_Mc.btn_back_mc.onPress;
   delete _root.Info_Setting_Mc.btn_back_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_back_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_tzdone_mc.onPress;
   delete _root.Info_Setting_Mc.btn_tzdone_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_tzdone_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_timezoneon_mc.onPress;
   delete _root.Info_Setting_Mc.btn_timezoneon_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_timezoneon_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_timezoneoff_mc.onPress;
   delete _root.Info_Setting_Mc.btn_timezoneoff_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_timezoneoff_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_plus_mc.onPress;
   delete _root.Info_Setting_Mc.btn_plus_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_plus_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_minus_mc.onPress;
   delete _root.Info_Setting_Mc.btn_minus_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_minus_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.non_mc.onPress;
}
function fc_com_InTznUpdSts()
{
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_back_mc,Number(bf_sts_InTzn.STUP_INTZN_BTN_BACK));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_tzdone_mc,Number(bf_sts_InTzn.STUP_INTZN_BTN_DONE));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_timezoneon_mc,Number(bf_sts_InTzn.STUP_INTZN_BTN_AUTON));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_timezoneoff_mc,Number(bf_sts_InTzn.STUP_INTZN_BTN_AUTOFF));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_plus_mc,Number(bf_sts_InTzn.STUP_INTZN_BTN_MNLUP));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_minus_mc,Number(bf_sts_InTzn.STUP_INTZN_BTN_MNLDN));
   _root.Info_Setting_Mc.gmt_time_text.text = bf_sts_InTzn.STUP_INTZN_STS_TIME;
   _root.Info_Setting_Mc.plus_text.text = bf_sts_InTzn.STUP_INTZN_STS_SIGN;
   _root.Info_Setting_Mc.btn_tzdone_mc.btn_text.text = bf_sts_InTzn.STUP_INTZN_STR_BTNDONE;
   _root.Info_Setting_Mc.btn_timezoneon_mc.btn_text.text = bf_sts_InTzn.STUP_INTZN_STR_BTNAUTON;
   _root.Info_Setting_Mc.btn_timezoneoff_mc.btn_text.text = bf_sts_InTzn.STUP_INTZN_STR_BTNAUTOFF;
   _root.Info_Setting_Mc.TimzoneSetting_Text.text = bf_sts_InTzn.STUP_INTZN_STR_TTLBAS;
   _root.Info_Setting_Mc.ATZone_Text.text = bf_sts_InTzn.STUP_INTZN_STR_DSPAUT;
   _root.Info_Setting_Mc.MUZone_Text.text = bf_sts_InTzn.STUP_INTZN_STR_DSPMNL;
   _root.Info_Setting_Mc.gmt_text.text = bf_sts_InTzn.STUP_INTZN_STR_DSPGMT;
}
function fc_com_InDelSetHdlr()
{
   _root.Info_Setting_Mc.btn_back_mc.onPress = fc_btn_InDelBckPressHdlr;
   _root.Info_Setting_Mc.btn_back_mc.onRelease = fc_btn_InDelBckReleaseHdlr;
   _root.Info_Setting_Mc.btn_back_mc.onReleaseOutside = fc_btn_InDelBckReleaseHdlr;
   _root.Info_Setting_Mc.btn_delete_mc.onPress = fc_btn_InDelDelPressHdlr;
   _root.Info_Setting_Mc.btn_delete_mc.onRelease = fc_btn_InDelDelReleaseHdlr;
   _root.Info_Setting_Mc.btn_delete_mc.onReleaseOutside = fc_btn_InDelDelReleaseHdlr;
   _root.Info_Setting_Mc.btn_notdelete_mc.onPress = fc_btn_InDelNotPressHdlr;
   _root.Info_Setting_Mc.btn_notdelete_mc.onRelease = fc_btn_InDelNotReleaseHdlr;
   _root.Info_Setting_Mc.btn_notdelete_mc.onReleaseOutside = fc_btn_InDelNotReleaseHdlr;
   _root.Info_Setting_Mc.non_mc.onPress = fc_btn_NonPressHdlr;
}
function fc_com_InDelDelHdlr()
{
   _root.tsw_inp = null;
   delete _root.Info_Setting_Mc.btn_back_mc.onPress;
   delete _root.Info_Setting_Mc.btn_back_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_back_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_delete_mc.onPress;
   delete _root.Info_Setting_Mc.btn_delete_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_delete_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_notdelete_mc.onPress;
   delete _root.Info_Setting_Mc.btn_notdelete_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_notdelete_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.non_mc.onPress;
}
function fc_com_InDelUpdSts()
{
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_back_mc,Number(bf_sts_InDel.STUP_INDEL_BTN_BACK));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_delete_mc,Number(bf_sts_InDel.STUP_INDEL_BTN_DEL));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_notdelete_mc,Number(bf_sts_InDel.STUP_INDEL_BTN_NOT));
   _root.Info_Setting_Mc.btn_delete_mc.btn_text.text = bf_sts_InDel.STUP_INDEL_STR_BTNDEL;
   _root.Info_Setting_Mc.btn_notdelete_mc.btn_text.text = bf_sts_InDel.STUP_INDEL_STR_BTNNOT;
   _root.Info_Setting_Mc.DeletePersonData_Text.text = bf_sts_InDel.STUP_INDEL_STR_TTLBAS;
   _root.Info_Setting_Mc.PersonData1_Text.text = bf_sts_InDel.STUP_INDEL_STR_DSPDEL1;
   _root.Info_Setting_Mc.PersonData2_Text.text = bf_sts_InDel.STUP_INDEL_STR_DSPDEL2;
   _root.Info_Setting_Mc.PersonData3_Text.text = bf_sts_InDel.STUP_INDEL_STR_DSPDEL3;
   _root.Info_Setting_Mc.PersonData4_Text.text = bf_sts_InDel.STUP_INDEL_STR_DSPDEL4;
   _root.Info_Setting_Mc.PersonData5_Text.text = bf_sts_InDel.STUP_INDEL_STR_DSPDEL5;
   _root.Info_Setting_Mc.PersonData6_Text.text = bf_sts_InDel.STUP_INDEL_STR_DSPDEL6;
}
function fc_com_InLnaSetHdlr()
{
   _root.Info_Setting_Mc.btn_back_mc.onPress = fc_btn_InLnaBckPressHdlr;
   _root.Info_Setting_Mc.btn_back_mc.onRelease = fc_btn_InLnaBckReleaseHdlr;
   _root.Info_Setting_Mc.btn_back_mc.onReleaseOutside = fc_btn_InLnaBckReleaseHdlr;
   _root.Info_Setting_Mc.btn_text1_mc.onPress = fc_btn_InLnaLng1PressHdlr;
   _root.Info_Setting_Mc.btn_text1_mc.onRelease = fc_btn_InLnaLng1ReleaseHdlr;
   _root.Info_Setting_Mc.btn_text1_mc.onReleaseOutside = fc_btn_InLnaLng1ReleaseHdlr;
   _root.Info_Setting_Mc.btn_text2_mc.onPress = fc_btn_InLnaLng2PressHdlr;
   _root.Info_Setting_Mc.btn_text2_mc.onRelease = fc_btn_InLnaLng2ReleaseHdlr;
   _root.Info_Setting_Mc.btn_text3_mc.onReleaseOutside = fc_btn_InLnaLng2ReleaseHdlr;
   _root.Info_Setting_Mc.btn_text3_mc.onPress = fc_btn_InLnaLng3PressHdlr;
   _root.Info_Setting_Mc.btn_text3_mc.onRelease = fc_btn_InLnaLng3ReleaseHdlr;
   _root.Info_Setting_Mc.btn_text3_mc.onReleaseOutside = fc_btn_InLnaLng3ReleaseHdlr;
   _root.Info_Setting_Mc.non_mc.onPress = fc_btn_NonPressHdlr;
}
function fc_com_InLnaDelHdlr()
{
   _root.tsw_inp = null;
   delete _root.Info_Setting_Mc.btn_back_mc.onPress;
   delete _root.Info_Setting_Mc.btn_back_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_back_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_text1_mc.onPress;
   delete _root.Info_Setting_Mc.btn_text1_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_text1_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_text2_mc.onPress;
   delete _root.Info_Setting_Mc.btn_text2_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_text3_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_text3_mc.onPress;
   delete _root.Info_Setting_Mc.btn_text3_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_text3_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.non_mc.onPress;
}
function fc_com_InLnaUpdSts()
{
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_back_mc,Number(bf_sts_InLna.STUP_INLNA_BTN_BACK));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_text1_mc,Number(bf_sts_InLna.STUP_INLNA_BTN_LNG1));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_text2_mc,Number(bf_sts_InLna.STUP_INLNA_BTN_LNG2));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_text3_mc,Number(bf_sts_InLna.STUP_INLNA_BTN_LNG3));
   _root.Info_Setting_Mc.ind_icon1.gotoAndStop(Number(bf_sts_InLna.STUP_INLNA_STS_BTNLNG1) + 1);
   _root.Info_Setting_Mc.ind_icon2.gotoAndStop(Number(bf_sts_InLna.STUP_INLNA_STS_BTNLNG2) + 1);
   _root.Info_Setting_Mc.ind_icon3.gotoAndStop(Number(bf_sts_InLna.STUP_INLNA_STS_BTNLNG3) + 1);
   _root.Info_Setting_Mc.btn_text1_mc.btn_text.text = bf_sts_InLna.STUP_INLNA_STR_BTNLNG1;
   _root.Info_Setting_Mc.btn_text2_mc.btn_text.text = bf_sts_InLna.STUP_INLNA_STR_BTNLNG2;
   _root.Info_Setting_Mc.btn_text3_mc.btn_text.text = bf_sts_InLna.STUP_INLNA_STR_BTNLNG3;
   _root.Info_Setting_Mc.Language_Text.text = bf_sts_InLna.STUP_INLNA_STR_TTLBAS;
}
function fc_com_InLe1SetHdlr()
{
   _root.Info_Setting_Mc.btn_back_mc.onPress = fc_btn_InLe1BckPressHdlr;
   _root.Info_Setting_Mc.btn_back_mc.onRelease = fc_btn_InLe1BckReleaseHdlr;
   _root.Info_Setting_Mc.btn_back_mc.onReleaseOutside = fc_btn_InLe1BckReleaseHdlr;
   _root.Info_Setting_Mc.btn_listup_mc.onPress = fc_btn_InLe1PupPressHdlr;
   _root.Info_Setting_Mc.btn_listup_mc.onReleae = fc_btn_InLe1PupReleaseHdlr;
   _root.Info_Setting_Mc.btn_listup_mc.onReleaseOutside = fc_btn_InLe1PupReleaseHdlr;
   _root.Info_Setting_Mc.btn_listdn_mc.onPress = fc_btn_InLe1PdnPressHdlr;
   _root.Info_Setting_Mc.btn_listdn_mc.onRelease = fc_btn_InLe1PdnReleaseHdlr;
   _root.Info_Setting_Mc.btn_listdn_mc.onReleaseOutside = fc_btn_InLe1PdnReleaseHdlr;
   _root.Info_Setting_Mc.btn_language1_mc.onPress = fc_btn_InLe1DspPressHdlr;
   _root.Info_Setting_Mc.btn_language1_mc.onRelease = fc_btn_InLe1DspReleaseHdlr;
   _root.Info_Setting_Mc.btn_language1_mc.onReleaseOutside = fc_btn_InLe1DspReleaseHdlr;
   _root.Info_Setting_Mc.btn_addotherlanguage_mc.onPress = fc_btn_InLe1VrcPressHdlr;
   _root.Info_Setting_Mc.btn_addotherlanguage_mc.onRelease = fc_btn_InLe1VrcReleaseHdlr;
   _root.Info_Setting_Mc.btn_addotherlanguage_mc.onReleaseOutside = fc_btn_InLe1VrcReleaseHdlr;
   _root.Info_Setting_Mc.btn_text1_mc.onPress = fc_btn_InLe1Lng1PressHdlr;
   _root.Info_Setting_Mc.btn_text1_mc.onRelease = fc_btn_InLe1Lng1ReleaseHdlr;
   _root.Info_Setting_Mc.btn_text1_mc.onReleaseOutside = fc_btn_InLe1Lng1ReleaseHdlr;
   _root.Info_Setting_Mc.btn_text2_mc.onPress = fc_btn_InLe1Lng2PressHdlr;
   _root.Info_Setting_Mc.btn_text2_mc.onRelease = fc_btn_InLe1Lng2ReleaseHdlr;
   _root.Info_Setting_Mc.btn_text3_mc.onReleaseOutside = fc_btn_InLe1Lng2ReleaseHdlr;
   _root.Info_Setting_Mc.btn_text3_mc.onPress = fc_btn_InLe1Lng3PressHdlr;
   _root.Info_Setting_Mc.btn_text3_mc.onRelease = fc_btn_InLe1Lng3ReleaseHdlr;
   _root.Info_Setting_Mc.btn_text3_mc.onReleaseOutside = fc_btn_InLe1Lng3ReleaseHdlr;
   _root.Info_Setting_Mc.btn_text4_mc.onPress = fc_btn_InLe1Lng4PressHdlr;
   _root.Info_Setting_Mc.btn_text4_mc.onRelease = fc_btn_InLe1Lng4ReleaseHdlr;
   _root.Info_Setting_Mc.btn_text4_mc.onReleaseOutside = fc_btn_InLe1Lng4ReleaseHdlr;
   _root.Info_Setting_Mc.btn_text5_mc.onPress = fc_btn_InLe1Lng5PressHdlr;
   _root.Info_Setting_Mc.btn_text5_mc.onRelease = fc_btn_InLe1Lng5ReleaseHdlr;
   _root.Info_Setting_Mc.btn_text5_mc.onReleaseOutside = fc_btn_InLe1Lng5ReleaseHdlr;
   _root.Info_Setting_Mc.btn_text6_mc.onPress = fc_btn_InLe1Lng6PressHdlr;
   _root.Info_Setting_Mc.btn_text6_mc.onRelease = fc_btn_InLe1Lng6ReleaseHdlr;
   _root.Info_Setting_Mc.btn_text6_mc.onReleaseOutside = fc_btn_InLe1Lng6ReleaseHdlr;
   _root.Info_Setting_Mc.btn_text7_mc.onPress = fc_btn_InLe1Lng7PressHdlr;
   _root.Info_Setting_Mc.btn_text7_mc.onRelease = fc_btn_InLe1Lng7ReleaseHdlr;
   _root.Info_Setting_Mc.btn_text7_mc.onReleaseOutside = fc_btn_InLe1Lng7ReleaseHdlr;
   _root.Info_Setting_Mc.btn_text8_mc.onPress = fc_btn_InLe1Lng8PressHdlr;
   _root.Info_Setting_Mc.btn_text8_mc.onRelease = fc_btn_InLe1Lng8ReleaseHdlr;
   _root.Info_Setting_Mc.btn_text8_mc.onReleaseOutside = fc_btn_InLe1Lng8ReleaseHdlr;
   _root.Info_Setting_Mc.btn_text9_mc.onPress = fc_btn_InLe1Lng9PressHdlr;
   _root.Info_Setting_Mc.btn_text9_mc.onRelease = fc_btn_InLe1Lng9ReleaseHdlr;
   _root.Info_Setting_Mc.btn_text9_mc.onReleaseOutside = fc_btn_InLe1Lng9ReleaseHdlr;
   _root.Info_Setting_Mc.btn_text10_mc.onPress = fc_btn_InLe1Lng10PressHdlr;
   _root.Info_Setting_Mc.btn_text10_mc.onRelease = fc_btn_InLe1Lng10ReleaseHdlr;
   _root.Info_Setting_Mc.btn_text10_mc.onReleaseOutside = fc_btn_InLe1Lng10ReleaseHdlr;
   _root.Info_Setting_Mc.non_mc.onPress = fc_btn_NonPressHdlr;
   _root.Info_Setting_Mc.ind_listbase_mc.onPress = fc_btn_InLe1LstSbrPressHdlr;
   _root.Info_Setting_Mc.ScrollBar_Mc.onPress = fc_btn_NonPressHdlr;
}
function fc_com_InLe1DelHdlr()
{
   _root.tsw_inp = null;
   delete _root.Info_Setting_Mc.btn_back_mc.onPress;
   delete _root.Info_Setting_Mc.btn_back_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_back_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_listup_mc.onPress;
   delete _root.Info_Setting_Mc.btn_listup_mc.onReleae;
   delete _root.Info_Setting_Mc.btn_listup_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_listdn_mc.onPress;
   delete _root.Info_Setting_Mc.btn_listdn_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_listdn_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_language1_mc.onPress;
   delete _root.Info_Setting_Mc.btn_language1_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_language1_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_addotherlanguage_mc.onPress;
   delete _root.Info_Setting_Mc.btn_addotherlanguage_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_addotherlanguage_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_text1_mc.onPress;
   delete _root.Info_Setting_Mc.btn_text1_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_text1_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_text2_mc.onPress;
   delete _root.Info_Setting_Mc.btn_text2_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_text3_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_text3_mc.onPress;
   delete _root.Info_Setting_Mc.btn_text3_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_text3_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_text4_mc.onPress;
   delete _root.Info_Setting_Mc.btn_text4_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_text4_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_text5_mc.onPress;
   delete _root.Info_Setting_Mc.btn_text5_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_text5_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_text6_mc.onPress;
   delete _root.Info_Setting_Mc.btn_text6_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_text6_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_text7_mc.onPress;
   delete _root.Info_Setting_Mc.btn_text7_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_text7_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_text8_mc.onPress;
   delete _root.Info_Setting_Mc.btn_text8_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_text8_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_text9_mc.onPress;
   delete _root.Info_Setting_Mc.btn_text9_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_text9_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_text10_mc.onPress;
   delete _root.Info_Setting_Mc.btn_text10_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_text10_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.non_mc.onPress;
   delete _root.Info_Setting_Mc.ind_listbase_mc.onPress;
   delete _root.Info_Setting_Mc.ScrollBar_Mc.onPress;
}
function fc_com_InLe1UpdSts()
{
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_back_mc,Number(bf_sts_InLe1.STUP_INLE1_BTN_BACK));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_listup_mc,Number(bf_sts_InLe1.STUP_INLE1_BTN_PUP));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_listdn_mc,Number(bf_sts_InLe1.STUP_INLE1_BTN_PDN));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_language1_mc,Number(bf_sts_InLe1.STUP_INLE1_BTN_DSPLNG));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_addotherlanguage_mc,Number(bf_sts_InLe1.STUP_INLE1_BTN_VRCLNG));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_text1_mc,Number(bf_sts_InLe1.STUP_INLE1_BTN_LNG1));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_text2_mc,Number(bf_sts_InLe1.STUP_INLE1_BTN_LNG2));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_text3_mc,Number(bf_sts_InLe1.STUP_INLE1_BTN_LNG3));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_text4_mc,Number(bf_sts_InLe1.STUP_INLE1_BTN_LNG4));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_text5_mc,Number(bf_sts_InLe1.STUP_INLE1_BTN_LNG5));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_text6_mc,Number(bf_sts_InLe1.STUP_INLE1_BTN_LNG6));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_text7_mc,Number(bf_sts_InLe1.STUP_INLE1_BTN_LNG7));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_text8_mc,Number(bf_sts_InLe1.STUP_INLE1_BTN_LNG8));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_text9_mc,Number(bf_sts_InLe1.STUP_INLE1_BTN_LNG9));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_text10_mc,Number(bf_sts_InLe1.STUP_INLE1_BTN_LNG10));
   _root.Info_Setting_Mc.ind_icon1.gotoAndStop(Number(bf_sts_InLe1.STUP_INLE1_STS_BTNLNG1) + 1);
   _root.Info_Setting_Mc.ind_icon2.gotoAndStop(Number(bf_sts_InLe1.STUP_INLE1_STS_BTNLNG2) + 1);
   _root.Info_Setting_Mc.ind_icon3.gotoAndStop(Number(bf_sts_InLe1.STUP_INLE1_STS_BTNLNG3) + 1);
   _root.Info_Setting_Mc.ind_icon4.gotoAndStop(Number(bf_sts_InLe1.STUP_INLE1_STS_BTNLNG4) + 1);
   _root.Info_Setting_Mc.ind_icon5.gotoAndStop(Number(bf_sts_InLe1.STUP_INLE1_STS_BTNLNG5) + 1);
   _root.Info_Setting_Mc.ind_icon6.gotoAndStop(Number(bf_sts_InLe1.STUP_INLE1_STS_BTNLNG6) + 1);
   _root.Info_Setting_Mc.ind_icon7.gotoAndStop(Number(bf_sts_InLe1.STUP_INLE1_STS_BTNLNG7) + 1);
   _root.Info_Setting_Mc.ind_icon8.gotoAndStop(Number(bf_sts_InLe1.STUP_INLE1_STS_BTNLNG8) + 1);
   _root.Info_Setting_Mc.ind_icon9.gotoAndStop(Number(bf_sts_InLe1.STUP_INLE1_STS_BTNLNG9) + 1);
   _root.Info_Setting_Mc.ind_icon10.gotoAndStop(Number(bf_sts_InLe1.STUP_INLE1_STS_BTNLNG10) + 1);
   _root.Info_Setting_Mc.btn_text1_mc.btn_text.text = bf_sts_InLe1.STUP_INLE1_STR_BTNLNG1;
   _root.Info_Setting_Mc.btn_text2_mc.btn_text.text = bf_sts_InLe1.STUP_INLE1_STR_BTNLNG2;
   _root.Info_Setting_Mc.btn_text3_mc.btn_text.text = bf_sts_InLe1.STUP_INLE1_STR_BTNLNG3;
   _root.Info_Setting_Mc.btn_text4_mc.btn_text.text = bf_sts_InLe1.STUP_INLE1_STR_BTNLNG4;
   _root.Info_Setting_Mc.btn_text5_mc.btn_text.text = bf_sts_InLe1.STUP_INLE1_STR_BTNLNG5;
   _root.Info_Setting_Mc.btn_text6_mc.btn_text.text = bf_sts_InLe1.STUP_INLE1_STR_BTNLNG6;
   _root.Info_Setting_Mc.btn_text7_mc.btn_text.text = bf_sts_InLe1.STUP_INLE1_STR_BTNLNG7;
   _root.Info_Setting_Mc.btn_text8_mc.btn_text.text = bf_sts_InLe1.STUP_INLE1_STR_BTNLNG8;
   _root.Info_Setting_Mc.btn_text9_mc.btn_text.text = bf_sts_InLe1.STUP_INLE1_STR_BTNLNG9;
   _root.Info_Setting_Mc.btn_text10_mc.btn_text.text = bf_sts_InLe1.STUP_INLE1_STR_BTNLNG10;
   _root.Info_Setting_Mc.btn_text3_mc.btn_text.text = bf_sts_InLe1.STUP_INLE1_STR_BTNLNG3;
   _root.Info_Setting_Mc.btn_language1_mc.btn_text.text = bf_sts_InLe1.STUP_INLE1_STR_BTNDSPLNG;
   _root.Info_Setting_Mc.btn_addotherlanguage_mc.btn_text.text = bf_sts_InLe1.STUP_INLE1_STR_BTNVRCLNG;
   _root.Info_Setting_Mc.Language_Text.text = bf_sts_InLe1.STUP_INLE1_STR_TTLBAS;
}
function fc_com_InLe2SetHdlr()
{
   _root.Info_Setting_Mc.btn_back_mc.onPress = fc_btn_InLe2BckPressHdlr;
   _root.Info_Setting_Mc.btn_back_mc.onRelease = fc_btn_InLe2BckReleaseHdlr;
   _root.Info_Setting_Mc.btn_back_mc.onReleaseOutside = fc_btn_InLe2BckReleaseHdlr;
   _root.Info_Setting_Mc.btn_listup_mc.onPress = fc_btn_InLe2PupPressHdlr;
   _root.Info_Setting_Mc.btn_listup_mc.onReleae = fc_btn_InLe2PupReleaseHdlr;
   _root.Info_Setting_Mc.btn_listup_mc.onReleaseOutside = fc_btn_InLe2PupReleaseHdlr;
   _root.Info_Setting_Mc.btn_listdn_mc.onPress = fc_btn_InLe2PdnPressHdlr;
   _root.Info_Setting_Mc.btn_listdn_mc.onRelease = fc_btn_InLe2PdnReleaseHdlr;
   _root.Info_Setting_Mc.btn_listdn_mc.onReleaseOutside = fc_btn_InLe2PdnReleaseHdlr;
   _root.Info_Setting_Mc.btn_language1_mc.onPress = fc_btn_InLe2DspPressHdlr;
   _root.Info_Setting_Mc.btn_language1_mc.onRelease = fc_btn_InLe2DspReleaseHdlr;
   _root.Info_Setting_Mc.btn_language1_mc.onReleaseOutside = fc_btn_InLe2DspReleaseHdlr;
   _root.Info_Setting_Mc.btn_addotherlanguage_mc.onPress = fc_btn_InLe2VrcPressHdlr;
   _root.Info_Setting_Mc.btn_addotherlanguage_mc.onRelease = fc_btn_InLe2VrcReleaseHdlr;
   _root.Info_Setting_Mc.btn_addotherlanguage_mc.onReleaseOutside = fc_btn_InLe2VrcReleaseHdlr;
   _root.Info_Setting_Mc.btn_text1_mc.onPress = fc_btn_InLe2Lng1PressHdlr;
   _root.Info_Setting_Mc.btn_text1_mc.onRelease = fc_btn_InLe2Lng1ReleaseHdlr;
   _root.Info_Setting_Mc.btn_text1_mc.onReleaseOutside = fc_btn_InLe2Lng1ReleaseHdlr;
   _root.Info_Setting_Mc.btn_text2_mc.onPress = fc_btn_InLe2Lng2PressHdlr;
   _root.Info_Setting_Mc.btn_text2_mc.onRelease = fc_btn_InLe2Lng2ReleaseHdlr;
   _root.Info_Setting_Mc.btn_text3_mc.onReleaseOutside = fc_btn_InLe2Lng2ReleaseHdlr;
   _root.Info_Setting_Mc.btn_text3_mc.onPress = fc_btn_InLe2Lng3PressHdlr;
   _root.Info_Setting_Mc.btn_text3_mc.onRelease = fc_btn_InLe2Lng3ReleaseHdlr;
   _root.Info_Setting_Mc.btn_text3_mc.onReleaseOutside = fc_btn_InLe2Lng3ReleaseHdlr;
   _root.Info_Setting_Mc.btn_text4_mc.onPress = fc_btn_InLe2Lng4PressHdlr;
   _root.Info_Setting_Mc.btn_text4_mc.onRelease = fc_btn_InLe2Lng4ReleaseHdlr;
   _root.Info_Setting_Mc.btn_text4_mc.onReleaseOutside = fc_btn_InLe2Lng4ReleaseHdlr;
   _root.Info_Setting_Mc.btn_text5_mc.onPress = fc_btn_InLe2Lng5PressHdlr;
   _root.Info_Setting_Mc.btn_text5_mc.onRelease = fc_btn_InLe2Lng5ReleaseHdlr;
   _root.Info_Setting_Mc.btn_text5_mc.onReleaseOutside = fc_btn_InLe2Lng5ReleaseHdlr;
   _root.Info_Setting_Mc.btn_text6_mc.onPress = fc_btn_InLe2Lng6PressHdlr;
   _root.Info_Setting_Mc.btn_text6_mc.onRelease = fc_btn_InLe2Lng6ReleaseHdlr;
   _root.Info_Setting_Mc.btn_text6_mc.onReleaseOutside = fc_btn_InLe2Lng6ReleaseHdlr;
   _root.Info_Setting_Mc.btn_text7_mc.onPress = fc_btn_InLe2Lng7PressHdlr;
   _root.Info_Setting_Mc.btn_text7_mc.onRelease = fc_btn_InLe2Lng7ReleaseHdlr;
   _root.Info_Setting_Mc.btn_text7_mc.onReleaseOutside = fc_btn_InLe2Lng7ReleaseHdlr;
   _root.Info_Setting_Mc.btn_text8_mc.onPress = fc_btn_InLe2Lng8PressHdlr;
   _root.Info_Setting_Mc.btn_text8_mc.onRelease = fc_btn_InLe2Lng8ReleaseHdlr;
   _root.Info_Setting_Mc.btn_text8_mc.onReleaseOutside = fc_btn_InLe2Lng8ReleaseHdlr;
   _root.Info_Setting_Mc.btn_text9_mc.onPress = fc_btn_InLe2Lng9PressHdlr;
   _root.Info_Setting_Mc.btn_text9_mc.onRelease = fc_btn_InLe2Lng9ReleaseHdlr;
   _root.Info_Setting_Mc.btn_text9_mc.onReleaseOutside = fc_btn_InLe2Lng9ReleaseHdlr;
   _root.Info_Setting_Mc.btn_text10_mc.onPress = fc_btn_InLe2Lng10PressHdlr;
   _root.Info_Setting_Mc.btn_text10_mc.onRelease = fc_btn_InLe2Lng10ReleaseHdlr;
   _root.Info_Setting_Mc.btn_text10_mc.onReleaseOutside = fc_btn_InLe2Lng10ReleaseHdlr;
   _root.Info_Setting_Mc.non_mc.onPress = fc_btn_NonPressHdlr;
   _root.Info_Setting_Mc.ind_listbase_mc.onPress = fc_btn_InLe2LstSbrPressHdlr;
   _root.Info_Setting_Mc.ScrollBar_Mc.onPress = fc_btn_NonPressHdlr;
}
function fc_com_InLe2DelHdlr()
{
   _root.tsw_inp = null;
   delete _root.Info_Setting_Mc.btn_back_mc.onPress;
   delete _root.Info_Setting_Mc.btn_back_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_back_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_listup_mc.onPress;
   delete _root.Info_Setting_Mc.btn_listup_mc.onReleae;
   delete _root.Info_Setting_Mc.btn_listup_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_listdn_mc.onPress;
   delete _root.Info_Setting_Mc.btn_listdn_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_listdn_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_language1_mc.onPress;
   delete _root.Info_Setting_Mc.btn_language1_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_language1_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_addotherlanguage_mc.onPress;
   delete _root.Info_Setting_Mc.btn_addotherlanguage_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_addotherlanguage_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_text1_mc.onPress;
   delete _root.Info_Setting_Mc.btn_text1_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_text1_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_text2_mc.onPress;
   delete _root.Info_Setting_Mc.btn_text2_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_text3_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_text3_mc.onPress;
   delete _root.Info_Setting_Mc.btn_text3_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_text3_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_text4_mc.onPress;
   delete _root.Info_Setting_Mc.btn_text4_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_text4_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_text5_mc.onPress;
   delete _root.Info_Setting_Mc.btn_text5_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_text5_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_text6_mc.onPress;
   delete _root.Info_Setting_Mc.btn_text6_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_text6_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_text7_mc.onPress;
   delete _root.Info_Setting_Mc.btn_text7_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_text7_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_text8_mc.onPress;
   delete _root.Info_Setting_Mc.btn_text8_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_text8_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_text9_mc.onPress;
   delete _root.Info_Setting_Mc.btn_text9_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_text9_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_text10_mc.onPress;
   delete _root.Info_Setting_Mc.btn_text10_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_text10_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.non_mc.onPress;
   delete _root.Info_Setting_Mc.ind_listbase_mc.onPress;
   delete _root.Info_Setting_Mc.ScrollBar_Mc.onPress;
}
function fc_com_InLe2UpdSts()
{
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_back_mc,Number(bf_sts_InLe2.STUP_INLE2_BTN_BACK));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_listup_mc,Number(bf_sts_InLe2.STUP_INLE2_BTN_PUP));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_listdn_mc,Number(bf_sts_InLe2.STUP_INLE2_BTN_PDN));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_language1_mc,Number(bf_sts_InLe2.STUP_INLE2_BTN_DSPLNG));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_addotherlanguage_mc,Number(bf_sts_InLe2.STUP_INLE2_BTN_VRCLNG));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_text1_mc,Number(bf_sts_InLe2.STUP_INLE2_BTN_LNG1));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_text2_mc,Number(bf_sts_InLe2.STUP_INLE2_BTN_LNG2));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_text3_mc,Number(bf_sts_InLe2.STUP_INLE2_BTN_LNG3));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_text4_mc,Number(bf_sts_InLe2.STUP_INLE2_BTN_LNG4));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_text5_mc,Number(bf_sts_InLe2.STUP_INLE2_BTN_LNG5));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_text6_mc,Number(bf_sts_InLe2.STUP_INLE2_BTN_LNG6));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_text7_mc,Number(bf_sts_InLe2.STUP_INLE2_BTN_LNG7));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_text8_mc,Number(bf_sts_InLe2.STUP_INLE2_BTN_LNG8));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_text9_mc,Number(bf_sts_InLe2.STUP_INLE2_BTN_LNG9));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_text10_mc,Number(bf_sts_InLe2.STUP_INLE2_BTN_LNG10));
   _root.Info_Setting_Mc.ind_icon1.gotoAndStop(Number(bf_sts_InLe2.STUP_INLE2_STS_BTNLNG1) + 1);
   _root.Info_Setting_Mc.ind_icon2.gotoAndStop(Number(bf_sts_InLe2.STUP_INLE2_STS_BTNLNG2) + 1);
   _root.Info_Setting_Mc.ind_icon3.gotoAndStop(Number(bf_sts_InLe2.STUP_INLE2_STS_BTNLNG3) + 1);
   _root.Info_Setting_Mc.ind_icon4.gotoAndStop(Number(bf_sts_InLe2.STUP_INLE2_STS_BTNLNG4) + 1);
   _root.Info_Setting_Mc.ind_icon5.gotoAndStop(Number(bf_sts_InLe2.STUP_INLE2_STS_BTNLNG5) + 1);
   _root.Info_Setting_Mc.ind_icon6.gotoAndStop(Number(bf_sts_InLe2.STUP_INLE2_STS_BTNLNG6) + 1);
   _root.Info_Setting_Mc.ind_icon7.gotoAndStop(Number(bf_sts_InLe2.STUP_INLE2_STS_BTNLNG7) + 1);
   _root.Info_Setting_Mc.ind_icon8.gotoAndStop(Number(bf_sts_InLe2.STUP_INLE2_STS_BTNLNG8) + 1);
   _root.Info_Setting_Mc.ind_icon9.gotoAndStop(Number(bf_sts_InLe2.STUP_INLE2_STS_BTNLNG9) + 1);
   _root.Info_Setting_Mc.ind_icon10.gotoAndStop(Number(bf_sts_InLe2.STUP_INLE2_STS_BTNLNG10) + 1);
   _root.Info_Setting_Mc.btn_text1_mc.btn_text.text = bf_sts_InLe2.STUP_INLE2_STR_BTNLNG1;
   _root.Info_Setting_Mc.btn_text2_mc.btn_text.text = bf_sts_InLe2.STUP_INLE2_STR_BTNLNG2;
   _root.Info_Setting_Mc.btn_text3_mc.btn_text.text = bf_sts_InLe2.STUP_INLE2_STR_BTNLNG3;
   _root.Info_Setting_Mc.btn_text4_mc.btn_text.text = bf_sts_InLe2.STUP_INLE2_STR_BTNLNG4;
   _root.Info_Setting_Mc.btn_text5_mc.btn_text.text = bf_sts_InLe2.STUP_INLE2_STR_BTNLNG5;
   _root.Info_Setting_Mc.btn_text6_mc.btn_text.text = bf_sts_InLe2.STUP_INLE2_STR_BTNLNG6;
   _root.Info_Setting_Mc.btn_text7_mc.btn_text.text = bf_sts_InLe2.STUP_INLE2_STR_BTNLNG7;
   _root.Info_Setting_Mc.btn_text8_mc.btn_text.text = bf_sts_InLe2.STUP_INLE2_STR_BTNLNG8;
   _root.Info_Setting_Mc.btn_text9_mc.btn_text.text = bf_sts_InLe2.STUP_INLE2_STR_BTNLNG9;
   _root.Info_Setting_Mc.btn_text10_mc.btn_text.text = bf_sts_InLe2.STUP_INLE2_STR_BTNLNG10;
   _root.Info_Setting_Mc.btn_language1_mc.btn_text.text = bf_sts_InLe2.STUP_INLE2_STR_BTNDSPLNG;
   _root.Info_Setting_Mc.btn_addotherlanguage_mc.btn_text.text = bf_sts_InLe2.STUP_INLE2_STR_BTNVRCLNG;
   _root.Info_Setting_Mc.btn_text3_mc.btn_text.text = bf_sts_InLe2.STUP_INLE2_STR_BTNLNG3;
   _root.Info_Setting_Mc.Language_Text.text = bf_sts_InLe2.STUP_INLE2_STR_TTLBAS;
}
function fc_com_InLe3SetHdlr()
{
   _root.Info_Setting_Mc.btn_back_mc.onPress = fc_btn_InLe3BckPressHdlr;
   _root.Info_Setting_Mc.btn_back_mc.onRelease = fc_btn_InLe3BckReleaseHdlr;
   _root.Info_Setting_Mc.btn_back_mc.onReleaseOutside = fc_btn_InLe3BckReleaseHdlr;
   _root.Info_Setting_Mc.btn_language1_mc.onPress = fc_btn_InLe3DspPressHdlr;
   _root.Info_Setting_Mc.btn_language1_mc.onRelease = fc_btn_InLe3DspReleaseHdlr;
   _root.Info_Setting_Mc.btn_language1_mc.onReleaseOutside = fc_btn_InLe3DspReleaseHdlr;
   _root.Info_Setting_Mc.btn_addotherlanguage_mc.onPress = fc_btn_InLe3VrcPressHdlr;
   _root.Info_Setting_Mc.btn_addotherlanguage_mc.onRelease = fc_btn_InLe3VrcReleaseHdlr;
   _root.Info_Setting_Mc.btn_addotherlanguage_mc.onReleaseOutside = fc_btn_InLe3VrcReleaseHdlr;
   _root.Info_Setting_Mc.btn_text1_mc.onPress = fc_btn_InLe3Lng1PressHdlr;
   _root.Info_Setting_Mc.btn_text1_mc.onRelease = fc_btn_InLe3Lng1ReleaseHdlr;
   _root.Info_Setting_Mc.btn_text1_mc.onReleaseOutside = fc_btn_InLe3Lng1ReleaseHdlr;
   _root.Info_Setting_Mc.btn_text2_mc.onPress = fc_btn_InLe3Lng2PressHdlr;
   _root.Info_Setting_Mc.btn_text2_mc.onRelease = fc_btn_InLe3Lng2ReleaseHdlr;
   _root.Info_Setting_Mc.btn_text3_mc.onReleaseOutside = fc_btn_InLe3Lng2ReleaseHdlr;
   _root.Info_Setting_Mc.btn_text3_mc.onPress = fc_btn_InLe3Lng3PressHdlr;
   _root.Info_Setting_Mc.btn_text3_mc.onRelease = fc_btn_InLe3Lng3ReleaseHdlr;
   _root.Info_Setting_Mc.btn_text3_mc.onReleaseOutside = fc_btn_InLe3Lng3ReleaseHdlr;
   _root.Info_Setting_Mc.btn_text4_mc.onPress = fc_btn_InLe3Lng4PressHdlr;
   _root.Info_Setting_Mc.btn_text4_mc.onRelease = fc_btn_InLe3Lng4ReleaseHdlr;
   _root.Info_Setting_Mc.btn_text4_mc.onReleaseOutside = fc_btn_InLe3Lng4ReleaseHdlr;
   _root.Info_Setting_Mc.btn_text5_mc.onPress = fc_btn_InLe3Lng5PressHdlr;
   _root.Info_Setting_Mc.btn_text5_mc.onRelease = fc_btn_InLe3Lng5ReleaseHdlr;
   _root.Info_Setting_Mc.btn_text5_mc.onReleaseOutside = fc_btn_InLe3Lng5ReleaseHdlr;
   _root.Info_Setting_Mc.btn_text6_mc.onPress = fc_btn_InLe3Lng6PressHdlr;
   _root.Info_Setting_Mc.btn_text6_mc.onRelease = fc_btn_InLe3Lng6ReleaseHdlr;
   _root.Info_Setting_Mc.btn_text6_mc.onReleaseOutside = fc_btn_InLe3Lng6ReleaseHdlr;
   _root.Info_Setting_Mc.btn_text7_mc.onPress = fc_btn_InLe3Lng7PressHdlr;
   _root.Info_Setting_Mc.btn_text7_mc.onRelease = fc_btn_InLe3Lng7ReleaseHdlr;
   _root.Info_Setting_Mc.btn_text7_mc.onReleaseOutside = fc_btn_InLe3Lng7ReleaseHdlr;
   _root.Info_Setting_Mc.non_mc.onPress = fc_btn_NonPressHdlr;
}
function fc_com_InLe3DelHdlr()
{
   _root.tsw_inp = null;
   delete _root.Info_Setting_Mc.btn_back_mc.onPress;
   delete _root.Info_Setting_Mc.btn_back_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_back_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_language1_mc.onPress;
   delete _root.Info_Setting_Mc.btn_language1_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_language1_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_addotherlanguage_mc.onPress;
   delete _root.Info_Setting_Mc.btn_addotherlanguage_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_addotherlanguage_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_text1_mc.onPress;
   delete _root.Info_Setting_Mc.btn_text1_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_text1_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_text2_mc.onPress;
   delete _root.Info_Setting_Mc.btn_text2_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_text3_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_text3_mc.onPress;
   delete _root.Info_Setting_Mc.btn_text3_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_text3_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_text4_mc.onPress;
   delete _root.Info_Setting_Mc.btn_text4_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_text4_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_text5_mc.onPress;
   delete _root.Info_Setting_Mc.btn_text5_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_text5_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_text6_mc.onPress;
   delete _root.Info_Setting_Mc.btn_text6_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_text6_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_text7_mc.onPress;
   delete _root.Info_Setting_Mc.btn_text7_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_text7_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.non_mc.onPress;
}
function fc_com_InLe3UpdSts()
{
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_back_mc,Number(bf_sts_InLe3.STUP_INLE3_BTN_BACK));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_language1_mc,Number(bf_sts_InLe3.STUP_INLE3_BTN_DSPLNG));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_addotherlanguage_mc,Number(bf_sts_InLe3.STUP_INLE3_BTN_VRCLNG));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_text1_mc,Number(bf_sts_InLe3.STUP_INLE3_BTN_LNG1));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_text2_mc,Number(bf_sts_InLe3.STUP_INLE3_BTN_LNG2));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_text3_mc,Number(bf_sts_InLe3.STUP_INLE3_BTN_LNG3));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_text4_mc,Number(bf_sts_InLe3.STUP_INLE3_BTN_LNG4));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_text5_mc,Number(bf_sts_InLe3.STUP_INLE3_BTN_LNG5));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_text6_mc,Number(bf_sts_InLe3.STUP_INLE3_BTN_LNG6));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_text7_mc,Number(bf_sts_InLe3.STUP_INLE3_BTN_LNG7));
   _root.Info_Setting_Mc.ind_icon1.gotoAndStop(Number(bf_sts_InLe3.STUP_INLE3_STS_BTNLNG1) + 1);
   _root.Info_Setting_Mc.ind_icon2.gotoAndStop(Number(bf_sts_InLe3.STUP_INLE3_STS_BTNLNG2) + 1);
   _root.Info_Setting_Mc.ind_icon3.gotoAndStop(Number(bf_sts_InLe3.STUP_INLE3_STS_BTNLNG3) + 1);
   _root.Info_Setting_Mc.ind_icon4.gotoAndStop(Number(bf_sts_InLe3.STUP_INLE3_STS_BTNLNG4) + 1);
   _root.Info_Setting_Mc.ind_icon5.gotoAndStop(Number(bf_sts_InLe3.STUP_INLE3_STS_BTNLNG5) + 1);
   _root.Info_Setting_Mc.ind_icon6.gotoAndStop(Number(bf_sts_InLe3.STUP_INLE3_STS_BTNLNG6) + 1);
   _root.Info_Setting_Mc.ind_icon7.gotoAndStop(Number(bf_sts_InLe3.STUP_INLE3_STS_BTNLNG7) + 1);
   _root.Info_Setting_Mc.btn_text1_mc.btn_text.text = bf_sts_InLe3.STUP_INLE3_STR_BTNLNG1;
   _root.Info_Setting_Mc.btn_text2_mc.btn_text.text = bf_sts_InLe3.STUP_INLE3_STR_BTNLNG2;
   _root.Info_Setting_Mc.btn_text3_mc.btn_text.text = bf_sts_InLe3.STUP_INLE3_STR_BTNLNG3;
   _root.Info_Setting_Mc.btn_text4_mc.btn_text.text = bf_sts_InLe3.STUP_INLE3_STR_BTNLNG4;
   _root.Info_Setting_Mc.btn_text5_mc.btn_text.text = bf_sts_InLe3.STUP_INLE3_STR_BTNLNG5;
   _root.Info_Setting_Mc.btn_text6_mc.btn_text.text = bf_sts_InLe3.STUP_INLE3_STR_BTNLNG6;
   _root.Info_Setting_Mc.btn_text7_mc.btn_text.text = bf_sts_InLe3.STUP_INLE3_STR_BTNLNG7;
   _root.Info_Setting_Mc.btn_text8_mc.btn_text.text = bf_sts_InLe3.STUP_INLE3_STR_BTNLNG8;
   _root.Info_Setting_Mc.btn_text9_mc.btn_text.text = bf_sts_InLe3.STUP_INLE3_STR_BTNLNG9;
   _root.Info_Setting_Mc.btn_text10_mc.btn_text.text = bf_sts_InLe3.STUP_INLE3_STR_BTNLNG10;
   _root.Info_Setting_Mc.btn_text3_mc.btn_text.text = bf_sts_InLe3.STUP_INLE3_STR_BTNLNG3;
   _root.Info_Setting_Mc.btn_language1_mc.btn_text.text = bf_sts_InLe3.STUP_INLE3_STR_BTNDSPLNG;
   _root.Info_Setting_Mc.btn_addotherlanguage_mc.btn_text.text = bf_sts_InLe3.STUP_INLE3_STR_BTNVRCLNG;
   _root.Info_Setting_Mc.RegLanguage_Text.text = bf_sts_InLe3.STUP_INLE3_STR_TTLBAS;
}
function fc_com_InSec1SetHdlr()
{
   _root.Info_Setting_Mc.btn_on_mc.onPress = fc_btn_InSecSecOnPressHdlr;
   _root.Info_Setting_Mc.btn_on_mc.onRelease = fc_btn_InSecSecOnReleaseHdlr;
   _root.Info_Setting_Mc.btn_on_mc.onReleaseOutside = fc_btn_InSecSecOnReleaseHdlr;
   _root.Info_Setting_Mc.btn_off_mc.onPress = fc_btn_InSecSecOffPressHdlr;
   _root.Info_Setting_Mc.btn_off_mc.onRelease = fc_btn_InSecSecOffReleaseHdlr;
   _root.Info_Setting_Mc.btn_off_mc.onReleaseOutside = fc_btn_InSecSecOffReleaseHdlr;
   _root.Info_Setting_Mc.btn_back_mc.onPress = fc_btn_InSecBckPressHdlr;
   _root.Info_Setting_Mc.btn_back_mc.onRelease = fc_btn_InSecBckReleaseHdlr;
   _root.Info_Setting_Mc.btn_back_mc.onReleaaseOutside = fc_btn_InSecBckReleaseHdlr;
   _root.Info_Setting_Mc.non_mc.onPress = fc_btn_NonPressHdlr;
}
function fc_com_InSec1DelHdlr()
{
   _root.tsw_inp = null;
   delete _root.Info_Setting_Mc.btn_on_mc.onPress;
   delete _root.Info_Setting_Mc.btn_on_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_on_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_off_mc.onPress;
   delete _root.Info_Setting_Mc.btn_off_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_off_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_back_mc.onPress;
   delete _root.Info_Setting_Mc.btn_back_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_back_mc.onReleaaseOutside;
   delete _root.Info_Setting_Mc.non_mc.onPress;
}
function fc_com_InSec1UpdSts()
{
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_on_mc,Number(bf_sts_InSec1.STUP_INSEC1_BTN_ON));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_off_mc,Number(bf_sts_InSec1.STUP_INSEC1_BTN_OFF));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_back_mc,Number(bf_sts_InSec1.STUP_INSEC1_BTN_BACK));
   _root.Info_Setting_Mc.btn_on_mc.btn_text.text = bf_sts_InSec1.STUP_INSEC1_STR_BTNON;
   _root.Info_Setting_Mc.btn_off_mc.btn_text.text = bf_sts_InSec1.STUP_INSEC1_STR_BTNOFF;
   _root.Info_Setting_Mc.Sec_Title_Text.text = bf_sts_InSec1.STUP_INSEC1_STR_TTLSEC;
   _root.Info_Setting_Mc.Sec_Text.text = bf_sts_InSec1.STUP_INSEC1_STR_MSGSEC;
}
function fc_com_InSec2SetHdlr()
{
   _root.Info_Setting_Mc.btn_num0_mc.onPress = fc_btn_InSecNum0PressHdlr;
   _root.Info_Setting_Mc.btn_num0_mc.onRelease = fc_btn_InSecNum0ReleaseHdlr;
   _root.Info_Setting_Mc.btn_num0_mc.onReleaseOutside = fc_btn_InSecNum0ReleaseHdlr;
   _root.Info_Setting_Mc.btn_num1_mc.onPress = fc_btn_InSecNum1PressHdlr;
   _root.Info_Setting_Mc.btn_num1_mc.onRelease = fc_btn_InSecNum1ReleaseHdlr;
   _root.Info_Setting_Mc.btn_num1_mc.onReleaseOutside = fc_btn_InSecNum1ReleaseHdlr;
   _root.Info_Setting_Mc.btn_num2_mc.onPress = fc_btn_InSecNum2PressHdlr;
   _root.Info_Setting_Mc.btn_num2_mc.onRelease = fc_btn_InSecNum2ReleaseHdlr;
   _root.Info_Setting_Mc.btn_num2_mc.onReleaseOutside = fc_btn_InSecNum2ReleaseHdlr;
   _root.Info_Setting_Mc.btn_num3_mc.onPress = fc_btn_InSecNum3PressHdlr;
   _root.Info_Setting_Mc.btn_num3_mc.onRelease = fc_btn_InSecNum3ReleaseHdlr;
   _root.Info_Setting_Mc.btn_num3_mc.onReleaseOutside = fc_btn_InSecNum3ReleaseHdlr;
   _root.Info_Setting_Mc.btn_num4_mc.onPress = fc_btn_InSecNum4PressHdlr;
   _root.Info_Setting_Mc.btn_num4_mc.onRelease = fc_btn_InSecNum4ReleaseHdlr;
   _root.Info_Setting_Mc.btn_num4_mc.onReleaseOutside = fc_btn_InSecNum4ReleaseHdlr;
   _root.Info_Setting_Mc.btn_num5_mc.onPress = fc_btn_InSecNum5PressHdlr;
   _root.Info_Setting_Mc.btn_num5_mc.onRelease = fc_btn_InSecNum5ReleaseHdlr;
   _root.Info_Setting_Mc.btn_num5_mc.onReleaseOutside = fc_btn_InSecNum5ReleaseHdlr;
   _root.Info_Setting_Mc.btn_num6_mc.onPress = fc_btn_InSecNum6PressHdlr;
   _root.Info_Setting_Mc.btn_num6_mc.onRelease = fc_btn_InSecNum6ReleaseHdlr;
   _root.Info_Setting_Mc.btn_num6_mc.onReleaseOutside = fc_btn_InSecNum6ReleaseHdlr;
   _root.Info_Setting_Mc.btn_num7_mc.onPress = fc_btn_InSecNum7PressHdlr;
   _root.Info_Setting_Mc.btn_num7_mc.onRelease = fc_btn_InSecNum7ReleaseHdlr;
   _root.Info_Setting_Mc.btn_num7_mc.onReleaseOutside = fc_btn_InSecNum7ReleaseHdlr;
   _root.Info_Setting_Mc.btn_num8_mc.onPress = fc_btn_InSecNum8PressHdlr;
   _root.Info_Setting_Mc.btn_num8_mc.onRelease = fc_btn_InSecNum8ReleaseHdlr;
   _root.Info_Setting_Mc.btn_num8_mc.onReleaseOutside = fc_btn_InSecNum8ReleaseHdlr;
   _root.Info_Setting_Mc.btn_num9_mc.onPress = fc_btn_InSecNum9PressHdlr;
   _root.Info_Setting_Mc.btn_num9_mc.onRelease = fc_btn_InSecNum9ReleaseHdlr;
   _root.Info_Setting_Mc.btn_num9_mc.onReleaseOutside = fc_btn_InSecNum9ReleaseHdlr;
   _root.Info_Setting_Mc.btn_numbs_mc.onPress = fc_btn_InSecBsPressHdlr;
   _root.Info_Setting_Mc.btn_numbs_mc.onRelease = fc_btn_InSecBsReleaseHdlr;
   _root.Info_Setting_Mc.btn_numbs_mc.onReleaseOutside = fc_btn_InSecBsReleaseHdlr;
   _root.Info_Setting_Mc.btn_numdon_mc.onPress = fc_btn_InSecDonPressHdlr;
   _root.Info_Setting_Mc.btn_numdon_mc.onRelease = fc_btn_InSecDonReleaseHdlr;
   _root.Info_Setting_Mc.btn_numdon_mc.onReleaseOutside = fc_btn_InSecDonReleaseHdlr;
   _root.Info_Setting_Mc.btn_back_mc.onPress = fc_btn_InSecBckPressHdlr;
   _root.Info_Setting_Mc.btn_back_mc.onRelease = fc_btn_InSecBckReleaseHdlr;
   _root.Info_Setting_Mc.btn_back_mc.onReleaaseOutside = fc_btn_InSecBckReleaseHdlr;
   _root.Info_Setting_Mc.non_mc.onPress = fc_btn_NonPressHdlr;
}
function fc_com_InSec2DelHdlr()
{
   _root.tsw_inp = null;
   delete _root.Info_Setting_Mc.btn_num0_mc.onPress;
   delete _root.Info_Setting_Mc.btn_num0_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_num0_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_num1_mc.onPress;
   delete _root.Info_Setting_Mc.btn_num1_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_num1_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_num2_mc.onPress;
   delete _root.Info_Setting_Mc.btn_num2_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_num2_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_num3_mc.onPress;
   delete _root.Info_Setting_Mc.btn_num3_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_num3_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_num4_mc.onPress;
   delete _root.Info_Setting_Mc.btn_num4_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_num4_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_num5_mc.onPress;
   delete _root.Info_Setting_Mc.btn_num5_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_num5_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_num6_mc.onPress;
   delete _root.Info_Setting_Mc.btn_num6_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_num6_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_num7_mc.onPress;
   delete _root.Info_Setting_Mc.btn_num7_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_num7_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_num8_mc.onPress;
   delete _root.Info_Setting_Mc.btn_num8_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_num8_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_num9_mc.onPress;
   delete _root.Info_Setting_Mc.btn_num9_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_num9_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_numbs_mc.onPress;
   delete _root.Info_Setting_Mc.btn_numbs_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_numbs_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_numdon_mc.onPress;
   delete _root.Info_Setting_Mc.btn_numdon_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_numdon_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_back_mc.onPress;
   delete _root.Info_Setting_Mc.btn_back_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_back_mc.onReleaaseOutside;
   delete _root.Info_Setting_Mc.non_mc.onPress;
}
function fc_com_InSec2UpdSts()
{
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_num0_mc,Number(bf_sts_InSec2.STUP_INSEC2_BTN_0));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_num1_mc,Number(bf_sts_InSec2.STUP_INSEC2_BTN_1));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_num2_mc,Number(bf_sts_InSec2.STUP_INSEC2_BTN_2));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_num3_mc,Number(bf_sts_InSec2.STUP_INSEC2_BTN_3));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_num4_mc,Number(bf_sts_InSec2.STUP_INSEC2_BTN_4));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_num5_mc,Number(bf_sts_InSec2.STUP_INSEC2_BTN_5));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_num6_mc,Number(bf_sts_InSec2.STUP_INSEC2_BTN_6));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_num7_mc,Number(bf_sts_InSec2.STUP_INSEC2_BTN_7));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_num8_mc,Number(bf_sts_InSec2.STUP_INSEC2_BTN_8));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_num9_mc,Number(bf_sts_InSec2.STUP_INSEC2_BTN_9));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_numbs_mc,Number(bf_sts_InSec2.STUP_INSEC2_BTN_BS));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_numdon_mc,Number(bf_sts_InSec2.STUP_INSEC2_BTN_DONE));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_back_mc,Number(bf_sts_InSec2.STUP_INSEC2_BTN_BACK));
   _root.Info_Setting_Mc.NUM_Text.text = bf_sts_InSec2.STUP_INSEC2_STS_NCODE;
   _root.Info_Setting_Mc.btn_num0_mc.btn_text.text = bf_sts_InSec2.STUP_INSEC2_STR_BTN0;
   _root.Info_Setting_Mc.btn_num1_mc.btn_text.text = bf_sts_InSec2.STUP_INSEC2_STR_BTN1;
   _root.Info_Setting_Mc.btn_num2_mc.btn_text.text = bf_sts_InSec2.STUP_INSEC2_STR_BTN2;
   _root.Info_Setting_Mc.btn_num3_mc.btn_text.text = bf_sts_InSec2.STUP_INSEC2_STR_BTN3;
   _root.Info_Setting_Mc.btn_num4_mc.btn_text.text = bf_sts_InSec2.STUP_INSEC2_STR_BTN4;
   _root.Info_Setting_Mc.btn_num5_mc.btn_text.text = bf_sts_InSec2.STUP_INSEC2_STR_BTN5;
   _root.Info_Setting_Mc.btn_num6_mc.btn_text.text = bf_sts_InSec2.STUP_INSEC2_STR_BTN6;
   _root.Info_Setting_Mc.btn_num7_mc.btn_text.text = bf_sts_InSec2.STUP_INSEC2_STR_BTN7;
   _root.Info_Setting_Mc.btn_num8_mc.btn_text.text = bf_sts_InSec2.STUP_INSEC2_STR_BTN8;
   _root.Info_Setting_Mc.btn_num9_mc.btn_text.text = bf_sts_InSec2.STUP_INSEC2_STR_BTN9;
   _root.Info_Setting_Mc.btn_numdon_mc.btn_text.text = bf_sts_InSec2.STUP_INSEC2_STR_BTNDONE;
   _root.Info_Setting_Mc.Sec_Title_Text.text = bf_sts_InSec2.STUP_INSEC2_STR_TTLSEC;
   _root.Info_Setting_Mc.MSG_Text.text = bf_sts_InSec2.STUP_INSEC2_STR_MSGSEC;
}
function fc_com_InSec3SetHdlr()
{
   _root.Info_Setting_Mc.btn_num0_mc.onPress = fc_btn_InSecNum0PressHdlr;
   _root.Info_Setting_Mc.btn_num0_mc.onRelease = fc_btn_InSecNum0ReleaseHdlr;
   _root.Info_Setting_Mc.btn_num0_mc.onReleaseOutside = fc_btn_InSecNum0ReleaseHdlr;
   _root.Info_Setting_Mc.btn_num1_mc.onPress = fc_btn_InSecNum1PressHdlr;
   _root.Info_Setting_Mc.btn_num1_mc.onRelease = fc_btn_InSecNum1ReleaseHdlr;
   _root.Info_Setting_Mc.btn_num1_mc.onReleaseOutside = fc_btn_InSecNum1ReleaseHdlr;
   _root.Info_Setting_Mc.btn_num2_mc.onPress = fc_btn_InSecNum2PressHdlr;
   _root.Info_Setting_Mc.btn_num2_mc.onRelease = fc_btn_InSecNum2ReleaseHdlr;
   _root.Info_Setting_Mc.btn_num2_mc.onReleaseOutside = fc_btn_InSecNum2ReleaseHdlr;
   _root.Info_Setting_Mc.btn_num3_mc.onPress = fc_btn_InSecNum3PressHdlr;
   _root.Info_Setting_Mc.btn_num3_mc.onRelease = fc_btn_InSecNum3ReleaseHdlr;
   _root.Info_Setting_Mc.btn_num3_mc.onReleaseOutside = fc_btn_InSecNum3ReleaseHdlr;
   _root.Info_Setting_Mc.btn_num4_mc.onPress = fc_btn_InSecNum4PressHdlr;
   _root.Info_Setting_Mc.btn_num4_mc.onRelease = fc_btn_InSecNum4ReleaseHdlr;
   _root.Info_Setting_Mc.btn_num4_mc.onReleaseOutside = fc_btn_InSecNum4ReleaseHdlr;
   _root.Info_Setting_Mc.btn_num5_mc.onPress = fc_btn_InSecNum5PressHdlr;
   _root.Info_Setting_Mc.btn_num5_mc.onRelease = fc_btn_InSecNum5ReleaseHdlr;
   _root.Info_Setting_Mc.btn_num5_mc.onReleaseOutside = fc_btn_InSecNum5ReleaseHdlr;
   _root.Info_Setting_Mc.btn_num6_mc.onPress = fc_btn_InSecNum6PressHdlr;
   _root.Info_Setting_Mc.btn_num6_mc.onRelease = fc_btn_InSecNum6ReleaseHdlr;
   _root.Info_Setting_Mc.btn_num6_mc.onReleaseOutside = fc_btn_InSecNum6ReleaseHdlr;
   _root.Info_Setting_Mc.btn_num7_mc.onPress = fc_btn_InSecNum7PressHdlr;
   _root.Info_Setting_Mc.btn_num7_mc.onRelease = fc_btn_InSecNum7ReleaseHdlr;
   _root.Info_Setting_Mc.btn_num7_mc.onReleaseOutside = fc_btn_InSecNum7ReleaseHdlr;
   _root.Info_Setting_Mc.btn_num8_mc.onPress = fc_btn_InSecNum8PressHdlr;
   _root.Info_Setting_Mc.btn_num8_mc.onRelease = fc_btn_InSecNum8ReleaseHdlr;
   _root.Info_Setting_Mc.btn_num8_mc.onReleaseOutside = fc_btn_InSecNum8ReleaseHdlr;
   _root.Info_Setting_Mc.btn_num9_mc.onPress = fc_btn_InSecNum9PressHdlr;
   _root.Info_Setting_Mc.btn_num9_mc.onRelease = fc_btn_InSecNum9ReleaseHdlr;
   _root.Info_Setting_Mc.btn_num9_mc.onReleaseOutside = fc_btn_InSecNum9ReleaseHdlr;
   _root.Info_Setting_Mc.btn_numbs_mc.onPress = fc_btn_InSecBsPressHdlr;
   _root.Info_Setting_Mc.btn_numbs_mc.onRelease = fc_btn_InSecBsReleaseHdlr;
   _root.Info_Setting_Mc.btn_numbs_mc.onReleaseOutside = fc_btn_InSecBsReleaseHdlr;
   _root.Info_Setting_Mc.btn_numdon_mc.onPress = fc_btn_InSecDonPressHdlr;
   _root.Info_Setting_Mc.btn_numdon_mc.onRelease = fc_btn_InSecDonReleaseHdlr;
   _root.Info_Setting_Mc.btn_numdon_mc.onReleaseOutside = fc_btn_InSecDonReleaseHdlr;
   _root.Info_Setting_Mc.btn_back_mc.onPress = fc_btn_InSecBckPressHdlr;
   _root.Info_Setting_Mc.btn_back_mc.onRelease = fc_btn_InSecBckReleaseHdlr;
   _root.Info_Setting_Mc.btn_back_mc.onReleaaseOutside = fc_btn_InSecBckReleaseHdlr;
   _root.Info_Setting_Mc.non_mc.onPress = fc_btn_NonPressHdlr;
}
function fc_com_InSec3DelHdlr()
{
   _root.tsw_inp = null;
   delete _root.Info_Setting_Mc.btn_num0_mc.onPress;
   delete _root.Info_Setting_Mc.btn_num0_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_num0_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_num1_mc.onPress;
   delete _root.Info_Setting_Mc.btn_num1_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_num1_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_num2_mc.onPress;
   delete _root.Info_Setting_Mc.btn_num2_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_num2_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_num3_mc.onPress;
   delete _root.Info_Setting_Mc.btn_num3_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_num3_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_num4_mc.onPress;
   delete _root.Info_Setting_Mc.btn_num4_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_num4_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_num5_mc.onPress;
   delete _root.Info_Setting_Mc.btn_num5_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_num5_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_num6_mc.onPress;
   delete _root.Info_Setting_Mc.btn_num6_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_num6_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_num7_mc.onPress;
   delete _root.Info_Setting_Mc.btn_num7_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_num7_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_num8_mc.onPress;
   delete _root.Info_Setting_Mc.btn_num8_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_num8_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_num9_mc.onPress;
   delete _root.Info_Setting_Mc.btn_num9_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_num9_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_numbs_mc.onPress;
   delete _root.Info_Setting_Mc.btn_numbs_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_numbs_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_numdon_mc.onPress;
   delete _root.Info_Setting_Mc.btn_numdon_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_numdon_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_back_mc.onPress;
   delete _root.Info_Setting_Mc.btn_back_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_back_mc.onReleaaseOutside;
   delete _root.Info_Setting_Mc.non_mc.onPress;
}
function fc_com_InSec3UpdSts()
{
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_num0_mc,Number(bf_sts_InSec3.STUP_INSEC3_BTN_0));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_num1_mc,Number(bf_sts_InSec3.STUP_INSEC3_BTN_1));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_num2_mc,Number(bf_sts_InSec3.STUP_INSEC3_BTN_2));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_num3_mc,Number(bf_sts_InSec3.STUP_INSEC3_BTN_3));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_num4_mc,Number(bf_sts_InSec3.STUP_INSEC3_BTN_4));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_num5_mc,Number(bf_sts_InSec3.STUP_INSEC3_BTN_5));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_num6_mc,Number(bf_sts_InSec3.STUP_INSEC3_BTN_6));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_num7_mc,Number(bf_sts_InSec3.STUP_INSEC3_BTN_7));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_num8_mc,Number(bf_sts_InSec3.STUP_INSEC3_BTN_8));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_num9_mc,Number(bf_sts_InSec3.STUP_INSEC3_BTN_9));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_numbs_mc,Number(bf_sts_InSec3.STUP_INSEC3_BTN_BS));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_numdon_mc,Number(bf_sts_InSec3.STUP_INSEC3_BTN_DONE));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_back_mc,Number(bf_sts_InSec3.STUP_INSEC3_BTN_BACK));
   _root.Info_Setting_Mc.NUM_Text.text = bf_sts_InSec3.STUP_INSEC3_STS_RCODE;
   _root.Info_Setting_Mc.btn_num0_mc.btn_text.text = bf_sts_InSec3.STUP_INSEC3_STR_BTN0;
   _root.Info_Setting_Mc.btn_num1_mc.btn_text.text = bf_sts_InSec3.STUP_INSEC3_STR_BTN1;
   _root.Info_Setting_Mc.btn_num2_mc.btn_text.text = bf_sts_InSec3.STUP_INSEC3_STR_BTN2;
   _root.Info_Setting_Mc.btn_num3_mc.btn_text.text = bf_sts_InSec3.STUP_INSEC3_STR_BTN3;
   _root.Info_Setting_Mc.btn_num4_mc.btn_text.text = bf_sts_InSec3.STUP_INSEC3_STR_BTN4;
   _root.Info_Setting_Mc.btn_num5_mc.btn_text.text = bf_sts_InSec3.STUP_INSEC3_STR_BTN5;
   _root.Info_Setting_Mc.btn_num6_mc.btn_text.text = bf_sts_InSec3.STUP_INSEC3_STR_BTN6;
   _root.Info_Setting_Mc.btn_num7_mc.btn_text.text = bf_sts_InSec3.STUP_INSEC3_STR_BTN7;
   _root.Info_Setting_Mc.btn_num8_mc.btn_text.text = bf_sts_InSec3.STUP_INSEC3_STR_BTN8;
   _root.Info_Setting_Mc.btn_num9_mc.btn_text.text = bf_sts_InSec3.STUP_INSEC3_STR_BTN9;
   _root.Info_Setting_Mc.btn_numdon_mc.btn_text.text = bf_sts_InSec3.STUP_INSEC3_STR_BTNDONE;
   _root.Info_Setting_Mc.Sec_Title_Text.text = bf_sts_InSec3.STUP_INSEC3_STR_TTLSEC;
   _root.Info_Setting_Mc.MSG_Text.text = bf_sts_InSec3.STUP_INSEC3_STR_MSGSEC;
}
function fc_com_InSec4SetHdlr()
{
   _root.Info_Setting_Mc.btn_num0_mc.onPress = fc_btn_InSecNum0PressHdlr;
   _root.Info_Setting_Mc.btn_num0_mc.onRelease = fc_btn_InSecNum0ReleaseHdlr;
   _root.Info_Setting_Mc.btn_num0_mc.onReleaseOutside = fc_btn_InSecNum0ReleaseHdlr;
   _root.Info_Setting_Mc.btn_num1_mc.onPress = fc_btn_InSecNum1PressHdlr;
   _root.Info_Setting_Mc.btn_num1_mc.onRelease = fc_btn_InSecNum1ReleaseHdlr;
   _root.Info_Setting_Mc.btn_num1_mc.onReleaseOutside = fc_btn_InSecNum1ReleaseHdlr;
   _root.Info_Setting_Mc.btn_num2_mc.onPress = fc_btn_InSecNum2PressHdlr;
   _root.Info_Setting_Mc.btn_num2_mc.onRelease = fc_btn_InSecNum2ReleaseHdlr;
   _root.Info_Setting_Mc.btn_num2_mc.onReleaseOutside = fc_btn_InSecNum2ReleaseHdlr;
   _root.Info_Setting_Mc.btn_num3_mc.onPress = fc_btn_InSecNum3PressHdlr;
   _root.Info_Setting_Mc.btn_num3_mc.onRelease = fc_btn_InSecNum3ReleaseHdlr;
   _root.Info_Setting_Mc.btn_num3_mc.onReleaseOutside = fc_btn_InSecNum3ReleaseHdlr;
   _root.Info_Setting_Mc.btn_num4_mc.onPress = fc_btn_InSecNum4PressHdlr;
   _root.Info_Setting_Mc.btn_num4_mc.onRelease = fc_btn_InSecNum4ReleaseHdlr;
   _root.Info_Setting_Mc.btn_num4_mc.onReleaseOutside = fc_btn_InSecNum4ReleaseHdlr;
   _root.Info_Setting_Mc.btn_num5_mc.onPress = fc_btn_InSecNum5PressHdlr;
   _root.Info_Setting_Mc.btn_num5_mc.onRelease = fc_btn_InSecNum5ReleaseHdlr;
   _root.Info_Setting_Mc.btn_num5_mc.onReleaseOutside = fc_btn_InSecNum5ReleaseHdlr;
   _root.Info_Setting_Mc.btn_num6_mc.onPress = fc_btn_InSecNum6PressHdlr;
   _root.Info_Setting_Mc.btn_num6_mc.onRelease = fc_btn_InSecNum6ReleaseHdlr;
   _root.Info_Setting_Mc.btn_num6_mc.onReleaseOutside = fc_btn_InSecNum6ReleaseHdlr;
   _root.Info_Setting_Mc.btn_num7_mc.onPress = fc_btn_InSecNum7PressHdlr;
   _root.Info_Setting_Mc.btn_num7_mc.onRelease = fc_btn_InSecNum7ReleaseHdlr;
   _root.Info_Setting_Mc.btn_num7_mc.onReleaseOutside = fc_btn_InSecNum7ReleaseHdlr;
   _root.Info_Setting_Mc.btn_num8_mc.onPress = fc_btn_InSecNum8PressHdlr;
   _root.Info_Setting_Mc.btn_num8_mc.onRelease = fc_btn_InSecNum8ReleaseHdlr;
   _root.Info_Setting_Mc.btn_num8_mc.onReleaseOutside = fc_btn_InSecNum8ReleaseHdlr;
   _root.Info_Setting_Mc.btn_num9_mc.onPress = fc_btn_InSecNum9PressHdlr;
   _root.Info_Setting_Mc.btn_num9_mc.onRelease = fc_btn_InSecNum9ReleaseHdlr;
   _root.Info_Setting_Mc.btn_num9_mc.onReleaseOutside = fc_btn_InSecNum9ReleaseHdlr;
   _root.Info_Setting_Mc.btn_numbs_mc.onPress = fc_btn_InSecBsPressHdlr;
   _root.Info_Setting_Mc.btn_numbs_mc.onRelease = fc_btn_InSecBsReleaseHdlr;
   _root.Info_Setting_Mc.btn_numbs_mc.onReleaseOutside = fc_btn_InSecBsReleaseHdlr;
   _root.Info_Setting_Mc.btn_numdon_mc.onPress = fc_btn_InSecDonPressHdlr;
   _root.Info_Setting_Mc.btn_numdon_mc.onRelease = fc_btn_InSecDonReleaseHdlr;
   _root.Info_Setting_Mc.btn_numdon_mc.onReleaseOutside = fc_btn_InSecDonReleaseHdlr;
   _root.Info_Setting_Mc.btn_back_mc.onPress = fc_btn_InSecBckPressHdlr;
   _root.Info_Setting_Mc.btn_back_mc.onRelease = fc_btn_InSecBckReleaseHdlr;
   _root.Info_Setting_Mc.btn_back_mc.onReleaaseOutside = fc_btn_InSecBckReleaseHdlr;
   _root.Info_Setting_Mc.non_mc.onPress = fc_btn_NonPressHdlr;
}
function fc_com_InSec4DelHdlr()
{
   _root.tsw_inp = null;
   delete _root.Info_Setting_Mc.btn_num0_mc.onPress;
   delete _root.Info_Setting_Mc.btn_num0_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_num0_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_num1_mc.onPress;
   delete _root.Info_Setting_Mc.btn_num1_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_num1_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_num2_mc.onPress;
   delete _root.Info_Setting_Mc.btn_num2_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_num2_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_num3_mc.onPress;
   delete _root.Info_Setting_Mc.btn_num3_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_num3_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_num4_mc.onPress;
   delete _root.Info_Setting_Mc.btn_num4_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_num4_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_num5_mc.onPress;
   delete _root.Info_Setting_Mc.btn_num5_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_num5_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_num6_mc.onPress;
   delete _root.Info_Setting_Mc.btn_num6_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_num6_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_num7_mc.onPress;
   delete _root.Info_Setting_Mc.btn_num7_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_num7_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_num8_mc.onPress;
   delete _root.Info_Setting_Mc.btn_num8_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_num8_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_num9_mc.onPress;
   delete _root.Info_Setting_Mc.btn_num9_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_num9_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_numbs_mc.onPress;
   delete _root.Info_Setting_Mc.btn_numbs_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_numbs_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_numdon_mc.onPress;
   delete _root.Info_Setting_Mc.btn_numdon_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_numdon_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_back_mc.onPress;
   delete _root.Info_Setting_Mc.btn_back_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_back_mc.onReleaaseOutside;
   delete _root.Info_Setting_Mc.non_mc.onPress;
}
function fc_com_InSec4UpdSts()
{
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_num0_mc,Number(bf_sts_InSec4.STUP_INSEC4_BTN_0));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_num1_mc,Number(bf_sts_InSec4.STUP_INSEC4_BTN_1));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_num2_mc,Number(bf_sts_InSec4.STUP_INSEC4_BTN_2));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_num3_mc,Number(bf_sts_InSec4.STUP_INSEC4_BTN_3));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_num4_mc,Number(bf_sts_InSec4.STUP_INSEC4_BTN_4));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_num5_mc,Number(bf_sts_InSec4.STUP_INSEC4_BTN_5));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_num6_mc,Number(bf_sts_InSec4.STUP_INSEC4_BTN_6));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_num7_mc,Number(bf_sts_InSec4.STUP_INSEC4_BTN_7));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_num8_mc,Number(bf_sts_InSec4.STUP_INSEC4_BTN_8));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_num9_mc,Number(bf_sts_InSec4.STUP_INSEC4_BTN_9));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_numbs_mc,Number(bf_sts_InSec4.STUP_INSEC4_BTN_BS));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_numdon_mc,Number(bf_sts_InSec4.STUP_INSEC4_BTN_DONE));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_back_mc,Number(bf_sts_InSec4.STUP_INSEC4_BTN_BACK));
   _root.Info_Setting_Mc.NUM_Text.text = bf_sts_InSec4.STUP_INSEC4_STS_CODE;
   _root.Info_Setting_Mc.btn_num0_mc.btn_text.text = bf_sts_InSec4.STUP_INSEC4_STR_BTN0;
   _root.Info_Setting_Mc.btn_num1_mc.btn_text.text = bf_sts_InSec4.STUP_INSEC4_STR_BTN1;
   _root.Info_Setting_Mc.btn_num2_mc.btn_text.text = bf_sts_InSec4.STUP_INSEC4_STR_BTN2;
   _root.Info_Setting_Mc.btn_num3_mc.btn_text.text = bf_sts_InSec4.STUP_INSEC4_STR_BTN3;
   _root.Info_Setting_Mc.btn_num4_mc.btn_text.text = bf_sts_InSec4.STUP_INSEC4_STR_BTN4;
   _root.Info_Setting_Mc.btn_num5_mc.btn_text.text = bf_sts_InSec4.STUP_INSEC4_STR_BTN5;
   _root.Info_Setting_Mc.btn_num6_mc.btn_text.text = bf_sts_InSec4.STUP_INSEC4_STR_BTN6;
   _root.Info_Setting_Mc.btn_num7_mc.btn_text.text = bf_sts_InSec4.STUP_INSEC4_STR_BTN7;
   _root.Info_Setting_Mc.btn_num8_mc.btn_text.text = bf_sts_InSec4.STUP_INSEC4_STR_BTN8;
   _root.Info_Setting_Mc.btn_num9_mc.btn_text.text = bf_sts_InSec4.STUP_INSEC4_STR_BTN9;
   _root.Info_Setting_Mc.btn_numdon_mc.btn_text.text = bf_sts_InSec4.STUP_INSEC4_STR_BTNDONE;
   _root.Info_Setting_Mc.Sec_Title_Text.text = bf_sts_InSec4.STUP_INSEC4_STR_TTLSEC;
   _root.Info_Setting_Mc.MSG_Text.text = bf_sts_InSec4.STUP_INSEC4_STR_MSGSEC;
}
function fc_com_InBltSetHdlr()
{
   _root.Info_Setting_Mc.btn_rd_mc.onPress = fc_btn_InBltRdPressHdlr;
   _root.Info_Setting_Mc.btn_rd_mc.onRelease = fc_btn_InBltRdReleaseHdlr;
   _root.Info_Setting_Mc.btn_rd_mc.onReleaseOutside = fc_btn_InBltRdReleaseHdlr;
   _root.Info_Setting_Mc.btn_rd_mc.tdn = OFF;
   _root.Info_Setting_Mc.btn_cp_mc.onPress = fc_btn_InBltCpPressHdlr;
   _root.Info_Setting_Mc.btn_cp_mc.onRelease = fc_btn_InBltCpReleaseHdlr;
   _root.Info_Setting_Mc.btn_cp_mc.onReleaseOutside = fc_btn_InBltCpReleaseHdlr;
   _root.Info_Setting_Mc.btn_cp_mc.tdn = OFF;
   _root.Info_Setting_Mc.btn_cpp_mc.onPress = fc_btn_InBltCppPressHdlr;
   _root.Info_Setting_Mc.btn_cpp_mc.onRelease = fc_btn_InBltCppReleaseHdlr;
   _root.Info_Setting_Mc.btn_cpp_mc.onReleaseOutside = fc_btn_InBltCppReleaseHdlr;
   _root.Info_Setting_Mc.btn_cpp_mc.tdn = OFF;
   _root.Info_Setting_Mc.btn_dbs_mc.onPress = fc_btn_InBltDbsPressHdlr;
   _root.Info_Setting_Mc.btn_dbs_mc.onRelease = fc_btn_InBltDbsReleaseHdlr;
   _root.Info_Setting_Mc.btn_dbs_mc.onReleaseOutside = fc_btn_InBltDbsReleaseHdlr;
   _root.Info_Setting_Mc.btn_dbs_mc.tdn = OFF;
   _root.Info_Setting_Mc.btn_ps_mc.onPress = fc_btn_InBltPsPressHdlr;
   _root.Info_Setting_Mc.btn_ps_mc.onRelease = fc_btn_InBltPsReleaseHdlr;
   _root.Info_Setting_Mc.btn_ps_mc_mc.onReleaseOutside = fc_btn_InBltPsReleaseHdlr;
   _root.Info_Setting_Mc.btn_ps_mc.tdn = OFF;
   _root.Info_Setting_Mc.btn_back_mc.onPress = fc_btn_InBltBckPressHdlr;
   _root.Info_Setting_Mc.btn_back_mc.onRelease = fc_btn_InBltBckReleaseHdlr;
   _root.Info_Setting_Mc.btn_back_mc.onReleaseOutside = fc_btn_InBltBckReleaseHdlr;
   _root.Info_Setting_Mc.btn_back_mc.tdn = OFF;
   _root.Info_Setting_Mc.non_mc.onPress = fc_btn_NonPressHdlr;
}
function fc_com_InBltDelHdlr()
{
   _root.tsw_inp = null;
   delete _root.Info_Setting_Mc.btn_rd_mc.onPress;
   delete _root.Info_Setting_Mc.btn_rd_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_rd_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_cp_mc.onPress;
   delete _root.Info_Setting_Mc.btn_cp_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_cp_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_cpp_mc.onPress;
   delete _root.Info_Setting_Mc.btn_cpp_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_cpp_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_dbs_mc.onPress;
   delete _root.Info_Setting_Mc.btn_dbs_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_dbs_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_ps_mc.onPress;
   delete _root.Info_Setting_Mc.btn_ps_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_ps_mc_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_back.onPress;
   delete _root.Info_Setting_Mc.btn_back.onRelease;
   delete _root.Info_Setting_Mc.btn_back_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.non_mc.onPress;
}
function fc_com_InBltUpdSts()
{
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_rd_mc,Number(bf_sts_InBlt.STUP_INBLT_BTN_RD));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_cp_mc,Number(bf_sts_InBlt.STUP_INBLT_BTN_CP));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_cpp_mc,Number(bf_sts_InBlt.STUP_INBLT_BTN_CPP));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_dbs_mc,Number(bf_sts_InBlt.STUP_INBLT_BTN_DBS));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_ps_mc,Number(bf_sts_InBlt.STUP_INBLT_BTN_PS));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_back_mc,Number(bf_sts_InBlt.STUP_INBLT_BTN_BCK));
   _root.Info_Setting_Mc.btn_rd_mc.btn_text.text = bf_sts_InBlt.STUP_INBLT_STR_BTNRDL1;
   _root.Info_Setting_Mc.btn_rd_mc.btn_text1.text = bf_sts_InBlt.STUP_INBLT_STR_BTNRDL2;
   _root.Info_Setting_Mc.btn_rd_mc.btn_text2.text = bf_sts_InBlt.STUP_INBLT_STR_BTNRDL3;
   _root.Info_Setting_Mc.btn_cp_mc.btn_text.text = bf_sts_InBlt.STUP_INBLT_STR_BTNCPL1;
   _root.Info_Setting_Mc.btn_cp_mc.btn_text1.text = bf_sts_InBlt.STUP_INBLT_STR_BTNCPL2;
   _root.Info_Setting_Mc.btn_cp_mc.btn_text2.text = bf_sts_InBlt.STUP_INBLT_STR_BTNCPL3;
   _root.Info_Setting_Mc.btn_cpp_mc.btn_text.text = bf_sts_InBlt.STUP_INBLT_STR_BTNCPPL1;
   _root.Info_Setting_Mc.btn_cpp_mc.btn_text1.text = bf_sts_InBlt.STUP_INBLT_STR_BTNCPPL2;
   _root.Info_Setting_Mc.btn_cpp_mc.btn_text2.text = bf_sts_InBlt.STUP_INBLT_STR_BTNCPPL3;
   _root.Info_Setting_Mc.btn_dbs_mc.btn_text.text = bf_sts_InBlt.STUP_INBLT_STR_BTNDBSL1;
   _root.Info_Setting_Mc.btn_dbs_mc.btn_text1.text = bf_sts_InBlt.STUP_INBLT_STR_BTNDBSL2;
   _root.Info_Setting_Mc.btn_dbs_mc.btn_text2.text = bf_sts_InBlt.STUP_INBLT_STR_BTNDBSL3;
   _root.Info_Setting_Mc.btn_ps_mc.btn_text.text = bf_sts_InBlt.STUP_INBLT_STR_BTNPSL1;
   _root.Info_Setting_Mc.btn_ps_mc.btn_text1.text = bf_sts_InBlt.STUP_INBLT_STR_BTNPSL2;
   _root.Info_Setting_Mc.btn_ps_mc.btn_text2.text = bf_sts_InBlt.STUP_INBLT_STR_BTNPSL3;
   _root.Info_Setting_Mc.Bt_Title_Text.text = bf_sts_InBlt.STUP_INBLT_STR_TTLBAS;
}
function fc_com_InSdSetHdlr()
{
   _root.Info_Setting_Mc.non_mc.onPress = fc_btn_NonPressHdlr;
}
function fc_com_InSdDelHdlr()
{
   _root.tsw_inp = null;
   delete _root.Info_Setting_Mc.non_mc.onPress;
}
function fc_com_InSdUpdSts()
{
   _root.Info_Setting_Mc.Pat_bar_Mc._xscale = Number(bf_sts_InSd.STUP_INSD_STS_PBR);
   _root.Info_Setting_Mc.txt1.text = bf_sts_InSd.STUP_INSD_STR_DSPEJT1;
   _root.Info_Setting_Mc.txt2.text = bf_sts_InSd.STUP_INSD_STR_DSPEJT2;
   _root.Info_Setting_Mc.txt3.text = bf_sts_InSd.STUP_INSD_STR_DSPEJT3;
   _root.Info_Setting_Mc.txt4.text = bf_sts_InSd.STUP_INSD_STR_DSPEJT4;
   switch(Number(bf_sts_InSd.STUP_INSD_STS_STRCNT))
   {
      case 1:
         _root.Info_Setting_Mc.txt1._y = 119;
         _root.Info_Setting_Mc.txt2._y = -100;
         _root.Info_Setting_Mc.txt3._y = -100;
         _root.Info_Setting_Mc.txt4._y = -100;
         return;
      case 2:
         _root.Info_Setting_Mc.txt1._y = 107;
         _root.Info_Setting_Mc.txt2._y = 131;
         _root.Info_Setting_Mc.txt3._y = -100;
         _root.Info_Setting_Mc.txt4._y = -100;
         return;
      case 3:
         _root.Info_Setting_Mc.txt1._y = 95;
         _root.Info_Setting_Mc.txt2._y = 119;
         _root.Info_Setting_Mc.txt3._y = 143;
         _root.Info_Setting_Mc.txt41._y = -100;
         return;
      case 4:
         _root.Info_Setting_Mc.txt1._y = 83;
         _root.Info_Setting_Mc.txt2._y = 107;
         _root.Info_Setting_Mc.txt3._y = 131;
         _root.Info_Setting_Mc.txt4._y = 155;
         return;
      default:
         _root.Info_Setting_Mc.txt1._y = -100;
         _root.Info_Setting_Mc.txt1._y = -100;
         _root.Info_Setting_Mc.txt1._y = -100;
         _root.Info_Setting_Mc.txt1._y = -100;
         return;
   }
}
function fc_com_InSetD1SetHdlr()
{
   _root.Info_Setting_Mc.btn_back_mc.onPress = fc_btn_InSetD1BckPressHdlr;
   _root.Info_Setting_Mc.btn_back_mc.onRelease = fc_btn_InSetD1BckReleaseHdlr;
   _root.Info_Setting_Mc.btn_back_mc.onReleaseOutside = fc_btn_InSetD1BckReleaseHdlr;
   _root.Info_Setting_Mc.btn_deletepersondata_mc.onPress = fc_btn_InSetD1DelPressHdlr;
   _root.Info_Setting_Mc.btn_deletepersondata_mc.onRelease = fc_btn_InSetD1DelReleaseHdlr;
   _root.Info_Setting_Mc.btn_deletepersondata_mc.onReleaseOutside = fc_btn_InSetD1DelReleaseHdlr;
   _root.Info_Setting_Mc.btn_default_bottom_mc.onPress = fc_btn_InSetD1IniPressHdlr;
   _root.Info_Setting_Mc.btn_default_bottom_mc.onRelease = fc_btn_InSetD1IniReleaseHdlr;
   _root.Info_Setting_Mc.btn_default_bottom_mc.onReleaseOutside = fc_btn_InSetD1IniReleaseHdlr;
   _root.Info_Setting_Mc.btn_listup1_mc.onPress = fc_btn_InSetD1LupPressHdlr;
   _root.Info_Setting_Mc.btn_listup1_mc.onRelease = fc_btn_InSetD1LupReleaseHdlr;
   _root.Info_Setting_Mc.btn_listup1_mc.onReleaseOutside = fc_btn_InSetD1LupReleaseHdlr;
   _root.Info_Setting_Mc.btn_listdn1_mc.onPress = fc_btn_InSetD1LdnPressHdlr;
   _root.Info_Setting_Mc.btn_listdn1_mc.onRelease = fc_btn_InSetD1LdnReleaseHdlr;
   _root.Info_Setting_Mc.btn_listdn1_mc.onReleaseOutside = fc_btn_InSetD1LdnReleaseHdlr;
   _root.Info_Setting_Mc.btn_green_mc.onPress = fc_btn_InSetD1ColGrnPressHdlr;
   _root.Info_Setting_Mc.btn_green_mc.onRelease = fc_btn_InSetD1ColGrnReleaseHdlr;
   _root.Info_Setting_Mc.btn_green_mc.onReleaseOutside = fc_btn_InSetD1ColGrnReleaseHdlr;
   _root.Info_Setting_Mc.btn_amber_mc.onPress = fc_btn_InSetD1ColAmbPressHdlr;
   _root.Info_Setting_Mc.btn_amber_mc.onRelease = fc_btn_InSetD1ColAmbReleaseHdlr;
   _root.Info_Setting_Mc.btn_amber_mc.onReleaseOutside = fc_btn_InSetD1ColAmbReleaseHdlr;
   _root.Info_Setting_Mc.btn_blue_mc.onPress = fc_btn_InSetD1ColBluPressHdlr;
   _root.Info_Setting_Mc.btn_blue_mc.onRelease = fc_btn_InSetD1ColBluReleaseHdlr;
   _root.Info_Setting_Mc.btn_blue_mc.onReleaseOutside = fc_btn_InSetD1ColBluReleaseHdlr;
   _root.Info_Setting_Mc.btn_balck_mc.onPress = fc_btn_InSetD1ColBlkPressHdlr;
   _root.Info_Setting_Mc.btn_balck_mc.onRelease = fc_btn_InSetD1ColBlkReleaseHdlr;
   _root.Info_Setting_Mc.btn_balck_mc.onReleaseOutside = fc_btn_InSetD1ColBlkReleaseHdlr;
   _root.Info_Setting_Mc.btn_default_mc.onPress = fc_btn_InSetD1OpnDftPressHdlr;
   _root.Info_Setting_Mc.btn_default_mc.onRelease = fc_btn_InSetD1OpnDftReleaseHdlr;
   _root.Info_Setting_Mc.btn_default_mc.onReleaseOutside = fc_btn_InSetD1OpnDftReleaseHdlr;
   _root.Info_Setting_Mc.btn_customized_mc.onPress = fc_btn_InSetD1OpnCstPressHdlr;
   _root.Info_Setting_Mc.btn_customized_mc.onRelease = fc_btn_InSetD1OpnCstReleaseHdlr;
   _root.Info_Setting_Mc.btn_customized_mc.onReleaseOutside = fc_btn_InSetD1OpnCstReleaseHdlr;
   _root.Info_Setting_Mc.btn_headlight_mc.onPress = fc_btn_InSetD1DnHedPressHdlr;
   _root.Info_Setting_Mc.btn_headlight_mc.onRelease = fc_btn_InSetD1DnHedReleaseHdlr;
   _root.Info_Setting_Mc.btn_headlight_mc.onReleaseOutside = fc_btn_InSetD1DnHedReleaseHdlr;
   _root.Info_Setting_Mc.btn_none_mc.onPress = fc_btn_InSetD1DnNonPressHdlr;
   _root.Info_Setting_Mc.btn_none_mc.onRelease = fc_btn_InSetD1DnNonReleaseHdlr;
   _root.Info_Setting_Mc.btn_none_mc.onReleaseOutside = fc_btn_InSetD1DnNonReleaseHdlr;
   _root.Info_Setting_Mc.btn_set_middle_mc.onPress = fc_btn_InSetD1DnSetPressHdlr;
   _root.Info_Setting_Mc.btn_set_middle_mc.onRelease = fc_btn_InSetD1DnSetReleaseHdlr;
   _root.Info_Setting_Mc.btn_set_middle_mc.onReleaseOutside = fc_btn_InSetD1DnSetReleaseHdlr;
   _root.Info_Setting_Mc.btn_set_day_mc.onPress = fc_btn_InSetD1DnDayPressHdlr;
   _root.Info_Setting_Mc.btn_set_day_mc.onRelease = fc_btn_InSetD1DnDayReleaseHdlr;
   _root.Info_Setting_Mc.btn_set_day_mc.onReleaseOutside = fc_btn_InSetD1DnDayReleaseHdlr;
   _root.Info_Setting_Mc.btn_set_night_mc.onPress = fc_btn_InSetD1DnNgtPressHdlr;
   _root.Info_Setting_Mc.btn_set_night_mc.onRelease = fc_btn_InSetD1DnNgtReleaseHdlr;
   _root.Info_Setting_Mc.btn_set_night_mc.onReleaseOutside = fc_btn_InSetD1DnNgtReleaseHdlr;
   _root.Info_Setting_Mc.btn_voice_mc.onPress = fc_btn_InSetD1VrcPressHdlr;
   _root.Info_Setting_Mc.btn_voice_mc.onRelease = fc_btn_InSetD1VrcReleaseHdlr;
   _root.Info_Setting_Mc.btn_voice_mc.onReleaseOutside = fc_btn_InSetD1VrcReleaseHdlr;
   _root.Info_Setting_Mc.ind_listbase_mc.onPress = fc_btn_InSetD1SbrPressHdlr;
   _root.Info_Setting_Mc.ScrollBar_Mc.onPress = fc_btn_NonPressHdlr;
   _root.Info_Setting_Mc.non_mc.onPress = fc_btn_NonPressHdlr;
}
function fc_com_InSetD1DelHdlr()
{
   _root.tsw_inp = null;
   delete _root.Info_Setting_Mc.btn_back_mc.onPress;
   delete _root.Info_Setting_Mc.btn_back_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_back_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_deletepersondata_mc.onPress;
   delete _root.Info_Setting_Mc.btn_deletepersondata_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_deletepersondata_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_default_bottom_mc.onPress;
   delete _root.Info_Setting_Mc.btn_default_bottom_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_default_bottom_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_listup1_mc.onPress;
   delete _root.Info_Setting_Mc.btn_listup1_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_listup1_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_listdn1_mc.onPress;
   delete _root.Info_Setting_Mc.btn_listdn1_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_listdn1_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_green_mc.onPress;
   delete _root.Info_Setting_Mc.btn_green_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_green_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_amber_mc.onPress;
   delete _root.Info_Setting_Mc.btn_amber_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_amber_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_blue_mc.onPress;
   delete _root.Info_Setting_Mc.btn_blue_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_blue_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_balck_mc.onPress;
   delete _root.Info_Setting_Mc.btn_balck_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_balck_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_default_mc.onPress;
   delete _root.Info_Setting_Mc.btn_default_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_default_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_customized_mc.onPress;
   delete _root.Info_Setting_Mc.btn_customized_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_customized_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_headlight_mc.onPress;
   delete _root.Info_Setting_Mc.btn_headlight_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_headlight_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_time_mc.onPress;
   delete _root.Info_Setting_Mc.btn_time_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_time_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_none_mc.onPress;
   delete _root.Info_Setting_Mc.btn_none_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_none_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_set_middle_mc.onPress;
   delete _root.Info_Setting_Mc.btn_set_middle_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_set_middle_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_set_day_mc.onPress;
   delete _root.Info_Setting_Mc.btn_set_day_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_set_day_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_set_night_mc.onPress;
   delete _root.Info_Setting_Mc.btn_set_night_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_set_night_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_voice_mc.onPress;
   delete _root.Info_Setting_Mc.btn_voice_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_voice_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.ind_listbase_mc.onPress;
   delete _root.Info_Setting_Mc.non_mc.onPress;
}
function fc_com_InSetD1UpdSts()
{
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_back_mc,Number(bf_sts_InSetD1.STUP_INSETD1_BTN_BACK));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_deletepersondata_mc,Number(bf_sts_InSetD1.STUP_INSETD1_BTN_DEL));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_default_bottom_mc,Number(bf_sts_InSetD1.STUP_INSETD1_BTN_SETINI));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_listup1_mc,Number(bf_sts_InSetD1.STUP_INSETD1_BTN_LUP));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_listdn1_mc,Number(bf_sts_InSetD1.STUP_INSETD1_BTN_LDN));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_green_mc,Number(bf_sts_InSetD1.STUP_INSETD1_BTN_GREEN));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_amber_mc,Number(bf_sts_InSetD1.STUP_INSETD1_BTN_AMBER));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_blue_mc,Number(bf_sts_InSetD1.STUP_INSETD1_BTN_BLUE));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_balck_mc,Number(bf_sts_InSetD1.STUP_INSETD1_BTN_BLACK));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_default_mc,Number(bf_sts_InSetD1.STUP_INSETD1_BTN_OPNDT));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_customized_mc,Number(bf_sts_InSetD1.STUP_INSETD1_BTN_OPNCM));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_headlight_mc,Number(bf_sts_InSetD1.STUP_INSETD1_BTN_DNHED));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_none_mc,Number(bf_sts_InSetD1.STUP_INSETD1_BTN_DNNON));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_set_middle_mc,Number(bf_sts_InSetD1.STUP_INSETD1_BTN_DNSET));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_set_day_mc,Number(bf_sts_InSetD1.STUP_INSETD1_BTN_DNDAY));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_set_night_mc,Number(bf_sts_InSetD1.STUP_INSETD1_BTN_DNNGT));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_voice_mc,Number(bf_sts_InSetD1.STUP_INSETD1_BTN_VRC));
   _root.inset2_btn_dnday = fc_com_SkinClrBtnUpd(_root.inset2_btn_dnday,_root.Info_Setting_Mc.SkinChg_setd_day_mc,Number(bf_sts_InSetD1.STUP_INSETD1_BTN_DNDAY));
   _root.inset2_btn_dnngt = fc_com_SkinClrBtnUpd(_root.inset2_btn_dnngt,_root.Info_Setting_Mc.SkinChg_setd_night_mc,Number(bf_sts_InSetD1.STUP_INSETD1_BTN_DNNGT));
   _root.Info_Setting_Mc.btn_deletepersondata_mc.btn_text.text = bf_sts_InSetD1.STUP_INSETD1_STR_BTNDEL;
   _root.Info_Setting_Mc.btn_default_bottom_mc.btn_text.text = bf_sts_InSetD1.STUP_INSETD1_STR_BTNSETINI;
   _root.Info_Setting_Mc.btn_default_mc.btn_text.text = bf_sts_InSetD1.STUP_INSETD1_STR_BTNOPNDT;
   _root.Info_Setting_Mc.btn_customized_mc.btn_text.text = bf_sts_InSetD1.STUP_INSETD1_STR_BTNOPNCM;
   _root.Info_Setting_Mc.btn_headlight_mc.btn_text.text = bf_sts_InSetD1.STUP_INSETD1_STR_BTNDNHED;
   _root.Info_Setting_Mc.btn_none_mc.btn_text.text = bf_sts_InSetD1.STUP_INSETD1_STR_BTNDNNON;
   _root.Info_Setting_Mc.btn_set_day_mc.btn_text.text = bf_sts_InSetD1.STUP_INSETD1_STR_BTNDNDAY;
   _root.Info_Setting_Mc.btn_set_night_mc.btn_text.text = bf_sts_InSetD1.STUP_INSETD1_STR_BTNDNNGT;
   _root.Info_Setting_Mc.btn_voice_mc.btn_text.text = bf_sts_InSetD1.STUP_INSETD1_STR_BTNVRC;
   _root.Info_Setting_Mc.Setting_Text.text = bf_sts_InSetD1.STUP_INSETD1_STR_TTLBAS;
   _root.Info_Setting_Mc.SkinPattern_Text.text = bf_sts_InSetD1.STUP_INSETD1_STR_DSPCOL;
   _root.Info_Setting_Mc.StartUp_Text.text = bf_sts_InSetD1.STUP_INSETD1_STR_DSPOPN;
   _root.Info_Setting_Mc.LinkToDayNight_Text.text = bf_sts_InSetD1.STUP_INSETD1_STR_DSPDN1;
   _root.Info_Setting_Mc.LinkToDayNight_1_Text.text = bf_sts_InSetD1.STUP_INSETD1_STR_DSPDN2;
   _root.Info_Setting_Mc.LinkToDayNight_2_Text.text = bf_sts_InSetD1.STUP_INSETD1_STR_DSPDN3;
   _root.Info_Setting_Mc.Volumesetting_Text.text = bf_sts_InSetD1.STUP_INSETD1_STR_DSPVRC1;
   _root.Info_Setting_Mc.Volumesetting_1_Text.text = bf_sts_InSetD1.STUP_INSETD1_STR_DSPVRC2;
   _root.Info_Setting_Mc.Volumesetting_2_Text.text = bf_sts_InSetD1.STUP_INSETD1_STR_DSPVRC3;
}
function fc_com_InSetD2SetHdlr()
{
   _root.Info_Setting_Mc.btn_back_mc.onPress = fc_btn_InSetD2BckPressHdlr;
   _root.Info_Setting_Mc.btn_back_mc.onRelease = fc_btn_InSetD2BckReleaseHdlr;
   _root.Info_Setting_Mc.btn_back_mc.onReleaseOutside = fc_btn_InSetD2BckReleaseHdlr;
   _root.Info_Setting_Mc.btn_deletepersondata_mc.onPress = fc_btn_InSetD2DelPressHdlr;
   _root.Info_Setting_Mc.btn_deletepersondata_mc.onRelease = fc_btn_InSetD2DelReleaseHdlr;
   _root.Info_Setting_Mc.btn_deletepersondata_mc.onReleaseOutside = fc_btn_InSetD2DelReleaseHdlr;
   _root.Info_Setting_Mc.btn_default_bottom_mc.onPress = fc_btn_InSetD2IniPressHdlr;
   _root.Info_Setting_Mc.btn_default_bottom_mc.onRelease = fc_btn_InSetD2IniReleaseHdlr;
   _root.Info_Setting_Mc.btn_default_bottom_mc.onReleaseOutside = fc_btn_InSetD2IniReleaseHdlr;
   _root.Info_Setting_Mc.btn_listup_mc.onPress = fc_btn_InSetD2LupPressHdlr;
   _root.Info_Setting_Mc.btn_listup_mc.onRelease = fc_btn_InSetD2LupReleaseHdlr;
   _root.Info_Setting_Mc.btn_listup_mc.onReleaseOutside = fc_btn_InSetD2LupReleaseHdlr;
   _root.Info_Setting_Mc.btn_listdn_mc.onPress = fc_btn_InSetD2LdnPressHdlr;
   _root.Info_Setting_Mc.btn_listdn_mc.onRelease = fc_btn_InSetD2LdnReleaseHdlr;
   _root.Info_Setting_Mc.btn_listdn_mc.onReleaseOutside = fc_btn_InSetD2LdnReleaseHdlr;
   _root.Info_Setting_Mc.btn_guidetoneon_mc.onPress = fc_btn_InSetD2OpeOnPressHdlr;
   _root.Info_Setting_Mc.btn_guidetoneon_mc.onRelease = fc_btn_InSetD2OpeOnReleaseHdlr;
   _root.Info_Setting_Mc.btn_guidetoneon_mc.onReleaseOutside = fc_btn_InSetD2OpeOnReleaseHdlr;
   _root.Info_Setting_Mc.btn_guidetoneoff_mc.onPress = fc_btn_InSetD2OpeOffPressHdlr;
   _root.Info_Setting_Mc.btn_guidetoneoff_mc.onRelease = fc_btn_InSetD2OpeOffReleasesHdlr;
   _root.Info_Setting_Mc.btn_guidetoneoff_mc.onReleaseOutside = fc_btn_InSetD2OpeOffReleasesHdlr;
   _root.Info_Setting_Mc.ind_listbase_mc.onPress = fc_btn_InSetD2SbrPressHdlr;
   _root.Info_Setting_Mc.ScrollBar_Mc.onPress = fc_btn_NonPressHdlr;
   _root.Info_Setting_Mc.non_mc.onPress = fc_btn_NonPressHdlr;
}
function fc_com_InSetD2DelHdlr()
{
   _root.tsw_inp = null;
   delete _root.Info_Setting_Mc.btn_back_mc.onPress;
   delete _root.Info_Setting_Mc.btn_back_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_back_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_deletepersondata_mc.onPress;
   delete _root.Info_Setting_Mc.btn_deletepersondata_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_deletepersondata_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_default_bottom_mc.onPress;
   delete _root.Info_Setting_Mc.btn_default_bottom_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_default_bottom_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_listup_mc.onPress;
   delete _root.Info_Setting_Mc.btn_listup_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_listup_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_listdn_mc.onPress;
   delete _root.Info_Setting_Mc.btn_listdn_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_listdn_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_guidetoneon_mc.onPress;
   delete _root.Info_Setting_Mc.btn_guidetoneon_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_guidetoneon_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.btn_guidetoneoff_mc.onPress;
   delete _root.Info_Setting_Mc.btn_guidetoneoff_mc.onRelease;
   delete _root.Info_Setting_Mc.btn_guidetoneoff_mc.onReleaseOutside;
   delete _root.Info_Setting_Mc.ind_listbase_mc.onPress;
   delete _root.Info_Setting_Mc.non_mc.onPress;
}
function fc_com_InSetD2UpdSts()
{
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_back_mc,Number(bf_sts_InSetD2.STUP_INSETD2_BTN_BACK));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_deletepersondata_mc,Number(bf_sts_InSetD2.STUP_INSETD2_BTN_DEL));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_default_bottom_mc,Number(bf_sts_InSetD2.STUP_INSETD2_BTN_SETINI));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_listup_mc,Number(bf_sts_InSetD2.STUP_INSETD2_BTN_LUP));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_listdn_mc,Number(bf_sts_InSetD2.STUP_INSETD2_BTN_LDN));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_guidetoneon_mc,Number(bf_sts_InSetD2.STUP_INSETD2_BTN_OPEON));
   fc_com_SetBtn(_root.Info_Setting_Mc.btn_guidetoneoff_mc,Number(bf_sts_InSetD2.STUP_INSETD2_BTN_OPEOFF));
   _root.Info_Setting_Mc.btn_deletepersondata_mc.btn_text.text = bf_sts_InSetD2.STUP_INSETD2_STR_BTNDEL;
   _root.Info_Setting_Mc.btn_default_bottom_mc.btn_text.text = bf_sts_InSetD2.STUP_INSETD2_STR_BTNSETINI;
   _root.Info_Setting_Mc.btn_guidetoneon_mc.btn_text.text = bf_sts_InSetD2.STUP_INSETD2_STR_BTNOPEON;
   _root.Info_Setting_Mc.btn_guidetoneoff_mc.btn_text.text = bf_sts_InSetD2.STUP_INSETD2_STR_BTNOPEOFF;
   _root.Info_Setting_Mc.Setting_Text.text = bf_sts_InSetD2.STUP_INSETD2_STR_TTLBAS;
   _root.Info_Setting_Mc.GuideToneOnOff_Text.text = bf_sts_InSetD2.STUP_INSETD2_STR_DSPOPE;
}
_root.Info_All_Mc._x = 0;
_root.Av_Mult_Mc._x = 0;
_root.Av_Mult_Mc.time_mc._y = N_TIME_NON;
_root.Info_All_Mc._x = 0;
_root.Av_Mult_Mc._x = 0;
_root.Info_All_Mc._x = 0;
_root.Av_Mult_Mc._x = 0;
_root.Info_All_Mc._x = 0;
_root.Av_Mult_Mc._x = 0;
_root.Info_All_Mc._x = 0;
_root.Av_Mult_Mc._x = 0;
_root.Info_All_Mc._x = 0;
_root.Av_Mult_Mc._x = 0;
_root.Info_All_Mc._x = 0;
_root.Av_Mult_Mc._x = 0;
_root.Info_All_Mc._x = 0;
_root.Av_Mult_Mc._x = 0;
_root.Info_Setting_Mc._x = 0;
_root.Av_Mult_Mc._x = 0;
_root.Info_All_Mc._x = 0;
_root.Av_Mult_Mc._x = 0;
_root.Info_All_Mc._x = 0;
_root.Av_Mult_Mc._x = 0;
_root.Info_All_Mc._x = 0;
_root.Av_Mult_Mc._x = 0;
_root.Info_All_Mc._x = 0;
_root.Av_Mult_Mc._x = 0;
_root.Info_All_Mc._x = 0;
_root.Av_Mult_Mc._x = 0;
_root.Info_All_Mc._x = 0;
_root.Av_Mult_Mc._x = 0;
_root.Info_All_Mc._x = 0;
_root.Av_Mult_Mc._x = 0;
_root.Info_All_Mc._x = 0;
_root.Av_Mult_Mc._x = 0;
_root.Info_All_Mc._x = 0;
_root.Av_Mult_Mc._x = 0;
_root.Info_All_Mc._x = 0;
_root.Av_Mult_Mc._x = 0;
_root.Info_All_Mc._x = 0;
_root.Av_Mult_Mc._x = 0;
_root.Info_All_Mc._x = 0;
_root.Av_Mult_Mc._x = 0;
_root.Info_All_Mc._x = 0;
_root.Av_Mult_Mc._x = 0;
_root.Info_All_Mc._x = 0;
_root.Av_Mult_Mc._x = 0;
_root.Info_All_Mc._x = 0;
_root.Av_Mult_Mc._x = 0;
_root.Info_All_Mc._x = 0;
_root.Av_Mult_Mc._x = 0;
