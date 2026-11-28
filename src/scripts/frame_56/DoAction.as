function fc_com_VtrSetHdlr()
{
   _root.Vtr_All_Mc.btn_setting_mc.onPress = fc_btn_VtrSetPressHdlr;
   _root.Vtr_All_Mc.btn_setting_mc.onRelease = fc_btn_VtrSetReleaseHdlr;
   _root.Vtr_All_Mc.btn_setting_mc.onReleaseOutside = fc_btn_VtrSetReleaseHdlr;
   _root.Vtr_All_Mc.btn_SmlWin_mc.onPress = fc_btn_VtrSmlWinPressHdlr;
}
function fc_com_VtrDelHdlr()
{
   _root.tsw_inp = null;
   delete _root.Vtr_All_Mc.btn_setting_mc.onPress;
   delete _root.Vtr_All_Mc.btn_setting_mc.onRelease;
   delete _root.Vtr_All_Mc.btn_setting_mc.onReleaseOutside;
   delete _root.Vtr_All_Mc.btn_SmlWin_mc.onPress;
}
function fc_com_VtrUpdSts()
{
   fc_com_SetBtn(_root.Vtr_All_Mc.btn_setting_mc,Number(bf_sts_Vtr.STUP_VTR_BTN_SETTING));
   if(_root.on_anm == ON)
   {
      _root.Vtr_All_Mc.btn_SmlWin_mc.gotoAndStop(VTR_DSP_FRAME_BLK);
   }
   else
   {
      _root.Vtr_All_Mc.btn_SmlWin_mc.gotoAndStop(Number(bf_sts_Vtr.STUP_VTR_STS_WIND));
   }
   _root.Vtr_All_Mc.btn_setting_mc.btn_text.text = bf_sts_Vtr.STUP_VTR_STR_BTNSETTING;
   _root.Av_Mult_Mc.title_mc.text = "";
}
if(this.nCurrentDispMode == this.N_MODE_NV)
{
   this.Av_Mult_Mc._x = this.N_MULTX_NV;
   this.Vtr_All_Mc._x = this.N_FULLX_NV;
}
else if(this.nCurrentDispMode == this.N_MODE_MULT)
{
   this.Av_Mult_Mc._x = this.N_MULTX_MULT;
   this.Vtr_All_Mc._x = this.N_FULLX_MULT;
   _root.Av_Mult_Mc.Pat_AvDisp_132x50_Mc._x = 58;
   _root.Av_Mult_Mc.Pat_AvDisp2_132x50_Mc._x = -1000;
}
else
{
   this.Av_Mult_Mc._x = this.N_MULTX_AV;
   this.Vtr_All_Mc._x = this.N_FULLX_AV;
   _root.Av_Mult_Mc.Pat_AvDisp_132x50_Mc._x = -1000;
   _root.Av_Mult_Mc.Pat_AvDisp2_132x50_Mc._x = 58;
}
_root.Av_Mult_Mc.time_mc._y = N_TIME_POS_Y;
