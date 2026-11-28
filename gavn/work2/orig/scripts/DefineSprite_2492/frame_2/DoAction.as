function fc_mcp_apiTDown()
{
   this.btn_back_mc.gotoAndStop(_global.nBtnTdown);
   this.btn_lst0_mc.gotoAndStop(_global.nBtnTdown);
   this.btn_lst1_mc.gotoAndStop(_global.nBtnTdown);
   this.btn_lst2_mc.gotoAndStop(_global.nBtnTdown);
   this.btn_lst3_mc.gotoAndStop(_global.nBtnTdown);
   this.btn_lst4_mc.gotoAndStop(_global.nBtnTdown);
   this.btn_lst5_mc.gotoAndStop(_global.nBtnTdown);
   this.btn_lstup_mc.gotoAndStop(_global.nBtnTdown);
   this.btn_lstdn_mc.gotoAndStop(_global.nBtnTdown);
}
function fc_mcp_apiTUp()
{
   this.btn_back_mc.gotoAndStop(_global.nBtnNormal);
   this.btn_lst0_mc.gotoAndStop(_global.nBtnNormal);
   this.btn_lst1_mc.gotoAndStop(_global.nBtnNormal);
   this.btn_lst2_mc.gotoAndStop(_global.nBtnNormal);
   this.btn_lst3_mc.gotoAndStop(_global.nBtnNormal);
   this.btn_lst4_mc.gotoAndStop(_global.nBtnNormal);
   this.btn_lst5_mc.gotoAndStop(_global.nBtnNormal);
   this.btn_lstup_mc.gotoAndStop(_global.nBtnNormal);
   this.btn_lstdn_mc.gotoAndStop(_global.nBtnNormal);
}
function fc_mcp_Mp3BackChgCol(col)
{
   this.btn_back_mc.gotoAndStop(col);
}
function fc_mcp_Mp3LstUpChgCol(col)
{
   this.btn_lstup_mc.gotoAndStop(col);
}
function fc_mcp_Mp3LstDnChgCol(col)
{
   this.btn_lstdn_mc.gotoAndStop(col);
}
function fc_mcp_Mp3Lst0ChgCol(col)
{
   this.btn_lst0_mc.gotoAndStop(col);
   if(col == _global.nBtnSelect)
   {
      this.btn_lst0_mc.list_txt.textColor = 0;
   }
   else
   {
      this.btn_lst0_mc.list_txt.textColor = 4294967295;
   }
}
function fc_mcp_Mp3Lst1ChgCol(col)
{
   this.btn_lst1_mc.gotoAndStop(col);
   if(col == _global.nBtnPress)
   {
      bf_mcp_mp3AllLst16BL.color = 0;
   }
   else
   {
      bf_mcp_mp3AllLst16BL.color = 4294967295;
   }
}
function fc_mcp_Mp3Lst2ChgCol(col)
{
   this.btn_lst2_mc.gotoAndStop(col);
   if(col == _global.nBtnSelect)
   {
      bf_mcp_mp3AllLst16BL.color = 0;
   }
   else
   {
      bf_mcp_mp3AllLst16BL.color = 4294967295;
   }
}
function fc_mcp_Mp3Lst3ChgCol(col)
{
   this.btn_lst3_mc.gotoAndStop(col);
   if(col == _global.nBtnSelect)
   {
      bf_mcp_mp3AllLst16BL.color = 0;
   }
   else
   {
      bf_mcp_mp3AllLst16BL.color = 4294967295;
   }
}
function fc_mcp_Mp3Lst4ChgCol(col)
{
   this.btn_lst4_mc.gotoAndStop(col);
   if(col == _global.nBtnSelect)
   {
      bf_mcp_mp3AllLst16BL.color = 0;
   }
   else
   {
      bf_mcp_mp3AllLst16BL.color = 4294967295;
   }
}
function fc_mcp_Mp3Lst5ChgCol(col)
{
   this.btn_lst5_mc.gotoAndStop(col);
   if(col == _global.nBtnSelect)
   {
      bf_mcp_mp3AllLst16BL.color = 0;
   }
   else
   {
      bf_mcp_mp3AllLst16BL.color = 4294967295;
   }
}
var bf_mcp_mp3AllLst16BL = new TextFormat();
bf_mcp_mp3AllLst16BL.font = "Tahoma";
bf_mcp_mp3AllLst16BL.size = 16;
bf_mcp_mp3AllLst16BL.bold = true;
bf_mcp_mp3AllLst16BL.align = "left";
bf_mcp_mp3AllLst16BL.color = 16777215;
var bf_mcp_Mp3Lst = new Array(this.btn_lst0_mc,this.btn_lst1_mc,this.btn_lst2_mc,this.btn_lst3_mc,this.btn_lst4_mc,this.btn_lst5_mc);
var bf_mcp_Mp3Folder = new Array(this.ind_floder0,this.ind_floder1,this.ind_floder2,this.ind_floder3,this.ind_floder4,this.ind_floder5);
stop();
