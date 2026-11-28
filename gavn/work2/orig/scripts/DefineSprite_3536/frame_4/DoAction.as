function fc_mcp_HfpSetComBckChgCol(col)
{
   this.btn_back_mc.gotoAndStop(col);
}
function fc_mcp_HfpInpKeyChgCol(keyNum, col)
{
   this.ArrayNumKeyBtn[keyNum].mc.gotoAndStop(col);
}
function fc_mcp_HfpInpKeyDoneChgCol(col)
{
   this.btn_done_mc.gotoAndStop(col);
}
function fc_mcp_HfpInpKeyAmendChgCol(col)
{
   this.btn_amend_mc.gotoAndStop(col);
}
function fc_com_HfpSetKeyInpInit()
{
   var _loc2_ = 0;
   _loc2_ = 0;
   _loc2_ = 0;
   while(_loc2_ < 10)
   {
      this.ArrayNumKeyBtn[_loc2_].mc.btn_text.text = _loc2_;
      _loc2_ = _loc2_ + 1;
   }
}
stop();
var objList0Info = new Object();
var objList1Info = new Object();
var objList2Info = new Object();
var objList3Info = new Object();
var objList4Info = new Object();
var objList5Info = new Object();
var objList6Info = new Object();
var objList7Info = new Object();
var objList8Info = new Object();
var objList9Info = new Object();
var ArrayNumKeyBtn = new Array(objList0Info,objList1Info,objList2Info,objList3Info,objList4Info,objList5Info,objList6Info,objList7Info,objList8Info,objList9Info);
this.ArrayNumKeyBtn[0].mc = this.btn_key0_mc;
this.ArrayNumKeyBtn[1].mc = this.btn_key1_mc;
this.ArrayNumKeyBtn[2].mc = this.btn_key2_mc;
this.ArrayNumKeyBtn[3].mc = this.btn_key3_mc;
this.ArrayNumKeyBtn[4].mc = this.btn_key4_mc;
this.ArrayNumKeyBtn[5].mc = this.btn_key5_mc;
this.ArrayNumKeyBtn[6].mc = this.btn_key6_mc;
this.ArrayNumKeyBtn[7].mc = this.btn_key7_mc;
this.ArrayNumKeyBtn[8].mc = this.btn_key8_mc;
this.ArrayNumKeyBtn[9].mc = this.btn_key9_mc;
var text14BCFmt = new TextFormat();
text14BCFmt.bold = true;
text14BCFmt.font = "Tahoma";
text14BCFmt.size = 14;
text14BCFmt.align = "center";
text14BCFmt.color = 16777215;
var text16BLFmt = new TextFormat();
text16BLFmt.bold = true;
text16BLFmt.font = "Tahoma";
text16BLFmt.size = 16;
text16BLFmt.align = "left";
text16BLFmt.color = 16777215;
var text18BLFmt = new TextFormat();
text18BLFmt.bold = true;
text18BLFmt.font = "Tahoma";
text18BLFmt.size = 18;
text18BLFmt.align = "left";
text18BLFmt.color = 16777215;
fc_com_HfpSetKeyInpInit();
