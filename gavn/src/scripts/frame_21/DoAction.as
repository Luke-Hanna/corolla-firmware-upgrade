stop();
ColorCh_mc1 = [_root.Mp3_Setting_Mc.SkinChg_rpt_folder,_root.Mp3_Setting_Mc.SkinChg_rpt_song,_root.Mp3_Setting_Mc.SkinChg_rpt_off,_root.Mp3_Setting_Mc.SkinChg_rand_media,_root.Mp3_Setting_Mc.SkinChg_rand_folder,_root.Mp3_Setting_Mc.SkinChg_rand_off];
ColorCh_mc7 = [_root.Mp3_Setting_Mc.PAT_OnSbase_420x264_Mc];
ColorCh_mc8 = [_root.Mp3_Setting_Mc.PAT_Base_152x26_Mc1,_root.Mp3_Setting_Mc.PAT_Base_152x26_Mc2];
ColorCh_mc9 = [_root.Mp3_Setting_Mc.AV_DspBase_372x50_Mc];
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
fc_com_Mp3SetSetHdlr();
fc_com_Mp3SetUpdSts();
