function fc_mcp_UsbSubtitleSetChangeSubtitleChgCol(col)
{
   this.btn_ChangeSubtitle_mc.gotoAndStop(col);
   if(_root.Usb_Setting_Mc.btn_ChangeSubtitle_mc._currentframe == _global.nBtnSelect)
   {
      _root.Usb_Setting_Mc.btn_ChangeSubtitle_mc.btn_text.textColor = 0;
   }
   else if(_root.Usb_Setting_Mc.btn_ChangeSubtitle_mc._currentframe == _global.nBtnTdown)
   {
      _root.Usb_Setting_Mc.btn_ChangeSubtitle_mc.btn_text.textColor = 16777215;
   }
   else
   {
      _root.Usb_Setting_Mc.btn_ChangeSubtitle_mc.btn_text.textColor = 16777215;
   }
}
function fc_mcp_UsbSubtitleSetSubtitleOffChgCol(col)
{
   this.btn_SubtitleOff_mc.gotoAndStop(col);
   if(_root.Usb_Setting_Mc.btn_SubtitleOff_mc._currentframe == _global.nBtnSelect)
   {
      _root.Usb_Setting_Mc.btn_SubtitleOff_mc.btn_text.textColor = 0;
   }
   else if(_root.Usb_Setting_Mc.btn_SubtitleOff_mc._currentframe == _global.nBtnTdown)
   {
      _root.Usb_Setting_Mc.btn_SubtitleOff_mc.btn_text.textColor = 16777215;
   }
   else
   {
      _root.Usb_Setting_Mc.btn_SubtitleOff_mc.btn_text.textColor = 16777215;
   }
}
function fc_mcp_UsbSubtitleSetCloseChgCol(col)
{
   this.btn_close_mc.gotoAndStop(col);
}
stop();
