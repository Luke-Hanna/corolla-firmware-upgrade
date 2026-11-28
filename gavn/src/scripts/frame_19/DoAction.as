function fc_Mp3_SkinClrBtnUpd()
{
   fc_comFirst_SkinClrScrBtnUpd(_root.Mp3_All_Mc.SkinChg_artscr_mc,Number(bf_sts_Mp3.STUP_MP3_BTN_ARTSCR));
   fc_comFirst_SkinClrScrBtnUpd(_root.Mp3_All_Mc.SkinChg_tttlscr_mc,Number(bf_sts_Mp3.STUP_MP3_BTN_TTLSCR));
   fc_comFirst_SkinClrScrBtnUpd(_root.Mp3_All_Mc.SkinChg_dttlscr_mc,Number(bf_sts_Mp3.STUP_MP3_BTN_DSCSCR));
}
stop();
_root.mcAvFull = _root.Mp3_All_Mc;
_root.mcAvSet = _root.Mp3_Setting_Mc;
switch(Number(bf_sts_Mp3.STUP_COM_DSCMOD))
{
   case M_DSC_MOD_OFF:
      fc_com_Mp3DelLstHdlr();
      _root.Mp3_All_Mc.gotoAndStop("MP3_TOP");
      fc_com_Mp3SetTtlHdlr();
      scrTxtSav[0] = "";
      scrTxtSav[1] = "";
      scrTxtSav[2] = "";
      scrTxtMc[0] = _root.Mp3_All_Mc.mp3_album;
      scrTxtMc[1] = _root.Mp3_All_Mc.mp3_title;
      scrTxtMc[2] = _root.Mp3_All_Mc.mp3_artist;
      scrTxtMc[0].text = bf_sts_Mp3.STUP_MP3_STS_DSCTXT;
      scrTxtMc[1].text = bf_sts_Mp3.STUP_MP3_STS_TTLTXT;
      scrTxtMc[2].text = bf_sts_Mp3.STUP_MP3_STS_ARTTXT;
      fc_com_getTxtLen();
      lastscrflg = scrFlag;
      break;
   case M_DSC_MOD_LST:
      fc_com_Mp3DelTtlHdlr();
      _root.Mp3_All_Mc.gotoAndStop("MP3_LIST");
      fc_com_Mp3SetLstHdlr();
}
fc_Mp3_SkinClrBtnUpd();
ColorCh_mc1 = [_root.Mp3_All_Mc.SkinChg_sel_mc,_root.Mp3_All_Mc.SkinChg_setting_mc,_root.Mp3_All_Mc.SkinChg_lst0_mc,_root.Mp3_All_Mc.SkinChg_lst1_mc,_root.Mp3_All_Mc.SkinChg_lst2_mc,_root.Mp3_All_Mc.SkinChg_lst3_mc,_root.Mp3_All_Mc.SkinChg_lst4_mc,_root.Mp3_All_Mc.SkinChg_lst5_mc,_root.Mp3_All_Mc.SkinChg_lstup_mc,_root.Mp3_All_Mc.SkinChg_lstdn_mc,_root.Mp3_All_Mc.SkinChg_artscr_mc,_root.Mp3_All_Mc.SkinChg_tttlscr_mc,_root.Mp3_All_Mc.SkinChg_dttlscr_mc,_root.Av_Mult_Mc.SkinChg_mp3_trkdn_mc,_root.Av_Mult_Mc.SkinChg_mp3_trkup_mc,_root.Av_Mult_Mc.SkinChg_mp3_flddn_mc,_root.Av_Mult_Mc.SkinChg_mp3_fldup_mc,_root.Av_Mult_Mc.SkinChg_sound_mc,_root.Mp3_All_Mc.SkinChg_dttlscr_mc];
ColorCh_mc2 = [_root.Mp3_All_Mc.Pat_Bg_Mc];
ColorCh_mc9 = [_root.Mp3_All_Mc.Pat_AvDisp_372x50_Mc];
ColorCh_mc10 = [_root.Mp3_All_Mc.PAT_AV_DispLine_Mc];
ColorCh_mc12 = [_root.Mp3_All_Mc.ind_scrlbase_mc];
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
fc_com_Mp3UpdSts();
