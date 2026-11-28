function fc_Cdp_SkinClrBtnUpd()
{
   fc_comFirst_SkinClrScrBtnUpd(_root.Cd_All_Mc.SkinChg_Cd_Album_Txt_mc,Number(bf_sts_Cd.STUP_CDP_BTN_DSCSCR));
   fc_comFirst_SkinClrScrBtnUpd(_root.Cd_All_Mc.SkinChg_Cd_Track_Txt_mc,Number(bf_sts_Cd.STUP_CDP_BTN_TRKSCR));
   fc_comFirst_SkinClrScrBtnUpd(_root.Cd_All_Mc.SkinChg_Cd_Artist_Txt_mc,Number(bf_sts_Cd.STUP_CDP_BTN_ARTSCR));
}
stop();
_root.mcAvFull = _root.Cd_All_Mc;
_root.mcAvSet = _root.Cd_Setting_Mc;
switch(Number(bf_sts_Cd.STUP_COM_DSCMOD))
{
   case M_DSC_MOD_OFF:
      fc_com_CdDelLstHdlr();
      _root.Cd_All_Mc.gotoAndStop(1);
      fc_com_CdSetTtlHdlr();
      scrTxtSav[0] = "";
      scrTxtSav[1] = "";
      scrTxtSav[2] = "";
      scrTxtMc[0] = _root.Cd_All_Mc.cd_album_txt;
      scrTxtMc[1] = _root.Cd_All_Mc.cd_track_txt;
      scrTxtMc[2] = _root.Cd_All_Mc.cd_artist_txt;
      scrTxtMc[0].text = bf_sts_Cd.STUP_CDP_STS_DSCTXT;
      scrTxtMc[1].text = bf_sts_Cd.STUP_CDP_STS_TRKTXT;
      scrTxtMc[2].text = bf_sts_Cd.STUP_CDP_STS_ARTTXT;
      fc_com_getTxtLen();
      lastscrflg = scrFlag;
      break;
   case M_DSC_MOD_LST:
      fc_com_CdDelTtlHdlr();
      _root.Cd_All_Mc.gotoAndStop(2);
      fc_com_CdSetLstHdlr();
}
fc_Cdp_SkinClrBtnUpd();
ColorCh_mc1 = [_root.Cd_All_Mc.SkinChg_Cd_Album_Txt_mc,_root.Cd_All_Mc.SkinChg_Cd_Track_Txt_mc,_root.Cd_All_Mc.SkinChg_Cd_Artist_Txt_mc,_root.Cd_All_Mc.SkinChg_cd_list_mc,_root.Cd_All_Mc.SkinChg_cd_pre_mc,_root.Cd_All_Mc.SkinChg_lst1_mc,_root.Cd_All_Mc.SkinChg_lst2_mc,_root.Cd_All_Mc.SkinChg_lst3_mc,_root.Cd_All_Mc.SkinChg_lst4_mc,_root.Cd_All_Mc.SkinChg_lst5_mc,_root.Cd_All_Mc.SkinChg_lst6_mc,_root.Cd_All_Mc.SkinChg_lstu_mc,_root.Cd_All_Mc.SkinChg_lstd_mc,_root.Av_Mult_Mc.SkinChg_cd_TrackD_mc,_root.Av_Mult_Mc.SkinChg_cd_TrackU_mc,_root.Av_Mult_Mc.SkinChg_sound_mc];
ColorCh_mc2 = [_root.Cd_All_Mc.Pat_Bg_Mc];
ColorCh_mc3 = [_root.Av_Mult_Mc.btn_AvSource_mc.SkinChg_Source1_Mc,_root.Av_Mult_Mc.btn_AvSource_mc.SkinChg_Source2_Mc,_root.Av_Mult_Mc.btn_AvSource_mc.SkinChg_Source3_Mc,_root.Av_Mult_Mc.btn_AvSource_mc.SkinChg_Source4_Mc,_root.Av_Mult_Mc.btn_AvSource_mc.SkinChg_Source5_Mc,_root.Av_Mult_Mc.btn_AvSource_mc.SkinChg_SourceUD_Mc,_root.Av_Mult_Mc.btn_AvSource_mc.SkinChg_Source6_Mc];
ColorCh_mc9 = [_root.Cd_All_Mc.Pat_AvDisp_372x50_Mc];
ColorCh_mc10 = [_root.Cd_All_Mc.Pat_AVDispLine_Mc];
ColorCh_mc12 = [_root.Cd_All_Mc.ind_listbase_mc];
MltBgColorCh_mc = [_root.Av_Mult_Mc.Pat_BgLeft_190x272_Mc];
MltTtlColorCh_mc = [_root.Av_Mult_Mc.Pat_AvDisp_132x50_Mc,_root.Av_Mult_Mc.Pat_AvDisp2_132x50_Mc];
SrcBgColorCh_mc = [_root.Av_Mult_Mc.btn_AvSource_mc.Pat_SrcSwBg_Mc];
if(nCurrentSkin == N_SKIN_BLUE)
{
   ColorCh_Cmd(ColorCh_mc1,ColorSet_Blue1);
   ColorCh_Cmd(ColorCh_mc2,ColorSet_Blue2);
   ColorCh_Cmd(ColorCh_mc3,ColorSet_Blue3);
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
   ColorCh_Cmd(ColorCh_mc9,ColorSet_Black);
   ColorCh_Cmd(ColorCh_mc10,ColorSet_Black);
   ColorCh_Cmd(ColorCh_mc12,ColorSet_Black);
   ColorCh_Cmd(MltBgColorCh_mc,ColorSet_Black);
   ColorCh_Cmd(MltTtlColorCh_mc,ColorSet_Black);
   ColorCh_Cmd(SrcBgColorCh_mc,ColorSet_Black);
}
fc_com_CdUpdSts();
fc_com_AudUpdSts();
