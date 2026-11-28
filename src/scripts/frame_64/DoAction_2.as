function fc_btn_HfpSetBckPressHdlr()
{
   MFExt.command(BID_BTHFSET_BACK,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfPas_Mc.btn_back_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfPas_Mc.fc_mcp_HfpSetComBckChgCol(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_HfpSetBckReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfPas_Mc.btn_back_mc;
}
function fc_btn_HfpSetBckReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfPas_Mc.btn_back_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfPasUpdBtn();
   fc_com_HfPasUpdSts();
}
function fc_btn_HfpInpKey0PressHdlr()
{
   MFExt.command(BID_BTHFSET_NUM0,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfPas_Mc.btn_key0_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfPas_Mc.fc_mcp_HfpInpKeyChgCol(0,_global.nBtnPress);
   _root.All_HfPas_Mc.btn_key0_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_HfpInpKey0ReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfPas_Mc.btn_key0_mc;
}
function fc_btn_HfpInpKey0ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfPas_Mc.btn_key0_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfPasUpdBtn();
   fc_com_HfPasUpdSts();
}
function fc_btn_HfpInpKey1PressHdlr()
{
   MFExt.command(BID_BTHFSET_NUM1,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfPas_Mc.ArrayNumKeyBtn[1].mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfPas_Mc.fc_mcp_HfpInpKeyChgCol(1,_global.nBtnPress);
   _root.All_HfPas_Mc.ArrayNumKeyBtn[1].mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_HfpInpKey1ReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfPas_Mc.ArrayNumKeyBtn[1].mc;
}
function fc_btn_HfpInpKey1ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfPas_Mc.ArrayNumKeyBtn[1].mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfPasUpdBtn();
   fc_com_HfPasUpdSts();
}
function fc_btn_HfpInpKey2PressHdlr()
{
   MFExt.command(BID_BTHFSET_NUM2,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfPas_Mc.ArrayNumKeyBtn[2].mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfPas_Mc.fc_mcp_HfpInpKeyChgCol(2,_global.nBtnPress);
   _root.All_HfPas_Mc.ArrayNumKeyBtn[2].mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_HfpInpKey2ReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfPas_Mc.ArrayNumKeyBtn[2].mc;
}
function fc_btn_HfpInpKey2ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfPas_Mc.ArrayNumKeyBtn[2].mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfPasUpdBtn();
   fc_com_HfPasUpdSts();
}
function fc_btn_HfpInpKey3PressHdlr()
{
   MFExt.command(BID_BTHFSET_NUM3,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfPas_Mc.ArrayNumKeyBtn[3].mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfPas_Mc.fc_mcp_HfpInpKeyChgCol(3,_global.nBtnPress);
   _root.All_HfPas_Mc.ArrayNumKeyBtn[3].mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_HfpInpKey3ReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfPas_Mc.ArrayNumKeyBtn[3].mc;
}
function fc_btn_HfpInpKey3ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfPas_Mc.ArrayNumKeyBtn[3].mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfPasUpdBtn();
   fc_com_HfPasUpdSts();
}
function fc_btn_HfpInpKey4PressHdlr()
{
   MFExt.command(BID_BTHFSET_NUM4,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfPas_Mc.ArrayNumKeyBtn[4].mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfPas_Mc.fc_mcp_HfpInpKeyChgCol(4,_global.nBtnPress);
   _root.All_HfPas_Mc.ArrayNumKeyBtn[4].mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_HfpInpKey4ReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfPas_Mc.ArrayNumKeyBtn[4].mc;
}
function fc_btn_HfpInpKey4ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfPas_Mc.ArrayNumKeyBtn[4].mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfPasUpdBtn();
   fc_com_HfPasUpdSts();
}
function fc_btn_HfpInpKey5PressHdlr()
{
   MFExt.command(BID_BTHFSET_NUM5,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfPas_Mc.ArrayNumKeyBtn[5].mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfPas_Mc.fc_mcp_HfpInpKeyChgCol(5,_global.nBtnPress);
   _root.All_HfPas_Mc.ArrayNumKeyBtn[5].mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_HfpInpKey5ReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfPas_Mc.ArrayNumKeyBtn[5].mc;
}
function fc_btn_HfpInpKey5ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfPas_Mc.ArrayNumKeyBtn[5].mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfPasUpdBtn();
   fc_com_HfPasUpdSts();
}
function fc_btn_HfpInpKey6PressHdlr()
{
   MFExt.command(BID_BTHFSET_NUM6,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfPas_Mc.ArrayNumKeyBtn[6].mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfPas_Mc.fc_mcp_HfpInpKeyChgCol(6,_global.nBtnPress);
   _root.All_HfPas_Mc.ArrayNumKeyBtn[6].mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_HfpInpKey6ReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfPas_Mc.ArrayNumKeyBtn[6].mc;
}
function fc_btn_HfpInpKey6ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfPas_Mc.ArrayNumKeyBtn[6].mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfPasUpdBtn();
   fc_com_HfPasUpdSts();
}
function fc_btn_HfpInpKey7PressHdlr()
{
   MFExt.command(BID_BTHFSET_NUM7,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfPas_Mc.ArrayNumKeyBtn[7].mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfPas_Mc.fc_mcp_HfpInpKeyChgCol(7,_global.nBtnPress);
   _root.All_HfPas_Mc.ArrayNumKeyBtn[7].mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_HfpInpKey7ReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfPas_Mc.ArrayNumKeyBtn[7].mc;
}
function fc_btn_HfpInpKey7ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfPas_Mc.ArrayNumKeyBtn[7].mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfPasUpdBtn();
   fc_com_HfPasUpdSts();
}
function fc_btn_HfpInpKey8PressHdlr()
{
   MFExt.command(BID_BTHFSET_NUM8,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfPas_Mc.ArrayNumKeyBtn[8].mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfPas_Mc.fc_mcp_HfpInpKeyChgCol(8,_global.nBtnPress);
   _root.All_HfPas_Mc.ArrayNumKeyBtn[8].mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_HfpInpKey8ReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfPas_Mc.ArrayNumKeyBtn[8].mc;
}
function fc_btn_HfpInpKey8ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfPas_Mc.ArrayNumKeyBtn[8].mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfPasUpdBtn();
   fc_com_HfPasUpdSts();
}
function fc_btn_HfpInpKey9PressHdlr()
{
   MFExt.command(BID_BTHFSET_NUM9,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfPas_Mc.ArrayNumKeyBtn[9].mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfPas_Mc.fc_mcp_HfpInpKeyChgCol(9,_global.nBtnPress);
   _root.All_HfPas_Mc.ArrayNumKeyBtn[9].mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_HfpInpKey9ReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfPas_Mc.ArrayNumKeyBtn[9].mc;
}
function fc_btn_HfpInpKey9ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfPas_Mc.ArrayNumKeyBtn[9].mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfPasUpdBtn();
   fc_com_HfPasUpdSts();
}
function fc_btn_HfpInpKeyDonePressHdlr()
{
   MFExt.command(BID_BTHFSET_DONE,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfPas_Mc.btn_done_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfPas_Mc.fc_mcp_HfpInpKeyDoneChgCol(_global.nBtnPress);
   _root.All_HfPas_Mc.btn_done_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_HfpInpKeyDoneReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfPas_Mc.btn_done_mc;
}
function fc_btn_HfpInpKeyDoneReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfPas_Mc.btn_done_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfPasUpdBtn();
   fc_com_HfPasUpdSts();
}
function fc_btn_HfpInpKeyAmendPressHdlr()
{
   MFExt.command(BID_BTHFSET_BS,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfPas_Mc.btn_amend_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfPas_Mc.fc_mcp_HfpInpKeyAmendChgCol(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_HfpInpKeyAmendReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfPas_Mc.btn_amend_mc;
}
function fc_btn_HfpInpKeyAmendReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfPas_Mc.btn_amend_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfPasUpdBtn();
   fc_com_HfPasUpdSts();
}
