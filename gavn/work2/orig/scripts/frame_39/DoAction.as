stop();
fc_com_UsvSet1DelHdlr();
fc_com_UsvSet2DelHdlr();
fc_com_UsvSet3DelHdlr();
fc_com_UsvSet4DelHdlr();
switch(nCurrentMode)
{
   case N_MODE_SETUSV1:
      _root.Usv_Setting_Mc.gotoAndStop("VIDEO_SETTING");
      fc_com_UsvSet1SetHdlr();
      fc_com_UsvSet1UpdSts();
      break;
   case N_MODE_SETUSV2:
      _root.Usv_Setting_Mc.gotoAndStop("VIDEO_SIZE");
      fc_com_UsvSet2SetHdlr();
      fc_com_UsvSet2UpdSts();
      break;
   case N_MODE_SETUSV3:
      _root.Usv_Setting_Mc.gotoAndStop("VIDEO_SOUND");
      fc_com_UsvSet3SetHdlr();
      fc_com_UsvSet3UpdSts();
      break;
   case N_MODE_SETUSV4:
      _root.Usv_Setting_Mc.gotoAndStop("VIDEO_LANG");
      fc_com_UsvSet4SetHdlr();
      fc_com_UsvSet4UpdSts();
}
ColorCh_mc1 = [_root.Usv_Setting_Mc.SkinChg_RepeatFolder_mc,_root.Usv_Setting_Mc.SkinChg_file_mc,_root.Usv_Setting_Mc.SkinChg_RepeatOff_mc,_root.Usv_Setting_Mc.SkinChg_media_mc,_root.Usv_Setting_Mc.SkinChg_RandomFolder_mc,_root.Usv_Setting_Mc.SkinChg_RandomOff_mc,_root.Usv_Setting_Mc.SkinChg_aspect_mc,_root.Usv_Setting_Mc.SkinChg_audio_mc,_root.Usv_Setting_Mc.SkinChg_subtitle_mc,_root.Usv_Setting_Mc.SkinChg_ChangeSubtitle_mc,_root.Usv_Setting_Mc.SkinChg_SubtitleOff_mc,_root.Usv_Setting_Mc.SkinChg_normal_mc,_root.Usv_Setting_Mc.SkinChg_wide1_mc,_root.Usv_Setting_Mc.SkinChg_wide2_mc,_root.Usv_Setting_Mc.SkinChg_ChangeAudio_mc];
ColorCh_mc7 = [_root.Usv_Setting_Mc.Pat_Bg_Mc,_root.Usv_Setting_Mc.PAT_OnSbase_420x264_Mc];
ColorCh_mc8 = [_root.Usv_Setting_Mc.PAT_Base_152x26_Mc1,_root.Usv_Setting_Mc.PAT_Base_152x26_Mc2,_root.Usv_Setting_Mc.Pat_Base240x22_Mc];
ColorCh_mc9 = [_root.Usv_Setting_Mc.Pat_AvDisp_372x50_Mc];
SrcBgColorCh_mc = [_root.Av_Mult_Mc.btn_AvSource_mc.Pat_SrcSwBg_Mc];
if(nCurrentSkin == N_SKIN_BLUE)
{
   ColorCh_Cmd(ColorCh_mc1,ColorSet_Blue1);
   ColorCh_Cmd(ColorCh_mc7,ColorSet_Blue7);
   ColorCh_Cmd(ColorCh_mc8,ColorSet_Blue8);
   ColorCh_Cmd(ColorCh_mc9,ColorSet_Blue9);
   ColorCh_Cmd(SrcBgColorCh_mc,ColorSet_Blue4);
}
else if(nCurrentSkin == N_SKIN_GREEN)
{
   ColorCh_Cmd(ColorCh_mc1,ColorSet_Green1);
   ColorCh_Cmd(ColorCh_mc7,ColorSet_Green7);
   ColorCh_Cmd(ColorCh_mc8,ColorSet_Green8);
   ColorCh_Cmd(ColorCh_mc9,ColorSet_Green9);
   ColorCh_Cmd(SrcBgColorCh_mc,ColorSet_Green4);
}
else if(nCurrentSkin == N_SKIN_AMBER)
{
   ColorCh_Cmd(ColorCh_mc1,ColorSet_Amber1);
   ColorCh_Cmd(ColorCh_mc7,ColorSet_Amber7);
   ColorCh_Cmd(ColorCh_mc8,ColorSet_Amber8);
   ColorCh_Cmd(ColorCh_mc9,ColorSet_Amber9);
   ColorCh_Cmd(SrcBgColorCh_mc,ColorSet_Amber4);
}
else
{
   ColorCh_Cmd(ColorCh_mc1,ColorSet_Black);
   ColorCh_Cmd(ColorCh_mc7,ColorSet_Black);
   ColorCh_Cmd(ColorCh_mc8,ColorSet_Black);
   ColorCh_Cmd(ColorCh_mc9,ColorSet_Black);
   ColorCh_Cmd(SrcBgColorCh_mc,ColorSet_Black);
}
