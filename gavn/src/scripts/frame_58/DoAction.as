function fc_com_VtrSet1SetHdlr()
{
   _root.Vtr_Setting_Mc.btn_aspect_mc.onPress = fc_btn_VtrSetAspPressHdlr;
   _root.Vtr_Setting_Mc.btn_aspect_mc.onRelease = fc_btn_VtrSetAspReleaseHdlr;
   _root.Vtr_Setting_Mc.btn_aspect_mc.onReleaseOutside = fc_btn_VtrSetAspReleaseHdlr;
   _root.Vtr_Setting_Mc.btn_aspect_mc.tdn = OFF;
   _root.Vtr_Setting_Mc.btn_back_mc.onPress = fc_btn_VtrSetBckPressHdlr;
   _root.Vtr_Setting_Mc.btn_back_mc.onRelease = fc_btn_VtrSetBckReleaseHdlr;
   _root.Vtr_Setting_Mc.btn_back_mc.onReleaseOutside = fc_btn_VtrSetBckReleaseHdlr;
   _root.Vtr_Setting_Mc.non_mc.onPress = fc_btn_NonPressHdlr;
}
function fc_com_VtrSet1DelHdlr()
{
   _root.tsw_inp = null;
   delete _root.Vtr_Setting_Mc.btn_aspect_mc.onPress;
   delete _root.Vtr_Setting_Mc.btn_aspect_mc.onRelease;
   delete _root.Vtr_Setting_Mc.btn_aspect_mc.onReleaseOutside;
   delete _root.Vtr_Setting_Mc.btn_back_mc.onPress;
   delete _root.Vtr_Setting_Mc.btn_back_mc.onRelease;
   delete _root.Vtr_Setting_Mc.btn_back_mc.onReleaseOutside;
   delete _root.Vtr_Setting_Mc.non_mc.onPress;
}
function fc_com_VtrSet1UpdSts()
{
   fc_com_SetBtn(_root.Vtr_Setting_Mc.btn_aspect_mc,Number(bf_sts_VtrSet1.STUP_VTRSET1_BTN_ASPECT));
   fc_com_SetBtn(_root.Vtr_Setting_Mc.btn_back_mc,Number(bf_sts_VtrSet1.STUP_VTRSET1_BTN_BACK));
   _root.Vtr_Setting_Mc.btn_aspect_mc.btn_text.text = bf_sts_VtrSet1.STUP_VTRSET1_STR_BTNASPECT;
   _root.Vtr_Setting_Mc.setting_text.text = bf_sts_VtrSet1.STUP_VTRSET1_STR_TTLBAS;
}
function fc_com_VtrSet2SetHdlr()
{
   _root.Vtr_Setting_Mc.btn_normal_mc.onPress = fc_btn_VtrSetNmlPressHdlr;
   _root.Vtr_Setting_Mc.btn_normal_mc.onRelease = fc_btn_VtrSetNmlReleaseHdlr;
   _root.Vtr_Setting_Mc.btn_normal_mc.onReleaseOutside = fc_btn_VtrSetNmlReleaseHdlr;
   _root.Vtr_Setting_Mc.btn_normal_mc.tdn = OFF;
   _root.Vtr_Setting_Mc.btn_wide1_mc.onPress = fc_btn_VtrSetWid1PressHdlr;
   _root.Vtr_Setting_Mc.btn_wide1_mc.onRelease = fc_btn_VtrSetWid1ReleaseHdlr;
   _root.Vtr_Setting_Mc.btn_wide1_mc.onReleaseOutside = fc_btn_VtrSetWid1ReleaseHdlr;
   _root.Vtr_Setting_Mc.btn_wide1_mc.tdn = OFF;
   _root.Vtr_Setting_Mc.btn_wide2_mc.onPress = fc_btn_VtrSetWid2PressHdlr;
   _root.Vtr_Setting_Mc.btn_wide2_mc.onRelease = fc_btn_VtrSetWid2ReleaseHdlr;
   _root.Vtr_Setting_Mc.btn_wide2_mc.onReleaseOutside = fc_btn_VtrSetWid2ReleaseHdlr;
   _root.Vtr_Setting_Mc.btn_wide2_mc.tdn = OFF;
   _root.Vtr_Setting_Mc.btn_back_mc.onPress = fc_btn_VtrSetBckPressHdlr;
   _root.Vtr_Setting_Mc.btn_back_mc.onRelease = fc_btn_VtrSetBckReleaseHdlr;
   _root.Vtr_Setting_Mc.btn_back_mc.onReleaseOutside = fc_btn_VtrSetBckReleaseHdlr;
   _root.Vtr_Setting_Mc.btn_back_mc.tdn = OFF;
   _root.Vtr_Setting_Mc.non_mc.onPress = fc_btn_NonPressHdlr;
}
function fc_com_VtrSet2DelHdlr()
{
   _root.tsw_inp = null;
   delete _root.Vtr_Setting_Mc.btn_normal_mc.onPress;
   delete _root.Vtr_Setting_Mc.btn_normal_mc.onRelease;
   delete _root.Vtr_Setting_Mc.btn_normal_mc.onReleaseOutside;
   delete _root.Vtr_Setting_Mc.btn_wide1_mc.onPress;
   delete _root.Vtr_Setting_Mc.btn_wide1_mc.onRelease;
   delete _root.Vtr_Setting_Mc.btn_wide1_mc.onReleaseOutside;
   delete _root.Vtr_Setting_Mc.btn_wide2_mc.onPress;
   delete _root.Vtr_Setting_Mc.btn_wide2_mc.onRelease;
   delete _root.Vtr_Setting_Mc.btn_wide2_mc.onReleaseOutside;
   delete _root.Vtr_Setting_Mc.btn_back_mc.onPress;
   delete _root.Vtr_Setting_Mc.btn_back_mc.onRelease;
   delete _root.Vtr_Setting_Mc.btn_back_mc.onReleaseOutside;
   delete _root.Vtr_Setting_Mc.non_mc.onPress;
}
function fc_com_VtrSet2UpdSts()
{
   fc_com_SetBtn(_root.Vtr_Setting_Mc.btn_normal_mc,Number(bf_sts_VtrSet2.STUP_VTRSET2_BTN_NORMAL));
   fc_com_SetBtn(_root.Vtr_Setting_Mc.btn_wide1_mc,Number(bf_sts_VtrSet2.STUP_VTRSET2_BTN_WIDE1));
   fc_com_SetBtn(_root.Vtr_Setting_Mc.btn_wide2_mc,Number(bf_sts_VtrSet2.STUP_VTRSET2_BTN_WIDE2));
   fc_com_SetBtn(_root.Vtr_Setting_Mc.btn_back_mc,Number(bf_sts_VtrSet2.STUP_VTRSET2_BTN_BACK));
   _root.Vtr_Setting_Mc.btn_normal_mc.btn_text.text = bf_sts_VtrSet2.STUP_VTRSET2_STR_BTNNORMAL;
   _root.Vtr_Setting_Mc.btn_wide1_mc.btn_text.text = bf_sts_VtrSet2.STUP_VTRSET2_STR_BTNWIDE1;
   _root.Vtr_Setting_Mc.btn_wide2_mc.btn_text.text = bf_sts_VtrSet2.STUP_VTRSET2_STR_BTNWIDE2;
   _root.Vtr_Setting_Mc.setting_text.text = bf_sts_VtrSet2.STUP_VTRSET2_STR_TTLBAS;
}
_root.Av_Mult_Mc._x = 0;
_root.Vtr_Setting_Mc._x = 0;
_root.Vtr_All_Mc._x = 0;
_root.Av_Mult_Mc.time_mc._y = N_TIME_POS_Y;
_root.Vtr_Setting_Mc._x = 0;
_root.Av_Mult_Mc._x = 0;
_root.Vtr_All_Mc._x = 0;
_root.Av_Mult_Mc.time_mc._y = N_TIME_POS_Y;
