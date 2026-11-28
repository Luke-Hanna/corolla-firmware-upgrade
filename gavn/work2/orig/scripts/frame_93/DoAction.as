function fc_HfMed_SkinClrBtnUpd()
{
   fc_comFirst_SkinClrBtnUpd(_root.All_HfMed_Mc.SkinChg_othLag_mc,Number(bf_sts_HfMed.STUP_HFMED_BTN_OTHLAG));
}
stop();
_root.fc_com_HfMedDelHdlr();
switch(Number(bf_sts_HfMed.STUP_HFMED_STS_MOD))
{
   case M_KEY_MOD_LTN_L_ABC:
      _root.All_HfMed_Mc.gotoAndStop("ABC_KEY");
      _root.fc_com_HfpStsAtnLgrAbc();
      break;
   case M_KEY_MOD_LTN_S_ABC:
      _root.All_HfMed_Mc.gotoAndStop("ABC_KEY");
      _root.fc_com_HfpStsAtnSmlAbc();
      break;
   case M_KEY_MOD_LTN_L_QWE:
      _root.All_HfMed_Mc.gotoAndStop("QWE_KEY");
      _root.fc_com_HfpStsAtnLgrAbc();
      break;
   case M_KEY_MOD_LTN_S_QWE:
      _root.All_HfMed_Mc.gotoAndStop("QWE_KEY");
      _root.fc_com_HfpStsAtnSmlAbc();
      break;
   case M_KEY_MOD_LTN_L_AZE:
      _root.All_HfMed_Mc.gotoAndStop("AZE_KEY");
      _root.fc_com_HfpStsAtnLgrAbc();
      break;
   case M_KEY_MOD_LTN_S_AZE:
      _root.All_HfMed_Mc.gotoAndStop("AZE_KEY");
      _root.fc_com_HfpStsAtnSmlAbc();
      break;
   case M_KEY_MOD_RUS_L:
      _root.All_HfMed_Mc.gotoAndStop("RUS_KEY");
      _root.fc_com_HfpStsRusLgr();
      break;
   case M_KEY_MOD_RUS_S:
      _root.All_HfMed_Mc.gotoAndStop("RUS_KEY");
      _root.fc_com_HfpStsRusSml();
      break;
   case M_KEY_MOD_GRE_L:
      _root.All_HfMed_Mc.gotoAndStop("GRE_L_KEY");
      _root.fc_com_HfpStsGreLgr();
      break;
   case M_KEY_MOD_GRE_S:
      _root.All_HfMed_Mc.gotoAndStop("GRE_S_KEY");
      _root.fc_com_HfpStsGreSml();
      break;
   case M_KEY_MOD_UML_L:
      _root.All_HfMed_Mc.gotoAndStop("UML_L_KEY");
      _root.fc_com_HfpStsUmlLgr();
      break;
   case M_KEY_MOD_UML_S:
      _root.All_HfMed_Mc.gotoAndStop("UML_S_KEY");
      _root.fc_com_HfpStsUmlSml();
      break;
   case M_KEY_MOD_NUM_1_L:
   case M_KEY_MOD_NUM_1_S:
      _root.All_HfMed_Mc.gotoAndStop("NUM_KEY");
      _root.fc_com_HfpStsNumLgr();
      break;
   case M_KEY_MOD_NUM_2_L:
   case M_KEY_MOD_NUM_2_S:
      _root.All_HfMed_Mc.gotoAndStop("NUM_KEY");
      _root.fc_com_HfpStsNumSml();
      break;
   case M_KEY_MOD_UML_NA_L:
   case M_KEY_MOD_UML_NA_S:
      _root.All_HfMed_Mc.gotoAndStop("UML_EA_KEY");
      _root.fc_com_HfpStsNaUml();
}
_root.fc_com_HfpStsNum();
fc_HfMed_SkinClrBtnUpd();
ColorCh_mc1 = [_root.All_HfMed_Mc.SkinChg_key0_mc,_root.All_HfMed_Mc.SkinChg_key1_mc,_root.All_HfMed_Mc.SkinChg_key2_mc,_root.All_HfMed_Mc.SkinChg_key3_mc,_root.All_HfMed_Mc.SkinChg_key4_mc,_root.All_HfMed_Mc.SkinChg_key5_mc,_root.All_HfMed_Mc.SkinChg_key6_mc,_root.All_HfMed_Mc.SkinChg_key7_mc,_root.All_HfMed_Mc.SkinChg_key8_mc,_root.All_HfMed_Mc.SkinChg_key9_mc,_root.All_HfMed_Mc.SkinChg_keyA_mc,_root.All_HfMed_Mc.SkinChg_keyB_mc,_root.All_HfMed_Mc.SkinChg_keyC_mc,_root.All_HfMed_Mc.SkinChg_keyD_mc,_root.All_HfMed_Mc.SkinChg_keyE_mc,_root.All_HfMed_Mc.SkinChg_keyF_mc,_root.All_HfMed_Mc.SkinChg_keyG_mc,_root.All_HfMed_Mc.SkinChg_keyH_mc,_root.All_HfMed_Mc.SkinChg_keyI_mc,_root.All_HfMed_Mc.SkinChg_keyJ_mc,_root.All_HfMed_Mc.SkinChg_keyK_mc,_root.All_HfMed_Mc.SkinChg_keyL_mc,_root.All_HfMed_Mc.SkinChg_keyM_mc,_root.All_HfMed_Mc.SkinChg_keyN_mc,_root.All_HfMed_Mc.SkinChg_keyO_mc,_root.All_HfMed_Mc.SkinChg_keyP_mc,_root.All_HfMed_Mc.SkinChg_keyQ_mc,_root.All_HfMed_Mc.SkinChg_keyR_mc,_root.All_HfMed_Mc
.SkinChg_keyS_mc,_root.All_HfMed_Mc.SkinChg_keyT_mc,_root.All_HfMed_Mc.SkinChg_keyU_mc,_root.All_HfMed_Mc.SkinChg_keyV_mc,_root.All_HfMed_Mc.SkinChg_keyW_mc,_root.All_HfMed_Mc.SkinChg_keyX_mc,_root.All_HfMed_Mc.SkinChg_keyY_mc,_root.All_HfMed_Mc.SkinChg_keyZ_mc,_root.All_HfMed_Mc.SkinChg_keyLet1_mc,_root.All_HfMed_Mc.SkinChg_keyLet2_mc,_root.All_HfMed_Mc.SkinChg_keyLet3_mc,_root.All_HfMed_Mc.SkinChg_keyLet4_mc,_root.All_HfMed_Mc.SkinChg_keyLet5_mc,_root.All_HfMed_Mc.SkinChg_keyLet6_mc,_root.All_HfMed_Mc.SkinChg_keyLet7_mc,_root.All_HfMed_Mc.SkinChg_srcNxt_mc,_root.All_HfMed_Mc.SkinChg_srcUp_mc,_root.All_HfMed_Mc.SkinChg_srcPre_mc,_root.All_HfMed_Mc.SkinChg_srcTop_mc,_root.All_HfMed_Mc.SkinChg_srcDn_mc,_root.All_HfMed_Mc.SkinChg_srcEnd_mc,_root.All_HfMed_Mc.SkinChg_clear_mc,_root.All_HfMed_Mc.SkinChg_shift_mc,_root.All_HfMed_Mc.SkinChg_qwe_mc,_root.All_HfMed_Mc.SkinChg_space_mc,_root.All_HfMed_Mc.SkinChg_othLag_mc,_root.All_HfMed_Mc.SkinChg_othKey_mc,_root.All_HfMed_Mc.SkinChg_done_mc,_root
.All_HfMed_Mc.SkinChg_pag_mc];
ColorCh_mc2 = [_root.All_HfMed_Mc.Pat_Bg_Mc];
ColorCh_mc3 = [_root.Av_Mult_Mc.btn_AvSource_mc.SkinChg_Source1_Mc,_root.Av_Mult_Mc.btn_AvSource_mc.SkinChg_Source2_Mc,_root.Av_Mult_Mc.btn_AvSource_mc.SkinChg_Source3_Mc,_root.Av_Mult_Mc.btn_AvSource_mc.SkinChg_Source4_Mc,_root.Av_Mult_Mc.btn_AvSource_mc.SkinChg_Source5_Mc,_root.Av_Mult_Mc.btn_AvSource_mc.SkinChg_SourceUD_Mc,_root.Av_Mult_Mc.btn_AvSource_mc.SkinChg_Source6_Mc];
ColorCh_mc8 = [_root.All_HfMed_Mc.PAT_Base_296x55_Mc];
ColorCh_mc9 = [_root.All_HfMed_Mc.PAT_AVDisp_base_372x50_Mc];
SrcBgColorCh_mc = [_root.Av_Mult_Mc.btn_AvSource_mc.Pat_SrcSwBg_Mc];
if(nCurrentSkin == N_SKIN_BLUE)
{
   ColorCh_Cmd(ColorCh_mc1,ColorSet_Blue1);
   ColorCh_Cmd(ColorCh_mc2,ColorSet_Blue2);
   ColorCh_Cmd(ColorCh_mc3,ColorSet_Blue3);
   ColorCh_Cmd(ColorCh_mc8,ColorSet_Blue8);
   ColorCh_Cmd(ColorCh_mc9,ColorSet_Blue9);
   ColorCh_Cmd(SrcBgColorCh_mc,ColorSet_Blue4);
}
else if(nCurrentSkin == N_SKIN_GREEN)
{
   ColorCh_Cmd(ColorCh_mc1,ColorSet_Green1);
   ColorCh_Cmd(ColorCh_mc2,ColorSet_Green2);
   ColorCh_Cmd(ColorCh_mc3,ColorSet_Green3);
   ColorCh_Cmd(ColorCh_mc8,ColorSet_Green8);
   ColorCh_Cmd(ColorCh_mc9,ColorSet_Green9);
   ColorCh_Cmd(SrcBgColorCh_mc,ColorSet_Green4);
}
else if(nCurrentSkin == N_SKIN_AMBER)
{
   ColorCh_Cmd(ColorCh_mc1,ColorSet_Amber1);
   ColorCh_Cmd(ColorCh_mc2,ColorSet_Amber2);
   ColorCh_Cmd(ColorCh_mc3,ColorSet_Amber3);
   ColorCh_Cmd(ColorCh_mc8,ColorSet_Amber8);
   ColorCh_Cmd(ColorCh_mc9,ColorSet_Amber9);
   ColorCh_Cmd(SrcBgColorCh_mc,ColorSet_Amber4);
}
else
{
   ColorCh_Cmd(ColorCh_mc1,ColorSet_Black);
   ColorCh_Cmd(ColorCh_mc2,ColorSet_Black);
   ColorCh_Cmd(ColorCh_mc3,ColorSet_Black);
   ColorCh_Cmd(ColorCh_mc8,ColorSet_Black);
   ColorCh_Cmd(ColorCh_mc9,ColorSet_Black);
   ColorCh_Cmd(SrcBgColorCh_mc,ColorSet_Black);
}
_root.fc_com_HfMedSetHdlr();
_root.fc_com_HfMedUpdSts();
_root.fc_com_HfMedUpdBtn();
