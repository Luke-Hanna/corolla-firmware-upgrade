function fc_btn_HfpTransferBtnPressHdlr()
{
   MFExt.command(_root.BID_BTHF_TRANSFER,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfTel_Mc.btn_transfer_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfTel_Mc.fc_mcp_HfpTranserBtnChgCol(_global.nBtnPress);
   _root.All_HfTel_Mc.btn_transfer_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_HfpTransferBtnReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfTel_Mc.btn_transfer_mc;
}
function fc_btn_HfpTransferBtnReleaseHdlr()
{
   _root.tsw_inp = null;
   _root.RlsFlg = ON;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfTel_Mc.btn_transfer_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_HfTelUpdBtn();
   fc_com_HfTelUpdSts();
}
function fc_btn_HfpDialToneBtnPressHdlr()
{
   MFExt.command(_root.BID_BTHF_DIALTONE,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfTel_Mc.btn_dialTone_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfTel_Mc.fc_mcp_HfpDialToneBtnChgCol(_global.nBtnPress);
   _root.All_HfTel_Mc.btn_dialTone_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_HfpTransferBtnReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfTel_Mc.btn_dialTone_mc;
}
function fc_btn_HfpDialToneBtnReleaseHdlr()
{
   _root.tsw_inp = null;
   _root.RlsFlg = ON;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfTel_Mc.btn_transfer_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_HfTelUpdBtn();
   fc_com_HfTelUpdSts();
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
   _root.tsw_inp = null;
   if(_root.Av_Mult_Mc.btn_onHook_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfTelUpdBtn();
   fc_com_HfTelUpdSts();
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
   _root.tsw_inp = null;
   if(_root.Av_Mult_Mc.btn_micLevel_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfTelUpdBtn();
   fc_com_HfTelUpdSts();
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
   _root.tsw_inp = null;
   if(_root.Av_Mult_Mc.btn_offHook_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfTelUpdBtn();
   fc_com_HfTelUpdSts();
}
function fc_btn_HfpMicLevUpPressHdlr()
{
   MFExt.command(BID_BTHF_SPKVOLUP);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfTel_Mc.btn_VolPlus_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfTel_Mc.btn_VolPlus_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_HfpMicLevUpReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfTel_Mc.btn_VolPlus_mc;
}
function fc_btn_HfpMicLevUpReleaseHdlr()
{
   _root.tsw_inp = null;
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfTel_Mc.btn_VolPlus_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_HfTelUpdBtn();
   fc_com_HfTelUpdSts();
}
function fc_btn_HfpMicLevDnPressHdlr()
{
   MFExt.command(BID_BTHF_SPKVOLDOWN);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfTel_Mc.btn_VolMin_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfTel_Mc.btn_VolMin_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_HfpMicLevDnReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfTel_Mc.btn_VolMin_mc;
}
function fc_btn_HfpMicLevDnReleaseHdlr()
{
   _root.tsw_inp = null;
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfTel_Mc.btn_VolMin_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_HfTelUpdBtn();
   fc_com_HfTelUpdSts();
}
function fc_btn_HfpDialSendBtnPressHdlr()
{
   MFExt.command(BID_BTHF_SEND,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfTel_Mc.btn_send_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfTel_Mc.fc_mcp_HfpDialSendBtnChgCol(_global.nBtnPress);
   _root.All_HfTel_Mc.btn_send_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_HfpSpdDialSendBtnReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfTel_Mc.btn_send_mc;
}
function fc_btn_HfpSpdDialSendBtnReleaseHdlr()
{
   _root.tsw_inp = null;
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfTel_Mc.btn_send_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_HfTelUpdBtn();
   fc_com_HfTelUpdSts();
}
function fc_btn_HfpDialExitBtnPressHdlr()
{
   MFExt.command(BID_BTHF_EXIT,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfTel_Mc.btn_exit_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfTel_Mc.fc_mcp_HfpDialExitBtnChgCol(_global.nBtnPress);
   _root.All_HfTel_Mc.btn_exit_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_HfpSpdDialExitBtnReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfTel_Mc.btn_exit_mc;
}
function fc_btn_HfpSpdDialExitBtnReleaseHdlr()
{
   _root.tsw_inp = null;
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfTel_Mc.btn_exit_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_HfTelUpdBtn();
   fc_com_HfTelUpdSts();
}
function fc_btn_HfpDialKey0BtnPressHdlr()
{
   MFExt.command(_root.BID_BTHF_NUM0,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfTel_Mc.tab_dial_mc.ArrayKeyBtn[0].mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfTel_Mc.tab_dial_mc.apiPressKeyBtn(0,_global.nBtnPress);
   _root.All_HfTel_Mc.tab_dial_mc.ArrayKeyBtn[0].mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_HfpDialKey0BtnReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfTel_Mc.tab_dial_mc.ArrayKeyBtn[0].mc;
}
function fc_btn_HfpDialKey0BtnReleaseHdlr()
{
   _root.tsw_inp = null;
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfTel_Mc.tab_dial_mc.ArrayKeyBtn[0].mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_HfTelUpdBtn();
   fc_com_HfTelUpdSts();
}
function fc_btn_HfpDialKey1BtnPressHdlr()
{
   MFExt.command(BID_BTHF_NUM1,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfTel_Mc.tab_dial_mc.ArrayKeyBtn[1].mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfTel_Mc.tab_dial_mc.apiPressKeyBtn(1,_global.nBtnPress);
   _root.All_HfTel_Mc.tab_dial_mc.ArrayKeyBtn[1].mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_HfpDialKey1BtnReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfTel_Mc.tab_dial_mc.ArrayKeyBtn[1].mc;
}
function fc_btn_HfpDialKey1BtnReleaseHdlr()
{
   _root.tsw_inp = null;
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfTel_Mc.tab_dial_mc.ArrayKeyBtn[1].mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_HfTelUpdBtn();
   fc_com_HfTelUpdSts();
}
function fc_btn_HfpDialKey2BtnPressHdlr()
{
   MFExt.command(BID_BTHF_NUM2,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfTel_Mc.tab_dial_mc.ArrayKeyBtn[2].mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfTel_Mc.tab_dial_mc.apiPressKeyBtn(2,_global.nBtnPress);
   _root.All_HfTel_Mc.tab_dial_mc.ArrayKeyBtn[2].mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_HfpDialKey2BtnReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfTel_Mc.tab_dial_mc.ArrayKeyBtn[2].mc;
}
function fc_btn_HfpDialKey2BtnReleaseHdlr()
{
   _root.tsw_inp = null;
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfTel_Mc.tab_dial_mc.ArrayKeyBtn[2].mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_HfTelUpdBtn();
   fc_com_HfTelUpdSts();
}
function fc_btn_HfpDialKey3BtnPressHdlr()
{
   MFExt.command(BID_BTHF_NUM3,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfTel_Mc.tab_dial_mc.ArrayKeyBtn[3].mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfTel_Mc.tab_dial_mc.apiPressKeyBtn(3,_global.nBtnPress);
   _root.All_HfTel_Mc.tab_dial_mc.ArrayKeyBtn[3].mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_HfpDialKey3BtnReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfTel_Mc.tab_dial_mc.ArrayKeyBtn[3].mc;
}
function fc_btn_HfpDialKey3BtnReleaseHdlr()
{
   _root.tsw_inp = null;
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfTel_Mc.tab_dial_mc.ArrayKeyBtn[3].mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_HfTelUpdBtn();
   fc_com_HfTelUpdSts();
}
function fc_btn_HfpDialKey4BtnPressHdlr()
{
   MFExt.command(BID_BTHF_NUM4,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfTel_Mc.tab_dial_mc.ArrayKeyBtn[4].mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfTel_Mc.tab_dial_mc.apiPressKeyBtn(4,_global.nBtnPress);
   _root.All_HfTel_Mc.tab_dial_mc.ArrayKeyBtn[4].mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_HfpDialKey4BtnReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfTel_Mc.tab_dial_mc.ArrayKeyBtn[4].mc;
}
function fc_btn_HfpDialKey4BtnReleaseHdlr()
{
   _root.tsw_inp = null;
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfTel_Mc.tab_dial_mc.ArrayKeyBtn[4].mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_HfTelUpdBtn();
   fc_com_HfTelUpdSts();
}
function fc_btn_HfpDialKey5BtnPressHdlr()
{
   MFExt.command(BID_BTHF_NUM5,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfTel_Mc.tab_dial_mc.ArrayKeyBtn[5].mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfTel_Mc.tab_dial_mc.apiPressKeyBtn(5,_global.nBtnPress);
   _root.All_HfTel_Mc.tab_dial_mc.ArrayKeyBtn[5].mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_HfpDialKey5BtnReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfTel_Mc.tab_dial_mc.ArrayKeyBtn[5].mc;
}
function fc_btn_HfpDialKey5BtnReleaseHdlr()
{
   _root.tsw_inp = null;
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfTel_Mc.tab_dial_mc.ArrayKeyBtn[5].mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_HfTelUpdBtn();
   fc_com_HfTelUpdSts();
}
function fc_btn_HfpDialKey6BtnPressHdlr()
{
   MFExt.command(BID_BTHF_NUM6,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfTel_Mc.tab_dial_mc.ArrayKeyBtn[6].mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfTel_Mc.tab_dial_mc.apiPressKeyBtn(6,_global.nBtnPress);
   _root.All_HfTel_Mc.tab_dial_mc.ArrayKeyBtn[6].mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_HfpDialKey6BtnReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfTel_Mc.tab_dial_mc.ArrayKeyBtn[6].mc;
}
function fc_btn_HfpDialKey6BtnReleaseHdlr()
{
   _root.tsw_inp = null;
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfTel_Mc.tab_dial_mc.ArrayKeyBtn[6].mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_HfTelUpdBtn();
   fc_com_HfTelUpdSts();
}
function fc_btn_HfpDialKey7BtnPressHdlr()
{
   MFExt.command(BID_BTHF_NUM7,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfTel_Mc.tab_dial_mc.ArrayKeyBtn[7].mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfTel_Mc.tab_dial_mc.apiPressKeyBtn(7,_global.nBtnPress);
   _root.All_HfTel_Mc.tab_dial_mc.ArrayKeyBtn[7].mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_HfpDialKey7BtnReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfTel_Mc.tab_dial_mc.ArrayKeyBtn[7].mc;
}
function fc_btn_HfpDialKey7BtnReleaseHdlr()
{
   _root.tsw_inp = null;
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfTel_Mc.tab_dial_mc.ArrayKeyBtn[7].mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_HfTelUpdBtn();
   fc_com_HfTelUpdSts();
}
function fc_btn_HfpDialKey8BtnPressHdlr()
{
   MFExt.command(BID_BTHF_NUM8,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfTel_Mc.tab_dial_mc.ArrayKeyBtn[8].mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfTel_Mc.tab_dial_mc.apiPressKeyBtn(8,_global.nBtnPress);
   _root.All_HfTel_Mc.tab_dial_mc.ArrayKeyBtn[8].mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_HfpDialKey8BtnReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfTel_Mc.tab_dial_mc.ArrayKeyBtn[8].mc;
}
function fc_btn_HfpDialKey8BtnReleaseHdlr()
{
   _root.tsw_inp = null;
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfTel_Mc.tab_dial_mc.ArrayKeyBtn[8].mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_HfTelUpdBtn();
   fc_com_HfTelUpdSts();
}
function fc_btn_HfpDialKey9BtnPressHdlr()
{
   MFExt.command(BID_BTHF_NUM9,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfTel_Mc.tab_dial_mc.ArrayKeyBtn[9].mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfTel_Mc.tab_dial_mc.apiPressKeyBtn(9,_global.nBtnPress);
   _root.All_HfTel_Mc.tab_dial_mc.ArrayKeyBtn[9].mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_HfpDialKey9BtnReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfTel_Mc.tab_dial_mc.ArrayKeyBtn[9].mc;
}
function fc_btn_HfpDialKey9BtnReleaseHdlr()
{
   _root.tsw_inp = null;
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfTel_Mc.tab_dial_mc.ArrayKeyBtn[9].mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_HfTelUpdBtn();
   fc_com_HfTelUpdSts();
}
function fc_btn_HfpDialKeyStarBtnPressHdlr()
{
   MFExt.command(BID_BTHF_MAKUSTAR,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfTel_Mc.tab_dial_mc.ArrayKeyBtn[10].mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfTel_Mc.tab_dial_mc.apiPressKeyBtn(10,_global.nBtnPress);
   _root.All_HfTel_Mc.tab_dial_mc.ArrayKeyBtn[10].mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_HfpDialKeyStarBtnReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfTel_Mc.tab_dial_mc.ArrayKeyBtn[10].mc;
}
function fc_btn_HfpDialKeyStarBtnReleaseHdlr()
{
   _root.tsw_inp = null;
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfTel_Mc.tab_dial_mc.ArrayKeyBtn[10].mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_HfTelUpdBtn();
   fc_com_HfTelUpdSts();
}
function fc_btn_HfpDialKeyPndBtnPressHdlr()
{
   MFExt.command(BID_BTHF_MAKUOTHER,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfTel_Mc.tab_dial_mc.ArrayKeyBtn[11].mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfTel_Mc.tab_dial_mc.apiPressKeyBtn(11,_global.nBtnPress);
   _root.All_HfTel_Mc.tab_dial_mc.ArrayKeyBtn[11].mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_HfpDialKeyPndBtnReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfTel_Mc.tab_dial_mc.ArrayKeyBtn[11].mc;
}
function fc_btn_HfpDialKeyPndBtnReleaseHdlr()
{
   _root.tsw_inp = null;
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfTel_Mc.tab_dial_mc.ArrayKeyBtn[11].mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_HfTelUpdBtn();
   fc_com_HfTelUpdSts();
}
function fc_btn_HfpSpdDialBackBtnPressHdlr()
{
   MFExt.command(_root.BID_BTHF_BACK,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfTel_Mc.btn_back_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfTel_Mc.btn_back_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_HfpSpdDialBackBtnReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfTel_Mc.btn_back_mc;
}
function fc_btn_HfpSpdDialBackBtnReleaseHdlr()
{
   _root.tsw_inp = null;
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfTel_Mc.btn_back_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_HfTelUpdBtn();
   fc_com_HfTelUpdSts();
}
