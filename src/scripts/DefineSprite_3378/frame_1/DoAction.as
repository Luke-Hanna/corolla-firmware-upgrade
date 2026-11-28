function apiPressKeyBtn(num, col)
{
   this.ArrayKeyBtn[num].mc.gotoAndStop(col);
}
function apiArrayListBtn(num, col)
{
   this.ArrayListBtn[num].mc.gotoAndStop(col);
}
stop();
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
var text14BCFnt = new TextFormat();
text14BCFnt.bold = true;
text14BCFnt.font = "Tahoma";
text14BCFnt.size = 14;
text14BCFnt.align = "center";
text14BCFnt.color = 16777215;
this.btn_key0_mc.btn_text.text = "0";
this.btn_key1_mc.btn_text.text = "1";
this.btn_key2_mc.btn_text.text = "2";
this.btn_key3_mc.btn_text.text = "3";
this.btn_key4_mc.btn_text.text = "4";
this.btn_key5_mc.btn_text.text = "5";
this.btn_key6_mc.btn_text.text = "6";
this.btn_key7_mc.btn_text.text = "7";
this.btn_key8_mc.btn_text.text = "8";
this.btn_key9_mc.btn_text.text = "9";
this.btn_keyStar_mc.btn_text.text = "*/+";
this.btn_keyPnd_mc.btn_text.text = "#";
