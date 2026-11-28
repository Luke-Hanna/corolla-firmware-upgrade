stop();
_root.All_HfDtl_Mc = _root.All_Hfr_Mc;
_root.All_HfDtl_Mc.gotoAndStop("DMN_DTL");
this.fc_com_HfDtlDelHdlr();
this.fc_com_HfDtlSetHdlr();
ColorCh_mc1 = [_root.All_HfDtl_Mc.SkinChg_headuint_mc,_root.All_HfDtl_Mc.SkinChg_device_mc,_root.All_HfDtl_Mc.SkinChg_default_mc];
ColorCh_mc2 = [_root.All_HfDtl_Mc.Pat_Bg_Mc];
ColorCh_mc5 = [_root.All_HfDtl_Mc.Pat_AvDisp_480x50_Mc];
ColorCh_mc8 = [_root.All_HfDtl_Mc.Pat_Base190x26_1_Mc,_root.All_HfDtl_Mc.Pat_Base190x26_2_Mc,_root.All_HfDtl_Mc.Pat_Base190x26_3_Mc,_root.All_HfDtl_Mc.Pat_Base190x42_1_Mc];
if(nCurrentSkin == N_SKIN_BLUE)
{
   ColorCh_Cmd(ColorCh_mc1,ColorSet_Blue1);
   ColorCh_Cmd(ColorCh_mc2,ColorSet_Blue2);
   ColorCh_Cmd(ColorCh_mc5,ColorSet_Blue5);
   ColorCh_Cmd(ColorCh_mc8,ColorSet_Blue8);
}
else if(nCurrentSkin == N_SKIN_GREEN)
{
   ColorCh_Cmd(ColorCh_mc1,ColorSet_Green1);
   ColorCh_Cmd(ColorCh_mc2,ColorSet_Green2);
   ColorCh_Cmd(ColorCh_mc5,ColorSet_Green5);
   ColorCh_Cmd(ColorCh_mc8,ColorSet_Green8);
}
else if(nCurrentSkin == N_SKIN_AMBER)
{
   ColorCh_Cmd(ColorCh_mc1,ColorSet_Amber1);
   ColorCh_Cmd(ColorCh_mc2,ColorSet_Amber2);
   ColorCh_Cmd(ColorCh_mc5,ColorSet_Amber5);
   ColorCh_Cmd(ColorCh_mc8,ColorSet_Amber8);
}
else
{
   ColorCh_Cmd(ColorCh_mc1,ColorSet_Black);
   ColorCh_Cmd(ColorCh_mc2,ColorSet_Black);
   ColorCh_Cmd(ColorCh_mc5,ColorSet_Black);
   ColorCh_Cmd(ColorCh_mc8,ColorSet_Black);
}
fc_com_HfDtlUpdBtn();
fc_com_HfDtlUpdSts();
