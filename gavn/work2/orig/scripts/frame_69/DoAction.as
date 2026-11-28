stop();
_root.mcAvSet = _root.All_Hfr_Mc;
switch(Number(bf_sts_Hfr.STUP_HFR_STR_CURPAG))
{
   case 0:
      _root.All_Hfr_Mc.gotoAndStop("TOP");
      _root.All_Hfr_Mc.btn_scrBar_mc._y = 99;
      break;
   case 1:
      _root.All_Hfr_Mc.gotoAndStop("PAG2");
      _root.All_Hfr_Mc.btn_scrBar_mc._y = 120;
}
this.fc_com_HfrDelHdlr();
this.fc_com_HfrSetHdlr();
ColorCh_mc1 = [_root.All_Hfr_Mc.SkinChg_headsFreeOn_mc,_root.All_Hfr_Mc.SkinChg_headsFreeOff_mc,_root.All_Hfr_Mc.SkinChg_AuAnsOn_mc,_root.All_Hfr_Mc.SkinChg_AuAnsOff_mc,_root.All_Hfr_Mc.SkinChg_AuConOn_mc,_root.All_Hfr_Mc.SkinChg_AuConOff_mc,_root.All_Hfr_Mc.SkinChg_blueTooOn_mc,_root.All_Hfr_Mc.SkinChg_blueTooOff_mc,_root.All_Hfr_Mc.SkinChg_AtPkOn_mc,_root.All_Hfr_Mc.SkinChg_AtPkOff_mc,_root.All_Hfr_Mc.SkinChg_pagUp_mc,_root.All_Hfr_Mc.SkinChg_pagDn_mc,_root.All_Hfr_Mc.SkinChg_default_mc,_root.All_Hfr_Mc.SkinChg_connect_mc,_root.All_Hfr_Mc.SkinChg_volume_mc];
ColorCh_mc7 = [_root.All_Hfr_Mc.background_mc];
ColorCh_mc8 = [_root.All_Hfr_Mc.Pat_Base152x26_Mc1,_root.All_Hfr_Mc.Pat_Base152x26_Mc2,_root.All_Hfr_Mc.Pat_Base152x42_Mc,_root.All_Hfr_Mc.Pat_Base152x42_Mc2];
ColorCh_mc9 = [_root.All_Hfr_Mc.Pat_AvDisp_372x50_Mc];
ColorCh_mc12 = [_root.All_Hfr_Mc.btn_srcBas_mc];
SrcBgColorCh_mc = [_root.Av_Mult_Mc.btn_AvSource_mc.Pat_SrcSwBg_Mc];
if(nCurrentSkin == N_SKIN_BLUE)
{
   ColorCh_Cmd(ColorCh_mc1,ColorSet_Blue1);
   ColorCh_Cmd(ColorCh_mc7,ColorSet_Blue7);
   ColorCh_Cmd(ColorCh_mc8,ColorSet_Blue8);
   ColorCh_Cmd(ColorCh_mc9,ColorSet_Blue9);
   ColorCh_Cmd(ColorCh_mc12,ColorSet_Blue12);
   ColorCh_Cmd(SrcBgColorCh_mc,ColorSet_Blue4);
}
if(nCurrentSkin == N_SKIN_GREEN)
{
   ColorCh_Cmd(ColorCh_mc1,ColorSet_Green1);
   ColorCh_Cmd(ColorCh_mc7,ColorSet_Green7);
   ColorCh_Cmd(ColorCh_mc8,ColorSet_Green8);
   ColorCh_Cmd(ColorCh_mc9,ColorSet_Green9);
   ColorCh_Cmd(ColorCh_mc12,ColorSet_Green12);
   ColorCh_Cmd(SrcBgColorCh_mc,ColorSet_Green4);
}
if(nCurrentSkin == N_SKIN_AMBER)
{
   ColorCh_Cmd(ColorCh_mc1,ColorSet_Amber1);
   ColorCh_Cmd(ColorCh_mc7,ColorSet_Amber7);
   ColorCh_Cmd(ColorCh_mc8,ColorSet_Amber8);
   ColorCh_Cmd(ColorCh_mc9,ColorSet_Amber9);
   ColorCh_Cmd(ColorCh_mc12,ColorSet_Amber12);
   ColorCh_Cmd(SrcBgColorCh_mc,ColorSet_Amber4);
}
if(nCurrentSkin == N_SKIN_BLACK)
{
   ColorCh_Cmd(ColorCh_mc1,ColorSet_Black);
   ColorCh_Cmd(ColorCh_mc7,ColorSet_Black);
   ColorCh_Cmd(ColorCh_mc8,ColorSet_Black);
   ColorCh_Cmd(ColorCh_mc9,ColorSet_Black);
   ColorCh_Cmd(ColorCh_mc12,ColorSet_Black);
   ColorCh_Cmd(SrcBgColorCh_mc,ColorSet_Black);
}
this.fc_com_HfrUpdSts();
this.fc_com_HfrUpdBtn();
