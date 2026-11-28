function fc_com_BtaSetSetHdlr()
{
   this.Bta_Setting_Mc.btn_close_mc.onPress = fc_btn_BtaSetClosePressHdlr;
   this.Bta_Setting_Mc.btn_close_mc.onRelease = fc_btn_BtaSetCloseReleaseHdlr;
   this.Bta_Setting_Mc.btn_close_mc.onReleaseOutside = fc_btn_BtaSetCloseReleaseHdlr;
   this.Bta_Setting_Mc.btn_RptOn_mc.onPress = fc_btn_BtaSetRptOnPressHdlr;
   this.Bta_Setting_Mc.btn_RptOn_mc.onRelease = fc_btn_BtaSetRptOnReleaseHdlr;
   this.Bta_Setting_Mc.btn_RptOn_mc.onReleaseOutside = fc_btn_BtaSetRptOnReleaseHdlr;
   this.Bta_Setting_Mc.btn_RptOff_mc.onPress = fc_btn_BtaSetRptOffPressHdlr;
   this.Bta_Setting_Mc.btn_RptOff_mc.onRelease = fc_btn_BtaSetRptOffReleaseHdlr;
   this.Bta_Setting_Mc.btn_RptOff_mc.onReleaseOutside = fc_btn_BtaSetRptOffReleaseHdlr;
   this.Bta_Setting_Mc.btn_RadOn_mc.onPress = fc_btn_BtaSetRadOnPressHdlr;
   this.Bta_Setting_Mc.btn_RadOn_mc.onRelease = fc_btn_BtaSetRadOnReleaseHdlr;
   this.Bta_Setting_Mc.btn_RadOn_mc.onReleaseOutside = fc_btn_BtaSetRadOnReleaseHdlr;
   this.Bta_Setting_Mc.btn_RadOff_mc.onPress = fc_btn_BtaSetRadOffPressHdlr;
   this.Bta_Setting_Mc.btn_RadOff_mc.onRelease = fc_btn_BtaSetRadOffReleaseHdlr;
   this.Bta_Setting_Mc.btn_RadOff_mc.onReleaseOutside = fc_btn_BtaSetRadOffReleaseHdlr;
   this.Bta_Setting_Mc.btn_AtOn_mc.onPress = fc_btn_BtaSetAtOnPressHdlr;
   this.Bta_Setting_Mc.btn_AtOn_mc.onRelease = fc_btn_BtaSetAtOnReleaseHdlr;
   this.Bta_Setting_Mc.btn_AtOn_mc.onReleaseOutside = fc_btn_BtaSetAtOnReleaseHdlr;
   this.Bta_Setting_Mc.btn_AtOff_mc.onPress = fc_btn_BtaSetAtOffPressHdlr;
   this.Bta_Setting_Mc.btn_AtOff_mc.onRelease = fc_btn_BtaSetAtOffReleaseHdlr;
   this.Bta_Setting_Mc.btn_AtOff_mc.onReleaseOutside = fc_btn_BtaSetAtOffReleaseHdlr;
   this.Bta_Setting_Mc.btn_BtOn_mc.onPress = fc_btn_BtaSetBtOnPressHdlr;
   this.Bta_Setting_Mc.btn_BtOn_mc.onRelease = fc_btn_BtaSetBtOnReleaseHdlr;
   this.Bta_Setting_Mc.btn_BtOn_mc.onReleaseOutside = fc_btn_BtaSetBtOnReleaseHdlr;
   this.Bta_Setting_Mc.btn_BtOff_mc.onPress = fc_btn_BtaSetBtOffPressHdlr;
   this.Bta_Setting_Mc.btn_BtOff_mc.onRelease = fc_btn_BtaSetBtOffReleaseHdlr;
   this.Bta_Setting_Mc.btn_BtOff_mc.onReleaseOutside = fc_btn_BtaSetBtOffReleaseHdlr;
   this.Bta_Setting_Mc.btn_connection_mc.onPress = fc_btn_BtaSetConnectPressHdlr;
   this.Bta_Setting_Mc.btn_connection_mc.onRelease = fc_btn_BtaSetConnectReleaseHdlr;
   this.Bta_Setting_Mc.btn_connection_mc.onReleaseOutside = fc_btn_BtaSetConnectReleaseHdlr;
   this.Bta_Setting_Mc.non_mc.onPress = fc_btn_NonPressHdlr;
}
function fc_com_BtaSetDelHdlr()
{
   delete this.Bta_Setting_Mc.btn_close_mc.onPress;
   delete this.Bta_Setting_Mc.btn_close_mc.onRelease;
   delete this.Bta_Setting_Mc.btn_close_mc.onReleaseOutside;
   delete this.Bta_Setting_Mc.btn_RptOn_mc.onPress;
   delete this.Bta_Setting_Mc.btn_RptOn_mc.onRelease;
   delete this.Bta_Setting_Mc.btn_RptOn_mc.onReleaseOutside;
   delete this.Bta_Setting_Mc.btn_RptOff_mc.onPress;
   delete this.Bta_Setting_Mc.btn_RptOff_mc.onRelease;
   delete this.Bta_Setting_Mc.btn_RptOff_mc.onReleaseOutside;
   delete this.Bta_Setting_Mc.btn_RadOn_mc.onPress;
   delete this.Bta_Setting_Mc.btn_RadOn_mc.onRelease;
   delete this.Bta_Setting_Mc.btn_RadOn_mc.onReleaseOutside;
   delete this.Bta_Setting_Mc.btn_RadOff_mc.onPress;
   delete this.Bta_Setting_Mc.btn_RadOff_mc.onRelease;
   delete this.Bta_Setting_Mc.btn_RadOff_mc.onReleaseOutside;
   delete this.Bta_Setting_Mc.btn_connection_mc.onPress;
   delete this.Bta_Setting_Mc.btn_connection_mc.onRelease;
   delete this.Bta_Setting_Mc.btn_connection_mc.onReleaseOutside;
   delete this.Bta_Setting_Mc.non_mc.onPress;
}
function fc_com_BtaSetUpdBtn()
{
   fc_com_SetBtn(_root.Bta_Setting_Mc.btn_RptOn_mc,Number(bf_sts_BtaSet.STUP_BTASET_BTN_RPTON));
   fc_com_SetBtn(_root.Bta_Setting_Mc.btn_RptOff_mc,Number(bf_sts_BtaSet.STUP_BTASET_BTN_RPTOFF));
   fc_com_SetBtn(_root.Bta_Setting_Mc.btn_RadOn_mc,Number(bf_sts_BtaSet.STUP_BTASET_BTN_RANDON));
   fc_com_SetBtn(_root.Bta_Setting_Mc.btn_RadOff_mc,Number(bf_sts_BtaSet.STUP_BTASET_BTN_RANDOFF));
   fc_com_SetBtn(_root.Bta_Setting_Mc.btn_AtOn_mc,Number(bf_sts_BtaSet.STUP_BTASET_BTN_ATON));
   fc_com_SetBtn(_root.Bta_Setting_Mc.btn_AtOff_mc,Number(bf_sts_BtaSet.STUP_BTASET_BTN_ATOFF));
   fc_com_SetBtn(_root.Bta_Setting_Mc.btn_BtOn_mc,Number(bf_sts_BtaSet.STUP_BTASET_BTN_BTON));
   fc_com_SetBtn(_root.Bta_Setting_Mc.btn_BtOff_mc,Number(bf_sts_BtaSet.STUP_BTASET_BTN_BTOFF));
   fc_com_SetBtn(_root.Bta_Setting_Mc.btn_connection_mc,Number(bf_sts_BtaSet.STUP_BTASET_BTN_CONN));
   fc_com_SetBtn(_root.Bta_Setting_Mc.btn_close_mc,Number(bf_sts_BtaSet.STUP_BTASET_BTN_BACK));
   _root.btaset_btn_RptOn = fc_com_SkinClrBtnUpd(_root.btaset_btn_RptOn,_root.Bta_Setting_Mc.SkinChg_RptOn_mc,Number(bf_sts_BtaSet.STUP_BTASET_BTN_RPTON));
   _root.btaset_btn_RptOff = fc_com_SkinClrBtnUpd(_root.btaset_btn_RptOff,_root.Bta_Setting_Mc.SkinChg_RptOff_mc,Number(bf_sts_BtaSet.STUP_BTASET_BTN_RPTOFF));
   _root.btaset_btn_RadOn = fc_com_SkinClrBtnUpd(_root.btaset_btn_RadOn,_root.Bta_Setting_Mc.SkinChg_RadOn_mc,Number(bf_sts_BtaSet.STUP_BTASET_BTN_RANDON));
   _root.btaset_btn_RadOff = fc_com_SkinClrBtnUpd(_root.btaset_btn_RadOff,_root.Bta_Setting_Mc.SkinChg_RadOff_mc,Number(bf_sts_BtaSet.STUP_BTASET_BTN_RANDOFF));
}
function fc_com_BtaSetUpdSts()
{
   fc_com_BtaSetUpdStsStr();
}
function fc_com_BtaSetUpdStsStr()
{
   _root.Bta_Setting_Mc.btn_RptOn_mc.btn_text.text = bf_sts_BtaSet.STUP_BTASET_STR_ON;
   _root.Bta_Setting_Mc.btn_RptOff_mc.btn_text.text = bf_sts_BtaSet.STUP_BTASET_STR_OFF;
   _root.Bta_Setting_Mc.btn_RadOn_mc.btn_text.text = bf_sts_BtaSet.STUP_BTASET_STR_ON;
   _root.Bta_Setting_Mc.btn_RadOff_mc.btn_text.text = bf_sts_BtaSet.STUP_BTASET_STR_OFF;
   _root.Bta_Setting_Mc.btn_AtOn_mc.btn_text.text = bf_sts_BtaSet.STUP_BTASET_STR_ON;
   _root.Bta_Setting_Mc.btn_AtOff_mc.btn_text.text = bf_sts_BtaSet.STUP_BTASET_STR_OFF;
   _root.Bta_Setting_Mc.btn_BtOn_mc.btn_text.text = bf_sts_BtaSet.STUP_BTASET_STR_ON;
   _root.Bta_Setting_Mc.btn_BtOff_mc.btn_text.text = bf_sts_BtaSet.STUP_BTASET_STR_OFF;
   _root.Bta_Setting_Mc.title_text.text = bf_sts_BtaSet.STUP_BTASET_STR_TTL;
   _root.Bta_Setting_Mc.item1_text.text = bf_sts_BtaSet.STUP_BTASET_STR_RPT;
   _root.Bta_Setting_Mc.item2_text.text = bf_sts_BtaSet.STUP_BTASET_STR_RDM;
   _root.Bta_Setting_Mc.item3_text.text = bf_sts_BtaSet.STUP_BTASET_STR_BT;
   _root.Bta_Setting_Mc.item4_text.text = bf_sts_BtaSet.STUP_BTASET_STR_AUTOCNT1;
   _root.Bta_Setting_Mc.item4_1_text.text = bf_sts_BtaSet.STUP_BTASET_STR_AUTOCNT2;
   _root.Bta_Setting_Mc.item4_2_text.text = bf_sts_BtaSet.STUP_BTASET_STR_AUTOCNT3;
   _root.Bta_Setting_Mc.btn_connection_mc.btn_text.text = bf_sts_BtaSet.STUP_BTASET_STR_CNT;
}
_root.Av_Mult_Mc.time_mc._y = N_TIME_POS_Y;
_root.Bta_Setting_Mc._x = 0;
_root.Av_Mult_Mc._x = 0;
_root.Bta_All_Mc._x = 0;
