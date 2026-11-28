function fc_btn_HfpDialKey0BtnPressHdlr()
{
   MFExt.command(_root.BID_BTHF_NUM0,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfDin_Mc.tab_dial_mc.ArrayKeyBtn[0].mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfDin_Mc.tab_dial_mc.apiPressKeyBtn(0,_global.nBtnPress);
   _root.All_HfDin_Mc.tab_dial_mc.btn_key0_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_HfpDialKey0BtnReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfDin_Mc.tab_dial_mc.ArrayKeyBtn[0].mc;
}
function fc_btn_HfpDialKey0BtnReleaseHdlr()
{
   _root.tsw_inp = null;
   _root.RlsFlg = ON;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfDin_Mc.tab_dial_mc.ArrayKeyBtn[0].mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_HfDinUpdBtn();
   fc_com_HfDinUpdSts();
}
function fc_btn_HfpDialKey1BtnPressHdlr()
{
   MFExt.command(BID_BTHF_NUM1,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfDin_Mc.tab_dial_mc.ArrayKeyBtn[1].mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfDin_Mc.tab_dial_mc.apiPressKeyBtn(1,_global.nBtnPress);
   _root.All_HfDin_Mc.tab_dial_mc.btn_key1_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_HfpDialKey1BtnReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfDin_Mc.tab_dial_mc.ArrayKeyBtn[1].mc;
}
function fc_btn_HfpDialKey1BtnReleaseHdlr()
{
   _root.tsw_inp = null;
   _root.RlsFlg = ON;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfDin_Mc.tab_dial_mc.ArrayKeyBtn[1].mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_HfDinUpdBtn();
   fc_com_HfDinUpdSts();
}
function fc_btn_HfpDialKey2BtnPressHdlr()
{
   MFExt.command(BID_BTHF_NUM2,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfDin_Mc.tab_dial_mc.ArrayKeyBtn[2].mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfDin_Mc.tab_dial_mc.apiPressKeyBtn(2,_global.nBtnPress);
   _root.All_HfDin_Mc.tab_dial_mc.btn_key2_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_HfpDialKey2BtnReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfDin_Mc.tab_dial_mc.ArrayKeyBtn[2].mc;
}
function fc_btn_HfpDialKey2BtnReleaseHdlr()
{
   _root.tsw_inp = null;
   _root.RlsFlg = ON;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfDin_Mc.tab_dial_mc.ArrayKeyBtn[2].mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_HfDinUpdBtn();
   fc_com_HfDinUpdSts();
}
function fc_btn_HfpDialKey3BtnPressHdlr()
{
   MFExt.command(BID_BTHF_NUM3,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfDin_Mc.tab_dial_mc.ArrayKeyBtn[3].mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfDin_Mc.tab_dial_mc.apiPressKeyBtn(3,_global.nBtnPress);
   _root.All_HfDin_Mc.tab_dial_mc.btn_key3_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_HfpDialKey3BtnReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfDin_Mc.tab_dial_mc.ArrayKeyBtn[3].mc;
}
function fc_btn_HfpDialKey3BtnReleaseHdlr()
{
   _root.tsw_inp = null;
   _root.RlsFlg = ON;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfDin_Mc.tab_dial_mc.ArrayKeyBtn[3].mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_HfDinUpdBtn();
   fc_com_HfDinUpdSts();
}
function fc_btn_HfpDialKey4BtnPressHdlr()
{
   MFExt.command(BID_BTHF_NUM4,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfDin_Mc.tab_dial_mc.ArrayKeyBtn[4].mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfDin_Mc.tab_dial_mc.apiPressKeyBtn(4,_global.nBtnPress);
   _root.All_HfDin_Mc.tab_dial_mc.btn_key4_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_HfpDialKey4BtnReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfDin_Mc.tab_dial_mc.ArrayKeyBtn[4].mc;
}
function fc_btn_HfpDialKey4BtnReleaseHdlr()
{
   _root.tsw_inp = null;
   _root.RlsFlg = ON;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfDin_Mc.tab_dial_mc.ArrayKeyBtn[4].mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_HfDinUpdBtn();
   fc_com_HfDinUpdSts();
}
function fc_btn_HfpDialKey5BtnPressHdlr()
{
   MFExt.command(BID_BTHF_NUM5,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfDin_Mc.tab_dial_mc.ArrayKeyBtn[5].mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfDin_Mc.tab_dial_mc.apiPressKeyBtn(5,_global.nBtnPress);
   _root.All_HfDin_Mc.tab_dial_mc.btn_key5_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_HfpDialKey5BtnReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfDin_Mc.tab_dial_mc.ArrayKeyBtn[5].mc;
}
function fc_btn_HfpDialKey5BtnReleaseHdlr()
{
   _root.tsw_inp = null;
   _root.RlsFlg = ON;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfDin_Mc.tab_dial_mc.ArrayKeyBtn[5].mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_HfDinUpdBtn();
   fc_com_HfDinUpdSts();
}
function fc_btn_HfpDialKey6BtnPressHdlr()
{
   MFExt.command(BID_BTHF_NUM6,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfDin_Mc.tab_dial_mc.ArrayKeyBtn[6].mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfDin_Mc.tab_dial_mc.apiPressKeyBtn(6,_global.nBtnPress);
   _root.All_HfDin_Mc.tab_dial_mc.btn_key6_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_HfpDialKey6BtnReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfDin_Mc.tab_dial_mc.ArrayKeyBtn[6].mc;
}
function fc_btn_HfpDialKey6BtnReleaseHdlr()
{
   _root.tsw_inp = null;
   _root.RlsFlg = ON;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfDin_Mc.tab_dial_mc.ArrayKeyBtn[6].mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_HfDinUpdBtn();
   fc_com_HfDinUpdSts();
}
function fc_btn_HfpDialKey7BtnPressHdlr()
{
   MFExt.command(BID_BTHF_NUM7,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfDin_Mc.tab_dial_mc.ArrayKeyBtn[7].mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfDin_Mc.tab_dial_mc.apiPressKeyBtn(7,_global.nBtnPress);
   _root.All_HfDin_Mc.tab_dial_mc.btn_key7_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_HfpDialKey7BtnReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfDin_Mc.tab_dial_mc.ArrayKeyBtn[7].mc;
}
function fc_btn_HfpDialKey7BtnReleaseHdlr()
{
   _root.tsw_inp = null;
   _root.RlsFlg = ON;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfDin_Mc.tab_dial_mc.ArrayKeyBtn[7].mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_HfDinUpdBtn();
   fc_com_HfDinUpdSts();
}
function fc_btn_HfpDialKey8BtnPressHdlr()
{
   MFExt.command(BID_BTHF_NUM8,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfDin_Mc.tab_dial_mc.ArrayKeyBtn[8].mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfDin_Mc.tab_dial_mc.apiPressKeyBtn(8,_global.nBtnPress);
   _root.All_HfDin_Mc.tab_dial_mc.btn_key8_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_HfpDialKey8BtnReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfDin_Mc.tab_dial_mc.ArrayKeyBtn[8].mc;
}
function fc_btn_HfpDialKey8BtnReleaseHdlr()
{
   _root.tsw_inp = null;
   _root.RlsFlg = ON;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfDin_Mc.tab_dial_mc.ArrayKeyBtn[8].mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_HfDinUpdBtn();
   fc_com_HfDinUpdSts();
}
function fc_btn_HfpDialKey9BtnPressHdlr()
{
   MFExt.command(BID_BTHF_NUM9,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfDin_Mc.tab_dial_mc.ArrayKeyBtn[9].mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfDin_Mc.tab_dial_mc.apiPressKeyBtn(9,_global.nBtnPress);
   _root.All_HfDin_Mc.tab_dial_mc.btn_key9_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_HfpDialKey9BtnReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfDin_Mc.tab_dial_mc.ArrayKeyBtn[9].mc;
}
function fc_btn_HfpDialKey9BtnReleaseHdlr()
{
   _root.tsw_inp = null;
   _root.RlsFlg = ON;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfDin_Mc.tab_dial_mc.ArrayKeyBtn[9].mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_HfDinUpdBtn();
   fc_com_HfDinUpdSts();
}
function fc_btn_HfpDialKeyStarBtnPressHdlr()
{
   MFExt.command(BID_BTHF_MAKUSTAR,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfDin_Mc.tab_dial_mc.ArrayKeyBtn[10].mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfDin_Mc.tab_dial_mc.apiPressKeyBtn(10,_global.nBtnPress);
   _root.All_HfDin_Mc.tab_dial_mc.btn_keyStar_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_HfpDialKeyStarBtnReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfDin_Mc.tab_dial_mc.ArrayKeyBtn[10].mc;
}
function fc_btn_HfpDialKeyStarBtnReleaseHdlr()
{
   _root.tsw_inp = null;
   _root.RlsFlg = ON;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfDin_Mc.tab_dial_mc.ArrayKeyBtn[10].mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_HfDinUpdBtn();
   fc_com_HfDinUpdSts();
}
function fc_btn_HfpDialKeyPndBtnPressHdlr()
{
   MFExt.command(BID_BTHF_MAKUOTHER,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfDin_Mc.tab_dial_mc.ArrayKeyBtn[11].mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfDin_Mc.tab_dial_mc.apiPressKeyBtn(11,_global.nBtnPress);
   _root.All_HfDin_Mc.tab_dial_mc.btn_keyPnd_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_HfpDialKeyPndBtnReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfDin_Mc.tab_dial_mc.ArrayKeyBtn[11].mc;
}
function fc_btn_HfpDialKeyPndBtnReleaseHdlr()
{
   _root.tsw_inp = null;
   _root.RlsFlg = ON;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfDin_Mc.tab_dial_mc.ArrayKeyBtn[11].mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_HfDinUpdBtn();
   fc_com_HfDinUpdSts();
}
function fc_btn_HfpDialClearBtnPressHdlr()
{
   MFExt.command(BID_BTHF_CLEAR,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfDin_Mc.btn_clear_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfDin_Mc.fc_mcp_HfpDialClearChgCol(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_HfpDialClearBtnReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfDin_Mc.btn_clear_mc;
}
function fc_btn_HfpDialClearBtnReleaseHdlr()
{
   _root.tsw_inp = null;
   _root.RlsFlg = ON;
   if(_root.All_HfDin_Mc.btn_clear_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.All_HfDin_Mc.btn_clear_mc == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfDinUpdBtn();
   fc_com_HfDinUpdSts();
}
function fc_btn_HfpDialContactBtnPressHdlr()
{
   MFExt.command(BID_BTHF_SELECT,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfDin_Mc.btn_contact_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfDin_Mc.fc_mcp_HfpDialContactChgCol(_global.nBtnPress);
   _root.All_HfDin_Mc.btn_contact_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_HfpDialContactBtnReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfDin_Mc.btn_contact_mc;
}
function fc_btn_HfpDialContactBtnReleaseHdlr()
{
   _root.tsw_inp = null;
   _root.RlsFlg = ON;
   if(_root.All_HfDin_Mc.btn_contact_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfDinUpdBtn();
   fc_com_HfDinUpdSts();
}
function fc_btn_HfpDialMessageBtnPressHdlr()
{
   MFExt.command(BID_BTHF_MSG,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfDin_Mc.btn_message_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfDin_Mc.fc_mcp_HfpDialMessagetChgCol(_global.nBtnPress);
   _root.All_HfDin_Mc.btn_message_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_HfpDialMessageBtnReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfDin_Mc.btn_message_mc;
}
function fc_btn_HfpDialMessageBtnReleaseHdlr()
{
   _root.tsw_inp = null;
   _root.RlsFlg = ON;
   if(_root.All_HfDin_Mc.btn_message_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfDinUpdBtn();
   fc_com_HfDinUpdSts();
}
function fc_btn_HfpDialSetBtnPressHdlr()
{
   MFExt.command(BID_BTHF_PREFERENCE,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfDin_Mc.btn_setting_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfDin_Mc.fc_mcp_HfpDialSetChgCol(_global.nBtnPress);
   _root.All_HfDin_Mc.btn_setting_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_HfpDialSetBtnReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfDin_Mc.btn_setting_mc;
}
function fc_btn_HfpDialSetBtnReleaseHdlr()
{
   _root.tsw_inp = null;
   _root.RlsFlg = ON;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfDin_Mc.btn_setting_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_HfDinUpdBtn();
   fc_com_HfDinUpdSts();
}
function fc_btn_HfpMulOnHookBtnPressHdlr()
{
   MFExt.command(BID_BTHF_ONHOOK,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Av_Mult_Mc.btn_onHook_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Av_Mult_Mc.fc_mcp_HfpOnHookChgCol(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_HfpMulOnHookBtnReleaseHdlr",null);
   _root.tsw_inp = _root.Av_Mult_Mc.btn_onHook_mc;
}
function fc_btn_HfpMulOnHookBtnReleaseHdlr()
{
   _root.tsw_inp = null;
   _root.RlsFlg = ON;
   if(_root.Av_Mult_Mc.btn_onHook_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfDinUpdBtn();
   fc_com_HfDinUpdSts();
}
function fc_btn_HfpMulMicLevBtnPressHdlr()
{
   MFExt.command(BID_BTHF_MICLVL,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Av_Mult_Mc.btn_micLevel_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Av_Mult_Mc.fc_mcp_HfpMicLevBtnChgCol(_global.nBtnPress);
   _root.Av_Mult_Mc.btn_micLevel_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_HfpMulMicLevBtnReleaseHdlr",null);
   _root.tsw_inp = _root.Av_Mult_Mc.btn_micLevel_mc;
}
function fc_btn_HfpMulMicLevBtnReleaseHdlr()
{
   _root.tsw_inp = null;
   _root.RlsFlg = ON;
   if(_root.Av_Mult_Mc.btn_micLevel_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfDinUpdBtn();
   fc_com_HfDinUpdSts();
}
function fc_btn_HfpHookBtnPressHdlr()
{
   MFExt.command(BID_BTHF_OFFHOOK,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Av_Mult_Mc.btn_offHook_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Av_Mult_Mc.fc_mcp_HfpOffHookChgCol(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_HfpHookBtnReleaseHdlr",null);
   _root.tsw_inp = _root.Av_Mult_Mc.btn_offHook_mc;
}
function fc_btn_HfpHookBtnReleaseHdlr()
{
   _root.tsw_inp = null;
   _root.RlsFlg = ON;
   if(_root.Av_Mult_Mc.btn_offHook_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfDinUpdBtn();
   fc_com_HfDinUpdSts();
}
