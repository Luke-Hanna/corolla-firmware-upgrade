function fc_mcp_BtaSettingInfSet()
{
}
function fc_mcp_BtaSetCloseChgCol(col)
{
   this.btn_close_mc.gotoAndStop(col);
}
function fc_mcp_BtaSetRptOnChgCol(col)
{
   this.btn_RptOn_mc.gotoAndStop(col);
}
function fc_mcp_BtaSetRptOffChgCol(col)
{
   this.btn_RptOff_mc.gotoAndStop(col);
}
function fc_mcp_BtaSetRadOnChgCol(col)
{
   this.btn_RadOn_mc.gotoAndStop(col);
}
function fc_mcp_BtaSetRadOffChgCol(col)
{
   this.btn_RadOff_mc.gotoAndStop(col);
}
function fc_mcp_BtaSetAtOnChgCol(col)
{
   this.btn_AtOn_mc.gotoAndStop(col);
}
function fc_mcp_BtaSetAtOffChgCol(col)
{
   this.btn_AtOff_mc.gotoAndStop(col);
}
function fc_mcp_BtaSetBtOnChgCol(col)
{
   this.btn_BtOn_mc.gotoAndStop(col);
}
function fc_mcp_BtaSetBtOffChgCol(col)
{
   this.btn_BtOff_mc.gotoAndStop(col);
}
function fc_mcp_BtaSetConnectChgCol(col)
{
   this.btn_connection_mc.gotoAndStop(col);
}
function fc_mcp_BtaSettingInfSet(setbtn)
{
   var _loc4_;
   _loc4_ = 0;
   while(_loc4_ < 8)
   {
      if(_root.tsw_inp == this.bf_mcp_BtaSetBtn[_loc4_])
      {
         this.bf_mcp_BtaSetBtn[_loc4_].btn_text.textColor = 16777215;
         this.bf_mcp_BtaSetBtn[_loc4_].gotoAndStop(_global.nBtnPress);
      }
      switch(Number(setbtn[_loc4_]))
      {
         case _root.DRW_BTNATR_SEL:
            this.bf_mcp_BtaSetBtn[_loc4_].btn_text.textColor = 0;
            this.bf_mcp_BtaSetBtn[_loc4_].gotoAndStop(_global.nBtnSelect);
            break;
         case _root.DRW_BTNATR_TDN:
            this.bf_mcp_BtaSetBtn[_loc4_].btn_text.textColor = 16777215;
            this.bf_mcp_BtaSetBtn[_loc4_].gotoAndStop(_global.nBtnTdown);
            break;
         case _root.DRW_BTNATR_NML:
         default:
            this.bf_mcp_BtaSetBtn[_loc4_].btn_text.textColor = 16777215;
            this.bf_mcp_BtaSetBtn[_loc4_].gotoAndStop(_global.nBtnNormal);
      }
      _loc4_ = _loc4_ + 1;
   }
}
var bf_mcp_BtaSetTxt18BL = new TextFormat();
bf_mcp_BtaSetTxt18BL.font = "Tahoma";
bf_mcp_BtaSetTxt18BL.size = 18;
bf_mcp_BtaSetTxt18BL.bold = true;
bf_mcp_BtaSetTxt18BL.align = "left";
bf_mcp_BtaSetTxt18BL.color = 16777215;
var bf_mcp_BtaSetTxt14BL = new TextFormat();
bf_mcp_BtaSetTxt14BL.font = "Tahoma";
bf_mcp_BtaSetTxt14BL.size = 14;
bf_mcp_BtaSetTxt14BL.bold = true;
bf_mcp_BtaSetTxt14BL.align = "left";
bf_mcp_BtaSetTxt14BL.color = 16777215;
var bf_mcp_BtaSetBtn14BC = new TextFormat();
bf_mcp_BtaSetBtn14BC.font = "Tahoma";
bf_mcp_BtaSetBtn14BC.size = 14;
bf_mcp_BtaSetBtn14BC.bold = true;
bf_mcp_BtaSetBtn14BC.align = "center";
bf_mcp_BtaSetBtn14BC.color = 16777215;
stop();
var bf_mcp_BtaSetBtn = new Array(this.btn_RptOn_mc,this.btn_RptOff_mc,this.btn_RadOn_mc,this.btn_RadOff_mc,this.btn_AtOn_mc,this.btn_AtOff_mc,this.btn_BtOn_mc,this.btn_BtOff_mc);
