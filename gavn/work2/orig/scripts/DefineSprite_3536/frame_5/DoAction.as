function fc_mcp_HfpDmnSrhMobChgCol(col)
{
   this.btn_srhMobile_mc.gotoAndStop(col);
}
function fc_mcp_HfpDmnConChgCol(col)
{
   this.btn_connect_mc.gotoAndStop(col);
}
function fc_mcp_HfpDmnDiscConChgCol(col)
{
   this.btn_discConnect_mc.gotoAndStop(col);
}
function fc_mcp_HfpDmnDelChgCol(col)
{
   this.btn_delete_mc.gotoAndStop(col);
}
function fc_mcp_HfpDmnBackChgCol(col)
{
   this.btn_back_mc.gotoAndStop(col);
}
function fc_mcp_HfpDmnLstUpChgCol(col)
{
   this.btn_lstUp_mc.gotoAndStop(col);
}
function fc_mcp_HfpDmnLstDnChgCol(col)
{
   this.btn_lstDn_mc.gotoAndStop(col);
}
function fc_mcp_HfpDmnLst1ChgCol(col)
{
   this.btn_lst1_mc.gotoAndStop(col);
}
function fc_mcp_HfpDmnLst2ChgCol(col)
{
   this.btn_lst2_mc.gotoAndStop(col);
}
function fc_mcp_HfpDmnLst3ChgCol(col)
{
   this.btn_lst3_mc.gotoAndStop(col);
}
function fc_mcp_HfpDmnLst4ChgCol(col)
{
   this.btn_lst4_mc.gotoAndStop(col);
}
function fc_mcp_HfpDmnLst5ChgCol(col)
{
   this.btn_lst5_mc.gotoAndStop(col);
}
function fc_mcp_AllHfpDmnSts(name, lstttl, lstbtn)
{
   var _loc3_;
   _root.All_HfDmn_Mc.Phone_text.text = name;
   _loc3_ = 0;
   while(_loc3_ < 5)
   {
      this.bf_mcp_HfDnmLst[_loc3_].list_txt.text = lstttl[_loc3_];
      if(_root.tsw_inp == this.bf_mcp_HfDnmLst[_loc3_])
      {
         this.bf_mcp_HfDnmLst[_loc3_].list_txt.textColor = 16777215;
      }
      else
      {
         switch(Number(lstbtn[_loc3_]))
         {
            case _root.DRW_BTNATR_SEL:
               this.bf_mcp_HfDnmLst[_loc3_].list_txt.textColor = 0;
               break;
            case _root.DRW_BTNATR_TDN:
               this.bf_mcp_HfDnmLst[_loc3_].list_txt.textColor = 16777215;
               break;
            case _root.DRW_BTNATR_NML:
            default:
               this.bf_mcp_HfDnmLst[_loc3_].list_txt.textColor = 16777215;
         }
      }
      _loc3_ = _loc3_ + 1;
   }
}
var text16BLFnt = new TextFormat();
text16BLFnt.bold = true;
text16BLFnt.font = "Tahoma";
text16BLFnt.size = 16;
text16BLFnt.align = "left";
text16BLFnt.color = 16777215;
var bf_mcp_HfDnmLst = new Array(this.btn_lst1_mc,this.btn_lst2_mc,this.btn_lst3_mc,this.btn_lst4_mc,this.btn_lst5_mc);
