stop();
ColorCh_mc1 = [this.iPod_Setting_Mc.SkinChg_repeatOn_mc,this.iPod_Setting_Mc.SkinChg_repeatOff_mc,this.iPod_Setting_Mc.SkinChg_shufAlbum_mc,this.iPod_Setting_Mc.SkinChg_shufSong_mc,this.iPod_Setting_Mc.SkinChg_shufOff_mc,this.iPod_Setting_Mc.SkinChg_slow_mc,this.iPod_Setting_Mc.SkinChg_normal_mc,this.iPod_Setting_Mc.SkinChg_fast_mc,this.iPod_Setting_Mc.SkinChg_headUnit_mc,this.iPod_Setting_Mc.SkinChg_ipod_mc,this.iPod_Setting_Mc.SkinChg_aspect_mc,this.iPod_Setting_Mc.SkinChg_normal_mc,this.iPod_Setting_Mc.SkinChg_wide1_mc,this.iPod_Setting_Mc.SkinChg_wide2_mc];
ColorCh_mc3 = [_root.Av_Mult_Mc.btn_AvSource_mc.SkinChg_Source1_Mc,_root.Av_Mult_Mc.btn_AvSource_mc.SkinChg_Source2_Mc,_root.Av_Mult_Mc.btn_AvSource_mc.SkinChg_Source3_Mc,_root.Av_Mult_Mc.btn_AvSource_mc.SkinChg_Source4_Mc,_root.Av_Mult_Mc.btn_AvSource_mc.SkinChg_Source5_Mc,_root.Av_Mult_Mc.btn_AvSource_mc.SkinChg_SourceUD_Mc,_root.Av_Mult_Mc.btn_AvSource_mc.SkinChg_Source6_Mc];
ColorCh_mc7 = [_root.iPod_Setting_Mc.background_mc];
ColorCh_mc8 = [_root.iPod_Setting_Mc.PAT_Base_152x26_Mc1,_root.iPod_Setting_Mc.PAT_Base_152x26_Mc2,_root.iPod_Setting_Mc.PAT_Base_152x26_Mc3];
ColorCh_mc9 = [_root.iPod_Setting_Mc.Pat_AvDisp_372x50_Mc];
SrcBgColorCh_mc = [_root.Av_Mult_Mc.btn_AvSource_mc.Pat_SrcSwBg_Mc];
if(nCurrentSkin == N_SKIN_BLUE)
{
   ColorCh_Cmd(ColorCh_mc1,ColorSet_Blue1);
   ColorCh_Cmd(ColorCh_mc3,ColorSet_Blue3);
   ColorCh_Cmd(ColorCh_mc7,ColorSet_Blue7);
   ColorCh_Cmd(ColorCh_mc8,ColorSet_Blue8);
   ColorCh_Cmd(ColorCh_mc9,ColorSet_Blue9);
   ColorCh_Cmd(SrcBgColorCh_mc,ColorSet_Blue4);
}
else if(nCurrentSkin == N_SKIN_GREEN)
{
   ColorCh_Cmd(ColorCh_mc1,ColorSet_Green1);
   ColorCh_Cmd(ColorCh_mc3,ColorSet_Green3);
   ColorCh_Cmd(ColorCh_mc7,ColorSet_Green7);
   ColorCh_Cmd(ColorCh_mc8,ColorSet_Green8);
   ColorCh_Cmd(ColorCh_mc9,ColorSet_Green9);
   ColorCh_Cmd(SrcBgColorCh_mc,ColorSet_Green4);
}
else if(nCurrentSkin == N_SKIN_AMBER)
{
   ColorCh_Cmd(ColorCh_mc1,ColorSet_Amber1);
   ColorCh_Cmd(ColorCh_mc3,ColorSet_Amber3);
   ColorCh_Cmd(ColorCh_mc7,ColorSet_Amber7);
   ColorCh_Cmd(ColorCh_mc8,ColorSet_Amber8);
   ColorCh_Cmd(ColorCh_mc9,ColorSet_Amber9);
   ColorCh_Cmd(SrcBgColorCh_mc,ColorSet_Amber4);
}
else
{
   ColorCh_Cmd(ColorCh_mc1,ColorSet_Black);
   ColorCh_Cmd(ColorCh_mc3,ColorSet_Black);
   ColorCh_Cmd(ColorCh_mc7,ColorSet_Black);
   ColorCh_Cmd(ColorCh_mc8,ColorSet_Black);
   ColorCh_Cmd(ColorCh_mc9,ColorSet_Black);
   ColorCh_Cmd(SrcBgColorCh_mc,ColorSet_Black);
}
fc_com_IpdSetSetHdlr();
fc_com_IpdSetUpdSts();
