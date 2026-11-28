function fc_com_UsvSet1SetHdlr()
{
   _root.Usv_Setting_Mc.btn_RepeatFolder_mc.onPress = fc_btn_UsvSetRptFldPressHdlr;
   _root.Usv_Setting_Mc.btn_RepeatFolder_mc.onRelease = fc_btn_UsvSetRptFldReleaseHdlr;
   _root.Usv_Setting_Mc.btn_RepeatFolder_mc.onReleaseOutside = fc_btn_UsvSetRptFldReleaseHdlr;
   _root.Usv_Setting_Mc.btn_RepeatFolder_mc.tdn = OFF;
   _root.Usv_Setting_Mc.btn_file_mc.onPress = fc_btn_UsvSetRptFilPressHdlr;
   _root.Usv_Setting_Mc.btn_file_mc.onRelease = fc_btn_UsvSetRptFilReleaseHdlr;
   _root.Usv_Setting_Mc.btn_file_mc.onReleaseOutside = fc_btn_UsvSetRptFilReleaseHdlr;
   _root.Usv_Setting_Mc.btn_file_mc.tdn = OFF;
   _root.Usv_Setting_Mc.btn_RepeatOff_mc.onPress = fc_btn_UsvSetRptOffPressHdlr;
   _root.Usv_Setting_Mc.btn_RepeatOff_mc.onRelease = fc_btn_UsvSetRptOffReleaseHdlr;
   _root.Usv_Setting_Mc.btn_RepeatOff_mc.onReleaseOutside = fc_btn_UsvSetRptOffReleaseHdlr;
   _root.Usv_Setting_Mc.btn_RepeatOff_mc.tdn = OFF;
   _root.Usv_Setting_Mc.btn_media_mc.onPress = fc_btn_UsvSetRandAllPressHdlr;
   _root.Usv_Setting_Mc.btn_media_mc.onRelease = fc_btn_UsvSetRandAllReleaseHdlr;
   _root.Usv_Setting_Mc.btn_media_mc.onReleaseOutside = fc_btn_UsvSetRandAllReleaseHdlr;
   _root.Usv_Setting_Mc.btn_media_mc.tdn = OFF;
   _root.Usv_Setting_Mc.btn_RandomFolder_mc.onPress = fc_btn_UsvSetRandFldPressHdlr;
   _root.Usv_Setting_Mc.btn_RandomFolder_mc.onRelease = fc_btn_UsvSetRandFldReleaseHdlr;
   _root.Usv_Setting_Mc.btn_RandomFolder_mc.onReleaseOutside = fc_btn_UsvSetRandFldReleaseHdlr;
   _root.Usv_Setting_Mc.btn_RandomFolder_mc.tdn = OFF;
   _root.Usv_Setting_Mc.btn_RandomOff_mc.onPress = fc_btn_UsvSetRandOffPressHdlr;
   _root.Usv_Setting_Mc.btn_RandomOff_mc.onRelease = fc_btn_UsvSetRandOffReleaseHdlr;
   _root.Usv_Setting_Mc.btn_RandomOff_mc.onReleaseOutside = fc_btn_UsvSetRandOffReleaseHdlr;
   _root.Usv_Setting_Mc.btn_RandomOff_mc.tdn = OFF;
   _root.Usv_Setting_Mc.btn_aspect_mc.onPress = fc_btn_UsvSetAspPressHdlr;
   _root.Usv_Setting_Mc.btn_aspect_mc.onRelease = fc_btn_UsvSetAspReleaseHdlr;
   _root.Usv_Setting_Mc.btn_aspect_mc.onReleaseOutside = fc_btn_UsvSetAspReleaseHdlr;
   _root.Usv_Setting_Mc.btn_aspect_mc.tdn = OFF;
   _root.Usv_Setting_Mc.btn_audio_mc.onPress = fc_btn_UsvSetAudPressHdlr;
   _root.Usv_Setting_Mc.btn_audio_mc.onRelease = fc_btn_UsvSetAudReleaseHdlr;
   _root.Usv_Setting_Mc.btn_audio_mc.onReleaseOutside = fc_btn_UsvSetAudReleaseHdlr;
   _root.Usv_Setting_Mc.btn_audio_mc.tdn = OFF;
   _root.Usv_Setting_Mc.btn_subtitle_mc.onPress = fc_btn_UsvSetSubPressHdlr;
   _root.Usv_Setting_Mc.btn_subtitle_mc.onRelease = fc_btn_UsvSetSubReleaseHdlr;
   _root.Usv_Setting_Mc.btn_subtitle_mc.onReleaseOutside = fc_btn_UsvSetSubReleaseHdlr;
   _root.Usv_Setting_Mc.btn_subtitle_mc.tdn = OFF;
   _root.Usv_Setting_Mc.btn_back_mc.onPress = fc_btn_UsvSetBckPressHdlr;
   _root.Usv_Setting_Mc.btn_back_mc.onRelease = fc_btn_UsvSetBckReleaseHdlr;
   _root.Usv_Setting_Mc.btn_back_mc.onReleaseOutside = fc_btn_UsvSetBckReleaseHdlr;
   _root.Usv_Setting_Mc.btn_back_mc.tdn = OFF;
   _root.Usv_Setting_Mc.non_mc.onPress = fc_btn_NonPressHdlr;
}
function fc_com_UsvSet1DelHdlr()
{
   _root.tsw_inp = null;
   delete _root.Usv_Setting_Mc.btn_RepeatFolder_mc.onPress;
   delete _root.Usv_Setting_Mc.btn_RepeatFolder_mc.onRelease;
   delete _root.Usv_Setting_Mc.btn_RepeatFolder_mc.onReleaseOutside;
   delete _root.Usv_Setting_Mc.btn_file_mc.onPress;
   delete _root.Usv_Setting_Mc.btn_file_mc.onRelease;
   delete _root.Usv_Setting_Mc.btn_file_mc.onReleaseOutside;
   delete _root.Usv_Setting_Mc.btn_RepeatOff_mc.onPress;
   delete _root.Usv_Setting_Mc.btn_RepeatOff_mc.onRelease;
   delete _root.Usv_Setting_Mc.btn_RepeatOff_mc.onReleaseOutside;
   delete _root.Usv_Setting_Mc.btn_media_mc.onPress;
   delete _root.Usv_Setting_Mc.btn_media_mc.onRelease;
   delete _root.Usv_Setting_Mc.btn_media_mc.onReleaseOutside;
   delete _root.Usv_Setting_Mc.btn_RandomFolder_mc.onPress;
   delete _root.Usv_Setting_Mc.btn_RandomFolder_mc.onRelease;
   delete _root.Usv_Setting_Mc.btn_RandomFolder_mc.onReleaseOutside;
   delete _root.Usv_Setting_Mc.btn_RandomOff_mc.onPress;
   delete _root.Usv_Setting_Mc.btn_RandomOff_mc.onRelease;
   delete _root.Usv_Setting_Mc.btn_RandomOff_mc.onReleaseOutside;
   delete _root.Usv_Setting_Mc.btn_aspect_mc.onPress;
   delete _root.Usv_Setting_Mc.btn_aspect_mc.onRelease;
   delete _root.Usv_Setting_Mc.btn_aspect_mc.onReleaseOutside;
   delete _root.Usv_Setting_Mc.btn_audio_mc.onPress;
   delete _root.Usv_Setting_Mc.btn_audio_mc.onRelease;
   delete _root.Usv_Setting_Mc.btn_audio_mc.onReleaseOutside;
   delete _root.Usv_Setting_Mc.btn_subtitle_mc.onPress;
   delete _root.Usv_Setting_Mc.btn_subtitle_mc.onRelease;
   delete _root.Usv_Setting_Mc.btn_subtitle_mc.onReleaseOutside;
   delete _root.Usv_Setting_Mc.btn_back_mc.onPress;
   delete _root.Usv_Setting_Mc.btn_back_mc.onRelease;
   delete _root.Usv_Setting_Mc.btn_back_mc.onReleaseOutside;
   delete _root.Usv_Setting_Mc.non_mc.onPress;
}
function fc_com_UsvSet1UpdSts()
{
   fc_com_SetBtn(_root.Usv_Setting_Mc.btn_RepeatFolder_mc,Number(bf_sts_UsvSet1.STUP_USVSET1_BTN_RPTFLD));
   fc_com_SetBtn(_root.Usv_Setting_Mc.btn_file_mc,Number(bf_sts_UsvSet1.STUP_USVSET1_BTN_RPTFIL));
   fc_com_SetBtn(_root.Usv_Setting_Mc.btn_RepeatOff_mc,Number(bf_sts_UsvSet1.STUP_USVSET1_BTN_RPTOFF));
   fc_com_SetBtn(_root.Usv_Setting_Mc.btn_media_mc,Number(bf_sts_UsvSet1.STUP_USVSET1_BTN_RANDALL));
   fc_com_SetBtn(_root.Usv_Setting_Mc.btn_RandomFolder_mc,Number(bf_sts_UsvSet1.STUP_USVSET1_BTN_RANDFLD));
   fc_com_SetBtn(_root.Usv_Setting_Mc.btn_RandomOff_mc,Number(bf_sts_UsvSet1.STUP_USVSET1_BTN_RANDOFF));
   fc_com_SetBtn(_root.Usv_Setting_Mc.btn_aspect_mc,Number(bf_sts_UsvSet1.STUP_USVSET1_BTN_ASPECT));
   fc_com_SetBtn(_root.Usv_Setting_Mc.btn_audio_mc,Number(bf_sts_UsvSet1.STUP_USVSET1_BTN_AUDIO));
   if(Number(bf_sts_UsvSet1.STUP_USVSET1_BTN_AUDIO) == DRW_BTNATR_NONE)
   {
      _root.Usv_Setting_Mc.SkinChg_audio_mc.gotoAndStop(1);
   }
   else
   {
      _root.Usv_Setting_Mc.SkinChg_audio_mc.gotoAndStop(2);
   }
   fc_com_SetBtn(_root.Usv_Setting_Mc.btn_subtitle_mc,Number(bf_sts_UsvSet1.STUP_USVSET1_BTN_SUBTTL));
   if(Number(bf_sts_UsvSet1.STUP_USVSET1_BTN_SUBTTL) == DRW_BTNATR_NONE)
   {
      _root.Usv_Setting_Mc.SkinChg_subtitle_mc.gotoAndStop(1);
   }
   else
   {
      _root.Usv_Setting_Mc.SkinChg_subtitle_mc.gotoAndStop(2);
   }
   fc_com_SetBtn(_root.Usv_Setting_Mc.btn_back_mc,Number(bf_sts_UsvSet1.STUP_USVSET1_BTN_BACK));
   _root.usvset_aspect_mc = fc_com_SkinClrBtnUpd(_root.usvset_aspect_mc,_root.Usv_Setting_Mc.SkinChg_aspect_mc,Number(bf_sts_UsvSet1.STUP_USVSET1_BTN_ASPECT));
   _root.usvset_audio_mc = fc_com_SkinClrBtnUpd(_root.usvset_audio_mc,_root.Usv_Setting_Mc.SkinChg_audio_mc,Number(bf_sts_UsvSet1.STUP_USVSET1_BTN_AUDIO));
   _root.usvset_subtitle_mc = fc_com_SkinClrBtnUpd(_root.usvset_subtitle_mc,_root.Usv_Setting_Mc.SkinChg_subtitle_mc,Number(bf_sts_UsvSet1.STUP_USVSET1_BTN_SUBTTL));
   _root.Usv_Setting_Mc.btn_RepeatFolder_mc.btn_text.text = bf_sts_UsvSet1.STUP_USVSET1_STR_BTNRPTFLD;
   _root.Usv_Setting_Mc.btn_file_mc.btn_text.text = bf_sts_UsvSet1.STUP_USVSET1_STR_BTNRPTFIL;
   _root.Usv_Setting_Mc.btn_RepeatOff_mc.btn_text.text = bf_sts_UsvSet1.STUP_USVSET1_STR_BTNRPTOFF;
   _root.Usv_Setting_Mc.btn_media_mc.btn_text.text = bf_sts_UsvSet1.STUP_USVSET1_STR_BTNRANDALL;
   _root.Usv_Setting_Mc.btn_RandomFolder_mc.btn_text.text = bf_sts_UsvSet1.STUP_USVSET1_STR_BTNRANDFLD;
   _root.Usv_Setting_Mc.btn_RandomOff_mc.btn_text.text = bf_sts_UsvSet1.STUP_USVSET1_STR_BTNRANDOFF;
   _root.Usv_Setting_Mc.btn_aspect_mc.btn_text.text = bf_sts_UsvSet1.STUP_USVSET1_STR_BTNASPECT;
   _root.Usv_Setting_Mc.btn_audio_mc.btn_text.text = bf_sts_UsvSet1.STUP_USVSET1_STR_BTNAUDIO;
   _root.Usv_Setting_Mc.btn_subtitle_mc.btn_text.text = bf_sts_UsvSet1.STUP_USVSET1_STR_BTNSUBTTL;
   _root.Usv_Setting_Mc.title_text.text = bf_sts_UsvSet1.STUP_USVSET1_STR_TTLBAS;
   _root.Usv_Setting_Mc.repeat_text.text = bf_sts_UsvSet1.STUP_USVSET1_STR_DSPRPT;
   _root.Usv_Setting_Mc.random_text.text = bf_sts_UsvSet1.STUP_USVSET1_STR_DSPRAND;
}
function fc_com_UsvSet2SetHdlr()
{
   _root.Usv_Setting_Mc.btn_normal_mc.onPress = fc_btn_UsvSetNmlPressHdlr;
   _root.Usv_Setting_Mc.btn_normal_mc.onRelease = fc_btn_UsvSetNmlReleaseHdlr;
   _root.Usv_Setting_Mc.btn_normal_mc.onReleaseOutside = fc_btn_UsvSetNmlReleaseHdlr;
   _root.Usv_Setting_Mc.btn_normal_mc.tdn = OFF;
   _root.Usv_Setting_Mc.btn_zoom_mc.onPress = fc_btn_UsvSetWid1PressHdlr;
   _root.Usv_Setting_Mc.btn_zoom_mc.onRelease = fc_btn_UsvSetWid1ReleaseHdlr;
   _root.Usv_Setting_Mc.btn_zoom_mc.onReleaseOutside = fc_btn_UsvSetWid1ReleaseHdlr;
   _root.Usv_Setting_Mc.btn_zoom_mc.tdn = OFF;
   _root.Usv_Setting_Mc.btn_back_mc.onPress = fc_btn_UsvSetBckPressHdlr;
   _root.Usv_Setting_Mc.btn_back_mc.onRelease = fc_btn_UsvSetBckReleaseHdlr;
   _root.Usv_Setting_Mc.btn_back_mc.onReleaseOutside = fc_btn_UsvSetBckReleaseHdlr;
   _root.Usv_Setting_Mc.btn_back_mc.tdn = OFF;
   _root.Usv_Setting_Mc.non_mc.onPress = fc_btn_NonPressHdlr;
}
function fc_com_UsvSet2DelHdlr()
{
   _root.tsw_inp = null;
   delete _root.Usv_Setting_Mc.btn_normal_mc.onPress;
   delete _root.Usv_Setting_Mc.btn_normal_mc.onRelease;
   delete _root.Usv_Setting_Mc.btn_normal_mc.onReleaseOutside;
   delete _root.Usv_Setting_Mc.btn_zoom_mc.onPress;
   delete _root.Usv_Setting_Mc.btn_zoom_mc.onRelease;
   delete _root.Usv_Setting_Mc.btn_zoom_mc.onReleaseOutside;
   delete _root.Usv_Setting_Mc.btn_back_mc.onPress;
   delete _root.Usv_Setting_Mc.btn_back_mc.onRelease;
   delete _root.Usv_Setting_Mc.btn_back_mc.onReleaseOutside;
   delete _root.Usv_Setting_Mc.non_mc.onPress;
}
function fc_com_UsvSet2UpdSts()
{
   fc_com_SetBtn(_root.Usv_Setting_Mc.btn_normal_mc,Number(bf_sts_UsvSet2.STUP_USVSET2_BTN_NORMAL));
   fc_com_SetBtn(_root.Usv_Setting_Mc.btn_zoom_mc,Number(bf_sts_UsvSet2.STUP_USVSET2_BTN_WIDE1));
   fc_com_SetBtn(_root.Usv_Setting_Mc.btn_back_mc,Number(bf_sts_UsvSet2.STUP_USVSET2_BTN_BACK));
   _root.Usv_Setting_Mc.btn_normal_mc.btn_text.text = bf_sts_UsvSet2.STUP_USVSET2_STR_BTNNORMAL;
   _root.Usv_Setting_Mc.btn_zoom_mc.btn_text.text = bf_sts_UsvSet2.STUP_USVSET2_STR_BTNWIDE1;
   _root.Usv_Setting_Mc.title_text.text = bf_sts_UsvSet2.STUP_USVSET2_STR_TTLBAS;
}
function fc_com_UsvSet3SetHdlr()
{
   _root.Usv_Setting_Mc.btn_ChangeAudio_mc.onPress = fc_btn_UsvSetChgAudPressHdlr;
   _root.Usv_Setting_Mc.btn_ChangeAudio_mc.onRelease = fc_btn_UsvSetChgAudReleaseHdlr;
   _root.Usv_Setting_Mc.btn_ChangeAudio_mc.onReleaseOutside = fc_btn_UsvSetChgAudReleaseHdlr;
   _root.Usv_Setting_Mc.btn_ChangeAudio_mc.tdn = OFF;
   _root.Usv_Setting_Mc.btn_back_mc.onPress = fc_btn_UsvSetBckPressHdlr;
   _root.Usv_Setting_Mc.btn_back_mc.onRelease = fc_btn_UsvSetBckReleaseHdlr;
   _root.Usv_Setting_Mc.btn_back_mc.onReleaseOutside = fc_btn_UsvSetBckReleaseHdlr;
   _root.Usv_Setting_Mc.btn_back_mc.tdn = OFF;
   _root.Usv_Setting_Mc.btn_SmlWin_mc.onPress = fc_btn_UsvSetSmlWinPressHdlr;
   _root.Usv_Setting_Mc.non_mc.onPress = fc_btn_NonPressHdlr;
}
function fc_com_UsvSet3DelHdlr()
{
   _root.tsw_inp = null;
   delete _root.Usv_Setting_Mc.btn_ChangeAudio_mc.onPress;
   delete _root.Usv_Setting_Mc.btn_ChangeAudio_mc.onRelease;
   delete _root.Usv_Setting_Mc.btn_ChangeAudio_mc.onReleaseOutside;
   delete _root.Usv_Setting_Mc.btn_back_mc.onPress;
   delete _root.Usv_Setting_Mc.btn_back_mc.onRelease;
   delete _root.Usv_Setting_Mc.btn_back_mc.onReleaseOutside;
   delete _root.Usv_Setting_Mc.btn_SmlWin_mc.onPress;
   delete _root.Usv_Setting_Mc.non_mc.onPress;
}
function fc_com_UsvSet3UpdSts()
{
   fc_com_SetBtn(_root.Usv_Setting_Mc.btn_ChangeAudio_mc,Number(bf_sts_UsvSet3.STUP_USVSET3_BTN_CHGAUD));
   fc_com_SetBtn(_root.Usv_Setting_Mc.btn_back_mc,Number(bf_sts_UsvSet3.STUP_USVSET3_BTN_BACK));
   _root.Usv_Setting_Mc.language_text.text = bf_sts_UsvSet3.STUP_USVSET3_STS_LNG;
   _root.Usv_Setting_Mc.num_text.text = bf_sts_UsvSet3.STUP_USVSET3_STS_NUM;
   _root.Usv_Setting_Mc.method_text.text = bf_sts_UsvSet3.STUP_USVSET3_STS_TYP;
   if(_root.on_anm == ON)
   {
      _root.Usv_Setting_Mc.btn_SmlWin_mc.gotoAndStop(USV_DSP_FRAME_BLK);
   }
   else
   {
      _root.Usv_Setting_Mc.btn_SmlWin_mc.gotoAndStop(Number(bf_sts_UsvSet3.STUP_USVSET3_STS_WIND));
   }
   _root.Usv_Setting_Mc.btn_ChangeAudio_mc.btn_text.text = bf_sts_UsvSet3.STUP_USVSET3_STR_BTNCHGAUD;
   _root.Usv_Setting_Mc.title_text.text = bf_sts_UsvSet3.STUP_USVSET3_STR_TTLBAS;
}
function fc_com_UsvSet4SetHdlr()
{
   _root.Usv_Setting_Mc.btn_ChangeSubtitle_mc.onPress = fc_btn_UsvSetChgSubPressHdlr;
   _root.Usv_Setting_Mc.btn_ChangeSubtitle_mc.onRelease = fc_btn_UsvSetChgSubReleaseHdlr;
   _root.Usv_Setting_Mc.btn_ChangeSubtitle_mc.onReleaseOutside = fc_btn_UsvSetChgSubReleaseHdlr;
   _root.Usv_Setting_Mc.btn_ChangeSubtitle_mc.tdn = OFF;
   _root.Usv_Setting_Mc.btn_SubtitleOff_mc.onPress = fc_btn_UsvSetSubOffPressHdlr;
   _root.Usv_Setting_Mc.btn_SubtitleOff_mc.onRelease = fc_btn_UsvSetSubOffReleaseHdlr;
   _root.Usv_Setting_Mc.btn_SubtitleOff_mc.onReleaseOutside = fc_btn_UsvSetSubOffReleaseHdlr;
   _root.Usv_Setting_Mc.btn_SubtitleOff_mc.tdn = OFF;
   _root.Usv_Setting_Mc.btn_back_mc.onPress = fc_btn_UsvSetBckPressHdlr;
   _root.Usv_Setting_Mc.btn_back_mc.onRelease = fc_btn_UsvSetBckReleaseHdlr;
   _root.Usv_Setting_Mc.btn_back_mc.onReleaseOutside = fc_btn_UsvSetBckReleaseHdlr;
   _root.Usv_Setting_Mc.btn_back_mc.tdn = OFF;
   _root.Usv_Setting_Mc.btn_SmlWin_mc.onPress = fc_btn_UsvSetSmlWinPressHdlr;
   _root.Usv_Setting_Mc.non_mc.onPress = fc_btn_NonPressHdlr;
}
function fc_com_UsvSet4DelHdlr()
{
   _root.tsw_inp = null;
   delete _root.Usv_Setting_Mc.btn_ChangeSubtitle_mc.onPress;
   delete _root.Usv_Setting_Mc.btn_ChangeSubtitle_mc.onRelease;
   delete _root.Usv_Setting_Mc.btn_ChangeSubtitle_mc.onReleaseOutside;
   delete _root.Usv_Setting_Mc.btn_SubtitleOff_mc.onPress;
   delete _root.Usv_Setting_Mc.btn_SubtitleOff_mc.onRelease;
   delete _root.Usv_Setting_Mc.btn_SubtitleOff_mc.onReleaseOutside;
   delete _root.Usv_Setting_Mc.btn_back_mc.onPress;
   delete _root.Usv_Setting_Mc.btn_back_mc.onRelease;
   delete _root.Usv_Setting_Mc.btn_back_mc.onReleaseOutside;
   _root.Usv_Setting_Mc.btn_SmlWin_mc.onPress = fc_btn_UsvSetSmlWinPressHdlr;
   delete _root.Usv_Setting_Mc.non_mc.onPress;
}
function fc_com_UsvSet4UpdSts()
{
   fc_com_SetBtn(_root.Usv_Setting_Mc.btn_ChangeSubtitle_mc,Number(bf_sts_UsvSet4.STUP_USVSET4_BTN_CHGSUB));
   fc_com_SetBtn(_root.Usv_Setting_Mc.btn_SubtitleOff_mc,Number(bf_sts_UsvSet4.STUP_USVSET4_BTN_SUBOFF));
   fc_com_SetBtn(_root.Usv_Setting_Mc.btn_back_mc,Number(bf_sts_UsvSet4.STUP_USVSET4_BTN_BACK));
   _root.Usv_Setting_Mc.language_text.text = bf_sts_UsvSet4.STUP_USVSET4_STS_LNG;
   _root.Usv_Setting_Mc.num_text.text = bf_sts_UsvSet4.STUP_USVSET4_STS_NUM;
   if(_root.on_anm == ON)
   {
      _root.Usv_Setting_Mc.btn_SmlWin_mc.gotoAndStop(USV_DSP_FRAME_BLK);
   }
   else
   {
      _root.Usv_Setting_Mc.btn_SmlWin_mc.gotoAndStop(Number(bf_sts_UsvSet4.STUP_USVSET4_STS_WIND));
   }
   _root.Usv_Setting_Mc.btn_ChangeSubtitle_mc.btn_text.text = bf_sts_UsvSet4.STUP_USVSET4_STR_BTNCHGSUB;
   _root.Usv_Setting_Mc.btn_SubtitleOff_mc.btn_text.text = bf_sts_UsvSet4.STUP_USVSET4_STR_BTNSUBOFF;
   _root.Usv_Setting_Mc.title_text.text = bf_sts_UsvSet4.STUP_USVSET4_STR_TTLBAS;
}
_root.Av_Mult_Mc._x = 0;
_root.Usv_Setting_Mc._x = 0;
_root.Usv_All_Mc._x = 0;
_root.Av_Mult_Mc.time_mc._y = N_TIME_POS_Y;
_root.Usv_Setting_Mc._x = 0;
_root.Av_Mult_Mc._x = 0;
_root.Usv_All_Mc._x = 0;
_root.Av_Mult_Mc.time_mc._y = N_TIME_POS_Y;
_root.Usv_Setting_Mc._x = 0;
_root.Av_Mult_Mc._x = 0;
_root.Usv_All_Mc._x = 0;
_root.Av_Mult_Mc.time_mc._y = N_TIME_POS_Y;
_root.Usv_Setting_Mc._x = 0;
_root.Av_Mult_Mc._x = 0;
_root.Usv_All_Mc._x = 0;
_root.Av_Mult_Mc.time_mc._y = N_TIME_POS_Y;
