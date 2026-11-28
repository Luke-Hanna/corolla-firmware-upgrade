stop();
var _loc0_;
if(Number(bf_sts_FmeSet.STUP_COM_TXTMOD) == M_TXT_MOD_ON)
{
   _root.Fme_Setting_Mc.gotoAndStop("FMESET_TEXT");
   fc_com_FmeTxtSetHdlr();
}
else if((_loc0_ = Number(bf_sts_FmeSet.STUP_COM_SETMOD)) === M_SET_MOD_TOP)
{
   _root.Fme_Setting_Mc.gotoAndStop("FMESET_SETTING");
   fc_com_FmeSetSetHdlr();
}
ColorCh_mc1 = [_root.Fme_Setting_Mc.SkinChg_taOn_mc,_root.Fme_Setting_Mc.SkinChg_taOff_mc,_root.Fme_Setting_Mc.SkinChg_afOn_mc,_root.Fme_Setting_Mc.SkinChg_afOff_mc,_root.Fme_Setting_Mc.SkinChg_regOn_mc,_root.Fme_Setting_Mc.SkinChg_regOff_mc,_root.Fme_Setting_Mc.SkinChg_rdoIdOn_mc,_root.Fme_Setting_Mc.SkinChg_rdoIdOff_mc,_root.Fme_Setting_Mc.SkinChg_autoP_mc];
ColorCh_mc7 = [_root.Fme_Setting_Mc.PAT_OnSbase_420x264_Mc];
ColorCh_mc8 = [_root.Fme_Setting_Mc.Pat_Base152x26_Mc0,_root.Fme_Setting_Mc.Pat_Base152x26_Mc1,_root.Fme_Setting_Mc.Pat_Base152x26_Mc2,_root.Fme_Setting_Mc.Pat_Base152x26_Mc3];
ColorCh_mc9 = [_root.Fme_Setting_Mc.AV_DspBase_372x50_Mc];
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
fc_com_FmeSetUpdSts();
fc_com_FmeTxtUpdSts();
