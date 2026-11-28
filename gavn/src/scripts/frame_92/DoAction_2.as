function fc_btn_HfMedNumKey0PressHdlr()
{
   MFExt.command(BID_MAILREAD_NUMKEY0,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfMed_Mc.ArrayKeyNumBtn[0].tdn == ON)
   {
      return undefined;
   }
   _root.All_HfMed_Mc.fc_mcp_HfMedKeyNumChgCol(0,_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_HfMedNumKey0ReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfMed_Mc.ArrayKeyNumBtn[0];
}
function fc_btn_HfMedNumKey0ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfMed_Mc.ArrayKeyNumBtn[0].tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfMedUpdBtn();
   fc_com_HfMedUpdSts();
}
function fc_btn_HfMedNumKey1PressHdlr()
{
   MFExt.command(BID_MAILREAD_NUMKEY1,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfMed_Mc.ArrayKeyNumBtn[1].tdn == ON)
   {
      return undefined;
   }
   _root.All_HfMed_Mc.fc_mcp_HfMedKeyNumChgCol(1,_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_HfMedNumKey1ReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfMed_Mc.ArrayKeyNumBtn[1];
}
function fc_btn_HfMedNumKey1ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfMed_Mc.ArrayKeyNumBtn[1].tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfMedUpdBtn();
   fc_com_HfMedUpdSts();
}
function fc_btn_HfMedNumKey2PressHdlr()
{
   MFExt.command(BID_MAILREAD_NUMKEY2,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfMed_Mc.ArrayKeyNumBtn[2].tdn == ON)
   {
      return undefined;
   }
   _root.All_HfMed_Mc.fc_mcp_HfMedKeyNumChgCol(2,_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_HfMedNumKey2ReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfMed_Mc.ArrayKeyNumBtn[2];
}
function fc_btn_HfMedNumKey2ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfMed_Mc.ArrayKeyNumBtn[2].tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfMedUpdBtn();
   fc_com_HfMedUpdSts();
}
function fc_btn_HfMedNumKey3PressHdlr()
{
   MFExt.command(BID_MAILREAD_NUMKEY3,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfMed_Mc.ArrayKeyNumBtn[3].tdn == ON)
   {
      return undefined;
   }
   _root.All_HfMed_Mc.fc_mcp_HfMedKeyNumChgCol(3,_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_HfMedNumKey3ReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfMed_Mc.ArrayKeyNumBtn[3];
}
function fc_btn_HfMedNumKey3ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfMed_Mc.ArrayKeyNumBtn[3].tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfMedUpdBtn();
   fc_com_HfMedUpdSts();
}
function fc_btn_HfMedNumKey4PressHdlr()
{
   MFExt.command(BID_MAILREAD_NUMKEY4,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfMed_Mc.ArrayKeyNumBtn[4].tdn == ON)
   {
      return undefined;
   }
   _root.All_HfMed_Mc.fc_mcp_HfMedKeyNumChgCol(4,_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_HfMedNumKey4ReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfMed_Mc.ArrayKeyNumBtn[4];
}
function fc_btn_HfMedNumKey4ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfMed_Mc.ArrayKeyNumBtn[4].tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfMedUpdBtn();
   fc_com_HfMedUpdSts();
}
function fc_btn_HfMedNumKey5PressHdlr()
{
   MFExt.command(BID_MAILREAD_NUMKEY5,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfMed_Mc.ArrayKeyNumBtn[5].tdn == ON)
   {
      return undefined;
   }
   _root.All_HfMed_Mc.fc_mcp_HfMedKeyNumChgCol(5,_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_HfMedNumKey5ReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfMed_Mc.ArrayKeyNumBtn[5];
}
function fc_btn_HfMedNumKey5ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfMed_Mc.ArrayKeyNumBtn[5].tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfMedUpdBtn();
   fc_com_HfMedUpdSts();
}
function fc_btn_HfMedNumKey6PressHdlr()
{
   MFExt.command(BID_MAILREAD_NUMKEY6,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfMed_Mc.ArrayKeyNumBtn[6].tdn == ON)
   {
      return undefined;
   }
   _root.All_HfMed_Mc.fc_mcp_HfMedKeyNumChgCol(6,_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_HfMedNumKey6ReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfMed_Mc.ArrayKeyNumBtn[6];
}
function fc_btn_HfMedNumKey6ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfMed_Mc.ArrayKeyNumBtn[6].tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfMedUpdBtn();
   fc_com_HfMedUpdSts();
}
function fc_btn_HfMedNumKey7PressHdlr()
{
   MFExt.command(BID_MAILREAD_NUMKEY7,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfMed_Mc.ArrayKeyNumBtn[7].tdn == ON)
   {
      return undefined;
   }
   _root.All_HfMed_Mc.fc_mcp_HfMedKeyNumChgCol(7,_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_HfMedNumKey7ReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfMed_Mc.ArrayKeyNumBtn[7];
}
function fc_btn_HfMedNumKey7ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfMed_Mc.ArrayKeyNumBtn[7].tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfMedUpdBtn();
   fc_com_HfMedUpdSts();
}
function fc_btn_HfMedNumKey8PressHdlr()
{
   MFExt.command(BID_MAILREAD_NUMKEY8,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfMed_Mc.ArrayKeyNumBtn[8].tdn == ON)
   {
      return undefined;
   }
   _root.All_HfMed_Mc.fc_mcp_HfMedKeyNumChgCol(8,_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_HfMedNumKey8ReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfMed_Mc.ArrayKeyNumBtn[8];
}
function fc_btn_HfMedNumKey8ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfMed_Mc.ArrayKeyNumBtn[8].tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfMedUpdBtn();
   fc_com_HfMedUpdSts();
}
function fc_btn_HfMedNumKey9PressHdlr()
{
   MFExt.command(BID_MAILREAD_NUMKEY9,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfMed_Mc.ArrayKeyNumBtn[9].tdn == ON)
   {
      return undefined;
   }
   _root.All_HfMed_Mc.fc_mcp_HfMedKeyNumChgCol(9,_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_HfMedNumKey9ReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfMed_Mc.ArrayKeyNumBtn[9];
}
function fc_btn_HfMedNumKey9ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfMed_Mc.ArrayKeyNumBtn[9].tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfMedUpdBtn();
   fc_com_HfMedUpdSts();
}
function fc_btn_HfMedChaKeyAPressHdlr()
{
   MFExt.command(BID_MAILREAD_KEYA,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfMed_Mc.ArrayKeyChaBtn[0].tdn == ON)
   {
      return undefined;
   }
   _root.All_HfMed_Mc.fc_mcp_HfMedKeyChaChgCol(0,_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_HfMedChaKeyAReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfMed_Mc.ArrayKeyChaBtn[0];
}
function fc_btn_HfMedChaKeyAReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfMed_Mc.ArrayKeyChaBtn[0].tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfMedUpdBtn();
   fc_com_HfMedUpdSts();
}
function fc_btn_HfMedChaKeyBPressHdlr()
{
   MFExt.command(BID_MAILREAD_KEYB,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfMed_Mc.ArrayKeyChaBtn[1].tdn == ON)
   {
      return undefined;
   }
   _root.All_HfMed_Mc.fc_mcp_HfMedKeyChaChgCol(1,_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_HfMedChaKeyBReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfMed_Mc.ArrayKeyChaBtn[1];
}
function fc_btn_HfMedChaKeyBReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfMed_Mc.ArrayKeyChaBtn[1].tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfMedUpdBtn();
   fc_com_HfMedUpdSts();
}
function fc_btn_HfMedChaKeyCPressHdlr()
{
   MFExt.command(BID_MAILREAD_KEYC,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfMed_Mc.ArrayKeyChaBtn[2].tdn == ON)
   {
      return undefined;
   }
   _root.All_HfMed_Mc.fc_mcp_HfMedKeyChaChgCol(2,_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_HfMedChaKeyCReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfMed_Mc.ArrayKeyChaBtn[2];
}
function fc_btn_HfMedChaKeyCReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfMed_Mc.ArrayKeyChaBtn[2].tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfMedUpdBtn();
   fc_com_HfMedUpdSts();
}
function fc_btn_HfMedChaKeyDPressHdlr()
{
   MFExt.command(BID_MAILREAD_KEYD,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfMed_Mc.ArrayKeyChaBtn[3].tdn == ON)
   {
      return undefined;
   }
   _root.All_HfMed_Mc.fc_mcp_HfMedKeyChaChgCol(3,_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_HfMedChaKeyDReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfMed_Mc.ArrayKeyChaBtn[3];
}
function fc_btn_HfMedChaKeyDReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfMed_Mc.ArrayKeyChaBtn[3].tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfMedUpdBtn();
   fc_com_HfMedUpdSts();
}
function fc_btn_HfMedChaKeyEPressHdlr()
{
   MFExt.command(BID_MAILREAD_KEYE,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfMed_Mc.ArrayKeyChaBtn[4].tdn == ON)
   {
      return undefined;
   }
   _root.All_HfMed_Mc.fc_mcp_HfMedKeyChaChgCol(4,_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_HfMedChaKeyEReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfMed_Mc.ArrayKeyChaBtn[4];
}
function fc_btn_HfMedChaKeyEReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfMed_Mc.ArrayKeyChaBtn[4].tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfMedUpdBtn();
   fc_com_HfMedUpdSts();
}
function fc_btn_HfMedChaKeyFPressHdlr()
{
   MFExt.command(BID_MAILREAD_KEYF,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfMed_Mc.ArrayKeyChaBtn[5].tdn == ON)
   {
      return undefined;
   }
   _root.All_HfMed_Mc.fc_mcp_HfMedKeyChaChgCol(5,_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_HfMedChaKeyFReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfMed_Mc.ArrayKeyChaBtn[5];
}
function fc_btn_HfMedChaKeyFReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfMed_Mc.ArrayKeyChaBtn[5].tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfMedUpdBtn();
   fc_com_HfMedUpdSts();
}
function fc_btn_HfMedChaKeyGPressHdlr()
{
   MFExt.command(BID_MAILREAD_KEYG,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfMed_Mc.ArrayKeyChaBtn[6].tdn == ON)
   {
      return undefined;
   }
   _root.All_HfMed_Mc.fc_mcp_HfMedKeyChaChgCol(6,_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_HfMedChaKeyGReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfMed_Mc.ArrayKeyChaBtn[6];
}
function fc_btn_HfMedChaKeyGReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfMed_Mc.ArrayKeyChaBtn[6].tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfMedUpdBtn();
   fc_com_HfMedUpdSts();
}
function fc_btn_HfMedChaKeyHPressHdlr()
{
   MFExt.command(BID_MAILREAD_KEYH,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfMed_Mc.ArrayKeyChaBtn[7].tdn == ON)
   {
      return undefined;
   }
   _root.All_HfMed_Mc.fc_mcp_HfMedKeyChaChgCol(7,_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_HfMedChaKeyHReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfMed_Mc.ArrayKeyChaBtn[7];
}
function fc_btn_HfMedChaKeyHReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfMed_Mc.ArrayKeyChaBtn[7].tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfMedUpdBtn();
   fc_com_HfMedUpdSts();
}
function fc_btn_HfMedChaKeyIPressHdlr()
{
   MFExt.command(BID_MAILREAD_KEYI,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfMed_Mc.ArrayKeyChaBtn[8].tdn == ON)
   {
      return undefined;
   }
   _root.All_HfMed_Mc.fc_mcp_HfMedKeyChaChgCol(8,_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_HfMedChaKeyIReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfMed_Mc.ArrayKeyChaBtn[8];
}
function fc_btn_HfMedChaKeyIReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfMed_Mc.ArrayKeyChaBtn[8].tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfMedUpdBtn();
   fc_com_HfMedUpdSts();
}
function fc_btn_HfMedChaKeyJPressHdlr()
{
   MFExt.command(BID_MAILREAD_KEYJ,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfMed_Mc.ArrayKeyChaBtn[9].tdn == ON)
   {
      return undefined;
   }
   _root.All_HfMed_Mc.fc_mcp_HfMedKeyChaChgCol(9,_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_HfMedChaKeyJReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfMed_Mc.ArrayKeyChaBtn[9];
}
function fc_btn_HfMedChaKeyJReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfMed_Mc.ArrayKeyChaBtn[9].tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfMedUpdBtn();
   fc_com_HfMedUpdSts();
}
function fc_btn_HfMedChaKeyKPressHdlr()
{
   MFExt.command(BID_MAILREAD_KEYK,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfMed_Mc.ArrayKeyChaBtn[10].tdn == ON)
   {
      return undefined;
   }
   _root.All_HfMed_Mc.fc_mcp_HfMedKeyChaChgCol(10,_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_HfMedChaKeyKReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfMed_Mc.ArrayKeyChaBtn[10];
}
function fc_btn_HfMedChaKeyKReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfMed_Mc.ArrayKeyChaBtn[10].tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfMedUpdBtn();
   fc_com_HfMedUpdSts();
}
function fc_btn_HfMedChaKeyLPressHdlr()
{
   MFExt.command(BID_MAILREAD_KEYL,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfMed_Mc.ArrayKeyChaBtn[11].tdn == ON)
   {
      return undefined;
   }
   _root.All_HfMed_Mc.fc_mcp_HfMedKeyChaChgCol(11,_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_HfMedChaKeyKReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfMed_Mc.ArrayKeyChaBtn[11];
}
function fc_btn_HfMedChaKeyLReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfMed_Mc.ArrayKeyChaBtn[11].tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfMedUpdBtn();
   fc_com_HfMedUpdSts();
}
function fc_btn_HfMedChaKeyMPressHdlr()
{
   MFExt.command(BID_MAILREAD_KEYM,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfMed_Mc.ArrayKeyChaBtn[12].tdn == ON)
   {
      return undefined;
   }
   _root.All_HfMed_Mc.fc_mcp_HfMedKeyChaChgCol(12,_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_HfMedChaKeyMReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfMed_Mc.ArrayKeyChaBtn[12];
}
function fc_btn_HfMedChaKeyMReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfMed_Mc.ArrayKeyChaBtn[12].tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfMedUpdBtn();
   fc_com_HfMedUpdSts();
}
function fc_btn_HfMedChaKeyNPressHdlr()
{
   MFExt.command(BID_MAILREAD_KEYN,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfMed_Mc.ArrayKeyChaBtn[13].tdn == ON)
   {
      return undefined;
   }
   _root.All_HfMed_Mc.fc_mcp_HfMedKeyChaChgCol(13,_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_HfMedChaKeyNReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfMed_Mc.ArrayKeyChaBtn[13];
}
function fc_btn_HfMedChaKeyNReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfMed_Mc.ArrayKeyChaBtn[13].tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfMedUpdBtn();
   fc_com_HfMedUpdSts();
}
function fc_btn_HfMedChaKeyOPressHdlr()
{
   MFExt.command(BID_MAILREAD_KEYO,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfMed_Mc.ArrayKeyChaBtn[14].tdn == ON)
   {
      return undefined;
   }
   _root.All_HfMed_Mc.fc_mcp_HfMedKeyChaChgCol(14,_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_HfMedChaKeyOReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfMed_Mc.ArrayKeyChaBtn[14];
}
function fc_btn_HfMedChaKeyOReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfMed_Mc.ArrayKeyChaBtn[14].tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfMedUpdBtn();
   fc_com_HfMedUpdSts();
}
function fc_btn_HfMedChaKeyPPressHdlr()
{
   MFExt.command(BID_MAILREAD_KEYP,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfMed_Mc.ArrayKeyChaBtn[15].tdn == ON)
   {
      return undefined;
   }
   _root.All_HfMed_Mc.fc_mcp_HfMedKeyChaChgCol(15,_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_HfMedChaKeyPReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfMed_Mc.ArrayKeyChaBtn[15];
}
function fc_btn_HfMedChaKeyPReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfMed_Mc.ArrayKeyChaBtn[15].tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfMedUpdBtn();
   fc_com_HfMedUpdSts();
}
function fc_btn_HfMedChaKeyQPressHdlr()
{
   MFExt.command(BID_MAILREAD_KEYQ,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfMed_Mc.ArrayKeyChaBtn[16].tdn == ON)
   {
      return undefined;
   }
   _root.All_HfMed_Mc.fc_mcp_HfMedKeyChaChgCol(16,_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_HfMedChaKeyQReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfMed_Mc.ArrayKeyChaBtn[16];
}
function fc_btn_HfMedChaKeyQReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfMed_Mc.ArrayKeyChaBtn[16].tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfMedUpdBtn();
   fc_com_HfMedUpdSts();
}
function fc_btn_HfMedChaKeyRPressHdlr()
{
   MFExt.command(BID_MAILREAD_KEYR,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfMed_Mc.ArrayKeyChaBtn[17].tdn == ON)
   {
      return undefined;
   }
   _root.All_HfMed_Mc.fc_mcp_HfMedKeyChaChgCol(17,_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_HfMedChaKeyRReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfMed_Mc.ArrayKeyChaBtn[17];
}
function fc_btn_HfMedChaKeyRReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfMed_Mc.ArrayKeyChaBtn[17].tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfMedUpdBtn();
   fc_com_HfMedUpdSts();
}
function fc_btn_HfMedChaKeySPressHdlr()
{
   MFExt.command(BID_MAILREAD_KEYS,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfMed_Mc.ArrayKeyChaBtn[18].tdn == ON)
   {
      return undefined;
   }
   _root.All_HfMed_Mc.fc_mcp_HfMedKeyChaChgCol(18,_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_HfMedChaKeySReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfMed_Mc.ArrayKeyChaBtn[18];
}
function fc_btn_HfMedChaKeySReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfMed_Mc.ArrayKeyChaBtn[18].tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfMedUpdBtn();
   fc_com_HfMedUpdSts();
}
function fc_btn_HfMedChaKeyTPressHdlr()
{
   MFExt.command(BID_MAILREAD_KEYT,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfMed_Mc.ArrayKeyChaBtn[19].tdn == ON)
   {
      return undefined;
   }
   _root.All_HfMed_Mc.fc_mcp_HfMedKeyChaChgCol(19,_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_HfMedChaKeyTReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfMed_Mc.ArrayKeyChaBtn[19];
}
function fc_btn_HfMedChaKeyTReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfMed_Mc.ArrayKeyChaBtn[19].tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfMedUpdBtn();
   fc_com_HfMedUpdSts();
}
function fc_btn_HfMedChaKeyUPressHdlr()
{
   MFExt.command(BID_MAILREAD_KEYU,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfMed_Mc.ArrayKeyChaBtn[20].tdn == ON)
   {
      return undefined;
   }
   _root.All_HfMed_Mc.fc_mcp_HfMedKeyChaChgCol(20,_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_HfMedChaKeyUReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfMed_Mc.ArrayKeyChaBtn[20];
}
function fc_btn_HfMedChaKeyUReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfMed_Mc.ArrayKeyChaBtn[20].tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfMedUpdBtn();
   fc_com_HfMedUpdSts();
}
function fc_btn_HfMedChaKeyVPressHdlr()
{
   MFExt.command(BID_MAILREAD_KEYV,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfMed_Mc.ArrayKeyChaBtn[21].tdn == ON)
   {
      return undefined;
   }
   _root.All_HfMed_Mc.fc_mcp_HfMedKeyChaChgCol(21,_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_HfMedChaKeyVReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfMed_Mc.ArrayKeyChaBtn[21];
}
function fc_btn_HfMedChaKeyVReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfMed_Mc.ArrayKeyChaBtn[21].tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfMedUpdBtn();
   fc_com_HfMedUpdSts();
}
function fc_btn_HfMedChaKeyWPressHdlr()
{
   MFExt.command(BID_MAILREAD_KEYW,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfMed_Mc.ArrayKeyChaBtn[22].tdn == ON)
   {
      return undefined;
   }
   _root.All_HfMed_Mc.fc_mcp_HfMedKeyChaChgCol(22,_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_HfMedChaKeyWReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfMed_Mc.ArrayKeyChaBtn[22];
}
function fc_btn_HfMedChaKeyWReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfMed_Mc.ArrayKeyChaBtn[22].tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfMedUpdBtn();
   fc_com_HfMedUpdSts();
}
function fc_btn_HfMedChaKeyXPressHdlr()
{
   MFExt.command(BID_MAILREAD_KEYX,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfMed_Mc.ArrayKeyChaBtn[23].tdn == ON)
   {
      return undefined;
   }
   _root.All_HfMed_Mc.fc_mcp_HfMedKeyChaChgCol(23,_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_HfMedChaKeyXReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfMed_Mc.ArrayKeyChaBtn[23];
}
function fc_btn_HfMedChaKeyXReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfMed_Mc.ArrayKeyChaBtn[23].tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfMedUpdBtn();
   fc_com_HfMedUpdSts();
}
function fc_btn_HfMedChaKeyYPressHdlr()
{
   MFExt.command(BID_MAILREAD_KEYY,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfMed_Mc.ArrayKeyChaBtn[24].tdn == ON)
   {
      return undefined;
   }
   _root.All_HfMed_Mc.fc_mcp_HfMedKeyChaChgCol(24,_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_HfMedChaKeyYReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfMed_Mc.ArrayKeyChaBtn[24];
}
function fc_btn_HfMedChaKeyYReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfMed_Mc.ArrayKeyChaBtn[24].tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfMedUpdBtn();
   fc_com_HfMedUpdSts();
}
function fc_btn_HfMedChaKeyZPressHdlr()
{
   MFExt.command(BID_MAILREAD_KEYZ,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfMed_Mc.ArrayKeyChaBtn[25].tdn == ON)
   {
      return undefined;
   }
   _root.All_HfMed_Mc.fc_mcp_HfMedKeyChaChgCol(25,_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_HfMedChaKeyZReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfMed_Mc.ArrayKeyChaBtn[25];
}
function fc_btn_HfMedChaKeyZReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfMed_Mc.ArrayKeyChaBtn[25].tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfMedUpdBtn();
   fc_com_HfMedUpdSts();
}
function fc_btn_HfMedChaKeyLet1PressHdlr()
{
   MFExt.command(BID_MAILREAD_KEYSPE2,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfMed_Mc.ArrayKeyChaBtn[26].tdn == ON)
   {
      return undefined;
   }
   _root.All_HfMed_Mc.fc_mcp_HfMedKeyChaChgCol(26,_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_HfMedChaKeyLet1ReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfMed_Mc.ArrayKeyChaBtn[26];
}
function fc_btn_HfMedChaKeyLet1ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfMed_Mc.ArrayKeyChaBtn[26].tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfMedUpdBtn();
   fc_com_HfMedUpdSts();
}
function fc_btn_HfMedChaKeyLet2PressHdlr()
{
   MFExt.command(BID_MAILREAD_KEYSPE4,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfMed_Mc.ArrayKeyChaBtn[27].tdn == ON)
   {
      return undefined;
   }
   _root.All_HfMed_Mc.fc_mcp_HfMedKeyChaChgCol(27,_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_HfMedChaKeyLet2ReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfMed_Mc.ArrayKeyChaBtn[27];
}
function fc_btn_HfMedChaKeyLet2ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfMed_Mc.ArrayKeyChaBtn[27].tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfMedUpdBtn();
   fc_com_HfMedUpdSts();
}
function fc_btn_HfMedChaKeyLet3PressHdlr()
{
   MFExt.command(BID_MAILREAD_KEYSPE3,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfMed_Mc.ArrayKeyChaBtn[28].tdn == ON)
   {
      return undefined;
   }
   _root.All_HfMed_Mc.fc_mcp_HfMedKeyChaChgCol(28,_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_HfMedChaKeyLet3ReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfMed_Mc.ArrayKeyChaBtn[28];
}
function fc_btn_HfMedChaKeyLet3ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfMed_Mc.ArrayKeyChaBtn[28].tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfMedUpdBtn();
   fc_com_HfMedUpdSts();
}
function fc_btn_HfMedChaKeyLet4PressHdlr()
{
   MFExt.command(BID_MAILREAD_KEYSPE1,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfMed_Mc.ArrayKeyChaBtn[29].tdn == ON)
   {
      return undefined;
   }
   _root.All_HfMed_Mc.fc_mcp_HfMedKeyChaChgCol(29,_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_HfMedChaKeyLet4ReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfMed_Mc.ArrayKeyChaBtn[29];
}
function fc_btn_HfMedChaKeyLet4ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfMed_Mc.ArrayKeyChaBtn[29].tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfMedUpdBtn();
   fc_com_HfMedUpdSts();
}
function fc_btn_HfMedChaKeyLet5PressHdlr()
{
   MFExt.command(BID_MAILREAD_RUSKEY1,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfMed_Mc.ArrayKeyChaBtn[30].tdn == ON)
   {
      return undefined;
   }
   _root.All_HfMed_Mc.fc_mcp_HfMedKeyChaChgCol(30,_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_HfMedChaKeyLet5ReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfMed_Mc.ArrayKeyChaBtn[30];
}
function fc_btn_HfMedChaKeyLet5ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfMed_Mc.ArrayKeyChaBtn[30].tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfMedUpdBtn();
   fc_com_HfMedUpdSts();
}
function fc_btn_HfMedChaKeyLet6PressHdlr()
{
   MFExt.command(BID_MAILREAD_RUSKEY2,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfMed_Mc.ArrayKeyChaBtn[31].tdn == ON)
   {
      return undefined;
   }
   _root.All_HfMed_Mc.fc_mcp_HfMedKeyChaChgCol(31,_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_HfMedChaKeyLet6ReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfMed_Mc.ArrayKeyChaBtn[31];
}
function fc_btn_HfMedChaKeyLet6ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfMed_Mc.ArrayKeyChaBtn[31].tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfMedUpdBtn();
   fc_com_HfMedUpdSts();
}
function fc_btn_HfMedChaKeyLet7PressHdlr()
{
   MFExt.command(BID_MAILREAD_RUSKEY3,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfMed_Mc.ArrayKeyChaBtn[32].tdn == ON)
   {
      return undefined;
   }
   _root.All_HfMed_Mc.fc_mcp_HfMedKeyChaChgCol(32,_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_HfMedChaKeyLet7ReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfMed_Mc.ArrayKeyChaBtn[32];
}
function fc_btn_HfMedChaKeyLet7ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfMed_Mc.ArrayKeyChaBtn[32].tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfMedUpdBtn();
   fc_com_HfMedUpdSts();
}
function fc_btn_HfMedQwePressHdlr()
{
   MFExt.command(BID_MAILREAD_KEYQWE,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfMed_Mc.btn_qwe_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfMed_Mc.btn_qwe_mc.gotoAndStop(_global.nBtnPress);
   _root.All_HfMed_Mc.btn_qwe_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_HfMedQweReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfMed_Mc.btn_qwe_mc;
}
function fc_btn_HfMedQweReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfMed_Mc.btn_qwe_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfMedUpdBtn();
   fc_com_HfMedUpdSts();
}
function fc_btn_HfMedSpacePressHdlr()
{
   MFExt.command(BID_MAILREAD_KEYSPACE,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfMed_Mc.btn_space_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfMed_Mc.btn_space_mc.gotoAndStop(_global.nBtnPress);
   _root.All_HfMed_Mc.btn_space_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_HfMedSpaceReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfMed_Mc.btn_space_mc;
}
function fc_btn_HfMedSpaceReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfMed_Mc.btn_space_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfMedUpdBtn();
   fc_com_HfMedUpdSts();
}
function fc_btn_HfMedOthLagPressHdlr()
{
   MFExt.command(BID_MAILREAD_KEYOTHERLANG,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfMed_Mc.btn_othLag_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfMed_Mc.btn_othLag_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_HfMedOthLagReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfMed_Mc.btn_othLag_mc;
}
function fc_btn_HfMedOthLagReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfMed_Mc.btn_othLag_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfMedUpdBtn();
   fc_com_HfMedUpdSts();
}
function fc_btn_HfMedOthKeyPressHdlr()
{
   MFExt.command(BID_MAILREAD_KEYOTHERKEY,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfMed_Mc.btn_othKey_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfMed_Mc.btn_othKey_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_HfMedOthKeyReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfMed_Mc.btn_othKey_mc;
}
function fc_btn_HfMedOthKeyReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfMed_Mc.btn_othKey_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfMedUpdBtn();
   fc_com_HfMedUpdSts();
}
function fc_btn_HfMedDonePressHdlr()
{
   MFExt.command(BID_MAILREAD_KEYDONE,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfMed_Mc.btn_done_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfMed_Mc.btn_done_mc.gotoAndStop(_global.nBtnPress);
   _root.All_HfMed_Mc.btn_done_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_HfMedDoneReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfMed_Mc.btn_done_mc;
}
function fc_btn_HfMedDoneReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfMed_Mc.btn_done_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfMedUpdBtn();
   fc_com_HfMedUpdSts();
}
function fc_btn_HfMedClrPressHdlr()
{
   MFExt.command(BID_MAILREAD_KEYBS,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfMed_Mc.btn_clear_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfMed_Mc.btn_clear_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_HfMedClrReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfMed_Mc.btn_clear_mc;
}
function fc_btn_HfMedClrReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfMed_Mc.btn_clear_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfMedUpdBtn();
   fc_com_HfMedUpdSts();
}
function fc_btn_HfMedShiftPressHdlr()
{
   MFExt.command(BID_MAILREAD_KEYSHIFT,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfMed_Mc.btn_shift_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfMed_Mc.btn_shift_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_HfMedShiftReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfMed_Mc.btn_shift_mc;
}
function fc_btn_HfMedShiftReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfMed_Mc.btn_shift_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfMedUpdBtn();
   fc_com_HfMedUpdSts();
}
function fc_btn_HfMedPagePressHdlr()
{
   MFExt.command(BID_MAILREAD_PAGNUM,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfMed_Mc.btn_page_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfMed_Mc.btn_page_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_HfMedPageReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfMed_Mc.btn_page_mc;
}
function fc_btn_HfMedPageReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfMed_Mc.btn_page_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfMedUpdBtn();
   fc_com_HfMedUpdSts();
}
function fc_btn_HfMedBackPressHdlr()
{
   MFExt.command(BID_MAILREAD_BACK,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfMed_Mc.btn_back_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfMed_Mc.btn_back_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_HfMedBackReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfMed_Mc.btn_back_mc;
}
function fc_btn_HfMedBackReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfMed_Mc.btn_back_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfMedUpdBtn();
   fc_com_HfMedUpdSts();
}
function fc_btn_HfMedSrcNxtPressHdlr()
{
   MFExt.command(BID_MAILREAD_CURMOVNXT,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfMed_Mc.btn_srcNxt_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfMed_Mc.btn_srcNxt_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_HfMedSrcNxtReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfMed_Mc.btn_srcNxt_mc;
}
function fc_btn_HfMedSrcNxtReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfMed_Mc.btn_srcNxt_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfMedUpdBtn();
   fc_com_HfMedUpdSts();
}
function fc_btn_HfMedSrcPrePressHdlr()
{
   MFExt.command(BID_MAILREAD_CURMOVPRE,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfMed_Mc.btn_srcPre_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfMed_Mc.btn_srcPre_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_HfMedSrcPreReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfMed_Mc.btn_srcPre_mc;
}
function fc_btn_HfMedSrcPreReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfMed_Mc.btn_srcPre_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfMedUpdBtn();
   fc_com_HfMedUpdSts();
}
function fc_btn_HfMedSrcTopPressHdlr()
{
   MFExt.command(BID_MAILREAD_CURMOVTOP,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfMed_Mc.btn_srcTop_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfMed_Mc.btn_srcTop_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_HfMedSrcTopReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfMed_Mc.btn_srcTop_mc;
}
function fc_btn_HfMedSrcTopReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfMed_Mc.btn_srcTop_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfMedUpdBtn();
   fc_com_HfMedUpdSts();
}
function fc_btn_HfMedSrcEndPressHdlr()
{
   MFExt.command(BID_MAILREAD_CURMOVEND,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfMed_Mc.btn_srcEnd_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfMed_Mc.btn_srcEnd_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_HfMedSrcEndReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfMed_Mc.btn_srcEnd_mc;
}
function fc_btn_HfMedSrcEndReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfMed_Mc.btn_srcEnd_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfMedUpdBtn();
   fc_com_HfMedUpdSts();
}
function fc_btn_HfMedSrcUpPressHdlr()
{
   MFExt.command(BID_MAILREAD_CURMOVUP,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfMed_Mc.btn_srcUp_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfMed_Mc.btn_srcUp_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_HfMedSrcUpReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfMed_Mc.btn_srcUp_mc;
}
function fc_btn_HfMedSrcUpReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfMed_Mc.btn_srcUp_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfMedUpdBtn();
   fc_com_HfMedUpdSts();
}
function fc_btn_HfMedSrcDnPressHdlr()
{
   MFExt.command(BID_MAILREAD_CURMOVDWN,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfMed_Mc.btn_srcDn_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfMed_Mc.btn_srcDn_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_HfMedSrcDnReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfMed_Mc.btn_srcDn_mc;
}
function fc_btn_HfMedSrcDnReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfMed_Mc.btn_srcDn_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfMedUpdBtn();
   fc_com_HfMedUpdSts();
}
