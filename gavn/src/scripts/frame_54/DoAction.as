function fc_com_AuxSetHdlr()
{
}
function fc_com_AuxDelHdlr()
{
}
function fc_com_AuxUpdSts()
{
   _root.Aux_All_Mc.connect_mc.text = bf_sts_Aux.STUP_AUX_STR_DSPCON;
   if(this.nCurrentDispMode == this.N_MODE_MULT)
   {
      _root.Av_Mult_Mc.title_mc.text = bf_sts_Aux.STUP_AUX_STR_DSPCON;
   }
   else
   {
      _root.Av_Mult_Mc.title_mc.text = "";
   }
   if(_root.ons == ON)
   {
      fc_com_OnsSetStsAux();
   }
}
if(this.nCurrentDispMode == this.N_MODE_NV)
{
   this.Av_Mult_Mc._x = this.N_MULTX_NV;
   this.Aux_All_Mc._x = this.N_FULLX_NV;
}
else if(this.nCurrentDispMode == this.N_MODE_MULT)
{
   this.Av_Mult_Mc._x = this.N_MULTX_MULT;
   this.Aux_All_Mc._x = this.N_FULLX_MULT;
   _root.Av_Mult_Mc.Pat_AvDisp_132x50_Mc._x = 58;
   _root.Av_Mult_Mc.Pat_AvDisp2_132x50_Mc._x = -1000;
}
else
{
   this.Av_Mult_Mc._x = this.N_MULTX_AV;
   this.Aux_All_Mc._x = this.N_FULLX_AV;
   _root.Av_Mult_Mc.Pat_AvDisp_132x50_Mc._x = -1000;
   _root.Av_Mult_Mc.Pat_AvDisp2_132x50_Mc._x = 58;
}
_root.Av_Mult_Mc.time_mc._y = N_TIME_POS_Y;
