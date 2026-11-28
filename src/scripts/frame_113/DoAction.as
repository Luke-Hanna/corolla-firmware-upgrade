stop();
_root.mcAvFull = _root.Sec_Mc;
switch(nCurrentMode)
{
   case N_MODE_SEC:
      _root.Sec_Mc._x = 0;
      _root.Sec_Mc.gotoAndStop("SEC_TOP");
      fc_com_Sec1SetHdlr();
      fc_com_Sec1UpdSts();
      break;
   case N_MODE_MST:
      _root.Sec_Mc._x = 0;
      _root.Sec_Mc.gotoAndStop("SEC_MST");
      fc_com_Sec2SetHdlr();
      fc_com_Sec2UpdSts();
      break;
   case N_MODE_NOSEC:
      _root.Sec_Mc._x = 0;
      _root.Sec_Mc.gotoAndStop("SEC_NO");
      fc_com_Sec3SetHdlr();
      fc_com_Sec3UpdSts();
}
ColorCh_mc1 = [_root.Sec_Mc.SkinChg_num1_mc,_root.Sec_Mc.SkinChg_num2_mc,_root.Sec_Mc.SkinChg_num3_mc,_root.Sec_Mc.SkinChg_num4_mc,_root.Sec_Mc.SkinChg_num5_mc,_root.Sec_Mc.SkinChg_num6_mc,_root.Sec_Mc.SkinChg_num7_mc,_root.Sec_Mc.SkinChg_num8_mc,_root.Sec_Mc.SkinChg_num9_mc,_root.Sec_Mc.SkinChg_num0_mc,_root.Sec_Mc.SkinChg_numbs_mc,_root.Sec_Mc.SkinChg_numdon_mc];
ColorCh_mc2 = [_root.Sec_Mc.Pat_Bg_Mc];
ColorCh_mc5 = [_root.Sec_Mc.Pat_AvDisp_480x50_Mc];
ColorCh_mc8 = [_root.Sec_Mc.Pat_Base464x26_Mc,_root.Sec_Mc.Pat_Frame420x180_Mc];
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
