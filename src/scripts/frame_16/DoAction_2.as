function fc_btn_CdSetRptOnPressHdlr()
{
   MFExt.command(BID_CDSET_RPTON);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Cd_Setting_Mc.btn_RptOn_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Cd_Setting_Mc.btn_RptOn_mc.gotoAndStop(_global.nBtnPress);
   _root.Cd_Setting_Mc.btn_RptOn_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_CdSetRptOnReleaseHdlr",null);
   _root.tsw_inp = _root.Cd_Setting_Mc.btn_RptOn_mc;
}
function fc_btn_CdSetRptOnReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Cd_Setting_Mc.btn_RptOn_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_CdSetUpdSts();
}
function fc_btn_CdSetRptOffPressHdlr()
{
   MFExt.command(BID_CDSET_RPTOFF);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Cd_Setting_Mc.btn_RptOff_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Cd_Setting_Mc.btn_RptOff_mc.gotoAndStop(_global.nBtnPress);
   _root.Cd_Setting_Mc.btn_RptOff_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_CdSetRptOffReleaseHdlr",null);
   _root.tsw_inp = _root.Cd_Setting_Mc.btn_RptOff_mc;
}
function fc_btn_CdSetRptOffReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Cd_Setting_Mc.btn_RptOff_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_CdSetUpdSts();
}
function fc_btn_CdSetRandOnPressHdlr()
{
   MFExt.command(BID_CDSET_RADON);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Cd_Setting_Mc.btn_RadOn_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Cd_Setting_Mc.btn_RadOn_mc.gotoAndStop(_global.nBtnPress);
   _root.Cd_Setting_Mc.btn_RadOn_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_CdSetRandOnReleaseHdlr",null);
   _root.tsw_inp = _root.Cd_Setting_Mc.btn_RadOn_mc;
}
function fc_btn_CdSetRandOnReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Cd_Setting_Mc.btn_RadOn_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_CdSetUpdSts();
}
function fc_btn_CdSetRandOffPressHdlr()
{
   MFExt.command(BID_CDSET_RADOFF);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Cd_Setting_Mc.btn_RadOff_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Cd_Setting_Mc.btn_RadOff_mc.gotoAndStop(_global.nBtnPress);
   _root.Cd_Setting_Mc.btn_RadOff_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_CdSetRandOffReleaseHdlr",null);
   _root.tsw_inp = _root.Cd_Setting_Mc.btn_RadOff_mc;
}
function fc_btn_CdSetRandOffReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Cd_Setting_Mc.btn_RadOff_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_CdSetUpdSts();
}
function fc_btn_CdSetClsPressHdlr()
{
   MFExt.command(BID_CDSET_BAK);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Cd_Setting_Mc.btn_close_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Cd_Setting_Mc.btn_close_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_CdSetClsReleaseHdlr",null);
   _root.tsw_inp = _root.Cd_Setting_Mc.btn_close_mc;
}
function fc_btn_CdSetClsReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Cd_Setting_Mc.btn_close_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_CdSetUpdSts();
}
