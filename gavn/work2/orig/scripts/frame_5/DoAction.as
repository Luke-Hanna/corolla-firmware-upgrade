stop();
switch(Number(bf_sts_AmSet.STUP_COM_SETMOD))
{
   case M_SET_MOD_TOP:
      _root.Am_Setting_Mc.gotoAndStop("AM_SET");
      fc_com_AmSetSetHdlr();
      break;
   case M_SET_MOD_RDOID:
      _root.Am_Setting_Mc.gotoAndStop("AM_CON");
      fc_com_AmSetSetHdlr();
}
ColorCh_mc1 = [_root.Am_Setting_Mc.SkinChg_ALL_mc,_root.Am_Setting_Mc.SkinChg_HD_mc,_root.Am_Setting_Mc.SkinChg_ANALOG_mc,_root.Am_Setting_Mc.SkinChg_autoP_mc,_root.Am_Setting_Mc.SkinChg_radioId_mc];
ColorCh_mc7 = [_root.Am_Setting_Mc.PAT_OnSbase_420x264_Mc];
ColorCh_mc8 = [_root.Am_Setting_Mc.Pat_Base152x26_Mc];
ColorCh_mc9 = [_root.Am_Setting_Mc.Pat_AvDisp_372x50_Mc];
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
_global.MFExt.doGC();
fc_com_AmSetUpdSts();
