function fc_mcp_CancelChgCol(col)
{
   this.btn_cancel_mc.gotoAndStop(col);
}
function fc_mcp_AllConMsg(con)
{
   switch(Number(con))
   {
      case _root.M_BL_CON_MOD_ENW:
         return;
      case _root.M_BL_CON_MOD_AU:
         return;
      case _root.M_BL_CON_MOD_CNW:
         return;
      case _root.M_BL_CON_MOD_CN:
         return;
      case _root.M_BL_CON_MOD_CNCAR:
         return;
      default:
         return;
   }
}
function fc_mcp_AllHfEntSts(name, addr, pas)
{
   _root.All_HfCon_Mc.deviceName_text.text = name;
   _root.All_HfCon_Mc.deviceAddr_text.text = addr;
   _root.All_HfCon_Mc.passCode_text.text = pas;
}
function fc_mcp_AllHfEntMoj(ssp)
{
   if(Number(ssp) != 0)
   {
   }
}
function fc_mcp_AllHfConMoj(ssp)
{
   if(Number(ssp) != 0)
   {
   }
}
function fc_mcp_AllHfConMsg(con)
{
   switch(Number(con))
   {
      case _root.M_BL_HFC_MOD_CNW:
         return;
      case _root.M_BL_HFC_MOD_CMP:
         return;
      case _root.M_BL_HFC_MOD_FAI:
         return;
      case _root.M_BL_HFC_MOD_UMT:
         return;
      case _root.M_BL_HFC_MOD_CNN:
         return;
      default:
         return;
   }
}
function fc_mcp_AllAdConMsg(con)
{
   switch(Number(con))
   {
      case _root.M_BL_HFC_MOD_CNW:
         return;
      case _root.M_BL_HFC_MOD_CMP:
         return;
      case _root.M_BL_HFC_MOD_FAI:
         return;
      case _root.M_BL_HFC_MOD_UMT:
         return;
      case _root.M_BL_HFC_MOD_CNN:
         return;
      default:
         return;
   }
}
stop();
var text16BLFnt = new TextFormat();
text16BLFnt.bold = true;
text16BLFnt.font = "Tahoma";
text16BLFnt.size = 16;
text16BLFnt.align = "left";
text16BLFnt.color = 16777215;
var text16BCFnt = new TextFormat();
text16BCFnt.bold = true;
text16BCFnt.font = "Tahoma";
text16BCFnt.size = 16;
text16BCFnt.align = "center";
text16BCFnt.color = 16777215;
var text14BCFnt = new TextFormat();
text14BCFnt.bold = true;
text14BCFnt.font = "Tahoma";
text14BCFnt.size = 14;
text14BCFnt.align = "center";
text14BCFnt.color = 16777215;
