stop();
_root.All_HfDbs_Mc = _root.All_Hfr_Mc;
_root.All_HfDbs_Mc.gotoAndStop("DBS");
this.fc_com_HfDbsDelHdlr();
this.fc_com_HfDbsSetHdlr();
fc_com_HfDbsUpdBtn();
fc_com_HfDbsUpdSts();
ColorCh_mc1 = [_root.All_HfDbs_Mc.SkinChg_phoneOn_mc,_root.All_HfDbs_Mc.SkinChg_phoneOff_mc,_root.All_HfDbs_Mc.SkinChg_playerOn_mc,_root.All_HfDbs_Mc.SkinChg_playerOff_mc,_root.All_HfDbs_Mc.SkinChg_default_mc];
ColorCh_mc2 = [_root.All_HfDbs_Mc.backgroud_mc];
ColorCh_mc5 = [_root.All_HfDbs_Mc.Pat_AvDisp_480x50_Mc];
ColorCh_mc8 = [_root.All_HfDbs_Mc.Pat_Base190x26_1_Mc,_root.All_HfDbs_Mc.Pat_Base190x26_2_Mc,_root.All_HfDbs_Mc.Pat_Base190x26_3_Mc,_root.All_HfDbs_Mc.Pat_Base190x26_4_Mc,_root.All_HfDbs_Mc.Pat_Base190x42_1_Mc];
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
