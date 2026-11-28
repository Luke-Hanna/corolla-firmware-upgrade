function fc_com_IpvSet1SetHdlr()
{
   _root.Ipv_Setting_Mc.btn_aspect_mc.onPress = fc_btn_IpvSetAspPressHdlr;
   _root.Ipv_Setting_Mc.btn_aspect_mc.onRelease = fc_btn_IpvSetAspReleaseHdlr;
   _root.Ipv_Setting_Mc.btn_aspect_mc.onReleaseOutside = fc_btn_IpvSetAspReleaseHdlr;
   _root.Ipv_Setting_Mc.btn_aspect_mc.tdn = OFF;
   _root.Ipv_Setting_Mc.btn_back_mc.onPress = fc_btn_IpvSetBckPressHdlr;
   _root.Ipv_Setting_Mc.btn_back_mc.onRelease = fc_btn_IpvSetBckReleaseHdlr;
   _root.Ipv_Setting_Mc.btn_back_mc.onReleaseOutside = fc_btn_IpvSetBckReleaseHdlr;
   _root.Ipv_Setting_Mc.non_mc.onPress = fc_btn_NonPressHdlr;
}
function fc_com_IpvSet1DelHdlr()
{
   _root.tsw_inp = null;
   delete _root.Ipv_Setting_Mc.btn_aspect_mc.onPress;
   delete _root.Ipv_Setting_Mc.btn_aspect_mc.onRelease;
   delete _root.Ipv_Setting_Mc.btn_aspect_mc.onReleaseOutside;
   delete _root.Ipv_Setting_Mc.btn_back_mc.onPress;
   delete _root.Ipv_Setting_Mc.btn_back_mc.onRelease;
   delete _root.Ipv_Setting_Mc.btn_back_mc.onReleaseOutside;
   delete _root.Ipv_Setting_Mc.non_mc.onPress;
}
function fc_com_IpvSet1UpdSts()
{
   fc_com_SetBtn(_root.Ipv_Setting_Mc.btn_aspect_mc,Number(bf_sts_IpvSet1.STUP_IPVSET1_BTN_ASPECT));
   fc_com_SetBtn(_root.Ipv_Setting_Mc.btn_back_mc,Number(bf_sts_IpvSet1.STUP_IPVSET1_BTN_BACK));
   _root.Ipv_Setting_Mc.btn_aspect_mc.btn_text.text = bf_sts_IpvSet1.STUP_IPVSET1_STR_BTNASPECT;
   _root.Ipv_Setting_Mc.setting_text.text = bf_sts_IpvSet1.STUP_IPVSET1_STR_TTLBAS;
}
function fc_com_IpvSet2SetHdlr()
{
   _root.Ipv_Setting_Mc.btn_normal_mc.onPress = fc_btn_IpvSetNmlPressHdlr;
   _root.Ipv_Setting_Mc.btn_normal_mc.onRelease = fc_btn_IpvSetNmlReleaseHdlr;
   _root.Ipv_Setting_Mc.btn_normal_mc.onReleaseOutside = fc_btn_IpvSetNmlReleaseHdlr;
   _root.Ipv_Setting_Mc.btn_normal_mc.tdn = OFF;
   _root.Ipv_Setting_Mc.btn_wide1_mc.onPress = fc_btn_IpvSetWid1PressHdlr;
   _root.Ipv_Setting_Mc.btn_wide1_mc.onRelease = fc_btn_IpvSetWid1ReleaseHdlr;
   _root.Ipv_Setting_Mc.btn_wide1_mc.onReleaseOutside = fc_btn_IpvSetWid1ReleaseHdlr;
   _root.Ipv_Setting_Mc.btn_wide1_mc.tdn = OFF;
   _root.Ipv_Setting_Mc.btn_wide2_mc.onPress = fc_btn_IpvSetWid2PressHdlr;
   _root.Ipv_Setting_Mc.btn_wide2_mc.onRelease = fc_btn_IpvSetWid2ReleaseHdlr;
   _root.Ipv_Setting_Mc.btn_wide2_mc.onReleaseOutside = fc_btn_IpvSetWid2ReleaseHdlr;
   _root.Ipv_Setting_Mc.btn_wide2_mc.tdn = OFF;
   _root.Ipv_Setting_Mc.btn_back_mc.onPress = fc_btn_IpvSetBckPressHdlr;
   _root.Ipv_Setting_Mc.btn_back_mc.onRelease = fc_btn_IpvSetBckReleaseHdlr;
   _root.Ipv_Setting_Mc.btn_back_mc.onReleaseOutside = fc_btn_IpvSetBckReleaseHdlr;
   _root.Ipv_Setting_Mc.btn_back_mc.tdn = OFF;
   _root.Ipv_Setting_Mc.non_mc.onPress = fc_btn_NonPressHdlr;
}
function fc_com_IpvSet2DelHdlr()
{
   _root.tsw_inp = null;
   delete _root.Ipv_Setting_Mc.btn_normal_mc.onPress;
   delete _root.Ipv_Setting_Mc.btn_normal_mc.onRelease;
   delete _root.Ipv_Setting_Mc.btn_normal_mc.onReleaseOutside;
   delete _root.Ipv_Setting_Mc.btn_wide1_mc.onPress;
   delete _root.Ipv_Setting_Mc.btn_wide1_mc.onRelease;
   delete _root.Ipv_Setting_Mc.btn_wide1_mc.onReleaseOutside;
   delete _root.Ipv_Setting_Mc.btn_wide2_mc.onPress;
   delete _root.Ipv_Setting_Mc.btn_wide2_mc.onRelease;
   delete _root.Ipv_Setting_Mc.btn_wide2_mc.onReleaseOutside;
   delete _root.Ipv_Setting_Mc.btn_back_mc.onPress;
   delete _root.Ipv_Setting_Mc.btn_back_mc.onRelease;
   delete _root.Ipv_Setting_Mc.btn_back_mc.onReleaseOutside;
   delete _root.Ipv_Setting_Mc.non_mc.onPress;
}
function fc_com_IpvSet2UpdSts()
{
   fc_com_SetBtn(_root.Ipv_Setting_Mc.btn_normal_mc,Number(bf_sts_IpvSet2.STUP_IPVSET2_BTN_NORMAL));
   fc_com_SetBtn(_root.Ipv_Setting_Mc.btn_wide1_mc,Number(bf_sts_IpvSet2.STUP_IPVSET2_BTN_WIDE1));
   fc_com_SetBtn(_root.Ipv_Setting_Mc.btn_wide2_mc,Number(bf_sts_IpvSet2.STUP_IPVSET2_BTN_WIDE2));
   fc_com_SetBtn(_root.Ipv_Setting_Mc.btn_back_mc,Number(bf_sts_IpvSet2.STUP_IPVSET2_BTN_BACK));
   _root.Ipv_Setting_Mc.btn_normal_mc.btn_text.text = bf_sts_IpvSet2.STUP_IPVSET2_STR_BTNNORMAL;
   _root.Ipv_Setting_Mc.btn_wide1_mc.btn_text.text = bf_sts_IpvSet2.STUP_IPVSET2_STR_BTNWIDE1;
   _root.Ipv_Setting_Mc.btn_wide2_mc.btn_text.text = bf_sts_IpvSet2.STUP_IPVSET2_STR_BTNWIDE2;
   _root.Ipv_Setting_Mc.setting_text.text = bf_sts_IpvSet2.STUP_IPVSET2_STR_TTLBAS;
}
_root.Av_Mult_Mc._x = 0;
_root.Ipv_Setting_Mc._x = 0;
_root.Ipv_All_Mc._x = 0;
_root.Av_Mult_Mc.time_mc._y = N_TIME_POS_Y;
_root.Ipv_Setting_Mc._x = 0;
_root.Av_Mult_Mc._x = 0;
_root.Ipv_All_Mc._x = 0;
_root.Av_Mult_Mc.time_mc._y = N_TIME_POS_Y;
