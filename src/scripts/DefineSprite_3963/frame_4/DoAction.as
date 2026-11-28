function fc_mcp_HfMedKeyNumChgCol(keyNum, col)
{
   this.ArrayKeyNumBtn[keyNum].gotoAndStop(col);
   this.ArrayKeyNumBtn[keyNum].btn_text.textColor = N_TXTCOLOR_BLACK;
}
function fc_mcp_HfpMedKeyChaChgCol(keyNum, col)
{
   this.ArrayKeyChaBtn[keyNum].gotoAndStop(col);
   this.ArrayKeyChaBtn[keyNum].btn_text.textColor = N_TXTCOLOR_BLACK;
}
stop();
var ArrayKeyNumBtn = new Array();
this.ArrayKeyNumBtn[0] = this.btn_key0_mc;
this.ArrayKeyNumBtn[1] = this.btn_key1_mc;
this.ArrayKeyNumBtn[2] = this.btn_key2_mc;
this.ArrayKeyNumBtn[3] = this.btn_key3_mc;
this.ArrayKeyNumBtn[4] = this.btn_key4_mc;
this.ArrayKeyNumBtn[5] = this.btn_key5_mc;
this.ArrayKeyNumBtn[6] = this.btn_key6_mc;
this.ArrayKeyNumBtn[7] = this.btn_key7_mc;
this.ArrayKeyNumBtn[8] = this.btn_key8_mc;
this.ArrayKeyNumBtn[9] = this.btn_key9_mc;
var ArrayKeyChaBtn = new Array();
this.ArrayKeyChaBtn[0] = this.btn_keyA_mc;
this.ArrayKeyChaBtn[1] = this.btn_keyB_mc;
this.ArrayKeyChaBtn[2] = this.btn_keyC_mc;
this.ArrayKeyChaBtn[3] = this.btn_keyD_mc;
this.ArrayKeyChaBtn[4] = this.btn_keyE_mc;
this.ArrayKeyChaBtn[5] = this.btn_keyF_mc;
this.ArrayKeyChaBtn[6] = this.btn_keyG_mc;
this.ArrayKeyChaBtn[7] = this.btn_keyH_mc;
this.ArrayKeyChaBtn[8] = this.btn_keyI_mc;
this.ArrayKeyChaBtn[9] = this.btn_keyJ_mc;
this.ArrayKeyChaBtn[10] = this.btn_keyK_mc;
this.ArrayKeyChaBtn[11] = this.btn_keyL_mc;
this.ArrayKeyChaBtn[12] = this.btn_keyM_mc;
this.ArrayKeyChaBtn[13] = this.btn_keyN_mc;
this.ArrayKeyChaBtn[14] = this.btn_keyO_mc;
this.ArrayKeyChaBtn[15] = this.btn_keyP_mc;
this.ArrayKeyChaBtn[16] = this.btn_keyQ_mc;
this.ArrayKeyChaBtn[17] = this.btn_keyR_mc;
this.ArrayKeyChaBtn[18] = this.btn_keyS_mc;
this.ArrayKeyChaBtn[19] = this.btn_keyT_mc;
this.ArrayKeyChaBtn[20] = this.btn_keyU_mc;
this.ArrayKeyChaBtn[21] = this.btn_keyV_mc;
this.ArrayKeyChaBtn[22] = this.btn_keyW_mc;
this.ArrayKeyChaBtn[23] = this.btn_keyX_mc;
this.ArrayKeyChaBtn[24] = this.btn_keyY_mc;
this.ArrayKeyChaBtn[25] = this.btn_keyZ_mc;
this.ArrayKeyChaBtn[26] = this.btn_keyLet1_mc;
this.ArrayKeyChaBtn[27] = this.btn_keyLet2_mc;
this.ArrayKeyChaBtn[28] = this.btn_keyLet3_mc;
this.ArrayKeyChaBtn[29] = this.btn_keyLet4_mc;
this.ArrayKeyChaBtn[30] = this.btn_keyLet5_mc;
this.ArrayKeyChaBtn[31] = this.btn_keyLet6_mc;
this.ArrayKeyChaBtn[32] = this.btn_keyLet7_mc;
var text14BCFmt = new TextFormat();
text14BCFmt.bold = true;
text14BCFmt.font = "Tahoma";
text14BCFmt.size = 14;
text14BCFmt.align = "center";
var text18BLFmt = new TextFormat();
text18BLFmt.bold = true;
text18BLFmt.font = "Tahoma";
text18BLFmt.size = 18;
text18BLFmt.align = "left";
text18BLFmt.color = 16777215;
