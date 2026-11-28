function fc_com_AmSetSetHdlr()
{
   _root.Am_Setting_Mc.btn_close_mc.onPress = fc_btn_AmSetClsPressHdlr;
   _root.Am_Setting_Mc.btn_close_mc.onRelease = fc_btn_AmSetClsReleaseHdlr;
   _root.Am_Setting_Mc.btn_close_mc.onReleaseOutside = fc_btn_AmSetClsReleaseHdlr;
   _root.Am_Setting_Mc.btn_close_mc.tdn = OFF;
   _root.Am_Setting_Mc.btn_back_mc.onPress = fc_btn_AmSetBakPressHdlr;
   _root.Am_Setting_Mc.btn_back_mc.onRelease = fc_btn_AmSetBakReleaseHdlr;
   _root.Am_Setting_Mc.btn_back_mc.onReleaseOutside = fc_btn_AmSetBakReleaseHdlr;
   _root.Am_Setting_Mc.btn_back_mc.tdn = OFF;
   _root.Am_Setting_Mc.btn_autoP_mc.onPress = fc_btn_AmSetAutpPressHdlr;
   _root.Am_Setting_Mc.btn_autoP_mc.onRelease = fc_btn_AmSetAutpReleaseHdlr;
   _root.Am_Setting_Mc.btn_autoP_mc.onReleaseOutside = fc_btn_AmSetAutpReleaseHdlr;
   _root.Am_Setting_Mc.btn_autoP_mc.tdn = OFF;
   _root.Am_Setting_Mc.btn_radioId_mc.onPress = fc_btn_AmSetRidPressHdlr;
   _root.Am_Setting_Mc.btn_radioId_mc.onRelease = fc_btn_AmSetRidReleaseHdlr;
   _root.Am_Setting_Mc.btn_radioId_mc.onReleaseOutside = fc_btn_AmSetRidReleaseHdlr;
   _root.Am_Setting_Mc.btn_radioId_mc.tdn = OFF;
   _root.Am_Setting_Mc.btn_ALL_mc.onPress = fc_btn_AmSetAllPressHdlr;
   _root.Am_Setting_Mc.btn_ALL_mc.onRelease = fc_btn_AmSetAllReleaseHdlr;
   _root.Am_Setting_Mc.btn_ALL_mc.onReleaseOutside = fc_btn_AmSetAllReleaseHdlr;
   _root.Am_Setting_Mc.btn_ALL_mc.tdn = OFF;
   _root.Am_Setting_Mc.btn_HD_mc.onPress = fc_btn_AmSetHdPressHdlr;
   _root.Am_Setting_Mc.btn_HD_mc.onRelease = fc_btn_AmSetHdReleaseHdlr;
   _root.Am_Setting_Mc.btn_HD_mc.onReleaseOutside = fc_btn_AmSetHdReleaseHdlr;
   _root.Am_Setting_Mc.btn_HD_mc.tdn = OFF;
   _root.Am_Setting_Mc.btn_ANALOG_mc.onPress = fc_btn_AmSetAnaPressHdlr;
   _root.Am_Setting_Mc.btn_ANALOG_mc.onRelease = fc_btn_AmSetAnaReleaseHdlr;
   _root.Am_Setting_Mc.btn_ANALOG_mc.onReleaseOutside = fc_btn_AmSetAnaReleaseHdlr;
   _root.Am_Setting_Mc.btn_ANALOG_mc.tdn = OFF;
   _root.Am_Setting_Mc.non_mc.onPress = fc_btn_NonPressHdlr;
}
function fc_com_AmDelSetHdlr()
{
   _root.tsw_inp = null;
   delete _root.Am_Setting_Mc.btn_close_mc.onPress;
   delete _root.Am_Setting_Mc.btn_close_mc.onRelease;
   delete _root.Am_Setting_Mc.btn_close_mc.onReleaseOutside;
   delete _root.Am_Setting_Mc.btn_back_mc.onPress;
   delete _root.Am_Setting_Mc.btn_back_mc.onRelease;
   delete _root.Am_Setting_Mc.btn_back_mc.onReleaseOutside;
   delete _root.Am_Setting_Mc.btn_autoP_mc.onPress;
   delete _root.Am_Setting_Mc.btn_autoP_mc.onRelease;
   delete _root.Am_Setting_Mc.btn_autoP_mc.onReleaseOutside;
   delete _root.Am_Setting_Mc.btn_radioId_mc.onPress;
   delete _root.Am_Setting_Mc.btn_radioId_mc.onRelease;
   delete _root.Am_Setting_Mc.btn_radioId_mc.onReleaseOutside;
   delete _root.Am_Setting_Mc.btn_ALL_mc.onPress;
   delete _root.Am_Setting_Mc.btn_ALL_mc.onRelease;
   delete _root.Am_Setting_Mc.btn_ALL_mc.onReleaseOutside;
   delete _root.Am_Setting_Mc.btn_HD_mc.onPress;
   delete _root.Am_Setting_Mc.btn_HD_mc.onRelease;
   delete _root.Am_Setting_Mc.btn_HD_mc.onReleaseOutside;
   delete _root.Am_Setting_Mc.btn_ANALOG_mc.onPress;
   delete _root.Am_Setting_Mc.btn_ANALOG_mc.onRelease;
   delete _root.Am_Setting_Mc.btn_ANALOG_mc.onReleaseOutside;
   delete _root.Am_Setting_Mc.non_mc.onPress;
}
function fc_com_AmSetUpdSts()
{
   fc_com_SetBtn(_root.Am_Setting_Mc.btn_close_mc,Number(bf_sts_AmSet.STUP_AMSET_BTN_CLOSE));
   fc_com_SetBtn(_root.Am_Setting_Mc.btn_back_mc,Number(bf_sts_AmSet.STUP_AMSET_BTN_BACK));
   fc_com_SetBtn(_root.Am_Setting_Mc.btn_autoP_mc,Number(bf_sts_AmSet.STUP_AMSET_BTN_AUTOP));
   fc_com_SetBtn(_root.Am_Setting_Mc.btn_radioId_mc,Number(bf_sts_AmSet.STUP_AMSET_BTN_RDOID));
   if(Number(bf_sts_AmSet.STUP_AMSET_BTN_RDOID) == DRW_BTNATR_NONE)
   {
      _root.Am_Setting_Mc.SkinChg_radioId_mc.gotoAndStop(1);
   }
   else
   {
      _root.Am_Setting_Mc.SkinChg_radioId_mc.gotoAndStop(2);
   }
   fc_com_SetBtn(_root.Am_Setting_Mc.btn_ALL_mc,Number(bf_sts_AmSet.STUP_AMSET_BTN_ALL));
   fc_com_SetBtn(_root.Am_Setting_Mc.btn_HD_mc,Number(bf_sts_AmSet.STUP_AMSET_BTN_HD));
   fc_com_SetBtn(_root.Am_Setting_Mc.btn_ANALOG_mc,Number(bf_sts_AmSet.STUP_AMSET_BTN_ANG));
   if(Number(bf_sts_AmSet.STUP_AMSET_BTN_ALL) == DRW_BTNATR_NONE)
   {
      _root.Am_Setting_Mc.SkinChg_ALL_mc.gotoAndStop(1);
      _root.Am_Setting_Mc.Pat_Base152x26_Mc.gotoAndStop(1);
   }
   else
   {
      _root.Am_Setting_Mc.SkinChg_ALL_mc.gotoAndStop(2);
      _root.Am_Setting_Mc.Pat_Base152x26_Mc.gotoAndStop(2);
   }
   if(Number(bf_sts_AmSet.STUP_AMSET_BTN_HD) == DRW_BTNATR_NONE)
   {
      _root.Am_Setting_Mc.SkinChg_HD_mc.gotoAndStop(1);
   }
   else
   {
      _root.Am_Setting_Mc.SkinChg_HD_mc.gotoAndStop(2);
   }
   if(Number(bf_sts_AmSet.STUP_AMSET_BTN_ANG) == DRW_BTNATR_NONE)
   {
      _root.Am_Setting_Mc.SkinChg_ANALOG_mc.gotoAndStop(1);
   }
   else
   {
      _root.Am_Setting_Mc.SkinChg_ANALOG_mc.gotoAndStop(2);
   }
   _root.Am_Setting_Mc.radioId_num.text = bf_sts_AmSet.STUP_AMSET_STS_RDOID;
   _root.Am_Setting_Mc.btn_autoP_mc.btn_text.text = bf_sts_AmSet.STUP_AMSET_STR_BTNAUTOP;
   _root.Am_Setting_Mc.btn_radioId_mc.btn_text.text = bf_sts_AmSet.STUP_AMSET_STR_BTNRDOID;
   _root.Am_Setting_Mc.btn_ALL_mc.btn_text.text = bf_sts_AmSet.STUP_AMSET_STR_BTNALL;
   _root.Am_Setting_Mc.btn_HD_mc.btn_text.text = bf_sts_AmSet.STUP_AMSET_STR_BTNHD;
   _root.Am_Setting_Mc.btn_ANALOG_mc.btn_text.text = bf_sts_AmSet.STUP_AMSET_STR_BTNANG;
   _root.Am_Setting_Mc.title_text.text = bf_sts_AmSet.STUP_AMSET_STR_TTLBAS;
   _root.Am_Setting_Mc.title2_text.text = bf_sts_AmSet.STUP_AMSET_STR_TTLRID;
   _root.Am_Setting_Mc.item_text.text = bf_sts_AmSet.STUP_AMSET_STR_DSPSET1;
   _root.Am_Setting_Mc.item_1_text.text = bf_sts_AmSet.STUP_AMSET_STR_DSPSET2;
   _root.Am_Setting_Mc.item_2_text.text = bf_sts_AmSet.STUP_AMSET_STR_DSPSET3;
   _root.Am_Setting_Mc.radioId_text.text = bf_sts_AmSet.STUP_AMSET_STR_DSPRID;
}
_root.Av_Mult_Mc.time_mc._y = N_TIME_POS_Y;
_root.Am_Setting_Mc._x = 0;
_root.Av_Mult_Mc._x = 0;
_root.Am_All_Mc._x = 0;
