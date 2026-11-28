function fc_com_FmeSetSetHdlr()
{
   _root.Fme_Setting_Mc.btn_close_mc.onPress = fc_btn_FmeSetClsPressHdlr;
   _root.Fme_Setting_Mc.btn_close_mc.onRelease = fc_btn_FmeSetClsReleaseHdlr;
   _root.Fme_Setting_Mc.btn_close_mc.onReleaseOutside = fc_btn_FmeSetClsReleaseHdlr;
   _root.Fme_Setting_Mc.btn_autoP_mc.onPress = fc_btn_FmeSetAutpPressHdlr;
   _root.Fme_Setting_Mc.btn_autoP_mc.onRelease = fc_btn_FmeSetAutpReleaseHdlr;
   _root.Fme_Setting_Mc.btn_autoP_mc.onReleaseOutside = fc_btn_FmeSetAutpReleaseHdlr;
   _root.Fme_Setting_Mc.btn_taOn_mc.onPress = fc_btn_FmeSetTaOnPressHdlr;
   _root.Fme_Setting_Mc.btn_taOn_mc.onRelease = fc_btn_FmeSetTaOnReleaseHdlr;
   _root.Fme_Setting_Mc.btn_taOn_mc.onReleaseOutside = fc_btn_FmeSetTaOnReleaseHdlr;
   _root.Fme_Setting_Mc.btn_taOff_mc.onPress = fc_btn_FmeSetTaOffPressHdlr;
   _root.Fme_Setting_Mc.btn_taOff_mc.onRelease = fc_btn_FmeSetTaOffReleaseHdlr;
   _root.Fme_Setting_Mc.btn_taOff_mc.onReleaseOutside = fc_btn_FmeSetTaOffReleaseHdlr;
   _root.Fme_Setting_Mc.btn_afOn_mc.onPress = fc_btn_FmeSetAfOnPressHdlr;
   _root.Fme_Setting_Mc.btn_afOn_mc.onRelease = fc_btn_FmeSetAfOnReleaseHdlr;
   _root.Fme_Setting_Mc.btn_afOn_mc.onReleaseOutside = fc_btn_FmeSetAfOnReleaseHdlr;
   _root.Fme_Setting_Mc.btn_afOff_mc.onPress = fc_btn_FmeSetAfOffPressHdlr;
   _root.Fme_Setting_Mc.btn_afOff_mc.onRelease = fc_btn_FmeSetAfOffReleaseHdlr;
   _root.Fme_Setting_Mc.btn_afOff_mc.onReleaseOutside = fc_btn_FmeSetAfOffReleaseHdlr;
   _root.Fme_Setting_Mc.btn_regOn_mc.onPress = fc_btn_FmeSetRegOnPressHdlr;
   _root.Fme_Setting_Mc.btn_regOn_mc.onRelease = fc_btn_FmeSetRegOnReleaseHdlr;
   _root.Fme_Setting_Mc.btn_regOn_mc.onReleaseOutside = fc_btn_FmeSetRegOnReleaseHdlr;
   _root.Fme_Setting_Mc.btn_regOff_mc.onPress = fc_btn_FmeSetRegOffPressHdlr;
   _root.Fme_Setting_Mc.btn_regOff_mc.onRelease = fc_btn_FmeSetRegOffReleaseHdlr;
   _root.Fme_Setting_Mc.btn_regOff_mc.onReleaseOutside = fc_btn_FmeSetRegOffReleaseHdlr;
   _root.Fme_Setting_Mc.btn_rdoIdOn_mc.onPress = fc_btn_FmeSetTxtOnPressHdlr;
   _root.Fme_Setting_Mc.btn_rdoIdOn_mc.onRelease = fc_btn_FmeSetTxtOnReleaseHdlr;
   _root.Fme_Setting_Mc.btn_rdoIdOn_mc.onReleaseOutside = fc_btn_FmeSetTxtOnReleaseHdlr;
   _root.Fme_Setting_Mc.btn_rdoIdOff_mc.onPress = fc_btn_FmeSetTxtOffPressHdlr;
   _root.Fme_Setting_Mc.btn_rdoIdOff_mc.onRelease = fc_btn_FmeSetTxtOffReleaseHdlr;
   _root.Fme_Setting_Mc.btn_rdoIdOff_mc.onReleaseOutside = fc_btn_FmeSetTxtOffReleaseHdlr;
   _root.Fme_Setting_Mc.non_mc.onPress = fc_btn_NonPressHdlr;
}
function fc_com_FmeSetDelHdlr()
{
   _root.tsw_inp = null;
   delete _root.Fme_Setting_Mc.btn_close_mc.onPress;
   delete _root.Fme_Setting_Mc.btn_close_mc.onRelease;
   delete _root.Fme_Setting_Mc.btn_close_mc.onReleaseOutside;
   delete _root.Fme_Setting_Mc.btn_autoP_mc.onPress;
   delete _root.Fme_Setting_Mc.btn_autoP_mc.onRelease;
   delete _root.Fme_Setting_Mc.btn_autoP_mc.onReleaseOutside;
   delete _root.Fme_Setting_Mc.btn_taOn_mc.onPress;
   delete _root.Fme_Setting_Mc.btn_taOn_mc.onRelease;
   delete _root.Fme_Setting_Mc.btn_taOn_mc.onReleaseOutside;
   delete _root.Fme_Setting_Mc.btn_taOff_mc.onPress;
   delete _root.Fme_Setting_Mc.btn_taOff_mc.onRelease;
   delete _root.Fme_Setting_Mc.btn_taOff_mc.onReleaseOutside;
   delete _root.Fme_Setting_Mc.btn_afOn_mc.onPress;
   delete _root.Fme_Setting_Mc.btn_afOn_mc.onRelease;
   delete _root.Fme_Setting_Mc.btn_afOn_mc.onReleaseOutside;
   delete _root.Fme_Setting_Mc.btn_afOff_mc.onPress;
   delete _root.Fme_Setting_Mc.btn_afOff_mc.onRelease;
   delete _root.Fme_Setting_Mc.btn_afOff_mc.onReleaseOutside;
   delete _root.Fme_Setting_Mc.btn_regOn_mc.onPress;
   delete _root.Fme_Setting_Mc.btn_regOn_mc.onRelease;
   delete _root.Fme_Setting_Mc.btn_regOn_mc.onReleaseOutside;
   delete _root.Fme_Setting_Mc.btn_regOff_mc.onPress;
   delete _root.Fme_Setting_Mc.btn_regOff_mc.onRelease;
   delete _root.Fme_Setting_Mc.btn_regOff_mc.onReleaseOutside;
   delete _root.Fme_Setting_Mc.btn_rdoIdOn_mc.onPress;
   delete _root.Fme_Setting_Mc.btn_rdoIdOn_mc.onRelease;
   delete _root.Fme_Setting_Mc.btn_rdoIdOn_mc.onReleaseOutside;
   delete _root.Fme_Setting_Mc.btn_rdoIdOff_mc.onPress;
   delete _root.Fme_Setting_Mc.btn_rdoIdOff_mc.onRelease;
   delete _root.Fme_Setting_Mc.btn_rdoIdOff_mc.onReleaseOutside;
   delete _root.Fme_Setting_Mc.non_mc.onPress;
}
function fc_com_FmeSetUpdSts()
{
   fc_com_SetBtn(_root.Fme_Setting_Mc.btn_close_mc,Number(bf_sts_FmeSet.STUP_FMSET_BTN_CLOSE));
   fc_com_SetBtn(_root.Fme_Setting_Mc.btn_autoP_mc,Number(bf_sts_FmeSet.STUP_FMSET_BTN_AUTOP));
   fc_com_SetBtn(_root.Fme_Setting_Mc.btn_taOn_mc,Number(bf_sts_FmeSet.STUP_FMSET_BTN_TAON));
   fc_com_SetBtn(_root.Fme_Setting_Mc.btn_taOff_mc,Number(bf_sts_FmeSet.STUP_FMSET_BTN_TAOFF));
   fc_com_SetBtn(_root.Fme_Setting_Mc.btn_afOn_mc,Number(bf_sts_FmeSet.STUP_FMSET_BTN_AFON));
   fc_com_SetBtn(_root.Fme_Setting_Mc.btn_afOff_mc,Number(bf_sts_FmeSet.STUP_FMSET_BTN_AFOFF));
   fc_com_SetBtn(_root.Fme_Setting_Mc.btn_regOn_mc,Number(bf_sts_FmeSet.STUP_FMSET_BTN_REGON));
   fc_com_SetBtn(_root.Fme_Setting_Mc.btn_regOff_mc,Number(bf_sts_FmeSet.STUP_FMSET_BTN_REGOFF));
   fc_com_SetBtn(_root.Fme_Setting_Mc.btn_rdoIdOn_mc,Number(bf_sts_FmeSet.STUP_FMSET_BTN_TXTON));
   fc_com_SetBtn(_root.Fme_Setting_Mc.btn_rdoIdOff_mc,Number(bf_sts_FmeSet.STUP_FMSET_BTN_TXTOFF));
   _root.Fme_Setting_Mc.btn_autoP_mc.btn_text.text = bf_sts_FmeSet.STUP_FMSET_STR_BTNAUTOP;
   _root.Fme_Setting_Mc.btn_taOn_mc.btn_text.text = bf_sts_FmeSet.STUP_FMSET_STR_BTNTAON;
   _root.Fme_Setting_Mc.btn_taOff_mc.btn_text.text = bf_sts_FmeSet.STUP_FMSET_STR_BTNTAOFF;
   _root.Fme_Setting_Mc.btn_afOn_mc.btn_text.text = bf_sts_FmeSet.STUP_FMSET_STR_BTNAFON;
   _root.Fme_Setting_Mc.btn_afOff_mc.btn_text.text = bf_sts_FmeSet.STUP_FMSET_STR_BTNAFOFF;
   _root.Fme_Setting_Mc.btn_regOn_mc.btn_text.text = bf_sts_FmeSet.STUP_FMSET_STR_BTNREGON;
   _root.Fme_Setting_Mc.btn_regOff_mc.btn_text.text = bf_sts_FmeSet.STUP_FMSET_STR_BTNREGOFF;
   _root.Fme_Setting_Mc.btn_rdoIdOn_mc.btn_text.text = bf_sts_FmeSet.STUP_FMSET_STR_BTNTXTON;
   _root.Fme_Setting_Mc.btn_rdoIdOff_mc.btn_text.text = bf_sts_FmeSet.STUP_FMSET_STR_BTNTXTOFF;
   _root.Fme_Setting_Mc.title_text.text = bf_sts_FmeSet.STUP_FMSET_STR_TTLBAS;
   _root.Fme_Setting_Mc.ta_text.text = bf_sts_FmeSet.STUP_FMSET_STR_DSPTA;
   _root.Fme_Setting_Mc.af_text.text = bf_sts_FmeSet.STUP_FMSET_STR_DSPAF;
   _root.Fme_Setting_Mc.reg_text.text = bf_sts_FmeSet.STUP_FMSET_STR_DSPREG;
   _root.Fme_Setting_Mc.radioId_text.text = bf_sts_FmeSet.STUP_FMSET_STR_DSPTXT;
}
function fc_com_FmeTxtSetHdlr()
{
   _root.Fme_Setting_Mc.btn_close_mc.onPress = fc_btn_FmeTxtClsPressHdlr;
   _root.Fme_Setting_Mc.btn_close_mc.onRelease = fc_btn_FmeTxtClsReleaseHdlr;
   _root.Fme_Setting_Mc.btn_close_mc.onReleaseOutside = fc_btn_FmeTxtClsReleaseHdlr;
   _root.Fme_Setting_Mc.non_mc.onPress = fc_btn_NonPressHdlr;
}
function fc_com_FmeTxtDelHdlr()
{
   _root.tsw_inp = null;
   delete _root.Fme_Setting_Mc.btn_close_mc.onPress;
   delete _root.Fme_Setting_Mc.btn_close_mc.onRelease;
   delete _root.Fme_Setting_Mc.btn_close_mc.onReleaseOutside;
   delete _root.Fme_Setting_Mc.non_mc.onPress;
}
function fc_com_FmeTxtUpdSts()
{
   fc_com_SetBtn(_root.Fme_Setting_Mc.btn_close_mc,Number(bf_sts_Fme.STUP_FM_BTN_BACK));
   _root.Fme_Setting_Mc.rds_txt.text = bf_sts_Fme.STUP_FM_STS_RDSTXT;
   _root.Fme_Setting_Mc.rdstitle_text.text = bf_sts_Fme.STUP_FM_STR_DSPTXT;
}
_root.Av_Mult_Mc.time_mc._y = N_TIME_POS_Y;
_root.Fme_Setting_Mc._x = 0;
_root.Av_Mult_Mc._x = 0;
_root.Fme_All_Mc._x = 0;
if(this.nCurrentDispMode == this.N_MODE_NV)
{
   this.Av_Mult_Mc._x = this.N_MULTX_NV;
   this.Fme_Setting_Mc._x = this.N_FULLX_NV;
}
else if(this.nCurrentDispMode == this.N_MODE_MULT)
{
   this.Av_Mult_Mc._x = this.N_MULTX_MULT;
   this.Fme_Setting_Mc._x = this.N_FULLX_MULT;
   _root.Av_Mult_Mc.Pat_AvDisp_132x50_Mc._x = 58;
   _root.Av_Mult_Mc.Pat_AvDisp2_132x50_Mc._x = -1000;
}
else
{
   this.Av_Mult_Mc._x = this.N_MULTX_AV;
   this.Fme_Setting_Mc._x = this.N_FULLX_AV;
   _root.Av_Mult_Mc.Pat_AvDisp_132x50_Mc._x = -1000;
   _root.Av_Mult_Mc.Pat_AvDisp2_132x50_Mc._x = 58;
}
_root.Av_Mult_Mc.time_mc._y = N_TIME_POS_Y;
