function fc_com_FmSetSetHdlr()
{
   _root.Fm_Setting_Mc.btn_close_mc.onPress = fc_btn_FmSetClsPressHdlr;
   _root.Fm_Setting_Mc.btn_close_mc.onRelease = fc_btn_FmSetClsReleaseHdlr;
   _root.Fm_Setting_Mc.btn_close_mc.onReleaseOutside = fc_btn_FmSetClsReleaseHdlr;
   _root.Fm_Setting_Mc.btn_close_mc.tdn = OFF;
   _root.Fm_Setting_Mc.btn_back_mc.onPress = fc_btn_FmSetBakPressHdlr;
   _root.Fm_Setting_Mc.btn_back_mc.onRelease = fc_btn_FmSetBakReleaseHdlr;
   _root.Fm_Setting_Mc.btn_back_mc.onReleaseOutside = fc_btn_FmSetBakReleaseHdlr;
   _root.Fm_Setting_Mc.btn_back_mc.tdn = OFF;
   _root.Fm_Setting_Mc.btn_autoP_mc.onPress = fc_btn_FmSetAutpPressHdlr;
   _root.Fm_Setting_Mc.btn_autoP_mc.onRelease = fc_btn_FmSetAutpReleaseHdlr;
   _root.Fm_Setting_Mc.btn_autoP_mc.onReleaseOutside = fc_btn_FmSetAutpReleaseHdlr;
   _root.Fm_Setting_Mc.btn_autoP_mc.tdn = OFF;
   _root.Fm_Setting_Mc.btn_radioId_mc.onPress = fc_btn_FmSetRidPressHdlr;
   _root.Fm_Setting_Mc.btn_radioId_mc.onRelease = fc_btn_FmSetRidReleaseHdlr;
   _root.Fm_Setting_Mc.btn_radioId_mc.onReleaseOutside = fc_btn_FmSetRidReleaseHdlr;
   _root.Fm_Setting_Mc.btn_radioId_mc.tdn = OFF;
   _root.Fm_Setting_Mc.btn_ALL_mc.onPress = fc_btn_FmSetAllPressHdlr;
   _root.Fm_Setting_Mc.btn_ALL_mc.onRelease = fc_btn_FmSetAllReleaseHdlr;
   _root.Fm_Setting_Mc.btn_ALL_mc.onReleaseOutside = fc_btn_FmSetAllReleaseHdlr;
   _root.Fm_Setting_Mc.btn_ALL_mc.tdn = OFF;
   _root.Fm_Setting_Mc.btn_HD_mc.onPress = fc_btn_FmSetHdPressHdlr;
   _root.Fm_Setting_Mc.btn_HD_mc.onRelease = fc_btn_FmSetHdReleaseHdlr;
   _root.Fm_Setting_Mc.btn_HD_mc.onReleaseOutside = fc_btn_FmSetHdReleaseHdlr;
   _root.Fm_Setting_Mc.btn_HD_mc.tdn = OFF;
   _root.Fm_Setting_Mc.btn_ANALOG_mc.onPress = fc_btn_FmSetAnaPressHdlr;
   _root.Fm_Setting_Mc.btn_ANALOG_mc.onRelease = fc_btn_FmSetAnaReleaseHdlr;
   _root.Fm_Setting_Mc.btn_ANALOG_mc.onReleaseOutside = fc_btn_FmSetAnaReleaseHdlr;
   _root.Fm_Setting_Mc.btn_ANALOG_mc.tdn = OFF;
   _root.Fm_Setting_Mc.non_mc.onPress = fc_btn_NonPressHdlr;
}
function fc_com_FmDelSetHdlr()
{
   delete _root.Fm_Setting_Mc.btn_close_mc.onPress;
   delete _root.Fm_Setting_Mc.btn_close_mc.onRelease;
   delete _root.Fm_Setting_Mc.btn_close_mc.onReleaseOutside;
   delete _root.Fm_Setting_Mc.btn_back_mc.onPress;
   delete _root.Fm_Setting_Mc.btn_back_mc.onRelease;
   delete _root.Fm_Setting_Mc.btn_back_mc.onReleaseOutside;
   delete _root.Fm_Setting_Mc.btn_autoP_mc.onPress;
   delete _root.Fm_Setting_Mc.btn_autoP_mc.onRelease;
   delete _root.Fm_Setting_Mc.btn_autoP_mc.onReleaseOutside;
   delete _root.Fm_Setting_Mc.btn_radioId_mc.onPress;
   delete _root.Fm_Setting_Mc.btn_radioId_mc.onRelease;
   delete _root.Fm_Setting_Mc.btn_radioId_mc.onReleaseOutside;
   delete _root.Fm_Setting_Mc.btn_ALL_mc.onPress;
   delete _root.Fm_Setting_Mc.btn_ALL_mc.onRelease;
   delete _root.Fm_Setting_Mc.btn_ALL_mc.onReleaseOutside;
   delete _root.Fm_Setting_Mc.btn_HD_mc.onPress;
   delete _root.Fm_Setting_Mc.btn_HD_mc.onRelease;
   delete _root.Fm_Setting_Mc.btn_HD_mc.onReleaseOutside;
   delete _root.Fm_Setting_Mc.btn_ANALOG_mc.onPress;
   delete _root.Fm_Setting_Mc.btn_ANALOG_mc.onRelease;
   delete _root.Fm_Setting_Mc.btn_ANALOG_mc.onReleaseOutside;
   delete _root.Fm_Setting_Mc.non_mc.onPress;
}
function fc_com_FmSetUpdSts()
{
   fc_com_SetBtn(_root.Fm_Setting_Mc.btn_close_mc,Number(bf_sts_FmSet.STUP_FMSET_BTN_CLOSE));
   fc_com_SetBtn(_root.Fm_Setting_Mc.btn_back_mc,Number(bf_sts_FmSet.STUP_FMSET_BTN_BACK));
   fc_com_SetBtn(_root.Fm_Setting_Mc.btn_autoP_mc,Number(bf_sts_FmSet.STUP_FMSET_BTN_AUTOP));
   fc_com_SetBtn(_root.Fm_Setting_Mc.btn_radioId_mc,Number(bf_sts_FmSet.STUP_FMSET_BTN_RDOID));
   if(Number(bf_sts_FmSet.STUP_FMSET_BTN_RDOID) == DRW_BTNATR_NONE)
   {
      _root.Fm_Setting_Mc.SkinChg_radioId_mc.gotoAndStop(1);
   }
   else
   {
      _root.Fm_Setting_Mc.SkinChg_radioId_mc.gotoAndStop(2);
   }
   fc_com_SetBtn(_root.Fm_Setting_Mc.btn_ALL_mc,Number(bf_sts_FmSet.STUP_FMSET_BTN_ALL));
   fc_com_SetBtn(_root.Fm_Setting_Mc.btn_HD_mc,Number(bf_sts_FmSet.STUP_FMSET_BTN_HD));
   fc_com_SetBtn(_root.Fm_Setting_Mc.btn_ANALOG_mc,Number(bf_sts_FmSet.STUP_FMSET_BTN_ANG));
   _root.Fm_Setting_Mc.radioId_num.text = bf_sts_FmSet.STUP_FMSET_STS_RDOID;
   _root.Fm_Setting_Mc.btn_autoP_mc.btn_text.text = bf_sts_FmSet.STUP_FMSET_STR_BTNAUTOP;
   _root.Fm_Setting_Mc.btn_radioId_mc.btn_text.text = bf_sts_FmSet.STUP_FMSET_STR_BTNRDOID;
   _root.Fm_Setting_Mc.btn_ALL_mc.btn_text.text = bf_sts_FmSet.STUP_FMSET_STR_BTNALL;
   _root.Fm_Setting_Mc.btn_HD_mc.btn_text.text = bf_sts_FmSet.STUP_FMSET_STR_BTNHD;
   _root.Fm_Setting_Mc.btn_ANALOG_mc.btn_text.text = bf_sts_FmSet.STUP_FMSET_STR_BTNANG;
   _root.Fm_Setting_Mc.title_text.text = bf_sts_FmSet.STUP_FMSET_STR_TTLBAS;
   _root.Fm_Setting_Mc.title2_text.text = bf_sts_FmSet.STUP_FMSET_STR_TTLRID;
   _root.Fm_Setting_Mc.item_text.text = bf_sts_FmSet.STUP_FMSET_STR_DSPSET1;
   _root.Fm_Setting_Mc.item_1_text.text = bf_sts_FmSet.STUP_FMSET_STR_DSPSET2;
   _root.Fm_Setting_Mc.item_2_text.text = bf_sts_FmSet.STUP_FMSET_STR_DSPSET3;
   _root.Fm_Setting_Mc.radio_text.text = bf_sts_FmSet.STUP_FMSET_STR_DSPRID;
}
_root.Av_Mult_Mc.time_mc._y = N_TIME_POS_Y;
_root.Fm_Setting_Mc._x = 0;
_root.Av_Mult_Mc._x = 0;
_root.Fm_All_Mc._x = 0;
