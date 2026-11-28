stop();
_root.All_HfPas_Mc = _root.All_Hfr_Mc;
_root.All_HfPas_Mc.gotoAndStop("INP_KEY");
ColorCh_mc1 = [_root.All_HfPas_Mc.SkinChg_key1_mc,_root.All_HfPas_Mc.SkinChg_key2_mc,_root.All_HfPas_Mc.SkinChg_key3_mc,_root.All_HfPas_Mc.SkinChg_key4_mc,_root.All_HfPas_Mc.SkinChg_key5_mc,_root.All_HfPas_Mc.SkinChg_key6_mc,_root.All_HfPas_Mc.SkinChg_key7_mc,_root.All_HfPas_Mc.SkinChg_key8_mc,_root.All_HfPas_Mc.SkinChg_key9_mc,_root.All_HfPas_Mc.SkinChg_key0_mc,_root.All_HfPas_Mc.SkinChg_amend_mc,_root.All_HfPas_Mc.SkinChg_done_mc];
ColorCh_mc2 = [_root.All_HfPas_Mc.background_mc];
ColorCh_mc5 = [_root.All_HfPas_Mc.Pat_AvDisp_480x50_Mc];
ColorCh_mc8 = [_root.All_HfPas_Mc.Pat_Base468x26_Mc1,_root.All_HfPas_Mc.Pat_Base468x26_Mc2];
if(nCurrentSkin == N_SKIN_BLUE)
{
   ColorCh_Cmd(ColorCh_mc1,ColorSet_Blue1);
   ColorCh_Cmd(ColorCh_mc2,ColorSet_Blue2);
   ColorCh_Cmd(ColorCh_mc5,ColorSet_Blue5);
   ColorCh_Cmd(ColorCh_mc8,ColorSet_Blue8);
}
if(nCurrentSkin == N_SKIN_GREEN)
{
   ColorCh_Cmd(ColorCh_mc1,ColorSet_Green1);
   ColorCh_Cmd(ColorCh_mc2,ColorSet_Green2);
   ColorCh_Cmd(ColorCh_mc5,ColorSet_Green5);
   ColorCh_Cmd(ColorCh_mc8,ColorSet_Green8);
}
if(nCurrentSkin == N_SKIN_AMBER)
{
   ColorCh_Cmd(ColorCh_mc1,ColorSet_Amber1);
   ColorCh_Cmd(ColorCh_mc2,ColorSet_Amber2);
   ColorCh_Cmd(ColorCh_mc5,ColorSet_Amber5);
   ColorCh_Cmd(ColorCh_mc8,ColorSet_Amber8);
}
if(nCurrentSkin == N_SKIN_BLACK)
{
   ColorCh_Cmd(ColorCh_mc1,ColorSet_Black);
   ColorCh_Cmd(ColorCh_mc2,ColorSet_Black);
   ColorCh_Cmd(ColorCh_mc5,ColorSet_Black);
   ColorCh_Cmd(ColorCh_mc8,ColorSet_Black);
}
this.fc_com_HfPasDelHdlr();
this.fc_com_HfPasSetHdlr();
this.fc_com_HfPasUpdBtn();
this.fc_com_HfPasUpdSts();
