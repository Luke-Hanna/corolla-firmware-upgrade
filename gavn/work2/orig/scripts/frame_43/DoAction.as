stop();
_root.mcAvFull = _root.Info2_Setting_Mc;
_root.Info2_Setting_Mc._x = 0;
ColorCh_mc1 = [_root.Info2_Setting_Mc.SkinChg_ver1_mc,_root.Info2_Setting_Mc.SkinChg_ver2_mc,_root.Info2_Setting_Mc.SkinChg_ver3_mc,_root.Info2_Setting_Mc.SkinChg_ver4_mc,_root.Info2_Setting_Mc.SkinChg_ver5_mc,_root.Info2_Setting_Mc.SkinChg_map_mc];
ColorCh_mc2 = [_root.Info2_Setting_Mc.Pat_Bg_Mc];
ColorCh_mc5 = [_root.Info2_Setting_Mc.Pat_AvDisp_480x50_Mc];
ColorCh_mc8 = [_root.Info2_Setting_Mc.Pat_Base200x26_Mc1,_root.Info2_Setting_Mc.Pat_Base200x26_Mc2];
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
fc_com_InVerSetHdlr();
fc_com_InVerUpdSts();
