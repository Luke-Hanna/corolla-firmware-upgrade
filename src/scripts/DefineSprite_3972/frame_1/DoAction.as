function apiPressKeyBtn(num, col)
{
   this.ArrayKeyBtn[num].mc.gotoAndStop(col);
}
function apiArrayListBtn(num, col)
{
   this.ArrayListBtn[num].mc.gotoAndStop(col);
}
function fc_mcp_HfHstSpdDialChgCol(col)
{
   this.btn_speedDial_mc.gotoAndStop(col);
}
function fc_mcp_HfHstPhoBkChgCol(col)
{
   this.btn_phoneBook_mc.gotoAndStop(col);
}
function fc_mcp_HfHstOutGoCallChgCol(col)
{
   this.btn_outGoingCall_mc.gotoAndStop(col);
}
function fc_mcp_HfHstInComCallChgCol(col)
{
   this.btn_inComingCall_mc.gotoAndStop(col);
}
stop();
var text12BCFnt = new TextFormat();
text12BCFnt.bold = true;
text12BCFnt.font = "Tahoma";
text12BCFnt.size = 12;
text12BCFnt.align = "Center";
var objKey0 = new Object();
var objKey1 = new Object();
var objKey2 = new Object();
var objKey3 = new Object();
var objKey4 = new Object();
var objKey5 = new Object();
var objKey6 = new Object();
var objKey7 = new Object();
var objKey8 = new Object();
var objKey9 = new Object();
var objKeyStar = new Object();
var objKeyPnd = new Object();
var ArrayKeyBtn = new Array(objKey0,objKey1,objKey2,objKey3,objKey4,objKey5,objKey6,objKey7,objKey8,objKey9,objKeyStar,objKeyPnd);
this.ArrayKeyBtn[0].mc = this.btn_key0_mc;
this.ArrayKeyBtn[1].mc = this.btn_key1_mc;
this.ArrayKeyBtn[2].mc = this.btn_key2_mc;
this.ArrayKeyBtn[3].mc = this.btn_key3_mc;
this.ArrayKeyBtn[4].mc = this.btn_key4_mc;
this.ArrayKeyBtn[5].mc = this.btn_key5_mc;
this.ArrayKeyBtn[6].mc = this.btn_key6_mc;
this.ArrayKeyBtn[7].mc = this.btn_key7_mc;
this.ArrayKeyBtn[8].mc = this.btn_key8_mc;
this.ArrayKeyBtn[9].mc = this.btn_key9_mc;
this.ArrayKeyBtn[10].mc = this.btn_keyStar_mc;
this.ArrayKeyBtn[11].mc = this.btn_keyPnd_mc;
var objList0 = new Object();
var objList1 = new Object();
var objList2 = new Object();
var objList3 = new Object();
var objList4 = new Object();
var ArrayListBtn = new Array(objList0,objList1,objList2,objList3,objList4);
this.ArrayListBtn[0].mc = this.btn_list1_mc;
this.ArrayListBtn[1].mc = this.btn_list2_mc;
this.ArrayListBtn[2].mc = this.btn_list3_mc;
this.ArrayListBtn[3].mc = this.btn_list4_mc;
this.ArrayListBtn[4].mc = this.btn_list5_mc;
