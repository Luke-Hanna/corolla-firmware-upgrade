function fc_com_BtaMultSetHdlr()
{
   this.Av_Mult_Mc.btn_bta_pause_mc.onPress = fc_btn_BtaPausePressHdlr;
   this.Av_Mult_Mc.btn_bta_pause_mc.onRelease = fc_btn_BtaPauseReleaseHdlr;
   this.Av_Mult_Mc.btn_bta_pause_mc.onReleaseOutside = fc_btn_BtaPauseReleaseHdlr;
   this.Av_Mult_Mc.btn_bta_play_mc.onPress = fc_btn_BtaPlayPressHdlr;
   this.Av_Mult_Mc.btn_bta_play_mc.onRelease = fc_btn_BtaPlayReleaseHdlr;
   this.Av_Mult_Mc.btn_bta_play_mc.onReleaseOutside = fc_btn_BtaPlayReleaseHdlr;
   this.Av_Mult_Mc.btn_bta_trkdn_mc.onPress = fc_btn_BtaTrkDPressHdlr;
   this.Av_Mult_Mc.btn_bta_trkdn_mc.onRelease = fc_btn_BtaTrkDReleaseHdlr;
   this.Av_Mult_Mc.btn_bta_trkdn_mc.onReleaseOutside = fc_btn_BtaTrkDReleaseHdlr;
   this.Av_Mult_Mc.btn_bta_trkup_mc.onPress = fc_btn_BtaTrkUPressHdlr;
   this.Av_Mult_Mc.btn_bta_trkup_mc.onRelease = fc_btn_BtaTrkUReleaseHdlr;
   this.Av_Mult_Mc.btn_bta_trkup_mc.onReleaseOutside = fc_btn_BtaTrkUReleaseHdlr;
   this.Av_Mult_Mc.btn_bta_abmdn_mc.onPress = fc_btn_BtaAbmDPressHdlr;
   this.Av_Mult_Mc.btn_bta_abmdn_mc.onRelease = fc_btn_BtaAbmDReleaseHdlr;
   this.Av_Mult_Mc.btn_bta_abmdn_mc.onReleaseOutside = fc_btn_BtaAbmDReleaseHdlr;
   this.Av_Mult_Mc.btn_bta_abmup_mc.onPress = fc_btn_BtaAbmUPressHdlr;
   this.Av_Mult_Mc.btn_bta_abmup_mc.onRelease = fc_btn_BtaAbmUReleaseHdlr;
   this.Av_Mult_Mc.btn_bta_abmup_mc.onReleaseOutside = fc_btn_BtaAbmUReleaseHdlr;
}
function fc_com_BtaMultDelHdlr()
{
   delete this.Av_Mult_Mc.btn_bta_pause_mc.onPress;
   delete this.Av_Mult_Mc.btn_bta_pause_mc.onRelease;
   delete this.Av_Mult_Mc.btn_bta_pause_mc.onReleaseOutside;
   delete this.Av_Mult_Mc.btn_bta_play_mc.onPress;
   delete this.Av_Mult_Mc.btn_bta_play_mc.onRelease;
   delete this.Av_Mult_Mc.btn_bta_play_mc.onReleaseOutside;
   delete this.Av_Mult_Mc.btn_bta_trkdn_mc.onPress;
   delete this.Av_Mult_Mc.btn_bta_trkdn_mc.onRelease;
   delete this.Av_Mult_Mc.btn_bta_trkdn_mc.onReleaseOutside;
   delete this.Av_Mult_Mc.btn_bta_trkup_mc.onPress;
   delete this.Av_Mult_Mc.btn_bta_trkup_mc.onRelease;
   delete this.Av_Mult_Mc.btn_bta_trkup_mc.onReleaseOutside;
   delete this.Av_Mult_Mc.btn_bta_abmdn_mc.onPress;
   delete this.Av_Mult_Mc.btn_bta_abmdn_mc.onRelease;
   delete this.Av_Mult_Mc.btn_bta_abmdn_mc.onReleaseOutside;
   delete this.Av_Mult_Mc.btn_bta_abmup_mc.onPress;
   delete this.Av_Mult_Mc.btn_bta_abmup_mc.onRelease;
   delete this.Av_Mult_Mc.btn_bta_abmup_mc.onReleaseOutside;
}
function fc_com_BtaNmlSetHdlr()
{
   this.fc_com_BtaMultSetHdlr();
   this.Bta_All_Mc.btn_search_mc.onPress = fc_btn_BtaSchPressHdlr;
   this.Bta_All_Mc.btn_search_mc.onRelease = fc_btn_BtaSchReleaseHdlr;
   this.Bta_All_Mc.btn_search_mc.onReleaseOutside = fc_btn_BtaSchReleaseHdlr;
   this.Bta_All_Mc.btn_tracks_mc.onPress = fc_btn_BtaTrkPressHdlr;
   this.Bta_All_Mc.btn_tracks_mc.onRelease = fc_btn_BtaTrkReleaseHdlr;
   this.Bta_All_Mc.btn_tracks_mc.onReleaseOutside = fc_btn_BtaTrkReleaseHdlr;
   this.Bta_All_Mc.btn_setting_mc.onPress = fc_btn_BtaSetPressHdlr;
   this.Bta_All_Mc.btn_setting_mc.onRelease = fc_btn_BtaSetReleaseHdlr;
   this.Bta_All_Mc.btn_setting_mc.onReleaseOutside = fc_btn_BtaSetReleaseHdlr;
   this.Bta_All_Mc.btn_AbmScr_mc.onPress = fc_btn_BtaAbmScrPressHdlr;
   this.Bta_All_Mc.btn_AbmScr_mc.onRelease = fc_btn_BtaAbmScrReleaseHdlr;
   this.Bta_All_Mc.btn_AbmScr_mc.onReleaseOutside = fc_btn_BtaAbmScrReleaseHdlr;
   this.Bta_All_Mc.btn_TtlScr_mc.onPress = fc_btn_BtaTtlScrPressHdlr;
   this.Bta_All_Mc.btn_TtlScr_mc.onRelease = fc_btn_BtaTtlScrReleaseHdlr;
   this.Bta_All_Mc.btn_TtlScr_mc.onReleaseOutside = fc_btn_BtaTtlScrReleaseHdlr;
   this.Bta_All_Mc.btn_ArtScr_mc.onPress = fc_btn_BtaArtScrPressHdlr;
   this.Bta_All_Mc.btn_ArtScr_mc.onRelease = fc_btn_BtaArtScrReleaseHdlr;
   this.Bta_All_Mc.btn_ArtScr_mc.onReleaseOutside = fc_btn_BtaArtScrReleaseHdlr;
}
function fc_com_BtaNmlDelHdlr()
{
   _root.tsw_inp = null;
   this.fc_com_BtaMultDelHdlr();
   delete this.Bta_All_Mc.btn_search_mc.onPress;
   delete this.Bta_All_Mc.btn_search_mc.onRelease;
   delete this.Bta_All_Mc.btn_search_mc.onReleaseOutside;
   delete this.Bta_All_Mc.btn_tracks_mc.onPress;
   delete this.Bta_All_Mc.btn_tracks_mc.onRelease;
   delete this.Bta_All_Mc.btn_tracks_mc.onReleaseOutside;
   delete this.Bta_All_Mc.btn_setting_mc.onPress;
   delete this.Bta_All_Mc.btn_setting_mc.onRelease;
   delete this.Bta_All_Mc.btn_setting_mc.onReleaseOutside;
   delete this.Bta_All_Mc.btn_AbmScr_mc.onPress;
   delete this.Bta_All_Mc.btn_AbmScr_mc.onRelease;
   delete this.Bta_All_Mc.btn_AbmScr_mc.onReleaseOutside;
   delete this.Bta_All_Mc.btn_TtlScr_mc.onPress;
   delete this.Bta_All_Mc.btn_TtlScr_mc.onRelease;
   delete this.Bta_All_Mc.btn_TtlScr_mc.onReleaseOutside;
   delete this.Bta_All_Mc.btn_ArtScr_mc.onPress;
   delete this.Bta_All_Mc.btn_ArtScr_mc.onRelease;
   delete this.Bta_All_Mc.btn_ArtScr_mc.onReleaseOutside;
}
function fc_com_BtaConSetHdlr()
{
   this.Av_Mult_Mc.btn_bta_pause_mc.onPress = fc_btn_BtaPausePressHdlr;
   this.Av_Mult_Mc.btn_bta_pause_mc.onRelease = fc_btn_BtaPauseReleaseHdlr;
   this.Av_Mult_Mc.btn_bta_pause_mc.onReleaseOutside = fc_btn_BtaPauseReleaseHdlr;
   this.Av_Mult_Mc.btn_bta_play_mc.onPress = fc_btn_BtaPlayPressHdlr;
   this.Av_Mult_Mc.btn_bta_play_mc.onRelease = fc_btn_BtaPlayReleaseHdlr;
   this.Av_Mult_Mc.btn_bta_play_mc.onReleaseOutside = fc_btn_BtaPlayReleaseHdlr;
   this.Av_Mult_Mc.btn_bta_trkdn_mc.onPress = fc_btn_BtaTrkDPressHdlr;
   this.Av_Mult_Mc.btn_bta_trkdn_mc.onRelease = fc_btn_BtaTrkDReleaseHdlr;
   this.Av_Mult_Mc.btn_bta_trkdn_mc.onReleaseOutside = fc_btn_BtaTrkDReleaseHdlr;
   this.Av_Mult_Mc.btn_bta_trkup_mc.onPress = fc_btn_BtaTrkUPressHdlr;
   this.Av_Mult_Mc.btn_bta_trkup_mc.onRelease = fc_btn_BtaTrkUReleaseHdlr;
   this.Av_Mult_Mc.btn_bta_trkup_mc.onReleaseOutside = fc_btn_BtaTrkUReleaseHdlr;
   this.Bta_All_Mc.btn_setting_mc.onPress = fc_btn_BtaSetPressHdlr;
   this.Bta_All_Mc.btn_setting_mc.onRelease = fc_btn_BtaSetReleaseHdlr;
   this.Bta_All_Mc.btn_setting_mc.onReleaseOutside = fc_btn_BtaSetReleaseHdlr;
}
function fc_com_BtaConDelHdlr()
{
   _root.tsw_inp = null;
   delete this.Av_Mult_Mc.btn_bta_pause_mc.onPress;
   delete this.Av_Mult_Mc.btn_bta_pause_mc.onRelease;
   delete this.Av_Mult_Mc.btn_bta_pause_mc.onReleaseOutside;
   delete this.Av_Mult_Mc.btn_bta_play_mc.onPress;
   delete this.Av_Mult_Mc.btn_bta_play_mc.onRelease;
   delete this.Av_Mult_Mc.btn_bta_play_mc.onReleaseOutside;
   delete this.Av_Mult_Mc.btn_bta_trkdn_mc.onPress;
   delete this.Av_Mult_Mc.btn_bta_trkdn_mc.onRelease;
   delete this.Av_Mult_Mc.btn_bta_trkdn_mc.onReleaseOutside;
   delete this.Av_Mult_Mc.btn_bta_trkup_mc.onPress;
   delete this.Av_Mult_Mc.btn_bta_trkup_mc.onRelease;
   delete this.Av_Mult_Mc.btn_bta_trkup_mc.onReleaseOutside;
   delete this.Bta_All_Mc.btn_setting_mc.onPress;
   delete this.Bta_All_Mc.btn_setting_mc.onRelease;
   delete this.Bta_All_Mc.btn_setting_mc.onReleaseOutside;
}
function fc_com_BtaLstSetHdlr()
{
   this.fc_com_BtaMultSetHdlr();
   this.Bta_All_Mc.btn_back_mc.onPress = fc_btn_BtaBackPressHdlr;
   this.Bta_All_Mc.btn_back_mc.onRelease = fc_btn_BtaBackReleaseHdlr;
   this.Bta_All_Mc.btn_back_mc.onReleaseOutside = fc_btn_BtaBackReleaseHdlr;
   this.Bta_All_Mc.btn_lst0_mc.onPress = fc_btn_BtaLst0PressHdlr;
   this.Bta_All_Mc.btn_lst0_mc.onRelease = fc_btn_BtaLst0ReleaseHdlr;
   this.Bta_All_Mc.btn_lst0_mc.onReleaseOutside = fc_btn_BtaLst0ReleaseHdlr;
   this.Bta_All_Mc.btn_lst1_mc.onPress = fc_btn_BtaLst1PressHdlr;
   this.Bta_All_Mc.btn_lst1_mc.onRelease = fc_btn_BtaLst1ReleaseHdlr;
   this.Bta_All_Mc.btn_lst1_mc.onReleaseOutside = fc_btn_BtaLst1ReleaseHdlr;
   this.Bta_All_Mc.btn_lst2_mc.onPress = fc_btn_BtaLst2PressHdlr;
   this.Bta_All_Mc.btn_lst2_mc.onRelease = fc_btn_BtaLst2ReleaseHdlr;
   this.Bta_All_Mc.btn_lst2_mc.onReleaseOutside = fc_btn_BtaLst2ReleaseHdlr;
   this.Bta_All_Mc.btn_lst3_mc.onPress = fc_btn_BtaLst3PressHdlr;
   this.Bta_All_Mc.btn_lst3_mc.onRelease = fc_btn_BtaLst3ReleaseHdlr;
   this.Bta_All_Mc.btn_lst3_mc.onReleaseOutside = fc_btn_BtaLst3ReleaseHdlr;
   this.Bta_All_Mc.btn_lst4_mc.onPress = fc_btn_BtaLst4PressHdlr;
   this.Bta_All_Mc.btn_lst4_mc.onRelease = fc_btn_BtaLst4ReleaseHdlr;
   this.Bta_All_Mc.btn_lst4_mc.onReleaseOutside = fc_btn_BtaLst4ReleaseHdlr;
   this.Bta_All_Mc.btn_lst5_mc.onPress = fc_btn_BtaLst5PressHdlr;
   this.Bta_All_Mc.btn_lst5_mc.onRelease = fc_btn_BtaLst5ReleaseHdlr;
   this.Bta_All_Mc.btn_lst5_mc.onReleaseOutside = fc_btn_BtaLst5ReleaseHdlr;
   this.Bta_All_Mc.btn_lstup_mc.onPress = fc_btn_BtaLstUpPressHdlr;
   this.Bta_All_Mc.btn_lstup_mc.onRelease = fc_btn_BtaLstUpReleaseHdlr;
   this.Bta_All_Mc.btn_lstup_mc.onReleaseOutside = fc_btn_BtaLstUpReleaseHdlr;
   this.Bta_All_Mc.btn_lstdn_mc.onPress = fc_btn_BtaLstDnPressHdlr;
   this.Bta_All_Mc.btn_lstdn_mc.onRelease = fc_btn_BtaLstDnReleaseHdlr;
   this.Bta_All_Mc.btn_lstdn_mc.onReleaseOutside = fc_btn_BtaLstDnReleaseHdlr;
   this.Bta_All_Mc.ind_listbase_mc.onPress = fc_btn_BtaSrcBarPressHdlr;
   this.Bta_All_Mc.ind_listbar_mc.onPress = fc_btn_NonPressHdlr;
}
function fc_com_BtaLstDelHdlr()
{
   _root.tsw_inp = null;
   this.fc_com_BtaMultDelHdlr();
   delete this.Bta_All_Mc.btn_back_mc.onPress;
   delete this.Bta_All_Mc.btn_back_mc.onRelease;
   delete this.Bta_All_Mc.btn_back_mc.onReleaseOutside;
   delete this.Bta_All_Mc.btn_lst0_mc.onPress;
   delete this.Bta_All_Mc.btn_lst0_mc.onRelease;
   delete this.Bta_All_Mc.btn_lst0_mc.onReleaseOutside;
   delete this.Bta_All_Mc.btn_lst1_mc.onPress;
   delete this.Bta_All_Mc.btn_lst1_mc.onRelease;
   delete this.Bta_All_Mc.btn_lst1_mc.onReleaseOutside;
   delete this.Bta_All_Mc.btn_lst2_mc.onPress;
   delete this.Bta_All_Mc.btn_lst2_mc.onRelease;
   delete this.Bta_All_Mc.btn_lst2_mc.onReleaseOutside;
   delete this.Bta_All_Mc.btn_lst3_mc.onPress;
   delete this.Bta_All_Mc.btn_lst3_mc.onRelease;
   delete this.Bta_All_Mc.btn_lst3_mc.onReleaseOutside;
   delete this.Bta_All_Mc.btn_lst4_mc.onPress;
   delete this.Bta_All_Mc.btn_lst4_mc.onRelease;
   delete this.Bta_All_Mc.btn_lst4_mc.onReleaseOutside;
   delete this.Bta_All_Mc.btn_lst5_mc.onPress;
   delete this.Bta_All_Mc.btn_lst5_mc.onRelease;
   delete this.Bta_All_Mc.btn_lst5_mc.onReleaseOutside;
   delete this.Bta_All_Mc.btn_lstup_mc.onPress;
   delete this.Bta_All_Mc.btn_lstup_mc.onRelease;
   delete this.Bta_All_Mc.btn_lstup_mc.onReleaseOutside;
   delete this.Bta_All_Mc.btn_lstdn_mc.onPress;
   delete this.Bta_All_Mc.btn_lstdn_mc.onRelease;
   delete this.Bta_All_Mc.btn_lstdn_mc.onReleaseOutside;
   delete this.Bta_All_Mc.ind_listbase_mc.onPress;
   delete this.Bta_All_Mc.ind_listbar_mc.onPress;
}
function fc_com_BtaNonSetHdlr()
{
   this.fc_com_BtaMultSetHdlr();
   this.Bta_All_Mc.btn_setting_mc.onPress = fc_btn_BtaSetPressHdlr;
   this.Bta_All_Mc.btn_setting_mc.onRelease = fc_btn_BtaSetReleaseHdlr;
   this.Bta_All_Mc.btn_setting_mc.onReleaseOutside = fc_btn_BtaSetReleaseHdlr;
}
function fc_com_BtaNonDelHdlr()
{
   _root.tsw_inp = null;
   this.fc_com_BtaMultDelHdlr();
   delete this.Bta_All_Mc.btn_setting_mc.onPress;
   delete this.Bta_All_Mc.btn_setting_mc.onRelease;
   delete this.Bta_All_Mc.btn_setting_mc.onReleaseOutside;
}
function fc_com_BtaMultUpdBtn()
{
   fc_com_SetBtn(_root.Av_Mult_Mc.btn_bta_pause_mc,Number(bf_sts_Bta.STUP_BTA_BTN_PAUSE));
   fc_com_SetBtn(_root.Av_Mult_Mc.btn_bta_play_mc,Number(bf_sts_Bta.STUP_BTA_BTN_PLAY));
   fc_com_SetBtn(_root.Av_Mult_Mc.btn_bta_trkdn_mc,Number(bf_sts_Bta.STUP_BTA_BTN_TRKDN));
   fc_com_SetBtn(_root.Av_Mult_Mc.btn_bta_trkup_mc,Number(bf_sts_Bta.STUP_BTA_BTN_TRKUP));
   fc_com_SetBtn(_root.Av_Mult_Mc.btn_bta_abmdn_mc,Number(bf_sts_Bta.STUP_BTA_BTN_ABMDN));
   fc_com_SetBtn(_root.Av_Mult_Mc.btn_bta_abmup_mc,Number(bf_sts_Bta.STUP_BTA_BTN_ABMUP));
   _root.bta_btn_pause = fc_com_SkinClrBtnUpd(_root.bta_btn_pause,_root.Av_Mult_Mc.SkinChg_bta_pause_mc,Number(bf_sts_Bta.STUP_BTA_BTN_PAUSE));
   _root.bta_btn_play_mc = fc_com_SkinClrBtnUpd(_root.bta_btn_play_mc,_root.Av_Mult_Mc.SkinChg_bta_play_mc,Number(bf_sts_Bta.STUP_BTA_BTN_PLAY));
   _root.btn_bta_trkdn = fc_com_SkinClrBtnUpd(_root.btn_bta_trkdn,_root.Av_Mult_Mc.SkinChg_bta_trkdn_mc,Number(bf_sts_Bta.STUP_BTA_BTN_TRKDN));
   _root.btn_bta_trkup = fc_com_SkinClrBtnUpd(_root.btn_bta_trkup,_root.Av_Mult_Mc.SkinChg_bta_trkup_mc,Number(bf_sts_Bta.STUP_BTA_BTN_TRKUP));
   _root.bta_btn_abmdn_mc = fc_com_SkinClrBtnUpd(_root.bta_btn_abmdn_mc,_root.Av_Mult_Mc.SkinChg_bta_abmdn_mc,Number(bf_sts_Bta.STUP_BTA_BTN_ABMDN));
   _root.bta_btn_abmup_mc = fc_com_SkinClrBtnUpd(_root.bta_btn_abmup_mc,_root.Av_Mult_Mc.SkinChg_bta_abmup_mc,Number(bf_sts_Bta.STUP_BTA_BTN_ABMUP));
   _root.bta_btn_sound = fc_com_SkinClrBtnUpd(_root.bta_btn_sound,_root.Av_Mult_Mc.SkinChg_sound_mc,Number(bf_sts_Bta.STUP_BTA_BTN_SOUND));
}
function fc_com_BtaNmlUpdBtn()
{
   fc_com_BtaMultUpdBtn();
   fc_com_SetBtn(_root.Bta_All_Mc.btn_search_mc,Number(bf_sts_Bta.STUP_BTA_BTN_SELECT));
   fc_com_SetBtn(_root.Bta_All_Mc.btn_setting_mc,Number(bf_sts_Bta.STUP_BTA_BTN_SET));
   fc_com_SetBtn(_root.Bta_All_Mc.btn_tracks_mc,Number(bf_sts_Bta.STUP_BTA_BTN_TRK));
   fc_com_SetScrBtn(_root.Bta_All_Mc.btn_AbmScr_mc,Number(bf_sts_Bta.STUP_BTA_BTN_ABMSCR));
   fc_com_SetScrBtn(_root.Bta_All_Mc.btn_TtlScr_mc,Number(bf_sts_Bta.STUP_BTA_BTN_TRKSCR));
   fc_com_SetScrBtn(_root.Bta_All_Mc.btn_ArtScr_mc,Number(bf_sts_Bta.STUP_BTA_BTN_ARTSCR));
   _root.bta_btn_search = fc_com_SkinClrBtnUpd(_root.bta_btn_search,_root.Bta_All_Mc.SkinChg_search_mc,Number(bf_sts_Bta.STUP_BTA_BTN_SELECT));
   _root.bta_btn_tracks = fc_com_SkinClrBtnUpd(_root.bta_btn_tracks,_root.Bta_All_Mc.SkinChg_tracks_mc,Number(bf_sts_Bta.STUP_BTA_BTN_TRK));
}
function fc_com_BtaLstUpdBtn()
{
   fc_com_BtaMultUpdBtn();
   fc_com_SetBtn(_root.Bta_All_Mc.btn_back_mc,Number(bf_sts_Bta.STUP_BTA_BTN_BACK));
   fc_com_SetBtn(_root.Bta_All_Mc.btn_lst0_mc,Number(bf_sts_Bta.STUP_BTA_BTN_LST1));
   fc_com_SetBtn(_root.Bta_All_Mc.btn_lst1_mc,Number(bf_sts_Bta.STUP_BTA_BTN_LST2));
   fc_com_SetBtn(_root.Bta_All_Mc.btn_lst2_mc,Number(bf_sts_Bta.STUP_BTA_BTN_LST3));
   fc_com_SetBtn(_root.Bta_All_Mc.btn_lst3_mc,Number(bf_sts_Bta.STUP_BTA_BTN_LST4));
   fc_com_SetBtn(_root.Bta_All_Mc.btn_lst4_mc,Number(bf_sts_Bta.STUP_BTA_BTN_LST5));
   fc_com_SetBtn(_root.Bta_All_Mc.btn_lst5_mc,Number(bf_sts_Bta.STUP_BTA_BTN_LST6));
   fc_com_SetBtn(_root.Bta_All_Mc.btn_lstup_mc,Number(bf_sts_Bta.STUP_BTA_BTN_LSTUP));
   fc_com_SetBtn(_root.Bta_All_Mc.btn_lstdn_mc,Number(bf_sts_Bta.STUP_BTA_BTN_LSTDN));
}
function fc_com_BtaUpdBtn()
{
   this.fc_com_BtaNmlUpdBtn();
   this.fc_com_BtaMultUpdBtn();
   this.fc_com_BtaLstUpdBtn();
   fc_com_BtaBtnColUpd();
}
function fc_com_BtaUpdSts()
{
   var _loc6_ = new Array();
   var _loc3_ = new Array();
   var _loc4_ = new Array();
   var _loc5_ = new Array();
   var _loc2_ = new Array();
   _loc6_[0] = bf_sts_Bta.STUP_BTA_STS_LSTTIL1;
   _loc6_[1] = bf_sts_Bta.STUP_BTA_STS_LSTTIL2;
   _loc6_[2] = bf_sts_Bta.STUP_BTA_STS_LSTTIL3;
   _loc6_[3] = bf_sts_Bta.STUP_BTA_STS_LSTTIL4;
   _loc6_[4] = bf_sts_Bta.STUP_BTA_STS_LSTTIL5;
   _loc6_[5] = bf_sts_Bta.STUP_BTA_STS_LSTTIL6;
   _loc3_[0] = bf_sts_Bta.STUP_BTA_STS_LSTTYP1;
   _loc3_[1] = bf_sts_Bta.STUP_BTA_STS_LSTTYP2;
   _loc3_[2] = bf_sts_Bta.STUP_BTA_STS_LSTTYP3;
   _loc3_[3] = bf_sts_Bta.STUP_BTA_STS_LSTTYP4;
   _loc3_[4] = bf_sts_Bta.STUP_BTA_STS_LSTTYP5;
   _loc3_[5] = bf_sts_Bta.STUP_BTA_STS_LSTTYP6;
   _loc5_[0] = bf_sts_Bta.STUP_BTA_STS_LSTNO1;
   _loc5_[1] = bf_sts_Bta.STUP_BTA_STS_LSTNO2;
   _loc5_[2] = bf_sts_Bta.STUP_BTA_STS_LSTNO3;
   _loc5_[3] = bf_sts_Bta.STUP_BTA_STS_LSTNO4;
   _loc5_[4] = bf_sts_Bta.STUP_BTA_STS_LSTNO5;
   _loc5_[5] = bf_sts_Bta.STUP_BTA_STS_LSTNO6;
   _loc4_[0] = bf_sts_Bta.STUP_BTA_BTN_LST1;
   _loc4_[1] = bf_sts_Bta.STUP_BTA_BTN_LST2;
   _loc4_[2] = bf_sts_Bta.STUP_BTA_BTN_LST3;
   _loc4_[3] = bf_sts_Bta.STUP_BTA_BTN_LST4;
   _loc4_[4] = bf_sts_Bta.STUP_BTA_BTN_LST5;
   _loc4_[5] = bf_sts_Bta.STUP_BTA_BTN_LST6;
   _loc2_[0] = bf_sts_Bta.STUP_BTA_BTN_RPTON;
   _loc2_[1] = bf_sts_Bta.STUP_BTA_BTN_RPTOFF;
   _loc2_[2] = bf_sts_Bta.STUP_BTA_BTN_RANDON;
   _loc2_[3] = bf_sts_Bta.STUP_BTA_BTN_RANDOFF;
   _loc2_[4] = bf_sts_Bta.STUP_BTA_BTN_ATON;
   _loc2_[5] = bf_sts_Bta.STUP_BTA_BTN_ATOFF;
   _loc2_[6] = bf_sts_Bta.STUP_BTA_BTN_BTON;
   _loc2_[7] = bf_sts_Bta.STUP_BTA_BTN_BTOFF;
   _root.Av_Mult_Mc.fc_mcp_BtaBtInfSet(bf_sts_Bta.STUP_BTA_STS_ATRBT,bf_sts_Bta.STUP_BTA_STS_ATRBATT,bf_sts_Bta.STUP_BTA_STS_BATTERY,bf_sts_Bta.STUP_BTA_STS_BTL);
   _root.Av_Mult_Mc.fc_mcp_BtaPlyTimSet(bf_sts_Bta.STUP_BTA_STS_ATRTIME,bf_sts_Bta.STUP_BTA_STS_PLYHOUR,bf_sts_Bta.STUP_BTA_STS_PLYMIN,bf_sts_Bta.STUP_BTA_STS_PLYSEC);
   _root.Av_Mult_Mc.fc_mcp_BtaSpltTtlSet(bf_sts_Bta.STUP_BTA_STS_TRACKNAME,bf_sts_Bta.STUP_BTA_STR_CON,bf_sts_Bta.STUP_BTA_STR_NCN);
   _root.Bta_All_Mc.fc_mcp_BtaAllTimSet(bf_sts_Bta.STUP_BTA_STS_ATRTIME,bf_sts_Bta.STUP_BTA_STS_PLYHOUR,bf_sts_Bta.STUP_BTA_STS_PLYMIN,bf_sts_Bta.STUP_BTA_STS_PLYSEC,bf_sts_Bta.STUP_BTA_STS_ALLHOUR,bf_sts_Bta.STUP_BTA_STS_ALLMIN,bf_sts_Bta.STUP_BTA_STS_ALLSEC);
   _root.Bta_All_Mc.fc_mcp_BtaTrkDevSet(bf_sts_Bta.STUP_BTA_STS_ATRTRK,bf_sts_Bta.STUP_BTA_STS_TRACKNO,bf_sts_Bta.STUP_BTA_STS_TRACKALL,bf_sts_Bta.STUP_BTA_STS_TRACKNAME,bf_sts_Bta.STUP_BTA_STS_RPT,bf_sts_Bta.STUP_BTA_STS_RAND);
   _root.Bta_All_Mc.fc_mcp_BtaLstInfSet(bf_sts_Bta.STUP_BTA_STS_LSTSIZ,bf_sts_Bta.STUP_BTA_STS_LSTOFS,bf_sts_Bta.STUP_BTA_STS_LSTBAR,bf_sts_Bta.STUP_BTA_STS_CURMOD,_loc6_,_loc3_,_loc4_,_loc5_);
   _root.Bta_All_Mc.fc_mcp_BtaPlyTtlSet(bf_sts_Bta.STUP_BTA_STS_ATRABM,bf_sts_Bta.STUP_BTA_STS_ATRTTL,bf_sts_Bta.STUP_BTA_STS_ATRART);
   _root.Bta_All_Mc.fc_mcp_BtaConSet(bf_sts_Bta.STUP_BTA_STS_CON,bf_sts_Bta.STUP_BTA_STR_CON);
   if(bf_sts_Bta.STUP_BTA_STS_ATRIMG == DRW_STSATR_CLR)
   {
      _root.Av_Mult_Mc.img_mc.gotoAndStop(IMG_FRAME_NON);
   }
   else
   {
      _root.Av_Mult_Mc.img_mc.gotoAndStop(IMG_FRAME_BTA);
   }
   fc_com_BtaUpdStsStr();
   if(_root.ons == ON)
   {
      fc_com_OnsSetStsBta();
   }
}
function fc_com_BtaUpdStsStr()
{
   _root.Bta_All_Mc.btn_setting_mc.btn_text.text = bf_sts_Bta.STUP_BTA_STR_SET;
   _root.Bta_All_Mc.btn_tracks_mc.btn_text.text = bf_sts_Bta.STUP_BTA_STR_TRK;
   _root.Bta_All_Mc.non_text.text = bf_sts_Bta.STUP_BTA_STR_NCN;
   if(bf_sts_Bta.STUP_BTA_BTN_ABMDN != DRW_BTNATR_NONE && bf_sts_Bta.STUP_BTA_BTN_ABMUP != DRW_BTNATR_NONE)
   {
      _root.Av_Mult_Mc.bta_folder_text.text = bf_sts_Bta.STUP_BTA_STR_FLD;
      _root.Av_Mult_Mc.icon_album_mc.gotoAndStop(2);
   }
   else
   {
      _root.Av_Mult_Mc.bta_folder_text.text = "";
      _root.Av_Mult_Mc.icon_album_mc.gotoAndStop(1);
   }
   if(Number(bf_sts_com.STUP_COM_DSPLNG) == M_SET_LNG_POL)
   {
      _root.Bta_All_Mc.btn_search_mc.mullan_mc.gotoAndStop(2);
      _root.Bta_All_Mc.btn_search_mc.btn_text.text = "";
   }
   else
   {
      _root.Bta_All_Mc.btn_search_mc.mullan_mc.gotoAndStop(1);
      _root.Bta_All_Mc.btn_search_mc.btn_text.text = bf_sts_Bta.STUP_BTA_STR_SRH;
   }
}
function fc_com_BtaBtnColUpd()
{
   _root.bta_btn_search = fc_com_SkinClrBtnUpd(_root.bta_btn_search,_root.Bta_All_Mc.SkinChg_search_mc,Number(bf_sts_Bta.STUP_BTA_BTN_SELECT));
   _root.bta_btn_tracks = fc_com_SkinClrBtnUpd(_root.bta_btn_tracks,_root.Bta_All_Mc.SkinChg_tracks_mc,Number(bf_sts_Bta.STUP_BTA_BTN_TRK));
   _root.bta_btn_src1 = fc_com_SkinClrScrBtnUpd(_root.bta_btn_src1,_root.Bta_All_Mc.SkinChg_AbmScr_mc,Number(bf_sts_Bta.STUP_BTA_BTN_ABMSCR));
   _root.bta_btn_src2 = fc_com_SkinClrScrBtnUpd(_root.bta_btn_src2,_root.Bta_All_Mc.SkinChg_TtlScr_mc,Number(bf_sts_Bta.STUP_BTA_BTN_TRKSCR));
   _root.bta_btn_src3 = fc_com_SkinClrScrBtnUpd(_root.bta_btn_src3,_root.Bta_All_Mc.SkinChg_ArtScr_mc,Number(bf_sts_Bta.STUP_BTA_BTN_ARTSCR));
}
if(this.nCurrentDispMode == this.N_MODE_NV)
{
   this.Av_Mult_Mc._x = this.N_MULTX_NV;
   this.Bta_All_Mc._x = this.N_FULLX_NV;
}
else if(this.nCurrentDispMode == this.N_MODE_MULT)
{
   this.Av_Mult_Mc._x = this.N_MULTX_MULT;
   this.Bta_All_Mc._x = this.N_FULLX_MULT;
   _root.Av_Mult_Mc.Pat_AvDisp_132x50_Mc._x = 58;
   _root.Av_Mult_Mc.Pat_AvDisp2_132x50_Mc._x = -1000;
}
else
{
   this.Av_Mult_Mc._x = this.N_MULTX_AV;
   this.Bta_All_Mc._x = this.N_FULLX_AV;
   _root.Av_Mult_Mc.Pat_AvDisp_132x50_Mc._x = -1000;
   _root.Av_Mult_Mc.Pat_AvDisp2_132x50_Mc._x = 58;
}
_root.Av_Mult_Mc.time_mc._y = N_TIME_POS_Y;
