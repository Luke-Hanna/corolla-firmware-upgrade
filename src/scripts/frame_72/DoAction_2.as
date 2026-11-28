function fc_btn_HfpDtlBckPressHdlr()
{
   MFExt.command(BID_BTHFDTL_BACK);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfDtl_Mc.btn_back_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfDtl_Mc.btn_back_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_HfpDtlBckReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfDtl_Mc.btn_back_mc;
}
function fc_btn_HfpDtlBckReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfDtl_Mc.btn_back_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_HfDtlUpdBtn();
   fc_com_HfDtlUpdSts();
}
function fc_btn_HfpDtlHedtPressHdlr()
{
   MFExt.command(BID_BTHFDTL_HEDDUNIT,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfDtl_Mc.btn_headunit_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfDtl_Mc.btn_headunit_mc.gotoAndStop(_global.nBtnPress);
   _root.All_HfDtl_Mc.btn_headunit_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_HfpDtlHedtReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfDtl_Mc.btn_headunit_mc;
}
function fc_btn_HfpDtlHedtReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfDtl_Mc.btn_headunit_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_HfDtlUpdBtn();
   fc_com_HfDtlUpdSts();
}
function fc_btn_HfpDtlDevPressHdlr()
{
   MFExt.command(BID_BTHFDTL_DEVICE,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfDtl_Mc.btn_device_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfDtl_Mc.btn_device_mc.gotoAndStop(_global.nBtnPress);
   _root.All_HfDtl_Mc.btn_device_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   if(Number(bf_sts_com.STUP_COM_DSPLNG) == M_SET_LNG_FRN_NA)
   {
      _root.All_HfDtl_Mc.btn_device_mc.mullan_mc.gotoAndStop(2);
   }
   else
   {
      _root.All_HfDtl_Mc.btn_device_mc.mullan_mc.gotoAndStop(1);
   }
   _root.startBtnInterval(this,"fc_btn_HfpDtlDevReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfDtl_Mc.btn_device_mc;
}
function fc_btn_HfpDtlDevReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfDtl_Mc.btn_device_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_HfDtlUpdBtn();
   fc_com_HfDtlUpdSts();
}
function fc_btn_HfpDtlDefaultPressHdlr()
{
   MFExt.command(BID_BTHFDTL_INITIALIZE,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfDtl_Mc.btn_default_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfDtl_Mc.btn_default_mc.gotoAndStop(_global.nBtnPress);
   _root.All_HfDtl_Mc.btn_default_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_HfpDtlDefaultReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfDtl_Mc.btn_default_mc;
}
function fc_btn_HfpDtlDefaultReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfDtl_Mc.btn_default_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_HfDtlUpdBtn();
   fc_com_HfDtlUpdSts();
}
