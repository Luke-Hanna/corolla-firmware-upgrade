function fc_com_HfDtlSetHdlr()
{
   _root.All_HfDtl_Mc.btn_back_mc.onPress = fc_btn_HfpDtlBckPressHdlr;
   _root.All_HfDtl_Mc.btn_back_mc.onRelease = _root.All_HfDtl_Mc.btn_back_mc.onReleaseOutside = fc_btn_HfpDtlBckReleaseHdlr;
   _root.All_HfDtl_Mc.btn_headunit_mc.onPress = fc_btn_HfpDtlHedtPressHdlr;
   _root.All_HfDtl_Mc.btn_headunit_mc.onRelease = _root.All_HfDtl_Mc.btn_headunit_mc.mc.onReleaseOutside = fc_btn_HfpDtlHedtReleaseHdlr;
   _root.All_HfDtl_Mc.btn_device_mc.onPress = fc_btn_HfpDtlDevPressHdlr;
   _root.All_HfDtl_Mc.btn_device_mc.onRelease = _root.All_HfDtl_Mc.btn_device_mc.onReleaseOutside = fc_btn_HfpDtlDevReleaseHdlr;
   _root.All_HfDtl_Mc.btn_default_mc.onPress = fc_btn_HfpDtlDefaultPressHdlr;
   _root.All_HfDtl_Mc.btn_default_mc.onRelease = _root.All_HfDtl_Mc.btn_default_mc.onReleaseOutside = fc_btn_HfpDtlDefaultReleaseHdlr;
   _root.All_HfDtl_Mc.non_mc.onPress = fc_btn_NonPressHdlr;
}
function fc_com_HfDtlDelHdlr()
{
   delete _root.All_HfDtl_Mc.btn_back_mc.onPress;
   delete _root.All_HfDtl_Mc.btn_back_mc.onRelease;
   delete _root.All_HfDtl_Mc.btn_back_mc.onReleaseOutside;
   delete _root.All_HfDtl_Mc.btn_headunit_mc.onPress;
   delete _root.All_HfDtl_Mc.btn_headunit_mc.onRelease;
   delete _root.All_HfDtl_Mc.btn_headunit_mc.onReleaseOutside;
   delete _root.All_HfDtl_Mc.btn_device_mc.onPress;
   delete _root.All_HfDtl_Mc.btn_device_mc.onRelease;
   delete _root.All_HfDtl_Mc.btn_device_mc.onReleaseOutside;
   delete _root.All_HfDtl_Mc.btn_default_mc.onPress;
   delete _root.All_HfDtl_Mc.btn_default_mc.onRelease;
   delete _root.All_HfDtl_Mc.btn_default_mc.onReleaseOutside;
}
function fc_com_HfDtlUpdBtn()
{
   fc_com_SetBtn(_root.All_HfDtl_Mc.btn_back_mc,Number(bf_sts_HfDtl.STUP_HFDTL_BTN_BACK));
   fc_com_SetBtn(_root.All_HfDtl_Mc.btn_headunit_mc,Number(bf_sts_HfDtl.STUP_HFDTL_BTN_HEADUNIT));
   fc_com_SetBtn(_root.All_HfDtl_Mc.btn_device_mc,Number(bf_sts_HfDtl.STUP_HFDTL_BTN_DEVICE));
   fc_com_SetBtn(_root.All_HfDtl_Mc.btn_default_mc,Number(bf_sts_HfDtl.STUP_HFDTL_BTN_DEFAULT));
}
function fc_com_HfDtlUpdSts()
{
   _root.All_HfDtl_Mc.DeviceNameStr_text.text = bf_sts_HfDtl.STUP_HFDTL_STS_NAME;
   _root.All_HfDtl_Mc.DeviceAddressStr_text.text = bf_sts_HfDtl.STUP_HFDTL_STS_ADDRESS;
   _root.All_HfDtl_Mc.PhoneNumStr_text.text = bf_sts_HfDtl.STUP_HFDTL_STS_PHONENUM;
   fc_com_HfDtlUpdStsStr();
}
function fc_com_HfDtlUpdStsStr()
{
   _root.All_HfDtl_Mc.DeviceDetail_text.text = bf_sts_HfDtl.STUP_HFDTL_STR_TTL;
   _root.All_HfDtl_Mc.DeviceName_text.text = bf_sts_HfDtl.STUP_HFDTL_STR_NAME;
   _root.All_HfDtl_Mc.DeviceAddress_text.text = bf_sts_HfDtl.STUP_HFDTL_STR_ADDRESS;
   _root.All_HfDtl_Mc.PhoneNum_text.text = bf_sts_HfDtl.STUP_HFDTL_STR_PHONENUM;
   _root.All_HfDtl_Mc.Player_text.text = bf_sts_HfDtl.STUP_HFDTL_STR_PLAYER;
   _root.All_HfDtl_Mc.btn_default_mc.btn_text.text = bf_sts_HfDtl.STUP_HFDTL_STR_DEFAULT;
   _root.All_HfDtl_Mc.btn_headunit_mc.btn_text.text = bf_sts_HfDtl.STUP_HFDTL_STR_HEADUNIT;
   if(Number(bf_sts_com.STUP_COM_DSPLNG) == M_SET_LNG_FRN_NA)
   {
      _root.All_HfDtl_Mc.btn_device_mc.btn_text.text = "";
      _root.All_HfDtl_Mc.btn_device_mc.mullan_mc.gotoAndStop(2);
   }
   else
   {
      _root.All_HfDtl_Mc.btn_device_mc.mullan_mc.gotoAndStop(1);
      _root.All_HfDtl_Mc.btn_device_mc.btn_text.text = bf_sts_HfDtl.STUP_HFDTL_STR_DEVICE;
   }
}
this.All_Hfr_Mc._x = this.N_FULLX_AV;
