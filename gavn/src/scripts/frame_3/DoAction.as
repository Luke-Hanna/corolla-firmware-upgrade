function fc_Am_SkinClrBtnUpd()
{
   fc_comFirst_SkinClrScrBtnUpd(_root.Am_All_Mc.SkinChg_Am_Album_Txt_mc,Number(bf_sts_Am.STUP_AM_BTN_ALBUMSCR));
   fc_comFirst_SkinClrScrBtnUpd(_root.Am_All_Mc.SkinChg_Am_Title_Txt_mc,Number(bf_sts_Am.STUP_AM_BTN_TITLESCR));
   fc_comFirst_SkinClrScrBtnUpd(_root.Am_All_Mc.SkinChg_Am_Artist_Txt_mc,Number(bf_sts_Am.STUP_AM_BTN_ARTISTSCR));
   fc_comFirst_SkinClrScrBtnUpd(_root.Am_All_Mc.SkinChg_Am_Genre_Txt_mc,Number(bf_sts_Am.STUP_AM_BTN_GENRESCR));
}
stop();
_root.mcAvFull = _root.Am_All_Mc;
_root.mcAvSet = _root.Am_Setting_Mc;
switch(Number(bf_sts_Am.STUP_COM_RDOMOD))
{
   case M_RDO_MOD_OFF:
      fc_com_AmDelTtlHdlr();
      _root.Am_All_Mc.gotoAndStop("AM_PRESET");
      fc_com_AmSetPstHdlr();
      break;
   case M_RDO_MOD_TITLE:
      fc_com_AmDelPstHdlr();
      _root.Am_All_Mc.gotoAndStop("AM_TITLE");
      fc_com_AmSetTtlHdlr();
      scrTxtSav[0] = "";
      scrTxtSav[1] = "";
      scrTxtSav[2] = "";
      scrTxtSav[3] = "";
      scrTxtMc[0] = _root.Am_All_Mc.album_txt;
      scrTxtMc[1] = _root.Am_All_Mc.title_txt;
      scrTxtMc[2] = _root.Am_All_Mc.artist_txt;
      scrTxtMc[3] = _root.Am_All_Mc.genre_txt;
      scrTxtMc[0].text = bf_sts_Am.STUP_AM_STS_ALBUM;
      scrTxtMc[1].text = bf_sts_Am.STUP_AM_STS_TITLE;
      scrTxtMc[2].text = bf_sts_Am.STUP_AM_STS_ARTIST;
      scrTxtMc[3].text = bf_sts_Am.STUP_AM_STS_GENRE;
      fc_com_getTxtLen();
      lastscrflg = scrFlag;
}
fc_Am_SkinClrBtnUpd();
ColorCh_mc1 = [_root.Am_All_Mc.SkinChg_list0_mc,_root.Am_All_Mc.SkinChg_list1_mc,_root.Am_All_Mc.SkinChg_list2_mc,_root.Am_All_Mc.SkinChg_list3_mc,_root.Am_All_Mc.SkinChg_list4_mc,_root.Am_All_Mc.SkinChg_list5_mc,_root.Am_All_Mc.SkinChg_title_mc,_root.Am_All_Mc.SkinChg_HDRadio_mc,_root.Am_All_Mc.SkinChg_setting_mc,_root.Av_Mult_Mc.SkinChg_tag_mc,_root.Av_Mult_Mc.SkinChg_am_tuneDn_mc,_root.Av_Mult_Mc.SkinChg_am_tuneUp_mc,_root.Av_Mult_Mc.SkinChg_am_PchDn_mc,_root.Av_Mult_Mc.SkinChg_am_PchUp_mc,_root.Av_Mult_Mc.SkinChg_sound_mc,_root.Am_All_Mc.SkinChg_preset_mc,_root.Am_All_Mc.SkinChg_Am_Album_Txt_mc,_root.Am_All_Mc.SkinChg_Am_Title_Txt_mc,_root.Am_All_Mc.SkinChg_Am_Artist_Txt_mc,_root.Am_All_Mc.SkinChg_Am_Genre_Txt_mc];
ColorCh_mc2 = [_root.Am_All_Mc.Pat_Bg_Mc];
ColorCh_mc3 = [_root.Av_Mult_Mc.btn_AvSource_mc.SkinChg_Source1_Mc,_root.Av_Mult_Mc.btn_AvSource_mc.SkinChg_Source2_Mc,_root.Av_Mult_Mc.btn_AvSource_mc.SkinChg_Source3_Mc,_root.Av_Mult_Mc.btn_AvSource_mc.SkinChg_Source4_Mc,_root.Av_Mult_Mc.btn_AvSource_mc.SkinChg_Source5_Mc,_root.Av_Mult_Mc.btn_AvSource_mc.SkinChg_SourceUD_Mc,_root.Av_Mult_Mc.btn_AvSource_mc.SkinChg_Source6_Mc];
ColorCh_mc9 = [_root.Am_All_Mc.Pat_AvDisp_372x50_Mc];
ColorCh_mc10 = [_root.Am_All_Mc.Pat_AVDispLine_Mc];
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
fc_com_AmUpdSts();
fc_com_AudUpdSts();
