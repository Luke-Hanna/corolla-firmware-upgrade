function fc_btn_FmeSetClsPressHdlr()
{
   MFExt.command(BID_FMESET_PSET);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Fme_Setting_Mc.btn_close_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Fme_Setting_Mc.btn_close_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_FmeSetClsReleaseHdlr",null);
   _root.tsw_inp = _root.Fme_Setting_Mc.btn_close_mc;
}
function fc_btn_FmeSetClsReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Fme_Setting_Mc.btn_close_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_FmeSetUpdSts();
}
function fc_btn_FmeSetAutpPressHdlr()
{
   MFExt.command(BID_FMESET_AUTOP);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Fme_Setting_Mc.btn_autoP_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Fme_Setting_Mc.btn_autoP_mc.gotoAndStop(_global.nBtnPress);
   _root.Fme_Setting_Mc.btn_autoP_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_FmeSetAutpReleaseHdlr",null);
   _root.tsw_inp = _root.Fme_Setting_Mc.btn_autoP_mc;
}
function fc_btn_FmeSetAutpReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Fme_Setting_Mc.btn_autoP_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_FmeSetUpdSts();
}
function fc_btn_FmeSetTaOnPressHdlr()
{
   MFExt.command(BID_FMESET_TAON);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Fme_Setting_Mc.btn_taOn_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Fme_Setting_Mc.btn_taOn_mc.gotoAndStop(_global.nBtnPress);
   _root.Fme_Setting_Mc.btn_taOn_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_FmeSetTaOnReleaseHdlr",null);
   _root.tsw_inp = _root.Fme_Setting_Mc.btn_taOn_mc;
}
function fc_btn_FmeSetTaOnReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Fme_Setting_Mc.btn_taOn_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_FmeSetUpdSts();
}
function fc_btn_FmeSetTaOffPressHdlr()
{
   MFExt.command(BID_FMESET_TAOFF);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Fme_Setting_Mc.btn_taOff_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Fme_Setting_Mc.btn_taOff_mc.gotoAndStop(_global.nBtnPress);
   _root.Fme_Setting_Mc.btn_taOff_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_FmeSetTaOffReleaseHdlr",null);
   _root.tsw_inp = _root.Fme_Setting_Mc.btn_taOff_mc;
}
function fc_btn_FmeSetTaOffReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Fme_Setting_Mc.btn_taOff_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_FmeSetUpdSts();
}
function fc_btn_FmeSetAfOnPressHdlr()
{
   MFExt.command(BID_FMESET_AFON);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Fme_Setting_Mc.btn_afOn_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Fme_Setting_Mc.btn_afOn_mc.gotoAndStop(_global.nBtnPress);
   _root.Fme_Setting_Mc.btn_afOn_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_FmeSetAfOnReleaseHdlr",null);
   _root.tsw_inp = _root.Fme_Setting_Mc.btn_afOn_mc;
}
function fc_btn_FmeSetAfOnReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Fme_Setting_Mc.btn_afOn_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_FmeSetUpdSts();
}
function fc_btn_FmeSetAfOffPressHdlr()
{
   MFExt.command(BID_FMESET_AFOFF);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Fme_Setting_Mc.btn_afOff_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Fme_Setting_Mc.btn_afOff_mc.gotoAndStop(_global.nBtnPress);
   _root.Fme_Setting_Mc.btn_afOff_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_FmeSetAfOffReleaseHdlr",null);
   _root.tsw_inp = _root.Fme_Setting_Mc.btn_afOff_mc;
}
function fc_btn_FmeSetAfOffReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Fme_Setting_Mc.btn_afOff_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_FmeSetUpdSts();
}
function fc_btn_FmeSetRegOnPressHdlr()
{
   MFExt.command(BID_FMESET_REGON);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Fme_Setting_Mc.btn_regOn_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Fme_Setting_Mc.btn_regOn_mc.gotoAndStop(_global.nBtnPress);
   _root.Fme_Setting_Mc.btn_regOn_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_FmeSetRegOnReleaseHdlr",null);
   _root.tsw_inp = _root.Fme_Setting_Mc.btn_regOn_mc;
}
function fc_btn_FmeSetRegOnReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Fme_Setting_Mc.btn_regOn_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_FmeSetUpdSts();
}
function fc_btn_FmeSetRegOffPressHdlr()
{
   MFExt.command(BID_FMESET_REGOFF);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Fme_Setting_Mc.btn_regOff_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Fme_Setting_Mc.btn_regOff_mc.gotoAndStop(_global.nBtnPress);
   _root.Fme_Setting_Mc.btn_regOff_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_FmeSetRegOffReleaseHdlr",null);
   _root.tsw_inp = _root.Fme_Setting_Mc.btn_regOff_mc;
}
function fc_btn_FmeSetRegOffReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Fme_Setting_Mc.btn_regOff_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_FmeSetUpdSts();
}
function fc_btn_FmeSetTxtOnPressHdlr()
{
   MFExt.command(BID_FMESET_RDOTXTON);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Fme_Setting_Mc.btn_rdoIdOn_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Fme_Setting_Mc.btn_rdoIdOn_mc.gotoAndStop(_global.nBtnPress);
   _root.Fme_Setting_Mc.btn_rdoIdOn_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_FmeSetTxtOnReleaseHdlr",null);
   _root.tsw_inp = _root.Fme_Setting_Mc.btn_rdoIdOn_mc;
}
function fc_btn_FmeSetTxtOnReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Fme_Setting_Mc.btn_rdoIdOn_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_FmeSetUpdSts();
}
function fc_btn_FmeSetTxtOffPressHdlr()
{
   MFExt.command(BID_FMESET_RDOTXTOFF);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Fme_Setting_Mc.btn_rdoIdOff_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Fme_Setting_Mc.btn_rdoIdOff_mc.gotoAndStop(_global.nBtnPress);
   _root.Fme_Setting_Mc.btn_rdoIdOff_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_FmeSetTxtOffReleaseHdlr",null);
   _root.tsw_inp = _root.Fme_Setting_Mc.btn_rdoIdOff_mc;
}
function fc_btn_FmeSetTxtOffReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Fme_Setting_Mc.btn_rdoIdOff_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_FmeSetUpdSts();
}
function fc_btn_FmeTxtClsPressHdlr()
{
   MFExt.command(BID_FME_CLS);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Fme_Setting_Mc.btn_close_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Fme_Setting_Mc.btn_close_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_FmeTxtClsReleaseHdlr",null);
   _root.tsw_inp = _root.Fme_Setting_Mc.btn_close_mc;
}
function fc_btn_FmeTxtClsReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Fme_Setting_Mc.btn_close_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_FmeTxtUpdSts();
}
