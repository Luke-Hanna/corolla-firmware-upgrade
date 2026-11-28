function fc_com_HfmSetSetHdlr()
{
   _root.All_HfmSet_Mc.btn_back_mc.onPress = fc_btn_HfpSetBckPressHdlr;
   _root.All_HfmSet_Mc.btn_back_mc.onRelease = _root.All_HfmSet_Mc.btn_back_mc.onReleaseOutside = fc_btn_HfpSetBckReleaseHdlr;
   _root.All_HfmSet_Mc.btn_default_mc.onPress = fc_btn_HfmVolDfltPressHdlr;
   _root.All_HfmSet_Mc.btn_default_mc.onRelease = _root.All_HfmSet_Mc.btn_default_mc.onReleaseOutside = fc_btn_HfmVolDfltReleaseHdlr;
   _root.All_HfmSet_Mc.btn_transOn_mc.onPress = fc_btn_HfpSetTransOnPressHdlr;
   _root.All_HfmSet_Mc.btn_transOn_mc.onRelease = _root.All_HfmSet_Mc.btn_transOn_mc.onReleaseOutside = fc_btn_HfpSetTransOnReleaseHdlr;
   _root.All_HfmSet_Mc.btn_transOff_mc.onPress = fc_btn_HfpSetTransOffPressHdlr;
   _root.All_HfmSet_Mc.btn_transOff_mc.onRelease = _root.All_HfmSet_Mc.btn_transOff_mc.onReleaseOutside = fc_btn_HfpSetTransOffReleaseHdlr;
   _root.All_HfmSet_Mc.btn_popOn_mc.onPress = fc_btn_HfpSetPopOnPressHdlr;
   _root.All_HfmSet_Mc.btn_popOn_mc.onRelease = _root.All_HfmSet_Mc.btn_popOn_mc.onReleaseOutside = fc_btn_HfpSetPopOnReleaseHdlr;
   _root.All_HfmSet_Mc.btn_popOff_mc.onPress = fc_btn_HfpSetPopOffPressHdlr;
   _root.All_HfmSet_Mc.btn_popOff_mc.onRelease = _root.All_HfmSet_Mc.btn_popOff_mc.onReleaseOutside = fc_btn_HfpSetPopOffReleaseHdlr;
   _root.All_HfmSet_Mc.btn_auRdOn_mc.onPress = fc_btn_HfpSetAuRdOnPressHdlr;
   _root.All_HfmSet_Mc.btn_auRdOn_mc.onRelease = _root.All_HfmSet_Mc.btn_auRdOn_mc.onReleaseOutside = fc_btn_HfpSetAuRdOnReleaseHdlr;
   _root.All_HfmSet_Mc.btn_auRdOff_mc.onPress = fc_btn_HfpSetAuRdOffPressHdlr;
   _root.All_HfmSet_Mc.btn_auRdOff_mc.onRelease = _root.All_HfmSet_Mc.btn_auRdOff_mc.onReleaseOutside = fc_btn_HfpSetAuRdOffReleaseHdlr;
   _root.All_HfmSet_Mc.btn_volume_mc.onPress = fc_btn_HfpMsgVolSetPressHdlr;
   _root.All_HfmSet_Mc.btn_volume_mc.onRelease = _root.All_HfmSet_Mc.btn_volume_mc.onReleaseOutside = fc_btn_HfpMsgVolSetReleaseHdlr;
   _root.All_HfmSet_Mc.non_mc.onPress = fc_btn_NonPressHdlr;
}
function fc_com_HfmSetDelHdlr()
{
   delete _root.All_HfmSet_Mc.btn_back_mc.onPress;
   delete _root.All_HfmSet_Mc.btn_back_mc.onRelease;
   delete _root.All_HfmSet_Mc.btn_back_mc.onReleaseOutside;
   delete _root.All_HfmSet_Mc.btn_default_mc.onPress;
   delete _root.All_HfmSet_Mc.btn_default_mc.onRelease;
   delete _root.All_HfmSet_Mc.btn_default_mc.onReleaseOutside;
   delete _root.All_HfmSet_Mc.btn_transOn_mc.onPress;
   delete _root.All_HfmSet_Mc.btn_transOn_mc.onRelease;
   delete _root.All_HfmSet_Mc.btn_transOn_mc.onReleaseOutside;
   delete _root.All_HfmSet_Mc.btn_transOff_mc.onPress;
   delete _root.All_HfmSet_Mc.btn_transOff_mc.onRelease;
   delete _root.All_HfmSet_Mc.btn_transOff_mc.onReleaseOutside;
   delete _root.All_HfmSet_Mc.btn_popOn_mc.onPress;
   delete _root.All_HfmSet_Mc.btn_popOn_mc.onRelease;
   delete _root.All_HfmSet_Mc.btn_popOn_mc.onReleaseOutside;
   delete _root.All_HfmSet_Mc.btn_popOff_mc.onPress;
   delete _root.All_HfmSet_Mc.btn_popOff_mc.onRelease;
   delete _root.All_HfmSet_Mc.btn_popOff_mc.onReleaseOutside;
   delete _root.All_HfmSet_Mc.btn_auRdOn_mc.onPress;
   delete _root.All_HfmSet_Mc.btn_auRdOn_mc.onRelease;
   delete _root.All_HfmSet_Mc.btn_auRdOn_mc.onReleaseOutside;
   delete _root.All_HfmSet_Mc.btn_auRdOff_mc.onPress;
   delete _root.All_HfmSet_Mc.btn_auRdOff_mc.onRelease;
   delete _root.All_HfmSet_Mc.btn_auRdOff_mc.onReleaseOutside;
   delete _root.All_HfmSet_Mc.btn_volSet_mc.onPress;
   delete _root.All_HfmSet_Mc.btn_volSet_mc.onRelease;
   delete _root.All_HfmSet_Mc.btn_volSet_mc.onReleaseOutside;
}
function fc_com_HfmSetUpdBtn()
{
   fc_com_SetBtn(_root.All_HfmSet_Mc.btn_transOn_mc,Number(bf_sts_Hms.STUP_HMS_BTN_TRANSON));
   fc_com_SetBtn(_root.All_HfmSet_Mc.btn_transOff_mc,Number(bf_sts_Hms.STUP_HMS_BTN_TRANSOFF));
   fc_com_SetBtn(_root.All_HfmSet_Mc.btn_popOn_mc,Number(bf_sts_Hms.STUP_HMS_BTN_POPON));
   fc_com_SetBtn(_root.All_HfmSet_Mc.btn_popOff_mc,Number(bf_sts_Hms.STUP_HMS_BTN_POPOFF));
   fc_com_SetBtn(_root.All_HfmSet_Mc.btn_auRdOn_mc,Number(bf_sts_Hms.STUP_HMS_BTN_AURDON));
   fc_com_SetBtn(_root.All_HfmSet_Mc.btn_auRdOff_mc,Number(bf_sts_Hms.STUP_HMS_BTN_AURDOFF));
   fc_com_SetBtn(_root.All_HfmSet_Mc.btn_volume_mc,Number(bf_sts_Hms.STUP_HMS_BTN_VOMSET));
   fc_com_SetBtn(_root.All_HfmSet_Mc.btn_back_mc,Number(bf_sts_Hms.STUP_HMS_BTN_BACK));
   fc_com_SetBtn(_root.All_HfmSet_Mc.btn_default_mc,Number(bf_sts_Hms.STUP_HMS_BTN_DEFAULT));
}
function fc_com_HfmSetUpdSts()
{
   _root.All_HfmSet_Mc.preference_text.text = bf_sts_Hms.STUP_HMS_STR_MSGSET;
   _root.All_HfmSet_Mc.transfer_text.text = bf_sts_Hms.STUP_HMS_STR_AUTRN1;
   _root.All_HfmSet_Mc.transfer_text1.text = bf_sts_Hms.STUP_HMS_STR_AUTRN2;
   _root.All_HfmSet_Mc.transfer_text2.text = bf_sts_Hms.STUP_HMS_STR_AUTRN3;
   _root.All_HfmSet_Mc.popUp_text.text = bf_sts_Hms.STUP_HMS_STR_PUP1;
   _root.All_HfmSet_Mc.popUp_text1.text = bf_sts_Hms.STUP_HMS_STR_PUP2;
   _root.All_HfmSet_Mc.popUp_text2.text = bf_sts_Hms.STUP_HMS_STR_PUP3;
   _root.All_HfmSet_Mc.autoRd_text.text = bf_sts_Hms.STUP_HMS_STR_AREAD;
   _root.All_HfmSet_Mc.btn_transOn_mc.btn_text.text = bf_sts_Hms.STUP_HMS_STR_TRANSON;
   _root.All_HfmSet_Mc.btn_transOff_mc.btn_text.text = bf_sts_Hms.STUP_HMS_STR_TRANSOFF;
   _root.All_HfmSet_Mc.btn_popOn_mc.btn_text.text = bf_sts_Hms.STUP_HMS_STR_POPON;
   _root.All_HfmSet_Mc.btn_popOff_mc.btn_text.text = bf_sts_Hms.STUP_HMS_STR_POPOFF;
   _root.All_HfmSet_Mc.btn_auRdOn_mc.btn_text.text = bf_sts_Hms.STUP_HMS_STR_AURDON;
   _root.All_HfmSet_Mc.btn_auRdOff_mc.btn_text.text = bf_sts_Hms.STUP_HMS_STR_AURDOFF;
   _root.All_HfmSet_Mc.btn_volume_mc.btn_text.text = bf_sts_Hms.STUP_HMS_STR_VOMSET;
   _root.All_HfmSet_Mc.btn_default_mc.btn_text.text = bf_sts_Hms.STUP_HMS_STR_DEFAULT;
}
_root.All_HfmSet_Mc._x = 0;
