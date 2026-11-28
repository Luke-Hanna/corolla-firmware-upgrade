function fc_com_HfPasSetHdlr()
{
   _root.All_HfPas_Mc.btn_back_mc.onPress = fc_btn_HfpSetBckPressHdlr;
   _root.All_HfPas_Mc.btn_back_mc.onRelease = _root.All_HfPas_Mc.btn_back_mc.onReleaseOutside = fc_btn_HfpSetBckReleaseHdlr;
   _root.All_HfPas_Mc.btn_key0_mc.onPress = fc_btn_HfpInpKey0PressHdlr;
   _root.All_HfPas_Mc.btn_key0_mc.onRelease = _root.All_HfPas_Mc.btn_key0_mc.mc.onReleaseOutside = fc_btn_HfpInpKey0ReleaseHdlr;
   _root.All_HfPas_Mc.btn_key1_mc.onPress = fc_btn_HfpInpKey1PressHdlr;
   _root.All_HfPas_Mc.btn_key1_mc.onRelease = _root.All_HfPas_Mc.btn_key1_mc.onReleaseOutside = fc_btn_HfpInpKey1ReleaseHdlr;
   _root.All_HfPas_Mc.btn_key2_mc.onPress = fc_btn_HfpInpKey2PressHdlr;
   _root.All_HfPas_Mc.btn_key2_mc.onRelease = _root.All_HfPas_Mc.btn_key2_mc.onReleaseOutside = fc_btn_HfpInpKey2ReleaseHdlr;
   _root.All_HfPas_Mc.btn_key3_mc.onPress = fc_btn_HfpInpKey3PressHdlr;
   _root.All_HfPas_Mc.btn_key3_mc.onRelease = _root.All_HfPas_Mc.btn_key3_mc.onReleaseOutside = fc_btn_HfpInpKey3ReleaseHdlr;
   _root.All_HfPas_Mc.btn_key4_mc.onPress = fc_btn_HfpInpKey4PressHdlr;
   _root.All_HfPas_Mc.btn_key4_mc.onRelease = _root.All_HfPas_Mc.btn_key4_mc.onReleaseOutside = fc_btn_HfpInpKey4ReleaseHdlr;
   _root.All_HfPas_Mc.btn_key5_mc.onPress = fc_btn_HfpInpKey5PressHdlr;
   _root.All_HfPas_Mc.btn_key5_mc.onRelease = _root.All_HfPas_Mc.btn_key5_mc.onReleaseOutside = fc_btn_HfpInpKey5ReleaseHdlr;
   _root.All_HfPas_Mc.btn_key6_mc.onPress = fc_btn_HfpInpKey6PressHdlr;
   _root.All_HfPas_Mc.btn_key6_mc.onRelease = _root.All_HfPas_Mc.btn_key6_mc.onReleaseOutside = fc_btn_HfpInpKey6ReleaseHdlr;
   _root.All_HfPas_Mc.btn_key7_mc.onPress = fc_btn_HfpInpKey7PressHdlr;
   _root.All_HfPas_Mc.btn_key7_mc.onRelease = _root.All_HfPas_Mc.btn_key7_mc.onReleaseOutside = fc_btn_HfpInpKey7ReleaseHdlr;
   _root.All_HfPas_Mc.btn_key8_mc.onPress = fc_btn_HfpInpKey8PressHdlr;
   _root.All_HfPas_Mc.btn_key8_mc.onRelease = _root.All_HfPas_Mc.btn_key8_mc.onReleaseOutside = fc_btn_HfpInpKey8ReleaseHdlr;
   _root.All_HfPas_Mc.btn_key9_mc.onPress = fc_btn_HfpInpKey9PressHdlr;
   _root.All_HfPas_Mc.btn_key9_mc.onRelease = _root.All_HfPas_Mc.btn_key9_mc.onReleaseOutside = fc_btn_HfpInpKey9ReleaseHdlr;
   _root.All_HfPas_Mc.btn_done_mc.onPress = fc_btn_HfpInpKeyDonePressHdlr;
   _root.All_HfPas_Mc.btn_done_mc.onRelease = _root.All_HfPas_Mc.btn_done_mc.onReleaseOutside = fc_btn_HfpInpKeyDoneReleaseHdlr;
   _root.All_HfPas_Mc.btn_amend_mc.onPress = fc_btn_HfpInpKeyAmendPressHdlr;
   _root.All_HfPas_Mc.btn_amend_mc.onRelease = _root.All_HfPas_Mc.btn_amend_mc.onReleaseOutside = fc_btn_HfpInpKeyAmendReleaseHdlr;
   _root.All_HfPas_Mc.non_mc.onPress = fc_btn_NonPressHdlr;
}
function fc_com_HfPasDelHdlr()
{
   delete _root.All_HfPas_Mc.btn_back_mc.onPress;
   delete _root.All_HfPas_Mc.btn_back_mc.onRelease;
   delete _root.All_HfPas_Mc.btn_back_mc.onReleaseOutside;
   delete _root.All_HfPas_Mc.key0.onPress;
   delete _root.All_HfPas_Mc.key0.onRelease;
   delete _root.All_HfPas_Mc.key0.onReleaseOutside;
   delete _root.All_HfPas_Mc.key1.onPress;
   delete _root.All_HfPas_Mc.key1.onRelease;
   delete _root.All_HfPas_Mc.key1.onReleaseOutside;
   delete _root.All_HfPas_Mc.key2.onPress;
   delete _root.All_HfPas_Mc.key2.onRelease;
   delete _root.All_HfPas_Mc.key2.onReleaseOutside;
   delete _root.All_HfPas_Mc.key3.onPress;
   delete _root.All_HfPas_Mc.key3.onRelease;
   delete _root.All_HfPas_Mc.key3.onReleaseOutside;
   delete _root.All_HfPas_Mc.key4.onPress;
   delete _root.All_HfPas_Mc.key4.onRelease;
   delete _root.All_HfPas_Mc.key4.onReleaseOutside;
   delete _root.All_HfPas_Mc.key5.onPress;
   delete _root.All_HfPas_Mc.key5.onRelease;
   delete _root.All_HfPas_Mc.key5.onReleaseOutside;
   delete _root.All_HfPas_Mc.key6.onPress;
   delete _root.All_HfPas_Mc.key6.onRelease;
   delete _root.All_HfPas_Mc.key6.onReleaseOutside;
   delete _root.All_HfPas_Mc.key7.onPress;
   delete _root.All_HfPas_Mc.key7.onRelease;
   delete _root.All_HfPas_Mc.key7.onReleaseOutside;
   delete _root.All_HfPas_Mc.key8.onPress;
   delete _root.All_HfPas_Mc.key8.onRelease;
   delete _root.All_HfPas_Mc.key8.onReleaseOutside;
   delete _root.All_HfPas_Mc.key9.onPress;
   delete _root.All_HfPas_Mc.key9.onRelease;
   delete _root.All_HfPas_Mc.key9.onReleaseOutside;
   delete _root.All_HfPas_Mc.btn_done_mc.onPress;
   delete _root.All_HfPas_Mc.btn_done_mc.onRelease;
   delete _root.All_HfPas_Mc.btn_done_mc.onReleaseOutside;
   delete _root.All_HfPas_Mc.btn_amend_mc.onPress;
   delete _root.All_HfPas_Mc.btn_amend_mc.onRelease;
   delete _root.All_HfPas_Mc.btn_amend_mc.onReleaseOutside;
}
function fc_com_HfPasUpdBtn()
{
   var _loc2_ = 0;
   fc_com_SetBtn(_root.All_HfPas_Mc.btn_amend_mc,Number(bf_sts_HfPas.STUP_HFPAS_BTN_CLR));
   fc_com_SetBtn(_root.All_HfPas_Mc.btn_done_mc,Number(bf_sts_HfPas.STUP_HFPAS_BTN_DONE));
   fc_com_SetBtn(_root.All_HfPas_Mc.btn_back_mc,Number(bf_sts_HfPas.STUP_HFPAS_BTN_BACK));
   _loc2_ = 0;
   while(_loc2_ < 10)
   {
      fc_com_SetBtn(_root.All_HfPas_Mc.ArrayNumKeyBtn[_loc2_].mc,Number(bf_sts_HfPas.STUP_HFPAS_BTN_TEN));
      _loc2_ = _loc2_ + 1;
   }
}
function fc_com_HfPasUpdSts()
{
   _root.All_HfPas_Mc.currentKey_text.text = bf_sts_HfPas.STUP_HFPAS_STS_CURPAS;
   _root.All_HfPas_Mc.newKey_text.text = bf_sts_HfPas.STUP_HFPAS_STS_NEWPAS;
   fc_com_HfPasUpdStsStr();
   _root.All_HfPas_Mc.fc_com_HfpSetKeyInpInit();
}
function fc_com_HfPasUpdStsStr()
{
   _root.All_HfPas_Mc.btn_done_mc.btn_text.text = bf_sts_HfPas.STUP_HFPAS_STR_DONE;
   _root.All_HfPas_Mc.inputKey_text.text = bf_sts_HfPas.STUP_HFPAS_STR_TTL;
   _root.All_HfPas_Mc.current_text.text = bf_sts_HfPas.STUP_HFPAS_STR_CRT + ":";
   _root.All_HfPas_Mc.new_text.text = bf_sts_HfPas.STUP_HFPAS_STR_NEW + ":";
}
var text16BLFnt = new TextFormat();
text16BLFnt.bold = true;
text16BLFnt.font = "Tahoma";
text16BLFnt.size = 16;
text16BLFnt.align = "left";
text16BLFnt.color = 16777215;
var text14BCFnt = new TextFormat();
text14BCFnt.bold = true;
text14BCFnt.font = "Tahoma";
text14BCFnt.size = 14;
text14BCFnt.align = "center";
text14BCFnt.color = 16777215;
if(this.nCurrentDispMode == this.N_MODE_NV)
{
   this.Av_Mult_Mc._x = this.N_MULTX_NV;
   this.All_Hfr_Mc._x = this.N_FULLX_NV;
}
else if(this.nCurrentDispMode == this.N_MODE_MULT)
{
   this.Av_Mult_Mc._x = this.N_MULTX_MULT;
   this.All_Hfr_Mc._x = this.N_FULLX_MULT;
   _root.Av_Mult_Mc.Pat_AvDisp_132x50_Mc._x = 58;
   _root.Av_Mult_Mc.Pat_AvDisp2_132x50_Mc._x = -1000;
}
else
{
   this.Av_Mult_Mc._x = this.N_MULTX_AV;
   this.All_Hfr_Mc._x = this.N_FULLX_AV;
   _root.Av_Mult_Mc.Pat_AvDisp_132x50_Mc._x = -1000;
   _root.Av_Mult_Mc.Pat_AvDisp2_132x50_Mc._x = 58;
}
_root.Av_Mult_Mc.time_mc._y = N_TIME_POS_Y;
