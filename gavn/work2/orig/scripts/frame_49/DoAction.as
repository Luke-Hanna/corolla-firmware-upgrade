function fc_Bta_SkinClrBtnUpd()
{
   fc_comFirst_SkinClrBtnUpd(_root.Bta_All_Mc.SkinChg_search_mc,Number(bf_sts_Bta.STUP_BTA_BTN_SELECT));
   fc_comFirst_SkinClrBtnUpd(_root.Bta_All_Mc.SkinChg_tracks_mc,Number(bf_sts_Bta.STUP_BTA_BTN_TRK));
   fc_comFirst_SkinClrBtnUpd(_root.Av_Mult_Mc.SkinChg_bta_pause_mc,Number(bf_sts_Bta.STUP_BTA_BTN_PAUSE));
   fc_comFirst_SkinClrBtnUpd(_root.Av_Mult_Mc.SkinChg_bta_play_mc,Number(bf_sts_Bta.STUP_BTA_BTN_PLAY));
   fc_comFirst_SkinClrBtnUpd(_root.Av_Mult_Mc.SkinChg_bta_trkdn_mc,Number(bf_sts_Bta.STUP_BTA_BTN_TRKDN));
   fc_comFirst_SkinClrBtnUpd(_root.Av_Mult_Mc.SkinChg_bta_trkup_mc,Number(bf_sts_Bta.STUP_BTA_BTN_TRKUP));
   fc_comFirst_SkinClrBtnUpd(_root.Av_Mult_Mc.SkinChg_bta_abmup_mc,Number(bf_sts_Bta.STUP_BTA_BTN_ABMUP));
   fc_comFirst_SkinClrBtnUpd(_root.Av_Mult_Mc.SkinChg_bta_abmdn_mc,Number(bf_sts_Bta.STUP_BTA_BTN_ABMDN));
   fc_comFirst_SkinClrBtnUpd(_root.Av_Mult_Mc.SkinChg_sound_mc,Number(bf_sts_Bta.STUP_BTA_BTN_SOUND));
   fc_comFirst_SkinClrScrBtnUpd(_root.Bta_All_Mc.SkinChg_AbmScr_mc,Number(bf_sts_Bta.STUP_BTA_BTN_ABMSCR));
   fc_comFirst_SkinClrScrBtnUpd(_root.Bta_All_Mc.SkinChg_TtlScr_mc,Number(bf_sts_Bta.STUP_BTA_BTN_TRKSCR));
   fc_comFirst_SkinClrScrBtnUpd(_root.Bta_All_Mc.SkinChg_ArtScr_mc,Number(bf_sts_Bta.STUP_BTA_BTN_ARTSCR));
}
stop();
this.mcAvFull = this.Bta_All_Mc;
_root.mcAvSet = _root.Bta_Setting_Mc;
this.fc_com_BtaMultDelHdlr();
this.fc_com_BtaNmlDelHdlr();
this.fc_com_BtaLstDelHdlr();
this.fc_com_BtaNonDelHdlr();
this.fc_com_BtaConDelHdlr();
if(bf_sts_Bta.STUP_BTA_STS_CURMOD == S_DRW_DSPBAS_BTA_TOP)
{
   _root.Bta_All_Mc.gotoAndStop(1);
   _root.fc_com_BtaNmlSetHdlr();
   scrTxtSav[0] = "";
   scrTxtSav[1] = "";
   scrTxtSav[2] = "";
   scrTxtMc[0] = _root.Bta_All_Mc.album_text;
   scrTxtMc[1] = _root.Bta_All_Mc.track_text;
   scrTxtMc[2] = _root.Bta_All_Mc.artist_text;
   scrTxtMc[0].text = bf_sts_Bta.STUP_BTA_STS_ALBUMNAME;
   scrTxtMc[1].text = bf_sts_Bta.STUP_BTA_STS_TRACKNAME;
   scrTxtMc[2].text = bf_sts_Bta.STUP_BTA_STS_ARTISTNAME;
   fc_com_getTxtLen();
   lastscrflg = scrFlag;
   this.fc_com_BtaUpdBtn();
   this.fc_com_BtaUpdSts();
}
else if(bf_sts_Bta.STUP_BTA_STS_CURMOD == S_DRW_DSPBAS_BTA_NON)
{
   _root.Bta_All_Mc.gotoAndStop(3);
   this.fc_com_BtaNonSetHdlr();
   this.fc_com_BtaUpdBtn();
   this.fc_com_BtaUpdSts();
}
else if(bf_sts_Bta.STUP_BTA_STS_CURMOD == S_DRW_DSPBAS_BTA_LIBLST || bf_sts_Bta.STUP_BTA_STS_CURMOD == S_DRW_DSPBAS_BTA_NOWLST)
{
   _root.Bta_All_Mc.gotoAndStop(2);
   _root.Av_Mult_Mc.ind_bta_folder_mc.gotoAndStop(1);
   _root.Av_Mult_Mc.bta_folder_text.text = "";
   this.fc_com_BtaLstSetHdlr();
   this.fc_com_BtaUpdBtn();
   this.fc_com_BtaUpdSts();
}
else if(bf_sts_Bta.STUP_BTA_STS_CURMOD == S_DRW_DSPBAS_BTA_CON)
{
   _root.Bta_All_Mc.gotoAndStop(4);
   this.fc_com_BtaConSetHdlr();
   this.fc_com_BtaUpdBtn();
   this.fc_com_BtaUpdSts();
}
else
{
   this.fc_com_BtaUpdBtn();
   this.fc_com_BtaUpdSts();
}
if(Number(bf_sts_Bta.STUP_BTA_BTN_ABMSCR) == DRW_STRATR_NONE)
{
   _root.Bta_All_Mc.SkinChg_AbmScr_mc.gotoAndStop(1);
}
else
{
   _root.Bta_All_Mc.SkinChg_AbmScr_mc.gotoAndStop(2);
}
if(Number(bf_sts_Bta.STUP_BTA_BTN_TRKSCR) == DRW_STRATR_NONE)
{
   _root.Bta_All_Mc.SkinChg_TtlScr_mc.gotoAndStop(1);
}
else
{
   _root.Bta_All_Mc.SkinChg_TtlScr_mc.gotoAndStop(2);
}
if(Number(bf_sts_Bta.STUP_BTA_BTN_ARTSCR) == DRW_STRATR_NONE)
{
   _root.Bta_All_Mc.SkinChg_ArtScr_mc.gotoAndStop(1);
}
else
{
   _root.Bta_All_Mc.SkinChg_ArtScr_mc.gotoAndStop(2);
}
fc_Bta_SkinClrBtnUpd();
ColorCh_mc1 = [_root.Bta_All_Mc.SkinChg_AbmScr_mc,_root.Bta_All_Mc.SkinChg_TtlScr_mc,_root.Bta_All_Mc.SkinChg_ArtScr_mc,_root.Bta_All_Mc.SkinChg_search_mc,_root.Bta_All_Mc.SkinChg_tracks_mc,_root.Bta_All_Mc.SkinChg_setting_mc,_root.Bta_All_Mc.SkinChg_lst0_mc,_root.Bta_All_Mc.SkinChg_lst1_mc,_root.Bta_All_Mc.SkinChg_lst2_mc,_root.Bta_All_Mc.SkinChg_lst3_mc,_root.Bta_All_Mc.SkinChg_lst4_mc,_root.Bta_All_Mc.SkinChg_lst5_mc,_root.Bta_All_Mc.SkinChg_lstup_mc,_root.Bta_All_Mc.SkinChg_lstdn_mc,_root.Av_Mult_Mc.SkinChg_bta_pause_mc,_root.Av_Mult_Mc.SkinChg_bta_play_mc,_root.Av_Mult_Mc.SkinChg_bta_trkdn_mc,_root.Av_Mult_Mc.SkinChg_bta_trkup_mc,_root.Av_Mult_Mc.SkinChg_bta_abmdn_mc,_root.Av_Mult_Mc.SkinChg_bta_abmup_mc,_root.Av_Mult_Mc.SkinChg_btasound_mc];
ColorCh_mc2 = [_root.Bta_All_Mc.Pat_Bg_Mc];
ColorCh_mc3 = [_root.Av_Mult_Mc.btn_AvSource_mc.SkinChg_Source1_Mc,_root.Av_Mult_Mc.btn_AvSource_mc.SkinChg_Source2_Mc,_root.Av_Mult_Mc.btn_AvSource_mc.SkinChg_Source3_Mc,_root.Av_Mult_Mc.btn_AvSource_mc.SkinChg_Source4_Mc,_root.Av_Mult_Mc.btn_AvSource_mc.SkinChg_Source5_Mc,_root.Av_Mult_Mc.btn_AvSource_mc.SkinChg_SourceUD_Mc,_root.Av_Mult_Mc.btn_AvSource_mc.SkinChg_Source6_Mc];
ColorCh_mc9 = [_root.Bta_All_Mc.Pat_AvDisp_372x50_Mc];
ColorCh_mc10 = [_root.Bta_All_Mc.Pat_AVDispLine_Mc];
ColorCh_mc12 = [_root.Bta_All_Mc.ind_listbase_mc];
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
fc_com_AudUpdSts();
