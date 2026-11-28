stop();
_root.mcAvFull = _root.Sound_Setting_Mc;
switch(Number(bf_sts_Sud.STUP_COM_SUDMOD))
{
   case M_VAJ_MOD_SOUND:
      _root.Sound_Setting_Mc.gotoAndStop(_root.SUD_DSP_1);
      fc_com_Sud1SetHdlr();
      fc_com_Sud1Init();
      ColorCh_mc1 = [_root.Sound_Setting_Mc.SkinChg_eqSet_mc,_root.Sound_Setting_Mc.SkinChg_positionSet_mc,_root.Sound_Setting_Mc.SkinChg_loudnessOn_mc,_root.Sound_Setting_Mc.SkinChg_loudnessOff_mc,_root.Sound_Setting_Mc.SkinChg_aslHi_mc,_root.Sound_Setting_Mc.SkinChg_aslMid_mc,_root.Sound_Setting_Mc.SkinChg_aslLow_mc,_root.Sound_Setting_Mc.SkinChg_aslOff_mc,_root.Sound_Setting_Mc.SkinChg_svcMinus_mc,_root.Sound_Setting_Mc.SkinChg_svcPlus_mc];
      ColorCh_mc8 = [_root.Sound_Setting_Mc.Pat_Base190x26_1_Mc,_root.Sound_Setting_Mc.Pat_Base190x26_2_Mc,_root.Sound_Setting_Mc.Pat_Base190x26_3_Mc,_root.Sound_Setting_Mc.Pat_Base190x26_4_Mc,_root.Sound_Setting_Mc.Pat_Base190x26_5_Mc,_root.Sound_Setting_Mc.Pat_Base376x212_Mc,_root.Sound_Setting_Mc.Pat_Base116x26_Mc];
      break;
   case M_VAJ_MOD_SOUND2:
      _root.Sound_Setting_Mc.gotoAndStop(_root.SUD_DSP_2);
      fc_com_Sud2SetHdlr();
      fc_com_Sud2Init();
      ColorCh_mc1 = [_root.Sound_Setting_Mc.SkinChg_EQ1_mc,_root.Sound_Setting_Mc.SkinChg_EQ2_mc,_root.Sound_Setting_Mc.SkinChg_EQ3_mc,_root.Sound_Setting_Mc.SkinChg_EQ4_mc,_root.Sound_Setting_Mc.SkinChg_EQ5_mc,_root.Sound_Setting_Mc.SkinChg_flat_mc,_root.Sound_Setting_Mc.SkinChg_levelU_mc,_root.Sound_Setting_Mc.SkinChg_levelD_mc,_root.Sound_Setting_Mc.SkinChg_ss63_mc,_root.Sound_Setting_Mc.SkinChg_ss125_mc,_root.Sound_Setting_Mc.SkinChg_ss250_mc,_root.Sound_Setting_Mc.SkinChg_ss500_mc,_root.Sound_Setting_Mc.SkinChg_ss1k_mc,_root.Sound_Setting_Mc.SkinChg_ss4k_mc,_root.Sound_Setting_Mc.SkinChg_ss12k_mc];
      break;
   case M_VAJ_MOD_SOUND3:
      _root.Sound_Setting_Mc.gotoAndStop(_root.SUD_DSP_3);
      fc_com_Sud3SetHdlr();
      fc_com_Sud3Init();
      break;
   case M_VAJ_MOD_SOUND4:
      _root.Sound_Setting_Mc.gotoAndStop(_root.SUD_DSP_4);
      fc_com_Sud4SetHdlr();
      fc_com_Sud4Init();
      ColorCh_mc1 = [_root.Sound_Setting_Mc.SkinChg_off_mc,_root.Sound_Setting_Mc.SkinChg_faderBal_mc];
      break;
   case M_VAJ_MOD_SOUND5:
      _root.Sound_Setting_Mc.gotoAndStop(_root.SUD_DSP_5);
      fc_com_Sud5SetHdlr();
      fc_com_Sud5Init();
      ColorCh_mc1 = [_root.Sound_Setting_Mc.SkinChg_fadU_mc,_root.Sound_Setting_Mc.SkinChg_balL_mc,_root.Sound_Setting_Mc.SkinChg_balR_mc,_root.Sound_Setting_Mc.SkinChg_fadD_mc,_root.Sound_Setting_Mc.SkinChg_center_mc,_root.Sound_Setting_Mc.SkinChg_position_mc];
      ColorCh_mc8 = [_root.Sound_Setting_Mc.Pat_Base110x26_1_Mc,_root.Sound_Setting_Mc.Pat_Base110x26_2_Mc];
      break;
   case M_VAJ_MOD_SOUND6:
      _root.Sound_Setting_Mc.gotoAndStop(_root.SUD_DSP_6);
      fc_com_Sud6SetHdlr();
      fc_com_Sud6Init();
      ColorCh_mc1 = [_root.Sound_Setting_Mc.SkinChg_compact_mc,_root.Sound_Setting_Mc.SkinChg_sedan_mc,_root.Sound_Setting_Mc.SkinChg_wagon_mc,_root.Sound_Setting_Mc.SkinChg_miniVan_mc,_root.Sound_Setting_Mc.SkinChg_suv_mc,_root.Sound_Setting_Mc.SkinChg_small_mc,_root.Sound_Setting_Mc.SkinChg_truck_mc,_root.Sound_Setting_Mc.SkinChg_other_mc];
      break;
   case M_VAJ_MOD_DSP1:
   case M_VAJ_MOD_OFF:
}
ColorCh_mc2 = [_root.Sound_Setting_Mc.Pat_Bg_Mc];
ColorCh_mc5 = [_root.Sound_Setting_Mc.Pat_AvDisp_480x50_Mc];
if(nCurrentSkin == N_SKIN_BLUE)
{
   ColorCh_Cmd(ColorCh_mc1,ColorSet_Blue1);
   ColorCh_Cmd(ColorCh_mc2,ColorSet_Blue2);
   ColorCh_Cmd(ColorCh_mc3,ColorSet_Blue3);
   ColorCh_Cmd(ColorCh_mc5,ColorSet_Blue5);
   ColorCh_Cmd(ColorCh_mc8,ColorSet_Blue8);
}
else if(nCurrentSkin == N_SKIN_GREEN)
{
   ColorCh_Cmd(ColorCh_mc1,ColorSet_Green1);
   ColorCh_Cmd(ColorCh_mc2,ColorSet_Green2);
   ColorCh_Cmd(ColorCh_mc3,ColorSet_Green3);
   ColorCh_Cmd(ColorCh_mc5,ColorSet_Green5);
   ColorCh_Cmd(ColorCh_mc8,ColorSet_Green8);
}
else if(nCurrentSkin == N_SKIN_AMBER)
{
   ColorCh_Cmd(ColorCh_mc1,ColorSet_Amber1);
   ColorCh_Cmd(ColorCh_mc2,ColorSet_Amber2);
   ColorCh_Cmd(ColorCh_mc3,ColorSet_Amber3);
   ColorCh_Cmd(ColorCh_mc5,ColorSet_Amber5);
   ColorCh_Cmd(ColorCh_mc8,ColorSet_Amber8);
}
else
{
   ColorCh_Cmd(ColorCh_mc1,ColorSet_Black);
   ColorCh_Cmd(ColorCh_mc2,ColorSet_Black);
   ColorCh_Cmd(ColorCh_mc3,ColorSet_Black);
   ColorCh_Cmd(ColorCh_mc5,ColorSet_Black);
   ColorCh_Cmd(ColorCh_mc8,ColorSet_Black);
}
fc_com_SudUpdSts();
