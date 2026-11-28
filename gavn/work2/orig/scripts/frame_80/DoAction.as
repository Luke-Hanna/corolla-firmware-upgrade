function fc_com_HfRcvSetHdlr()
{
   _root.All_HfRcv_Mc.btn_back_mc.onPress = fc_btn_HfRcvBackPressHdlr;
   _root.All_HfRcv_Mc.btn_back_mc.onRelease = _root.All_HfRcv_Mc.btn_back_mc.onReleaseOutside = fc_btn_HfRcvBackReleaseHdlr;
   _root.All_HfRcv_Mc.btn_lst1_mc.onPress = fc_btn_HfRcvMsgLst1PressHdlr;
   _root.All_HfRcv_Mc.btn_lst1_mc.onRelease = _root.All_HfRcv_Mc.btn_lst1_mc.onReleaseOutside = fc_btn_HfRcvMsgLst1ReleaseHdlr;
   _root.All_HfRcv_Mc.btn_lst2_mc.onPress = fc_btn_HfRcvMsgLst2PressHdlr;
   _root.All_HfRcv_Mc.btn_lst2_mc.onRelease = _root.All_HfRcv_Mc.btn_lst2_mc.onReleaseOutside = fc_btn_HfRcvMsgLst2ReleaseHdlr;
   _root.All_HfRcv_Mc.btn_lst3_mc.onPress = fc_btn_HfRcvMsgLst3PressHdlr;
   _root.All_HfRcv_Mc.btn_lst3_mc.onRelease = _root.All_HfRcv_Mc.btn_lst3_mc.onReleaseOutside = fc_btn_HfRcvMsgLst3ReleaseHdlr;
   _root.All_HfRcv_Mc.btn_lst4_mc.onPress = fc_btn_HfRcvMsgLst4PressHdlr;
   _root.All_HfRcv_Mc.btn_lst4_mc.onRelease = _root.All_HfRcv_Mc.btn_lst4_mc.onReleaseOutside = fc_btn_HfRcvMsgLst4ReleaseHdlr;
   _root.All_HfRcv_Mc.btn_lst5_mc.onPress = fc_btn_HfRcvMsgLst5PressHdlr;
   _root.All_HfRcv_Mc.btn_lst5_mc.onRelease = _root.All_HfRcv_Mc.btn_lst5_mc.onReleaseOutside = fc_btn_HfRcvMsgLst5ReleaseHdlr;
   _root.All_HfRcv_Mc.btn_tab1_mc.onPress = fc_btn_HfRcvMsgTab1PressHdlr;
   _root.All_HfRcv_Mc.btn_tab1_mc.onRelease = _root.All_HfRcv_Mc.btn_tab1_mc.onReleaseOutside = fc_btn_HfRcvMsgTab1ReleaseHdlr;
   _root.All_HfRcv_Mc.btn_tab2_mc.onPress = fc_btn_HfRcvMsgTab2PressHdlr;
   _root.All_HfRcv_Mc.btn_tab2_mc.onRelease = _root.All_HfRcv_Mc.btn_tab2_mc.onReleaseOutside = fc_btn_HfRcvMsgTab2ReleaseHdlr;
   _root.All_HfRcv_Mc.btn_tab3_mc.onPress = fc_btn_HfRcvMsgTab3PressHdlr;
   _root.All_HfRcv_Mc.btn_tab3_mc.onRelease = _root.All_HfRcv_Mc.btn_tab3_mc.onReleaseOutside = fc_btn_HfRcvMsgTab3ReleaseHdlr;
   _root.All_HfRcv_Mc.btn_tab4_mc.onPress = fc_btn_HfRcvMsgTab4PressHdlr;
   _root.All_HfRcv_Mc.btn_tab4_mc.onRelease = _root.All_HfRcv_Mc.btn_tab4_mc.onReleaseOutside = fc_btn_HfRcvMsgTab4ReleaseHdlr;
   _root.All_HfRcv_Mc.btn_tab5_mc.onPress = fc_btn_HfRcvMsgTab5PressHdlr;
   _root.All_HfRcv_Mc.btn_tab5_mc.onRelease = _root.All_HfRcv_Mc.btn_tab5_mc.onReleaseOutside = fc_btn_HfRcvMsgTab5ReleaseHdlr;
   _root.All_HfRcv_Mc.btn_lstUp_mc.onPress = fc_btn_HfRcvMsgLstUpPressHdlr;
   _root.All_HfRcv_Mc.btn_lstUp_mc.onRelease = _root.All_HfRcv_Mc.btn_lstUp_mc.onReleaseOutside = fc_btn_HfRcvMsgLstUpReleaseHdlr;
   _root.All_HfRcv_Mc.btn_lstDn_mc.onPress = fc_btn_HfRcvMsgLstDnPressHdlr;
   _root.All_HfRcv_Mc.btn_lstDn_mc.onRelease = _root.All_HfRcv_Mc.btn_lstDn_mc.onReleaseOutside = fc_btn_HfRcvMsgLstDnReleaseHdlr;
   _root.All_HfRcv_Mc.btn_setting_mc.onPress = fc_btn_HfpSetBtnPressHdlr;
   _root.All_HfRcv_Mc.btn_setting_mc.onRelease = _root.All_HfRcv_Mc.btn_setting_mc.onReleaseOutside = fc_btn_HfpSetBtnReleaseHdlr;
   _root.All_HfRcv_Mc.btn_prev_mc.onPress = fc_btn_HfpPrevBtnPressHdlr;
   _root.All_HfRcv_Mc.btn_prev_mc.onRelease = _root.All_HfRcv_Mc.btn_prev_mc.onReleaseOutside = fc_btn_HfpPrevBtnReleaseHdlr;
   _root.All_HfRcv_Mc.btn_next_mc.onPress = fc_btn_HfpNextBtnPressHdlr;
   _root.All_HfRcv_Mc.btn_next_mc.onRelease = _root.All_HfRcv_Mc.btn_next_mc.onReleaseOutside = fc_btn_HfpNextBtnReleaseHdlr;
   _root.All_HfRcv_Mc.btn_msg1_mc.onPress = fc_btn_HfpMsg1BtnPressHdlr;
   _root.All_HfRcv_Mc.btn_msg1_mc.onRelease = _root.All_HfRcv_Mc.btn_msg1_mc.onReleaseOutside = fc_btn_HfpMsg1BtnReleaseHdlr;
   _root.All_HfRcv_Mc.btn_msg2_mc.onPress = fc_btn_HfpMsg2BtnPressHdlr;
   _root.All_HfRcv_Mc.btn_msg2_mc.onRelease = _root.All_HfRcv_Mc.btn_msg2_mc.onReleaseOutside = fc_btn_HfpMsg2BtnReleaseHdlr;
   _root.All_HfRcv_Mc.btn_msg3_mc.onPress = fc_btn_HfpMsg3BtnPressHdlr;
   _root.All_HfRcv_Mc.btn_msg3_mc.onRelease = _root.All_HfRcv_Mc.btn_msg3_mc.onReleaseOutside = fc_btn_HfpMsg3BtnReleaseHdlr;
   _root.All_HfRcv_Mc.btn_msgtrn_mc.onPress = fc_btn_HfpMsgTrnBtnPressHdlr;
   _root.All_HfRcv_Mc.btn_msgtrn_mc.onRelease = _root.All_HfRcv_Mc.btn_msgtrn_mc.onReleaseOutside = fc_btn_HfpMsgTrnBtnReleaseHdlr;
   _root.All_HfRcv_Mc.btn_scrBas_mc.onPress = fc_btn_HfpSrcBarPressHdlr;
   _root.All_HfRcv_Mc.btn_scrBar_mc.onPress = fc_btn_NonPressHdlr;
}
function fc_com_HfRcvDelHdlr()
{
   delete _root.All_HfRcv_Mc.btn_lst1_mc.onPress;
   delete _root.All_HfRcv_Mc.btn_lst1_mc.onRelease;
   delete _root.All_HfRcv_Mc.btn_lst1_mc.onReleaseOutside;
   delete _root.All_HfRcv_Mc.btn_lst2_mc.onPress;
   delete _root.All_HfRcv_Mc.btn_lst2_mc.onRelease;
   delete _root.All_HfRcv_Mc.btn_lst2_mc.onReleaseOutside;
   delete _root.All_HfRcv_Mc.btn_lst3_mc.onPress;
   delete _root.All_HfRcv_Mc.btn_lst3_mc.onRelease;
   delete _root.All_HfRcv_Mc.btn_lst3_mc.onReleaseOutside;
   delete _root.All_HfRcv_Mc.btn_lst4_mc.onPress;
   delete _root.All_HfRcv_Mc.btn_lst4_mc.onRelease;
   delete _root.All_HfRcv_Mc.btn_lst4_mc.onReleaseOutside;
   delete _root.All_HfRcv_Mc.btn_lst5_mc.onPress;
   delete _root.All_HfRcv_Mc.btn_lst5_mc.onRelease;
   delete _root.All_HfRcv_Mc.btn_lst5_mc.onReleaseOutside;
   delete _root.All_HfRcv_Mc.btn_tab1_mc.onPress;
   delete _root.All_HfRcv_Mc.btn_tab1_mc.onRelease;
   delete _root.All_HfRcv_Mc.btn_tab1_mc.onReleaseOutside;
   delete _root.All_HfRcv_Mc.btn_tab2_mc.onPress;
   delete _root.All_HfRcv_Mc.btn_tab2_mc.onRelease;
   delete _root.All_HfRcv_Mc.btn_tab2_mc.onReleaseOutside;
   delete _root.All_HfRcv_Mc.btn_tab3_mc.onPress;
   delete _root.All_HfRcv_Mc.btn_tab3_mc.onRelease;
   delete _root.All_HfRcv_Mc.btn_tab3_mc.onReleaseOutside;
   delete _root.All_HfRcv_Mc.btn_tab4_mc.onPress;
   delete _root.All_HfRcv_Mc.btn_tab4_mc.onRelease;
   delete _root.All_HfRcv_Mc.btn_tab4_mc.onReleaseOutside;
   delete _root.All_HfRcv_Mc.btn_tab5_mc.onPress;
   delete _root.All_HfRcv_Mc.btn_tab5_mc.onRelease;
   delete _root.All_HfRcv_Mc.btn_tab5_mc.onReleaseOutside;
   delete _root.All_HfRcv_Mc.btn_lstUp_mc.onPress;
   delete _root.All_HfRcv_Mc.btn_lstUp_mc.onRelease;
   delete _root.All_HfRcv_Mc.btn_lstUp_mc.onReleaseOutside;
   delete _root.All_HfRcv_Mc.btn_lstDn_mc.onPress;
   delete _root.All_HfRcv_Mc.btn_lstDn_mc.onRelease;
   delete _root.All_HfRcv_Mc.btn_lstDn_mc.onReleaseOutside;
   delete _root.All_HfRcv_Mc.btn_setting_mc.onPress;
   delete _root.All_HfRcv_Mc.btn_setting_mc.onRelease;
   delete _root.All_HfRcv_Mc.btn_setting_mc.onReleaseOutside;
   delete _root.All_HfRcv_Mc.btn_prev_mc.onPress;
   delete _root.All_HfRcv_Mc.btn_prev_mc.onRelease;
   delete _root.All_HfRcv_Mc.btn_prev_mc.onReleaseOutside;
   delete _root.All_HfRcv_Mc.btn_next_mc.onPress;
   delete _root.All_HfRcv_Mc.btn_next_mc.onRelease;
   delete _root.All_HfRcv_Mc.btn_next_mc.onReleaseOutside;
   delete _root.All_HfRcv_Mc.btn_msg1_mc.onPress;
   delete _root.All_HfRcv_Mc.btn_msg1_mc.onRelease;
   delete _root.All_HfRcv_Mc.btn_msg1_mc.onReleaseOutside;
   delete _root.All_HfRcv_Mc.btn_msg2_mc.onPress;
   delete _root.All_HfRcv_Mc.btn_msg2_mc.onRelease;
   delete _root.All_HfRcv_Mc.btn_msg2_mc.onReleaseOutside;
   delete _root.All_HfRcv_Mc.btn_msg3_mc.onPress;
   delete _root.All_HfRcv_Mc.btn_msg3_mc.onRelease;
   delete _root.All_HfRcv_Mc.btn_msg3_mc.onReleaseOutside;
   delete _root.All_HfRcv_Mc.btn_msgtrn_mc.onPress;
   delete _root.All_HfRcv_Mc.btn_msgtrn_mc.onRelease;
   delete _root.All_HfRcv_Mc.btn_msgtrn_mc.onReleaseOutside;
   delete this.All_HfRcv_Mc.btn_scrBas_mc.onPress;
   delete this.All_HfRcv_Mc.btn_scrBar_mc.onPress;
}
function fc_com_HfRcvUpdBtn()
{
   fc_com_SetBtn(_root.All_HfRcv_Mc.btn_lst1_mc,Number(bf_sts_HfRcv.STUP_HFRCV_BTN_LIST1));
   fc_com_SetBtn(_root.All_HfRcv_Mc.btn_lst2_mc,Number(bf_sts_HfRcv.STUP_HFRCV_BTN_LIST2));
   fc_com_SetBtn(_root.All_HfRcv_Mc.btn_lst3_mc,Number(bf_sts_HfRcv.STUP_HFRCV_BTN_LIST3));
   fc_com_SetBtn(_root.All_HfRcv_Mc.btn_lst4_mc,Number(bf_sts_HfRcv.STUP_HFRCV_BTN_LIST4));
   fc_com_SetBtn(_root.All_HfRcv_Mc.btn_lst5_mc,Number(bf_sts_HfRcv.STUP_HFRCV_BTN_LIST5));
   fc_com_SetScrBtn(_root.All_HfRcv_Mc.btn_tab1_mc,Number(bf_sts_HfRcv.STUP_HFRCV_BTN_SRCTAB1));
   fc_com_SetScrBtn(_root.All_HfRcv_Mc.btn_tab2_mc,Number(bf_sts_HfRcv.STUP_HFRCV_BTN_SRCTAB2));
   fc_com_SetScrBtn(_root.All_HfRcv_Mc.btn_tab3_mc,Number(bf_sts_HfRcv.STUP_HFRCV_BTN_SRCTAB3));
   fc_com_SetScrBtn(_root.All_HfRcv_Mc.btn_tab4_mc,Number(bf_sts_HfRcv.STUP_HFRCV_BTN_SRCTAB4));
   fc_com_SetScrBtn(_root.All_HfRcv_Mc.btn_tab5_mc,Number(bf_sts_HfRcv.STUP_HFRCV_BTN_SRCTAB5));
   fc_com_SetBtn(_root.All_HfRcv_Mc.btn_lstUp_mc,Number(bf_sts_HfRcv.STUP_HFRCV_BTN_LSTUP));
   fc_com_SetBtn(_root.All_HfRcv_Mc.btn_lstDn_mc,Number(bf_sts_HfRcv.STUP_HFRCV_BTN_LSTDN));
   fc_com_SetBtn(_root.All_HfRcv_Mc.btn_prev_mc,Number(bf_sts_HfRcv.STUP_HFRCV_BTN_PREV));
   fc_com_SetBtn(_root.All_HfRcv_Mc.btn_next_mc,Number(bf_sts_HfRcv.STUP_HFRCV_BTN_NEXT));
   fc_com_SetBtn(_root.All_HfRcv_Mc.btn_msg1_mc,Number(bf_sts_HfRcv.STUP_HFRCV_BTN_MSG1));
   fc_com_SetBtn(_root.All_HfRcv_Mc.btn_msg2_mc,Number(bf_sts_HfRcv.STUP_HFRCV_BTN_MSG2));
   fc_com_SetBtn(_root.All_HfRcv_Mc.btn_msg3_mc,Number(bf_sts_HfRcv.STUP_HFRCV_BTN_MSG3));
   fc_com_SetBtn(_root.All_HfRcv_Mc.btn_setting_mc,Number(bf_sts_HfRcv.STUP_HFRCV_BTN_SET));
   fc_com_SetBtn(_root.All_HfRcv_Mc.btn_back_mc,Number(bf_sts_HfRcv.STUP_HFRCV_BTN_BACK));
   fc_com_SetBtn(_root.All_HfRcv_Mc.btn_msgtrn_mc,Number(bf_sts_HfRcv.STUP_HFRCV_BTN_MSGTRN));
   fc_com_HfRcvBtnColUpd();
}
function fc_com_HfRcvUpdSts()
{
   var _loc2_;
   _root.All_HfRcv_Mc.battery_mc.gotoAndStop(Number(bf_sts_HfRcv.STUP_HFRCV_STS_BAT));
   _root.All_HfRcv_Mc.bt_mc.gotoAndStop(Number(bf_sts_HfRcv.STUP_HFRCV_STS_BLT));
   _root.All_HfRcv_Mc.eleLevel_mc.gotoAndStop(Number(bf_sts_HfRcv.STUP_HFRCV_STS_ANT));
   _root.All_HfRcv_Mc.ram_mc.gotoAndStop(Number(bf_sts_HfRcv.STUP_HFRCV_STS_RMA));
   _root.All_HfRcv_Mc.date1_text.text = bf_sts_HfRcv.STUP_HFRCV_STS_DATE1;
   _root.All_HfRcv_Mc.time1_text.text = bf_sts_HfRcv.STUP_HFRCV_STS_TIME1;
   _root.All_HfRcv_Mc.amOrPm1_text.text = bf_sts_HfRcv.STUP_HFRCV_STS_AMPM1;
   _root.All_HfRcv_Mc.date2_text.text = bf_sts_HfRcv.STUP_HFRCV_STS_DATE2;
   _root.All_HfRcv_Mc.time2_text.text = bf_sts_HfRcv.STUP_HFRCV_STS_TIME2;
   _root.All_HfRcv_Mc.amOrPm2_text.text = bf_sts_HfRcv.STUP_HFRCV_STS_AMPM2;
   _root.All_HfRcv_Mc.date3_text.text = bf_sts_HfRcv.STUP_HFRCV_STS_DATE3;
   _root.All_HfRcv_Mc.time3_text.text = bf_sts_HfRcv.STUP_HFRCV_STS_TIME3;
   _root.All_HfRcv_Mc.amOrPm3_text.text = bf_sts_HfRcv.STUP_HFRCV_STS_AMPM3;
   _root.All_HfRcv_Mc.date4_text.text = bf_sts_HfRcv.STUP_HFRCV_STS_DATE4;
   _root.All_HfRcv_Mc.time4_text.text = bf_sts_HfRcv.STUP_HFRCV_STS_TIME4;
   _root.All_HfRcv_Mc.amOrPm4_text.text = bf_sts_HfRcv.STUP_HFRCV_STS_AMPM4;
   _root.All_HfRcv_Mc.date5_text.text = bf_sts_HfRcv.STUP_HFRCV_STS_DATE5;
   _root.All_HfRcv_Mc.time5_text.text = bf_sts_HfRcv.STUP_HFRCV_STS_TIME5;
   _root.All_HfRcv_Mc.amOrPm5_text.text = bf_sts_HfRcv.STUP_HFRCV_STS_AMPM5;
   _root.All_HfRcv_Mc.mail1_mc.gotoAndStop(Number(bf_sts_HfRcv.STUP_HFRCV_STS_STS1));
   _root.All_HfRcv_Mc.mail2_mc.gotoAndStop(Number(bf_sts_HfRcv.STUP_HFRCV_STS_STS2));
   _root.All_HfRcv_Mc.mail3_mc.gotoAndStop(Number(bf_sts_HfRcv.STUP_HFRCV_STS_STS3));
   _root.All_HfRcv_Mc.mail4_mc.gotoAndStop(Number(bf_sts_HfRcv.STUP_HFRCV_STS_STS4));
   _root.All_HfRcv_Mc.mail5_mc.gotoAndStop(Number(bf_sts_HfRcv.STUP_HFRCV_STS_STS5));
   _root.All_HfRcv_Mc.btn_msg1_mc.btn_text.text = bf_sts_HfRcv.STUP_HFRCV_STS_MSGACT1;
   _root.All_HfRcv_Mc.btn_msg2_mc.btn_text.text = bf_sts_HfRcv.STUP_HFRCV_STS_MSGACT2;
   _root.All_HfRcv_Mc.btn_msg3_mc.btn_text.text = bf_sts_HfRcv.STUP_HFRCV_STS_MSGACT3;
   _root.All_HfRcv_Mc.btn_scrBar_mc._y = 95 + Number(bf_sts_HfRcv.STUP_HFRCV_STS_LSTOFS);
   _root.All_HfRcv_Mc.btn_scrBar_mc._height = Number(bf_sts_HfRcv.STUP_HFRCV_STS_LSTSIZ);
   _root.All_HfRcv_Mc.btn_setting_mc.btn_text.text = bf_sts_HfRcv.STUP_HFRCV_STR_SET;
   _root.All_HfRcv_Mc.message_mc.text = bf_sts_HfRcv.STUP_HFRCV_STR_TIL;
   _root.All_HfRcv_Mc.btn_msgtrn_mc.btn_text.text = bf_sts_HfRcv.STUP_HFRCV_STR_MSGTRN;
}
function fc_com_HfRcvBtnColUpd()
{
   _root.hfrcv_btn_src1 = fc_com_SkinClrScrBtnUpd(_root.hfrcv_btn_src1,_root.All_HfRcv_Mc.SkinChg_tab1_mc,Number(bf_sts_HfRcv.STUP_HFRCV_BTN_SRCTAB1));
   _root.hfrcv_btn_src2 = fc_com_SkinClrScrBtnUpd(_root.hfrcv_btn_src2,_root.All_HfRcv_Mc.SkinChg_tab2_mc,Number(bf_sts_HfRcv.STUP_HFRCV_BTN_SRCTAB2));
   _root.hfrcv_btn_src3 = fc_com_SkinClrScrBtnUpd(_root.hfrcv_btn_src3,_root.All_HfRcv_Mc.SkinChg_tab3_mc,Number(bf_sts_HfRcv.STUP_HFRCV_BTN_SRCTAB3));
   _root.hfrcv_btn_src4 = fc_com_SkinClrScrBtnUpd(_root.hfrcv_btn_src4,_root.All_HfRcv_Mc.SkinChg_tab4_mc,Number(bf_sts_HfRcv.STUP_HFRCV_BTN_SRCTAB4));
   _root.hfrcv_btn_src5 = fc_com_SkinClrScrBtnUpd(_root.hfrcv_btn_src5,_root.All_HfRcv_Mc.SkinChg_tab5_mc,Number(bf_sts_HfRcv.STUP_HFRCV_BTN_SRCTAB5));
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
   this.All_HfRcv_Mc._x = this.N_FULLX_NV;
}
else if(this.nCurrentDispMode == this.N_MODE_MULT)
{
   this.Av_Mult_Mc._x = this.N_MULTX_MULT;
   this.All_HfRcv_Mc._x = this.N_FULLX_MULT;
   _root.Av_Mult_Mc.Pat_AvDisp_132x50_Mc._x = 58;
   _root.Av_Mult_Mc.Pat_AvDisp2_132x50_Mc._x = -1000;
}
else
{
   this.Av_Mult_Mc._x = this.N_MULTX_AV;
   this.All_HfRcv_Mc._x = this.N_FULLX_AV;
   _root.Av_Mult_Mc.Pat_AvDisp_132x50_Mc._x = -1000;
   _root.Av_Mult_Mc.Pat_AvDisp2_132x50_Mc._x = 58;
}
_root.Av_Mult_Mc.time_mc._y = N_TIME_NON;
