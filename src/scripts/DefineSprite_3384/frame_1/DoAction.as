function fc_mcp_HfpDialClearChgCol(col)
{
   _root.All_HfDin_Mc.btn_clear_mc.gotoAndStop(col);
}
function fc_mcp_HfpDialContactChgCol(col)
{
   this.btn_contact_mc.gotoAndStop(col);
}
function fc_mcp_HfpDialMessagetChgCol(col)
{
   this.btn_message_mc.gotoAndStop(col);
}
function fc_mcp_HfpDialSetChgCol(col)
{
   this.btn_setting_mc.gotoAndStop(col);
}
function fc_mcp_HfDinAllUpdSts(ttl, telname, inp)
{
   _root.All_HfDin_Mc.Dialing_text.text = ttl;
   _root.Av_Mult_Mc.hour_text.text = "";
   _root.Av_Mult_Mc.min_text.text = "";
   _root.Av_Mult_Mc.sec_text.text = "";
   _root.Av_Mult_Mc.hour_mc.gotoAndStop(1);
   _root.Av_Mult_Mc.min_mc.gotoAndStop(1);
   _root.Av_Mult_Mc.sec_mc.gotoAndStop(1);
   _root.All_HfDin_Mc.phoneName_text.text = telname;
   _root.All_HfDin_Mc.phoneNum_text.text = inp;
}
