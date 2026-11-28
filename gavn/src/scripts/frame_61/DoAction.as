function fc_HfTel_SkinClrBtnUpd()
{
   fc_comFirst_SkinClrBtnUpd(_root.Av_Mult_Mc.SkinChg_onHook_mc,Number(bf_sts_HfTel.STUP_HFTEL_BTN_ONHK));
   fc_comFirst_SkinClrBtnUpd(_root.Av_Mult_Mc.SkinChg_offHook_mc,Number(bf_sts_HfTel.STUP_HFTEL_BTN_OFFHK));
   fc_comFirst_SkinClrBtnUpd(_root.Av_Mult_Mc.SkinChg_micLevel_mc,Number(bf_sts_HfTel.STUP_HFTEL_BTN_MICLV));
   fc_comFirst_SkinClrBtnUpd(_root.All_HfTel_Mc.SkinChg_transfer_mc,Number(bf_sts_HfTel.STUP_HFTEL_BTN_TRN));
   fc_comFirst_SkinClrBtnUpd(_root.All_HfTel_Mc.SkinChg_dialTone_mc,Number(bf_sts_HfTel.STUP_HFTEL_BTN_TONE));
}
stop();
_root.mcAvFull = _root.All_HfTel_Mc;
switch(Number(bf_sts_HfTel.STUP_HFTEL_STS_MOD))
{
   case DRW_BLTEL_MOD_MICLEV:
      _root.All_HfTel_Mc.gotoAndStop("MIC");
      _root.All_HfTel_Mc._x = 0;
      break;
   case DRW_BLTEL_MOD_COMMIN:
   case DRW_BLTEL_MOD_COMMOUT:
   case DRW_BLTEL_MOD_CALL:
   case DRW_BLTEL_MOD_RECV:
      _root.All_HfTel_Mc.gotoAndStop("TOP");
      break;
   case DRW_BLTEL_MOD_TONE:
      _root.All_HfTel_Mc.gotoAndStop("TON");
}
this.fc_com_HfTelSetHdlr();
fc_HfTel_SkinClrBtnUpd();
ColorCh_mc1 = [_root.All_HfTel_Mc.SkinChg_transfer_mc,_root.All_HfTel_Mc.SkinChg_dialTone_mc,_root.All_HfTel_Mc.SkinChg_VolMin_mc,_root.All_HfTel_Mc.SkinChg_VolPlus_mc,_root.All_HfTel_Mc.SkinChg_send_mc,_root.All_HfTel_Mc.SkinChg_exit_mc,_root.All_HfTel_Mc.tab_dial_mc.SkinChg_key1_mc,_root.All_HfTel_Mc.tab_dial_mc.SkinChg_key2_mc,_root.All_HfTel_Mc.tab_dial_mc.SkinChg_key3_mc,_root.All_HfTel_Mc.tab_dial_mc.SkinChg_key4_mc,_root.All_HfTel_Mc.tab_dial_mc.SkinChg_key5_mc,_root.All_HfTel_Mc.tab_dial_mc.SkinChg_key6_mc,_root.All_HfTel_Mc.tab_dial_mc.SkinChg_key7_mc,_root.All_HfTel_Mc.tab_dial_mc.SkinChg_key8_mc,_root.All_HfTel_Mc.tab_dial_mc.SkinChg_key9_mc,_root.All_HfTel_Mc.tab_dial_mc.SkinChg_key0_mc,_root.All_HfTel_Mc.tab_dial_mc.SkinChg_keyStar_mc,_root.All_HfTel_Mc.tab_dial_mc.SkinChg_keyPnd_mc,_root.Av_Mult_Mc.SkinChg_micLevel_mc,_root.Av_Mult_Mc.SkinChg_onHook_mc,_root.Av_Mult_Mc.SkinChg_offHook_mc];
ColorCh_mc2 = [_root.All_HfTel_Mc.Pat_Bg_Mc];
ColorCh_mc8 = [_root.All_HfTel_Mc.PAT_BG_283x179_Mc,_root.All_HfTel_Mc.PAT_Base_274x26_Mc];
ColorCh_mc9 = [_root.All_HfTel_Mc.PAT_AVDisp_base_372x50_Mc];
ColorCh_mc11 = [_root.All_HfTel_Mc.Pat_indi141x22_Mc];
MltBgColorCh_mc = [_root.Av_Mult_Mc.Pat_BgLeft_190x272_Mc];
MltTtlColorCh_mc = [_root.Av_Mult_Mc.Pat_AvDisp_132x50_Mc,_root.Av_Mult_Mc.Pat_AvDisp2_132x50_Mc];
SrcBgColorCh_mc = [_root.Av_Mult_Mc.btn_AvSource_mc.Pat_SrcSwBg_Mc];
if(nCurrentSkin == N_SKIN_BLUE)
{
   ColorCh_Cmd(ColorCh_mc1,ColorSet_Blue1);
   ColorCh_Cmd(ColorCh_mc2,ColorSet_Blue2);
   ColorCh_Cmd(ColorCh_mc8,ColorSet_Blue8);
   ColorCh_Cmd(ColorCh_mc9,ColorSet_Blue9);
   ColorCh_Cmd(ColorCh_mc11,ColorSet_Blue11);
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
   ColorCh_Cmd(ColorCh_mc11,ColorSet_Green11);
   ColorCh_Cmd(MltBgColorCh_mc,ColorSet_Green2);
   ColorCh_Cmd(MltTtlColorCh_mc,ColorSet_Green9);
   ColorCh_Cmd(SrcBgColorCh_mc,ColorSet_Green4);
}
if(nCurrentSkin == N_SKIN_AMBER)
{
   ColorCh_Cmd(ColorCh_mc1,ColorSet_Amber1);
   ColorCh_Cmd(ColorCh_mc2,ColorSet_Amber2);
   ColorCh_Cmd(ColorCh_mc8,ColorSet_Amber8);
   ColorCh_Cmd(ColorCh_mc9,ColorSet_Amber9);
   ColorCh_Cmd(ColorCh_mc11,ColorSet_Amber11);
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
   ColorCh_Cmd(ColorCh_mc11,ColorSet_Black);
   ColorCh_Cmd(MltBgColorCh_mc,ColorSet_Black);
   ColorCh_Cmd(MltTtlColorCh_mc,ColorSet_Black);
   ColorCh_Cmd(SrcBgColorCh_mc,ColorSet_Black);
}
this.fc_com_HfTelUpdBtn();
this.fc_com_HfTelUpdSts();
