function fc_btn_IpvSetAspPressHdlr()
{
   MFExt.command(BID_IPDSET_ASPECT);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Ipv_Setting_Mc.btn_aspect_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Ipv_Setting_Mc.btn_aspect_mc.gotoAndStop(_global.nBtnPress);
   _root.Ipv_Setting_Mc.btn_aspect_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_IpvSetAspReleaseHdlr",null);
   _root.tsw_inp = _root.Ipv_Setting_Mc.btn_aspect_mc;
}
function fc_btn_IpvSetAspReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Ipv_Setting_Mc.btn_aspect_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_IpvSet1UpdSts();
}
function fc_btn_IpvSetNmlPressHdlr()
{
   MFExt.command(BID_IPDSET_NORMAL);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Ipv_Setting_Mc.btn_normal_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Ipv_Setting_Mc.btn_normal_mc.gotoAndStop(_global.nBtnPress);
   _root.Ipv_Setting_Mc.btn_normal_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_IpvSetNmlReleaseHdlr",null);
   _root.tsw_inp = _root.Ipv_Setting_Mc.btn_normal_mc;
}
function fc_btn_IpvSetNmlReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Ipv_Setting_Mc.btn_normal_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_IpvSet2UpdSts();
}
function fc_btn_IpvSetWid1PressHdlr()
{
   MFExt.command(BID_IPDSET_WIDE1);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Usv_Setting_Mc.btn_wide1_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Ipv_Setting_Mc.btn_wide1_mc.gotoAndStop(_global.nBtnPress);
   _root.Ipv_Setting_Mc.btn_wide1_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_IpvSetWid1ReleaseHdlr",null);
   _root.tsw_inp = _root.Ipv_Setting_Mc.btn_wide1_mc;
}
function fc_btn_IpvSetWid1ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Usv_Setting_Mc.btn_wide1_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_IpvSet2UpdSts();
}
function fc_btn_IpvSetWid2PressHdlr()
{
   MFExt.command(BID_IPDSET_WIDE2);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Usv_Setting_Mc.btn_wide2_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Ipv_Setting_Mc.btn_wide2_mc.gotoAndStop(_global.nBtnPress);
   _root.Ipv_Setting_Mc.btn_wide2_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_IpvSetWid2ReleaseHdlr",null);
   _root.tsw_inp = _root.Ipv_Setting_Mc.btn_wide2_mc;
}
function fc_btn_IpvSetWid2ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Ipv_Setting_Mc.btn_wide2_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_IpvSet2UpdSts();
}
function fc_btn_IpvSetBckPressHdlr()
{
   MFExt.command(BID_IPDSET_BACK);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Ipv_Setting_Mc.btn_back_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Ipv_Setting_Mc.btn_back_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_IpvSetBckReleaseHdlr",null);
   _root.tsw_inp = _root.Ipv_Setting_Mc.btn_back_mc;
}
function fc_btn_IpvSetBckReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Ipv_Setting_Mc.btn_back_mc.tdn == ON)
   {
      return undefined;
   }
   switch(nCurrentMode)
   {
      case N_MODE_SETIPV1:
         fc_com_IpvSet1UpdSts();
         return;
      case N_MODE_SETIPV2:
         fc_com_IpvSet2UpdSts();
         return;
      default:
         return;
   }
}
