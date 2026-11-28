stop();
this.fc_com_HfPblDelHdlr();
switch(Number(bf_sts_HfPbl.STUP_HFPBL_STS_MODE))
{
   case DRW_BLPBL_MOD_LST:
      _root.All_HfPbl_Mc.gotoAndStop("PHONE_LIST");
      this.fc_com_HfPblSetHdlr();
      break;
   case DRW_BLPBL_MOD_DTL:
      _root.All_HfPbl_Mc.gotoAndStop("DTL");
      this.fc_com_HfPblSetHdlr();
}
ColorCh_mc1 = [_root.All_HfPbl_Mc.tab_spdDialList_mc.SkinChg_list1_mc,_root.All_HfPbl_Mc.tab_spdDialList_mc.SkinChg_list2_mc,_root.All_HfPbl_Mc.tab_spdDialList_mc.SkinChg_list3_mc,_root.All_HfPbl_Mc.tab_spdDialList_mc.SkinChg_list4_mc,_root.All_HfPbl_Mc.tab_spdDialList_mc.SkinChg_list5_mc,_root.All_HfPbl_Mc.tab_btn_mc.SkinChg_speedDial_mc,_root.All_HfPbl_Mc.tab_btn_mc.SkinChg_phoneBook_mc,_root.All_HfPbl_Mc.tab_btn_mc.SkinChg_outGoingCall_mc,_root.All_HfPbl_Mc.tab_btn_mc.SkinChg_inComingCall_mc,_root.All_HfPbl_Mc.SkinChg_srhUp_mc,_root.All_HfPbl_Mc.SkinChg_srhDown_mc,_root.All_HfPbl_Mc.SkinChg_listUp_mc,_root.All_HfPbl_Mc.SkinChg_listDown_mc,_root.All_HfPbl_Mc.tab_spdDialList4_mc.SkinChg_list1_mc,_root.All_HfPbl_Mc.tab_spdDialList4_mc.SkinChg_list2_mc,_root.All_HfPbl_Mc.tab_spdDialList4_mc.SkinChg_list3_mc,_root.All_HfPbl_Mc.tab_spdDialList4_mc.SkinChg_list4_mc,_root.All_HfPbl_Mc.SkinChg_dataTransfer_mc,_root.All_HfPbl_Mc.SkinChg_deleteAll_mc];
ColorCh_mc2 = [_root.All_HfPbl_Mc.Pat_Bg_Mc];
ColorCh_mc8 = [_root.All_HfPbl_Mc.Pat_Bg419x149_Mc];
ColorCh_mc9 = [_root.All_HfPbl_Mc.PAT_AVDisp_base_372x50_Mc];
ColorCh_mc12 = [_root.All_HfPbl_Mc.btn_scrBas_mc];
MltBgColorCh_mc = [_root.Av_Mult_Mc.Pat_BgLeft_190x272_Mc];
MltTtlColorCh_mc = [_root.Av_Mult_Mc.Pat_AvDisp_132x50_Mc,_root.Av_Mult_Mc.Pat_AvDisp2_132x50_Mc];
SrcBgColorCh_mc = [_root.Av_Mult_Mc.btn_AvSource_mc.Pat_SrcSwBg_Mc];
if(nCurrentSkin == N_SKIN_BLUE)
{
   ColorCh_Cmd(ColorCh_mc1,ColorSet_Blue1);
   ColorCh_Cmd(ColorCh_mc2,ColorSet_Blue2);
   ColorCh_Cmd(ColorCh_mc8,ColorSet_Blue8);
   ColorCh_Cmd(ColorCh_mc9,ColorSet_Blue9);
   ColorCh_Cmd(ColorCh_mc12,ColorSet_Blue12);
   ColorCh_Cmd(MltBgColorCh_mc,ColorSet_Blue2);
   ColorCh_Cmd(MltTtlColorCh_mc,ColorSet_Blue9);
   ColorCh_Cmd(SrcBgColorCh_mc,ColorSet_Blue4);
}
if(nCurrentSkin == N_SKIN_GREEN)
{
   ColorCh_Cmd(ColorCh_mc1,ColorSet_Green1);
   ColorCh_Cmd(ColorCh_mc2,ColorSet_Green2);
   ColorCh_Cmd(ColorCh_mc8,ColorSet_Green8);
   ColorCh_Cmd(ColorCh_mc9,ColorSet_Green9);
   ColorCh_Cmd(ColorCh_mc12,ColorSet_Green12);
   ColorCh_Cmd(MltBgColorCh_mc,ColorSet_Green2);
   ColorCh_Cmd(MltTtlColorCh_mc,ColorSet_Green8);
   ColorCh_Cmd(SrcBgColorCh_mc,ColorSet_Green4);
}
if(nCurrentSkin == N_SKIN_AMBER)
{
   ColorCh_Cmd(ColorCh_mc1,ColorSet_Amber1);
   ColorCh_Cmd(ColorCh_mc2,ColorSet_Amber2);
   ColorCh_Cmd(ColorCh_mc8,ColorSet_Amber8);
   ColorCh_Cmd(ColorCh_mc9,ColorSet_Amber9);
   ColorCh_Cmd(ColorCh_mc12,ColorSet_Amber12);
   ColorCh_Cmd(MltBgColorCh_mc,ColorSet_Amber2);
   ColorCh_Cmd(MltTtlColorCh_mc,ColorSet_Amber9);
   ColorCh_Cmd(SrcBgColorCh_mc,ColorSet_Amber4);
}
if(nCurrentSkin == N_SKIN_BLACK)
{
   ColorCh_Cmd(ColorCh_mc1,ColorSet_Black);
   ColorCh_Cmd(ColorCh_mc2,ColorSet_Black);
   ColorCh_Cmd(ColorCh_mc8,ColorSet_Black);
   ColorCh_Cmd(ColorCh_mc9,ColorSet_Black);
   ColorCh_Cmd(ColorCh_mc12,ColorSet_Black);
   ColorCh_Cmd(MltBgColorCh_mc,ColorSet_Black);
   ColorCh_Cmd(MltTtlColorCh_mc,ColorSet_Black);
   ColorCh_Cmd(SrcBgColorCh_mc,ColorSet_Black);
}
this.fc_com_HfPblUpdBtn();
this.fc_com_HfPblUpdSts();
