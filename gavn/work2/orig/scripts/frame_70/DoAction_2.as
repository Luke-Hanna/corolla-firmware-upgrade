function fc_btn_HfpSetBckPressHdlr()
{
   MFExt.command(BID_BTHFSET_BACK,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfVol_Mc.btn_back_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfVol_Mc.fc_mcp_HfpSetComBckChgCol(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_HfpSetBckReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfVol_Mc.btn_back_mc;
}
function fc_btn_HfpSetBckReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfVol_Mc.btn_back_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfVolUpdBtn();
   fc_com_HfVolUpdSts();
}
function fc_btn_HfVolCalVolMinPressHdlr()
{
   MFExt.command(BID_BTHFSET_CALVOLDOWN,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfVol_Mc.btn_callVolMin_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfVol_Mc.fc_mcp_HfpCalVolMinChgCol(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_HfVolCalVolMinReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfVol_Mc.btn_callVolMin_mc;
}
function fc_btn_HfVolCalVolMinReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfVol_Mc.btn_callVolMin_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfVolUpdBtn();
   fc_com_HfVolUpdSts();
}
function fc_btn_HfVolCalVolPlsPressHdlr()
{
   MFExt.command(BID_BTHFSET_CALVOLUP,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfVol_Mc.btn_callVolPlus_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfVol_Mc.fc_mcp_HfpCalVolPlusChgCol(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_HfVolCalVolPlsReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfVol_Mc.btn_callVolPlus_mc;
}
function fc_btn_HfVolCalVolPlsReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfVol_Mc.btn_callVolPlus_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfVolUpdBtn();
   fc_com_HfVolUpdSts();
}
function fc_btn_HfVolRingOnPressHdlr()
{
   MFExt.command(BID_BTHFSET_RINGTONEON,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfVol_Mc.btn_ringOn_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfVol_Mc.fc_mcp_HfpRingOnChgCol(_global.nBtnPress);
   _root.All_HfVol_Mc.btn_ringOn_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_HfVolRingOnReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfVol_Mc.btn_ringOn_mc;
}
function fc_btn_HfVolRingOnReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfVol_Mc.btn_ringOn_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfVolUpdBtn();
   fc_com_HfVolUpdSts();
}
function fc_btn_HfVolRingOffPressHdlr()
{
   MFExt.command(BID_BTHFSET_RINGTONEOFF,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfVol_Mc.btn_ringOff_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfVol_Mc.fc_mcp_HfpRingOffChgCol(_global.nBtnPress);
   _root.All_HfVol_Mc.btn_ringOff_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_HfVolRingOffReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfVol_Mc.btn_ringOff_mc;
}
function fc_btn_HfVolRingOffReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfVol_Mc.btn_ringOff_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfVolUpdBtn();
   fc_com_HfVolUpdSts();
}
function fc_btn_HfVolRngVolMinPressHdlr()
{
   MFExt.command(BID_BTHFSET_RINGTONEVOLDOWN,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfVol_Mc.btn_ringVolMin_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfVol_Mc.fc_mcp_HfpRingVolMinChgCol(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_HfVolRngVolMinReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfVol_Mc.btn_ringVolMin_mc;
}
function fc_btn_HfVolRngVolMinReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfVol_Mc.btn_ringVolMin_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfVolUpdBtn();
   fc_com_HfVolUpdSts();
}
function fc_btn_HfVolRngVolPlusPressHdlr()
{
   MFExt.command(BID_BTHFSET_RINGTONEVOLON,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfVol_Mc.btn_ringVolPlus_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfVol_Mc.fc_mcp_HfpRingVolPlusChgCol(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_HfVolRngVolPlusReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfVol_Mc.btn_ringVolPlus_mc;
}
function fc_btn_HfVolRngVolPlusReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfVol_Mc.btn_ringVolPlus_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfVolUpdBtn();
   fc_com_HfVolUpdSts();
}
function fc_btn_HfVolRngTypBckPressHdlr()
{
   MFExt.command(BID_BTHFSET_RINGTONETYPPRE,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfVol_Mc.btn_bck_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfVol_Mc.fc_mcp_HfpRingTypBckChgCol(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_HfVolRngTypBckReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfVol_Mc.btn_bck_mc;
}
function fc_btn_HfVolRngTypBckReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfVol_Mc.btn_bck_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfVolUpdBtn();
   fc_com_HfVolUpdSts();
}
function fc_btn_HfVolRngTypNxtPressHdlr()
{
   MFExt.command(BID_BTHFSET_RINGTONETYPNEXT,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfVol_Mc.btn_nxt_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfVol_Mc.fc_mcp_HfpRingTypNxtChgCol(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_HfVolRngTypNxtReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfVol_Mc.btn_nxt_mc;
}
function fc_btn_HfVolRngTypNxtReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfVol_Mc.btn_nxt_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfVolUpdBtn();
   fc_com_HfVolUpdSts();
}
function fc_btn_HfVolDefaultPressHdlr()
{
   MFExt.command(BID_BTHFSET_DEFAULT,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfVol_Mc.btn_default_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfVol_Mc.fc_mcp_HfpDefaultChgCol(_global.nBtnPress);
   _root.All_HfVol_Mc.btn_default_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_HfVolDefaultReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfVol_Mc.btn_default_mc;
}
function fc_btn_HfVolDefaultReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfVol_Mc.btn_default_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfVolUpdBtn();
   fc_com_HfVolUpdSts();
}
