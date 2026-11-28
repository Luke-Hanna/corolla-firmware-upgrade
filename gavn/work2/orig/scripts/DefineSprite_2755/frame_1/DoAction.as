function fc_mcp_SelectChgCol(col)
{
   this.btn_sel_mc.gotoAndStop(col);
   if(_root.Usb_All_Mc.btn_sel_mc._currentframe == _global.nBtnSelect)
   {
      _root.Usb_All_Mc.btn_sel_mc.btn_text.textColor = 0;
   }
   else if(_root.Usb_All_Mc.btn_sel_mc._currentframe == _global.nBtnTdown)
   {
      _root.Usb_All_Mc.btn_sel_mc.btn_text.textColor = 16777215;
   }
   else
   {
      _root.Usb_All_Mc.btn_sel_mc.btn_text.textColor = 16777215;
   }
}
function fc_mcp_VideoMusicChgCol(col)
{
   this.btn_MusicVideo_mc.gotoAndStop(col);
   if(_root.Usb_All_Mc.btn_MusicVideo_mc._currentframe == _global.nBtnSelect)
   {
      _root.Usb_All_Mc.btn_MusicVideo_mc.btn_text.textColor = 0;
   }
   else if(_root.Usb_All_Mc.btn_MusicVideo_mc._currentframe == _global.nBtnTdown)
   {
      _root.Usb_All_Mc.btn_MusicVideo_mc.btn_text.textColor = 16777215;
   }
   else
   {
      _root.Usb_All_Mc.btn_MusicVideo_mc.btn_text.textColor = 16777215;
   }
}
function fc_mcp_MusicChgCol(col)
{
   this.btn_music_mc.gotoAndStop(col);
   if(_root.Usb_All_Mc.btn_music_mc._currentframe == _global.nBtnSelect)
   {
      _root.Usb_All_Mc.btn_music_mc.btn_text.textColor = 0;
   }
   else if(_root.Usb_All_Mc.btn_music_mc._currentframe == _global.nBtnTdown)
   {
      _root.Usb_All_Mc.btn_music_mc.btn_text.textColor = 16777215;
   }
   else
   {
      _root.Usb_All_Mc.btn_music_mc.btn_text.textColor = 16777215;
   }
}
function fc_mcp_PrefenceChgCol(col)
{
   this.btn_prefence_mc.gotoAndStop(col);
   if(_root.Usb_All_Mc.btn_prefence_mc._currentframe == _global.nBtnSelect)
   {
      _root.Usb_All_Mc.btn_prefence_mc.btn_text.textColor = 0;
   }
   else if(_root.Usb_All_Mc.btn_prefence_mc._currentframe == _global.nBtnTdown)
   {
      _root.Usb_All_Mc.btn_prefence_mc.btn_text.textColor = 16777215;
   }
   else
   {
      _root.Usb_All_Mc.btn_prefence_mc.btn_text.textColor = 16777215;
   }
}
function SelectAllUsbMode(Mode)
{
   switch(Mode)
   {
      case 1:
         this.gotoAndStop("MUSIC_TOP");
         return;
      case 2:
         this.gotoAndStop("VIDEO_TOP");
         return;
      case 3:
         this.gotoAndStop("MUSIC_LIST");
         return;
      case 4:
         this.gotoAndStop("VIDEO_LIST");
         return;
      case 5:
         this.gotoAndStop("FULL_SCREEN");
         return;
      case 6:
         this.gotoAndStop("BASIC_SETTING");
         return;
      case 7:
         this.gotoAndStop("SCREEN_SIZE");
         return;
      case 8:
         this.gotoAndStop("VOICE_SETTING");
         return;
      case 9:
         this.gotoAndStop("TITLE_SETTING");
         return;
      default:
         return;
   }
}
stop();
