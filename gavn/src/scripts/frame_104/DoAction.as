function fc_com_FdsIpvSetHdlr()
{
   _root.full_mc.onPress = fc_btn_FdsIpvFullPressHdlr;
   _root.full_mc.tdn = OFF;
}
function fc_com_FdsIpvDelHdlr()
{
   _root.tsw_inp = null;
   delete _root.full_mc.onPress;
}
function fc_com_FdsUsvSetHdlr()
{
   _root.full_mc.onPress = fc_btn_FdsUsvFullPressHdlr;
   _root.full_mc.tdn = OFF;
}
function fc_com_FdsUsvDelHdlr()
{
   _root.tsw_inp = null;
   delete _root.full_mc.onPress;
}
function fc_com_FdsVtrSetHdlr()
{
   _root.full_mc.onPress = fc_btn_FdsVtrFullPressHdlr;
   _root.full_mc.tdn = OFF;
}
function fc_com_FdsVtrDelHdlr()
{
   _root.tsw_inp = null;
   delete _root.full_mc.onPress;
}
function fc_com_FdsIpvUpdSts()
{
   _root.full_mc.gotoAndStop(Number(bf_sts_Ipv.STUP_IPV_STS_FULL));
}
function fc_com_FdsUsvUpdSts()
{
   _root.full_mc.gotoAndStop(Number(bf_sts_Usv.STUP_USV_STS_FULL));
}
function fc_com_FdsVtrUpdSts()
{
   _root.full_mc.gotoAndStop(Number(bf_sts_Vtr.STUP_VTR_STS_FULL));
}
this.Av_Mult_Mc._x = this.N_MULTX_NV;
