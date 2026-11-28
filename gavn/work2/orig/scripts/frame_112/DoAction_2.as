function fc_btn_SecNum0PressHdlr()
{
   MFExt.command(BID_SECURITY_NUM0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Sec_Mc.btn_num0_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Sec_Mc.btn_num0_mc.gotoAndStop(_global.nBtnPress);
   _root.Sec_Mc.btn_num0_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_SecNum0ReleaseHdlr",null);
   _root.tsw_inp = _root.Sec_Mc.btn_num0_mc;
}
function fc_btn_SecNum0ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Sec_Mc.btn_num0_mc.tdn == ON)
   {
      return undefined;
   }
   switch(nCurrentMode)
   {
      case N_MODE_SEC:
         fc_com_Sec1UpdSts();
         return;
      case N_MODE_MST:
         fc_com_Sec2UpdSts();
         return;
      case N_MODE_NOSEC:
         fc_com_Sec3UpdSts();
         return;
      default:
         return;
   }
}
function fc_btn_SecNum1PressHdlr()
{
   MFExt.command(BID_SECURITY_NUM1);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Sec_Mc.btn_num1_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Sec_Mc.btn_num1_mc.gotoAndStop(_global.nBtnPress);
   _root.Sec_Mc.btn_num1_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_SecNum1ReleaseHdlr",null);
   _root.tsw_inp = _root.Sec_Mc.btn_num1_mc;
}
function fc_btn_SecNum1ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Sec_Mc.btn_num1_mc.tdn == ON)
   {
      return undefined;
   }
   switch(nCurrentMode)
   {
      case N_MODE_SEC:
         fc_com_Sec1UpdSts();
         return;
      case N_MODE_MST:
         fc_com_Sec2UpdSts();
         return;
      case N_MODE_NOSEC:
         fc_com_Sec3UpdSts();
         return;
      default:
         return;
   }
}
function fc_btn_SecNum2PressHdlr()
{
   MFExt.command(BID_SECURITY_NUM2);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Sec_Mc.btn_num2_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Sec_Mc.btn_num2_mc.gotoAndStop(_global.nBtnPress);
   _root.Sec_Mc.btn_num2_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_SecNum2ReleaseHdlr",null);
   _root.tsw_inp = _root.Sec_Mc.btn_num2_mc;
}
function fc_btn_SecNum2ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Sec_Mc.btn_num2_mc.tdn == ON)
   {
      return undefined;
   }
   switch(nCurrentMode)
   {
      case N_MODE_SEC:
         fc_com_Sec1UpdSts();
         return;
      case N_MODE_MST:
         fc_com_Sec2UpdSts();
         return;
      case N_MODE_NOSEC:
         fc_com_Sec3UpdSts();
         return;
      default:
         return;
   }
}
function fc_btn_SecNum3PressHdlr()
{
   MFExt.command(BID_SECURITY_NUM3);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Sec_Mc.btn_num3_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Sec_Mc.btn_num3_mc.gotoAndStop(_global.nBtnPress);
   _root.Sec_Mc.btn_num3_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_SecNum3ReleaseHdlr",null);
   _root.tsw_inp = _root.Sec_Mc.btn_num3_mc;
}
function fc_btn_SecNum3ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Sec_Mc.btn_num3_mc.tdn == ON)
   {
      return undefined;
   }
   switch(nCurrentMode)
   {
      case N_MODE_SEC:
         fc_com_Sec1UpdSts();
         return;
      case N_MODE_MST:
         fc_com_Sec2UpdSts();
         return;
      case N_MODE_NOSEC:
         fc_com_Sec3UpdSts();
         return;
      default:
         return;
   }
}
function fc_btn_SecNum4PressHdlr()
{
   MFExt.command(BID_SECURITY_NUM4);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Sec_Mc.btn_num4_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Sec_Mc.btn_num4_mc.gotoAndStop(_global.nBtnPress);
   _root.Sec_Mc.btn_num4_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_SecNum4ReleaseHdlr",null);
   _root.tsw_inp = _root.Sec_Mc.btn_num4_mc;
}
function fc_btn_SecNum4ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Sec_Mc.btn_num4_mc.tdn == ON)
   {
      return undefined;
   }
   switch(nCurrentMode)
   {
      case N_MODE_SEC:
         fc_com_Sec1UpdSts();
         return;
      case N_MODE_MST:
         fc_com_Sec2UpdSts();
         return;
      case N_MODE_NOSEC:
         fc_com_Sec3UpdSts();
         return;
      default:
         return;
   }
}
function fc_btn_SecNum5PressHdlr()
{
   MFExt.command(BID_SECURITY_NUM5);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Sec_Mc.btn_num5_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Sec_Mc.btn_num5_mc.gotoAndStop(_global.nBtnPress);
   _root.Sec_Mc.btn_num5_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_SecNum5ReleaseHdlr",null);
   _root.tsw_inp = _root.Sec_Mc.btn_num5_mc;
}
function fc_btn_SecNum5ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Sec_Mc.btn_num5_mc.tdn == ON)
   {
      return undefined;
   }
   switch(nCurrentMode)
   {
      case N_MODE_SEC:
         fc_com_Sec1UpdSts();
         return;
      case N_MODE_MST:
         fc_com_Sec2UpdSts();
         return;
      case N_MODE_NOSEC:
         fc_com_Sec3UpdSts();
         return;
      default:
         return;
   }
}
function fc_btn_SecNum6PressHdlr()
{
   MFExt.command(BID_SECURITY_NUM6);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Sec_Mc.btn_num6_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Sec_Mc.btn_num6_mc.gotoAndStop(_global.nBtnPress);
   _root.Sec_Mc.btn_num6_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_SecNum6ReleaseHdlr",null);
   _root.tsw_inp = _root.Sec_Mc.btn_num6_mc;
}
function fc_btn_SecNum6ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Sec_Mc.btn_num6_mc.tdn == ON)
   {
      return undefined;
   }
   switch(nCurrentMode)
   {
      case N_MODE_SEC:
         fc_com_Sec1UpdSts();
         return;
      case N_MODE_MST:
         fc_com_Sec2UpdSts();
         return;
      case N_MODE_NOSEC:
         fc_com_Sec3UpdSts();
         return;
      default:
         return;
   }
}
function fc_btn_SecNum7PressHdlr()
{
   MFExt.command(BID_SECURITY_NUM7);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Sec_Mc.btn_num7_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Sec_Mc.btn_num7_mc.gotoAndStop(_global.nBtnPress);
   _root.Sec_Mc.btn_num7_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_SecNum7ReleaseHdlr",null);
   _root.tsw_inp = _root.Sec_Mc.btn_num7_mc;
}
function fc_btn_SecNum7ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Sec_Mc.btn_num7_mc.tdn == ON)
   {
      return undefined;
   }
   switch(nCurrentMode)
   {
      case N_MODE_SEC:
         fc_com_Sec1UpdSts();
         return;
      case N_MODE_MST:
         fc_com_Sec2UpdSts();
         return;
      case N_MODE_NOSEC:
         fc_com_Sec3UpdSts();
         return;
      default:
         return;
   }
}
function fc_btn_SecNum8PressHdlr()
{
   MFExt.command(BID_SECURITY_NUM8);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Sec_Mc.btn_num8_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Sec_Mc.btn_num8_mc.gotoAndStop(_global.nBtnPress);
   _root.Sec_Mc.btn_num8_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_SecNum8ReleaseHdlr",null);
   _root.tsw_inp = _root.Sec_Mc.btn_num8_mc;
}
function fc_btn_SecNum8ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Sec_Mc.btn_num8_mc.tdn == ON)
   {
      return undefined;
   }
   switch(nCurrentMode)
   {
      case N_MODE_SEC:
         fc_com_Sec1UpdSts();
         return;
      case N_MODE_MST:
         fc_com_Sec2UpdSts();
         return;
      case N_MODE_NOSEC:
         fc_com_Sec3UpdSts();
         return;
      default:
         return;
   }
}
function fc_btn_SecNum9PressHdlr()
{
   MFExt.command(BID_SECURITY_NUM9);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Sec_Mc.btn_num9_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Sec_Mc.btn_num9_mc.gotoAndStop(_global.nBtnPress);
   _root.Sec_Mc.btn_num9_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_SecNum9ReleaseHdlr",null);
   _root.tsw_inp = _root.Sec_Mc.btn_num9_mc;
}
function fc_btn_SecNum9ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Sec_Mc.btn_num9_mc.tdn == ON)
   {
      return undefined;
   }
   switch(nCurrentMode)
   {
      case N_MODE_SEC:
         fc_com_Sec1UpdSts();
         return;
      case N_MODE_MST:
         fc_com_Sec2UpdSts();
         return;
      case N_MODE_NOSEC:
         fc_com_Sec3UpdSts();
         return;
      default:
         return;
   }
}
function fc_btn_SecBsPressHdlr()
{
   MFExt.command(BID_SECURITY_BS);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Sec_Mc.btn_numbs_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Sec_Mc.btn_numbs_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_SecBsReleaseHdlr",null);
   _root.tsw_inp = _root.Sec_Mc.btn_numbs_mc;
}
function fc_btn_SecBsReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Sec_Mc.btn_numbs_mc.tdn == ON)
   {
      return undefined;
   }
   switch(nCurrentMode)
   {
      case N_MODE_SEC:
         fc_com_Sec1UpdSts();
         return;
      case N_MODE_MST:
         fc_com_Sec2UpdSts();
         return;
      case N_MODE_NOSEC:
         fc_com_Sec3UpdSts();
         return;
      default:
         return;
   }
}
function fc_btn_SecDonPressHdlr()
{
   MFExt.command(BID_SECURITY_DONE);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Sec_Mc.btn_numdon_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Sec_Mc.btn_numdon_mc.gotoAndStop(_global.nBtnPress);
   _root.Sec_Mc.btn_numdon_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_SecDonReleaseHdlr",null);
   _root.tsw_inp = _root.Sec_Mc.btn_numdon_mc;
}
function fc_btn_SecDonReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Sec_Mc.btn_numdon_mc.tdn == ON)
   {
      return undefined;
   }
   switch(nCurrentMode)
   {
      case N_MODE_SEC:
         fc_com_Sec1UpdSts();
         return;
      case N_MODE_MST:
         fc_com_Sec2UpdSts();
         return;
      case N_MODE_NOSEC:
         fc_com_Sec3UpdSts();
         return;
      default:
         return;
   }
}
function fc_btn_SecHidPressHdlr()
{
   MFExt.command(BID_SECURITY_MASTER);
}
