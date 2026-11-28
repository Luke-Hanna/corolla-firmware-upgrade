function fc_Sat_SkinClrBtnUpd()
{
   fc_comFirst_SkinClrScrBtnUpd(_root.Xm_All_Mc.SkinChg_tab1_mc,Number(bf_sts_Sat.STUP_XM_BTN_ABMSCR));
   fc_comFirst_SkinClrScrBtnUpd(_root.Xm_All_Mc.SkinChg_tab2_mc,Number(bf_sts_Sat.STUP_XM_BTN_TTLSCR));
   fc_comFirst_SkinClrScrBtnUpd(_root.Xm_All_Mc.SkinChg_tab3_mc,Number(bf_sts_Sat.STUP_XM_BTN_ARTSCR));
   fc_comFirst_SkinClrScrBtnUpd(_root.Xm_All_Mc.SkinChg_tab4_mc,Number(bf_sts_Sat.STUP_XM_BTN_CONSCR));
   fc_comFirst_SkinClrBtnUpd(_root.Av_Mult_Mc.SkinChg_Xm_tuneDn_mc,Number(bf_sts_Sat.STUP_XM_BTN_CHDN));
   fc_comFirst_SkinClrBtnUpd(_root.Av_Mult_Mc.SkinChg_Xm_tuneUp_mc,Number(bf_sts_Sat.STUP_XM_BTN_CHUP));
   fc_comFirst_SkinClrBtnUpd(_root.Av_Mult_Mc.SkinChg_Xm_RwdDn_mc,Number(bf_sts_Sat.STUP_XM_BTN_PCHDN));
   fc_comFirst_SkinClrBtnUpd(_root.Av_Mult_Mc.SkinChg_Xm_FwdUp_mc,Number(bf_sts_Sat.STUP_XM_BTN_PCHUP));
}
stop();
this.mcAvFull = this.Xm_All_Mc;
_root.mcAvSet = _root.Xm_Setting_Mc;
fc_com_DelHdlrXmErrDag();
fc_com_SetHdlrXmMult();
switch(Number(bf_sts_Sat.STUP_COM_XMMOD))
{
   case DRW_XM_MOD_TOP:
      _root.Xm_All_Mc.gotoAndStop("XM_TOP");
      fc_com_SetHdlrXmAllTop();
      scrTxtSav[0] = "";
      scrTxtSav[1] = "";
      scrTxtMc[0] = _root.Xm_All_Mc.xm_title_text;
      scrTxtMc[1] = _root.Xm_All_Mc.xm_artist_text;
      scrTxtMc[0].text = bf_sts_Sat.STUP_XM_STS_TITLE;
      scrTxtMc[1].text = bf_sts_Sat.STUP_XM_STS_ARTIST;
      fc_com_getTxtLen();
      lastscrflg = scrFlag;
      break;
   case DRW_XM_MOD_CH0:
      _root.Xm_All_Mc.gotoAndStop("XM_RADIO");
      fc_com_SetHdlrXmAllCh();
      break;
   case DRW_XM_MOD_PCH:
      _root.Xm_All_Mc.gotoAndStop("XM_PCH");
      fc_com_SetHdlrXmPchLst();
      fc_com_SetHdlrXmErrDag();
      break;
   case DRW_XM_MOD_CH:
   case DRW_XM_MOD_CATCH:
      _root.Xm_All_Mc.gotoAndStop("XM_CHANNEL");
      fc_com_SetHdlrXmAllLst();
      break;
   case DRW_XM_MOD_CAT:
      _root.Xm_All_Mc.gotoAndStop("XM_CAT");
      fc_com_SetHdlrXmCatLst();
      break;
   case DRW_XM_MOD_DIR:
      _root.Xm_All_Mc.gotoAndStop("XM_DIRECT");
      fc_com_SetHdlrXmAllDirect();
      break;
   case DRW_XM_MOD_DAG:
      _root.Xm_All_Mc.gotoAndStop("XM_TEXT");
      _root.Av_Mult_Mc.gotoAndStop("None");
      fc_com_SetHdlrXmDiag();
}
fc_Sat_SkinClrBtnUpd();
ColorCh_mc1 = [_root.Xm_All_Mc.SkinChg_tab1_mc,_root.Xm_All_Mc.SkinChg_tab2_mc,_root.Xm_All_Mc.SkinChg_tab3_mc,_root.Xm_All_Mc.SkinChg_tab4_mc,_root.Xm_All_Mc.SkinChg_sel_mc,_root.Xm_All_Mc.SkinChg_prefence_mc,_root.Xm_All_Mc.SkinChg_lst0_mc,_root.Xm_All_Mc.SkinChg_lst1_mc,_root.Xm_All_Mc.SkinChg_lst2_mc,_root.Xm_All_Mc.SkinChg_lst3_mc,_root.Xm_All_Mc.SkinChg_lst4_mc,_root.Xm_All_Mc.SkinChg_lst5_mc,_root.Xm_All_Mc.SkinChg_pchlst0_mc,_root.Xm_All_Mc.SkinChg_pchlst1_mc,_root.Xm_All_Mc.SkinChg_pchlst2_mc,_root.Xm_All_Mc.SkinChg_pchlst3_mc,_root.Xm_All_Mc.SkinChg_pchlst4_mc,_root.Xm_All_Mc.SkinChg_pchlst5_mc,_root.Xm_All_Mc.SkinChg_preset_mc,_root.Xm_All_Mc.SkinChg_channel_mc,_root.Xm_All_Mc.SkinChg_direct_mc,_root.Xm_All_Mc.SkinChg_category_mc,_root.Xm_All_Mc.SkinChg_listup_mc,_root.Xm_All_Mc.SkinChg_listdwn_mc,_root.Xm_All_Mc.SkinChg_0_mc,_root.Xm_All_Mc.SkinChg_1_mc,_root.Xm_All_Mc.SkinChg_2_mc,_root.Xm_All_Mc.SkinChg_3_mc,_root.Xm_All_Mc.SkinChg_4_mc,_root.Xm_All_Mc.SkinChg_5_mc,_root.Xm_All_Mc
.SkinChg_6_mc,_root.Xm_All_Mc.SkinChg_7_mc,_root.Xm_All_Mc.SkinChg_8_mc,_root.Xm_All_Mc.SkinChg_9_mc,_root.Xm_All_Mc.SkinChg_return_mc,_root.Xm_All_Mc.SkinChg_done_mc,_root.Av_Mult_Mc.SkinChg_Xm_tuneDn_mc,_root.Av_Mult_Mc.SkinChg_Xm_tuneUp_mc,_root.Av_Mult_Mc.SkinChg_Xm_RwdDn_mc,_root.Av_Mult_Mc.SkinChg_Xm_FwdUp_mc,_root.Av_Mult_Mc.SkinChg_xmsound_mc];
ColorCh_mc2 = [_root.Xm_All_Mc.Pat_Bg_Mc];
ColorCh_mc8 = [_root.Xm_All_Mc.Pat_Bg283x179_Mc];
ColorCh_mc9 = [_root.Xm_All_Mc.Pat_AvDisp_372x50_Mc];
ColorCh_mc10 = [_root.Xm_All_Mc.PAT_AV_DispLine_Mc];
ColorCh_mc12 = [_root.Xm_All_Mc.ind_scrollBase_mc];
MltBgColorCh_mc = [_root.Av_Mult_Mc.Pat_BgLeft_190x272_Mc];
MltTtlColorCh_mc = [_root.Av_Mult_Mc.Pat_AvDisp_132x50_Mc,_root.Av_Mult_Mc.Pat_AvDisp2_132x50_Mc];
SrcBgColorCh_mc = [_root.Av_Mult_Mc.btn_AvSource_mc.Pat_SrcSwBg_Mc];
if(nCurrentSkin == N_SKIN_BLUE)
{
   ColorCh_Cmd(ColorCh_mc1,ColorSet_Blue1);
   ColorCh_Cmd(ColorCh_mc2,ColorSet_Blue2);
   ColorCh_Cmd(ColorCh_mc8,ColorSet_Blue8);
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
   ColorCh_Cmd(ColorCh_mc8,ColorSet_Green8);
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
   ColorCh_Cmd(ColorCh_mc8,ColorSet_Amber8);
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
   ColorCh_Cmd(ColorCh_mc8,ColorSet_Black);
   ColorCh_Cmd(ColorCh_mc9,ColorSet_Black);
   ColorCh_Cmd(ColorCh_mc10,ColorSet_Black);
   ColorCh_Cmd(ColorCh_mc12,ColorSet_Black);
   ColorCh_Cmd(MltBgColorCh_mc,ColorSet_Black);
   ColorCh_Cmd(MltTtlColorCh_mc,ColorSet_Black);
   ColorCh_Cmd(SrcBgColorCh_mc,ColorSet_Black);
}
fc_com_SatUpdBtn();
fc_com_SatUpdSts();
fc_com_AudUpdSts();
