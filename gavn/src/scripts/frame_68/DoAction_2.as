function fc_btn_HfpSetBckPressHdlr()
{
   MFExt.command(BID_BTHFSET_BACK,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_Hfr_Mc.btn_back_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_Hfr_Mc.btn_back_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_HfpSetBckReleaseHdlr",null);
   _root.tsw_inp = _root.All_Hfr_Mc.btn_back_mc;
}
function fc_btn_HfpSetBckReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_Hfr_Mc.btn_back_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfrUpdBtn();
   fc_com_HfrUpdSts();
}
function fc_btn_HfpHandsFreeOnPressHdlr()
{
   MFExt.command(BID_BTHFSET_HANDSFREEON,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_Hfr_Mc.btn_headsFreeOn_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_Hfr_Mc.fc_mcp_HfpSetHandsFreeOnChgCol(_global.nBtnPress);
   _root.All_Hfr_Mc.btn_headsFreeOn_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_HfpHandsFreeOnReleaseHdlr",null);
   _root.tsw_inp = _root.All_Hfr_Mc.btn_headsFreeOn_mc;
}
function fc_btn_HfpHandsFreeOnReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_Hfr_Mc.btn_headsFreeOn_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfrUpdBtn();
   fc_com_HfrUpdSts();
}
function fc_btn_HfpHandsFreeOffPressHdlr()
{
   MFExt.command(BID_BTHFSET_HANDSFREEOFF,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_Hfr_Mc.btn_headsFreeOff_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_Hfr_Mc.fc_mcp_HfpSetHandsFreeOffChgCol(_global.nBtnPress);
   _root.All_Hfr_Mc.btn_headsFreeOff_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_HfpHandsFreeOffReleaseHdlr",null);
   _root.tsw_inp = _root.All_Hfr_Mc.btn_headsFreeOff_mc;
}
function fc_btn_HfpHandsFreeOffReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_Hfr_Mc.btn_headsFreeOff_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfrUpdBtn();
   fc_com_HfrUpdSts();
}
function fc_btn_HfpAuAnsOnPressHdlr()
{
   MFExt.command(BID_BTHFSET_AUTOANSON,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_Hfr_Mc.btn_AuAnsOn_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_Hfr_Mc.fc_mcp_HfpSetAuAnsOnChgCol(_global.nBtnPress);
   _root.All_Hfr_Mc.btn_AuAnsOn_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_HfpAuAnsOnReleaseHdlr",null);
   _root.tsw_inp = _root.All_Hfr_Mc.btn_AuAnsOn_mc;
}
function fc_btn_HfpAuAnsOnReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_Hfr_Mc.btn_AuAnsOn_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfrUpdBtn();
   fc_com_HfrUpdSts();
}
function fc_btn_HfpAuAnsOffPressHdlr()
{
   MFExt.command(BID_BTHFSET_AUTOANSOFF,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_Hfr_Mc.btn_AuAnsOff_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_Hfr_Mc.fc_mcp_HfpSetAuAnsOffChgCol(_global.nBtnPress);
   _root.All_Hfr_Mc.btn_AuAnsOff_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_HfpAuAnsOffReleaseHdlr",null);
   _root.tsw_inp = _root.All_Hfr_Mc.btn_AuAnsOff_mc;
}
function fc_btn_HfpAuAnsOffReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_Hfr_Mc.btn_AuAnsOff_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfrUpdBtn();
   fc_com_HfrUpdSts();
}
function fc_btn_HfpAuConOnPressHdlr()
{
   MFExt.command(BID_BTHFSET_AUTOCONON,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_Hfr_Mc.btn_AuConOn_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_Hfr_Mc.fc_mcp_HfpSetAuConOnChgCol(_global.nBtnPress);
   _root.All_Hfr_Mc.btn_AuConOn_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_HfpAuConOnReleaseHdlr",null);
   _root.tsw_inp = _root.All_Hfr_Mc.btn_AuConOn_mc;
}
function fc_btn_HfpAuConOnReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_Hfr_Mc.btn_AuConOn_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfrUpdBtn();
   fc_com_HfrUpdSts();
}
function fc_btn_HfpAuConOffPressHdlr()
{
   MFExt.command(BID_BTHFSET_AUTOCONOFF,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_Hfr_Mc.btn_AuConOff_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_Hfr_Mc.fc_mcp_HfpSetAuConOffChgCol(_global.nBtnPress);
   _root.All_Hfr_Mc.btn_AuConOff_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_HfpAuConOffReleaseHdlr",null);
   _root.tsw_inp = _root.All_Hfr_Mc.btn_AuConOff_mc;
}
function fc_btn_HfpAuConOffReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_Hfr_Mc.btn_AuConOff_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfrUpdBtn();
   fc_com_HfrUpdSts();
}
function fc_btn_HfpBtOffPressHdlr()
{
   MFExt.command(BID_BTHFSET_BTOFF,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_Hfr_Mc.btn_blueTooOff_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_Hfr_Mc.fc_mcp_HfpSetBtOffChgCol(_global.nBtnPress);
   _root.All_Hfr_Mc.btn_blueTooOff_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_HfpBtOffReleaseHdlr",null);
   _root.tsw_inp = _root.All_Hfr_Mc.btn_blueTooOff_mc;
}
function fc_btn_HfpBtOffReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_Hfr_Mc.btn_blueTooOff_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfrUpdBtn();
   fc_com_HfrUpdSts();
}
function fc_btn_HfpBtOnPressHdlr()
{
   MFExt.command(BID_BTHFSET_BTON,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_Hfr_Mc.btn_blueTooOn_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_Hfr_Mc.fc_mcp_HfpSetBtOnChgCol(_global.nBtnPress);
   _root.All_Hfr_Mc.btn_blueTooOn_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_HfpBtOnReleaseHdlr",null);
   _root.tsw_inp = _root.All_Hfr_Mc.btn_blueTooOn_mc;
}
function fc_btn_HfpBtOnReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_Hfr_Mc.btn_blueTooOn_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfrUpdBtn();
   fc_com_HfrUpdSts();
}
function fc_btn_HfpConnectPressHdlr()
{
   MFExt.command(BID_BTHFSET_CONNECTION,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_Hfr_Mc.btn_connection_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_Hfr_Mc.fc_mcp_HfpSetConnectChgCol(_global.nBtnPress);
   _root.All_Hfr_Mc.btn_connection_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_HfpConnectReleaseHdlr",null);
   _root.tsw_inp = _root.All_Hfr_Mc.btn_connection_mc;
}
function fc_btn_HfpConnectReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_Hfr_Mc.btn_connection_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfrUpdBtn();
   fc_com_HfrUpdSts();
}
function fc_btn_HfpVolSetPressHdlr()
{
   MFExt.command(BID_BTHFSET_VOLSET,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_Hfr_Mc.btn_volume_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_Hfr_Mc.fc_mcp_HfpSetVolSetChgCol(_global.nBtnPress);
   _root.All_Hfr_Mc.btn_volume_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_HfpVolSetReleaseHdlr",null);
   _root.tsw_inp = _root.All_Hfr_Mc.btn_volume_mc;
}
function fc_btn_HfpVolSetReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_Hfr_Mc.btn_volume_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfrUpdBtn();
   fc_com_HfrUpdSts();
}
function fc_btn_HfpDefaultPressHdlr()
{
   MFExt.command(BID_BTHFSET_DEFAULT,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_Hfr_Mc.btn_default_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_Hfr_Mc.btn_default_mc.gotoAndStop(_global.nBtnPress);
   _root.All_Hfr_Mc.btn_default_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_HfpDefaultReleaseHdlr",null);
   _root.tsw_inp = _root.All_Hfr_Mc.btn_default_mc;
}
function fc_btn_HfpDefaultReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_Hfr_Mc.btn_default_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfrUpdBtn();
   fc_com_HfrUpdSts();
}
function fc_btn_HfpAtPkOnPressHdlr()
{
   MFExt.command(BID_BTHFSET_AUTOPBTRANSON,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_Hfr_Mc.btn_AtPkOn_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_Hfr_Mc.btn_AtPkOn_mc.gotoAndStop(_global.nBtnPress);
   _root.All_Hfr_Mc.btn_AtPkOn_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_HfpAtPkOnReleaseHdlr",null);
   _root.tsw_inp = _root.All_Hfr_Mc.btn_AtPkOn_mc;
}
function fc_btn_HfpAtPkOnReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_Hfr_Mc.btn_AtPkOn_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfrUpdBtn();
   fc_com_HfrUpdSts();
}
function fc_btn_HfpAtPkOffPressHdlr()
{
   MFExt.command(BID_BTHFSET_AUTOPBTRANSOFF,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_Hfr_Mc.btn_AtPkOff_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_Hfr_Mc.btn_AtPkOff_mc.gotoAndStop(_global.nBtnPress);
   _root.All_Hfr_Mc.btn_AtPkOff_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_HfpAtPkOffReleaseHdlr",null);
   _root.tsw_inp = _root.All_Hfr_Mc.btn_AtPkOff_mc;
}
function fc_btn_HfpAtPkOffReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_Hfr_Mc.btn_AtPkOff_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfrUpdBtn();
   fc_com_HfrUpdSts();
}
function fc_btn_HfpSetPagUpPressHdlr()
{
   MFExt.command(BID_BTHFSET_LSTUP,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_Hfr_Mc.btn_pagUp_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_Hfr_Mc.btn_pagUp_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_HfpSetPagUpReleaseHdlr",null);
   _root.tsw_inp = _root.All_Hfr_Mc.btn_pagUp_mc;
}
function fc_btn_HfpSetPagUpReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_Hfr_Mc.btn_pagUp_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfrUpdBtn();
   fc_com_HfrUpdSts();
}
function fc_btn_HfpSetPagDnPressHdlr()
{
   MFExt.command(BID_BTHFSET_LSTDN,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_Hfr_Mc.btn_pagDn_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_Hfr_Mc.btn_pagDn_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_HfpSetPagDnReleaseHdlr",null);
   _root.tsw_inp = _root.All_Hfr_Mc.btn_pagDn_mc;
}
function fc_btn_HfpSetPagDnReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_Hfr_Mc.btn_pagDn_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfrUpdBtn();
   fc_com_HfrUpdSts();
}
function fc_btn_HfpSrcBarPressHdlr()
{
   MFExt.command(BID_BTHFSET_LSTSCR);
}
