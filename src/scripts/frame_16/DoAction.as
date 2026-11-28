function fc_com_CdSetSetHdlr()
{
   _root.Cd_Setting_Mc.btn_RptOn_mc.onPress = fc_btn_CdSetRptOnPressHdlr;
   _root.Cd_Setting_Mc.btn_RptOn_mc.onRelease = fc_btn_CdSetRptOnReleaseHdlr;
   _root.Cd_Setting_Mc.btn_RptOn_mc.onReleaseOutside = fc_btn_CdSetRptOnReleaseHdlr;
   _root.Cd_Setting_Mc.btn_RptOff_mc.onPress = fc_btn_CdSetRptOffPressHdlr;
   _root.Cd_Setting_Mc.btn_RptOff_mc.onRelease = fc_btn_CdSetRptOffReleaseHdlr;
   _root.Cd_Setting_Mc.btn_RptOff_mc.onReleaseOutside = fc_btn_CdSetRptOffReleaseHdlr;
   _root.Cd_Setting_Mc.btn_RadOn_mc.onPress = fc_btn_CdSetRandOnPressHdlr;
   _root.Cd_Setting_Mc.btn_RadOn_mc.onRelease = fc_btn_CdSetRandOnReleaseHdlr;
   _root.Cd_Setting_Mc.btn_RadOn_mc.onReleaseOutside = fc_btn_CdSetRandOnReleaseHdlr;
   _root.Cd_Setting_Mc.btn_RadOff_mc.onPress = fc_btn_CdSetRandOffPressHdlr;
   _root.Cd_Setting_Mc.btn_RadOff_mc.onRelease = fc_btn_CdSetRandOffReleaseHdlr;
   _root.Cd_Setting_Mc.btn_RadOff_mc.onReleaseOutside = fc_btn_CdSetRandOffReleaseHdlr;
   _root.Cd_Setting_Mc.btn_close_mc.onPress = fc_btn_CdSetClsPressHdlr;
   _root.Cd_Setting_Mc.btn_close_mc.onRelease = fc_btn_CdSetClsReleaseHdlr;
   _root.Cd_Setting_Mc.btn_close_mc.onReleaseOutside = fc_btn_CdSetClsReleaseHdlr;
   _root.Cd_Setting_Mc.non_mc.onPress = fc_btn_NonPressHdlr;
}
function fc_com_CdSetDelHdlr()
{
   delete _root.Cd_Setting_Mc.btn_RptOn_mc.onPress;
   delete _root.Cd_Setting_Mc.btn_RptOn_mc.onRelease;
   delete _root.Cd_Setting_Mc.btn_RptOn_mc.onReleaseOutside;
   delete _root.Cd_Setting_Mc.btn_RptOff_mc.onPress;
   delete _root.Cd_Setting_Mc.btn_RptOff_mc.onRelease;
   delete _root.Cd_Setting_Mc.btn_RptOff_mc.onReleaseOutside;
   delete _root.Cd_Setting_Mc.btn_RadOn_mc.onPress;
   delete _root.Cd_Setting_Mc.btn_RadOn_mc.onRelease;
   delete _root.Cd_Setting_Mc.btn_RadOn_mc.onReleaseOutside;
   delete _root.Cd_Setting_Mc.btn_RadOff_mc.onPress;
   delete _root.Cd_Setting_Mc.btn_RadOff_mc.onRelease;
   delete _root.Cd_Setting_Mc.btn_RadOff_mc.onReleaseOutside;
   delete _root.Cd_Setting_Mc.btn_close_mc.onPress;
   delete _root.Cd_Setting_Mc.btn_close_mc.onRelease;
   delete _root.Cd_Setting_Mc.btn_close_mc.onReleaseOutside;
   delete _root.Cd_Setting_Mc.non_mc.onPress;
}
function fc_com_CdSetUpdSts()
{
   fc_com_SetBtn(_root.Cd_Setting_Mc.btn_RptOn_mc,Number(bf_sts_CdSet.STUP_CDPSET_BTN_RPTON));
   fc_com_SetBtn(_root.Cd_Setting_Mc.btn_RptOff_mc,Number(bf_sts_CdSet.STUP_CDPSET_BTN_RPTOFF));
   fc_com_SetBtn(_root.Cd_Setting_Mc.btn_RadOn_mc,Number(bf_sts_CdSet.STUP_CDPSET_BTN_RANDON));
   fc_com_SetBtn(_root.Cd_Setting_Mc.btn_RadOff_mc,Number(bf_sts_CdSet.STUP_CDPSET_BTN_RANDOFF));
   fc_com_SetBtn(_root.Cd_Setting_Mc.btn_close_mc,Number(bf_sts_CdSet.STUP_CDPSET_BTN_BACK));
   _root.Cd_Setting_Mc.btn_RptOn_mc.btn_text.text = bf_sts_CdSet.STUP_CDPSET_STR_BTNRPTON;
   _root.Cd_Setting_Mc.btn_RptOff_mc.btn_text.text = bf_sts_CdSet.STUP_CDPSET_STR_BTNRPTOFF;
   _root.Cd_Setting_Mc.btn_RadOn_mc.btn_text.text = bf_sts_CdSet.STUP_CDPSET_STR_BTNRANDON;
   _root.Cd_Setting_Mc.btn_RadOff_mc.btn_text.text = bf_sts_CdSet.STUP_CDPSET_STR_BTNRANDOFF;
   _root.Cd_Setting_Mc.title_text.text = bf_sts_CdSet.STUP_CDPSET_STR_TTLBAS;
   _root.Cd_Setting_Mc.item1_text.text = bf_sts_CdSet.STUP_CDPSET_STR_DSPRPT;
   _root.Cd_Setting_Mc.item2_text.text = bf_sts_CdSet.STUP_CDPSET_STR_DSPRAND1;
   _root.Cd_Setting_Mc.item2_1_text.text = bf_sts_CdSet.STUP_CDPSET_STR_DSPRAND2;
   _root.Cd_Setting_Mc.item2_2_text.text = bf_sts_CdSet.STUP_CDPSET_STR_DSPRAND3;
}
_root.Av_Mult_Mc.time_mc._y = N_TIME_POS_Y;
_root.Cd_Setting_Mc._x = 0;
_root.Av_Mult_Mc._x = 0;
_root.Cd_All_Mc._x = 0;
