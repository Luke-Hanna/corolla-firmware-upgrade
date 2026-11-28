stop();
_root.mcAvSet = _root.All_Hfr_Mc;
switch(Number(bf_sts_HfDin.STUP_HFDIN_STS_MOD))
{
   case DRW_BLDIN_TOP:
      _root.All_HfDin_Mc.gotoAndStop("TOP");
      _root.fc_com_HfDinSetHdlr();
      break;
   case DRW_BLDIN_NOCON:
      _root.All_HfDin_Mc.gotoAndStop("NOCON");
      _root.fc_com_HfDinSetHdlr();
}
if(Number(bf_sts_HfDin.STUP_HFDIN_BTN_OFFHK) == DRW_BTNATR_NONE)
{
   _root.Av_Mult_Mc.SkinChg_offHook_mc.gotoAndStop(1);
}
else
{
   _root.Av_Mult_Mc.SkinChg_offHook_mc.gotoAndStop(2);
}
if(Number(bf_sts_HfDin.STUP_HFDIN_BTN_ONHK) == DRW_BTNATR_NONE)
{
   _root.Av_Mult_Mc.SkinChg_onHook_mc.gotoAndStop(1);
}
else
{
   _root.Av_Mult_Mc.SkinChg_onHook_mc.gotoAndStop(2);
}
if(Number(bf_sts_HfDin.STUP_HFDIN_BTN_MICLV) == DRW_BTNATR_NONE)
{
   _root.Av_Mult_Mc.SkinChg_micLevel_mc.gotoAndStop(1);
}
else
{
   _root.Av_Mult_Mc.SkinChg_micLevel_mc.gotoAndStop(2);
}
ColorCh_mc1 = [_root.All_HfDin_Mc.tab_dial_mc.SkinChg_key1_mc,_root.All_HfDin_Mc.tab_dial_mc.SkinChg_key2_mc,_root.All_HfDin_Mc.tab_dial_mc.SkinChg_key3_mc,_root.All_HfDin_Mc.tab_dial_mc.SkinChg_key4_mc,_root.All_HfDin_Mc.tab_dial_mc.SkinChg_key5_mc,_root.All_HfDin_Mc.tab_dial_mc.SkinChg_key6_mc,_root.All_HfDin_Mc.tab_dial_mc.SkinChg_key7_mc,_root.All_HfDin_Mc.tab_dial_mc.SkinChg_key8_mc,_root.All_HfDin_Mc.tab_dial_mc.SkinChg_key9_mc,_root.All_HfDin_Mc.tab_dial_mc.SkinChg_key0_mc,_root.All_HfDin_Mc.tab_dial_mc.SkinChg_key0_mc,_root.All_HfDin_Mc.tab_dial_mc.SkinChg_keyStar_mc,_root.All_HfDin_Mc.tab_dial_mc.SkinChg_keyPnd_mc,_root.All_HfDin_Mc.SkinChg_clear_mc,_root.All_HfDin_Mc.SkinChg_setting_mc,_root.All_HfDin_Mc.SkinChg_message_mc,_root.All_HfDin_Mc.SkinChg_contact_mc,_root.Av_Mult_Mc.SkinChg_offHook_mc,_root.Av_Mult_Mc.SkinChg_onHook_mc,_root.Av_Mult_Mc.SkinChg_micLevel_mc];
ColorCh_mc2 = [_root.All_HfDin_Mc.Pat_Bg_Mc];
ColorCh_mc3 = [_root.Av_Mult_Mc.btn_AvSource_mc.SkinChg_Source1_Mc,_root.Av_Mult_Mc.btn_AvSource_mc.SkinChg_Source2_Mc,_root.Av_Mult_Mc.btn_AvSource_mc.SkinChg_Source3_Mc,_root.Av_Mult_Mc.btn_AvSource_mc.SkinChg_Source4_Mc,_root.Av_Mult_Mc.btn_AvSource_mc.SkinChg_Source5_Mc,_root.Av_Mult_Mc.btn_AvSource_mc.SkinChg_SourceUD_Mc,_root.Av_Mult_Mc.btn_AvSource_mc.SkinChg_Source6_Mc];
ColorCh_mc8 = [_root.All_HfDin_Mc.PAT_Base_274x26_Mc,_root.All_HfDin_Mc.PAT_BG_283x179_Mc];
ColorCh_mc9 = [_root.All_HfDin_Mc.PAT_AVDisp_base_372x50_Mc];
MltBgColorCh_mc = [_root.Av_Mult_Mc.Pat_BgLeft_190x272_Mc];
MltTtlColorCh_mc = [_root.Av_Mult_Mc.Pat_AvDisp_132x50_Mc,_root.Av_Mult_Mc.Pat_AvDisp2_132x50_Mc];
SrcBgColorCh_mc = [_root.Av_Mult_Mc.btn_AvSource_mc.Pat_SrcSwBg_Mc];
if(nCurrentSkin == N_SKIN_BLUE)
{
   ColorCh_Cmd(ColorCh_mc1,ColorSet_Blue1);
   ColorCh_Cmd(ColorCh_mc2,ColorSet_Blue2);
   ColorCh_Cmd(ColorCh_mc3,ColorSet_Blue3);
   ColorCh_Cmd(ColorCh_mc8,ColorSet_Blue8);
   ColorCh_Cmd(ColorCh_mc9,ColorSet_Blue9);
   ColorCh_Cmd(MltBgColorCh_mc,ColorSet_Blue2);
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
   ColorCh_Cmd(MltBgColorCh_mc,ColorSet_Green2);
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
   ColorCh_Cmd(MltBgColorCh_mc,ColorSet_Amber2);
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
   ColorCh_Cmd(MltBgColorCh_mc,ColorSet_Black);
   ColorCh_Cmd(MltTtlColorCh_mc,ColorSet_Black);
   ColorCh_Cmd(SrcBgColorCh_mc,ColorSet_Black);
}
_root.fc_com_HfDinUpdSts();
_root.fc_com_HfDinUpdBtn();
