stop();
this.fc_com_HfOdlDelHdlr();
this.fc_com_HfOdlSetHdlr();
ColorCh_mc1 = [_root.All_HfOdl_Mc.tab_spdDialList_mc.SkinChg_list1_mc,_root.All_HfOdl_Mc.tab_spdDialList_mc.SkinChg_list2_mc,_root.All_HfOdl_Mc.tab_spdDialList_mc.SkinChg_list3_mc,_root.All_HfOdl_Mc.tab_spdDialList_mc.SkinChg_list4_mc,_root.All_HfOdl_Mc.tab_spdDialList_mc.SkinChg_list5_mc,_root.All_HfOdl_Mc.SkinChg_listUp_mc,_root.All_HfOdl_Mc.SkinChg_listDown_mc,_root.All_HfOdl_Mc.tab_btn_mc.SkinChg_speedDial_mc,_root.All_HfOdl_Mc.tab_btn_mc.SkinChg_phoneBook_mc,_root.All_HfOdl_Mc.tab_btn_mc.SkinChg_outGoingCall_mc,_root.All_HfOdl_Mc.tab_btn_mc.SkinChg_inComingCall_mc,_root.All_HfOdl_Mc.SkinChg_deleteAll_mc];
ColorCh_mc2 = [_root.All_HfOdl_Mc.Pat_Bg_Mc];
ColorCh_mc3 = [_root.Av_Mult_Mc.btn_AvSource_mc.SkinChg_Source1_Mc,_root.Av_Mult_Mc.btn_AvSource_mc.SkinChg_Source2_Mc,_root.Av_Mult_Mc.btn_AvSource_mc.SkinChg_Source3_Mc,_root.Av_Mult_Mc.btn_AvSource_mc.SkinChg_Source4_Mc,_root.Av_Mult_Mc.btn_AvSource_mc.SkinChg_Source5_Mc,_root.Av_Mult_Mc.btn_AvSource_mc.SkinChg_SourceUD_Mc,_root.Av_Mult_Mc.btn_AvSource_mc.SkinChg_Source6_Mc];
ColorCh_mc8 = [_root.All_HfOdl_Mc.PAT_BG_419x149_Mc];
ColorCh_mc9 = [_root.All_HfOdl_Mc.PAT_AVDisp_base_372x50_Mc];
ColorCh_mc12 = [_root.All_HfOdl_Mc.btn_scrBas_mc];
MltTtlColorCh_mc = [_root.Av_Mult_Mc.Pat_AvDisp_132x50_Mc,_root.Av_Mult_Mc.Pat_AvDisp2_132x50_Mc];
SrcBgColorCh_mc = [_root.Av_Mult_Mc.btn_AvSource_mc.Pat_SrcSwBg_Mc];
if(nCurrentSkin == N_SKIN_BLUE)
{
   ColorCh_Cmd(ColorCh_mc1,ColorSet_Blue1);
   ColorCh_Cmd(ColorCh_mc2,ColorSet_Blue2);
   ColorCh_Cmd(ColorCh_mc3,ColorSet_Blue3);
   ColorCh_Cmd(ColorCh_mc8,ColorSet_Blue8);
   ColorCh_Cmd(ColorCh_mc9,ColorSet_Blue9);
   ColorCh_Cmd(ColorCh_mc12,ColorSet_Blue12);
   ColorCh_Cmd(MltTtlColorCh_mc,ColorSet_Blue9);
   ColorCh_Cmd(SrcBgColorCh_mc,ColorSet_Blue4);
}
else if(nCurrentSkin == N_SKIN_GREEN)
{
   ColorCh_Cmd(ColorCh_mc1,ColorSet_Green1);
   ColorCh_Cmd(ColorCh_mc2,ColorSet_Green2);
   ColorCh_Cmd(ColorCh_mc3,ColorSet_Green3);
   ColorCh_Cmd(ColorCh_mc8,ColorSet_Green8);
   ColorCh_Cmd(ColorCh_mc9,ColorSet_Green9);
   ColorCh_Cmd(ColorCh_mc12,ColorSet_Green12);
   ColorCh_Cmd(MltTtlColorCh_mc,ColorSet_Green9);
   ColorCh_Cmd(SrcBgColorCh_mc,ColorSet_Green4);
}
else if(nCurrentSkin == N_SKIN_AMBER)
{
   ColorCh_Cmd(ColorCh_mc1,ColorSet_Amber1);
   ColorCh_Cmd(ColorCh_mc2,ColorSet_Amber2);
   ColorCh_Cmd(ColorCh_mc3,ColorSet_Amber3);
   ColorCh_Cmd(ColorCh_mc8,ColorSet_Amber8);
   ColorCh_Cmd(ColorCh_mc9,ColorSet_Amber9);
   ColorCh_Cmd(ColorCh_mc12,ColorSet_Amber12);
   ColorCh_Cmd(MltTtlColorCh_mc,ColorSet_Amber9);
   ColorCh_Cmd(SrcBgColorCh_mc,ColorSet_Amber4);
}
else
{
   ColorCh_Cmd(ColorCh_mc1,ColorSet_Black);
   ColorCh_Cmd(ColorCh_mc2,ColorSet_Black);
   ColorCh_Cmd(ColorCh_mc3,ColorSet_Black);
   ColorCh_Cmd(ColorCh_mc8,ColorSet_Black);
   ColorCh_Cmd(ColorCh_mc9,ColorSet_Black);
   ColorCh_Cmd(ColorCh_mc12,ColorSet_Black);
   ColorCh_Cmd(MltTtlColorCh_mc,ColorSet_Black);
   ColorCh_Cmd(SrcBgColorCh_mc,ColorSet_Black);
}
this.fc_com_HfOdlUpdBtn();
this.fc_com_HfOdlUpdSts();
