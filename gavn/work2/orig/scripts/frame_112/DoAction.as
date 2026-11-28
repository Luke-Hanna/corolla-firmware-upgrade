function fc_com_Sec1SetHdlr()
{
   _root.Sec_Mc.btn_num0_mc.onPress = fc_btn_SecNum0PressHdlr;
   _root.Sec_Mc.btn_num0_mc.onRelease = fc_btn_SecNum0ReleaseHdlr;
   _root.Sec_Mc.btn_num0_mc.onReleaseOutside = fc_btn_SecNum0ReleaseHdlr;
   _root.Sec_Mc.btn_num1_mc.onPress = fc_btn_SecNum1PressHdlr;
   _root.Sec_Mc.btn_num1_mc.onRelease = fc_btn_SecNum1ReleaseHdlr;
   _root.Sec_Mc.btn_num1_mc.onReleaseOutside = fc_btn_SecNum1ReleaseHdlr;
   _root.Sec_Mc.btn_num2_mc.onPress = fc_btn_SecNum2PressHdlr;
   _root.Sec_Mc.btn_num2_mc.onRelease = fc_btn_SecNum2ReleaseHdlr;
   _root.Sec_Mc.btn_num2_mc.onReleaseOutside = fc_btn_SecNum2ReleaseHdlr;
   _root.Sec_Mc.btn_num3_mc.onPress = fc_btn_SecNum3PressHdlr;
   _root.Sec_Mc.btn_num3_mc.onRelease = fc_btn_SecNum3ReleaseHdlr;
   _root.Sec_Mc.btn_num3_mc.onReleaseOutside = fc_btn_SecNum3ReleaseHdlr;
   _root.Sec_Mc.btn_num4_mc.onPress = fc_btn_SecNum4PressHdlr;
   _root.Sec_Mc.btn_num4_mc.onRelease = fc_btn_SecNum4ReleaseHdlr;
   _root.Sec_Mc.btn_num4_mc.onReleaseOutside = fc_btn_SecNum4ReleaseHdlr;
   _root.Sec_Mc.btn_num5_mc.onPress = fc_btn_SecNum5PressHdlr;
   _root.Sec_Mc.btn_num5_mc.onRelease = fc_btn_SecNum5ReleaseHdlr;
   _root.Sec_Mc.btn_num5_mc.onReleaseOutside = fc_btn_SecNum5ReleaseHdlr;
   _root.Sec_Mc.btn_num6_mc.onPress = fc_btn_SecNum6PressHdlr;
   _root.Sec_Mc.btn_num6_mc.onRelease = fc_btn_SecNum6ReleaseHdlr;
   _root.Sec_Mc.btn_num6_mc.onReleaseOutside = fc_btn_SecNum6ReleaseHdlr;
   _root.Sec_Mc.btn_num7_mc.onPress = fc_btn_SecNum7PressHdlr;
   _root.Sec_Mc.btn_num7_mc.onRelease = fc_btn_SecNum7ReleaseHdlr;
   _root.Sec_Mc.btn_num7_mc.onReleaseOutside = fc_btn_SecNum7ReleaseHdlr;
   _root.Sec_Mc.btn_num8_mc.onPress = fc_btn_SecNum8PressHdlr;
   _root.Sec_Mc.btn_num8_mc.onRelease = fc_btn_SecNum8ReleaseHdlr;
   _root.Sec_Mc.btn_num8_mc.onReleaseOutside = fc_btn_SecNum8ReleaseHdlr;
   _root.Sec_Mc.btn_num9_mc.onPress = fc_btn_SecNum9PressHdlr;
   _root.Sec_Mc.btn_num9_mc.onRelease = fc_btn_SecNum9ReleaseHdlr;
   _root.Sec_Mc.btn_num9_mc.onReleaseOutside = fc_btn_SecNum9ReleaseHdlr;
   _root.Sec_Mc.btn_numbs_mc.onPress = fc_btn_SecBsPressHdlr;
   _root.Sec_Mc.btn_numbs_mc.onRelease = fc_btn_SecBsReleaseHdlr;
   _root.Sec_Mc.btn_numbs_mc.onReleaseOutside = fc_btn_SecBsReleaseHdlr;
   _root.Sec_Mc.btn_numdon_mc.onPress = fc_btn_SecDonPressHdlr;
   _root.Sec_Mc.btn_numdon_mc.onRelease = fc_btn_SecDonReleaseHdlr;
   _root.Sec_Mc.btn_numdon_mc.onReleaseOutside = fc_btn_SecDonReleaseHdlr;
   _root.Sec_Mc.btn_back_mc.onPress = fc_btn_SecBckPressHdlr;
   _root.Sec_Mc.btn_back_mc.onRelease = fc_btn_SecBckReleaseHdlr;
   _root.Sec_Mc.btn_back_mc.onReleaaseOutside = fc_btn_SecBckReleaseHdlr;
   _root.Sec_Mc.non_mc.onPress = fc_btn_NonPressHdlr;
}
function fc_com_Sec1DelHdlr()
{
   _root.tsw_inp = null;
   delete _root.Sec_Mc.btn_num0_mc.onPress;
   delete _root.Sec_Mc.btn_num0_mc.onRelease;
   delete _root.Sec_Mc.btn_num0_mc.onReleaseOutside;
   delete _root.Sec_Mc.btn_num1_mc.onPress;
   delete _root.Sec_Mc.btn_num1_mc.onRelease;
   delete _root.Sec_Mc.btn_num1_mc.onReleaseOutside;
   delete _root.Sec_Mc.btn_num2_mc.onPress;
   delete _root.Sec_Mc.btn_num2_mc.onRelease;
   delete _root.Sec_Mc.btn_num2_mc.onReleaseOutside;
   delete _root.Sec_Mc.btn_num3_mc.onPress;
   delete _root.Sec_Mc.btn_num3_mc.onRelease;
   delete _root.Sec_Mc.btn_num3_mc.onReleaseOutside;
   delete _root.Sec_Mc.btn_num4_mc.onPress;
   delete _root.Sec_Mc.btn_num4_mc.onRelease;
   delete _root.Sec_Mc.btn_num4_mc.onReleaseOutside;
   delete _root.Sec_Mc.btn_num5_mc.onPress;
   delete _root.Sec_Mc.btn_num5_mc.onRelease;
   delete _root.Sec_Mc.btn_num5_mc.onReleaseOutside;
   delete _root.Sec_Mc.btn_num6_mc.onPress;
   delete _root.Sec_Mc.btn_num6_mc.onRelease;
   delete _root.Sec_Mc.btn_num6_mc.onReleaseOutside;
   delete _root.Sec_Mc.btn_num7_mc.onPress;
   delete _root.Sec_Mc.btn_num7_mc.onRelease;
   delete _root.Sec_Mc.btn_num7_mc.onReleaseOutside;
   delete _root.Sec_Mc.btn_num8_mc.onPress;
   delete _root.Sec_Mc.btn_num8_mc.onRelease;
   delete _root.Sec_Mc.btn_num8_mc.onReleaseOutside;
   delete _root.Sec_Mc.btn_num9_mc.onPress;
   delete _root.Sec_Mc.btn_num9_mc.onRelease;
   delete _root.Sec_Mc.btn_num9_mc.onReleaseOutside;
   delete _root.Sec_Mc.btn_numbs_mc.onPress;
   delete _root.Sec_Mc.btn_numbs_mc.onRelease;
   delete _root.Sec_Mc.btn_numbs_mc.onReleaseOutside;
   delete _root.Sec_Mc.btn_numdon_mc.onPress;
   delete _root.Sec_Mc.btn_numdon_mc.onRelease;
   delete _root.Sec_Mc.btn_numdon_mc.onReleaseOutside;
   delete _root.Sec_Mc.btn_back_mc.onPress;
   delete _root.Sec_Mc.btn_back_mc.onRelease;
   delete _root.Sec_Mc.btn_back_mc.onReleaaseOutside;
   delete _root.Sec_Mc.non_mc.onPress;
}
function fc_com_Sec1UpdSts()
{
   fc_com_SetBtn(_root.Sec_Mc.btn_num0_mc,Number(bf_sts_Sec1.STUP_SEC_BTN_0));
   fc_com_SetBtn(_root.Sec_Mc.btn_num1_mc,Number(bf_sts_Sec1.STUP_SEC_BTN_1));
   fc_com_SetBtn(_root.Sec_Mc.btn_num2_mc,Number(bf_sts_Sec1.STUP_SEC_BTN_2));
   fc_com_SetBtn(_root.Sec_Mc.btn_num3_mc,Number(bf_sts_Sec1.STUP_SEC_BTN_3));
   fc_com_SetBtn(_root.Sec_Mc.btn_num4_mc,Number(bf_sts_Sec1.STUP_SEC_BTN_4));
   fc_com_SetBtn(_root.Sec_Mc.btn_num5_mc,Number(bf_sts_Sec1.STUP_SEC_BTN_5));
   fc_com_SetBtn(_root.Sec_Mc.btn_num6_mc,Number(bf_sts_Sec1.STUP_SEC_BTN_6));
   fc_com_SetBtn(_root.Sec_Mc.btn_num7_mc,Number(bf_sts_Sec1.STUP_SEC_BTN_7));
   fc_com_SetBtn(_root.Sec_Mc.btn_num8_mc,Number(bf_sts_Sec1.STUP_SEC_BTN_8));
   fc_com_SetBtn(_root.Sec_Mc.btn_num9_mc,Number(bf_sts_Sec1.STUP_SEC_BTN_9));
   fc_com_SetBtn(_root.Sec_Mc.btn_numbs_mc,Number(bf_sts_Sec1.STUP_SEC_BTN_BS));
   fc_com_SetBtn(_root.Sec_Mc.btn_numdon_mc,Number(bf_sts_Sec1.STUP_SEC_BTN_DONE));
   _root.Sec_Mc.NUM_Text.text = bf_sts_Sec1.STUP_SEC_STS_CODE;
   _root.Sec_Mc.btn_num0_mc.btn_text.text = bf_sts_Sec1.STUP_SEC_STR_BTN0;
   _root.Sec_Mc.btn_num1_mc.btn_text.text = bf_sts_Sec1.STUP_SEC_STR_BTN1;
   _root.Sec_Mc.btn_num2_mc.btn_text.text = bf_sts_Sec1.STUP_SEC_STR_BTN2;
   _root.Sec_Mc.btn_num3_mc.btn_text.text = bf_sts_Sec1.STUP_SEC_STR_BTN3;
   _root.Sec_Mc.btn_num4_mc.btn_text.text = bf_sts_Sec1.STUP_SEC_STR_BTN4;
   _root.Sec_Mc.btn_num5_mc.btn_text.text = bf_sts_Sec1.STUP_SEC_STR_BTN5;
   _root.Sec_Mc.btn_num6_mc.btn_text.text = bf_sts_Sec1.STUP_SEC_STR_BTN6;
   _root.Sec_Mc.btn_num7_mc.btn_text.text = bf_sts_Sec1.STUP_SEC_STR_BTN7;
   _root.Sec_Mc.btn_num8_mc.btn_text.text = bf_sts_Sec1.STUP_SEC_STR_BTN8;
   _root.Sec_Mc.btn_num9_mc.btn_text.text = bf_sts_Sec1.STUP_SEC_STR_BTN9;
   _root.Sec_Mc.btn_numdon_mc.btn_text.text = bf_sts_Sec1.STUP_SEC_STR_BTNDONE;
   _root.Sec_Mc.Sec_Title_Text.text = bf_sts_Sec1.STUP_SEC_STR_TTL;
   _root.Sec_Mc.MSG_Text.text = bf_sts_Sec1.STUP_SEC_STR_MSG;
}
function fc_com_Sec2SetHdlr()
{
   _root.Sec_Mc.btn_num0_mc.onPress = fc_btn_SecNum0PressHdlr;
   _root.Sec_Mc.btn_num0_mc.onRelease = fc_btn_SecNum0ReleaseHdlr;
   _root.Sec_Mc.btn_num0_mc.onReleaseOutside = fc_btn_SecNum0ReleaseHdlr;
   _root.Sec_Mc.btn_num1_mc.onPress = fc_btn_SecNum1PressHdlr;
   _root.Sec_Mc.btn_num1_mc.onRelease = fc_btn_SecNum1ReleaseHdlr;
   _root.Sec_Mc.btn_num1_mc.onReleaseOutside = fc_btn_SecNum1ReleaseHdlr;
   _root.Sec_Mc.btn_num2_mc.onPress = fc_btn_SecNum2PressHdlr;
   _root.Sec_Mc.btn_num2_mc.onRelease = fc_btn_SecNum2ReleaseHdlr;
   _root.Sec_Mc.btn_num2_mc.onReleaseOutside = fc_btn_SecNum2ReleaseHdlr;
   _root.Sec_Mc.btn_num3_mc.onPress = fc_btn_SecNum3PressHdlr;
   _root.Sec_Mc.btn_num3_mc.onRelease = fc_btn_SecNum3ReleaseHdlr;
   _root.Sec_Mc.btn_num3_mc.onReleaseOutside = fc_btn_SecNum3ReleaseHdlr;
   _root.Sec_Mc.btn_num4_mc.onPress = fc_btn_SecNum4PressHdlr;
   _root.Sec_Mc.btn_num4_mc.onRelease = fc_btn_SecNum4ReleaseHdlr;
   _root.Sec_Mc.btn_num4_mc.onReleaseOutside = fc_btn_SecNum4ReleaseHdlr;
   _root.Sec_Mc.btn_num5_mc.onPress = fc_btn_SecNum5PressHdlr;
   _root.Sec_Mc.btn_num5_mc.onRelease = fc_btn_SecNum5ReleaseHdlr;
   _root.Sec_Mc.btn_num5_mc.onReleaseOutside = fc_btn_SecNum5ReleaseHdlr;
   _root.Sec_Mc.btn_num6_mc.onPress = fc_btn_SecNum6PressHdlr;
   _root.Sec_Mc.btn_num6_mc.onRelease = fc_btn_SecNum6ReleaseHdlr;
   _root.Sec_Mc.btn_num6_mc.onReleaseOutside = fc_btn_SecNum6ReleaseHdlr;
   _root.Sec_Mc.btn_num7_mc.onPress = fc_btn_SecNum7PressHdlr;
   _root.Sec_Mc.btn_num7_mc.onRelease = fc_btn_SecNum7ReleaseHdlr;
   _root.Sec_Mc.btn_num7_mc.onReleaseOutside = fc_btn_SecNum7ReleaseHdlr;
   _root.Sec_Mc.btn_num8_mc.onPress = fc_btn_SecNum8PressHdlr;
   _root.Sec_Mc.btn_num8_mc.onRelease = fc_btn_SecNum8ReleaseHdlr;
   _root.Sec_Mc.btn_num8_mc.onReleaseOutside = fc_btn_SecNum8ReleaseHdlr;
   _root.Sec_Mc.btn_num9_mc.onPress = fc_btn_SecNum9PressHdlr;
   _root.Sec_Mc.btn_num9_mc.onRelease = fc_btn_SecNum9ReleaseHdlr;
   _root.Sec_Mc.btn_num9_mc.onReleaseOutside = fc_btn_SecNum9ReleaseHdlr;
   _root.Sec_Mc.btn_numbs_mc.onPress = fc_btn_SecBsPressHdlr;
   _root.Sec_Mc.btn_numbs_mc.onRelease = fc_btn_SecBsReleaseHdlr;
   _root.Sec_Mc.btn_numbs_mc.onReleaseOutside = fc_btn_SecBsReleaseHdlr;
   _root.Sec_Mc.btn_numdon_mc.onPress = fc_btn_SecDonPressHdlr;
   _root.Sec_Mc.btn_numdon_mc.onRelease = fc_btn_SecDonReleaseHdlr;
   _root.Sec_Mc.btn_numdon_mc.onReleaseOutside = fc_btn_SecDonReleaseHdlr;
   _root.Sec_Mc.non_mc.onPress = fc_btn_NonPressHdlr;
}
function fc_com_Sec2DelHdlr()
{
   _root.tsw_inp = null;
   delete _root.Sec_Mc.btn_num0_mc.onPress;
   delete _root.Sec_Mc.btn_num0_mc.onRelease;
   delete _root.Sec_Mc.btn_num0_mc.onReleaseOutside;
   delete _root.Sec_Mc.btn_num1_mc.onPress;
   delete _root.Sec_Mc.btn_num1_mc.onRelease;
   delete _root.Sec_Mc.btn_num1_mc.onReleaseOutside;
   delete _root.Sec_Mc.btn_num2_mc.onPress;
   delete _root.Sec_Mc.btn_num2_mc.onRelease;
   delete _root.Sec_Mc.btn_num2_mc.onReleaseOutside;
   delete _root.Sec_Mc.btn_num3_mc.onPress;
   delete _root.Sec_Mc.btn_num3_mc.onRelease;
   delete _root.Sec_Mc.btn_num3_mc.onReleaseOutside;
   delete _root.Sec_Mc.btn_num4_mc.onPress;
   delete _root.Sec_Mc.btn_num4_mc.onRelease;
   delete _root.Sec_Mc.btn_num4_mc.onReleaseOutside;
   delete _root.Sec_Mc.btn_num5_mc.onPress;
   delete _root.Sec_Mc.btn_num5_mc.onRelease;
   delete _root.Sec_Mc.btn_num5_mc.onReleaseOutside;
   delete _root.Sec_Mc.btn_num6_mc.onPress;
   delete _root.Sec_Mc.btn_num6_mc.onRelease;
   delete _root.Sec_Mc.btn_num6_mc.onReleaseOutside;
   delete _root.Sec_Mc.btn_num7_mc.onPress;
   delete _root.Sec_Mc.btn_num7_mc.onRelease;
   delete _root.Sec_Mc.btn_num7_mc.onReleaseOutside;
   delete _root.Sec_Mc.btn_num8_mc.onPress;
   delete _root.Sec_Mc.btn_num8_mc.onRelease;
   delete _root.Sec_Mc.btn_num8_mc.onReleaseOutside;
   delete _root.Sec_Mc.btn_num9_mc.onPress;
   delete _root.Sec_Mc.btn_num9_mc.onRelease;
   delete _root.Sec_Mc.btn_num9_mc.onReleaseOutside;
   delete _root.Sec_Mc.btn_numbs_mc.onPress;
   delete _root.Sec_Mc.btn_numbs_mc.onRelease;
   delete _root.Sec_Mc.btn_numbs_mc.onReleaseOutside;
   delete _root.Sec_Mc.btn_numdon_mc.onPress;
   delete _root.Sec_Mc.btn_numdon_mc.onRelease;
   delete _root.Sec_Mc.btn_numdon_mc.onReleaseOutside;
   delete _root.Sec_Mc.non_mc.onPress;
}
function fc_com_Sec2UpdSts()
{
   fc_com_SetBtn(_root.Sec_Mc.btn_num0_mc,Number(bf_sts_Sec2.STUP_MST_BTN_0));
   fc_com_SetBtn(_root.Sec_Mc.btn_num1_mc,Number(bf_sts_Sec2.STUP_MST_BTN_1));
   fc_com_SetBtn(_root.Sec_Mc.btn_num2_mc,Number(bf_sts_Sec2.STUP_MST_BTN_2));
   fc_com_SetBtn(_root.Sec_Mc.btn_num3_mc,Number(bf_sts_Sec2.STUP_MST_BTN_3));
   fc_com_SetBtn(_root.Sec_Mc.btn_num4_mc,Number(bf_sts_Sec2.STUP_MST_BTN_4));
   fc_com_SetBtn(_root.Sec_Mc.btn_num5_mc,Number(bf_sts_Sec2.STUP_MST_BTN_5));
   fc_com_SetBtn(_root.Sec_Mc.btn_num6_mc,Number(bf_sts_Sec2.STUP_MST_BTN_6));
   fc_com_SetBtn(_root.Sec_Mc.btn_num7_mc,Number(bf_sts_Sec2.STUP_MST_BTN_7));
   fc_com_SetBtn(_root.Sec_Mc.btn_num8_mc,Number(bf_sts_Sec2.STUP_MST_BTN_8));
   fc_com_SetBtn(_root.Sec_Mc.btn_num9_mc,Number(bf_sts_Sec2.STUP_MST_BTN_9));
   fc_com_SetBtn(_root.Sec_Mc.btn_numbs_mc,Number(bf_sts_Sec2.STUP_MST_BTN_BS));
   fc_com_SetBtn(_root.Sec_Mc.btn_numdon_mc,Number(bf_sts_Sec2.STUP_MST_BTN_DONE));
   _root.Sec_Mc.NUM_Text.text = bf_sts_Sec2.STUP_MST_STS_CODE;
   _root.Sec_Mc.btn_num0_mc.btn_text.text = bf_sts_Sec2.STUP_MST_STR_BTN0;
   _root.Sec_Mc.btn_num1_mc.btn_text.text = bf_sts_Sec2.STUP_MST_STR_BTN1;
   _root.Sec_Mc.btn_num2_mc.btn_text.text = bf_sts_Sec2.STUP_MST_STR_BTN2;
   _root.Sec_Mc.btn_num3_mc.btn_text.text = bf_sts_Sec2.STUP_MST_STR_BTN3;
   _root.Sec_Mc.btn_num4_mc.btn_text.text = bf_sts_Sec2.STUP_MST_STR_BTN4;
   _root.Sec_Mc.btn_num5_mc.btn_text.text = bf_sts_Sec2.STUP_MST_STR_BTN5;
   _root.Sec_Mc.btn_num6_mc.btn_text.text = bf_sts_Sec2.STUP_MST_STR_BTN6;
   _root.Sec_Mc.btn_num7_mc.btn_text.text = bf_sts_Sec2.STUP_MST_STR_BTN7;
   _root.Sec_Mc.btn_num8_mc.btn_text.text = bf_sts_Sec2.STUP_MST_STR_BTN8;
   _root.Sec_Mc.btn_num9_mc.btn_text.text = bf_sts_Sec2.STUP_MST_STR_BTN9;
   _root.Sec_Mc.btn_numdon_mc.btn_text.text = bf_sts_Sec2.STUP_MST_STR_BTNDONE;
   _root.Sec_Mc.Sec_Title_Text.text = bf_sts_Sec2.STUP_MST_STR_TTL;
   _root.Sec_Mc.MSG_Text.text = bf_sts_Sec2.STUP_MST_STR_MSG;
}
function fc_com_Sec3SetHdlr()
{
   _root.Sec_Mc.hide_mc.onPress = fc_btn_SecHidPressHdlr;
   _root.Sec_Mc.non_mc.onPress = fc_btn_NonPressHdlr;
}
function fc_com_Sec3DelHdlr()
{
   _root.tsw_inp = null;
   delete _root.Sec_Mc.non_mc.onPress;
}
function fc_com_Sec3UpdSts()
{
   _root.Sec_Mc.Sec_Title_Text.text = bf_sts_Sec3.STUP_NOSEC_STR_TTL;
   _root.Sec_Mc.MSG_Text.text = bf_sts_Sec3.STUP_NOSEC_STR_MSG;
}
_root.Sec_All_Mc._x = 0;
_root.Av_Mult_Mc._x = 0;
_root.Sec_All_Mc._x = 0;
_root.Av_Mult_Mc._x = 0;
_root.Sec_All_Mc._x = 0;
_root.Av_Mult_Mc._x = 0;
