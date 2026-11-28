function fc_mcp_BackChgCol(col)
{
   this.btn_back_mc.gotoAndStop(col);
}
function fc_mcp_BSChgCol(col)
{
   this.btn_bs_mc.gotoAndStop(col);
}
function fc_mcp_DoneChgCol(col)
{
   this.btn_done_mc.gotoAndStop(col);
   if(this.btn_done_mc._currentframe == _global.nBtnSelect)
   {
      this.btn_done_mc.btn_text.textColor = 0;
   }
   else if(this.btn_done_mc._currentframe == _global.nBtnTdown)
   {
      this.btn_done_mc.btn_text.textColor = 16777215;
   }
   else
   {
      this.btn_done_mc.btn_text.textColor = 16777215;
   }
}
function fc_mcp_Num1ChgCol(col)
{
   this.btn_dig1_mc.gotoAndStop(col);
}
function fc_mcp_Num2ChgCol(col)
{
   this.btn_dig2_mc.gotoAndStop(col);
}
function fc_mcp_Num3ChgCol(col)
{
   this.btn_dig3_mc.gotoAndStop(col);
}
function fc_mcp_Num4ChgCol(col)
{
   this.btn_dig4_mc.gotoAndStop(col);
}
function fc_mcp_Num5ChgCol(col)
{
   this.btn_dig5_mc.gotoAndStop(col);
}
function fc_mcp_Num6ChgCol(col)
{
   this.btn_dig6_mc.gotoAndStop(col);
}
function fc_mcp_Num7ChgCol(col)
{
   this.btn_dig7_mc.gotoAndStop(col);
}
function fc_mcp_Num8ChgCol(col)
{
   this.btn_dig8_mc.gotoAndStop(col);
}
function fc_mcp_Num9ChgCol(col)
{
   this.btn_dig9_mc.gotoAndStop(col);
}
function fc_mcp_Num0ChgCol(col)
{
   this.btn_dig0_mc.gotoAndStop(col);
}
stop();
var text18BLFnt = new TextFormat();
text18BLFnt.bold = true;
text18BLFnt.font = "Tahoma";
text18BLFnt.size = 18;
text18BLFnt.align = "left";
text18BLFnt.color = 16777215;
var text14BCFnt = new TextFormat();
text14BCFnt.bold = true;
text14BCFnt.font = "Tahoma";
text14BCFnt.size = 14;
text14BCFnt.align = "center";
text14BCFnt.color = 16777215;
this.btn_dig1_mc.btn_text.text = "1";
this.btn_dig2_mc.btn_text.text = "2";
this.btn_dig3_mc.btn_text.text = "3";
this.btn_dig4_mc.btn_text.text = "4";
this.btn_dig5_mc.btn_text.text = "5";
this.btn_dig6_mc.btn_text.text = "6";
this.btn_dig7_mc.btn_text.text = "7";
this.btn_dig8_mc.btn_text.text = "8";
this.btn_dig9_mc.btn_text.text = "9";
this.btn_dig0_mc.btn_text.text = "0";
