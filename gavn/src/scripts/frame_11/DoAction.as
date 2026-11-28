function fc_Fme_SkinClrBtnUpd()
{
   fc_comFirst_SkinClrBtnUpd(_root.Fme_All_Mc.SkinChg_RDS_mc,Number(bf_sts_Fme.STUP_FM_BTN_RDS));
}
stop();
_root.mcAvFull = _root.Fme_All_Mc;
_root.mcAvSet = _root.Fme_Setting_Mc;
if(Number(bf_sts_Fme.STUP_COM_RDOMOD) == M_RDO_MOD_OFF)
{
   fc_Fme_SkinClrBtnUpd();
}
switch(Number(bf_sts_Fme.STUP_COM_RDOMOD))
{
   case M_RDO_MOD_OFF:
      fc_com_FmeDelStaHdlr();
      _root.Fme_All_Mc.gotoAndStop("FME_TOP");
      fc_com_FmeSetPstHdlr();
      break;
   case M_RDO_MOD_LIST:
      fc_com_FmeDelPstHdlr();
      _root.Fme_All_Mc.gotoAndStop("FME_LIST");
      fc_com_FmeSetStaHdlr();
}
ColorCh_mc1 = [_root.Fme_All_Mc.SkinChg_RDS_mc,_root.Fme_All_Mc.SkinChg_list0_mc,_root.Fme_All_Mc.SkinChg_list1_mc,_root.Fme_All_Mc.SkinChg_list2_mc,_root.Fme_All_Mc.SkinChg_list3_mc,_root.Fme_All_Mc.SkinChg_list4_mc,_root.Fme_All_Mc.SkinChg_list5_mc,_root.Fme_All_Mc.SkinChg_slist0_mc,_root.Fme_All_Mc.SkinChg_slist1_mc,_root.Fme_All_Mc.SkinChg_slist2_mc,_root.Fme_All_Mc.SkinChg_slist3_mc,_root.Fme_All_Mc.SkinChg_slist4_mc,_root.Fme_All_Mc.SkinChg_slist5_mc,_root.Fme_All_Mc.SkinChg_staList_mc,_root.Fme_All_Mc.SkinChg_setting_mc,_root.Fme_All_Mc.SkinChg_preset_mc,_root.Fme_All_Mc.SkinChg_listup_mc,_root.Fme_All_Mc.SkinChg_listdn_mc,_root.Av_Mult_Mc.SkinChg_fme_tuneDn_mc,_root.Av_Mult_Mc.SkinChg_fme_tuneUp_mc,_root.Av_Mult_Mc.SkinChg_fme_PchDn_mc,_root.Av_Mult_Mc.SkinChg_fme_PchUp_mc,_root.Av_Mult_Mc.SkinChg_sound_mc];
ColorCh_mc2 = [_root.Fme_All_Mc.Pat_Bg_Mc];
ColorCh_mc3 = [_root.Av_Mult_Mc.btn_AvSource_mc.SkinChg_Source1_Mc,_root.Av_Mult_Mc.btn_AvSource_mc.SkinChg_Source2_Mc,_root.Av_Mult_Mc.btn_AvSource_mc.SkinChg_Source3_Mc,_root.Av_Mult_Mc.btn_AvSource_mc.SkinChg_Source4_Mc,_root.Av_Mult_Mc.btn_AvSource_mc.SkinChg_Source5_Mc,_root.Av_Mult_Mc.btn_AvSource_mc.SkinChg_SourceUD_Mc,_root.Av_Mult_Mc.btn_AvSource_mc.SkinChg_Source6_Mc];
ColorCh_mc9 = [_root.Fme_All_Mc.Pat_AvDisp_372x50_Mc];
ColorCh_mc10 = [_root.Fme_All_Mc.Pat_AVDispLine_Mc];
ColorCh_mc12 = [_root.Fme_All_Mc.Pat_SCL_base_Mc];
MltBgColorCh_mc = [_root.Av_Mult_Mc.Pat_BgLeft_190x272_Mc];
MltTtlColorCh_mc = [_root.Av_Mult_Mc.Pat_AvDisp_132x50_Mc,_root.Av_Mult_Mc.Pat_AvDisp2_132x50_Mc];
SrcBgColorCh_mc = [_root.Av_Mult_Mc.btn_AvSource_mc.Pat_SrcSwBg_Mc];
if(nCurrentSkin == N_SKIN_BLUE)
{
   ColorCh_Cmd(ColorCh_mc1,ColorSet_Blue1);
   ColorCh_Cmd(ColorCh_mc2,ColorSet_Blue2);
   ColorCh_Cmd(ColorCh_mc3,ColorSet_Blue3);
   ColorCh_Cmd(ColorCh_mc9,ColorSet_Blue9);
   ColorCh_Cmd(ColorCh_mc10,ColorSet_Blue10);
   ColorCh_Cmd(ColorCh_mc12,ColorSet_Blue12);
   ColorCh_Cmd(MltBgColorCh_mc,ColorSet_Blue2);
   ColorCh_Cmd(MltTtlColorCh_mc,ColorSet_Blue9);
   ColorCh_Cmd(SrcBgColorCh_mc,ColorSet_Blue4);
}
else if(nCurrentSkin == N_SKIN_GREEN)
{
   ColorCh_Cmd(ColorCh_mc1,ColorSet_Green1);
   ColorCh_Cmd(ColorCh_mc2,ColorSet_Green2);
   ColorCh_Cmd(ColorCh_mc3,ColorSet_Green3);
   ColorCh_Cmd(ColorCh_mc9,ColorSet_Green9);
   ColorCh_Cmd(ColorCh_mc10,ColorSet_Green10);
   ColorCh_Cmd(ColorCh_mc12,ColorSet_Green12);
   ColorCh_Cmd(MltBgColorCh_mc,ColorSet_Green2);
   ColorCh_Cmd(MltTtlColorCh_mc,ColorSet_Green9);
   ColorCh_Cmd(SrcBgColorCh_mc,ColorSet_Green4);
}
else if(nCurrentSkin == N_SKIN_AMBER)
{
   ColorCh_Cmd(ColorCh_mc1,ColorSet_Amber1);
   ColorCh_Cmd(ColorCh_mc2,ColorSet_Amber2);
   ColorCh_Cmd(ColorCh_mc3,ColorSet_Amber3);
   ColorCh_Cmd(ColorCh_mc9,ColorSet_Amber9);
   ColorCh_Cmd(ColorCh_mc10,ColorSet_Amber10);
   ColorCh_Cmd(ColorCh_mc12,ColorSet_Amber12);
   ColorCh_Cmd(MltBgColorCh_mc,ColorSet_Amber2);
   ColorCh_Cmd(MltTtlColorCh_mc,ColorSet_Amber9);
   ColorCh_Cmd(SrcBgColorCh_mc,ColorSet_Amber4);
}
else
{
   ColorCh_Cmd(ColorCh_mc1,ColorSet_Black);
   ColorCh_Cmd(ColorCh_mc2,ColorSet_Black);
   ColorCh_Cmd(ColorCh_mc3,ColorSet_Black);
   ColorCh_Cmd(ColorCh_mc9,ColorSet_Black);
   ColorCh_Cmd(ColorCh_mc10,ColorSet_Black);
   ColorCh_Cmd(ColorCh_mc12,ColorSet_Black);
   ColorCh_Cmd(MltBgColorCh_mc,ColorSet_Black);
   ColorCh_Cmd(MltTtlColorCh_mc,ColorSet_Black);
   ColorCh_Cmd(SrcBgColorCh_mc,ColorSet_Black);
}
fc_com_FmeUpdSts();
fc_com_AudUpdSts();
