function apiTDown()
{
   this.lstu_mc.gotoAndStop(_global.nBtnTdown);
   this.lstd_mc.gotoAndStop(_global.nBtnTdown);
   this.lst1_mc.gotoAndStop(_global.nBtnTdown);
   this.lst2_mc.gotoAndStop(_global.nBtnTdown);
   this.lst3_mc.gotoAndStop(_global.nBtnTdown);
   this.lst4_mc.gotoAndStop(_global.nBtnTdown);
   this.lst5_mc.gotoAndStop(_global.nBtnTdown);
   this.lst6_mc.gotoAndStop(_global.nBtnTdown);
}
function apiTUp()
{
   this.lstu_mc.gotoAndStop(_global.nBtnNormal);
   this.lstd_mc.gotoAndStop(_global.nBtnNormal);
   this.lst1_mc.gotoAndStop(_global.nBtnNormal);
   this.lst2_mc.gotoAndStop(_global.nBtnNormal);
   this.lst3_mc.gotoAndStop(_global.nBtnNormal);
   this.lst4_mc.gotoAndStop(_global.nBtnNormal);
   this.lst5_mc.gotoAndStop(_global.nBtnNormal);
   this.lst6_mc.gotoAndStop(_global.nBtnNormal);
}
function fc_mcp_CdpBackChgCol(col)
{
   this.btn_back_mc.gotoAndStop(col);
}
function fc_mcp_CdpLstUChgCol(col)
{
   this.lstu_mc.gotoAndStop(col);
}
function fc_mcp_CdpLstDChgCol(col)
{
   this.lstd_mc.gotoAndStop(col);
}
function fc_mcp_CdpLst1ChgCol(col)
{
   this.lst1_mc.gotoAndStop(col);
}
function fc_mcp_CdpLst2ChgCol(col)
{
   this.lst2_mc.gotoAndStop(col);
}
function fc_mcp_CdpLst3ChgCol(col)
{
   this.lst3_mc.gotoAndStop(col);
}
function fc_mcp_CdpLst4ChgCol(col)
{
   this.lst4_mc.gotoAndStop(col);
}
function fc_mcp_CdpLst5ChgCol(col)
{
   this.lst5_mc.gotoAndStop(col);
}
function fc_mcp_CdpLst6ChgCol(col)
{
   this.lst6_mc.gotoAndStop(col);
}
function fc_mcp_CdpSetScrBar(lstmax, lstpos)
{
   var _loc3_;
   _loc3_ = _root.fc_com_GetScrBarInf(_root.DRW_ESBR_L5,lstmax,lstpos);
   this.scrollbar_mc._y = 112 + _loc3_.ofs;
   this.scrollbar_mc._height = _loc3_.siz;
}
var bf_mcp_CdAllLst16BL = new TextFormat();
bf_mcp_CdAllLst16BL.font = "Tahoma";
bf_mcp_CdAllLst16BL.size = 16;
bf_mcp_CdAllLst16BL.bold = true;
bf_mcp_CdAllLst16BL.align = "left";
bf_mcp_CdAllLst16BL.color = 16777215;
var bf_mcp_CdpLst = new Array(this.lst1_mc,this.lst2_mc,this.lst3_mc,this.lst4_mc,this.lst5_mc,this.lst6_mc);
stop();
