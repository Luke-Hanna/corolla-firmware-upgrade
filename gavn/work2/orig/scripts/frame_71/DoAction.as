stop();
_root.All_HfVol_Mc = _root.All_Hfr_Mc;
_root.All_HfVol_Mc._x = 0;
_root.All_HfVol_Mc.gotoAndStop("VOL_SET");
this.fc_com_HfVolSetHdlr();
ColorCh_mc1 = [_root.All_HfVol_Mc.SkinChg_callVolMin_mc,_root.All_HfVol_Mc.SkinChg_callVolPlus_mc,_root.All_HfVol_Mc.SkinChg_ringOn_mc,_root.All_HfVol_Mc.SkinChg_ringOff_mc,_root.All_HfVol_Mc.SkinChg_ringVolMin_mc,_root.All_HfVol_Mc.SkinChg_ringVolPlus_mc,_root.All_HfVol_Mc.SkinChg_bck_mc,_root.All_HfVol_Mc.SkinChg_nxt_mc,_root.All_HfVol_Mc.SkinChg_default_mc];
ColorCh_mc7 = [_root.All_HfVol_Mc.background_mc];
ColorCh_mc8 = [_root.All_HfVol_Mc.Pat_Base152x26_Mc1,_root.All_HfVol_Mc.Pat_Base152x26_Mc2,_root.All_HfVol_Mc.Pat_Base152x26_Mc3,_root.All_HfVol_Mc.Pat_Base152x26_Mc4,_root.All_HfVol_Mc.Pat_Base144x26_Mc];
ColorCh_mc9 = [_root.All_HfVol_Mc.Pat_AvDisp_372x50_Mc];
ColorCh_mc11 = [_root.All_HfVol_Mc.Pat_indi126x26_Mc1,_root.All_HfVol_Mc.Pat_indi126x26_Mc2];
MltBgColorCh_mc = [_root.Av_Mult_Mc.Pat_BgLeft_190x272_Mc];
MltTtlColorCh_mc = [_root.Av_Mult_Mc.Pat_AvDisp_132x50_Mc,_root.Av_Mult_Mc.Pat_AvDisp2_132x50_Mc];
SrcBgColorCh_mc = [_root.Av_Mult_Mc.btn_AvSource_mc.Pat_SrcSwBg_Mc];
if(nCurrentSkin == N_SKIN_BLUE)
{
   ColorCh_Cmd(ColorCh_mc1,ColorSet_Blue1);
   ColorCh_Cmd(ColorCh_mc7,ColorSet_Blue7);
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
   ColorCh_Cmd(ColorCh_mc7,ColorSet_Green7);
   ColorCh_Cmd(ColorCh_mc8,ColorSet_Green8);
   ColorCh_Cmd(ColorCh_mc9,ColorSet_Green9);
   ColorCh_Cmd(ColorCh_mc11,ColorSet_Green11);
   ColorCh_Cmd(MltBgColorCh_mc,ColorSet_Green2);
   ColorCh_Cmd(MltTtlColorCh_mc,ColorSet_Green8);
   ColorCh_Cmd(SrcBgColorCh_mc,ColorSet_Green4);
}
if(nCurrentSkin == N_SKIN_AMBER)
{
   ColorCh_Cmd(ColorCh_mc1,ColorSet_Amber1);
   ColorCh_Cmd(ColorCh_mc7,ColorSet_Amber7);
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
   ColorCh_Cmd(ColorCh_mc7,ColorSet_Black);
   ColorCh_Cmd(ColorCh_mc8,ColorSet_Black);
   ColorCh_Cmd(ColorCh_mc9,ColorSet_Black);
   ColorCh_Cmd(ColorCh_mc11,ColorSet_Black);
   ColorCh_Cmd(MltBgColorCh_mc,ColorSet_Black);
   ColorCh_Cmd(MltTtlColorCh_mc,ColorSet_Black);
   ColorCh_Cmd(SrcBgColorCh_mc,ColorSet_Black);
}
this.fc_com_HfVolUpdSts();
this.fc_com_HfVolUpdBtn();
