stop();
switch(Number(bf_sts_SatSet.STUP_XMSET_STS_CRNMOD))
{
   case DRW_XMSET_MOD_TOP:
      _root.Xm_Setting_Mc.gotoAndStop("XM_SET_TOP");
      _root.fc_com_SetHdlrXmSetPre();
      break;
   case DRW_XMSET_MOD_PSET:
      _root.Xm_Setting_Mc.gotoAndStop("XM_SET_PARLOCKCODE1");
      _root.fc_com_SetHdlrXmSetPreLockCode();
      break;
   case DRW_XMSET_MOD_PSEL:
      _root.Xm_Setting_Mc.gotoAndStop("XM_SET_PARLOCKCHNSELECT");
      _root.fc_com_SetHdlrXmSetPreLockChanSelect();
      break;
   case DRW_XMSET_MOD_PUNL:
      _root.Xm_Setting_Mc.gotoAndStop("XM_SET_PARLOCKCODE2");
      _root.fc_com_SetHdlrXmSetPreLockCode2();
}
ColorCh_mc1 = [_root.Xm_Setting_Mc.SkinChg_parentalLock_mc,_root.Xm_Setting_Mc.SkinChg_dig0_mc,_root.Xm_Setting_Mc.SkinChg_dig1_mc,_root.Xm_Setting_Mc.SkinChg_dig2_mc,_root.Xm_Setting_Mc.SkinChg_dig3_mc,_root.Xm_Setting_Mc.SkinChg_dig4_mc,_root.Xm_Setting_Mc.SkinChg_dig5_mc,_root.Xm_Setting_Mc.SkinChg_dig6_mc,_root.Xm_Setting_Mc.SkinChg_dig7_mc,_root.Xm_Setting_Mc.SkinChg_dig8_mc,_root.Xm_Setting_Mc.SkinChg_dig9_mc,_root.Xm_Setting_Mc.SkinChg_bs_mc,_root.Xm_Setting_Mc.SkinChg_done_mc,_root.Xm_Setting_Mc.SkinChg_lst0_mc,_root.Xm_Setting_Mc.SkinChg_lst1_mc,_root.Xm_Setting_Mc.SkinChg_lst2_mc,_root.Xm_Setting_Mc.SkinChg_lst3_mc,_root.Xm_Setting_Mc.SkinChg_lst4_mc,_root.Xm_Setting_Mc.SkinChg_lst5_mc,_root.Xm_Setting_Mc.SkinChg_lockUnlock_mc,_root.Xm_Setting_Mc.SkinChg_allunlock_mc,_root.Xm_Setting_Mc.SkinChg_scrlup_mc,_root.Xm_Setting_Mc.SkinChg_scrldwn_mc];
ColorCh_mc7 = [_root.Xm_Setting_Mc.PAT_OnSbase_420x264_Mc];
ColorCh_mc8 = [_root.Xm_Setting_Mc.Pat_Base414x26_Mc];
ColorCh_mc9 = [_root.Xm_Setting_Mc.Pat_AvDisp_372x50_Mc];
ColorCh_mc12 = [_root.Xm_Setting_Mc.ind_scrollBase_mc];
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
else if(nCurrentSkin == N_SKIN_GREEN)
{
   ColorCh_Cmd(ColorCh_mc1,ColorSet_Green1);
   ColorCh_Cmd(ColorCh_mc7,ColorSet_Green7);
   ColorCh_Cmd(ColorCh_mc8,ColorSet_Green8);
   ColorCh_Cmd(ColorCh_mc9,ColorSet_Green9);
   ColorCh_Cmd(ColorCh_mc12,ColorSet_Green12);
   ColorCh_Cmd(SrcBgColorCh_mc,ColorSet_Green4);
}
else if(nCurrentSkin == N_SKIN_AMBER)
{
   ColorCh_Cmd(ColorCh_mc1,ColorSet_Amber1);
   ColorCh_Cmd(ColorCh_mc7,ColorSet_Amber7);
   ColorCh_Cmd(ColorCh_mc8,ColorSet_Amber8);
   ColorCh_Cmd(ColorCh_mc9,ColorSet_Amber9);
   ColorCh_Cmd(ColorCh_mc12,ColorSet_Amber12);
   ColorCh_Cmd(SrcBgColorCh_mc,ColorSet_Amber4);
}
else
{
   ColorCh_Cmd(ColorCh_mc1,ColorSet_Black);
   ColorCh_Cmd(ColorCh_mc7,ColorSet_Black);
   ColorCh_Cmd(ColorCh_mc8,ColorSet_Black);
   ColorCh_Cmd(ColorCh_mc9,ColorSet_Black);
   ColorCh_Cmd(ColorCh_mc12,ColorSet_Black);
   ColorCh_Cmd(SrcBgColorCh_mc,ColorSet_Black);
}
fc_com_SatSetUpdBtn();
fc_com_SatSetUpdSts();
