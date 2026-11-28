function fc_Ipd_SkinClrBtnUpd()
{
   fc_comFirst_SkinClrBtnUpd(_root.Av_Mult_Mc.SkinChg_shufflesongs_mc,Number(bf_sts_Ipd.STUP_IPD_BTN_SHULE));
   fc_comFirst_SkinClrBtnUpd(_root.iPod_All_Mc.SkinChg_video_mc,Number(bf_sts_Ipd.STUP_IPD_BTN_VIDEO));
   fc_comFirst_SkinClrScrBtnUpd(_root.iPod_All_Mc.SkinChg_tab1_mc,Number(bf_sts_Ipd.STUP_IPD_BTN_ABMSCR));
   fc_comFirst_SkinClrScrBtnUpd(_root.iPod_All_Mc.SkinChg_tab2_mc,Number(bf_sts_Ipd.STUP_IPD_BTN_SNGSCR));
   fc_comFirst_SkinClrScrBtnUpd(_root.iPod_All_Mc.SkinChg_tab3_mc,Number(bf_sts_Ipd.STUP_IPD_BTN_ARTSCR));
   fc_comFirst_SkinClrBtnUpd(_root.iPod_All_Mc.tab_video_mc.SkinChg_List1_mc,Number(bf_sts_Ipd.STUP_IPD_BTN_LSTSEL1));
   fc_comFirst_SkinClrBtnUpd(_root.iPod_All_Mc.tab_video_mc.SkinChg_List2_mc,Number(bf_sts_Ipd.STUP_IPD_BTN_LSTSEL2));
   fc_comFirst_SkinClrBtnUpd(_root.iPod_All_Mc.tab_video_mc.SkinChg_List3_mc,Number(bf_sts_Ipd.STUP_IPD_BTN_LSTSEL3));
   fc_comFirst_SkinClrBtnUpd(_root.iPod_All_Mc.tab_video_mc.SkinChg_List4_mc,Number(bf_sts_Ipd.STUP_IPD_BTN_LSTSEL4));
   fc_comFirst_SkinClrBtnUpd(_root.iPod_All_Mc.tab_video_mc.SkinChg_List5_mc,Number(bf_sts_Ipd.STUP_IPD_BTN_LSTSEL5));
   fc_comFirst_SkinClrBtnUpd(_root.iPod_All_Mc.tab_video_mc.SkinChg_List6_mc,Number(bf_sts_Ipd.STUP_IPD_BTN_LSTSEL6));
   fc_comFirst_SkinClrBtnUpd(_root.iPod_All_Mc.tab_video_mc.SkinChg_SearchUp_mc,Number(bf_sts_Ipd.STUP_IPD_BTN_ALHUP));
   fc_comFirst_SkinClrBtnUpd(_root.iPod_All_Mc.tab_video_mc.SkinChg_SearchDown_mc,Number(bf_sts_Ipd.STUP_IPD_BTN_ALHDN));
   fc_comFirst_SkinClrBtnUpd(_root.iPod_All_Mc.tab_video_mc.SkinChg_ListUp_mc,Number(bf_sts_Ipd.STUP_IPD_BTN_LSTUP));
   fc_comFirst_SkinClrBtnUpd(_root.iPod_All_Mc.tab_video_mc.SkinChg_ListDown_mc,Number(bf_sts_Ipd.STUP_IPD_BTN_LSTDN));
   fc_comFirst_SkinClrBtnUpd(_root.iPod_All_Mc.tab_music_mc.SkinChg_List1_mc,Number(bf_sts_Ipd.STUP_IPD_BTN_LSTSEL1));
   fc_comFirst_SkinClrBtnUpd(_root.iPod_All_Mc.tab_music_mc.SkinChg_List2_mc,Number(bf_sts_Ipd.STUP_IPD_BTN_LSTSEL2));
   fc_comFirst_SkinClrBtnUpd(_root.iPod_All_Mc.tab_music_mc.SkinChg_List3_mc,Number(bf_sts_Ipd.STUP_IPD_BTN_LSTSEL3));
   fc_comFirst_SkinClrBtnUpd(_root.iPod_All_Mc.tab_music_mc.SkinChg_List4_mc,Number(bf_sts_Ipd.STUP_IPD_BTN_LSTSEL4));
   fc_comFirst_SkinClrBtnUpd(_root.iPod_All_Mc.tab_music_mc.SkinChg_List5_mc,Number(bf_sts_Ipd.STUP_IPD_BTN_LSTSEL5));
   fc_comFirst_SkinClrBtnUpd(_root.iPod_All_Mc.tab_music_mc.SkinChg_List6_mc,Number(bf_sts_Ipd.STUP_IPD_BTN_LSTSEL6));
   fc_comFirst_SkinClrBtnUpd(_root.iPod_All_Mc.tab_music_mc.SkinChg_SearchUp_mc,Number(bf_sts_Ipd.STUP_IPD_BTN_ALHUP));
   fc_comFirst_SkinClrBtnUpd(_root.iPod_All_Mc.tab_music_mc.SkinChg_SearchDown_mc,Number(bf_sts_Ipd.STUP_IPD_BTN_ALHDN));
   fc_comFirst_SkinClrBtnUpd(_root.iPod_All_Mc.tab_music_mc.SkinChg_ListUp_mc,Number(bf_sts_Ipd.STUP_IPD_BTN_LSTUP));
   fc_comFirst_SkinClrBtnUpd(_root.iPod_All_Mc.tab_music_mc.SkinChg_ListDown_mc,Number(bf_sts_Ipd.STUP_IPD_BTN_LSTDN));
}
stop();
_root.mcAvFull = _root.iPod_All_Mc;
_root.mcAvSet = _root.iPod_Setting_Mc;
switch(Number(bf_sts_Ipd.STUP_COM_DSCMOD))
{
   case M_DSC_MOD_OFF:
      fc_com_IpdDelLstHdlr();
      _root.iPod_All_Mc.gotoAndStop("MUSIC_TOP");
      fc_com_IpdSetTopHdlr();
      scrTxtSav[0] = "";
      scrTxtSav[1] = "";
      scrTxtSav[2] = "";
      scrTxtMc[0] = _root.iPod_All_Mc.album_text;
      scrTxtMc[1] = _root.iPod_All_Mc.title_text;
      scrTxtMc[2] = _root.iPod_All_Mc.artist_text;
      scrTxtMc[0].text = bf_sts_Ipd.STUP_IPD_STS_ABMTXT;
      scrTxtMc[1].text = bf_sts_Ipd.STUP_IPD_STS_SNGTXT;
      scrTxtMc[2].text = bf_sts_Ipd.STUP_IPD_STS_ARTTXT;
      fc_com_getTxtLen();
      lastscrflg = scrFlag;
      break;
   case M_DSC_MOD_LST:
      fc_com_IpdDelTopHdlr();
      _root.iPod_All_Mc.gotoAndStop("MUSIC_TAB");
      fc_com_IpdSetLstHdlr();
}
ColorCh_mc1 = [_root.iPod_All_Mc.SkinChg_sel_mc,_root.iPod_All_Mc.SkinChg_video_mc,_root.iPod_All_Mc.SkinChg_prefence_mc,_root.iPod_All_Mc.tab_btn_mc.SkinChg_playList_mc,_root.iPod_All_Mc.tab_btn_mc.SkinChg_album_mc,_root.iPod_All_Mc.tab_btn_mc.SkinChg_artist_mc,_root.iPod_All_Mc.tab_btn_mc.SkinChg_genre_mc,_root.iPod_All_Mc.tab_btn_mc.SkinChg_other_mc,_root.iPod_All_Mc.tab_music_mc.SkinChg_List1_mc,_root.iPod_All_Mc.tab_music_mc.SkinChg_List2_mc,_root.iPod_All_Mc.tab_music_mc.SkinChg_List3_mc,_root.iPod_All_Mc.tab_music_mc.SkinChg_List4_mc,_root.iPod_All_Mc.tab_music_mc.SkinChg_List5_mc,_root.iPod_All_Mc.tab_music_mc.SkinChg_List6_mc,_root.iPod_All_Mc.tab_music_mc.SkinChg_ListUp_mc,_root.iPod_All_Mc.tab_music_mc.SkinChg_ListDown_mc,_root.iPod_All_Mc.tab_music_mc.SkinChg_SearchUp_mc,_root.iPod_All_Mc.tab_music_mc.SkinChg_SearchDown_mc,_root.iPod_All_Mc.SkinChg_tab1_mc,_root.iPod_All_Mc.SkinChg_tab2_mc,_root.iPod_All_Mc.SkinChg_tab3_mc,_root.Av_Mult_Mc.SkinChg_ipodTrkUp_mc,_root.Av_Mult_Mc
.SkinChg_ipodTrkDn_mc,_root.Av_Mult_Mc.SkinChg_shufflesongs_mc,_root.Av_Mult_Mc.SkinChg_sound_mc];
fc_Ipd_SkinClrBtnUpd();
ColorCh_mc2 = [_root.iPod_All_Mc.Pat_Bg_Mc];
ColorCh_mc3 = [_root.Av_Mult_Mc.btn_AvSource_mc.SkinChg_Source1_Mc,_root.Av_Mult_Mc.btn_AvSource_mc.SkinChg_Source2_Mc,_root.Av_Mult_Mc.btn_AvSource_mc.SkinChg_Source3_Mc,_root.Av_Mult_Mc.btn_AvSource_mc.SkinChg_Source4_Mc,_root.Av_Mult_Mc.btn_AvSource_mc.SkinChg_Source5_Mc,_root.Av_Mult_Mc.btn_AvSource_mc.SkinChg_SourceUD_Mc,_root.Av_Mult_Mc.btn_AvSource_mc.SkinChg_Source6_Mc];
ColorCh_mc8 = [_root.iPod_All_Mc.tab_music_mc.Pat_Bg283x179_Mc,_root.iPod_All_Mc.tab_video_mc.Pat_Bg283x179_Mc];
ColorCh_mc9 = [_root.iPod_All_Mc.Pat_AvDisp_372x50_Mc];
ColorCh_mc10 = [_root.iPod_All_Mc.PAT_AV_DispLine_Mc];
ColorCh_mc12 = [_root.iPod_All_Mc.tab_music_mc.btn_scrBas_mc,_root.iPod_All_Mc.tab_video_mc.btn_scrBas_mc];
MltBgColorCh_mc = [_root.Av_Mult_Mc.Pat_BgLeft_190x272_Mc];
MltTtlColorCh_mc = [_root.Av_Mult_Mc.Pat_AvDisp_132x50_Mc,_root.Av_Mult_Mc.Pat_AvDisp2_132x50_Mc];
SrcBgColorCh_mc = [_root.Av_Mult_Mc.btn_AvSource_mc.Pat_SrcSwBg_Mc];
if(nCurrentSkin == N_SKIN_BLUE)
{
   ColorCh_Cmd(ColorCh_mc1,ColorSet_Blue1);
   ColorCh_Cmd(ColorCh_mc2,ColorSet_Blue2);
   ColorCh_Cmd(ColorCh_mc3,ColorSet_Blue3);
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
   ColorCh_Cmd(ColorCh_mc3,ColorSet_Green3);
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
   ColorCh_Cmd(ColorCh_mc3,ColorSet_Amber3);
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
   ColorCh_Cmd(ColorCh_mc3,ColorSet_Black);
   ColorCh_Cmd(ColorCh_mc8,ColorSet_Black);
   ColorCh_Cmd(ColorCh_mc9,ColorSet_Black);
   ColorCh_Cmd(ColorCh_mc10,ColorSet_Black);
   ColorCh_Cmd(ColorCh_mc12,ColorSet_Black);
   ColorCh_Cmd(MltBgColorCh_mc,ColorSet_Black);
   ColorCh_Cmd(MltTtlColorCh_mc,ColorSet_Black);
   ColorCh_Cmd(SrcBgColorCh_mc,ColorSet_Black);
}
fc_com_IpdUpdSts();
