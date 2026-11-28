stop();
ColorCh_mc1 = [_root.Usb_Setting_Mc.SkinChg_RepeatFolder_mc,_root.Usb_Setting_Mc.SkinChg_file_mc,_root.Usb_Setting_Mc.SkinChg_RepeatOff_mc,_root.Usb_Setting_Mc.SkinChg_media_mc,_root.Usb_Setting_Mc.SkinChg_RandomFolder_mc,_root.Usb_Setting_Mc.SkinChg_RandomOff_mc,_root.Usb_Setting_Mc.SkinChg_aspect_mc,_root.Usb_Setting_Mc.SkinChg_audio_mc,_root.Usb_Setting_Mc.SkinChg_subtitle_mc,_root.Usb_Setting_Mc.SkinChg_ChangeSubtitle_mc,_root.Usb_Setting_Mc.SkinChg_SubtitleOff_mc,_root.Usb_Setting_Mc.SkinChg_normal_mc,_root.Usb_Setting_Mc.SkinChg_wide1_mc,_root.Usb_Setting_Mc.SkinChg_wide2_mc];
ColorCh_mc7 = [_root.Usb_Setting_Mc.PAT_OnSbase_420x264_Mc];
ColorCh_mc8 = [_root.Usb_Setting_Mc.PAT_Base_152x26_Mc1,_root.Usb_Setting_Mc.PAT_Base_152x26_Mc2];
ColorCh_mc9 = [_root.Usb_Setting_Mc.AV_DspBase_372x50_Mc];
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
fc_com_UsbSetSetHdlr();
fc_com_UsbSetUpdSts();
