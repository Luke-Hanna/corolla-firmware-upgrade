function fc_com_HfVolSetHdlr()
{
   _root.All_HfVol_Mc.btn_back_mc.onPress = fc_btn_HfpSetBckPressHdlr;
   _root.All_HfVol_Mc.btn_back_mc.onRelease = _root.All_HfVol_Mc.btn_back_mc.onReleaseOutside = fc_btn_HfpSetBckReleaseHdlr;
   _root.All_HfVol_Mc.btn_callVolMin_mc.onPress = fc_btn_HfVolCalVolMinPressHdlr;
   _root.All_HfVol_Mc.btn_callVolMin_mc.onRelease = _root.All_HfVol_Mc.btn_callVolMin_mc.onReleaseOutside = fc_btn_HfVolCalVolMinReleaseHdlr;
   _root.All_HfVol_Mc.btn_callVolPlus_mc.onPress = fc_btn_HfVolCalVolPlsPressHdlr;
   _root.All_HfVol_Mc.btn_callVolPlus_mc.onRelease = _root.All_HfVol_Mc.btn_callVolPlus_mc.onReleaseOutside = fc_btn_HfVolCalVolPlsReleaseHdlr;
   _root.All_HfVol_Mc.btn_ringOn_mc.onPress = fc_btn_HfVolRingOnPressHdlr;
   _root.All_HfVol_Mc.btn_ringOn_mc.onRelease = _root.All_HfVol_Mc.btn_ringOn_mc.onReleaseOutside = fc_btn_HfVolRingOnReleaseHdlr;
   _root.All_HfVol_Mc.btn_ringOff_mc.onPress = fc_btn_HfVolRingOffPressHdlr;
   _root.All_HfVol_Mc.btn_ringOff_mc.onRelease = _root.All_HfVol_Mc.btn_ringOff_mc.onReleaseOutside = fc_btn_HfVolRingOffReleaseHdlr;
   _root.All_HfVol_Mc.btn_ringVolMin_mc.onPress = fc_btn_HfVolRngVolMinPressHdlr;
   _root.All_HfVol_Mc.btn_ringVolMin_mc.onRelease = _root.All_HfVol_Mc.btn_ringVolMin_mc.onReleaseOutside = fc_btn_HfVolRngVolMinReleaseHdlr;
   _root.All_HfVol_Mc.btn_ringVolPlus_mc.onPress = fc_btn_HfVolRngVolPlusPressHdlr;
   _root.All_HfVol_Mc.btn_ringVolPlus_mc.onRelease = _root.All_HfVol_Mc.btn_ringVolPlus_mc.onReleaseOutside = fc_btn_HfVolRngVolPlusReleaseHdlr;
   _root.All_HfVol_Mc.btn_bck_mc.onPress = fc_btn_HfVolRngTypBckPressHdlr;
   _root.All_HfVol_Mc.btn_bck_mc.onRelease = _root.All_HfVol_Mc.btn_bck_mc.onReleaseOutside = fc_btn_HfVolRngTypBckReleaseHdlr;
   _root.All_HfVol_Mc.btn_nxt_mc.onPress = fc_btn_HfVolRngTypNxtPressHdlr;
   _root.All_HfVol_Mc.btn_nxt_mc.onRelease = _root.All_HfVol_Mc.btn_nxt_mc.onReleaseOutside = fc_btn_HfVolRngTypNxtReleaseHdlr;
   _root.All_HfVol_Mc.btn_default_mc.onPress = fc_btn_HfVolDefaultPressHdlr;
   _root.All_HfVol_Mc.btn_default_mc.onRelease = _root.All_HfVol_Mc.btn_default_mc.onReleaseOutside = fc_btn_HfVolDefaultReleaseHdlr;
   _root.All_HfVol_Mc.non_mc.onPress = fc_btn_NonPressHdlr;
}
function fc_com_HfVolDelHdlr()
{
   delete _root.All_HfVol_Mc.btn_back_mc.onPress;
   delete _root.All_HfVol_Mc.btn_back_mc.onRelease;
   delete _root.All_HfVol_Mc.btn_back_mc.onReleaseOutside;
   delete _root.All_HfVol_Mc.btn_callVolMin_mc.onPress;
   delete _root.All_HfVol_Mc.btn_callVolMin_mc.onRelease;
   delete _root.All_HfVol_Mc.btn_callVolMin_mc.onReleaseOutside;
   delete _root.All_HfVol_Mc.btn_callVolPlus_mc.onPress;
   delete _root.All_HfVol_Mc.btn_callVolPlus_mc.onRelease;
   delete _root.All_HfVol_Mc.btn_callVolPlus_mc.onReleaseOutside;
   delete _root.All_HfVol_Mc.btn_ringOn_mc.onPress;
   delete _root.All_HfVol_Mc.btn_ringOn_mc.onRelease;
   delete _root.All_HfVol_Mc.btn_ringOn_mc.onReleaseOutside;
   delete _root.All_HfVol_Mc.btn_ringOff_mc.onPress;
   delete _root.All_HfVol_Mc.btn_ringOff_mc.onRelease;
   delete _root.All_HfVol_Mc.btn_ringOff_mc.onReleaseOutside;
   delete _root.All_HfVol_Mc.btn_ringVolMin_mc.onPress;
   delete _root.All_HfVol_Mc.btn_ringVolMin_mc.onRelease;
   delete _root.All_HfVol_Mc.btn_ringVolMin_mc.onReleaseOutside;
   delete _root.All_HfVol_Mc.btn_ringVolPlus_mc.onPress;
   delete _root.All_HfVol_Mc.btn_ringVolPlus_mc.onRelease;
   delete _root.All_HfVol_Mc.btn_ringVolPlus_mc.onReleaseOutside;
   delete _root.All_HfVol_Mc.btn_bck_mc.onPress;
   delete _root.All_HfVol_Mc.btn_bck_mc.onRelease;
   delete _root.All_HfVol_Mc.btn_bck_mc.onReleaseOutside;
   delete _root.All_HfVol_Mc.btn_nxt_mc.onPress;
   delete _root.All_HfVol_Mc.btn_nxt_mc.onRelease;
   delete _root.All_HfVol_Mc.btn_nxt_mc.onReleaseOutside;
   delete _root.All_HfVol_Mc.btn_default_mc.onPress;
   delete _root.All_HfVol_Mc.btn_default_mc.onRelease;
   delete _root.All_HfVol_Mc.btn_default_mc.onReleaseOutside;
}
function fc_com_HfVolUpdBtn()
{
   fc_com_SetBtn(_root.All_HfVol_Mc.btn_callVolMin_mc,Number(bf_sts_HfVol.STUP_HFVOL_BTN_PMIN));
   fc_com_SetBtn(_root.All_HfVol_Mc.btn_callVolPlus_mc,Number(bf_sts_HfVol.STUP_HFVOL_BTN_PPLU));
   fc_com_SetBtn(_root.All_HfVol_Mc.btn_ringOn_mc,Number(bf_sts_HfVol.STUP_HFVOL_BTN_RON));
   fc_com_SetBtn(_root.All_HfVol_Mc.btn_ringOff_mc,Number(bf_sts_HfVol.STUP_HFVOL_BTN_ROFF));
   fc_com_SetBtn(_root.All_HfVol_Mc.btn_ringVolMin_mc,Number(bf_sts_HfVol.STUP_HFVOL_BTN_RMIN));
   fc_com_SetBtn(_root.All_HfVol_Mc.btn_ringVolPlus_mc,Number(bf_sts_HfVol.STUP_HFVOL_BTN_RPLU));
   fc_com_SetBtn(_root.All_HfVol_Mc.btn_bck_mc,Number(bf_sts_HfVol.STUP_HFVOL_BTN_TPRE));
   fc_com_SetBtn(_root.All_HfVol_Mc.btn_nxt_mc,Number(bf_sts_HfVol.STUP_HFVOL_BTN_TNEXT));
   fc_com_SetBtn(_root.All_HfVol_Mc.btn_back_mc,Number(bf_sts_HfVol.STUP_HFVOL_BTN_BCK));
   fc_com_SetBtn(_root.All_HfVol_Mc.btn_default_mc,Number(bf_sts_HfVol.STUP_HFVOL_BTN_DEF));
}
function fc_com_HfVolUpdSts()
{
   _root.All_HfVol_Mc.toneNam_text.text = bf_sts_HfVol.STUP_HFVOL_STS_TNAM;
   _root.All_HfVol_Mc.volInd_mc.gotoAndStop(Number(bf_sts_HfVol.STUP_HFVOL_STS_CVOL) + 1);
   _root.All_HfVol_Mc.ringVolInd_mc.gotoAndStop(Number(bf_sts_HfVol.STUP_HFVOL_STS_RVOL) + 1);
   _root.All_HfVol_Mc.btn_default_mc.btn_text.text = bf_sts_HfVol.STUP_HFVOL_STR_DEFAULT;
   _root.All_HfVol_Mc.btn_ringOn_mc.btn_text.text = bf_sts_HfVol.STUP_HFVOL_STR_RON;
   _root.All_HfVol_Mc.btn_ringOff_mc.btn_text.text = bf_sts_HfVol.STUP_HFVOL_STR_ROFF;
   _root.All_HfVol_Mc.Volume_text.text = bf_sts_HfVol.STUP_HFVOL_STR_TIL;
   _root.All_HfVol_Mc.callVolume_text.text = bf_sts_HfVol.STUP_HFVOL_STR_CVOL;
   _root.All_HfVol_Mc.ring_text.text = bf_sts_HfVol.STUP_HFVOL_STR_RVOL;
   _root.All_HfVol_Mc.ringVolume_text.text = bf_sts_HfVol.STUP_HFVOL_STR_VOL;
   _root.All_HfVol_Mc.ringType_text.text = bf_sts_HfVol.STUP_HFVOL_STR_TYP;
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
this.Av_Mult_Mc._x = this.N_MULTX_AV;
this.All_HfVol_Mc._x = this.N_FULLX_AV;
_root.Av_Mult_Mc.Pat_AvDisp_132x50_Mc._x = -1000;
_root.Av_Mult_Mc.Pat_AvDisp2_132x50_Mc._x = 58;
_root.Av_Mult_Mc.time_mc._y = N_TIME_POS_Y;
