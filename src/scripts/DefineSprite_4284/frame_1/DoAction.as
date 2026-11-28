function fc_mcp_SoundBackChgCol(col)
{
   this.btn_back_mc.gotoAndStop(col);
}
function fc_mcp_SoundEqSetChgCol(col)
{
   this.btn_eqSet_mc.gotoAndStop(col);
}
function fc_mcp_SoundPosSetChgCol(col)
{
   this.btn_positionSet_mc.gotoAndStop(col);
}
function fc_mcp_SoundLoudnessOnChgCol(col)
{
   this.btn_loudnessOn_mc.gotoAndStop(col);
}
function fc_mcp_SoundLoudnessOffChgCol(col)
{
   this.btn_loudnessOff_mc.gotoAndStop(col);
}
function fc_mcp_SoundAslHiChgCol(col)
{
   this.btn_aslHi_mc.gotoAndStop(col);
}
function fc_mcp_SoundAslMidChgCol(col)
{
   this.btn_aslMid_mc.gotoAndStop(col);
}
function fc_mcp_SoundAslLowChgCol(col)
{
   this.btn_aslLow_mc.gotoAndStop(col);
}
function fc_mcp_SoundAslOffChgCol(col)
{
   this.btn_aslOff_mc.gotoAndStop(col);
}
function fc_mcp_SoundSvcMinusChgCol(col)
{
   this.btn_svcMinus_mc.gotoAndStop(col);
}
function fc_mcp_SoundSvcPlusChgCol(col)
{
   this.btn_svcPlus_mc.gotoAndStop(col);
}
function fc_mcp_SvcChgDsp(Svc_str)
{
   _root.Sound_Setting_Mc.svcValue_text.text = Number(Svc_str);
}
stop();
