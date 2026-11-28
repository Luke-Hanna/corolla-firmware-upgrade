function fc_mcp_CdSetCloseChgCol(col)
{
   this.btn_close_mc.gotoAndStop(col);
}
function fc_mcp_CdSetRptOnChgCol(col)
{
   this.btn_RptOn_mc.gotoAndStop(col);
   if(col == _global.nBtnSelect)
   {
      this.btn_RptOn_mc.btn_text.textColor = 0;
   }
   else
   {
      this.btn_RptOn_mc.btn_text.textColor = 4294967295;
   }
}
function fc_mcp_CdSetRptOffChgCol(col)
{
   this.btn_RptOff_mc.gotoAndStop(col);
   if(col == _global.nBtnSelect)
   {
      this.btn_RptOff_mc.btn_text.textColor = 0;
   }
   else
   {
      this.btn_RptOff_mc.btn_text.textColor = 4294967295;
   }
}
function fc_mcp_CdSetRadOnChgCol(col)
{
   this.btn_RadOn_mc.gotoAndStop(col);
   if(col == _global.nBtnSelect)
   {
      this.btn_RadOn_mc.btn_text.textColor = 0;
   }
   else
   {
      this.btn_RadOn_mc.btn_text.textColor = 4294967295;
   }
}
function fc_mcp_CdSetRadOffChgCol(col)
{
   this.btn_RadOff_mc.gotoAndStop(col);
   if(col == _global.nBtnSelect)
   {
      this.btn_RadOff_mc.btn_text.textColor = 0;
   }
   else
   {
      this.btn_RadOff_mc.btn_text.textColor = 4294967295;
   }
}
var bf_mcp_CdSetTxt18BL = new TextFormat();
bf_mcp_CdSetTxt18BL.font = "Tahoma";
bf_mcp_CdSetTxt18BL.size = 18;
bf_mcp_CdSetTxt18BL.bold = true;
bf_mcp_CdSetTxt18BL.align = "left";
bf_mcp_CdSetTxt18BL.color = 16777215;
var bf_mcp_CdSetTxt14BL = new TextFormat();
bf_mcp_CdSetTxt14BL.font = "Tahoma";
bf_mcp_CdSetTxt14BL.size = 14;
bf_mcp_CdSetTxt14BL.bold = true;
bf_mcp_CdSetTxt14BL.align = "left";
bf_mcp_CdSetTxt14BL.color = 16777215;
var bf_mcp_CdSetBtn14BC = new TextFormat();
bf_mcp_CdSetBtn14BC.font = "Tahoma";
bf_mcp_CdSetBtn14BC.size = 14;
bf_mcp_CdSetBtn14BC.bold = true;
bf_mcp_CdSetBtn14BC.align = "center";
bf_mcp_CdSetBtn14BC.color = 16777215;
