function fc_com_HfmVolSetHdlr()
{
   _root.All_HfmVol_Mc.btn_back_mc.onPress = fc_btn_HfpSetBckPressHdlr;
   _root.All_HfmVol_Mc.btn_back_mc.onRelease = _root.All_HfmVol_Mc.btn_back_mc.onReleaseOutside = fc_btn_HfpSetBckReleaseHdlr;
   _root.All_HfmVol_Mc.btn_default_mc.onPress = fc_btn_HfmVolDfltPressHdlr;
   _root.All_HfmVol_Mc.btn_default_mc.onRelease = _root.All_HfmVol_Mc.btn_default_mc.onReleaseOutside = fc_btn_HfmVolDfltReleaseHdlr;
   _root.All_HfmVol_Mc.btn_on_mc.onPress = fc_btn_HfmVolOnPressHdlr;
   _root.All_HfmVol_Mc.btn_on_mc.onRelease = _root.All_HfmVol_Mc.btn_on_mc.onReleaseOutside = fc_btn_HfmVolOnReleaseHdlr;
   _root.All_HfmVol_Mc.btn_off_mc.onPress = fc_btn_HfmVolOffPressHdlr;
   _root.All_HfmVol_Mc.btn_off_mc.onRelease = _root.All_HfmVol_Mc.btn_off_mc.onReleaseOutside = fc_btn_HfmVolOffReleaseHdlr;
   _root.All_HfmVol_Mc.btn_VolMin_mc.onPress = fc_btn_HfmVolMinPressHdlr;
   _root.All_HfmVol_Mc.btn_VolMin_mc.onRelease = _root.All_HfmVol_Mc.btn_VolMin_mc.onReleaseOutside = fc_btn_HfmVolMinReleaseHdlr;
   _root.All_HfmVol_Mc.btn_VolPlus_mc.onPress = fc_btn_HfmVolPlusPressHdlr;
   _root.All_HfmVol_Mc.btn_VolPlus_mc.onRelease = _root.All_HfmVol_Mc.btn_VolPlus_mc.onReleaseOutside = fc_btn_HfmVolPlusReleaseHdlr;
   _root.All_HfmVol_Mc.btn_bck_mc.onPress = fc_btn_HfmVolBckPressHdlr;
   _root.All_HfmVol_Mc.btn_bck_mc.onRelease = _root.All_HfmVol_Mc.btn_bck_mc.onReleaseOutside = fc_btn_HfmVolBckReleaseHdlr;
   _root.All_HfmVol_Mc.btn_nxt_mc.onPress = fc_btn_HfmVolNxtPressHdlr;
   _root.All_HfmVol_Mc.btn_nxt_mc.onRelease = _root.All_HfmVol_Mc.btn_nxt_mc.onReleaseOutside = fc_btn_HfmVolNxtReleaseHdlr;
   _root.All_HfmVol_Mc.non_mc.onPress = fc_btn_NonPressHdlr;
}
function fc_com_HfmVolDelHdlr()
{
   delete _root.All_HfmVol_Mc.btn_back_mc.onPress;
   delete _root.All_HfmVol_Mc.btn_back_mc.onRelease;
   delete _root.All_HfmVol_Mc.btn_back_mc.onReleaseOutside;
   delete _root.All_HfmVol_Mc.btn_default_mc.onPress;
   delete _root.All_HfmVol_Mc.btn_default_mc.onRelease;
   delete _root.All_HfmVol_Mc.btn_default_mc.onReleaseOutside;
   delete _root.All_HfmVol_Mc.btn_off_mc.onPress;
   delete _root.All_HfmVol_Mc.btn_off_mc.onRelease;
   delete _root.All_HfmVol_Mc.btn_off_mc.onReleaseOutside;
   delete _root.All_HfmVol_Mc.btn_VolMin_mc.onPress;
   delete _root.All_HfmVol_Mc.btn_VolMin_mc.onRelease;
   delete _root.All_HfmVol_Mc.btn_VolMin_mc.onReleaseOutside;
   delete _root.All_HfmVol_Mc.btn_VolPlus_mc.onPress;
   delete _root.All_HfmVol_Mc.btn_VolPlus_mc.onRelease;
   delete _root.All_HfmVol_Mc.btn_VolPlus_mc.onReleaseOutside;
   delete _root.All_HfmVol_Mc.btn_bck_mc.onPress;
   delete _root.All_HfmVol_Mc.btn_bck_mc.onRelease;
   delete _root.All_HfmVol_Mc.btn_bck_mc.onReleaseOutside;
   delete _root.All_HfmVol_Mc.btn_nxt_mc.onPress;
   delete _root.All_HfmVol_Mc.btn_nxt_mc.onRelease;
   delete _root.All_HfmVol_Mc.btn_nxt_mc.onReleaseOutside;
}
function fc_com_HfmVolUpdBtn()
{
   fc_com_SetBtn(_root.All_HfmVol_Mc.btn_on_mc,Number(bf_sts_HfmVol.STUP_HFMVOL_BTN_MSGVOLON));
   fc_com_SetBtn(_root.All_HfmVol_Mc.btn_off_mc,Number(bf_sts_HfmVol.STUP_HFMVOL_BTN_MSGVOLOFF));
   fc_com_SetBtn(_root.All_HfmVol_Mc.btn_VolMin_mc,Number(bf_sts_HfmVol.STUP_HFMVOL_BTN_MSGVOLDN));
   fc_com_SetBtn(_root.All_HfmVol_Mc.btn_VolPlus_mc,Number(bf_sts_HfmVol.STUP_HFMVOL_BTN_MSGVOLUP));
   fc_com_SetBtn(_root.All_HfmVol_Mc.btn_bck_mc,Number(bf_sts_HfmVol.STUP_HFMVOL_BTN_RDVOLPRE));
   fc_com_SetBtn(_root.All_HfmVol_Mc.btn_nxt_mc,Number(bf_sts_HfmVol.STUP_HFMVOL_BTN_RDVOLNXT));
   fc_com_SetBtn(_root.All_HfmVol_Mc.btn_back_mc,Number(bf_sts_HfmVol.STUP_HFMVOL_BTN_BACK));
   fc_com_SetBtn(_root.All_HfmVol_Mc.btn_default_mc,Number(bf_sts_HfmVol.STUP_HFMVOL_BTN_DEFAULT));
}
function fc_com_HfmVolUpdSts()
{
   _root.All_HfmVol_Mc.volInd_mc.gotoAndStop(Number(bf_sts_HfmVol.STUP_HFMVOL_STS_VOLVAL) + 1);
   _root.All_HfmVol_Mc.ringVolInd_mc.gotoAndStop(Number(bf_sts_HfmVol.STUP_HFMVOL_STS_RDVAL) + 1);
   _root.All_HfmVol_Mc.VolumeSet_text.text = bf_sts_HfmVol.STUP_HFMVOL_STR_TIL;
   _root.All_HfmVol_Mc.newMsg_text.text = bf_sts_HfmVol.STUP_HFMVOL_STR_STS1L1;
   _root.All_HfmVol_Mc.newMsg_text1.text = bf_sts_HfmVol.STUP_HFMVOL_STR_STS1L2;
   _root.All_HfmVol_Mc.newMsg_text2.text = bf_sts_HfmVol.STUP_HFMVOL_STR_STS1L3;
   switch(Number(bf_sts_com.STUP_COM_DSPLNG))
   {
      case M_SET_LNG_GRE:
         _root.All_HfmVol_Mc.mullan_mc.gotoAndStop(2);
         _root.All_HfmVol_Mc.newMsg1_text.text = "";
         _root.All_HfmVol_Mc.newMsg1_text1.text = "";
         _root.All_HfmVol_Mc.newMsg1_text2.text = "";
         break;
      case M_SET_LNG_RUS:
         _root.All_HfmVol_Mc.mullan_mc.gotoAndStop(3);
         _root.All_HfmVol_Mc.newMsg1_text.text = "";
         _root.All_HfmVol_Mc.newMsg1_text1.text = "";
         _root.All_HfmVol_Mc.newMsg1_text2.text = "";
         break;
      case M_SET_LNG_DUT:
         _root.All_HfmVol_Mc.mullan_mc.gotoAndStop(4);
         _root.All_HfmVol_Mc.newMsg1_text.text = "";
         _root.All_HfmVol_Mc.newMsg1_text1.text = "";
         _root.All_HfmVol_Mc.newMsg1_text2.text = "";
         break;
      default:
         _root.All_HfmVol_Mc.mullan_mc.gotoAndStop(1);
         _root.All_HfmVol_Mc.newMsg1_text.text = bf_sts_HfmVol.STUP_HFMVOL_STR_STS2L1;
         _root.All_HfmVol_Mc.newMsg1_text1.text = bf_sts_HfmVol.STUP_HFMVOL_STR_STS2L2;
         _root.All_HfmVol_Mc.newMsg1_text2.text = bf_sts_HfmVol.STUP_HFMVOL_STR_STS2L3;
   }
   _root.All_HfmVol_Mc.newMsg2_text.text = bf_sts_HfmVol.STUP_HFMVOL_STR_STS3L1;
   _root.All_HfmVol_Mc.newMsg2_text1.text = bf_sts_HfmVol.STUP_HFMVOL_STR_STS3L2;
   _root.All_HfmVol_Mc.newMsg2_text2.text = bf_sts_HfmVol.STUP_HFMVOL_STR_STS3L3;
   _root.All_HfmVol_Mc.btn_on_mc.btn_text.text = bf_sts_HfmVol.STUP_HFMVOL_STR_MSGVOLON;
   _root.All_HfmVol_Mc.btn_off_mc.btn_text.text = bf_sts_HfmVol.STUP_HFMVOL_STR_MSGVOLOFF;
   _root.All_HfmVol_Mc.btn_default_mc.btn_text.text = bf_sts_HfmVol.STUP_HFMVOL_STR_DEFAULT;
}
if(this.nCurrentDispMode == this.N_MODE_NV)
{
   this.Av_Mult_Mc._x = this.N_MULTX_NV;
   this.All_HfmVol_Mc._x = this.N_FULLX_NV;
}
else if(this.nCurrentDispMode == this.N_MODE_MULT)
{
   this.Av_Mult_Mc._x = this.N_MULTX_MULT;
   this.All_HfmVol_Mc._x = this.N_FULLX_MULT;
   _root.Av_Mult_Mc.Pat_AvDisp_132x50_Mc._x = 58;
   _root.Av_Mult_Mc.Pat_AvDisp2_132x50_Mc._x = -1000;
}
else
{
   this.Av_Mult_Mc._x = this.N_MULTX_AV;
   this.All_HfmVol_Mc._x = this.N_FULLX_AV;
   _root.Av_Mult_Mc.Pat_AvDisp_132x50_Mc._x = -1000;
   _root.Av_Mult_Mc.Pat_AvDisp2_132x50_Mc._x = 58;
}
