function fc_com_HfOdlSetHdlr()
{
   _root.All_HfOdl_Mc.btn_back_mc.onPress = fc_btn_HfOdlBackBtnPressHdlr;
   _root.All_HfOdl_Mc.btn_back_mc.onRelease = _root.All_HfOdl_Mc.btn_back_mc.onReleaseOutside = fc_btn_HfOdlBackBtnReleaseHdlr;
   _root.All_HfOdl_Mc.btn_deleteAll_mc.onPress = fc_btn_HfOdlDeletAllBtnPressHdlr;
   _root.All_HfOdl_Mc.btn_deleteAll_mc.onRelease = _root.All_HfOdl_Mc.btn_deleteAll_mc.onReleaseOutside = fc_btn_HfOdlDeletAllBtnReleaseHdlr;
   _root.All_HfOdl_Mc.tab_spdDialList_mc.btn_list1_mc.onPress = fc_btn_HfOdlList1BtnPressHdlr;
   _root.All_HfOdl_Mc.tab_spdDialList_mc.btn_list1_mc.onRelease = _root.All_HfOdl_Mc.tab_spdDialList_mc.btn_list1_mc.onReleaseOutside = fc_btn_HfOdlList1BtnReleaseHdlr;
   _root.All_HfOdl_Mc.tab_spdDialList_mc.btn_list2_mc.onPress = fc_btn_HfOdlList2BtnPressHdlr;
   _root.All_HfOdl_Mc.tab_spdDialList_mc.btn_list2_mc.onRelease = _root.All_HfOdl_Mc.tab_spdDialList_mc.btn_list2_mc.onReleaseOutside = fc_btn_HfOdlList2BtnReleaseHdlr;
   _root.All_HfOdl_Mc.tab_spdDialList_mc.btn_list3_mc.onPress = fc_btn_HfOdlList3BtnPressHdlr;
   _root.All_HfOdl_Mc.tab_spdDialList_mc.btn_list3_mc.onRelease = _root.All_HfOdl_Mc.tab_spdDialList_mc.btn_list3_mc.onReleaseOutside = fc_btn_HfOdlList3BtnReleaseHdlr;
   _root.All_HfOdl_Mc.tab_spdDialList_mc.btn_list4_mc.onPress = fc_btn_HfOdlList4BtnPressHdlr;
   _root.All_HfOdl_Mc.tab_spdDialList_mc.btn_list4_mc.onRelease = _root.All_HfOdl_Mc.tab_spdDialList_mc.btn_list4_mc.onReleaseOutside = fc_btn_HfOdlList4BtnReleaseHdlr;
   _root.All_HfOdl_Mc.tab_spdDialList_mc.btn_list5_mc.onPress = fc_btn_HfOdlList5BtnPressHdlr;
   _root.All_HfOdl_Mc.tab_spdDialList_mc.btn_list5_mc.onRelease = _root.All_HfOdl_Mc.tab_spdDialList_mc.btn_list5_mc.onReleaseOutside = fc_btn_HfOdlList5BtnReleaseHdlr;
   _root.All_HfOdl_Mc.tab_btn_mc.btn_speedDial_mc.onPress = fc_btn_HfOdlBtnPressHdlr;
   _root.All_HfOdl_Mc.tab_btn_mc.btn_speedDial_mc.onRelease = _root.All_HfOdl_Mc.tab_btn_mc.btn_speedDial_mc.onReleaseOutside = fc_btn_HfOdlBtnReleaseHdlr;
   _root.All_HfOdl_Mc.tab_btn_mc.btn_phoneBook_mc.onPress = fc_btn_HfOdlPheBkBtnPressHdlr;
   _root.All_HfOdl_Mc.tab_btn_mc.btn_phoneBook_mc.onRelease = _root.All_HfOdl_Mc.tab_btn_mc.btn_phoneBook_mc.onReleaseOutside = fc_btn_HfOdlPheBkBtnReleaseHdlr;
   _root.All_HfOdl_Mc.tab_btn_mc.btn_outGoingCall_mc.onPress = fc_btn_HfOdlOutGoCallBtnPressHdlr;
   _root.All_HfOdl_Mc.tab_btn_mc.btn_outGoingCall_mc.onRelease = _root.All_HfOdl_Mc.tab_btn_mc.btn_outGoingCall_mc.onReleaseOutside = fc_btn_HfOdlOutGoCallBtnReleaseHdlr;
   _root.All_HfOdl_Mc.tab_btn_mc.btn_inComingCall_mc.onPress = fc_btn_HfOdlInComCallBtnPressHdlr;
   _root.All_HfOdl_Mc.tab_btn_mc.btn_inComingCall_mc.onRelease = _root.All_HfOdl_Mc.tab_btn_mc.btn_inComingCall_mc.onReleaseOutside = fc_btn_HfOdlInComCallBtnReleaseHdlr;
   _root.All_HfOdl_Mc.btn_listUp_mc.onPress = fc_btn_HfOdlListUpBtnPressHdlr;
   _root.All_HfOdl_Mc.btn_listUp_mc.onRelease = _root.All_HfOdl_Mc.btn_listUp_mc.onReleaseOutside = fc_btn_HfOdlListUpBtnReleaseHdlr;
   _root.All_HfOdl_Mc.btn_listDown_mc.onPress = fc_btn_HfOdlListDownBtnPressHdlr;
   _root.All_HfOdl_Mc.btn_listDown_mc.onRelease = _root.All_HfOdl_Mc.btn_listDown_mc.onReleaseOutside = fc_btn_HfOdlListDownBtnReleaseHdlr;
   _root.All_HfOdl_Mc.btn_scrBas_mc.onPress = fc_btn_HfpSrcBarPressHdlr;
   _root.All_HfOdl_Mc.btn_scrBar_mc.onPress = fc_btn_NonPressHdlr;
}
function fc_com_HfOdlDelHdlr()
{
   delete _root.All_HfOdl_Mc.btn_back_mc.onPress;
   delete _root.All_HfOdl_Mc.btn_back_mc.onRelease;
   delete _root.All_HfOdl_Mc.btn_back_mc.onReleaseOutside;
   delete _root.All_HfOdl_Mc.btn_deleteAll_mc.onPress;
   delete _root.All_HfOdl_Mc.btn_deleteAll_mc.onRelease;
   delete _root.All_HfOdl_Mc.btn_deleteAll_mc.onReleaseOutside;
   delete _root.All_HfOdl_Mc.tab_spdDialList_mc.btn_list1_mc.onPress;
   delete _root.All_HfOdl_Mc.tab_spdDialList_mc.btn_list1_mc.onRelease;
   delete _root.All_HfOdl_Mc.tab_spdDialList_mc.btn_list1_mc.onReleaseOutside;
   delete _root.All_HfOdl_Mc.tab_spdDialList_mc.btn_list2_mc.onPress;
   delete _root.All_HfOdl_Mc.tab_spdDialList_mc.btn_list2_mc.onRelease;
   delete _root.All_HfOdl_Mc.tab_spdDialList_mc.btn_list2_mc.onReleaseOutside;
   delete _root.All_HfOdl_Mc.tab_spdDialList_mc.btn_list3_mc.onPress;
   delete _root.All_HfOdl_Mc.tab_spdDialList_mc.btn_list3_mc.onRelease;
   delete _root.All_HfOdl_Mc.tab_spdDialList_mc.btn_list3_mc.onReleaseOutside;
   delete _root.All_HfOdl_Mc.tab_spdDialList_mc.btn_list4_mc.onPress;
   delete _root.All_HfOdl_Mc.tab_spdDialList_mc.btn_list4_mc.onRelease;
   delete _root.All_HfOdl_Mc.tab_spdDialList_mc.btn_list4_mc.onReleaseOutside;
   delete _root.All_HfOdl_Mc.tab_spdDialList_mc.btn_list5_mc.onPress;
   delete _root.All_HfOdl_Mc.tab_spdDialList_mc.btn_list5_mc.onRelease;
   delete _root.All_HfOdl_Mc.tab_spdDialList_mc.btn_list5_mc.onReleaseOutside;
   delete _root.All_HfOdl_Mc.tab_btn_mc.btn_speedDial_mc.onPress;
   delete _root.All_HfOdl_Mc.tab_btn_mc.btn_speedDial_mc.onRelease;
   delete _root.All_HfOdl_Mc.tab_btn_mc.btn_speedDial_mc.onReleaseOutside;
   delete _root.All_HfOdl_Mc.tab_btn_mc.btn_phoneBook_mc.onPress;
   delete _root.All_HfOdl_Mc.tab_btn_mc.btn_phoneBook_mc.onRelease;
   delete _root.All_HfOdl_Mc.tab_btn_mc.btn_phoneBook_mc.onReleaseOutside;
   delete _root.All_HfOdl_Mc.tab_btn_mc.btn_outGoingCall_mc.onPress;
   delete _root.All_HfOdl_Mc.tab_btn_mc.btn_outGoingCall_mc.onRelease;
   delete _root.All_HfOdl_Mc.tab_btn_mc.btn_outGoingCall_mc.onReleaseOutside;
   delete _root.All_HfOdl_Mc.tab_btn_mc.btn_inComingCall_mc.onPress;
   delete _root.All_HfOdl_Mc.tab_btn_mc.btn_inComingCall_mc.onRelease;
   delete _root.All_HfOdl_Mc.tab_btn_mc.btn_inComingCall_mc.onReleaseOutside;
   delete _root.All_HfOdl_Mc.btn_listUp_mc.onPress;
   delete _root.All_HfOdl_Mc.btn_listUp_mc.onRelease;
   delete _root.All_HfOdl_Mc.btn_listUp_mc.onReleaseOutside;
   delete _root.All_HfOdl_Mc.btn_listDown_mc.onPress;
   delete _root.All_HfOdl_Mc.btn_listDown_mc.onRelease;
   delete _root.All_HfOdl_Mc.btn_listDown_mc.onReleaseOutside;
   delete this.All_HfOdl_Mc.btn_scrBas_mc.onPress;
   delete this.All_HfOdl_Mc.btn_scrBar_mc.onPress;
}
function fc_com_HfOdlUpdBtn()
{
   fc_com_SetBtn(_root.All_HfOdl_Mc.tab_spdDialList_mc.btn_list1_mc,Number(bf_sts_HfOdl.STUP_HFODL_BTN_LST1));
   fc_com_SetBtn(_root.All_HfOdl_Mc.tab_spdDialList_mc.btn_list2_mc,Number(bf_sts_HfOdl.STUP_HFODL_BTN_LST2));
   fc_com_SetBtn(_root.All_HfOdl_Mc.tab_spdDialList_mc.btn_list3_mc,Number(bf_sts_HfOdl.STUP_HFODL_BTN_LST3));
   fc_com_SetBtn(_root.All_HfOdl_Mc.tab_spdDialList_mc.btn_list4_mc,Number(bf_sts_HfOdl.STUP_HFODL_BTN_LST4));
   fc_com_SetBtn(_root.All_HfOdl_Mc.tab_spdDialList_mc.btn_list5_mc,Number(bf_sts_HfOdl.STUP_HFODL_BTN_LST5));
   fc_com_SetBtn(_root.All_HfOdl_Mc.tab_btn_mc.btn_speedDial_mc,Number(bf_sts_HfOdl.STUP_HFODL_BTN_SPDDAL));
   fc_com_SetBtn(_root.All_HfOdl_Mc.tab_btn_mc.btn_phoneBook_mc,Number(bf_sts_HfOdl.STUP_HFODL_BTN_PHEBK));
   fc_com_SetBtn(_root.All_HfOdl_Mc.tab_btn_mc.btn_outGoingCall_mc,Number(bf_sts_HfOdl.STUP_HFODL_BTN_OUTCALL));
   fc_com_SetBtn(_root.All_HfOdl_Mc.tab_btn_mc.btn_inComingCall_mc,Number(bf_sts_HfOdl.STUP_HFODL_BTN_INCALL));
   fc_com_SetBtn(_root.All_HfOdl_Mc.btn_deleteAll_mc,Number(bf_sts_HfOdl.STUP_HFODL_BTN_DELALL));
   fc_com_SetBtn(_root.All_HfOdl_Mc.btn_listUp_mc,Number(bf_sts_HfOdl.STUP_HFODL_BTN_LSTUP));
   fc_com_SetBtn(_root.All_HfOdl_Mc.btn_listDown_mc,Number(bf_sts_HfOdl.STUP_HFODL_BTN_LSTDN));
   fc_com_SetBtn(_root.All_HfOdl_Mc.btn_back_mc,Number(bf_sts_HfOdl.STUP_HFODL_BTN_BACK));
}
function fc_com_HfOdlUpdSts()
{
   var _loc6_;
   var _loc2_;
   var _loc3_ = [0,18,26,35,43,52];
   var _loc5_ = [330,311,303,294,286,277];
   var _loc4_ = [5,24,32,41,49,58];
   _root.All_HfOdl_Mc.phoneName_text.text = bf_sts_HfOdl.STUP_HFODL_STS_TELNAME;
   _root.Av_Mult_Mc.eleLevel_mc.gotoAndStop(Number(bf_sts_HfOdl.STUP_HFODL_STS_ANT));
   _root.Av_Mult_Mc.BT_mc.gotoAndStop(Number(bf_sts_HfOdl.STUP_HFODL_STS_BLT));
   _root.Av_Mult_Mc.battery_mc.gotoAndStop(Number(bf_sts_HfOdl.STUP_HFODL_STS_BAT));
   _root.Av_Mult_Mc.rma_mc.gotoAndStop(Number(bf_sts_HfOdl.STUP_HFODL_STS_RMA));
   _root.All_HfOdl_Mc.tab_spdDialList_mc.btn_list1_mc.list_txt.text = bf_sts_HfOdl.STUP_HFODL_STS_LSTTTL1;
   _root.All_HfOdl_Mc.tab_spdDialList_mc.btn_list1_mc.listNo_txt.text = bf_sts_HfOdl.STUP_HFODL_STS_LSTNO1 + ".";
   _loc2_ = bf_sts_HfOdl.STUP_HFODL_STS_LSTNO1.length;
   if(_loc2_ > 5)
   {
      _loc2_ = 5;
   }
   _root.All_HfOdl_Mc.tab_spdDialList_mc.btn_list1_mc.listNo_txt._width = _loc3_[_loc2_];
   _root.All_HfOdl_Mc.tab_spdDialList_mc.btn_list1_mc.list_txt._width = _loc5_[_loc2_];
   _root.All_HfOdl_Mc.tab_spdDialList_mc.btn_list1_mc.list_txt._x = _loc4_[_loc2_];
   _root.All_HfOdl_Mc.tab_spdDialList_mc.btn_list2_mc.list_txt.text = bf_sts_HfOdl.STUP_HFODL_STS_LSTTTL2;
   _root.All_HfOdl_Mc.tab_spdDialList_mc.btn_list2_mc.listNo_txt.text = bf_sts_HfOdl.STUP_HFODL_STS_LSTNO2 + ".";
   _loc2_ = bf_sts_HfOdl.STUP_HFODL_STS_LSTNO2.length;
   if(_loc2_ > 5)
   {
      _loc2_ = 5;
   }
   _root.All_HfOdl_Mc.tab_spdDialList_mc.btn_list2_mc.listNo_txt._width = _loc3_[_loc2_];
   _root.All_HfOdl_Mc.tab_spdDialList_mc.btn_list2_mc.list_txt._width = _loc5_[_loc2_];
   _root.All_HfOdl_Mc.tab_spdDialList_mc.btn_list2_mc.list_txt._x = _loc4_[_loc2_];
   _root.All_HfOdl_Mc.tab_spdDialList_mc.btn_list3_mc.list_txt.text = bf_sts_HfOdl.STUP_HFODL_STS_LSTTTL3;
   _root.All_HfOdl_Mc.tab_spdDialList_mc.btn_list3_mc.listNo_txt.text = bf_sts_HfOdl.STUP_HFODL_STS_LSTNO3 + ".";
   _loc2_ = bf_sts_HfOdl.STUP_HFODL_STS_LSTNO3.length;
   if(_loc2_ > 5)
   {
      _loc2_ = 5;
   }
   _root.All_HfOdl_Mc.tab_spdDialList_mc.btn_list3_mc.listNo_txt._width = _loc3_[_loc2_];
   _root.All_HfOdl_Mc.tab_spdDialList_mc.btn_list3_mc.list_txt._width = _loc5_[_loc2_];
   _root.All_HfOdl_Mc.tab_spdDialList_mc.btn_list3_mc.list_txt._x = _loc4_[_loc2_];
   _root.All_HfOdl_Mc.tab_spdDialList_mc.btn_list4_mc.list_txt.text = bf_sts_HfOdl.STUP_HFODL_STS_LSTTTL4;
   _root.All_HfOdl_Mc.tab_spdDialList_mc.btn_list4_mc.listNo_txt.text = bf_sts_HfOdl.STUP_HFODL_STS_LSTNO4 + ".";
   _loc2_ = bf_sts_HfOdl.STUP_HFODL_STS_LSTNO4.length;
   if(_loc2_ > 5)
   {
      _loc2_ = 5;
   }
   _root.All_HfOdl_Mc.tab_spdDialList_mc.btn_list4_mc.listNo_txt._width = _loc3_[_loc2_];
   _root.All_HfOdl_Mc.tab_spdDialList_mc.btn_list4_mc.list_txt._width = _loc5_[_loc2_];
   _root.All_HfOdl_Mc.tab_spdDialList_mc.btn_list4_mc.list_txt._x = _loc4_[_loc2_];
   _root.All_HfOdl_Mc.tab_spdDialList_mc.btn_list5_mc.list_txt.text = bf_sts_HfOdl.STUP_HFODL_STS_LSTTTL5;
   _root.All_HfOdl_Mc.tab_spdDialList_mc.btn_list5_mc.listNo_txt.text = bf_sts_HfOdl.STUP_HFODL_STS_LSTNO5 + ".";
   _loc2_ = bf_sts_HfOdl.STUP_HFODL_STS_LSTNO5.length;
   if(_loc2_ > 5)
   {
      _loc2_ = 5;
   }
   _root.All_HfOdl_Mc.tab_spdDialList_mc.btn_list5_mc.listNo_txt._width = _loc3_[_loc2_];
   _root.All_HfOdl_Mc.tab_spdDialList_mc.btn_list5_mc.list_txt._width = _loc5_[_loc2_];
   _root.All_HfOdl_Mc.tab_spdDialList_mc.btn_list5_mc.list_txt._x = _loc4_[_loc2_];
   if(Number(bf_sts_HfOdl.STUP_HFODL_STS_LSTPOS) == 1)
   {
      _root.All_HfOdl_Mc.btn_scrBar_mc._y = 95;
   }
   else if(Number(bf_sts_HfOdl.STUP_HFODL_STS_LSTPOS) == 6)
   {
      _root.All_HfOdl_Mc.btn_scrBar_mc._y = 124;
   }
   fc_com_HfpOdlUpdStsStr();
}
function fc_com_HfpOdlUpdStsStr()
{
   _root.All_HfOdl_Mc.tab_btn_mc.btn_speedDial_mc.btn_text1.text = bf_sts_HfOdl.STUP_HFODL_STR_SPDDAL;
   _root.All_HfOdl_Mc.tab_btn_mc.btn_phoneBook_mc.btn_text1.text = bf_sts_HfOdl.STUP_HFODL_STR_PHEBK;
   _root.All_HfOdl_Mc.tab_btn_mc.btn_outGoingCall_mc.btn_text1.text = bf_sts_HfOdl.STUP_HFODL_STR_OUTCALL;
   _root.All_HfOdl_Mc.btn_deleteAll_mc.btn_text.text = bf_sts_HfOdl.STUP_HFODL_STR_DELALL;
   _root.All_HfOdl_Mc.Dialing_text.text = bf_sts_HfOdl.STUP_HFODL_STS_TTL;
   if(Number(bf_sts_com.STUP_COM_DSPLNG) == M_SET_LNG_POL)
   {
      _root.All_HfOdl_Mc.tab_btn_mc.btn_inComingCall_mc.btn_text1.text = "";
      _root.All_HfOdl_Mc.tab_btn_mc.btn_inComingCall_mc.mullan_mc.gotoAndStop(2);
   }
   else
   {
      _root.All_HfOdl_Mc.tab_btn_mc.btn_inComingCall_mc.mullan_mc.gotoAndStop(1);
      _root.All_HfOdl_Mc.tab_btn_mc.btn_inComingCall_mc.btn_text1.text = bf_sts_HfOdl.STUP_HFODL_STR_INCALL;
   }
}
var text16BLFnt = new TextFormat();
text16BLFnt.bold = true;
text16BLFnt.font = "Tahoma";
text16BLFnt.size = 16;
text16BLFnt.align = "left";
if(this.nCurrentDispMode == this.N_MODE_NV)
{
   this.Av_Mult_Mc._x = this.N_MULTX_NV;
   this.All_HfOdl_Mc._x = this.N_FULLX_NV;
}
else if(this.nCurrentDispMode == this.N_MODE_MULT)
{
   this.Av_Mult_Mc._x = this.N_MULTX_MULT;
   this.All_HfOdl_Mc._x = this.N_FULLX_MULT;
   _root.Av_Mult_Mc.Pat_AvDisp_132x50_Mc._x = 58;
   _root.Av_Mult_Mc.Pat_AvDisp2_132x50_Mc._x = -1000;
}
else
{
   this.Av_Mult_Mc._x = this.N_MULTX_AV;
   this.All_HfOdl_Mc._x = this.N_FULLX_AV;
   _root.Av_Mult_Mc.Pat_AvDisp_132x50_Mc._x = -1000;
   _root.Av_Mult_Mc.Pat_AvDisp2_132x50_Mc._x = 58;
}
_root.Av_Mult_Mc.time_mc._y = N_TIME_POS_Y;
