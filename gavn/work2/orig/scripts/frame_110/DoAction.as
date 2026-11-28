function fc_com_PofInit()
{
}
function fc_com_PofSetHdlr()
{
   _root.off_mc.off_mc.onPress = fc_btn_PofNonPressHdlr;
}
function fc_com_PofDelHdlr()
{
   delete _root.off_mc.off_mc.onPress;
}
function fc_com_PofUpdSts()
{
}
this.Av_Mult_Mc._x = this.N_MULTX_NV;
