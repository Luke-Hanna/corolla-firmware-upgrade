function fc_com_AgrTopSetHdlr()
{
   _root.Agree_All_Mc.btn_language_mc.onPress = fc_btn_AgrLngSelPressHdlr;
   _root.Agree_All_Mc.btn_language_mc.onRelease = fc_btn_AgrLngSelReleaseHdlr;
   _root.Agree_All_Mc.btn_language_mc.onReleaseOutside = fc_btn_AgrLngSelReleaseHdlr;
   _root.Agree_All_Mc.btn_language_mc.tdn = OFF;
   _root.Agree_All_Mc.btn_iagree_mc.onPress = fc_btn_AgrAgrPressHdlr;
   _root.Agree_All_Mc.btn_iagree_mc.onRelease = fc_btn_AgrAgrReleaseHdlr;
   _root.Agree_All_Mc.btn_iagree_mc.onReleaseOutside = fc_btn_AgrAgrReleaseHdlr;
   _root.Agree_All_Mc.btn_iagree_mc.tdn = OFF;
   _root.Agree_All_Mc.non_mc.onPress = fc_btn_NonPressHdlr;
}
function fc_com_AgrTopDelHdlr()
{
   _root.tsw_inp = null;
   delete _root.Agree_All_Mc.btn_language_mc.onPress;
   delete _root.Agree_All_Mc.btn_language_mc.onRelease;
   delete _root.Agree_All_Mc.btn_language_mc.onReleaseOutside;
   delete _root.Agree_All_Mc.btn_iagree_mc.onPress;
   delete _root.Agree_All_Mc.btn_iagree_mc.onRelease;
   delete _root.Agree_All_Mc.btn_iagree_mc.onReleaseOutside;
}
function fc_com_AgrTopUpdSts()
{
   fc_com_SetBtn(_root.Agree_All_Mc.btn_language_mc,Number(bf_sts_AgrTop.STUP_AGRTOP_BTN_LNG));
   if(Number(bf_sts_AgrTop.STUP_AGRTOP_BTN_LNG) == DRW_BTNATR_NONE)
   {
      _root.Agree_All_Mc.SkinChg_language_mc.gotoAndStop(1);
   }
   else
   {
      _root.Agree_All_Mc.SkinChg_language_mc.gotoAndStop(2);
   }
   fc_com_SetBtn(_root.Agree_All_Mc.btn_iagree_mc,Number(bf_sts_AgrTop.STUP_AGRTOP_BTN_AGR));
   _root.Agree_All_Mc.btn_language_mc.btn_text.text = bf_sts_AgrTop.STUP_AGRTOP_STR_BTNLNG;
   _root.Agree_All_Mc.btn_iagree_mc.btn_text.text = bf_sts_AgrTop.STUP_AGRTOP_STR_BTNAGR;
   _root.Agree_All_Mc.agr_cau1_text.text = bf_sts_AgrTop.STUP_AGRTOP_STR_CAU1;
   _root.Agree_All_Mc.agr_cau2_text.text = bf_sts_AgrTop.STUP_AGRTOP_STR_CAU2;
   _root.Agree_All_Mc.agr_cau3_text.text = bf_sts_AgrTop.STUP_AGRTOP_STR_CAU3;
   _root.Agree_All_Mc.agr_cau4_text.text = bf_sts_AgrTop.STUP_AGRTOP_STR_CAU4;
   _root.Agree_All_Mc.agr_cau5_text.text = bf_sts_AgrTop.STUP_AGRTOP_STR_CAU5;
   _root.Agree_All_Mc.agr_cau6_text.text = bf_sts_AgrTop.STUP_AGRTOP_STR_CAU6;
   _root.Agree_All_Mc.agr_cau7_text.text = bf_sts_AgrTop.STUP_AGRTOP_STR_CAU7;
   _root.Agree_All_Mc.agr_cau8_text.text = bf_sts_AgrTop.STUP_AGRTOP_STR_CAU8;
   _root.Agree_All_Mc.agr_title_text.text = bf_sts_AgrTop.STUP_AGRTOP_STR_TTLBAS;
}
function fc_com_AgrLnaSetHdlr()
{
   _root.Agree_All_Mc.btn_back_mc.onPress = fc_btn_AgrBckPressHdlr;
   _root.Agree_All_Mc.btn_back_mc.onRelease = fc_btn_AgrBckReleaseHdlr;
   _root.Agree_All_Mc.btn_back_mc.onReleaseOutside = fc_btn_AgrBckReleaseHdlr;
   _root.Agree_All_Mc.btn_back_mc.tdn = OFF;
   _root.Agree_All_Mc.btn_language1_mc.onPress = fc_btn_AgrLng1PressHdlr;
   _root.Agree_All_Mc.btn_language1_mc.onRelease = fc_btn_AgrLng1ReleaseHdlr;
   _root.Agree_All_Mc.btn_language1_mc.onReleaseOutside = fc_btn_AgrLng1ReleaseHdlr;
   _root.Agree_All_Mc.btn_language1_mc.tdn = OFF;
   _root.Agree_All_Mc.btn_language2_mc.onPress = fc_btn_AgrLng2PressHdlr;
   _root.Agree_All_Mc.btn_language2_mc.onRelease = fc_btn_AgrLng2ReleaseHdlr;
   _root.Agree_All_Mc.btn_language2_mc.onReleaseOutside = fc_btn_AgrLng2ReleaseHdlr;
   _root.Agree_All_Mc.btn_language2_mc.tdn = OFF;
   _root.Agree_All_Mc.btn_language3_mc.onPress = fc_btn_AgrLng3PressHdlr;
   _root.Agree_All_Mc.btn_language3_mc.onRelease = fc_btn_AgrLng3ReleaseHdlr;
   _root.Agree_All_Mc.btn_language3_mc.onReleaseOutside = fc_btn_AgrLng3ReleaseHdlr;
   _root.Agree_All_Mc.btn_language3_mc.tdn = OFF;
   _root.Agree_All_Mc.non_mc.onPress = fc_btn_NonPressHdlr;
}
function fc_com_AgrLnaDelHdlr()
{
   _root.tsw_inp = null;
   delete _root.Agree_All_Mc.btn_back_mc.onPress;
   delete _root.Agree_All_Mc.btn_back_mc.onRelease;
   delete _root.Agree_All_Mc.btn_back_mc.onReleaseOutside;
   delete _root.Agree_All_Mc.btn_language1_mc.onPress;
   delete _root.Agree_All_Mc.btn_language1_mc.onRelease;
   delete _root.Agree_All_Mc.btn_language1_mc.onReleaseOutside;
   delete _root.Agree_All_Mc.btn_language2_mc.onPress;
   delete _root.Agree_All_Mc.btn_language2_mc.onRelease;
   delete _root.Agree_All_Mc.btn_language2_mc.onReleaseOutside;
   delete _root.Agree_All_Mc.btn_language3_mc.onPress;
   delete _root.Agree_All_Mc.btn_language3_mc.onRelease;
   delete _root.Agree_All_Mc.btn_language3_mc.onReleaseOutside;
   delete _root.Agree_All_Mc.non_mc.onPress;
}
function fc_com_AgrLnaUpdSts()
{
   fc_com_SetBtn(_root.Agree_All_Mc.btn_back_mc,Number(bf_sts_AgrLna.STUP_AGRLNA_BTN_BACK));
   fc_com_SetBtn(_root.Agree_All_Mc.btn_language1_mc,Number(bf_sts_AgrLna.STUP_AGRLNA_BTN_LNG1));
   fc_com_SetBtn(_root.Agree_All_Mc.btn_language2_mc,Number(bf_sts_AgrLna.STUP_AGRLNA_BTN_LNG2));
   fc_com_SetBtn(_root.Agree_All_Mc.btn_language3_mc,Number(bf_sts_AgrLna.STUP_AGRLNA_BTN_LNG3));
   _root.Agree_All_Mc.ind_icon1.gotoAndStop(Number(bf_sts_AgrLna.STUP_AGRLNA_STS_BTNLNG1) + 1);
   _root.Agree_All_Mc.ind_icon2.gotoAndStop(Number(bf_sts_AgrLna.STUP_AGRLNA_STS_BTNLNG2) + 1);
   _root.Agree_All_Mc.ind_icon3.gotoAndStop(Number(bf_sts_AgrLna.STUP_AGRLNA_STS_BTNLNG3) + 1);
   _root.Agree_All_Mc.btn_language1_mc.btn_text.text = bf_sts_AgrLna.STUP_AGRLNA_STR_BTNLNG1;
   _root.Agree_All_Mc.btn_language2_mc.btn_text.text = bf_sts_AgrLna.STUP_AGRLNA_STR_BTNLNG2;
   _root.Agree_All_Mc.btn_language3_mc.btn_text.text = bf_sts_AgrLna.STUP_AGRLNA_STR_BTNLNG3;
   _root.Agree_All_Mc.agr_title_text.text = bf_sts_AgrLna.STUP_AGRLNA_STR_TTLBAS;
}
function fc_com_AgrLe1SetHdlr()
{
   _root.Agree_All_Mc.btn_back_mc.onPress = fc_btn_AgrBckPressHdlr;
   _root.Agree_All_Mc.btn_back_mc.onRelease = fc_btn_AgrBckReleaseHdlr;
   _root.Agree_All_Mc.btn_back_mc.onReleaseOutside = fc_btn_AgrBckReleaseHdlr;
   _root.Agree_All_Mc.btn_back_mc.tdn = OFF;
   _root.Agree_All_Mc.btn_up_mc.onPress = fc_btn_AgrPupPressHdlr;
   _root.Agree_All_Mc.btn_up_mc.onRelease = fc_btn_AgrPupReleaseHdlr;
   _root.Agree_All_Mc.btn_up_mc.onReleaseOutside = fc_btn_AgrPupReleaseHdlr;
   _root.Agree_All_Mc.btn_up_mc.tdn = OFF;
   _root.Agree_All_Mc.btn_dn_mc.onPress = fc_btn_AgrPdnPressHdlr;
   _root.Agree_All_Mc.btn_dn_mc.onRelease = fc_btn_AgrPdnReleaseHdlr;
   _root.Agree_All_Mc.btn_dn_mc.onReleaseOutside = fc_btn_AgrPdnReleaseHdlr;
   _root.Agree_All_Mc.btn_dn_mc.tdn = OFF;
   _root.Agree_All_Mc.btn_language1_mc.onPress = fc_btn_AgrLng1PressHdlr;
   _root.Agree_All_Mc.btn_language1_mc.onRelease = fc_btn_AgrLng1ReleaseHdlr;
   _root.Agree_All_Mc.btn_language1_mc.onReleaseOutside = fc_btn_AgrLng1ReleaseHdlr;
   _root.Agree_All_Mc.btn_language1_mc.tdn = OFF;
   _root.Agree_All_Mc.btn_language2_mc.onPress = fc_btn_AgrLng2PressHdlr;
   _root.Agree_All_Mc.btn_language2_mc.onRelease = fc_btn_AgrLng2ReleaseHdlr;
   _root.Agree_All_Mc.btn_language2_mc.onReleaseOutside = fc_btn_AgrLng2ReleaseHdlr;
   _root.Agree_All_Mc.btn_language2_mc.tdn = OFF;
   _root.Agree_All_Mc.btn_language3_mc.onPress = fc_btn_AgrLng3PressHdlr;
   _root.Agree_All_Mc.btn_language3_mc.onRelease = fc_btn_AgrLng3ReleaseHdlr;
   _root.Agree_All_Mc.btn_language3_mc.onReleaseOutside = fc_btn_AgrLng3ReleaseHdlr;
   _root.Agree_All_Mc.btn_language3_mc.tdn = OFF;
   _root.Agree_All_Mc.btn_language4_mc.onPress = fc_btn_AgrLng4PressHdlr;
   _root.Agree_All_Mc.btn_language4_mc.onRelease = fc_btn_AgrLng4ReleaseHdlr;
   _root.Agree_All_Mc.btn_language4_mc.onReleaseOutside = fc_btn_AgrLng4ReleaseHdlr;
   _root.Agree_All_Mc.btn_language4_mc.tdn = OFF;
   _root.Agree_All_Mc.btn_language5_mc.onPress = fc_btn_AgrLng5PressHdlr;
   _root.Agree_All_Mc.btn_language5_mc.onRelease = fc_btn_AgrLng5ReleaseHdlr;
   _root.Agree_All_Mc.btn_language5_mc.onReleaseOutside = fc_btn_AgrLng5ReleaseHdlr;
   _root.Agree_All_Mc.btn_language5_mc.tdn = OFF;
   _root.Agree_All_Mc.btn_language6_mc.onPress = fc_btn_AgrLng6PressHdlr;
   _root.Agree_All_Mc.btn_language6_mc.onRelease = fc_btn_AgrLng6ReleaseHdlr;
   _root.Agree_All_Mc.btn_language6_mc.onReleaseOutside = fc_btn_AgrLng6ReleaseHdlr;
   _root.Agree_All_Mc.btn_language6_mc.tdn = OFF;
   _root.Agree_All_Mc.btn_language7_mc.onPress = fc_btn_AgrLng7PressHdlr;
   _root.Agree_All_Mc.btn_language7_mc.onRelease = fc_btn_AgrLng7ReleaseHdlr;
   _root.Agree_All_Mc.btn_language7_mc.onReleaseOutside = fc_btn_AgrLng7ReleaseHdlr;
   _root.Agree_All_Mc.btn_language7_mc.tdn = OFF;
   _root.Agree_All_Mc.btn_language8_mc.onPress = fc_btn_AgrLng8PressHdlr;
   _root.Agree_All_Mc.btn_language8_mc.onRelease = fc_btn_AgrLng8ReleaseHdlr;
   _root.Agree_All_Mc.btn_language8_mc.onReleaseOutside = fc_btn_AgrLng8ReleaseHdlr;
   _root.Agree_All_Mc.btn_language8_mc.tdn = OFF;
   _root.Agree_All_Mc.btn_language9_mc.onPress = fc_btn_AgrLng9PressHdlr;
   _root.Agree_All_Mc.btn_language9_mc.onRelease = fc_btn_AgrLng9ReleaseHdlr;
   _root.Agree_All_Mc.btn_language9_mc.onReleaseOutside = fc_btn_AgrLng9ReleaseHdlr;
   _root.Agree_All_Mc.btn_language9_mc.tdn = OFF;
   _root.Agree_All_Mc.btn_language10_mc.onPress = fc_btn_AgrLng10PressHdlr;
   _root.Agree_All_Mc.btn_language10_mc.onRelease = fc_btn_AgrLng10ReleaseHdlr;
   _root.Agree_All_Mc.btn_language10_mc.onReleaseOutside = fc_btn_AgrLng10ReleaseHdlr;
   _root.Agree_All_Mc.btn_language10_mc.tdn = OFF;
   _root.Agree_All_Mc.Pat_SclBase13x135_Mc.onPress = fc_btn_AgrLstSbrPressHdlr;
   _root.Agree_All_Mc.scrollbar_lang_mc.onPress = fc_btn_NonPressHdlr;
   _root.Agree_All_Mc.non_mc.onPress = fc_btn_NonPressHdlr;
}
function fc_com_AgrLe1DelHdlr()
{
   _root.tsw_inp = null;
   delete _root.Agree_All_Mc.btn_back_mc.onPress;
   delete _root.Agree_All_Mc.btn_back_mc.onRelease;
   delete _root.Agree_All_Mc.btn_back_mc.onReleaseOutside;
   delete _root.Agree_All_Mc.btn_up_mc.onPress;
   delete _root.Agree_All_Mc.btn_up_mc.onRelease;
   delete _root.Agree_All_Mc.btn_up_mc.onReleaseOutside;
   delete _root.Agree_All_Mc.btn_dn_mc.onPress;
   delete _root.Agree_All_Mc.btn_dn_mc.onRelease;
   delete _root.Agree_All_Mc.btn_dn_mc.onReleaseOutside;
   delete _root.Agree_All_Mc.btn_language1_mc.onPress;
   delete _root.Agree_All_Mc.btn_language1_mc.onRelease;
   delete _root.Agree_All_Mc.btn_language1_mc.onReleaseOutside;
   delete _root.Agree_All_Mc.btn_language2_mc.onPress;
   delete _root.Agree_All_Mc.btn_language2_mc.onRelease;
   delete _root.Agree_All_Mc.btn_language2_mc.onReleaseOutside;
   delete _root.Agree_All_Mc.btn_language3_mc.onPress;
   delete _root.Agree_All_Mc.btn_language3_mc.onRelease;
   delete _root.Agree_All_Mc.btn_language3_mc.onReleaseOutside;
   delete _root.Agree_All_Mc.btn_language4_mc.onPress;
   delete _root.Agree_All_Mc.btn_language4_mc.onRelease;
   delete _root.Agree_All_Mc.btn_language4_mc.onReleaseOutside;
   delete _root.Agree_All_Mc.btn_language5_mc.onPress;
   delete _root.Agree_All_Mc.btn_language5_mc.onRelease;
   delete _root.Agree_All_Mc.btn_language5_mc.onReleaseOutside;
   delete _root.Agree_All_Mc.btn_language6_mc.onPress;
   delete _root.Agree_All_Mc.btn_language6_mc.onRelease;
   delete _root.Agree_All_Mc.btn_language6_mc.onReleaseOutside;
   delete _root.Agree_All_Mc.btn_language7_mc.onPress;
   delete _root.Agree_All_Mc.btn_language7_mc.onRelease;
   delete _root.Agree_All_Mc.btn_language7_mc.onReleaseOutside;
   delete _root.Agree_All_Mc.btn_language8_mc.onPress;
   delete _root.Agree_All_Mc.btn_language8_mc.onRelease;
   delete _root.Agree_All_Mc.btn_language8_mc.onReleaseOutside;
   delete _root.Agree_All_Mc.btn_language9_mc.onPress;
   delete _root.Agree_All_Mc.btn_language9_mc.onRelease;
   delete _root.Agree_All_Mc.btn_language9_mc.onReleaseOutside;
   delete _root.Agree_All_Mc.btn_language10_mc.onPress;
   delete _root.Agree_All_Mc.btn_language10_mc.onRelease;
   delete _root.Agree_All_Mc.btn_language10_mc.onReleaseOutside;
   delete _root.Agree_All_Mc.non_mc.onPress;
}
function fc_com_AgrLe1UpdSts()
{
   fc_com_SetBtn(_root.Agree_All_Mc.btn_back_mc,Number(bf_sts_AgrLe1.STUP_AGRLE1_BTN_BACK));
   fc_com_SetBtn(_root.Agree_All_Mc.btn_up_mc,Number(bf_sts_AgrLe1.STUP_AGRLE1_BTN_PUP));
   fc_com_SetBtn(_root.Agree_All_Mc.btn_dn_mc,Number(bf_sts_AgrLe1.STUP_AGRLE1_BTN_PDN));
   fc_com_SetBtn(_root.Agree_All_Mc.btn_language1_mc,Number(bf_sts_AgrLe1.STUP_AGRLE1_BTN_LNG1));
   fc_com_SetBtn(_root.Agree_All_Mc.btn_language2_mc,Number(bf_sts_AgrLe1.STUP_AGRLE1_BTN_LNG2));
   fc_com_SetBtn(_root.Agree_All_Mc.btn_language3_mc,Number(bf_sts_AgrLe1.STUP_AGRLE1_BTN_LNG3));
   fc_com_SetBtn(_root.Agree_All_Mc.btn_language4_mc,Number(bf_sts_AgrLe1.STUP_AGRLE1_BTN_LNG4));
   fc_com_SetBtn(_root.Agree_All_Mc.btn_language5_mc,Number(bf_sts_AgrLe1.STUP_AGRLE1_BTN_LNG5));
   fc_com_SetBtn(_root.Agree_All_Mc.btn_language6_mc,Number(bf_sts_AgrLe1.STUP_AGRLE1_BTN_LNG6));
   fc_com_SetBtn(_root.Agree_All_Mc.btn_language7_mc,Number(bf_sts_AgrLe1.STUP_AGRLE1_BTN_LNG7));
   fc_com_SetBtn(_root.Agree_All_Mc.btn_language8_mc,Number(bf_sts_AgrLe1.STUP_AGRLE1_BTN_LNG8));
   fc_com_SetBtn(_root.Agree_All_Mc.btn_language9_mc,Number(bf_sts_AgrLe1.STUP_AGRLE1_BTN_LNG9));
   fc_com_SetBtn(_root.Agree_All_Mc.btn_language10_mc,Number(bf_sts_AgrLe1.STUP_AGRLE1_BTN_LNG10));
   _root.Agree_All_Mc.ind_icon1.gotoAndStop(Number(bf_sts_AgrLe1.STUP_AGRLE1_STS_BTNLNG1) + 1);
   _root.Agree_All_Mc.ind_icon2.gotoAndStop(Number(bf_sts_AgrLe1.STUP_AGRLE1_STS_BTNLNG2) + 1);
   _root.Agree_All_Mc.ind_icon3.gotoAndStop(Number(bf_sts_AgrLe1.STUP_AGRLE1_STS_BTNLNG3) + 1);
   _root.Agree_All_Mc.ind_icon4.gotoAndStop(Number(bf_sts_AgrLe1.STUP_AGRLE1_STS_BTNLNG4) + 1);
   _root.Agree_All_Mc.ind_icon5.gotoAndStop(Number(bf_sts_AgrLe1.STUP_AGRLE1_STS_BTNLNG5) + 1);
   _root.Agree_All_Mc.ind_icon6.gotoAndStop(Number(bf_sts_AgrLe1.STUP_AGRLE1_STS_BTNLNG6) + 1);
   _root.Agree_All_Mc.ind_icon7.gotoAndStop(Number(bf_sts_AgrLe1.STUP_AGRLE1_STS_BTNLNG7) + 1);
   _root.Agree_All_Mc.ind_icon8.gotoAndStop(Number(bf_sts_AgrLe1.STUP_AGRLE1_STS_BTNLNG8) + 1);
   _root.Agree_All_Mc.ind_icon9.gotoAndStop(Number(bf_sts_AgrLe1.STUP_AGRLE1_STS_BTNLNG9) + 1);
   _root.Agree_All_Mc.ind_icon10.gotoAndStop(Number(bf_sts_AgrLe1.STUP_AGRLE1_STS_BTNLNG10) + 1);
   _root.Agree_All_Mc.btn_language1_mc.btn_text.text = bf_sts_AgrLe1.STUP_AGRLE1_STR_BTNLNG1;
   _root.Agree_All_Mc.btn_language2_mc.btn_text.text = bf_sts_AgrLe1.STUP_AGRLE1_STR_BTNLNG2;
   _root.Agree_All_Mc.btn_language3_mc.btn_text.text = bf_sts_AgrLe1.STUP_AGRLE1_STR_BTNLNG3;
   _root.Agree_All_Mc.btn_language4_mc.btn_text.text = bf_sts_AgrLe1.STUP_AGRLE1_STR_BTNLNG4;
   _root.Agree_All_Mc.btn_language5_mc.btn_text.text = bf_sts_AgrLe1.STUP_AGRLE1_STR_BTNLNG5;
   _root.Agree_All_Mc.btn_language6_mc.btn_text.text = bf_sts_AgrLe1.STUP_AGRLE1_STR_BTNLNG6;
   _root.Agree_All_Mc.btn_language7_mc.btn_text.text = bf_sts_AgrLe1.STUP_AGRLE1_STR_BTNLNG7;
   _root.Agree_All_Mc.btn_language8_mc.btn_text.text = bf_sts_AgrLe1.STUP_AGRLE1_STR_BTNLNG8;
   _root.Agree_All_Mc.btn_language9_mc.btn_text.text = bf_sts_AgrLe1.STUP_AGRLE1_STR_BTNLNG9;
   _root.Agree_All_Mc.btn_language10_mc.btn_text.text = bf_sts_AgrLe1.STUP_AGRLE1_STR_BTNLNG10;
   _root.Agree_All_Mc.agr_title_text.text = bf_sts_AgrLe1.STUP_AGRLE1_STR_TTLBAS;
}
function fc_com_AgrLe2SetHdlr()
{
   _root.Agree_All_Mc.btn_back_mc.onPress = fc_btn_AgrBckPressHdlr;
   _root.Agree_All_Mc.btn_back_mc.onRelease = fc_btn_AgrBckReleaseHdlr;
   _root.Agree_All_Mc.btn_back_mc.onReleaseOutside = fc_btn_AgrBckReleaseHdlr;
   _root.Agree_All_Mc.btn_back_mc.tdn = OFF;
   _root.Agree_All_Mc.btn_up_mc.onPress = fc_btn_AgrPupPressHdlr;
   _root.Agree_All_Mc.btn_up_mc.onRelease = fc_btn_AgrPupReleaseHdlr;
   _root.Agree_All_Mc.btn_up_mc.onReleaseOutside = fc_btn_AgrPupReleaseHdlr;
   _root.Agree_All_Mc.btn_up_mc.tdn = OFF;
   _root.Agree_All_Mc.btn_dn_mc.onPress = fc_btn_AgrPdnPressHdlr;
   _root.Agree_All_Mc.btn_dn_mc.onRelease = fc_btn_AgrPdnReleaseHdlr;
   _root.Agree_All_Mc.btn_dn_mc.onReleaseOutside = fc_btn_AgrPdnReleaseHdlr;
   _root.Agree_All_Mc.btn_dn_mc.tdn = OFF;
   _root.Agree_All_Mc.btn_language1_mc.onPress = fc_btn_AgrLng1PressHdlr;
   _root.Agree_All_Mc.btn_language1_mc.onRelease = fc_btn_AgrLng1ReleaseHdlr;
   _root.Agree_All_Mc.btn_language1_mc.onReleaseOutside = fc_btn_AgrLng1ReleaseHdlr;
   _root.Agree_All_Mc.btn_language1_mc.tdn = OFF;
   _root.Agree_All_Mc.btn_language2_mc.onPress = fc_btn_AgrLng2PressHdlr;
   _root.Agree_All_Mc.btn_language2_mc.onRelease = fc_btn_AgrLng2ReleaseHdlr;
   _root.Agree_All_Mc.btn_language2_mc.onReleaseOutside = fc_btn_AgrLng2ReleaseHdlr;
   _root.Agree_All_Mc.btn_language2_mc.tdn = OFF;
   _root.Agree_All_Mc.btn_language3_mc.onPress = fc_btn_AgrLng3PressHdlr;
   _root.Agree_All_Mc.btn_language3_mc.onRelease = fc_btn_AgrLng3ReleaseHdlr;
   _root.Agree_All_Mc.btn_language3_mc.onReleaseOutside = fc_btn_AgrLng3ReleaseHdlr;
   _root.Agree_All_Mc.btn_language3_mc.tdn = OFF;
   _root.Agree_All_Mc.btn_language4_mc.onPress = fc_btn_AgrLng4PressHdlr;
   _root.Agree_All_Mc.btn_language4_mc.onRelease = fc_btn_AgrLng4ReleaseHdlr;
   _root.Agree_All_Mc.btn_language4_mc.onReleaseOutside = fc_btn_AgrLng4ReleaseHdlr;
   _root.Agree_All_Mc.btn_language4_mc.tdn = OFF;
   _root.Agree_All_Mc.btn_language5_mc.onPress = fc_btn_AgrLng5PressHdlr;
   _root.Agree_All_Mc.btn_language5_mc.onRelease = fc_btn_AgrLng5ReleaseHdlr;
   _root.Agree_All_Mc.btn_language5_mc.onReleaseOutside = fc_btn_AgrLng5ReleaseHdlr;
   _root.Agree_All_Mc.btn_language5_mc.tdn = OFF;
   _root.Agree_All_Mc.btn_language6_mc.onPress = fc_btn_AgrLng6PressHdlr;
   _root.Agree_All_Mc.btn_language6_mc.onRelease = fc_btn_AgrLng6ReleaseHdlr;
   _root.Agree_All_Mc.btn_language6_mc.onReleaseOutside = fc_btn_AgrLng6ReleaseHdlr;
   _root.Agree_All_Mc.btn_language6_mc.tdn = OFF;
   _root.Agree_All_Mc.btn_language7_mc.onPress = fc_btn_AgrLng7PressHdlr;
   _root.Agree_All_Mc.btn_language7_mc.onRelease = fc_btn_AgrLng7ReleaseHdlr;
   _root.Agree_All_Mc.btn_language7_mc.onReleaseOutside = fc_btn_AgrLng7ReleaseHdlr;
   _root.Agree_All_Mc.btn_language7_mc.tdn = OFF;
   _root.Agree_All_Mc.btn_language8_mc.onPress = fc_btn_AgrLng8PressHdlr;
   _root.Agree_All_Mc.btn_language8_mc.onRelease = fc_btn_AgrLng8ReleaseHdlr;
   _root.Agree_All_Mc.btn_language8_mc.onReleaseOutside = fc_btn_AgrLng8ReleaseHdlr;
   _root.Agree_All_Mc.btn_language8_mc.tdn = OFF;
   _root.Agree_All_Mc.btn_language9_mc.onPress = fc_btn_AgrLng9PressHdlr;
   _root.Agree_All_Mc.btn_language9_mc.onRelease = fc_btn_AgrLng9ReleaseHdlr;
   _root.Agree_All_Mc.btn_language9_mc.onReleaseOutside = fc_btn_AgrLng9ReleaseHdlr;
   _root.Agree_All_Mc.btn_language9_mc.tdn = OFF;
   _root.Agree_All_Mc.btn_language10_mc.onPress = fc_btn_AgrLng10PressHdlr;
   _root.Agree_All_Mc.btn_language10_mc.onRelease = fc_btn_AgrLng10ReleaseHdlr;
   _root.Agree_All_Mc.btn_language10_mc.onReleaseOutside = fc_btn_AgrLng10ReleaseHdlr;
   _root.Agree_All_Mc.btn_language10_mc.tdn = OFF;
   _root.Agree_All_Mc.Pat_SclBase13x135_Mc.onPress = fc_btn_AgrLstSbrPressHdlr;
   _root.Agree_All_Mc.scrollbar_lang_mc.onPress = fc_btn_NonPressHdlr;
   _root.Agree_All_Mc.non_mc.onPress = fc_btn_NonPressHdlr;
}
function fc_com_AgrLe2DelHdlr()
{
   _root.tsw_inp = null;
   delete _root.Agree_All_Mc.btn_back_mc.onPress;
   delete _root.Agree_All_Mc.btn_back_mc.onRelease;
   delete _root.Agree_All_Mc.btn_back_mc.onReleaseOutside;
   delete _root.Agree_All_Mc.btn_up_mc.onPress;
   delete _root.Agree_All_Mc.btn_up_mc.onRelease;
   delete _root.Agree_All_Mc.btn_up_mc.onReleaseOutside;
   delete _root.Agree_All_Mc.btn_dn_mc.onPress;
   delete _root.Agree_All_Mc.btn_dn_mc.onRelease;
   delete _root.Agree_All_Mc.btn_dn_mc.onReleaseOutside;
   delete _root.Agree_All_Mc.btn_language1_mc.onPress;
   delete _root.Agree_All_Mc.btn_language1_mc.onRelease;
   delete _root.Agree_All_Mc.btn_language1_mc.onReleaseOutside;
   delete _root.Agree_All_Mc.btn_language2_mc.onPress;
   delete _root.Agree_All_Mc.btn_language2_mc.onRelease;
   delete _root.Agree_All_Mc.btn_language2_mc.onReleaseOutside;
   delete _root.Agree_All_Mc.btn_language3_mc.onPress;
   delete _root.Agree_All_Mc.btn_language3_mc.onRelease;
   delete _root.Agree_All_Mc.btn_language3_mc.onReleaseOutside;
   delete _root.Agree_All_Mc.btn_language4_mc.onPress;
   delete _root.Agree_All_Mc.btn_language4_mc.onRelease;
   delete _root.Agree_All_Mc.btn_language4_mc.onReleaseOutside;
   delete _root.Agree_All_Mc.btn_language5_mc.onPress;
   delete _root.Agree_All_Mc.btn_language5_mc.onRelease;
   delete _root.Agree_All_Mc.btn_language5_mc.onReleaseOutside;
   delete _root.Agree_All_Mc.btn_language6_mc.onPress;
   delete _root.Agree_All_Mc.btn_language6_mc.onRelease;
   delete _root.Agree_All_Mc.btn_language6_mc.onReleaseOutside;
   delete _root.Agree_All_Mc.btn_language7_mc.onPress;
   delete _root.Agree_All_Mc.btn_language7_mc.onRelease;
   delete _root.Agree_All_Mc.btn_language7_mc.onReleaseOutside;
   delete _root.Agree_All_Mc.btn_language8_mc.onPress;
   delete _root.Agree_All_Mc.btn_language8_mc.onRelease;
   delete _root.Agree_All_Mc.btn_language8_mc.onReleaseOutside;
   delete _root.Agree_All_Mc.btn_language9_mc.onPress;
   delete _root.Agree_All_Mc.btn_language9_mc.onRelease;
   delete _root.Agree_All_Mc.btn_language9_mc.onReleaseOutside;
   delete _root.Agree_All_Mc.btn_language10_mc.onPress;
   delete _root.Agree_All_Mc.btn_language10_mc.onRelease;
   delete _root.Agree_All_Mc.btn_language10_mc.onReleaseOutside;
   delete _root.Agree_All_Mc.non_mc.onPress;
}
function fc_com_AgrLe2UpdSts()
{
   fc_com_SetBtn(_root.Agree_All_Mc.btn_back_mc,Number(bf_sts_AgrLe2.STUP_AGRLE2_BTN_BACK));
   fc_com_SetBtn(_root.Agree_All_Mc.btn_up_mc,Number(bf_sts_AgrLe2.STUP_AGRLE2_BTN_PUP));
   fc_com_SetBtn(_root.Agree_All_Mc.btn_dn_mc,Number(bf_sts_AgrLe2.STUP_AGRLE2_BTN_PDN));
   fc_com_SetBtn(_root.Agree_All_Mc.btn_language1_mc,Number(bf_sts_AgrLe2.STUP_AGRLE2_BTN_LNG1));
   fc_com_SetBtn(_root.Agree_All_Mc.btn_language2_mc,Number(bf_sts_AgrLe2.STUP_AGRLE2_BTN_LNG2));
   fc_com_SetBtn(_root.Agree_All_Mc.btn_language3_mc,Number(bf_sts_AgrLe2.STUP_AGRLE2_BTN_LNG3));
   fc_com_SetBtn(_root.Agree_All_Mc.btn_language4_mc,Number(bf_sts_AgrLe2.STUP_AGRLE2_BTN_LNG4));
   fc_com_SetBtn(_root.Agree_All_Mc.btn_language5_mc,Number(bf_sts_AgrLe2.STUP_AGRLE2_BTN_LNG5));
   fc_com_SetBtn(_root.Agree_All_Mc.btn_language6_mc,Number(bf_sts_AgrLe2.STUP_AGRLE2_BTN_LNG6));
   fc_com_SetBtn(_root.Agree_All_Mc.btn_language7_mc,Number(bf_sts_AgrLe2.STUP_AGRLE2_BTN_LNG7));
   fc_com_SetBtn(_root.Agree_All_Mc.btn_language8_mc,Number(bf_sts_AgrLe2.STUP_AGRLE2_BTN_LNG8));
   fc_com_SetBtn(_root.Agree_All_Mc.btn_language9_mc,Number(bf_sts_AgrLe2.STUP_AGRLE2_BTN_LNG9));
   fc_com_SetBtn(_root.Agree_All_Mc.btn_language10_mc,Number(bf_sts_AgrLe2.STUP_AGRLE2_BTN_LNG10));
   _root.Agree_All_Mc.ind_icon1.gotoAndStop(Number(bf_sts_AgrLe2.STUP_AGRLE2_STS_BTNLNG1) + 1);
   _root.Agree_All_Mc.ind_icon2.gotoAndStop(Number(bf_sts_AgrLe2.STUP_AGRLE2_STS_BTNLNG2) + 1);
   _root.Agree_All_Mc.ind_icon3.gotoAndStop(Number(bf_sts_AgrLe2.STUP_AGRLE2_STS_BTNLNG3) + 1);
   _root.Agree_All_Mc.ind_icon4.gotoAndStop(Number(bf_sts_AgrLe2.STUP_AGRLE2_STS_BTNLNG4) + 1);
   _root.Agree_All_Mc.ind_icon5.gotoAndStop(Number(bf_sts_AgrLe2.STUP_AGRLE2_STS_BTNLNG5) + 1);
   _root.Agree_All_Mc.ind_icon6.gotoAndStop(Number(bf_sts_AgrLe2.STUP_AGRLE2_STS_BTNLNG6) + 1);
   _root.Agree_All_Mc.ind_icon7.gotoAndStop(Number(bf_sts_AgrLe2.STUP_AGRLE2_STS_BTNLNG7) + 1);
   _root.Agree_All_Mc.ind_icon8.gotoAndStop(Number(bf_sts_AgrLe2.STUP_AGRLE2_STS_BTNLNG8) + 1);
   _root.Agree_All_Mc.ind_icon9.gotoAndStop(Number(bf_sts_AgrLe2.STUP_AGRLE2_STS_BTNLNG9) + 1);
   _root.Agree_All_Mc.ind_icon10.gotoAndStop(Number(bf_sts_AgrLe2.STUP_AGRLE2_STS_BTNLNG10) + 1);
   _root.Agree_All_Mc.btn_language1_mc.btn_text.text = bf_sts_AgrLe2.STUP_AGRLE2_STR_BTNLNG1;
   _root.Agree_All_Mc.btn_language2_mc.btn_text.text = bf_sts_AgrLe2.STUP_AGRLE2_STR_BTNLNG2;
   _root.Agree_All_Mc.btn_language3_mc.btn_text.text = bf_sts_AgrLe2.STUP_AGRLE2_STR_BTNLNG3;
   _root.Agree_All_Mc.btn_language4_mc.btn_text.text = bf_sts_AgrLe2.STUP_AGRLE2_STR_BTNLNG4;
   _root.Agree_All_Mc.btn_language5_mc.btn_text.text = bf_sts_AgrLe2.STUP_AGRLE2_STR_BTNLNG5;
   _root.Agree_All_Mc.btn_language6_mc.btn_text.text = bf_sts_AgrLe2.STUP_AGRLE2_STR_BTNLNG6;
   _root.Agree_All_Mc.btn_language7_mc.btn_text.text = bf_sts_AgrLe2.STUP_AGRLE2_STR_BTNLNG7;
   _root.Agree_All_Mc.btn_language8_mc.btn_text.text = bf_sts_AgrLe2.STUP_AGRLE2_STR_BTNLNG8;
   _root.Agree_All_Mc.btn_language9_mc.btn_text.text = bf_sts_AgrLe2.STUP_AGRLE2_STR_BTNLNG9;
   _root.Agree_All_Mc.btn_language10_mc.btn_text.text = bf_sts_AgrLe2.STUP_AGRLE2_STR_BTNLNG10;
   _root.Agree_All_Mc.agr_title_text.text = bf_sts_AgrLe2.STUP_AGRLE2_STR_TTLBAS;
}
function fc_com_AgrSdeSetHdlr()
{
   _root.Agree_All_Mc.btn_ok_mc.onPress = fc_btn_AgrOkPressHdlr;
   _root.Agree_All_Mc.btn_ok_mc.onRelease = fc_btn_AgrOkReleaseHdlr;
   _root.Agree_All_Mc.btn_ok_mc.onReleaseOutside = fc_btn_AgrOkReleaseHdlr;
   _root.Agree_All_Mc.btn_ok_mc.tdn = OFF;
   _root.Agree_All_Mc.btn_nodsp_mc.onPress = fc_btn_AgrNoDspPressHdlr;
   _root.Agree_All_Mc.btn_nodsp_mc.onRelease = fc_btn_AgrNoDspReleaseHdlr;
   _root.Agree_All_Mc.btn_nodsp_mc.onReleaseOutside = fc_btn_AgrNoDspReleaseHdlr;
   _root.Agree_All_Mc.btn_nodsp_mc.tdn = OFF;
   _root.Agree_All_Mc.non_mc.onPress = fc_btn_NonPressHdlr;
}
function fc_com_AgrSdeDelHdlr()
{
   _root.tsw_inp = null;
   delete _root.Agree_All_Mc.btn_ok_mc.onPress;
   delete _root.Agree_All_Mc.btn_ok_mc.onRelease;
   delete _root.Agree_All_Mc.btn_ok_mc.onReleaseOutside;
   delete _root.Agree_All_Mc.btn_nodsp_mc.onPress;
   delete _root.Agree_All_Mc.btn_nodsp_mc.onRelease;
   delete _root.Agree_All_Mc.btn_nodsp_mc.onReleaseOutside;
   delete _root.Agree_All_Mc.non_mc.onPress;
}
function fc_com_AgrSdeUpdSts()
{
   fc_com_SetBtn(_root.Agree_All_Mc.btn_ok_mc,Number(bf_sts_AgrSde.STUP_AGRSDE_BTN_OK));
   fc_com_SetBtn(_root.Agree_All_Mc.btn_nodsp_mc,Number(bf_sts_AgrSde.STUP_AGRSDE_BTN_NODSP));
   if(_root.tsw_inp != _root.Agree_All_Mc.btn_nodsp_mc)
   {
      switch(Number(bf_sts_AgrSde.STUP_AGRSDE_STS_INDI))
      {
         case M_SET_CAU_SKPON:
            _root.Agree_All_Mc.indi_mc.gotoAndStop(1);
            break;
         case M_SET_CAU_SKPOFF:
         default:
            _root.Agree_All_Mc.indi_mc.gotoAndStop(2);
      }
   }
   _root.Agree_All_Mc.btn_ok_mc.btn_text.text = bf_sts_AgrSde.STUP_AGRSDE_STR_BTNOK;
   _root.Agree_All_Mc.btn_nodsp_mc.btn_text.text = bf_sts_AgrSde.STUP_AGRSDE_STR_BTNNODSP;
   _root.Agree_All_Mc.agr_cau1_text.text = bf_sts_AgrSde.STUP_AGRSDE_STR_CAU1;
   _root.Agree_All_Mc.agr_cau2_text.text = bf_sts_AgrSde.STUP_AGRSDE_STR_CAU2;
   _root.Agree_All_Mc.agr_cau3_text.text = bf_sts_AgrSde.STUP_AGRSDE_STR_CAU3;
   _root.Agree_All_Mc.agr_cau4_text.text = bf_sts_AgrSde.STUP_AGRSDE_STR_CAU4;
   _root.Agree_All_Mc.agr_cau5_text.text = bf_sts_AgrSde.STUP_AGRSDE_STR_CAU5;
   _root.Agree_All_Mc.agr_cau6_text.text = bf_sts_AgrSde.STUP_AGRSDE_STR_CAU6;
   _root.Agree_All_mc.agr_cau7_text.text = bf_sts_AgrSde.STUP_AGRSDE_STR_CAU7;
   _root.Agree_All_mc.agr_cau8_text.text = bf_sts_AgrSde.STUP_AGRSDE_STR_CAU8;
   _root.Agree_All_Mc.agr_title_text.text = bf_sts_AgrSde.STUP_AGRSDE_STR_TTLBAS;
}
function fc_com_AgrVupSetHdlr()
{
   _root.Agree_All_Mc.non_mc.onPress = fc_btn_NonPressHdlr;
}
function fc_com_AgrVupDelHdlr()
{
   _root.tsw_inp = null;
   delete _root.Agree_All_Mc.non_mc.onPress;
}
function fc_com_AgrVupUpdSts()
{
   _root.Agree_All_Mc.agr_vup1_text.text = bf_sts_AgrVup.STUP_AGRVUP_STR_TXT1;
   _root.Agree_All_Mc.agr_vup2_text.text = bf_sts_AgrVup.STUP_AGRVUP_STR_TXT2;
   _root.Agree_All_Mc.agr_vup3_text.text = bf_sts_AgrVup.STUP_AGRVUP_STR_TXT3;
   _root.Agree_All_Mc.agr_vup4_text.text = bf_sts_AgrVup.STUP_AGRVUP_STR_TXT4;
   switch(Number(bf_sts_AgrVup.STUP_AGRVUP_STR_STRCNT))
   {
      case 1:
         _root.Agree_All_Mc.agr_vup1_text._y = 91;
         _root.Agree_All_Mc.agr_vup2_text._y = -100;
         _root.Agree_All_Mc.agr_vup3_text._y = -100;
         _root.Agree_All_Mc.agr_vup4_text._y = -100;
         break;
      case 2:
         _root.Agree_All_Mc.agr_vup1_text._y = 79;
         _root.Agree_All_Mc.agr_vup2_text._y = 103;
         _root.Agree_All_Mc.agr_vup3_text._y = -100;
         _root.Agree_All_Mc.agr_vup4_text._y = -100;
         break;
      case 3:
         _root.Agree_All_Mc.agr_vup1_text._y = 67;
         _root.Agree_All_Mc.agr_vup2_text._y = 91;
         _root.Agree_All_Mc.agr_vup3_text._y = 115;
         _root.Agree_All_Mc.agr_vup4_text._y = -100;
         break;
      case 4:
         _root.Agree_All_Mc.agr_vup1_text._y = 55;
         _root.Agree_All_Mc.agr_vup2_text._y = 79;
         _root.Agree_All_Mc.agr_vup3_text._y = 103;
         _root.Agree_All_Mc.agr_vup4_text._y = 127;
         break;
      default:
         _root.Agree_All_Mc.agr_vup1_text._y = -100;
         _root.Agree_All_Mc.agr_vup2_text._y = -100;
         _root.Agree_All_Mc.agr_vup3_text._y = -100;
         _root.Agree_All_Mc.agr_vup4_text._y = -100;
   }
   _root.Agree_All_Mc.Pat_bar_Mc._width = Number(bf_sts_AgrVup.STUP_AGRVUP_STS_PBR) / 100 * 376;
}
this.Av_Mult_Mc._x = this.N_MULTX_NV;
this.Agree_All_Mc._x = this.N_FULLX_AV;
this.Av_Mult_Mc._x = this.N_MULTX_NV;
this.Agree_All_Mc._x = this.N_FULLX_AV;
this.Av_Mult_Mc._x = this.N_MULTX_NV;
this.Agree_All_Mc._x = this.N_FULLX_AV;
this.Av_Mult_Mc._x = this.N_MULTX_NV;
this.Agree_All_Mc._x = this.N_FULLX_AV;
this.Av_Mult_Mc._x = this.N_MULTX_NV;
this.Agree_All_Mc._x = this.N_FULLX_AV;
this.Av_Mult_Mc._x = this.N_MULTX_NV;
this.Agree_All_Mc._x = this.N_FULLX_AV;
