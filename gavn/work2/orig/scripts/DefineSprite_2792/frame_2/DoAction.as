function fc_mcp_UsbAudioSetChangeAudioChgCol(col)
{
   this.btn_ChangeAudio_mc.gotoAndStop(col);
   if(_root.Usb_Setting_Mc.btn_ChangeAudio_mc._currentframe == _global.nBtnSelect)
   {
      _root.Usb_Setting_Mc.btn_ChangeAudio_mc.btn_text.textColor = 0;
   }
   else if(_root.Usb_Setting_Mc.btn_ChangeAudio_mc._currentframe == _global.nBtnTdown)
   {
      _root.Usb_Setting_Mc.btn_ChangeAudio_mc.btn_text.textColor = 16777215;
   }
   else
   {
      _root.Usb_Setting_Mc.btn_ChangeAudio_mc.btn_text.textColor = 16777215;
   }
}
function fc_mcp_UsbAudioSetCloseChgCol(col)
{
   this.btn_close_mc.gotoAndStop(col);
}
stop();
