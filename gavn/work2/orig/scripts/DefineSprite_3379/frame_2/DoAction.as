function fc_mcp_HfpDialSendBtnChgCol(col)
{
   this.btn_send_mc.gotoAndStop(col);
}
function fc_mcp_HfpDialExitBtnChgCol(col)
{
   this.btn_exit_mc.gotoAndStop(col);
}
function fc_mcp_HfpBackChgCol(col)
{
   this.btn_back_mc.gotoAndStop(col);
}
function fc_com_SetHfTelToneInit()
{
   this.tab_dial_mc.btn_key0_mc.btn_text.text = "0";
   this.tab_dial_mc.btn_key1_mc.btn_text.text = "1";
   this.tab_dial_mc.btn_key2_mc.btn_text.text = "2";
   this.tab_dial_mc.btn_key3_mc.btn_text.text = "3";
   this.tab_dial_mc.btn_key4_mc.btn_text.text = "4";
   this.tab_dial_mc.btn_key5_mc.btn_text.text = "5";
   this.tab_dial_mc.btn_key6_mc.btn_text.text = "6";
   this.tab_dial_mc.btn_key7_mc.btn_text.text = "7";
   this.tab_dial_mc.btn_key8_mc.btn_text.text = "8";
   this.tab_dial_mc.btn_key9_mc.btn_text.text = "9";
   this.tab_dial_mc.btn_keyStar_mc.btn_text.text = "*/+";
   this.tab_dial_mc.btn_keyPnd_mc.btn_text.text = "#";
}
stop();
var text14BCFnt = new TextFormat();
text14BCFnt.bold = true;
text14BCFnt.font = "Tahoma";
text14BCFnt.size = 14;
text14BCFnt.align = "center";
fc_com_SetHfTelToneInit();
