stop();
_root.All_HfDmn_Mc = _root.All_Hfr_Mc;
_root.mcAvSet = _root.All_HfDmn_Mc;
_root.All_HfDmn_Mc._x = 0;
switch(Number(bf_sts_HfDmn.STUP_HFDMN_STS_MODE))
{
   case DRW_BLDMN_TYP_LST:
      _root.All_HfDmn_Mc.gotoAndStop("DMN_TOP");
      break;
   case DRW_BLDMN_TYP_HFSEL:
   case DRW_BLDMN_TYP_AUSEL:
      _root.All_HfDmn_Mc.gotoAndStop("DMN_SEL");
      break;
   case DRW_BLDMN_TYP_DTL:
      _root.All_HfDmn_Mc.gotoAndStop("DMN_SEL");
}
ColorCh_mc1 = [_root.All_HfDmn_Mc.SkinChg_lst1_mc,_root.All_HfDmn_Mc.SkinChg_lst2_mc,_root.All_HfDmn_Mc.SkinChg_lst3_mc,_root.All_HfDmn_Mc.SkinChg_lst4_mc,_root.All_HfDmn_Mc.SkinChg_lst5_mc,_root.All_HfDmn_Mc.SkinChg_lst_addnew_mc,_root.All_HfDmn_Mc.SkinChg_lst_del_mc,_root.All_HfDmn_Mc.SkinChg_lst_dtl_mc,_root.All_HfDmn_Mc.SkinChg_sel_lst1_mc,_root.All_HfDmn_Mc.SkinChg_sel_lst2_mc,_root.All_HfDmn_Mc.SkinChg_sel_lst3_mc,_root.All_HfDmn_Mc.SkinChg_sel_lst4_mc,_root.All_HfDmn_Mc.SkinChg_sel_lst5_mc,_root.All_HfDmn_Mc.SkinChg_sel_addnew_mc,_root.All_HfDmn_Mc.SkinChg_sel_con_mc,_root.All_HfDmn_Mc.SkinChg_sel_discon_mc];
ColorCh_mc2 = [_root.All_HfDmn_Mc.Pat_Bg_Mc];
ColorCh_mc5 = [_root.All_HfDmn_Mc.Pat_AvDisp_480x50_Mc];
if(nCurrentSkin == N_SKIN_BLUE)
{
   ColorCh_Cmd(ColorCh_mc1,ColorSet_Blue1);
   ColorCh_Cmd(ColorCh_mc2,ColorSet_Blue2);
   ColorCh_Cmd(ColorCh_mc5,ColorSet_Blue5);
}
else if(nCurrentSkin == N_SKIN_GREEN)
{
   ColorCh_Cmd(ColorCh_mc1,ColorSet_Green1);
   ColorCh_Cmd(ColorCh_mc2,ColorSet_Green2);
   ColorCh_Cmd(ColorCh_mc5,ColorSet_Green5);
}
else if(nCurrentSkin == N_SKIN_AMBER)
{
   ColorCh_Cmd(ColorCh_mc1,ColorSet_Amber1);
   ColorCh_Cmd(ColorCh_mc2,ColorSet_Amber2);
   ColorCh_Cmd(ColorCh_mc5,ColorSet_Amber5);
}
else
{
   ColorCh_Cmd(ColorCh_mc1,ColorSet_Black);
   ColorCh_Cmd(ColorCh_mc2,ColorSet_Black);
   ColorCh_Cmd(ColorCh_mc5,ColorSet_Black);
}
this.fc_com_HfDmnSetHdlr();
this.fc_com_HfDmnUpdSts();
this.fc_com_HfDmnUpdBtn();
