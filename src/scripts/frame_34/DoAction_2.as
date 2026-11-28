function fc_btn_UsbSetRptFldPressHdlr()
{
   MFExt.command(BID_USBSET_REPFOLDER);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Usb_Setting_Mc.btn_RepeatFolder_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Usb_Setting_Mc.btn_RepeatFolder_mc.gotoAndStop(_global.nBtnPress);
   _root.Usb_Setting_Mc.btn_RepeatFolder_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_UsbSetRptFldReleaseHdlr",null);
   _root.tsw_inp = _root.Usb_Setting_Mc.btn_RepeatFolder_mc;
}
function fc_btn_UsbSetRptFldReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Usb_Setting_Mc.btn_RepeatFolder_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_UsbSetUpdSts();
}
function fc_btn_UsbSetRptFilPressHdlr()
{
   MFExt.command(BID_USBSET_REPFILE);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Usb_Setting_Mc.btn_file_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Usb_Setting_Mc.btn_file_mc.gotoAndStop(_global.nBtnPress);
   _root.Usb_Setting_Mc.btn_file_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_UsbSetRptFilReleaseHdlr",null);
   _root.tsw_inp = _root.Usb_Setting_Mc.btn_file_mc;
}
function fc_btn_UsbSetRptFilReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Usb_Setting_Mc.btn_file_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_UsbSetUpdSts();
}
function fc_btn_UsbSetRptOffPressHdlr()
{
   MFExt.command(BID_USBSET_REPOFF);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Usb_Setting_Mc.btn_RepeatOff_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Usb_Setting_Mc.btn_RepeatOff_mc.gotoAndStop(_global.nBtnPress);
   _root.Usb_Setting_Mc.btn_RepeatOff_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_UsbSetRptOffReleaseHdlr",null);
   _root.tsw_inp = _root.Usb_Setting_Mc.btn_RepeatOff_mc;
}
function fc_btn_UsbSetRptOffReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Usb_Setting_Mc.btn_RepeatOff_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_UsbSetUpdSts();
}
function fc_btn_UsbSetRandAllPressHdlr()
{
   MFExt.command(BID_USBSET_RANDMEDIA);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Usb_Setting_Mc.btn_media_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Usb_Setting_Mc.btn_media_mc.gotoAndStop(_global.nBtnPress);
   _root.Usb_Setting_Mc.btn_media_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_UsbSetRandAllReleaseHdlr",null);
   _root.tsw_inp = _root.Usb_Setting_Mc.btn_media_mc;
}
function fc_btn_UsbSetRandAllReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Usb_Setting_Mc.btn_media_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_UsbSetUpdSts();
}
function fc_btn_UsbSetRandFldPressHdlr()
{
   MFExt.command(BID_USBSET_RANDSONG);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Usb_Setting_Mc.btn_RandomFolder_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Usb_Setting_Mc.btn_RandomFolder_mc.gotoAndStop(_global.nBtnPress);
   _root.Usb_Setting_Mc.btn_RandomFolder_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_UsbSetRandFldReleaseHdlr",null);
   _root.tsw_inp = _root.Usb_Setting_Mc.btn_RandomFolder_mc;
}
function fc_btn_UsbSetRandFldReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Usb_Setting_Mc.btn_RandomFolder_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_UsbSetUpdSts();
}
function fc_btn_UsbSetRandOffPressHdlr()
{
   MFExt.command(BID_USBSET_RANDOFF);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Usb_Setting_Mc.btn_RandomOff_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Usb_Setting_Mc.btn_RandomOff_mc.gotoAndStop(_global.nBtnPress);
   _root.Usb_Setting_Mc.btn_RandomOff_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_UsbSetRandOffReleaseHdlr",null);
   _root.tsw_inp = _root.Usb_Setting_Mc.btn_RandomOff_mc;
}
function fc_btn_UsbSetRandOffReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Usb_Setting_Mc.btn_RandomOff_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_UsbSetUpdSts();
}
function fc_btn_UsbSetBckPressHdlr()
{
   MFExt.command(BID_USBSET_BACK);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Usb_Setting_Mc.btn_close_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Usb_Setting_Mc.btn_close_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_UsbSetBckReleaseHdlr",null);
   _root.tsw_inp = _root.Usb_Setting_Mc.btn_close_mc;
}
function fc_btn_UsbSetBckReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Usb_Setting_Mc.btn_close_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_UsbSetUpdSts();
}
