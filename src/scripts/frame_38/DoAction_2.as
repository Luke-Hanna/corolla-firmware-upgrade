function fc_btn_UsvSetRptFldPressHdlr()
{
   MFExt.command(BID_USBSET_REPFOLDER);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Usv_Setting_Mc.btn_RepeatFolder_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Usv_Setting_Mc.btn_RepeatFolder_mc.gotoAndStop(_global.nBtnPress);
   _root.Usv_Setting_Mc.btn_RepeatFolder_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_UsvSetRptFldReleaseHdlr",null);
   _root.tsw_inp = _root.Usv_Setting_Mc.btn_RepeatFolder_mc;
}
function fc_btn_UsvSetRptFldReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Usv_Setting_Mc.btn_RepeatFolder_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_UsvSet1UpdSts();
}
function fc_btn_UsvSetRptFilPressHdlr()
{
   MFExt.command(BID_USBSET_REPFILE);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Usv_Setting_Mc.btn_file_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Usv_Setting_Mc.btn_file_mc.gotoAndStop(_global.nBtnPress);
   _root.Usv_Setting_Mc.btn_file_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_UsvSetRptFilReleaseHdlr",null);
   _root.tsw_inp = _root.Usv_Setting_Mc.btn_file_mc;
}
function fc_btn_UsvSetRptFilReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Usv_Setting_Mc.btn_file_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_UsvSet1UpdSts();
}
function fc_btn_UsvSetRptOffPressHdlr()
{
   MFExt.command(BID_USBSET_REPOFF);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Usv_Setting_Mc.btn_RepeatOff_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Usv_Setting_Mc.btn_RepeatOff_mc.gotoAndStop(_global.nBtnPress);
   _root.Usv_Setting_Mc.btn_RepeatOff_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_UsvSetRptOffReleaseHdlr",null);
   _root.tsw_inp = _root.Usv_Setting_Mc.btn_RepeatOff_mc;
}
function fc_btn_UsvSetRptOffReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Usv_Setting_Mc.btn_RepeatOff_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_UsvSet1UpdSts();
}
function fc_btn_UsvSetRandAllPressHdlr()
{
   MFExt.command(BID_USBSET_RANDMEDIA);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Usv_Setting_Mc.btn_media_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Usv_Setting_Mc.btn_media_mc.gotoAndStop(_global.nBtnPress);
   _root.Usv_Setting_Mc.btn_media_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_UsvSetRandAllReleaseHdlr",null);
   _root.tsw_inp = _root.Usv_Setting_Mc.btn_media_mc;
}
function fc_btn_UsvSetRandAllReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Usv_Setting_Mc.btn_media_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_UsvSet1UpdSts();
}
function fc_btn_UsvSetRandFldPressHdlr()
{
   MFExt.command(BID_USBSET_RANDSONG);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Usv_Setting_Mc.btn_RandomFolder_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Usv_Setting_Mc.btn_RandomFolder_mc.gotoAndStop(_global.nBtnPress);
   _root.Usv_Setting_Mc.btn_RandomFolder_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_UsvSetRandFldReleaseHdlr",null);
   _root.tsw_inp = _root.Usv_Setting_Mc.btn_RandomFolder_mc;
}
function fc_btn_UsvSetRandFldReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Usv_Setting_Mc.btn_RandomFolder_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_UsvSet1UpdSts();
}
function fc_btn_UsvSetRandOffPressHdlr()
{
   MFExt.command(BID_USBSET_RANDOFF);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Usv_Setting_Mc.btn_RandomOff_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Usv_Setting_Mc.btn_RandomOff_mc.gotoAndStop(_global.nBtnPress);
   _root.Usv_Setting_Mc.btn_RandomOff_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_UsvSetRandOffReleaseHdlr",null);
   _root.tsw_inp = _root.Usv_Setting_Mc.btn_RandomOff_mc;
}
function fc_btn_UsvSetRandOffReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Usv_Setting_Mc.btn_RandomOff_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_UsvSet1UpdSts();
}
function fc_btn_UsvSetAspPressHdlr()
{
   MFExt.command(BID_USBSET_ASPECTSET);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Usv_Setting_Mc.btn_aspect_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Usv_Setting_Mc.btn_aspect_mc.gotoAndStop(_global.nBtnPress);
   _root.Usv_Setting_Mc.btn_aspect_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_UsvSetAspReleaseHdlr",null);
   _root.tsw_inp = _root.Usv_Setting_Mc.btn_aspect_mc;
}
function fc_btn_UsvSetAspReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Usv_Setting_Mc.btn_aspect_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_UsvSet1UpdSts();
}
function fc_btn_UsvSetAudPressHdlr()
{
   MFExt.command(BID_USBSET_AUDIOSET);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Usv_Setting_Mc.btn_audio_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Usv_Setting_Mc.btn_audio_mc.gotoAndStop(_global.nBtnPress);
   _root.Usv_Setting_Mc.btn_audio_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_UsvSetAudReleaseHdlr",null);
   _root.tsw_inp = _root.Usv_Setting_Mc.btn_audio_mc;
}
function fc_btn_UsvSetAudReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Usv_Setting_Mc.btn_audio_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_UsvSet1UpdSts();
}
function fc_btn_UsvSetSubPressHdlr()
{
   MFExt.command(BID_USBSET_SUBTITLESET);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Usv_Setting_Mc.btn_subtitle_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Usv_Setting_Mc.btn_subtitle_mc.gotoAndStop(_global.nBtnPress);
   _root.Usv_Setting_Mc.btn_subtitle_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_UsvSetSubReleaseHdlr",null);
   _root.tsw_inp = _root.Usv_Setting_Mc.btn_subtitle_mc;
}
function fc_btn_UsvSetSubReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Usv_Setting_Mc.btn_subtitle_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_UsvSet1UpdSts();
}
function fc_btn_UsvSetNmlPressHdlr()
{
   MFExt.command(BID_USBSET_NORMAL);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Usv_Setting_Mc.btn_normal_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Usv_Setting_Mc.btn_normal_mc.gotoAndStop(_global.nBtnPress);
   _root.Usv_Setting_Mc.btn_normal_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_UsvSetNmlReleaseHdlr",null);
   _root.tsw_inp = _root.Usv_Setting_Mc.btn_normal_mc;
}
function fc_btn_UsvSetNmlReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Usv_Setting_Mc.btn_normal_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_UsvSet2UpdSts();
}
function fc_btn_UsvSetWid1PressHdlr()
{
   MFExt.command(BID_USBSET_WIDE1);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Usv_Setting_Mc.btn_zoom_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Usv_Setting_Mc.btn_zoom_mc.gotoAndStop(_global.nBtnPress);
   _root.Usv_Setting_Mc.btn_zoom_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_UsvSetWid1ReleaseHdlr",null);
   _root.tsw_inp = _root.Usv_Setting_Mc.btn_zoom_mc;
}
function fc_btn_UsvSetWid1ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Usv_Setting_Mc.btn_zoom_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_UsvSet2UpdSts();
}
function fc_btn_UsvSetWid2PressHdlr()
{
   MFExt.command(BID_USBSET_WIDE2);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Usv_Setting_Mc.btn_wide2_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Usv_Setting_Mc.btn_wide2_mc.gotoAndStop(_global.nBtnPress);
   _root.Usv_Setting_Mc.btn_wide2_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_UsvSetWid2ReleaseHdlr",null);
   _root.tsw_inp = _root.Usv_Setting_Mc.btn_wide2_mc;
}
function fc_btn_UsvSetWid2ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Usv_Setting_Mc.btn_wide2_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_UsvSet2UpdSts();
}
function fc_btn_UsvSetChgAudPressHdlr()
{
   MFExt.command(BID_USBSET_CHGAUDIO);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Usv_Setting_Mc.btn_ChangeAudio_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Usv_Setting_Mc.btn_ChangeAudio_mc.gotoAndStop(_global.nBtnPress);
   _root.Usv_Setting_Mc.btn_ChangeAudio_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_UsvSetChgAudReleaseHdlr",null);
   _root.tsw_inp = _root.Usv_Setting_Mc.btn_ChangeAudio_mc;
}
function fc_btn_UsvSetChgAudReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Usv_Setting_Mc.btn_ChangeAudio_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_UsvSet3UpdSts();
}
function fc_btn_UsvSetChgSubPressHdlr()
{
   MFExt.command(BID_USBSET_CHGSUBTITLE);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Usv_Setting_Mc.btn_ChangeSubtitle_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Usv_Setting_Mc.btn_ChangeSubtitle_mc.gotoAndStop(_global.nBtnPress);
   _root.Usv_Setting_Mc.btn_ChangeSubtitle_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_UsvSetChgSubReleaseHdlr",null);
   _root.tsw_inp = _root.Usv_Setting_Mc.btn_ChangeSubtitle_mc;
}
function fc_btn_UsvSetChgSubReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Usv_Setting_Mc.btn_ChangeSubtitle_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_UsvSet4UpdSts();
}
function fc_btn_UsvSetSubOffPressHdlr()
{
   MFExt.command(BID_USBSET_SUBTITLEOFF);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Usv_Setting_Mc.btn_SubtitleOff_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Usv_Setting_Mc.btn_SubtitleOff_mc.gotoAndStop(_global.nBtnPress);
   _root.Usv_Setting_Mc.btn_SubtitleOff_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_UsvSetSubOffReleaseHdlr",null);
   _root.tsw_inp = _root.Usv_Setting_Mc.btn_SubtitleOff_mc;
}
function fc_btn_UsvSetSubOffReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Usv_Setting_Mc.btn_SubtitleOff_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_UsvSet4UpdSts();
}
function fc_btn_UsvSetBckPressHdlr()
{
   MFExt.command(BID_USBSET_BACK);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Usv_Setting_Mc.btn_back_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Usv_Setting_Mc.btn_back_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_UsvSetBckReleaseHdlr",null);
   _root.tsw_inp = _root.Usv_Setting_Mc.btn_back_mc;
}
function fc_btn_UsvSetBckReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Usv_Setting_Mc.btn_back_mc.tdn == ON)
   {
      return undefined;
   }
   switch(nCurrentMode)
   {
      case N_MODE_SETUSV1:
         fc_com_UsvSet1UpdSts();
         return;
      case N_MODE_SETUSV2:
         fc_com_UsvSet2UpdSts();
         return;
      case N_MODE_SETUSV3:
         fc_com_UsvSet3UpdSts();
         return;
      case N_MODE_SETUSV4:
         fc_com_UsvSet4UpdSts();
         return;
      default:
         return;
   }
}
function fc_btn_UsvSetSmlWinPressHdlr()
{
   MFExt.command(BID_USB_SMALLWINDOW);
}
