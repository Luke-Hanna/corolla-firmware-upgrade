stop();
_root.mcAvSet = _root.All_HfmSet_Mc;
_root.All_HfmSet_Mc.gotoAndStop("MSG_SET");
this.fc_com_HfmSetDelHdlr();
this.fc_com_HfmSetSetHdlr();
ColorCh_mc1 = [_root.All_HfmSet_Mc.SkinChg_transOn_mc,_root.All_HfmSet_Mc.SkinChg_transOff_mc,_root.All_HfmSet_Mc.SkinChg_popOn_mc,_root.All_HfmSet_Mc.SkinChg_popOff_mc,_root.All_HfmSet_Mc.SkinChg_auRdOn_mc,_root.All_HfmSet_Mc.SkinChg_auRdOff_mc,_root.All_HfmSet_Mc.SkinChg_volume_mc,_root.All_HfmSet_Mc.SkinChg_default_mc];
ColorCh_mc7 = [_root.All_HfmSet_Mc.background_mc];
ColorCh_mc8 = [_root.All_HfmSet_Mc.Pat_Base202x42_Mc1,_root.All_HfmSet_Mc.Pat_Base202x42_Mc2,_root.All_HfmSet_Mc.Pat_Base202x42_Mc3];
ColorCh_mc9 = [_root.All_HfmSet_Mc.Pat_AvDisp_372x50_Mc];
SrcBgColorCh_mc = [_root.Av_Mult_Mc.btn_AvSource_mc.Pat_SrcSwBg_Mc];
if(nCurrentSkin == N_SKIN_BLUE)
{
   ColorCh_Cmd(ColorCh_mc1,ColorSet_Blue1);
   ColorCh_Cmd(ColorCh_mc7,ColorSet_Blue7);
   ColorCh_Cmd(ColorCh_mc8,ColorSet_Blue8);
   ColorCh_Cmd(ColorCh_mc9,ColorSet_Blue9);
   ColorCh_Cmd(SrcBgColorCh_mc,ColorSet_Blue4);
}
else if(nCurrentSkin == N_SKIN_GREEN)
{
   ColorCh_Cmd(ColorCh_mc1,ColorSet_Green1);
   ColorCh_Cmd(ColorCh_mc7,ColorSet_Green7);
   ColorCh_Cmd(ColorCh_mc8,ColorSet_Green8);
   ColorCh_Cmd(ColorCh_mc9,ColorSet_Green9);
   ColorCh_Cmd(SrcBgColorCh_mc,ColorSet_Green4);
}
else if(nCurrentSkin == N_SKIN_AMBER)
{
   ColorCh_Cmd(ColorCh_mc1,ColorSet_Amber1);
   ColorCh_Cmd(ColorCh_mc7,ColorSet_Amber7);
   ColorCh_Cmd(ColorCh_mc8,ColorSet_Amber8);
   ColorCh_Cmd(ColorCh_mc9,ColorSet_Amber9);
   ColorCh_Cmd(SrcBgColorCh_mc,ColorSet_Amber4);
}
else
{
   ColorCh_Cmd(ColorCh_mc1,ColorSet_Black);
   ColorCh_Cmd(ColorCh_mc7,ColorSet_Black);
   ColorCh_Cmd(ColorCh_mc8,ColorSet_Black);
   ColorCh_Cmd(ColorCh_mc9,ColorSet_Black);
   ColorCh_Cmd(SrcBgColorCh_mc,ColorSet_Black);
}
this.fc_com_HfmSetUpdBtn();
this.fc_com_HfmSetUpdSts();
