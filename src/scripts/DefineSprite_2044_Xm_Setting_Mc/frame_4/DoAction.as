function fc_mcp_LockUnlockBtnText()
{
   if(_root.bf_sts_SatSet.STUP_XMSET_STS_LOCKSTS != 1)
   {
      if(_root.bf_sts_SatSet.STUP_XMSET_STS_LOCKSTS == 0)
      {
      }
   }
}
function fc_mcp_BackChgCol(col)
{
   this.btn_back_mc.gotoAndStop(col);
}
function fc_mcp_LockUnLockChgCol(col)
{
   this.btn_lockUnlock_mc.gotoAndStop(col);
   if(this.btn_lockUnlock_mc._currentframe == _global.nBtnSelect)
   {
      this.btn_lockUnlock_mc.btn_text.textColor = 0;
   }
   else if(this.btn_lockUnlock_mc._currentframe == _global.nBtnTdown)
   {
      this.btn_lockUnlock_mc.textColor = 16777215;
   }
   else
   {
      this.btn_lockUnlock_mc.btn_text.textColor = 16777215;
   }
}
function fc_mcp_AllUnLockChgCol(col)
{
   this.btn_allunlock_mc.gotoAndStop(col);
   if(this.btn_allunlock_mc._currentframe == _global.nBtnSelect)
   {
      this.btn_allunlock_mc.btn_text.textColor = 0;
   }
   else if(this.btn_allunlock_mc._currentframe == _global.nBtnTdown)
   {
      this.btn_allunlock_mc.btn_text.textColor = 16777215;
   }
   else
   {
      this.btn_allunlock_mc.btn_text.textColor = 16777215;
   }
}
function fc_mcp_LstUpChgCol(col)
{
   this.btn_scrlup_mc.gotoAndStop(col);
}
function fc_mcp_LstDownChgCol(col)
{
   this.btn_scrldwn_mc.gotoAndStop(col);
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
