function fc_com_HfDbsSetHdlr()
{
   _root.All_HfDbs_Mc.btn_back_mc.onPress = fc_btn_HfpDbsBckPressHdlr;
   _root.All_HfDbs_Mc.btn_back_mc.onRelease = _root.All_HfDbs_Mc.btn_back_mc.onReleaseOutside = fc_btn_HfpDbsBckReleaseHdlr;
   _root.All_HfDbs_Mc.btn_phoneOn_mc.onPress = fc_btn_HfpDbsPhOnPressHdlr;
   _root.All_HfDbs_Mc.btn_phoneOn_mc.onRelease = _root.All_HfDbs_Mc.btn_phoneOn_mc.mc.onReleaseOutside = fc_btn_HfpDbsPhOnReleaseHdlr;
   _root.All_HfDbs_Mc.btn_phoneOff_mc.onPress = fc_btn_HfpDbsPhOffPressHdlr;
   _root.All_HfDbs_Mc.btn_phoneOff_mc.onRelease = _root.All_HfDbs_Mc.btn_phoneOff_mc.onReleaseOutside = fc_btn_HfpDbsPhOffReleaseHdlr;
   _root.All_HfDbs_Mc.btn_playerOn_mc.onPress = fc_btn_HfpDbsPlaOnPressHdlr;
   _root.All_HfDbs_Mc.btn_playerOn_mc.onRelease = _root.All_HfDbs_Mc.btn_playerOn_mc.onReleaseOutside = fc_btn_HfpDbsPlaOnReleaseHdlr;
   _root.All_HfDbs_Mc.btn_playerOff_mc.onPress = fc_btn_HfpDbsPlaOffPressHdlr;
   _root.All_HfDbs_Mc.btn_playerOff_mc.onRelease = _root.All_HfDbs_Mc.btn_playerOff_mc.onReleaseOutside = fc_btn_HfpDbsPlaOffReleaseHdlr;
   _root.All_HfDbs_Mc.btn_default_mc.onPress = fc_btn_HfpDbsDefaultPressHdlr;
   _root.All_HfDbs_Mc.btn_default_mc.onRelease = _root.All_HfDbs_Mc.btn_default_mc.onReleaseOutside = fc_btn_HfpDbsDefaultReleaseHdlr;
   _root.All_HfDbs_Mc.non_mc.onPress = fc_btn_NonPressHdlr;
}
function fc_com_HfDbsDelHdlr()
{
   delete _root.All_HfDbs_Mc.btn_back_mc.onPress;
   delete _root.All_HfDbs_Mc.btn_back_mc.onRelease;
   delete _root.All_HfDbs_Mc.btn_back_mc.onReleaseOutside;
   delete _root.All_HfDbs_Mc.btn_phoneOn_mc.onPress;
   delete _root.All_HfDbs_Mc.btn_phoneOn_mc.onRelease;
   delete _root.All_HfDbs_Mc.btn_phoneOn_mc.onReleaseOutside;
   delete _root.All_HfDbs_Mc.btn_phoneOff_mc.onPress;
   delete _root.All_HfDbs_Mc.btn_phoneOff_mc.onRelease;
   delete _root.All_HfDbs_Mc.btn_phoneOff_mc.onReleaseOutside;
   delete _root.All_HfDbs_Mc.btn_playerOn_mc.onPress;
   delete _root.All_HfDbs_Mc.btn_playerOn_mc.onRelease;
   delete _root.All_HfDbs_Mc.btn_playerOn_mc.onReleaseOutside;
   delete _root.All_HfDbs_Mc.btn_playerOff_mc.onPress;
   delete _root.All_HfDbs_Mc.btn_playerOff_mc.onRelease;
   delete _root.All_HfDbs_Mc.btn_playerOff_mc.onReleaseOutside;
   delete _root.All_HfDbs_Mc.btn_default_mc.onPress;
   delete _root.All_HfDbs_Mc.btn_default_mc.onRelease;
   delete _root.All_HfDbs_Mc.btn_default_mc.onReleaseOutside;
}
function fc_com_HfDbsUpdBtn()
{
   fc_com_SetBtn(_root.All_HfDbs_Mc.btn_back_mc,Number(bf_sts_HfDbs.STUP_HFDBS_BTN_BACK));
   fc_com_SetBtn(_root.All_HfDbs_Mc.btn_phoneOn_mc,Number(bf_sts_HfDbs.STUP_HFDBS_BTN_PHONEON));
   fc_com_SetBtn(_root.All_HfDbs_Mc.btn_phoneOff_mc,Number(bf_sts_HfDbs.STUP_HFDBS_BTN_PHONEOFF));
   fc_com_SetBtn(_root.All_HfDbs_Mc.btn_playerOn_mc,Number(bf_sts_HfDbs.STUP_HFDBS_BTN_PLAYERON));
   fc_com_SetBtn(_root.All_HfDbs_Mc.btn_playerOff_mc,Number(bf_sts_HfDbs.STUP_HFDBS_BTN_PLAYEROFF));
   fc_com_SetBtn(_root.All_HfDbs_Mc.btn_default_mc,Number(bf_sts_HfDbs.STUP_HFDBS_BTN_DEFAULT));
}
function fc_com_HfDbsUpdSts()
{
   _root.All_HfDbs_Mc.DeviceAddressStr_text.text = bf_sts_HfDbs.STUP_HFDBS_STS_ADDRESS;
   _root.All_HfDbs_Mc.PasscodeStr_text.text = bf_sts_HfDbs.STUP_HFDBS_STS_PASSCODE;
   fc_com_HfDbsUpdStsStr();
}
function fc_com_HfDbsUpdStsStr()
{
   _root.All_HfDbs_Mc.DigtailBlooth_text.text = bf_sts_HfDbs.STUP_HFDBS_STR_TTL;
   _root.All_HfDbs_Mc.DeviceName_text.text = bf_sts_HfDbs.STUP_HFDBS_STR_NAME;
   _root.All_HfDbs_Mc.DeviceNameStr_text.text = bf_sts_HfDbs.STUP_HFDBS_STS_NAME;
   _root.All_HfDbs_Mc.DeviceAddress_text.text = bf_sts_HfDbs.STUP_HFDBS_STR_ADDRESS;
   _root.All_HfDbs_Mc.Passcode_text.text = bf_sts_HfDbs.STUP_HFDBS_STR_PASSCODE;
   _root.All_HfDbs_Mc.PhoneStatus_text.text = bf_sts_HfDbs.STUP_HFDBS_STR_PHONE;
   _root.All_HfDbs_Mc.PortablePlayer_text.text = bf_sts_HfDbs.STUP_HFDBS_STR_PLAYER1;
   _root.All_HfDbs_Mc.PortablePlayer_text1.text = bf_sts_HfDbs.STUP_HFDBS_STR_PLAYER2;
   _root.All_HfDbs_Mc.PortablePlayer_text2.text = bf_sts_HfDbs.STUP_HFDBS_STR_PLAYER3;
   _root.All_HfDbs_Mc.btn_default_mc.btn_text.text = bf_sts_HfDbs.STUP_HFDBS_STR_DEFAULT;
   _root.All_HfDbs_Mc.btn_phoneOn_mc.btn_text.text = bf_sts_HfDbs.STUP_HFDBS_STR_ON;
   _root.All_HfDbs_Mc.btn_phoneOff_mc.btn_text.text = bf_sts_HfDbs.STUP_HFDBS_STR_OFF;
   _root.All_HfDbs_Mc.btn_playerOn_mc.btn_text.text = bf_sts_HfDbs.STUP_HFDBS_STR_ON;
   _root.All_HfDbs_Mc.btn_playerOff_mc.btn_text.text = bf_sts_HfDbs.STUP_HFDBS_STR_OFF;
}
this.All_Hfr_Mc._x = this.N_FULLX_AV;
