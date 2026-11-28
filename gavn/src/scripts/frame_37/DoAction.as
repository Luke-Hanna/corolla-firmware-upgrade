function fc_Usv_SkinClrBtnUpd()
{
   fc_comFirst_SkinClrBtnUpd(_root.Usv_All_Mc.SkinChg_listup_mc,Number(bf_sts_Usv.STUP_USV_BTN_LSTUP));
   fc_comFirst_SkinClrBtnUpd(_root.Usv_All_Mc.SkinChg_listdwn_mc,Number(bf_sts_Usv.STUP_USV_BTN_LSTDN));
   fc_comFirst_SkinClrBtnUpd(_root.Av_Mult_Mc.SkinChgstop_mc,Number(bf_sts_Usv.STUP_USV_BTN_STOP));
}
stop();
_root.mcAvFull = _root.Usv_All_Mc;
_root.mcAvSet = _root.Usv_Setting_Mc;
switch(Number(bf_sts_Usv.STUP_COM_DSCMOD))
{
   case M_DSC_MOD_OFF:
      fc_com_UsvDelLstHdlr();
      _root.Usv_All_Mc.gotoAndStop("VIDEO_TOP");
      fc_com_UsvSetTtlHdlr();
      break;
   case M_DSC_MOD_LST:
      fc_com_UsvDelTtlHdlr();
      _root.Usv_All_Mc.gotoAndStop("VIDEO_LIST");
      fc_com_UsvSetLstHdlr();
}
fc_Usv_SkinClrBtnUpd();
ColorCh_mc1 = [_root.Usv_All_Mc.SkinChg_sel_mc,_root.Usv_All_Mc.SkinChg_music_mc,_root.Usv_All_Mc.SkinChg_prefence_mc,_root.Usv_All_Mc.SkinChg_lst1_mc,_root.Usv_All_Mc.SkinChg_lst2_mc,_root.Usv_All_Mc.SkinChg_lst3_mc,_root.Usv_All_Mc.SkinChg_lst4_mc,_root.Usv_All_Mc.SkinChg_lst5_mc,_root.Usv_All_Mc.SkinChg_lst6_mc,_root.Usv_All_Mc.SkinChg_listup_mc,_root.Usv_All_Mc.SkinChg_listdwn_mc,_root.Usv_All_Mc.SkinChg_listdwn_mc,_root.Av_Mult_Mc.SkinChg_sound_mc,_root.Av_Mult_Mc.SkinChgstop_mc,_root.Av_Mult_Mc.SkinChg_play_mc,_root.Av_Mult_Mc.SkinChg_UsbTrkDn_mc,_root.Av_Mult_Mc.SkinChg_UsbTrkUp_mc,_root.Av_Mult_Mc.SkinChg_UsbRwdDn_mc,_root.Av_Mult_Mc.SkinChg_UsbFwdUp_mc];
ColorCh_mc2 = [_root.Usv_All_Mc.Pat_Bg_Mc];
ColorCh_mc9 = [_root.Usv_All_Mc.Pat_AvDisp_372x50_Mc];
ColorCh_mc10 = [_root.Usv_All_Mc.PAT_AV_DispLine_Mc];
ColorCh_mc12 = [_root.Usv_All_Mc.ind_scrlbase_mc];
MltBgColorCh_mc = [_root.Av_Mult_Mc.Pat_BgLeft_190x272_Mc];
MltTtlColorCh_mc = [_root.Av_Mult_Mc.Pat_AvDisp_132x50_Mc,_root.Av_Mult_Mc.Pat_AvDisp2_132x50_Mc];
SrcBgColorCh_mc = [_root.Av_Mult_Mc.btn_AvSource_mc.Pat_SrcSwBg_Mc];
if(nCurrentSkin == N_SKIN_BLUE)
{
   ColorCh_Cmd(ColorCh_mc1,ColorSet_Blue1);
   ColorCh_Cmd(ColorCh_mc2,ColorSet_Blue2);
   ColorCh_Cmd(ColorCh_mc9,ColorSet_Blue9);
   ColorCh_Cmd(ColorCh_mc10,ColorSet_Blue10);
   ColorCh_Cmd(ColorCh_mc12,ColorSet_Blue12);
   ColorCh_Cmd(MltBgColorCh_mc,ColorSet_Blue2);
   ColorCh_Cmd(MltTtlColorCh_mc,ColorSet_Blue9);
   ColorCh_Cmd(SrcBgColorCh_mc,ColorSet_Blue4);
}
else if(nCurrentSkin == N_SKIN_GREEN)
{
   ColorCh_Cmd(ColorCh_mc1,ColorSet_Green1);
   ColorCh_Cmd(ColorCh_mc2,ColorSet_Green2);
   ColorCh_Cmd(ColorCh_mc9,ColorSet_Green9);
   ColorCh_Cmd(ColorCh_mc10,ColorSet_Green10);
   ColorCh_Cmd(ColorCh_mc12,ColorSet_Green12);
   ColorCh_Cmd(MltBgColorCh_mc,ColorSet_Green2);
   ColorCh_Cmd(MltTtlColorCh_mc,ColorSet_Green9);
   ColorCh_Cmd(SrcBgColorCh_mc,ColorSet_Green4);
}
else if(nCurrentSkin == N_SKIN_AMBER)
{
   ColorCh_Cmd(ColorCh_mc1,ColorSet_Amber1);
   ColorCh_Cmd(ColorCh_mc2,ColorSet_Amber2);
   ColorCh_Cmd(ColorCh_mc9,ColorSet_Amber9);
   ColorCh_Cmd(ColorCh_mc10,ColorSet_Amber10);
   ColorCh_Cmd(ColorCh_mc12,ColorSet_Amber12);
   ColorCh_Cmd(MltBgColorCh_mc,ColorSet_Amber2);
   ColorCh_Cmd(MltTtlColorCh_mc,ColorSet_Amber9);
   ColorCh_Cmd(SrcBgColorCh_mc,ColorSet_Amber4);
}
else
{
   ColorCh_Cmd(ColorCh_mc1,ColorSet_Black);
   ColorCh_Cmd(ColorCh_mc2,ColorSet_Black);
   ColorCh_Cmd(ColorCh_mc9,ColorSet_Black);
   ColorCh_Cmd(ColorCh_mc10,ColorSet_Black);
   ColorCh_Cmd(ColorCh_mc12,ColorSet_Black);
   ColorCh_Cmd(MltBgColorCh_mc,ColorSet_Black);
   ColorCh_Cmd(MltTtlColorCh_mc,ColorSet_Black);
   ColorCh_Cmd(SrcBgColorCh_mc,ColorSet_Black);
}
fc_com_UsvUpdSts();
