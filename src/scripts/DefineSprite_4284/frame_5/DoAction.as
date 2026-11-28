function fc_mcp_SoundBalLChgCol(col)
{
   this.btn_balL_mc.gotoAndStop(col);
}
function fc_mcp_SoundBalRChgCol(col)
{
   this.btn_balR_mc.gotoAndStop(col);
}
function fc_mcp_SoundFadUChgCol(col)
{
   this.btn_fadU_mc.gotoAndStop(col);
}
function fc_mcp_SoundFadDChgCol(col)
{
   this.btn_fadD_mc.gotoAndStop(col);
}
function fc_mcp_SoundCenterChgCol(col)
{
   this.btn_center_mc.gotoAndStop(col);
}
function fc_mcp_FadBalChgDsp(fad, bal)
{
   this.cnt_mc._x = 15 * fad;
   this.cnt_mc._y = bal * 13 + 14;
   this.fader_mc.gotoAndStop(fad);
   this.balance_mc.gotoAndStop(bal);
   this.fader_text.textColor = 16777215;
   this.balance_text.textColor = 16777215;
   if(fad < 16)
   {
      this.fader_text.text = "Fader:F" + (16 - fad);
   }
   else if(fad > 16)
   {
      this.fader_text.text = "Fader:R" + (fad - 16);
   }
   else
   {
      this.fader_text.text = "Fader:0";
   }
   if(bal < 16)
   {
      this.balance_text.text = "Balance:L" + (16 - bal);
   }
   else if(bal > 16)
   {
      this.balance_text.text = "Balance:R" + (bal - 16);
   }
   else
   {
      this.balance_text.text = "Balance:0";
   }
}
stop();
