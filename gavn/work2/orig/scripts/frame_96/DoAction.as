function fc_com_HfCnfSetHdlr()
{
   _root.All_HfCnf_Mc.btn_back_mc.onPress = fc_btn_HfCnfBackBtnPressHdlr;
   _root.All_HfCnf_Mc.btn_back_mc.onRelease = _root.All_HfCnf_Mc.btn_back_mc.onReleaseOutside = fc_btn_HfCnfBackBtnReleaseHdlr;
   _root.All_HfCnf_Mc.btn_delete_mc.onPress = fc_btn_HfCnfDelBtnPressHdlr;
   _root.All_HfCnf_Mc.btn_delete_mc.onRelease = _root.All_HfCnf_Mc.btn_delete_mc.onReleaseOutside = fc_btn_HfCnfDelBtnReleaseHdlr;
   _root.All_HfCnf_Mc.btn_addToSpdDial_mc.onPress = fc_btn_HfpAddToDalBtnPressHdlr;
   _root.All_HfCnf_Mc.btn_addToSpdDial_mc.onRelease = _root.All_HfCnf_Mc.btn_addToSpdDial_mc.onReleaseOutside = fc_btn_HfpAddToDalBtnReleaseHdlr;
   _root.Av_Mult_Mc.btn_offHook_mc.onPress = fc_btn_HfpHookBtnPressHdlr;
   _root.Av_Mult_Mc.btn_offHook_mc.onRelease = _root.Av_Mult_Mc.btn_offHook_mc.onReleaseOutside = fc_btn_HfpHookBtnReleaseHdlr;
}
function fc_com_HfCnfDelHdlr()
{
   delete _root.All_HfCnf_Mc.btn_back_mc.onPress;
   delete _root.All_HfCnf_Mc.btn_back_mc.onRelease;
   delete _root.All_HfCnf_Mc.btn_back_mc.onReleaseOutside;
   delete _root.All_HfCnf_Mc.btn_delete_mc.onPress;
   delete _root.All_HfCnf_Mc.btn_delete_mc.onRelease;
   delete _root.All_HfCnf_Mc.btn_delete_mc.onReleaseOutside;
   delete _root.Av_Mult_Mc.btn_offHook_mc.onPress;
   delete _root.Av_Mult_Mc.btn_offHook_mc.onRelease;
   delete _root.Av_Mult_Mc.btn_offHook_mc.onReleaseOutside;
   delete _root.All_HfCnf_Mc.btn_addToSpdDial_mc.onPress;
   delete _root.All_HfCnf_Mc.btn_addToSpdDial_mc.onRelease;
   delete _root.All_HfCnf_Mc.btn_addToSpdDial_mc.onReleaseOutside;
}
function fc_com_HfCnfUpdBtn()
{
   fc_com_SetBtn(_root.Av_Mult_Mc.btn_onHook_mc,Number(bf_sts_HfCnf.STUP_HFCNF_BTN_ONHK));
   fc_com_SetBtn(_root.Av_Mult_Mc.btn_offHook_mc,Number(bf_sts_HfCnf.STUP_HFCNF_BTN_OFFHK));
   fc_com_SetBtn(_root.Av_Mult_Mc.btn_micLevel_mc,Number(bf_sts_HfCnf.STUP_HFCNF_BTN_MICLV));
   fc_com_SetBtn(_root.All_HfCnf_Mc.btn_delete_mc,Number(bf_sts_HfCnf.STUP_HFCNF_BTN_DEL));
   fc_com_SetBtn(_root.All_HfCnf_Mc.btn_addToSpdDial_mc,Number(bf_sts_HfCnf.STUP_HFCNF_BTN_SPD));
   fc_com_SetBtn(_root.All_HfCnf_Mc.btn_back_mc,Number(bf_sts_HfCnf.STUP_HFCNF_BTN_BACK));
}
function fc_com_HfCnfUpdSts()
{
   _root.Av_Mult_Mc.hour_text.text = "";
   _root.Av_Mult_Mc.min_text.text = "";
   _root.Av_Mult_Mc.sec_text.text = "";
   _root.Av_Mult_Mc.hour_mc.gotoAndStop(1);
   _root.Av_Mult_Mc.min_mc.gotoAndStop(1);
   _root.Av_Mult_Mc.sec_mc.gotoAndStop(1);
   _root.All_HfCnf_Mc.phoneName_text.text = bf_sts_HfCnf.STUP_HFCNF_STS_TELNAME;
   _root.Av_Mult_Mc.eleLevel_mc.gotoAndStop(Number(bf_sts_HfCnf.STUP_HFCNF_STS_ANT));
   _root.Av_Mult_Mc.BT_mc.gotoAndStop(Number(bf_sts_HfCnf.STUP_HFCNF_STS_BLT));
   _root.Av_Mult_Mc.battery_mc.gotoAndStop(Number(bf_sts_HfCnf.STUP_HFCNF_STS_BAT));
   _root.Av_Mult_Mc.rma_mc.gotoAndStop(Number(bf_sts_HfCnf.STUP_HFCNF_STS_RMA));
   _root.All_HfCnf_Mc.phoneIcon_mc.gotoAndStop(Number(bf_sts_HfCnf.STUP_HFCNF_STS_ICON) + 1);
   _root.All_HfCnf_Mc.phoneNumber_text.text = bf_sts_HfCnf.STUP_HFCNF_STS_NUM;
   fc_com_HfpCnfUpdStsStr();
}
function fc_com_HfpCnfUpdStsStr()
{
   _root.All_HfCnf_Mc.btn_delete_mc.btn_text.text = bf_sts_HfCnf.STUP_HFCNF_STR_DEL;
   _root.All_HfCnf_Mc.Dialing_text.text = bf_sts_HfCnf.STUP_HFCNF_STS_TTL;
   _root.All_HfCnf_Mc.name_text.text = bf_sts_HfCnf.STUP_HFCNF_STS_NAME;
   _root.All_HfCnf_Mc.phoneType_text.text = bf_sts_HfCnf.STUP_HFCNF_STS_KIND;
   _root.All_HfCnf_Mc.btn_addToSpdDial_mc.btn_text.text = bf_sts_HfCnf.STUP_HFCNF_STR_ADDTOSPD;
}
var text16BLFnt = new TextFormat();
text16BLFnt.bold = true;
text16BLFnt.font = "Tahoma";
text16BLFnt.size = 16;
text16BLFnt.align = "left";
text16BLFnt.color = 16777215;
this.Av_Mult_Mc._x = this.N_MULTX_AV;
this.All_HfCnf_Mc._x = this.N_FULLX_AV;
_root.Av_Mult_Mc.Pat_AvDisp_132x50_Mc._x = -1000;
_root.Av_Mult_Mc.Pat_AvDisp2_132x50_Mc._x = 58;
_root.Av_Mult_Mc.time_mc._y = N_TIME_POS_Y;
