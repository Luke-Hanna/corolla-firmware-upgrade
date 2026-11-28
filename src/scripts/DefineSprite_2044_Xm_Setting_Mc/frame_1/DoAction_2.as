function fc_mcp_CloseChgCol(col)
{
   this.btn_close_mc.gotoAndStop(col);
}
function fc_mcp_PareLockChgCol(col)
{
   this.btn_parentalLock_mc.gotoAndStop(col);
   if(this.btn_parentalLock_mc._currentframe == _global.nBtnSelect)
   {
      this.btn_parentalLock_mc.btn_text.textColor = 0;
   }
   else if(this.btn_parentalLock_mc._currentframe == _global.nBtnTdown)
   {
      this.btn_parentalLock_mc.btn_text.textColor = 16777215;
   }
   else
   {
      this.btn_parentalLock_mc.btn_text.textColor = 16777215;
   }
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
