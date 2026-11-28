function fc_mcp_HfpOffHookChgCol(col)
{
   _root.Av_Mult_Mc.btn_offHook_mc.gotoAndStop(col);
}
function fc_mcp_HfpOnHookChgCol(col)
{
   _root.Av_Mult_Mc.btn_onHook_mc.gotoAndStop(col);
}
function fc_mcp_HfpVolMinusBtnChgCol(col)
{
   _root.Av_Mult_Mc.btn_volMinus_mc.gotoAndStop(col);
}
function fc_mcp_HfpVolPlusBtnChgCol(col)
{
   _root.Av_Mult_Mc.btn_volPlus_mc.gotoAndStop(col);
}
function fc_mcp_HfpMicLevBtnChgCol(col)
{
   _root.Av_Mult_Mc.btn_micLevel_mc.gotoAndStop(col);
}
function fc_mcp_HfpMultUpdSts(ant, blt, bat, rma)
{
   _root.Av_Mult_Mc.eleLevel_mc.gotoAndStop(ant);
   _root.Av_Mult_Mc.BT_mc.gotoAndStop(blt);
   _root.Av_Mult_Mc.battery_mc.gotoAndStop(bat);
   _root.Av_Mult_Mc.rma_mc.gotoAndStop(rma);
}
stop();
