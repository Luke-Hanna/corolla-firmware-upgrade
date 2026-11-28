function fc_Agr_SkinClrBtnUpd()
{
   fc_comFirst_SkinClrBtnUpd(_root.Agree_All_Mc.SkinChg_language_mc,Number(bf_sts_AgrTop.STUP_AGRTOP_BTN_LNG));
}
stop();
switch(nCurrentMode)
{
   case N_MODE_AGRTOP:
      _root.Agree_All_Mc.gotoAndStop("AGR_CAUTION");
      fc_com_AgrTopSetHdlr();
      fc_com_AgrTopUpdSts();
      break;
   case N_MODE_AGRLNA:
      _root.Agree_All_Mc.gotoAndStop("AGR_LANGUAGE");
      fc_com_AgrLnaSetHdlr();
      fc_com_AgrLnaUpdSts();
      break;
   case N_MODE_AGRLE1:
      _root.Agree_All_Mc.gotoAndStop("AGR_LANGUAGE_EU1");
      fc_com_AgrLe1SetHdlr();
      fc_com_AgrLe1UpdSts();
      break;
   case N_MODE_AGRLE2:
      _root.Agree_All_Mc.gotoAndStop("AGR_LANGUAGE_EU2");
      fc_com_AgrLe2SetHdlr();
      fc_com_AgrLe2UpdSts();
      break;
   case N_MODE_AGRSDE:
      _root.Agree_All_Mc.gotoAndStop("AGR_SD_CAUTION");
      fc_com_AgrSdeSetHdlr();
      fc_com_AgrSdeUpdSts();
      break;
   case N_MODE_AGRVUP:
      _root.Agree_All_Mc.gotoAndStop("AGR_VUP_CAUTION");
      fc_com_AgrVupSetHdlr();
      fc_com_AgrVupUpdSts();
}
fc_Agr_SkinClrBtnUpd();
ColorCh_mc1 = [_root.Agree_All_Mc.SkinChg_language_mc,_root.Agree_All_Mc.SkinChg_iagree_mc,_root.Agree_All_Mc.SkinChg_language1_mc,_root.Agree_All_Mc.SkinChg_language2_mc,_root.Agree_All_Mc.SkinChg_language3_mc,_root.Agree_All_Mc.SkinChg_language4_mc,_root.Agree_All_Mc.SkinChg_language5_mc,_root.Agree_All_Mc.SkinChg_language6_mc,_root.Agree_All_Mc.SkinChg_language7_mc,_root.Agree_All_Mc.SkinChg_language8_mc,_root.Agree_All_Mc.SkinChg_language9_mc,_root.Agree_All_Mc.SkinChg_language10_mc,_root.Agree_All_Mc.SkinChg_up_mc,_root.Agree_All_Mc.SkinChg_dn_mc,_root.Agree_All_Mc.SkinChg_nodsp_mc,_root.Agree_All_Mc.SkinChg_ok_mc];
ColorCh_mc2 = [_root.Agree_All_Mc.Pat_Bg_Mc];
ColorCh_mc5 = [_root.Agree_All_Mc.Pat_AvDisp_480x50_Mc];
ColorCh_mc8 = [_root.Agree_All_Mc.Pat_Frame_460x180_Mc];
ColorCh_mc12 = [_root.Agree_All_Mc.Pat_Bar_Base_380x10_Mc];
if(nCurrentSkin == N_SKIN_BLUE)
{
   ColorCh_Cmd(ColorCh_mc1,ColorSet_Blue1);
   ColorCh_Cmd(ColorCh_mc2,ColorSet_Blue2);
   ColorCh_Cmd(ColorCh_mc5,ColorSet_Blue5);
   ColorCh_Cmd(ColorCh_mc8,ColorSet_Blue8);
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
   ColorCh_Cmd(ColorCh_mc5,ColorSet_Green5);
   ColorCh_Cmd(ColorCh_mc8,ColorSet_Green8);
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
   ColorCh_Cmd(ColorCh_mc5,ColorSet_Amber5);
   ColorCh_Cmd(ColorCh_mc8,ColorSet_Amber8);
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
   ColorCh_Cmd(ColorCh_mc5,ColorSet_Black);
   ColorCh_Cmd(ColorCh_mc8,ColorSet_Black);
   ColorCh_Cmd(ColorCh_mc9,ColorSet_Black);
   ColorCh_Cmd(ColorCh_mc10,ColorSet_Black);
   ColorCh_Cmd(ColorCh_mc12,ColorSet_Black);
   ColorCh_Cmd(MltBgColorCh_mc,ColorSet_Black);
   ColorCh_Cmd(MltTtlColorCh_mc,ColorSet_Black);
   ColorCh_Cmd(SrcBgColorCh_mc,ColorSet_Black);
}
