function fc_Inf_SkinClrBtnUpd()
{
   fc_comFirst_SkinClrBtnUpd(_root.Info_All_Mc.SkinChg_language_mc,Number(bf_sts_InTop.STUP_INTOP_BTN_LNG));
   fc_comFirst_SkinClrBtnUpd(_root.Info_All_Mc.SkinChg_security_mc,Number(bf_sts_InTop.STUP_INTOP_BTN_SEC));
   fc_comFirst_SkinClrBtnUpd(_root.Info_All_Mc.SkinChg_divxvod_mc,Number(bf_sts_InTop.STUP_INTOP_BTN_DIX));
   fc_comFirst_SkinClrBtnUpd(_root.Info_Setting_Mc.SkinChg_set_middle_mc,Number(bf_sts_InSet2.STUP_INSET2_BTN_DNSET));
   fc_comFirst_SkinClrBtnUpd(_root.Info_Setting_Mc.SkinChg_timedisp12_mc,Number(bf_sts_InSet1.STUP_INSET1_BTN_TIM12));
   fc_comFirst_SkinClrBtnUpd(_root.Info_Setting_Mc.SkinChg_timedisp24_mc,Number(bf_sts_InSet1.STUP_INSET1_BTN_TIM24));
   fc_comFirst_SkinClrBtnUpd(_root.Info_Setting_Mc.SkinChg_clockon_mc,Number(bf_sts_InSet1.STUP_INSET1_BTN_CLKON));
   fc_comFirst_SkinClrBtnUpd(_root.Info_Setting_Mc.SkinChg_clockoff_mc,Number(bf_sts_InSet1.STUP_INSET1_BTN_CLKOFF));
   fc_comFirst_SkinClrBtnUpd(_root.Info_Setting_Mc.SkinChg_zeroset_mc,Number(bf_sts_InSet1.STUP_INSET1_BTN_TZONE));
   fc_comFirst_SkinClrBtnUpd(_root.Info_Setting_Mc.SkinChg_set_day_mc,Number(bf_sts_InSet2.STUP_INSET2_BTN_DNDAY));
   fc_comFirst_SkinClrBtnUpd(_root.Info_Setting_Mc.SkinChg_set_night_mc,Number(bf_sts_InSet2.STUP_INSET2_BTN_DNNGT));
   fc_comFirst_SkinClrBtnUpd(_root.Info_Setting_Mc.SkinChg_setd_day_mc,Number(bf_sts_InSetD1.STUP_INSETD1_BTN_DNDAY));
   fc_comFirst_SkinClrBtnUpd(_root.Info_Setting_Mc.SkinChg_setd_night_mc,Number(bf_sts_InSetD1.STUP_INSETD1_BTN_DNNGT));
}
stop();
_root.mcAvFull = _root.Info_All_Mc;
fc_com_InTopDelHdlr();
fc_com_InSet1DelHdlr();
fc_com_InSet2DelHdlr();
fc_com_InTimDelHdlr();
fc_com_InDixDelHdlr();
fc_com_InChkDelHdlr();
fc_com_InVrcDelHdlr();
fc_com_InLnaDelHdlr();
fc_com_InLe1DelHdlr();
fc_com_InLe2DelHdlr();
fc_com_InLe3DelHdlr();
fc_com_InSetD1DelHdlr();
fc_com_InSetD2DelHdlr();
switch(nCurrentMode)
{
   case N_MODE_INTOP:
      _root.Info_All_Mc._x = 0;
      _root.Info_Setting_Mc._x = 500;
      _root.Info_All_Mc.gotoAndStop("INFO_TOP");
      ColorCh_mc1 = [_root.Info_All_Mc.SkinChg_setting_mc,_root.Info_All_Mc.SkinChg_avswversion_mc,_root.Info_All_Mc.SkinChg_divxvod_mc,_root.Info_All_Mc.SkinChg_syschk_mc,_root.Info_All_Mc.SkinChg_language_mc,_root.Info_All_Mc.SkinChg_security_mc,_root.Info_All_Mc.SkinChg_sdeject_mc,_root.Info_All_Mc.SkinChg_bluetooth_mc];
      fc_com_InTopSetHdlr();
      break;
   case N_MODE_INSET1:
      _root.Info_All_Mc._x = 500;
      _root.Info_Setting_Mc._x = 0;
      _root.Info_Setting_Mc.gotoAndStop("INFO_SETTING_PAGONE");
      ColorCh_mc1 = [_root.Info_Setting_Mc.SkinChg_green_mc,_root.Info_Setting_Mc.SkinChg_amber_mc,_root.Info_Setting_Mc.SkinChg_blue_mc,_root.Info_Setting_Mc.SkinChg_balck_mc,_root.Info_Setting_Mc.SkinChg_customized_mc,_root.Info_Setting_Mc.SkinChg_default_mc,_root.Info_Setting_Mc.SkinChg_clockon_mc,_root.Info_Setting_Mc.SkinChg_clockoff_mc,_root.Info_Setting_Mc.SkinChg_timedisp12_mc,_root.Info_Setting_Mc.SkinChg_timedisp24_mc,_root.Info_Setting_Mc.SkinChg_zeroset_mc,_root.Info_Setting_Mc.SkinChg_deletepersondata_mc,_root.Info_Setting_Mc.SkinChg_default_bottom_mc,_root.Info_Setting_Mc.SkinChg_listup_mc,_root.Info_Setting_Mc.SkinChg_listdn_mc];
      fc_com_InSet1SetHdlr();
      break;
   case N_MODE_INSET2:
      _root.Info_All_Mc._x = 500;
      _root.Info_Setting_Mc._x = 0;
      _root.Info_Setting_Mc.gotoAndStop("INFO_SETTING_PAGTWO");
      ColorCh_mc1 = [_root.Info_Setting_Mc.SkinChg_headlight_mc,_root.Info_Setting_Mc.SkinChg_time_mc,_root.Info_Setting_Mc.SkinChg_none_mc,_root.Info_Setting_Mc.SkinChg_set_day_mc,_root.Info_Setting_Mc.SkinChg_set_night_mc,_root.Info_Setting_Mc.SkinChg_customized_mc,_root.Info_Setting_Mc.SkinChg_set_middle_mc,_root.Info_Setting_Mc.SkinChg_voice_mc,_root.Info_Setting_Mc.SkinChg_guidetoneon_mc,_root.Info_Setting_Mc.SkinChg_guidetoneoff_mc,_root.Info_Setting_Mc.SkinChg_deletepersondata_mc,_root.Info_Setting_Mc.SkinChg_default_bottom_mc,_root.Info_Setting_Mc.SkinChg_listup_mc,_root.Info_Setting_Mc.SkinChg_listdn_mc];
      fc_com_InSet2SetHdlr();
      break;
   case N_MODE_INTIM:
      _root.Info_All_Mc._x = 500;
      _root.Info_Setting_Mc._x = 0;
      _root.Info_Setting_Mc.gotoAndStop("INFO_VIEW_SETTING");
      ColorCh_mc1 = [_root.Info_Setting_Mc.SkinChg_dhourup_mc,_root.Info_Setting_Mc.SkinChg_dminuteup_mc,_root.Info_Setting_Mc.SkinChg_dhourdn_mc,_root.Info_Setting_Mc.SkinChg_dminutedn_mc,_root.Info_Setting_Mc.SkinChg_nhourup_mc,_root.Info_Setting_Mc.SkinChg_nminuteup_mc,_root.Info_Setting_Mc.SkinChg_nhourdn_mc,_root.Info_Setting_Mc.SkinChg_nminutedn_mc,_root.Info_Setting_Mc.SkinChg_timedndone_mc];
      fc_com_InTimSetHdlr();
      break;
   case N_MODE_INDX1:
      _root.Info_All_Mc._x = 500;
      _root.Info_Setting_Mc._x = 0;
      _root.Info_Setting_Mc.gotoAndStop("INFO_DIVX_SET_UP_PGONE");
      ColorCh_mc1 = [_root.Info_Setting_Mc.SkinChg_register_mc,_root.Info_Setting_Mc.SkinChg_deregister_mc];
      fc_com_InDx1SetHdlr();
      break;
   case N_MODE_INDX2:
      _root.Info_All_Mc._x = 500;
      _root.Info_Setting_Mc._x = 0;
      _root.Info_Setting_Mc.gotoAndStop("INFO_DIVX_SET_UP_PGTWO");
      ColorCh_mc1 = [_root.Info_Setting_Mc.SkinChg_ok_mc];
      fc_com_InDx2SetHdlr();
      break;
   case N_MODE_INDX3:
      _root.Info_All_Mc._x = 500;
      _root.Info_Setting_Mc._x = 0;
      _root.Info_Setting_Mc.gotoAndStop("INFO_DIVX_SET_UP_PGTRD");
      ColorCh_mc1 = [_root.Info_Setting_Mc.SkinChg_yes_mc,_root.Info_Setting_Mc.SkinChg_no_mc];
      fc_com_InDx3SetHdlr();
      break;
   case N_MODE_INDX4:
      _root.Info_All_Mc._x = 500;
      _root.Info_Setting_Mc._x = 0;
      _root.Info_Setting_Mc.gotoAndStop("INFO_DIVX_SET_UP_PGFOUR");
      ColorCh_mc1 = [_root.Info_Setting_Mc.SkinChg_done_mc];
      fc_com_InDx4SetHdlr();
      break;
   case N_MODE_INCHK:
      _root.Info_All_Mc._x = 500;
      _root.Info_Setting_Mc._x = 0;
      _root.Info_Setting_Mc.gotoAndStop("INFO_SYSTEM_CHECK");
      fc_com_InChkSetHdlr();
      break;
   case N_MODE_INVRC:
      _root.Info_All_Mc._x = 500;
      _root.Info_Setting_Mc._x = 0;
      _root.Info_Setting_Mc.gotoAndStop("INFO_VOICE_SET1");
      ColorCh_mc1 = [_root.Info_Setting_Mc.SkinChg_voldn1_mc,_root.Info_Setting_Mc.SkinChg_volup1_mc,_root.Info_Setting_Mc.SkinChg_defaultvol_mc];
      fc_com_InVrcSetHdlr();
      break;
   case N_MODE_INTZN:
      _root.Info_All_Mc._x = 500;
      _root.Info_Setting_Mc._x = 0;
      _root.Info_Setting_Mc.gotoAndStop("INFO_TIME_SETTING");
      ColorCh_mc1 = [_root.Info_Setting_Mc.SkinChg_timezoneon_mc,_root.Info_Setting_Mc.SkinChg_timezoneoff_mc,_root.Info_Setting_Mc.SkinChg_minus_mc,_root.Info_Setting_Mc.SkinChg_plus_mc,_root.Info_Setting_Mc.SkinChg_tzdone_mc];
      fc_com_InTznSetHdlr();
      break;
   case N_MODE_INDEL:
      _root.Info_All_Mc._x = 500;
      _root.Info_Setting_Mc._x = 0;
      _root.Info_Setting_Mc.gotoAndStop("INFO_DELETE_PERSON");
      ColorCh_mc1 = [_root.Info_Setting_Mc.SkinChg_delete_mc,_root.Info_Setting_Mc.SkinChg_notdelete_mc];
      fc_com_InDelSetHdlr();
      break;
   case N_MODE_INLNA:
      _root.Info_All_Mc._x = 500;
      _root.Info_Setting_Mc._x = 0;
      _root.Info_Setting_Mc.gotoAndStop("INFO_LANGUAGE_US");
      ColorCh_mc1 = [_root.Info_Setting_Mc.SkinChg_text1_mc,_root.Info_Setting_Mc.SkinChg_text2_mc,_root.Info_Setting_Mc.SkinChg_text3_mc];
      fc_com_InLnaSetHdlr();
      break;
   case N_MODE_INLE1:
      _root.Info_All_Mc._x = 500;
      _root.Info_Setting_Mc._x = 0;
      _root.Info_Setting_Mc.gotoAndStop("INFO_DSPLANG_EU1");
      ColorCh_mc1 = [_root.Info_Setting_Mc.SkinChg_text1_mc,_root.Info_Setting_Mc.SkinChg_text2_mc,_root.Info_Setting_Mc.SkinChg_text3_mc,_root.Info_Setting_Mc.SkinChg_text4_mc,_root.Info_Setting_Mc.SkinChg_text5_mc,_root.Info_Setting_Mc.SkinChg_text6_mc,_root.Info_Setting_Mc.SkinChg_text7_mc,_root.Info_Setting_Mc.SkinChg_text8_mc,_root.Info_Setting_Mc.SkinChg_text9_mc,_root.Info_Setting_Mc.SkinChg_text10_mc,_root.Info_Setting_Mc.SkinChg_language1_mc,_root.Info_Setting_Mc.SkinChg_addotherlanguage_mc,_root.Info_Setting_Mc.SkinChg_listup_mc,_root.Info_Setting_Mc.SkinChg_listdn_mc];
      fc_com_InLe1SetHdlr();
      break;
   case N_MODE_INLE2:
      _root.Info_All_Mc._x = 500;
      _root.Info_Setting_Mc._x = 0;
      _root.Info_Setting_Mc.gotoAndStop("INFO_DSPLANG_EU2");
      ColorCh_mc1 = [_root.Info_Setting_Mc.SkinChg_text1_mc,_root.Info_Setting_Mc.SkinChg_text2_mc,_root.Info_Setting_Mc.SkinChg_text3_mc,_root.Info_Setting_Mc.SkinChg_text4_mc,_root.Info_Setting_Mc.SkinChg_text5_mc,_root.Info_Setting_Mc.SkinChg_text6_mc,_root.Info_Setting_Mc.SkinChg_text7_mc,_root.Info_Setting_Mc.SkinChg_text8_mc,_root.Info_Setting_Mc.SkinChg_text9_mc,_root.Info_Setting_Mc.SkinChg_text10_mc,_root.Info_Setting_Mc.SkinChg_language1_mc,_root.Info_Setting_Mc.SkinChg_addotherlanguage_mc,_root.Info_Setting_Mc.SkinChg_listup_mc,_root.Info_Setting_Mc.SkinChg_listdn_mc];
      fc_com_InLe2SetHdlr();
      break;
   case N_MODE_INLE3:
      _root.Info_All_Mc._x = 500;
      _root.Info_Setting_Mc._x = 0;
      _root.Info_Setting_Mc.gotoAndStop("INFO_LANGUAGE_EU");
      ColorCh_mc1 = [_root.Info_Setting_Mc.SkinChg_text1_mc,_root.Info_Setting_Mc.SkinChg_text2_mc,_root.Info_Setting_Mc.SkinChg_text3_mc,_root.Info_Setting_Mc.SkinChg_text4_mc,_root.Info_Setting_Mc.SkinChg_text5_mc,_root.Info_Setting_Mc.SkinChg_text6_mc,_root.Info_Setting_Mc.SkinChg_text7_mc,_root.Info_Setting_Mc.SkinChg_language1_mc,_root.Info_Setting_Mc.SkinChg_addotherlanguage_mc];
      fc_com_InLe3SetHdlr();
      break;
   case N_MODE_INSEC1:
      _root.Info_All_Mc._x = 500;
      _root.Info_Setting_Mc._x = 0;
      _root.Info_Setting_Mc.gotoAndStop("INFO_SECURITY1");
      ColorCh_mc1 = [_root.Info_Setting_Mc.SkinChg_on_mc,_root.Info_Setting_Mc.SkinChg_off_mc];
      fc_com_InSec1SetHdlr();
      break;
   case N_MODE_INSEC2:
      _root.Info_All_Mc._x = 500;
      _root.Info_Setting_Mc._x = 0;
      _root.Info_Setting_Mc.gotoAndStop("INFO_SECURITY2");
      ColorCh_mc1 = [_root.Info_Setting_Mc.SkinChg_num1_mc,_root.Info_Setting_Mc.SkinChg_num2_mc,_root.Info_Setting_Mc.SkinChg_num3_mc,_root.Info_Setting_Mc.SkinChg_num4_mc,_root.Info_Setting_Mc.SkinChg_num5_mc,_root.Info_Setting_Mc.SkinChg_num6_mc,_root.Info_Setting_Mc.SkinChg_num7_mc,_root.Info_Setting_Mc.SkinChg_num8_mc,_root.Info_Setting_Mc.SkinChg_num9_mc,_root.Info_Setting_Mc.SkinChg_num0_mc,_root.Info_Setting_Mc.SkinChg_numbs_mc,_root.Info_Setting_Mc.SkinChg_numdon_mc];
      fc_com_InSec2SetHdlr();
      break;
   case N_MODE_INSEC3:
      _root.Info_All_Mc._x = 500;
      _root.Info_Setting_Mc._x = 0;
      _root.Info_Setting_Mc.gotoAndStop("INFO_SECURITY3");
      ColorCh_mc1 = [_root.Info_Setting_Mc.SkinChg_num1_mc,_root.Info_Setting_Mc.SkinChg_num2_mc,_root.Info_Setting_Mc.SkinChg_num3_mc,_root.Info_Setting_Mc.SkinChg_num4_mc,_root.Info_Setting_Mc.SkinChg_num5_mc,_root.Info_Setting_Mc.SkinChg_num6_mc,_root.Info_Setting_Mc.SkinChg_num7_mc,_root.Info_Setting_Mc.SkinChg_num8_mc,_root.Info_Setting_Mc.SkinChg_num9_mc,_root.Info_Setting_Mc.SkinChg_num0_mc,_root.Info_Setting_Mc.SkinChg_numbs_mc,_root.Info_Setting_Mc.SkinChg_numdon_mc];
      fc_com_InSec3SetHdlr();
      break;
   case N_MODE_INSEC4:
      _root.Info_All_Mc._x = 500;
      _root.Info_Setting_Mc._x = 0;
      _root.Info_Setting_Mc.gotoAndStop("INFO_SECURITY4");
      ColorCh_mc1 = [_root.Info_Setting_Mc.SkinChg_num1_mc,_root.Info_Setting_Mc.SkinChg_num2_mc,_root.Info_Setting_Mc.SkinChg_num3_mc,_root.Info_Setting_Mc.SkinChg_num4_mc,_root.Info_Setting_Mc.SkinChg_num5_mc,_root.Info_Setting_Mc.SkinChg_num6_mc,_root.Info_Setting_Mc.SkinChg_num7_mc,_root.Info_Setting_Mc.SkinChg_num8_mc,_root.Info_Setting_Mc.SkinChg_num9_mc,_root.Info_Setting_Mc.SkinChg_num0_mc,_root.Info_Setting_Mc.SkinChg_numbs_mc,_root.Info_Setting_Mc.SkinChg_numdon_mc];
      fc_com_InSec4SetHdlr();
      break;
   case N_MODE_INBLT:
      _root.Info_All_Mc._x = 500;
      _root.Info_Setting_Mc._x = 0;
      _root.Info_Setting_Mc.gotoAndStop("INFO_BLUETOOTH");
      ColorCh_mc1 = [_root.Info_Setting_Mc.SkinChg_rd_mc,_root.Info_Setting_Mc.SkinChg_cp_mc,_root.Info_Setting_Mc.SkinChg_cpp_mc,_root.Info_Setting_Mc.SkinChg_dbs_mc,_root.Info_Setting_Mc.SkinChg_ps_mc];
      fc_com_InBltSetHdlr();
      break;
   case N_MODE_INSD:
      _root.Info_All_Mc._x = 500;
      _root.Info_Setting_Mc._x = 0;
      _root.Info_Setting_Mc.gotoAndStop("INFO_SD_EJECT");
      fc_com_InSdSetHdlr();
      break;
   case N_MODE_INSETD1:
      _root.Info_All_Mc._x = 500;
      _root.Info_Setting_Mc._x = 0;
      _root.Info_Setting_Mc.gotoAndStop("INFO_SETTINGDA_PAGONE");
      ColorCh_mc1 = [_root.Info_Setting_Mc.SkinChg_green_mc,_root.Info_Setting_Mc.SkinChg_amber_mc,_root.Info_Setting_Mc.SkinChg_blue_mc,_root.Info_Setting_Mc.SkinChg_balck_mc,_root.Info_Setting_Mc.SkinChg_customized_mc,_root.Info_Setting_Mc.SkinChg_default_mc,_root.Info_Setting_Mc.SkinChg_headlight_mc,_root.Info_Setting_Mc.SkinChg_none_mc,_root.Info_Setting_Mc.SkinChg_setd_day_mc,_root.Info_Setting_Mc.SkinChg_setd_night_mc,_root.Info_Setting_Mc.SkinChg_customized_mc,_root.Info_Setting_Mc.SkinChg_voice_mc,_root.Info_Setting_Mc.SkinChg_deletepersondata_mc,_root.Info_Setting_Mc.SkinChg_default_bottom_mc,_root.Info_Setting_Mc.SkinChg_listup_mc,_root.Info_Setting_Mc.SkinChg_listdn_mc];
      fc_com_InSetD1SetHdlr();
      break;
   case N_MODE_INSETD2:
      _root.Info_All_Mc._x = 500;
      _root.Info_Setting_Mc._x = 0;
      _root.Info_Setting_Mc.gotoAndStop("INFO_SETTINGDA_PAGTWO");
      ColorCh_mc1 = [_root.Info_Setting_Mc.SkinChg_guidetoneon_mc,_root.Info_Setting_Mc.SkinChg_guidetoneoff_mc,_root.Info_Setting_Mc.SkinChg_deletepersondata_mc,_root.Info_Setting_Mc.SkinChg_default_bottom_mc,_root.Info_Setting_Mc.SkinChg_listup_mc,_root.Info_Setting_Mc.SkinChg_listdn_mc];
      fc_com_InSetD2SetHdlr();
}
fc_Inf_SkinClrBtnUpd();
ColorCh_mc2 = [_root.Info_Setting_Mc.background_mc,_root.Info_All_Mc.Pat_Bg_Mc];
ColorCh_mc3 = [_root.Av_Mult_Mc.btn_AvSource_mc.SkinChg_Source1_Mc,_root.Av_Mult_Mc.btn_AvSource_mc.SkinChg_Source2_Mc,_root.Av_Mult_Mc.btn_AvSource_mc.SkinChg_Source3_Mc,_root.Av_Mult_Mc.btn_AvSource_mc.SkinChg_Source4_Mc,_root.Av_Mult_Mc.btn_AvSource_mc.SkinChg_Source5_Mc,_root.Av_Mult_Mc.btn_AvSource_mc.SkinChg_SourceUD_Mc,_root.Av_Mult_Mc.btn_AvSource_mc.SkinChg_Source6_Mc];
SrcBgColorCh_mc = [_root.Av_Mult_Mc.btn_AvSource_mc.Pat_SrcSwBg_Mc];
ColorCh_mc5 = [_root.Info_Setting_Mc.Pat_AvDisp_480x50_Mc];
ColorCh_mc8 = [_root.Info_Setting_Mc.Pat_Bg_Mc,_root.Info_Setting_Mc.Pat_Base190x26_Mc1,_root.Info_Setting_Mc.Pat_Base190x26_Mc2,_root.Info_Setting_Mc.Pat_Base190x26_Mc3,_root.Info_Setting_Mc.Pat_Base190x26_Mc4,_root.Info_Setting_Mc.Pat_Base190x26_Mc5,_root.Info_Setting_Mc.Pat_Base190x26_Mc6,_root.Info_Setting_Mc.Pat_Base190x26_Mc,_root.Info_Setting_Mc.Pat_Base300x26_Mc,_root.Info_Setting_Mc.Pat_Base190x42_Mc,_root.Info_Setting_Mc.Pat_Base116x26_Mc,_root.Info_Setting_Mc.Pat_Base150x26_Mc1,_root.Info_Setting_Mc.Pat_Base150x26_Mc2,_root.Info_Setting_Mc.Pat_Base464x26_Mc];
ColorCh_mc12 = [_root.Info_Setting_Mc.ind_listbase_mc,_root.Info_Setting_Mc.Pat_Bar_Base_380x10_Mc];
if(nCurrentSkin == N_SKIN_BLUE)
{
   ColorCh_Cmd(ColorCh_mc1,ColorSet_Blue1);
   ColorCh_Cmd(ColorCh_mc2,ColorSet_Blue2);
   ColorCh_Cmd(ColorCh_mc3,ColorSet_Blue3);
   ColorCh_Cmd(ColorCh_mc5,ColorSet_Blue5);
   ColorCh_Cmd(ColorCh_mc8,ColorSet_Blue8);
   ColorCh_Cmd(ColorCh_mc12,ColorSet_Blue12);
   ColorCh_Cmd(SrcBgColorCh_mc,ColorSet_Blue4);
}
else if(nCurrentSkin == N_SKIN_GREEN)
{
   ColorCh_Cmd(ColorCh_mc1,ColorSet_Green1);
   ColorCh_Cmd(ColorCh_mc2,ColorSet_Green2);
   ColorCh_Cmd(ColorCh_mc3,ColorSet_Green3);
   ColorCh_Cmd(ColorCh_mc5,ColorSet_Green5);
   ColorCh_Cmd(ColorCh_mc8,ColorSet_Green8);
   ColorCh_Cmd(ColorCh_mc12,ColorSet_Green12);
   ColorCh_Cmd(SrcBgColorCh_mc,ColorSet_Green4);
}
else if(nCurrentSkin == N_SKIN_AMBER)
{
   ColorCh_Cmd(ColorCh_mc1,ColorSet_Amber1);
   ColorCh_Cmd(ColorCh_mc2,ColorSet_Amber2);
   ColorCh_Cmd(ColorCh_mc3,ColorSet_Amber3);
   ColorCh_Cmd(ColorCh_mc5,ColorSet_Amber5);
   ColorCh_Cmd(ColorCh_mc8,ColorSet_Amber8);
   ColorCh_Cmd(ColorCh_mc12,ColorSet_Amber12);
   ColorCh_Cmd(SrcBgColorCh_mc,ColorSet_Amber4);
}
else
{
   ColorCh_Cmd(ColorCh_mc1,ColorSet_Black);
   ColorCh_Cmd(ColorCh_mc2,ColorSet_Black);
   ColorCh_Cmd(ColorCh_mc3,ColorSet_Black);
   ColorCh_Cmd(ColorCh_mc5,ColorSet_Black);
   ColorCh_Cmd(ColorCh_mc8,ColorSet_Black);
   ColorCh_Cmd(ColorCh_mc12,ColorSet_Black);
   ColorCh_Cmd(SrcBgColorCh_mc,ColorSet_Black);
}
switch(nCurrentMode)
{
   case N_MODE_INTOP:
      fc_com_InTopUpdSts();
      break;
   case N_MODE_INSET1:
      fc_com_InSet1UpdSts();
      break;
   case N_MODE_INSET2:
      fc_com_InSet2UpdSts();
      break;
   case N_MODE_INTIM:
      fc_com_InTimUpdSts();
      break;
   case N_MODE_INDX1:
      fc_com_InDx1UpdSts();
      break;
   case N_MODE_INDX2:
      fc_com_InDx2UpdSts();
      break;
   case N_MODE_INDX3:
      fc_com_InDx3UpdSts();
      break;
   case N_MODE_INDX4:
      fc_com_InDx4UpdSts();
      break;
   case N_MODE_INCHK:
      fc_com_InChkUpdSts();
      break;
   case N_MODE_INVRC:
      fc_com_InVrcUpdSts();
      break;
   case N_MODE_INTZN:
      fc_com_InTznUpdSts();
      break;
   case N_MODE_INDEL:
      fc_com_InDelUpdSts();
      break;
   case N_MODE_INLNA:
      fc_com_InLnaUpdSts();
      break;
   case N_MODE_INLE1:
      fc_com_InLe1UpdSts();
      break;
   case N_MODE_INLE2:
      fc_com_InLe2UpdSts();
      break;
   case N_MODE_INLE3:
      fc_com_InLe3UpdSts();
      break;
   case N_MODE_INSEC1:
      fc_com_InSec1UpdSts();
      break;
   case N_MODE_INSEC2:
      fc_com_InSec2UpdSts();
      break;
   case N_MODE_INSEC3:
      fc_com_InSec3UpdSts();
      break;
   case N_MODE_INSEC4:
      fc_com_InSec4UpdSts();
      break;
   case N_MODE_INBLT:
      fc_com_InBltUpdSts();
      break;
   case N_MODE_INSD:
      fc_com_InSdUpdSts();
      break;
   case N_MODE_INSETD1:
      fc_com_InSetD1UpdSts();
      break;
   case N_MODE_INSETD2:
      fc_com_InSetD2UpdSts();
}
