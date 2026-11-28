function fc_fm_SkinClrBtnUpd()
{
   fc_comFirst_SkinClrScrBtnUpd(_root.Fm_All_Mc.SkinChg_Fm_Album_Txt_mc,Number(bf_sts_Fm.STUP_FM_BTN_ALBUMSCR));
   fc_comFirst_SkinClrScrBtnUpd(_root.Fm_All_Mc.SkinChg_Fm_Title_Txt_mc,Number(bf_sts_Fm.STUP_FM_BTN_TITLESCR));
   fc_comFirst_SkinClrScrBtnUpd(_root.Fm_All_Mc.SkinChg_Fm_Artist_Txt_mc,Number(bf_sts_Fm.STUP_FM_BTN_ARTISTSCR));
   fc_comFirst_SkinClrScrBtnUpd(_root.Fm_All_Mc.SkinChg_Fm_Genre_Txt_mc,Number(bf_sts_Fm.STUP_FM_BTN_GENRESCR));
}
stop();
_root.mcAvFull = _root.Fm_All_Mc;
_root.mcAvSet = _root.Fm_Setting_Mc;
switch(Number(bf_sts_Fm.STUP_COM_RDOMOD))
{
   case M_RDO_MOD_OFF:
      fc_com_FmDelTtlHdlr();
      _root.Fm_All_Mc.gotoAndStop("FM_PRESET");
      fc_com_FmSetPstHdlr();
      break;
   case M_RDO_MOD_TITLE:
      fc_com_FmDelPstHdlr();
      _root.Fm_All_Mc.gotoAndStop("FM_TITLE");
      fc_com_FmSetTtlHdlr();
      scrTxtSav[0] = "";
      scrTxtSav[1] = "";
      scrTxtSav[2] = "";
      scrTxtSav[3] = "";
      scrTxtMc[0] = _root.Fm_All_Mc.album_txt;
      scrTxtMc[1] = _root.Fm_All_Mc.title_txt;
      scrTxtMc[2] = _root.Fm_All_Mc.artist_txt;
      scrTxtMc[3] = _root.Fm_All_Mc.genre_txt;
      scrTxtMc[0].text = bf_sts_Fm.STUP_FM_STS_ALBUM;
      scrTxtMc[1].text = bf_sts_Fm.STUP_FM_STS_TITLE;
      scrTxtMc[2].text = bf_sts_Fm.STUP_FM_STS_ARTIST;
      scrTxtMc[3].text = bf_sts_Fm.STUP_FM_STS_GENRE;
      fc_com_getTxtLen();
      lastscrflg = scrFlag;
}
fc_fm_SkinClrBtnUpd();
ColorCh_mc1 = [_root.Fm_All_Mc.SkinChg_list0_mc,_root.Fm_All_Mc.SkinChg_list1_mc,_root.Fm_All_Mc.SkinChg_list2_mc,_root.Fm_All_Mc.SkinChg_list3_mc,_root.Fm_All_Mc.SkinChg_list4_mc,_root.Fm_All_Mc.SkinChg_list5_mc,_root.Fm_All_Mc.SkinChg_title_mc,_root.Fm_All_Mc.SkinChg_HDRadio_mc,_root.Fm_All_Mc.SkinChg_setting_mc,_root.Fm_All_Mc.SkinChg_Fm_Album_Txt_mc,_root.Fm_All_Mc.SkinChg_Fm_Title_Txt_mc,_root.Fm_All_Mc.SkinChg_Fm_Artist_Txt_mc,_root.Fm_All_Mc.SkinChg_Fm_Genre_Txt_mc,_root.Av_Mult_Mc.SkinChg_tag_mc,_root.Av_Mult_Mc.SkinChg_subch_mc,_root.Av_Mult_Mc.SkinChg_fm_tuneDn_mc,_root.Av_Mult_Mc.SkinChg_fm_tuneUp_mc,_root.Av_Mult_Mc.SkinChg_fm_PchDn_mc,_root.Av_Mult_Mc.SkinChg_fm_PchUp_mc,_root.Av_Mult_Mc.SkinChg_sound_mc];
ColorCh_mc2 = [_root.Fm_All_Mc.Pat_Bg_Mc];
ColorCh_mc3 = [_root.Av_Mult_Mc.btn_AvSource_mc.SkinChg_Source1_Mc,_root.Av_Mult_Mc.btn_AvSource_mc.SkinChg_Source2_Mc,_root.Av_Mult_Mc.btn_AvSource_mc.SkinChg_Source3_Mc,_root.Av_Mult_Mc.btn_AvSource_mc.SkinChg_Source4_Mc,_root.Av_Mult_Mc.btn_AvSource_mc.SkinChg_Source5_Mc,_root.Av_Mult_Mc.btn_AvSource_mc.SkinChg_SourceUD_Mc,_root.Av_Mult_Mc.btn_AvSource_mc.SkinChg_Source6_Mc];
ColorCh_mc9 = [_root.Fm_All_Mc.Pat_AvDisp_372x50_Mc];
ColorCh_mc10 = [_root.Fm_All_Mc.Pat_AVDispLine_Mc];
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
   ColorCh_Cmd(MltBgColorCh_mc,ColorSet_Black);
   ColorCh_Cmd(MltTtlColorCh_mc,ColorSet_Black);
   ColorCh_Cmd(SrcBgColorCh_mc,ColorSet_Black);
}
fc_com_FmUpdSts();
fc_com_AudUpdSts();
