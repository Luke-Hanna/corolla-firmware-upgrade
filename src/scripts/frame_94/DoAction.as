function fc_com_HfHstSetHdlr()
{
   _root.All_HfHst_Mc.btn_back_mc.onPress = fc_btn_HfHstBackBtnPressHdlr;
   _root.All_HfHst_Mc.btn_back_mc.onRelease = _root.All_HfHst_Mc.btn_back_mc.onReleaseOutside = fc_btn_HfHstBackBtnReleaseHdlr;
   _root._root.All_HfHst_Mc.tab_HfHstList_mc.btn_list1_mc.onPress = fc_btn_HfHstList1BtnPressHdlr;
   _root._root.All_HfHst_Mc.tab_HfHstList_mc.btn_list1_mc.onRelease = _root._root.All_HfHst_Mc.tab_HfHstList_mc.btn_list1_mc.onReleaseOutside = fc_btn_HfHstList1BtnReleaseHdlr;
   _root._root.All_HfHst_Mc.tab_HfHstList_mc.btn_list2_mc.onPress = fc_btn_HfHstList2BtnPressHdlr;
   _root._root.All_HfHst_Mc.tab_HfHstList_mc.btn_list2_mc.onRelease = _root._root.All_HfHst_Mc.tab_HfHstList_mc.btn_list2_mc.onReleaseOutside = fc_btn_HfHstList2BtnReleaseHdlr;
   _root._root.All_HfHst_Mc.tab_HfHstList_mc.btn_list3_mc.onPress = fc_btn_HfHstList3BtnPressHdlr;
   _root._root.All_HfHst_Mc.tab_HfHstList_mc.btn_list3_mc.onRelease = _root._root.All_HfHst_Mc.tab_HfHstList_mc.btn_list3_mc.onReleaseOutside = fc_btn_HfHstList3BtnReleaseHdlr;
   _root._root.All_HfHst_Mc.tab_HfHstList_mc.btn_list4_mc.onPress = fc_btn_HfHstList4BtnPressHdlr;
   _root._root.All_HfHst_Mc.tab_HfHstList_mc.btn_list4_mc.onRelease = _root._root.All_HfHst_Mc.tab_HfHstList_mc.btn_list4_mc.onReleaseOutside = fc_btn_HfHstList4BtnReleaseHdlr;
   _root._root.All_HfHst_Mc.tab_HfHstList_mc.btn_list5_mc.onPress = fc_btn_HfHstList5BtnPressHdlr;
   _root._root.All_HfHst_Mc.tab_HfHstList_mc.btn_list5_mc.onRelease = _root._root.All_HfHst_Mc.tab_HfHstList_mc.btn_list5_mc.onReleaseOutside = fc_btn_HfHstList5BtnReleaseHdlr;
   _root.All_HfHst_Mc.tab_btn_mc.btn_speedDial_mc.onPress = fc_btn_HfHstSpdDialBtnPressHdlr;
   _root.All_HfHst_Mc.tab_btn_mc.btn_speedDial_mc.onRelease = _root.All_HfHst_Mc.tab_btn_mc.btn_speedDial_mc.onReleaseOutside = fc_btn_HfHstSpdDialBtnReleaseHdlr;
   _root.All_HfHst_Mc.tab_btn_mc.btn_phoneBook_mc.onPress = fc_btn_HfHstPheBkBtnPressHdlr;
   _root.All_HfHst_Mc.tab_btn_mc.btn_phoneBook_mc.onRelease = _root.All_HfHst_Mc.tab_btn_mc.btn_phoneBook_mc.onReleaseOutside = fc_btn_HfHstPheBkBtnReleaseHdlr;
   _root.All_HfHst_Mc.tab_btn_mc.btn_outGoingCall_mc.onPress = fc_btn_HfHstOutGoCallBtnPressHdlr;
   _root.All_HfHst_Mc.tab_btn_mc.btn_outGoingCall_mc.onRelease = _root.All_HfHst_Mc.tab_btn_mc.btn_outGoingCall_mc.onReleaseOutside = fc_btn_HfHstOutGoCallBtnReleaseHdlr;
   _root.All_HfHst_Mc.tab_btn_mc.btn_inComingCall_mc.onPress = fc_btn_HfHstInComCallBtnPressHdlr;
   _root.All_HfHst_Mc.tab_btn_mc.btn_inComingCall_mc.onRelease = _root.All_HfHst_Mc.tab_btn_mc.btn_inComingCall_mc.onReleaseOutside = fc_btn_HfHstInComCallBtnReleaseHdlr;
   _root.All_HfHst_Mc.btn_listUp_mc.onPress = fc_btn_HfHstListUpBtnPressHdlr;
   _root.All_HfHst_Mc.btn_listUp_mc.onRelease = _root.All_HfHst_Mc.btn_listUp_mc.onReleaseOutside = fc_btn_HfHstListUpBtnReleaseHdlr;
   _root.All_HfHst_Mc.btn_listDown_mc.onPress = fc_btn_HfHstListDownBtnPressHdlr;
   _root.All_HfHst_Mc.btn_listDown_mc.onRelease = _root.All_HfHst_Mc.btn_listDown_mc.onReleaseOutside = fc_btn_HfHstListDownBtnReleaseHdlr;
   _root.All_HfHst_Mc.btn_scrBas_mc.onPress = fc_btn_HfpSrcBarPressHdlr;
   _root.All_HfHst_Mc.btn_scrBar_mc.onPress = fc_btn_NonPressHdlr;
}
function fc_com_HfHstDelHdlr()
{
   delete _root.All_HfHst_Mc.btn_back_mc.onPress;
   delete _root.All_HfHst_Mc.btn_back_mc.onRelease;
   delete _root.All_HfHst_Mc.btn_back_mc.onReleaseOutside;
   delete _root._root.All_HfHst_Mc.tab_HfHstList_mc.btn_list1_mc.onPress;
   delete _root._root.All_HfHst_Mc.tab_HfHstList_mc.btn_list1_mc.onRelease;
   delete _root._root.All_HfHst_Mc.tab_HfHstList_mc.btn_list1_mc.onReleaseOutside;
   delete _root._root.All_HfHst_Mc.tab_HfHstList_mc.btn_list2_mc.onPress;
   delete _root._root.All_HfHst_Mc.tab_HfHstList_mc.btn_list2_mc.onRelease;
   delete _root._root.All_HfHst_Mc.tab_HfHstList_mc.btn_list2_mc.onReleaseOutside;
   delete _root._root.All_HfHst_Mc.tab_HfHstList_mc.btn_list3_mc.onPress;
   delete _root._root.All_HfHst_Mc.tab_HfHstList_mc.btn_list3_mc.onRelease;
   delete _root._root.All_HfHst_Mc.tab_HfHstList_mc.btn_list3_mc.onReleaseOutside;
   delete _root._root.All_HfHst_Mc.tab_HfHstList_mc.btn_list4_mc.onPress;
   delete _root._root.All_HfHst_Mc.tab_HfHstList_mc.btn_list4_mc.onRelease;
   delete _root._root.All_HfHst_Mc.tab_HfHstList_mc.btn_list4_mc.onReleaseOutside;
   delete _root._root.All_HfHst_Mc.tab_HfHstList_mc.btn_list5_mc.onPress;
   delete _root._root.All_HfHst_Mc.tab_HfHstList_mc.btn_list5_mc.onRelease;
   delete _root._root.All_HfHst_Mc.tab_HfHstList_mc.btn_list5_mc.onReleaseOutside;
   delete _root.All_HfHst_Mc.tab_btn_mc.btn_speedDial_mc.onPress;
   delete _root.All_HfHst_Mc.tab_btn_mc.btn_speedDial_mc.onRelease;
   delete _root.All_HfHst_Mc.tab_btn_mc.btn_speedDial_mc.onReleaseOutside;
   delete _root.All_HfHst_Mc.tab_btn_mc.btn_phoneBook_mc.onPress;
   delete _root.All_HfHst_Mc.tab_btn_mc.btn_phoneBook_mc.onRelease;
   delete _root.All_HfHst_Mc.tab_btn_mc.btn_phoneBook_mc.onReleaseOutside;
   delete _root.All_HfHst_Mc.tab_btn_mc.btn_outGoingCall_mc.onPress;
   delete _root.All_HfHst_Mc.tab_btn_mc.btn_outGoingCall_mc.onRelease;
   delete _root.All_HfHst_Mc.tab_btn_mc.btn_outGoingCall_mc.onReleaseOutside;
   delete _root.All_HfHst_Mc.tab_btn_mc.btn_inComingCall_mc.onPress;
   delete _root.All_HfHst_Mc.tab_btn_mc.btn_inComingCall_mc.onRelease;
   delete _root.All_HfHst_Mc.tab_btn_mc.btn_inComingCall_mc.onReleaseOutside;
   delete _root.All_HfHst_Mc.btn_listUp_mc.onPress;
   delete _root.All_HfHst_Mc.btn_listUp_mc.onRelease;
   delete _root.All_HfHst_Mc.btn_listUp_mc.onReleaseOutside;
   delete _root.All_HfHst_Mc.btn_listDown_mc.onPress;
   delete _root.All_HfHst_Mc.btn_listDown_mc.onRelease;
   delete _root.All_HfHst_Mc.btn_listDown_mc.onReleaseOutside;
   delete _root.All_HfHst_Mc.btn_scrBas_mc.onPress;
   delete _root.All_HfHst_Mc.btn_scrBar_mc.onPress;
}
function fc_com_HfHstUpdBtn()
{
   fc_com_SetBtn(_root.All_HfHst_Mc.tab_HfHstList_mc.btn_list1_mc,Number(bf_sts_HfHst.STUP_HFHST_BTN_LST1));
   fc_com_SetBtn(_root.All_HfHst_Mc.tab_HfHstList_mc.btn_list2_mc,Number(bf_sts_HfHst.STUP_HFHST_BTN_LST2));
   fc_com_SetBtn(_root.All_HfHst_Mc.tab_HfHstList_mc.btn_list3_mc,Number(bf_sts_HfHst.STUP_HFHST_BTN_LST3));
   fc_com_SetBtn(_root.All_HfHst_Mc.tab_HfHstList_mc.btn_list4_mc,Number(bf_sts_HfHst.STUP_HFHST_BTN_LST4));
   fc_com_SetBtn(_root.All_HfHst_Mc.tab_HfHstList_mc.btn_list5_mc,Number(bf_sts_HfHst.STUP_HFHST_BTN_LST5));
   fc_com_SetBtn(_root.All_HfHst_Mc.tab_btn_mc.btn_speedDial_mc,Number(bf_sts_HfHst.STUP_HFHST_BTN_SPDDAL));
   fc_com_SetBtn(_root.All_HfHst_Mc.tab_btn_mc.btn_phoneBook_mc,Number(bf_sts_HfHst.STUP_HFHST_BTN_PHEBK));
   fc_com_SetBtn(_root.All_HfHst_Mc.tab_btn_mc.btn_outGoingCall_mc,Number(bf_sts_HfHst.STUP_HFHST_BTN_OUTCALL));
   fc_com_SetBtn(_root.All_HfHst_Mc.tab_btn_mc.btn_inComingCall_mc,Number(bf_sts_HfHst.STUP_HFHST_BTN_INCALL));
   fc_com_SetBtn(_root.All_HfHst_Mc.btn_listUp_mc,Number(bf_sts_HfHst.STUP_HFHST_BTN_LSTUP));
   fc_com_SetBtn(_root.All_HfHst_Mc.btn_listDown_mc,Number(bf_sts_HfHst.STUP_HFHST_BTN_LSTDN));
   fc_com_SetBtn(_root.All_HfHst_Mc.btn_back_mc,Number(bf_sts_HfHst.STUP_HFHST_BTN_BACK));
}
function fc_com_HfHstUpdSts()
{
   _root.All_HfHst_Mc.phoneName_text.text = bf_sts_HfHst.STUP_HFHST_STS_TELNAME;
   _root.Av_Mult_Mc.eleLevel_mc.gotoAndStop(Number(bf_sts_HfHst.STUP_HFHST_STS_ANT));
   _root.Av_Mult_Mc.BT_mc.gotoAndStop(Number(bf_sts_HfHst.STUP_HFHST_STS_BLT));
   _root.Av_Mult_Mc.battery_mc.gotoAndStop(Number(bf_sts_HfHst.STUP_HFHST_STS_BAT));
   _root.Av_Mult_Mc.rma_mc.gotoAndStop(Number(bf_sts_HfHst.STUP_HFHST_STS_RMA));
   _root.All_HfHst_Mc.tab_HfHstList_mc.btn_list1_mc.list_txt.text = bf_sts_HfHst.STUP_HFHST_STS_LSTTTL1;
   _root.All_HfHst_Mc.tab_HfHstList_mc.btn_list1_mc.listNo_txt.text = bf_sts_HfHst.STUP_HFHST_STS_LSTNO1 + ".";
   _root.All_HfHst_Mc.tab_HfHstList_mc.btn_list1_mc.date_txt.text = bf_sts_HfHst.STUP_HFHST_STS_DATE1;
   _root.All_HfHst_Mc.tab_HfHstList_mc.btn_list1_mc.time_txt.text = bf_sts_HfHst.STUP_HFHST_STS_TIME1;
   _root.All_HfHst_Mc.tab_HfHstList_mc.btn_list1_mc.ampm_mc.text = bf_sts_HfHst.STUP_HFHST_STS_AMPM1;
   _root.All_HfHst_Mc.tab_HfHstList_mc.btn_list2_mc.list_txt.text = bf_sts_HfHst.STUP_HFHST_STS_LSTTTL2;
   _root.All_HfHst_Mc.tab_HfHstList_mc.btn_list2_mc.listNo_txt.text = bf_sts_HfHst.STUP_HFHST_STS_LSTNO2 + ".";
   _root.All_HfHst_Mc.tab_HfHstList_mc.btn_list2_mc.date_txt.text = bf_sts_HfHst.STUP_HFHST_STS_DATE2;
   _root.All_HfHst_Mc.tab_HfHstList_mc.btn_list2_mc.time_txt.text = bf_sts_HfHst.STUP_HFHST_STS_TIME2;
   _root.All_HfHst_Mc.tab_HfHstList_mc.btn_list2_mc.ampm_mc.text = bf_sts_HfHst.STUP_HFHST_STS_AMPM2;
   _root.All_HfHst_Mc.tab_HfHstList_mc.btn_list3_mc.list_txt.text = bf_sts_HfHst.STUP_HFHST_STS_LSTTTL3;
   _root.All_HfHst_Mc.tab_HfHstList_mc.btn_list3_mc.listNo_txt.text = bf_sts_HfHst.STUP_HFHST_STS_LSTNO3 + ".";
   _root.All_HfHst_Mc.tab_HfHstList_mc.btn_list3_mc.date_txt.text = bf_sts_HfHst.STUP_HFHST_STS_DATE3;
   _root.All_HfHst_Mc.tab_HfHstList_mc.btn_list3_mc.time_txt.text = bf_sts_HfHst.STUP_HFHST_STS_TIME3;
   _root.All_HfHst_Mc.tab_HfHstList_mc.btn_list3_mc.ampm_mc.text = bf_sts_HfHst.STUP_HFHST_STS_AMPM3;
   _root.All_HfHst_Mc.tab_HfHstList_mc.btn_list4_mc.list_txt.text = bf_sts_HfHst.STUP_HFHST_STS_LSTTTL4;
   _root.All_HfHst_Mc.tab_HfHstList_mc.btn_list4_mc.listNo_txt.text = bf_sts_HfHst.STUP_HFHST_STS_LSTNO4 + ".";
   _root.All_HfHst_Mc.tab_HfHstList_mc.btn_list4_mc.date_txt.text = bf_sts_HfHst.STUP_HFHST_STS_DATE4;
   _root.All_HfHst_Mc.tab_HfHstList_mc.btn_list4_mc.time_txt.text = bf_sts_HfHst.STUP_HFHST_STS_TIME4;
   _root.All_HfHst_Mc.tab_HfHstList_mc.btn_list4_mc.ampm_mc.text = bf_sts_HfHst.STUP_HFHST_STS_AMPM4;
   _root.All_HfHst_Mc.tab_HfHstList_mc.btn_list5_mc.list_txt.text = bf_sts_HfHst.STUP_HFHST_STS_LSTTTL5;
   _root.All_HfHst_Mc.tab_HfHstList_mc.btn_list5_mc.listNo_txt.text = bf_sts_HfHst.STUP_HFHST_STS_LSTNO5 + ".";
   _root.All_HfHst_Mc.tab_HfHstList_mc.btn_list5_mc.date_txt.text = bf_sts_HfHst.STUP_HFHST_STS_DATE5;
   _root.All_HfHst_Mc.tab_HfHstList_mc.btn_list5_mc.time_txt.text = bf_sts_HfHst.STUP_HFHST_STS_TIME5;
   _root.All_HfHst_Mc.tab_HfHstList_mc.btn_list5_mc.ampm_mc.text = bf_sts_HfHst.STUP_HFHST_STS_AMPM5;
   _root.All_HfHst_Mc.btn_scrBar_mc._y = 95 + Number(bf_sts_HfHst.STUP_HFHST_STS_LSTOFS);
   _root.All_HfHst_Mc.btn_scrBar_mc._height = Number(bf_sts_HfHst.STUP_HFHST_STS_LSTSIZ);
   _root.All_HfHst_Mc.missedCall1_mc.gotoAndStop(Number(bf_sts_HfHst.STUP_HFHST_STS_RICON1));
   _root.All_HfHst_Mc.missedCall2_mc.gotoAndStop(Number(bf_sts_HfHst.STUP_HFHST_STS_RICON2));
   _root.All_HfHst_Mc.missedCall3_mc.gotoAndStop(Number(bf_sts_HfHst.STUP_HFHST_STS_RICON3));
   _root.All_HfHst_Mc.missedCall4_mc.gotoAndStop(Number(bf_sts_HfHst.STUP_HFHST_STS_RICON4));
   _root.All_HfHst_Mc.missedCall5_mc.gotoAndStop(Number(bf_sts_HfHst.STUP_HFHST_STS_RICON5));
   fc_com_HfpHstUpdStsStr();
}
function fc_com_HfpHstUpdStsStr()
{
   _root.All_HfHst_Mc.tab_btn_mc.btn_speedDial_mc.btn_text1.text = bf_sts_HfHst.STUP_HFHST_STR_SPDDAL;
   _root.All_HfHst_Mc.tab_btn_mc.btn_phoneBook_mc.btn_text1.text = bf_sts_HfHst.STUP_HFHST_STR_PHEBK;
   _root.All_HfHst_Mc.tab_btn_mc.btn_outGoingCall_mc.btn_text1.text = bf_sts_HfHst.STUP_HFHST_STR_OUTCALL;
   _root.All_HfHst_Mc.Dialing_text.text = bf_sts_HfHst.STUP_HFHST_STS_TTL;
   if(Number(bf_sts_com.STUP_COM_DSPLNG) == M_SET_LNG_POL)
   {
      _root.All_HfHst_Mc.tab_btn_mc.btn_inComingCall_mc.btn_text1.text = "";
      _root.All_HfHst_Mc.tab_btn_mc.btn_inComingCall_mc.mullan_mc.gotoAndStop(2);
   }
   else
   {
      _root.All_HfHst_Mc.tab_btn_mc.btn_inComingCall_mc.mullan_mc.gotoAndStop(1);
      _root.All_HfHst_Mc.tab_btn_mc.btn_inComingCall_mc.btn_text1.text = bf_sts_HfHst.STUP_HFHST_STR_INCALL;
   }
}
var text16BLFnt = new TextFormat();
text16BLFnt.bold = true;
text16BLFnt.font = "Tahoma";
text16BLFnt.size = 16;
text16BLFnt.align = "left";
text16BLFnt.color = 16777215;
if(this.nCurrentDispMode == this.N_MODE_NV)
{
   this.Av_Mult_Mc._x = this.N_MULTX_NV;
   this.All_HfHst_Mc._x = this.N_FULLX_NV;
}
else if(this.nCurrentDispMode == this.N_MODE_MULT)
{
   this.Av_Mult_Mc._x = this.N_MULTX_MULT;
   this.All_HfHst_Mc._x = this.N_FULLX_MULT;
   _root.Av_Mult_Mc.Pat_AvDisp_132x50_Mc._x = 58;
   _root.Av_Mult_Mc.Pat_AvDisp2_132x50_Mc._x = -1000;
}
else
{
   this.Av_Mult_Mc._x = this.N_MULTX_AV;
   this.All_HfHst_Mc._x = this.N_FULLX_AV;
   _root.Av_Mult_Mc.Pat_AvDisp_132x50_Mc._x = -1000;
   _root.Av_Mult_Mc.Pat_AvDisp2_132x50_Mc._x = 58;
}
_root.Av_Mult_Mc.time_mc._y = N_TIME_POS_Y;
