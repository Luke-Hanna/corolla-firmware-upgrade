function fc_com_HfrSetHdlr()
{
   _root.All_Hfr_Mc.btn_back_mc.onPress = fc_btn_HfpSetBckPressHdlr;
   _root.All_Hfr_Mc.btn_back_mc.onRelease = _root.All_Hfr_Mc.btn_back_mc.onReleaseOutside = fc_btn_HfpSetBckReleaseHdlr;
   _root.All_Hfr_Mc.btn_pagUp_mc.onPress = fc_btn_HfpSetPagUpPressHdlr;
   _root.All_Hfr_Mc.btn_pagUp_mc.onRelease = _root.All_Hfr_Mc.btn_pagUp_mc.onReleaseOutside = fc_btn_HfpSetPagUpReleaseHdlr;
   _root.All_Hfr_Mc.btn_pagDn_mc.onPress = fc_btn_HfpSetPagDnPressHdlr;
   _root.All_Hfr_Mc.btn_pagDn_mc.onRelease = _root.All_Hfr_Mc.btn_pagDn_mc.onReleaseOutside = fc_btn_HfpSetPagDnReleaseHdlr;
   _root.All_Hfr_Mc.btn_AuAnsOn_mc.onPress = fc_btn_HfpAuAnsOnPressHdlr;
   _root.All_Hfr_Mc.btn_AuAnsOn_mc.onRelease = _root.All_Hfr_Mc.btn_AuAnsOn_mc.onReleaseOutside = fc_btn_HfpAuAnsOnReleaseHdlr;
   _root.All_Hfr_Mc.btn_AuAnsOff_mc.onPress = fc_btn_HfpAuAnsOffPressHdlr;
   _root.All_Hfr_Mc.btn_AuAnsOff_mc.onRelease = _root.All_Hfr_Mc.btn_AuAnsOff_mc.onReleaseOutside = fc_btn_HfpAuAnsOffReleaseHdlr;
   _root.All_Hfr_Mc.btn_AuConOn_mc.onPress = fc_btn_HfpAuConOnPressHdlr;
   _root.All_Hfr_Mc.btn_AuConOn_mc.onRelease = _root.All_Hfr_Mc.btn_AuConOn_mc.onReleaseOutside = fc_btn_HfpAuConOnReleaseHdlr;
   _root.All_Hfr_Mc.btn_AuConOff_mc.onPress = fc_btn_HfpAuConOffPressHdlr;
   _root.All_Hfr_Mc.btn_AuConOff_mc.onRelease = _root.All_Hfr_Mc.btn_AuConOff_mc.onReleaseOutside = fc_btn_HfpAuConOffReleaseHdlr;
   _root.All_Hfr_Mc.btn_blueTooOff_mc.onPress = fc_btn_HfpBtOffPressHdlr;
   _root.All_Hfr_Mc.btn_blueTooOff_mc.onRelease = _root.All_Hfr_Mc.btn_blueTooOff_mc.onReleaseOutside = fc_btn_HfpBtOffReleaseHdlr;
   _root.All_Hfr_Mc.btn_blueTooOn_mc.onPress = fc_btn_HfpBtOnPressHdlr;
   _root.All_Hfr_Mc.btn_blueTooOn_mc.onRelease = _root.All_Hfr_Mc.btn_blueTooOn_mc.onReleaseOutside = fc_btn_HfpBtOnReleaseHdlr;
   _root.All_Hfr_Mc.btn_default_mc.onPress = fc_btn_HfpDefaultPressHdlr;
   _root.All_Hfr_Mc.btn_default_mc.onRelease = _root.All_Hfr_Mc.btn_default_mc.onReleaseOutside = fc_btn_HfpDefaultReleaseHdlr;
   _root.All_Hfr_Mc.btn_connection_mc.onPress = fc_btn_HfpConnectPressHdlr;
   _root.All_Hfr_Mc.btn_connection_mc.onRelease = _root.All_Hfr_Mc.btn_connection_mc.onReleaseOutside = fc_btn_HfpConnectReleaseHdlr;
   _root.All_Hfr_Mc.btn_volume_mc.onPress = fc_btn_HfpVolSetPressHdlr;
   _root.All_Hfr_Mc.btn_volume_mc.onRelease = _root.All_Hfr_Mc.btn_volume_mc.onReleaseOutside = fc_btn_HfpVolSetReleaseHdlr;
   _root.All_Hfr_Mc.btn_headsFreeOff_mc.onPress = fc_btn_HfpHandsFreeOffPressHdlr;
   _root.All_Hfr_Mc.btn_headsFreeOff_mc.onRelease = _root.All_Hfr_Mc.btn_headsFreeOff_mc.onReleaseOutside = fc_btn_HfpHandsFreeOffReleaseHdlr;
   _root.All_Hfr_Mc.btn_headsFreeOn_mc.onPress = fc_btn_HfpHandsFreeOnPressHdlr;
   _root.All_Hfr_Mc.btn_headsFreeOn_mc.onRelease = _root.All_Hfr_Mc.btn_headsFreeOn_mc.onReleaseOutside = fc_btn_HfpHandsFreeOnReleaseHdlr;
   _root.All_Hfr_Mc.btn_AtPkOn_mc.onPress = fc_btn_HfpAtPkOnPressHdlr;
   _root.All_Hfr_Mc.btn_AtPkOn_mc.onRelease = _root.All_Hfr_Mc.btn_AtPkOn_mc.onReleaseOutside = fc_btn_HfpAtPkOnReleaseHdlr;
   _root.All_Hfr_Mc.btn_AtPkOff_mc.onPress = fc_btn_HfpAtPkOffPressHdlr;
   _root.All_Hfr_Mc.btn_AtPkOff_mc.onRelease = _root.All_Hfr_Mc.btn_AtPkOff_mc.onReleaseOutside = fc_btn_HfpAtPkOffReleaseHdlr;
   _root.All_Hfr_Mc.btn_srcBas_mc.onPress = fc_btn_HfpSrcBarPressHdlr;
   _root.All_Hfr_Mc.btn_scrBar_mc.onPress = fc_btn_NonPressHdlr;
   _root.All_Hfr_Mc.non_mc.onPress = fc_btn_NonPressHdlr;
}
function fc_com_HfrDelHdlr()
{
   delete _root.All_Hfr_Mc.btn_back_mc.onPress;
   delete _root.All_Hfr_Mc.btn_back_mc.onRelease;
   delete _root.All_Hfr_Mc.btn_back_mc.onReleaseOutside;
   delete _root.All_Hfr_Mc.btn_pagUp_mc.onPress;
   delete _root.All_Hfr_Mc.btn_pagUp_mc.onRelease;
   delete _root.All_Hfr_Mc.btn_pagUp_mc.onReleaseOutside;
   delete _root.All_Hfr_Mc.btn_pagDn_mc.onPress;
   delete _root.All_Hfr_Mc.btn_pagDn_mc.onRelease;
   delete _root.All_Hfr_Mc.btn_pagDn_mc.onReleaseOutside;
   delete _root.All_Hfr_Mc.btn_headsFreeOn_mc.onPress;
   delete _root.All_Hfr_Mc.btn_headsFreeOn_mc.onRelease;
   delete _root.All_Hfr_Mc.btn_headsFreeOn_mc.onReleaseOutside;
   delete _root.All_Hfr_Mc.btn_AuAnsOn_mc.onPress;
   delete _root.All_Hfr_Mc.btn_AuAnsOn_mc.onRelease;
   delete _root.All_Hfr_Mc.btn_AuAnsOn_mc.onReleaseOutside;
   delete _root.All_Hfr_Mc.btn_AuAnsOff_mc.onPress;
   delete _root.All_Hfr_Mc.btn_AuAnsOff_mc.onRelease;
   delete _root.All_Hfr_Mc.btn_AuAnsOff_mc.onReleaseOutside;
   delete _root.All_Hfr_Mc.btn_AuConOn_mc.onPress;
   delete _root.All_Hfr_Mc.btn_AuConOn_mc.onRelease;
   delete _root.All_Hfr_Mc.btn_AuConOn_mc.onReleaseOutside;
   delete _root.All_Hfr_Mc.btn_AuConOff_mc.onPress;
   delete _root.All_Hfr_Mc.btn_AuConOff_mc.onRelease;
   delete _root.All_Hfr_Mc.btn_AuConOff_mc.onReleaseOutside;
   delete _root.All_Hfr_Mc.btn_blueTooOff_mc.onPress;
   delete _root.All_Hfr_Mc.btn_blueTooOff_mc.onRelease;
   delete _root.All_Hfr_Mc.btn_blueTooOff_mc.onReleaseOutside;
   delete _root.All_Hfr_Mc.btn_blueTooOn_mc.onPress;
   delete _root.All_Hfr_Mc.btn_blueTooOn_mc.onRelease;
   delete _root.All_Hfr_Mc.btn_blueTooOn_mc.onReleaseOutside;
   delete _root.All_Hfr_Mc.btn_default_mc.onPress;
   delete _root.All_Hfr_Mc.btn_default_mc.onRelease;
   delete _root.All_Hfr_Mc.btn_default_mc.onReleaseOutside;
   delete _root.All_Hfr_Mc.btn_connection_mc.onPress;
   delete _root.All_Hfr_Mc.btn_connection_mc.onRelease;
   delete _root.All_Hfr_Mc.btn_connection_mc.onReleaseOutside;
   delete _root.All_Hfr_Mc.btn_volume_mc.onPress;
   delete _root.All_Hfr_Mc.btn_volume_mc.onRelease;
   delete _root.All_Hfr_Mc.btn_volume_mc.onReleaseOutside;
   delete _root.All_Hfr_Mc.btn_AtPkOn_mc.onPress;
   delete _root.All_Hfr_Mc.btn_AtPkOn_mc.onRelease;
   delete _root.All_Hfr_Mc.btn_AtPkOn_mc.onReleaseOutside;
   delete _root.All_Hfr_Mc.btn_AtPkOff_mc.onPress;
   delete _root.All_Hfr_Mc.btn_AtPkOff_mc.onRelease;
   delete _root.All_Hfr_Mc.btn_AtPkOff_mc.onReleaseOutside;
   delete _root.All_Hfr_Mc.btn_scrBas_mc.onPress;
   delete _root.All_Hfr_Mc.btn_scrBar_mc.onPress;
}
function fc_com_HfrUpdBtn()
{
   fc_com_SetBtn(_root.All_Hfr_Mc.btn_headsFreeOff_mc,Number(bf_sts_Hfr.STUP_HFR_BTN_HDFREOFF));
   fc_com_SetBtn(_root.All_Hfr_Mc.btn_headsFreeOn_mc,Number(bf_sts_Hfr.STUP_HFR_BTN_HDFREON));
   fc_com_SetBtn(_root.All_Hfr_Mc.btn_AuAnsOn_mc,Number(bf_sts_Hfr.STUP_HFR_BTN_AUTOANSON));
   fc_com_SetBtn(_root.All_Hfr_Mc.btn_AuAnsOff_mc,Number(bf_sts_Hfr.STUP_HFR_BTN_AUTOANSOFF));
   fc_com_SetBtn(_root.All_Hfr_Mc.btn_AuConOn_mc,Number(bf_sts_Hfr.STUP_HFR_BTN_AUTOCONON));
   fc_com_SetBtn(_root.All_Hfr_Mc.btn_AuConOff_mc,Number(bf_sts_Hfr.STUP_HFR_BTN_AUTOCONOFF));
   fc_com_SetBtn(_root.All_Hfr_Mc.btn_blueTooOff_mc,Number(bf_sts_Hfr.STUP_HFR_BTN_BTOFF));
   fc_com_SetBtn(_root.All_Hfr_Mc.btn_blueTooOn_mc,Number(bf_sts_Hfr.STUP_HFR_BTN_BTON));
   fc_com_SetBtn(_root.All_Hfr_Mc.btn_connection_mc,Number(bf_sts_Hfr.STUP_HFR_BTN_CONTION));
   fc_com_SetBtn(_root.All_Hfr_Mc.btn_volume_mc,Number(bf_sts_Hfr.STUP_HFR_BTN_VOMSET));
   fc_com_SetBtn(_root.All_Hfr_Mc.btn_pagUp_mc,Number(bf_sts_Hfr.STUP_HFR_BTN_PAGUP));
   fc_com_SetBtn(_root.All_Hfr_Mc.btn_pagDn_mc,Number(bf_sts_Hfr.STUP_HFR_BTN_PAGDN));
   fc_com_SetBtn(_root.All_Hfr_Mc.btn_AtPkOn_mc,Number(bf_sts_Hfr.STUP_HFR_BTN_PHBKON));
   fc_com_SetBtn(_root.All_Hfr_Mc.btn_AtPkOff_mc,Number(bf_sts_Hfr.STUP_HFR_BTN_PHBKOFF));
   fc_com_SetBtn(_root.All_Hfr_Mc.btn_default_mc,Number(bf_sts_Hfr.STUP_HFR_BTN_DEFAULT));
   fc_com_SetBtn(_root.All_Hfr_Mc.btn_back_mc,Number(bf_sts_Hfr.STUP_HFR_BTN_BACK));
}
function fc_com_HfrUpdSts()
{
   _root.All_Hfr_Mc.SetPhone_text.text = bf_sts_Hfr.STUP_HFR_STS_NAME;
   fc_com_HfrUpdStsStr();
}
function fc_com_HfrUpdStsStr()
{
   _root.All_Hfr_Mc.btn_connection_mc.btn_text.text = bf_sts_Hfr.STUP_HFR_STR_CONTION;
   _root.All_Hfr_Mc.btn_headsFreeOn_mc.btn_text.text = bf_sts_Hfr.STUP_HFR_STR_ON;
   _root.All_Hfr_Mc.btn_headsFreeOff_mc.btn_text.text = bf_sts_Hfr.STUP_HFR_STR_OFF;
   _root.All_Hfr_Mc.btn_AuAnsOn_mc.btn_text.text = bf_sts_Hfr.STUP_HFR_STR_ON;
   _root.All_Hfr_Mc.btn_AuAnsOff_mc.btn_text.text = bf_sts_Hfr.STUP_HFR_STR_OFF;
   _root.All_Hfr_Mc.btn_AuConOn_mc.btn_text.text = bf_sts_Hfr.STUP_HFR_STR_ON;
   _root.All_Hfr_Mc.btn_AuConOff_mc.btn_text.text = bf_sts_Hfr.STUP_HFR_STR_OFF;
   _root.All_Hfr_Mc.btn_blueTooOn_mc.btn_text.text = bf_sts_Hfr.STUP_HFR_STR_ON;
   _root.All_Hfr_Mc.btn_blueTooOff_mc.btn_text.text = bf_sts_Hfr.STUP_HFR_STR_OFF;
   _root.All_Hfr_Mc.btn_AtPkOn_mc.btn_text.text = bf_sts_Hfr.STUP_HFR_STR_ON;
   _root.All_Hfr_Mc.btn_AtPkOff_mc.btn_text.text = bf_sts_Hfr.STUP_HFR_STR_OFF;
   _root.All_Hfr_Mc.btn_volume_mc.btn_text.text = bf_sts_Hfr.STUP_HFR_STR_VOMSET;
   _root.All_Hfr_Mc.btn_default_mc.btn_text.text = bf_sts_Hfr.STUP_HFR_STR_DEFAULT;
   _root.All_Hfr_Mc.SetPreference_text.text = bf_sts_Hfr.STUP_HFR_STR_TTL;
   _root.All_Hfr_Mc.HandsFree_text.text = bf_sts_Hfr.STUP_HFR_STR_HFR;
   _root.All_Hfr_Mc.BlueTooth_text.text = bf_sts_Hfr.STUP_HFR_STR_BT;
   _root.All_Hfr_Mc.AuAnswer_text.text = bf_sts_Hfr.STUP_HFR_STR_AUTOANS1;
   _root.All_Hfr_Mc.AuAnswer_text1.text = bf_sts_Hfr.STUP_HFR_STR_AUTOANS2;
   _root.All_Hfr_Mc.AuAnswer_text2.text = bf_sts_Hfr.STUP_HFR_STR_AUTOANS3;
   _root.All_Hfr_Mc.AuConnect_text.text = bf_sts_Hfr.STUP_HFR_STR_AUTOCNT1;
   _root.All_Hfr_Mc.AuConnect_text1.text = bf_sts_Hfr.STUP_HFR_STR_AUTOCNT2;
   _root.All_Hfr_Mc.AuConnect_text2.text = bf_sts_Hfr.STUP_HFR_STR_AUTOCNT3;
   _root.All_Hfr_Mc.AutoPb_text.text = bf_sts_Hfr.STUP_HFR_STR_AUTOPBKTRS1;
   _root.All_Hfr_Mc.AutoPb_text1.text = bf_sts_Hfr.STUP_HFR_STR_AUTOPBKTRS2;
   _root.All_Hfr_Mc.AutoPb_text2.text = bf_sts_Hfr.STUP_HFR_STR_AUTOPBKTRS3;
}
_root.Av_Mult_Mc.time_mc._y = N_TIME_POS_Y;
_root.All_Hfr_Mc._x = 0;
