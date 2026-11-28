function fc_com_UsvSetTtlHdlr()
{
   _root.Av_Mult_Mc.btn_UsvTrkUp_mc.onPress = fc_btn_UsvTrkUpPressHdlr;
   _root.Av_Mult_Mc.btn_UsvTrkUp_mc.onRelease = fc_btn_UsvTrkUpReleaseHdlr;
   _root.Av_Mult_Mc.btn_UsvTrkUp_mc.onReleaseOutside = fc_btn_UsvTrkUpReleaseHdlr;
   _root.Av_Mult_Mc.btn_UsvTrkUp_mc.tdn = OFF;
   _root.Av_Mult_Mc.btn_UsvTrkDn_mc.onPress = fc_btn_UsvTrkDnPressHdlr;
   _root.Av_Mult_Mc.btn_UsvTrkDn_mc.onRelease = fc_btn_UsvTrkDnReleaseHdlr;
   _root.Av_Mult_Mc.btn_UsvTrkDn_mc.onReleaseOutside = fc_btn_UsvTrkDnReleaseHdlr;
   _root.Av_Mult_Mc.btn_UsvTrkDn_mc.tdn = OFF;
   _root.Av_Mult_Mc.btn_UsvFwdUp_mc.onPress = fc_btn_UsvFldUpPressHdlr;
   _root.Av_Mult_Mc.btn_UsvFwdUp_mc.onRelease = fc_btn_UsvFldUpReleaseHdlr;
   _root.Av_Mult_Mc.btn_UsvFwdUp_mc.onReleaseOutside = fc_btn_UsvFldUpReleaseHdlr;
   _root.Av_Mult_Mc.btn_UsvFwdUp_mc.tdn = OFF;
   _root.Av_Mult_Mc.btn_UsvRwdDn_mc.onPress = fc_btn_UsvFldDnPressHdlr;
   _root.Av_Mult_Mc.btn_UsvRwdDn_mc.onRelease = fc_btn_UsvFldDnReleaseHdlr;
   _root.Av_Mult_Mc.btn_UsvRwdDn_mc.onReleaseOutside = fc_btn_UsvFldDnReleaseHdlr;
   _root.Av_Mult_Mc.btn_UsvRwdDn_mc.tdn = OFF;
   _root.Av_Mult_Mc.btn_play_mc.onPress = fc_btn_UsvPlyPressHdlr;
   _root.Av_Mult_Mc.btn_play_mc.onRelease = fc_btn_UsvPlyReleaseHdlr;
   _root.Av_Mult_Mc.btn_play_mc.onReleaseOutside = fc_btn_UsvPlyReleaseHdlr;
   _root.Av_Mult_Mc.btn_play_mc.tdn = OFF;
   _root.Av_Mult_Mc.btn_stop_mc.onPress = fc_btn_UsvStpPressHdlr;
   _root.Av_Mult_Mc.btn_stop_mc.onRelease = fc_btn_UsvStpReleaseHdlr;
   _root.Av_Mult_Mc.btn_stop_mc.onReleaseOutside = fc_btn_UsvStpReleaseHdlr;
   _root.Av_Mult_Mc.btn_stop_mc.tdn = OFF;
   _root.Usv_All_Mc.btn_sel_mc.onPress = fc_btn_UsvSrhPressHdlr;
   _root.Usv_All_Mc.btn_sel_mc.onRelease = fc_btn_UsvSrhReleaseHdlr;
   _root.Usv_All_Mc.btn_sel_mc.onReleaseOutside = fc_btn_UsvSrhReleaseHdlr;
   _root.Usv_All_Mc.btn_sel_mc.tdn = OFF;
   _root.Usv_All_Mc.btn_music_mc.onPress = fc_btn_UsvMscPressHdlr;
   _root.Usv_All_Mc.btn_music_mc.onRelease = fc_btn_UsvMscReleaseHdlr;
   _root.Usv_All_Mc.btn_music_mc.onReleaseOutside = fc_btn_UsvMscReleaseHdlr;
   _root.Usv_All_Mc.btn_music_mc.tdn = OFF;
   _root.Usv_All_Mc.btn_prefence_mc.onPress = fc_btn_UsvSetPressHdlr;
   _root.Usv_All_Mc.btn_prefence_mc.onRelease = fc_btn_UsvSetReleaseHdlr;
   _root.Usv_All_Mc.btn_prefence_mc.onReleaseOutside = fc_btn_UsvSetReleaseHdlr;
   _root.Usv_All_Mc.btn_prefence_mc.tdn = OFF;
   _root.Usv_All_Mc.btn_dttlscr_mc.onPress = fc_btn_UsvAbmScrPressHdlr;
   _root.Usv_All_Mc.btn_dttlscr_mc.onRelease = fc_btn_UsvAbmScrReleaseHdlr;
   _root.Usv_All_Mc.btn_dttlscr_mc.onReleaseOutside = fc_btn_UsvAbmScrReleaseHdlr;
   _root.Usv_All_Mc.btn_dttlscr_mc.tdn = OFF;
   _root.Usv_All_Mc.btn_tttlscr_mc.onPress = fc_btn_UsvTtlScrPressHdlr;
   _root.Usv_All_Mc.btn_tttlscr_mc.onRelease = fc_btn_UsvTtlScrReleaseHdlr;
   _root.Usv_All_Mc.btn_tttlscr_mc.onReleaseOutside = fc_btn_UsvTtlScrReleaseHdlr;
   _root.Usv_All_Mc.btn_tttlscr_mc.tdn = OFF;
   _root.Usv_All_Mc.btn_artscr_mc.onPress = fc_btn_UsvArtScrPressHdlr;
   _root.Usv_All_Mc.btn_artscr_mc.onRelease = fc_btn_UsvArtScrReleaseHdlr;
   _root.Usv_All_Mc.btn_artscr_mc.onReleaseOutside = fc_btn_UsvArtScrReleaseHdlr;
   _root.Usv_All_Mc.btn_artscr_mc.tdn = OFF;
   _root.Usv_All_Mc.btn_SmlWin_mc.onPress = fc_btn_UsvSmlWinPressHdlr;
   _root.Av_Mult_Mc.btn_MdlWin_mc.onPress = fc_btn_UsvMdlWinPressHdlr;
}
function fc_com_UsvDelTtlHdlr()
{
   _root.tsw_inp = null;
   delete _root.Av_Mult_Mc.btn_UsvTrkUp_mc.onPress;
   delete _root.Av_Mult_Mc.btn_UsvTrkUp_mc.onRelease;
   delete _root.Av_Mult_Mc.btn_UsvTrkUp_mc.onReleaseOutside;
   delete _root.Av_Mult_Mc.btn_UsvTrkDn_mc.onPress;
   delete _root.Av_Mult_Mc.btn_UsvTrkDn_mc.onRelease;
   delete _root.Av_Mult_Mc.btn_UsvTrkDn_mc.onReleaseOutside;
   delete _root.Av_Mult_Mc.btn_UsvFwdUp_mc.onPress;
   delete _root.Av_Mult_Mc.btn_UsvFwdUp_mc.onRelease;
   delete _root.Av_Mult_Mc.btn_UsvFwdUp_mc.onReleaseOutside;
   delete _root.Av_Mult_Mc.btn_UsvRwdDn_mc.onPress;
   delete _root.Av_Mult_Mc.btn_UsvRwdDn_mc.onRelease;
   delete _root.Av_Mult_Mc.btn_UsvRwdDn_mc.onReleaseOutside;
   delete _root.Av_Mult_Mc.btn_play_mc.onPress;
   delete _root.Av_Mult_Mc.btn_play_mc.onRelease;
   delete _root.Av_Mult_Mc.btn_play_mc.onReleaseOutside;
   delete _root.Av_Mult_Mc.btn_stop_mc.onPress;
   delete _root.Av_Mult_Mc.btn_stop_mc.onRelease;
   delete _root.Av_Mult_Mc.btn_stop_mc.onReleaseOutside;
   delete _root.Usv_All_Mc.btn_sel_mc.onPress;
   delete _root.Usv_All_Mc.btn_sel_mc.onRelease;
   delete _root.Usv_All_Mc.btn_sel_mc.onReleaseOutside;
   delete _root.Usv_All_Mc.btn_music_mc.onPress;
   delete _root.Usv_All_Mc.btn_music_mc.onRelease;
   delete _root.Usv_All_Mc.btn_music_mc.onReleaseOutside;
   delete _root.Usv_All_Mc.btn_prefence_mc.onPress;
   delete _root.Usv_All_Mc.btn_prefence_mc.onRelease;
   delete _root.Usv_All_Mc.btn_prefence_mc.onReleaseOutside;
   delete _root.Usv_All_Mc.btn_dttlscr_mc.onPress;
   delete _root.Usv_All_Mc.btn_dttlscr_mc.onRelease;
   delete _root.Usv_All_Mc.btn_dttlscr_mc.onReleaseOutside;
   delete _root.Usv_All_Mc.btn_tttlscr_mc.onPress;
   delete _root.Usv_All_Mc.btn_tttlscr_mc.onRelease;
   delete _root.Usv_All_Mc.btn_tttlscr_mc.onReleaseOutside;
   delete _root.Usv_All_Mc.btn_artscr_mc.onPress;
   delete _root.Usv_All_Mc.btn_artscr_mc.onRelease;
   delete _root.Usv_All_Mc.btn_artscr_mc.onReleaseOutside;
   delete _root.Av_Mult_Mc.btn_MdlWin_mc.onPress;
}
function fc_com_UsvSetLstHdlr()
{
   _root.Av_Mult_Mc.btn_UsvTrkUp_mc.onPress = fc_btn_UsvTrkUpPressHdlr;
   _root.Av_Mult_Mc.btn_UsvTrkUp_mc.onRelease = fc_btn_UsvTrkUpReleaseHdlr;
   _root.Av_Mult_Mc.btn_UsvTrkUp_mc.onReleaseOutside = fc_btn_UsvTrkUpReleaseHdlr;
   _root.Av_Mult_Mc.btn_UsvTrkUp_mc.tdn = OFF;
   _root.Av_Mult_Mc.btn_UsvTrkDn_mc.onPress = fc_btn_UsvTrkDnPressHdlr;
   _root.Av_Mult_Mc.btn_UsvTrkDn_mc.onRelease = fc_btn_UsvTrkDnReleaseHdlr;
   _root.Av_Mult_Mc.btn_UsvTrkDn_mc.onReleaseOutside = fc_btn_UsvTrkDnReleaseHdlr;
   _root.Av_Mult_Mc.btn_UsvTrkDn_mc.tdn = OFF;
   _root.Av_Mult_Mc.btn_UsvFwdUp_mc.onPress = fc_btn_UsvFldUpPressHdlr;
   _root.Av_Mult_Mc.btn_UsvFwdUp_mc.onRelease = fc_btn_UsvFldUpReleaseHdlr;
   _root.Av_Mult_Mc.btn_UsvFwdUp_mc.onReleaseOutside = fc_btn_UsvFldUpReleaseHdlr;
   _root.Av_Mult_Mc.btn_UsvFwdUp_mc.tdn = OFF;
   _root.Av_Mult_Mc.btn_UsvRwdDn_mc.onPress = fc_btn_UsvFldDnPressHdlr;
   _root.Av_Mult_Mc.btn_UsvRwdDn_mc.onRelease = fc_btn_UsvFldDnReleaseHdlr;
   _root.Av_Mult_Mc.btn_UsvRwdDn_mc.onReleaseOutside = fc_btn_UsvFldDnReleaseHdlr;
   _root.Av_Mult_Mc.btn_UsvRwdDn_mc.tdn = OFF;
   _root.Av_Mult_Mc.btn_play_mc.onPress = fc_btn_UsvPlyPressHdlr;
   _root.Av_Mult_Mc.btn_play_mc.onRelease = fc_btn_UsvPlyReleaseHdlr;
   _root.Av_Mult_Mc.btn_play_mc.onReleaseOutside = fc_btn_UsvPlyReleaseHdlr;
   _root.Av_Mult_Mc.btn_play_mc.tdn = OFF;
   _root.Av_Mult_Mc.btn_stop_mc.onPress = fc_btn_UsvStpPressHdlr;
   _root.Av_Mult_Mc.btn_stop_mc.onRelease = fc_btn_UsvStpReleaseHdlr;
   _root.Av_Mult_Mc.btn_stop_mc.onReleaseOutside = fc_btn_UsvStpReleaseHdlr;
   _root.Av_Mult_Mc.btn_stop_mc.tdn = OFF;
   _root.Usv_All_Mc.btn_listup_mc.onPress = fc_btn_UsvLstUpPressHdlr;
   _root.Usv_All_Mc.btn_listup_mc.onRelease = fc_btn_UsvLstUpReleaseHdlr;
   _root.Usv_All_Mc.btn_listup_mc.onReleaseOutside = fc_btn_UsvLstUpReleaseHdlr;
   _root.Usv_All_Mc.btn_listup_mc.tdn = OFF;
   _root.Usv_All_Mc.btn_listdwn_mc.onPress = fc_btn_UsvLstDnPressHdlr;
   _root.Usv_All_Mc.btn_listdwn_mc.onRelease = fc_btn_UsvLstDnReleaseHdlr;
   _root.Usv_All_Mc.btn_listdwn_mc.onReleaseOutside = fc_btn_UsvLstDnReleaseHdlr;
   _root.Usv_All_Mc.btn_listdwn_mc.tdn = OFF;
   _root.Usv_All_Mc.btn_lst1_mc.onPress = fc_btn_UsvLst1PressHdlr;
   _root.Usv_All_Mc.btn_lst1_mc.onRelease = fc_btn_UsvLst1ReleaseHdlr;
   _root.Usv_All_Mc.btn_lst1_mc.onReleaseOutside = fc_btn_UsvLst1ReleaseHdlr;
   _root.Usv_All_Mc.btn_lst1_mc.tdn = OFF;
   _root.Usv_All_Mc.btn_lst2_mc.onPress = fc_btn_UsvLst2PressHdlr;
   _root.Usv_All_Mc.btn_lst2_mc.onRelease = fc_btn_UsvLst2ReleaseHdlr;
   _root.Usv_All_Mc.btn_lst2_mc.onReleaseOutside = fc_btn_UsvLst2ReleaseHdlr;
   _root.Usv_All_Mc.btn_lst2_mc.tdn = OFF;
   _root.Usv_All_Mc.btn_lst3_mc.onPress = fc_btn_UsvLst3PressHdlr;
   _root.Usv_All_Mc.btn_lst3_mc.onRelease = fc_btn_UsvLst3ReleaseHdlr;
   _root.Usv_All_Mc.btn_lst3_mc.onReleaseOutside = fc_btn_UsvLst3ReleaseHdlr;
   _root.Usv_All_Mc.btn_lst3_mc.tdn = OFF;
   _root.Usv_All_Mc.btn_lst4_mc.onPress = fc_btn_UsvLst4PressHdlr;
   _root.Usv_All_Mc.btn_lst4_mc.onRelease = fc_btn_UsvLst4ReleaseHdlr;
   _root.Usv_All_Mc.btn_lst4_mc.onReleaseOutside = fc_btn_UsvLst4ReleaseHdlr;
   _root.Usv_All_Mc.btn_lst4_mc.tdn = OFF;
   _root.Usv_All_Mc.btn_lst5_mc.onPress = fc_btn_UsvLst5PressHdlr;
   _root.Usv_All_Mc.btn_lst5_mc.onRelease = fc_btn_UsvLst5ReleaseHdlr;
   _root.Usv_All_Mc.btn_lst5_mc.onReleaseOutside = fc_btn_UsvLst5ReleaseHdlr;
   _root.Usv_All_Mc.btn_lst5_mc.tdn = OFF;
   _root.Usv_All_Mc.btn_lst6_mc.onPress = fc_btn_UsvLst6PressHdlr;
   _root.Usv_All_Mc.btn_lst6_mc.onRelease = fc_btn_UsvLst6ReleaseHdlr;
   _root.Usv_All_Mc.btn_lst6_mc.onReleaseOutside = fc_btn_UsvLst6ReleaseHdlr;
   _root.Usv_All_Mc.btn_lst6_mc.tdn = OFF;
   _root.Usv_All_Mc.btn_back_mc.onPress = fc_btn_UsvBckPressHdlr;
   _root.Usv_All_Mc.btn_back_mc.onRelease = fc_btn_UsvBckReleaseHdlr;
   _root.Usv_All_Mc.btn_back_mc.onReleaseOutside = fc_btn_UsvBckReleaseHdlr;
   _root.Usv_All_Mc.btn_back_mc.tdn = OFF;
   _root.Usv_All_Mc.ScrollBar_Mc.onPress = fc_btn_NonPressHdlr;
   _root.Usv_All_Mc.ind_scrlbase_mc.onPress = fc_btn_UsvSbrPressHdlr;
   _root.Av_Mult_Mc.btn_MdlWin_mc.onPress = fc_btn_UsvSmlWinPressHdlr;
}
function fc_com_UsvDelLstHdlr()
{
   _root.tsw_inp = null;
   delete _root.Av_Mult_Mc.btn_UsvTrkUp_mc.onPress;
   delete _root.Av_Mult_Mc.btn_UsvTrkUp_mc.onRelease;
   delete _root.Av_Mult_Mc.btn_UsvTrkUp_mc.onReleaseOutside;
   delete _root.Av_Mult_Mc.btn_UsvTrkDn_mc.onPress;
   delete _root.Av_Mult_Mc.btn_UsvTrkDn_mc.onRelease;
   delete _root.Av_Mult_Mc.btn_UsvTrkDn_mc.onReleaseOutside;
   delete _root.Av_Mult_Mc.btn_UsvFwdUp_mc.onPress;
   delete _root.Av_Mult_Mc.btn_UsvFwdUp_mc.onRelease;
   delete _root.Av_Mult_Mc.btn_UsvFwdUp_mc.onReleaseOutside;
   delete _root.Av_Mult_Mc.btn_UsvRwdDn_mc.onPress;
   delete _root.Av_Mult_Mc.btn_UsvRwdDn_mc.onRelease;
   delete _root.Av_Mult_Mc.btn_UsvRwdDn_mc.onReleaseOutside;
   delete _root.Av_Mult_Mc.btn_play_mc.onPress;
   delete _root.Av_Mult_Mc.btn_play_mc.onRelease;
   delete _root.Av_Mult_Mc.btn_play_mc.onReleaseOutside;
   delete _root.Av_Mult_Mc.btn_stop_mc.onPress;
   delete _root.Av_Mult_Mc.btn_stop_mc.onRelease;
   delete _root.Av_Mult_Mc.btn_stop_mc.onReleaseOutside;
   delete _root.Usv_All_Mc.btn_listup_mc.onPress;
   delete _root.Usv_All_Mc.btn_listup_mc.onRelease;
   delete _root.Usv_All_Mc.btn_listup_mc.onReleaseOutside;
   delete _root.Usv_All_Mc.btn_listdwn_mc.onPress;
   delete _root.Usv_All_Mc.btn_listdwn_mc.onRelease;
   delete _root.Usv_All_Mc.btn_listdwn_mc.onReleaseOutside;
   delete _root.Usv_All_Mc.btn_lst1_mc.onPress;
   delete _root.Usv_All_Mc.btn_lst1_mc.onRelease;
   delete _root.Usv_All_Mc.btn_lst1_mc.onReleaseOutside;
   delete _root.Usv_All_Mc.btn_lst2_mc.onPress;
   delete _root.Usv_All_Mc.btn_lst2_mc.onRelease;
   delete _root.Usv_All_Mc.btn_lst2_mc.onReleaseOutside;
   delete _root.Usv_All_Mc.btn_lst3_mc.onPress;
   delete _root.Usv_All_Mc.btn_lst3_mc.onRelease;
   delete _root.Usv_All_Mc.btn_lst3_mc.onReleaseOutside;
   delete _root.Usv_All_Mc.btn_lst4_mc.onPress;
   delete _root.Usv_All_Mc.btn_lst4_mc.onRelease;
   delete _root.Usv_All_Mc.btn_lst4_mc.onReleaseOutside;
   delete _root.Usv_All_Mc.btn_lst5_mc.onPress;
   delete _root.Usv_All_Mc.btn_lst5_mc.onRelease;
   delete _root.Usv_All_Mc.btn_lst5_mc.onReleaseOutside;
   delete _root.Usv_All_Mc.btn_lst6_mc.onPress;
   delete _root.Usv_All_Mc.btn_lst6_mc.onRelease;
   delete _root.Usv_All_Mc.btn_lst6_mc.onReleaseOutside;
   delete _root.Usv_All_Mc.btn_back_mc.onPress;
   delete _root.Usv_All_Mc.btn_back_mc.onRelease;
   delete _root.Usv_All_Mc.btn_back_mc.onReleaseOutside;
   delete _root.Usv_All_Mc.ScrollBar_Mc.onPress;
   delete _root.Usv_All_Mc.ind_scrlbase_mc.onPress;
   delete _root.Av_Mult_Mc.btn_MdlWin_mc.onPress;
}
function fc_com_UsvUpdSts()
{
   var _loc3_;
   var _loc11_;
   var _loc5_;
   var _loc12_ = new Array();
   var _loc8_ = new Array();
   var _loc9_ = new Array();
   var _loc10_ = new Array();
   var _loc4_ = new Array();
   var _loc6_ = new Array();
   var _loc7_ = new Array();
   _loc10_ = new Array();
   var _loc13_ = [0,18,26,35,43,52];
   var _loc15_ = [224,204,196,187,179,170];
   var _loc14_ = [5,24,32,41,49,58];
   _loc12_[0] = bf_sts_Usv.STUP_USV_STS_LSTTTL1;
   _loc12_[1] = bf_sts_Usv.STUP_USV_STS_LSTTTL2;
   _loc12_[2] = bf_sts_Usv.STUP_USV_STS_LSTTTL3;
   _loc12_[3] = bf_sts_Usv.STUP_USV_STS_LSTTTL4;
   _loc12_[4] = bf_sts_Usv.STUP_USV_STS_LSTTTL5;
   _loc12_[5] = bf_sts_Usv.STUP_USV_STS_LSTTTL6;
   _loc8_[0] = bf_sts_Usv.STUP_USV_STS_LSTNUM1;
   _loc8_[1] = bf_sts_Usv.STUP_USV_STS_LSTNUM2;
   _loc8_[2] = bf_sts_Usv.STUP_USV_STS_LSTNUM3;
   _loc8_[3] = bf_sts_Usv.STUP_USV_STS_LSTNUM4;
   _loc8_[4] = bf_sts_Usv.STUP_USV_STS_LSTNUM5;
   _loc8_[5] = bf_sts_Usv.STUP_USV_STS_LSTNUM6;
   _loc9_[0] = bf_sts_Usv.STUP_USV_BTN_LSTSEL1;
   _loc9_[1] = bf_sts_Usv.STUP_USV_BTN_LSTSEL2;
   _loc9_[2] = bf_sts_Usv.STUP_USV_BTN_LSTSEL3;
   _loc9_[3] = bf_sts_Usv.STUP_USV_BTN_LSTSEL4;
   _loc9_[4] = bf_sts_Usv.STUP_USV_BTN_LSTSEL5;
   _loc9_[5] = bf_sts_Usv.STUP_USV_BTN_LSTSEL6;
   _loc10_[0] = bf_sts_Usv.STUP_USV_STS_LSTTYP1;
   _loc10_[1] = bf_sts_Usv.STUP_USV_STS_LSTTYP2;
   _loc10_[2] = bf_sts_Usv.STUP_USV_STS_LSTTYP3;
   _loc10_[3] = bf_sts_Usv.STUP_USV_STS_LSTTYP4;
   _loc10_[4] = bf_sts_Usv.STUP_USV_STS_LSTTYP5;
   _loc10_[5] = bf_sts_Usv.STUP_USV_STS_LSTTYP6;
   _loc4_[0] = _root.Usv_All_Mc.btn_lst1_mc;
   _loc4_[1] = _root.Usv_All_Mc.btn_lst2_mc;
   _loc4_[2] = _root.Usv_All_Mc.btn_lst3_mc;
   _loc4_[3] = _root.Usv_All_Mc.btn_lst4_mc;
   _loc4_[4] = _root.Usv_All_Mc.btn_lst5_mc;
   _loc4_[5] = _root.Usv_All_Mc.btn_lst6_mc;
   _loc6_[0] = _root.Usv_All_Mc.ind_folder1;
   _loc6_[1] = _root.Usv_All_Mc.ind_folder2;
   _loc6_[2] = _root.Usv_All_Mc.ind_folder3;
   _loc6_[3] = _root.Usv_All_Mc.ind_folder4;
   _loc6_[4] = _root.Usv_All_Mc.ind_folder5;
   _loc6_[5] = _root.Usv_All_Mc.ind_folder6;
   _loc7_[0] = _root.Usv_All_Mc.SkinChg_lst1_mc;
   _loc7_[1] = _root.Usv_All_Mc.SkinChg_lst2_mc;
   _loc7_[2] = _root.Usv_All_Mc.SkinChg_lst3_mc;
   _loc7_[3] = _root.Usv_All_Mc.SkinChg_lst4_mc;
   _loc7_[4] = _root.Usv_All_Mc.SkinChg_lst5_mc;
   _loc7_[5] = _root.Usv_All_Mc.SkinChg_lst6_mc;
   _loc11_ = M_LST_UPDATE_OK;
   _loc3_ = 0;
   while(_loc3_ < M_LST_NUM)
   {
      if(_root.tsw_inp == _loc4_[_loc3_])
      {
         _loc11_ = M_LST_UPDATE_NG;
         break;
      }
      _loc3_ = _loc3_ + 1;
   }
   fc_com_SetBtn(_root.Av_Mult_Mc.btn_UsvTrkUp_mc,Number(bf_sts_Usv.STUP_USV_BTN_TRKUP));
   fc_com_SetBtn(_root.Av_Mult_Mc.btn_UsvTrkDn_mc,Number(bf_sts_Usv.STUP_USV_BTN_TRKDN));
   fc_com_SetBtn(_root.Av_Mult_Mc.btn_UsvFwdUp_mc,Number(bf_sts_Usv.STUP_USV_BTN_FLDUP));
   fc_com_SetBtn(_root.Av_Mult_Mc.btn_UsvRwdDn_mc,Number(bf_sts_Usv.STUP_USV_BTN_FLDDN));
   fc_com_SetBtn(_root.Av_Mult_Mc.btn_play_mc,Number(bf_sts_Usv.STUP_USV_BTN_PLAY));
   fc_com_SetBtn(_root.Av_Mult_Mc.btn_stop_mc,Number(bf_sts_Usv.STUP_USV_BTN_STOP));
   if(_loc11_ == M_LST_UPDATE_OK)
   {
      fc_com_SetBtn(_root.Usv_All_Mc.btn_listup_mc,Number(bf_sts_Usv.STUP_USV_BTN_LSTUP));
      if(Number(bf_sts_Usv.STUP_USV_BTN_LSTUP) == DRW_BTNATR_NONE)
      {
         _root.Usv_All_Mc.SkinChg_listup_mc.gotoAndStop(1);
      }
      else
      {
         _root.Usv_All_Mc.SkinChg_listup_mc.gotoAndStop(2);
      }
   }
   if(_loc11_ == M_LST_UPDATE_OK)
   {
      fc_com_SetBtn(_root.Usv_All_Mc.btn_listdwn_mc,Number(bf_sts_Usv.STUP_USV_BTN_LSTDN));
      if(Number(bf_sts_Usv.STUP_USV_BTN_LSTDN) == DRW_BTNATR_NONE)
      {
         _root.Usv_All_Mc.SkinChg_listdn_mc.gotoAndStop(1);
      }
      else
      {
         _root.Usv_All_Mc.SkinChg_listdn_mc.gotoAndStop(2);
      }
   }
   fc_com_SetBtn(_root.Usv_All_Mc.btn_sel_mc,Number(bf_sts_Usv.STUP_USV_BTN_SEARCH));
   fc_com_SetBtn(_root.Usv_All_Mc.btn_music_mc,Number(bf_sts_Usv.STUP_USV_BTN_MUSIC));
   fc_com_SetBtn(_root.Usv_All_Mc.btn_prefence_mc,Number(bf_sts_Usv.STUP_USV_BTN_SETTING));
   fc_com_SetBtn(_root.Usv_All_Mc.btn_dttlscr_mc,Number(bf_sts_Usv.STUP_USV_BTN_ABMSCR));
   fc_com_SetBtn(_root.Usv_All_Mc.btn_tttlscr_mc,Number(bf_sts_Usv.STUP_USV_BTN_TTLSCR));
   fc_com_SetBtn(_root.Usv_All_Mc.btn_artscr_mc,Number(bf_sts_Usv.STUP_USV_BTN_ARTSCR));
   fc_com_SetBtn(_root.Usv_All_Mc.btn_back_mc,Number(bf_sts_Usv.STUP_USV_BTN_BACK));
   if(_loc11_ == M_LST_UPDATE_OK)
   {
      _root.usv_listup_mc = fc_com_SkinClrBtnUpd(_root.usv_listup_mc,_root.Usv_All_Mc.SkinChg_listup_mc,Number(bf_sts_Usv.STUP_USV_BTN_LSTUP));
   }
   if(_loc11_ == M_LST_UPDATE_OK)
   {
      _root.usv_listdwn_mc = fc_com_SkinClrBtnUpd(_root.usv_listdwn_mc,_root.Usv_All_Mc.SkinChg_listdwn_mc,Number(bf_sts_Usv.STUP_USV_BTN_LSTDN));
   }
   _root.usv_stop_mc = fc_com_SkinClrBtnUpd(_root.usv_stop_mc,_root.Av_Mult_Mc.SkinChgstop_mc,Number(bf_sts_Usv.STUP_USV_BTN_STOP));
   fc_com_UsvSetTrk();
   fc_com_UsvSetTim();
   switch(Number(bf_sts_Usv.STUP_USV_STS_RPT))
   {
      case 1:
         _root.Usv_All_Mc.repeat_mc.gotoAndStop(RPT_FRM_FILE);
         break;
      case 2:
         _root.Usv_All_Mc.repeat_mc.gotoAndStop(RPT_FRM_FOLD);
         break;
      case 0:
      default:
         _root.Usv_All_Mc.repeat_mc.gotoAndStop(RPT_FRM_OFF);
   }
   switch(Number(bf_sts_Usv.STUP_USV_STS_RAND))
   {
      case 1:
         _root.Usv_All_Mc.random_mc.gotoAndStop(RAND_FRM_FOLD);
         break;
      case 2:
         _root.Usv_All_Mc.random_mc.gotoAndStop(RAND_FRM_ALL);
         break;
      case 0:
      default:
         _root.Usv_All_Mc.random_mc.gotoAndStop(RAND_FRM_OFF);
   }
   if(this.nCurrentDispMode == this.N_MODE_MULT)
   {
      _root.Av_Mult_Mc.split_usv_file.text = bf_sts_Usv.STUP_USV_STS_FILTXT;
      _root.Usv_All_Mc.FileName_text.text = "";
   }
   else
   {
      _root.Av_Mult_Mc.split_usv_file.text = "";
      _root.Usv_All_Mc.FileName_text.text = bf_sts_Usv.STUP_USV_STS_FILTXT;
   }
   _root.Usv_All_Mc.FolderName_text.text = bf_sts_Usv.STUP_USV_STS_FLDTXT;
   if(_loc11_ == M_LST_UPDATE_OK)
   {
      _loc3_ = 0;
      while(_loc3_ < M_LST_NUM)
      {
         fc_com_SetBtn(_loc4_[_loc3_],Number(_loc9_[_loc3_]));
         _loc4_[_loc3_].list_txt.text = _loc12_[_loc3_];
         _loc4_[_loc3_].num_txt.text = _loc8_[_loc3_] + ".";
         if(Number(_loc9_[_loc3_]) == DRW_BTNATR_NONE)
         {
            _loc7_[_loc3_].gotoAndStop(1);
            _loc6_[_loc3_].gotoAndStop(1);
         }
         else
         {
            _loc7_[_loc3_].gotoAndStop(2);
            if(_loc10_[_loc3_] == AUD_TTL_TYP_FOLD)
            {
               _loc6_[_loc3_].gotoAndStop(2);
               _loc4_[_loc3_].list_txt._x = 30;
               _loc4_[_loc3_].list_txt._width = 198;
               _loc4_[_loc3_].num_txt.text = "";
            }
            else
            {
               _loc6_[_loc3_].gotoAndStop(1);
               _loc5_ = _loc8_[_loc3_].length;
               if(_loc5_ > 5)
               {
                  _loc5_ = 5;
               }
               _loc4_[_loc3_].num_txt._width = _loc13_[_loc5_];
               _loc4_[_loc3_].list_txt._width = _loc15_[_loc5_];
               _loc4_[_loc3_].list_txt._x = _loc14_[_loc5_];
            }
         }
         _loc3_ = _loc3_ + 1;
      }
   }
   if(_loc11_ == M_LST_UPDATE_OK)
   {
      if(Number(bf_sts_Usv.STUP_USV_STS_LSTSIZ) == 0)
      {
         _root.Usv_All_Mc.ind_scrlbase_mc.gotoAndStop(2);
         _root.Usv_All_Mc.ScrollBar_Mc._height = 0;
      }
      else
      {
         _root.Usv_All_Mc.ind_scrlbase_mc.gotoAndStop(1);
         _root.Usv_All_Mc.ScrollBar_Mc._y = 95 + Number(bf_sts_Usv.STUP_USV_STS_LSTOFS);
         _root.Usv_All_Mc.ScrollBar_Mc._height = Number(bf_sts_Usv.STUP_USV_STS_LSTSIZ);
      }
   }
   if(_root.on_anm == ON)
   {
      _root.Usv_All_Mc.btn_SmlWin_mc.gotoAndStop(USV_DSP_FRAME_BLK);
   }
   else
   {
      _root.Usv_All_Mc.btn_SmlWin_mc.gotoAndStop(Number(bf_sts_Usv.STUP_USV_STS_WIND));
   }
   if(_root.on_anm == ON)
   {
      _root.Av_Mult_Mc.btn_MdlWin_mc.gotoAndStop(USV_DSP_FRAME_BLK);
   }
   else
   {
      _root.Av_Mult_Mc.btn_MdlWin_mc.gotoAndStop(Number(bf_sts_Usv.STUP_USV_STS_MIDL));
   }
   _root.Usv_All_Mc.ply_mc.gotoAndStop(Number(bf_sts_Usv.STUP_USV_STS_PLAY) + 1);
   if(Number(bf_sts_com.STUP_COM_DSPLNG) == M_SET_LNG_POL)
   {
      _root.Usv_All_Mc.btn_sel_mc.mullan_mc.gotoAndStop(2);
      _root.Usv_All_Mc.btn_sel_mc.btn_text.text = "";
   }
   else
   {
      _root.Usv_All_Mc.btn_sel_mc.mullan_mc.gotoAndStop(1);
      _root.Usv_All_Mc.btn_sel_mc.btn_text.text = bf_sts_Usv.STUP_USV_STR_BTNSEARCH;
   }
   _root.Usv_All_Mc.btn_music_mc.btn_text.text = bf_sts_Usv.STUP_USV_STR_BTNMUSIC;
   _root.Usv_All_Mc.btn_prefence_mc.btn_text.text = bf_sts_Usv.STUP_USV_STR_BTNSETTING;
   _root.Av_Mult_Mc.folder_text.text = bf_sts_Usv.STUP_USV_STR_DSPFLD;
   if(_root.ons == ON)
   {
      fc_com_OnsSetStsUsv();
   }
}
function fc_com_UsvSetTrk()
{
   var _loc2_;
   var _loc5_;
   var _loc4_;
   var _loc3_;
   var _loc6_;
   if(Number(bf_sts_Usv.STUP_USV_STS_ATRTRK) == DRW_STSATR_CLR)
   {
      _root.Av_Mult_Mc.trk1_mc.gotoAndStop(1);
      _root.Av_Mult_Mc.trk2_mc.gotoAndStop(1);
      _root.Av_Mult_Mc.trk3_mc.gotoAndStop(1);
      _root.Av_Mult_Mc.trk4_mc.gotoAndStop(1);
      _root.Av_Mult_Mc.all1_mc.gotoAndStop(1);
      _root.Av_Mult_Mc.all2_mc.gotoAndStop(1);
      _root.Av_Mult_Mc.all3_mc.gotoAndStop(1);
      _root.Av_Mult_Mc.all4_mc.gotoAndStop(1);
      _root.Av_Mult_Mc.slash.gotoAndStop(1);
      return undefined;
   }
   _loc2_ = Number(bf_sts_Usv.STUP_USV_STS_TRKNUM);
   _loc5_ = _loc2_ / 1000 >> 0;
   _loc4_ = (_loc2_ - _loc5_ * 1000) / 100 >> 0;
   _loc3_ = (_loc2_ - _loc5_ * 1000 - _loc4_ * 100) / 10 >> 0;
   _loc6_ = _loc2_ - _loc5_ * 1000 - _loc4_ * 100 - _loc3_ * 10 >> 0;
   if(_loc2_ >= 1000)
   {
      _root.Av_Mult_Mc.trk1_mc.gotoAndStop(_loc5_ + 2);
      _root.Av_Mult_Mc.trk2_mc.gotoAndStop(_loc4_ + 2);
      _root.Av_Mult_Mc.trk3_mc.gotoAndStop(_loc3_ + 2);
      _root.Av_Mult_Mc.trk4_mc.gotoAndStop(_loc6_ + 2);
   }
   else if(_loc2_ >= 100)
   {
      _root.Av_Mult_Mc.trk1_mc.gotoAndStop(1);
      _root.Av_Mult_Mc.trk2_mc.gotoAndStop(_loc4_ + 2);
      _root.Av_Mult_Mc.trk3_mc.gotoAndStop(_loc3_ + 2);
      _root.Av_Mult_Mc.trk4_mc.gotoAndStop(_loc6_ + 2);
   }
   else if(_loc2_ >= 10)
   {
      _root.Av_Mult_Mc.trk1_mc.gotoAndStop(1);
      _root.Av_Mult_Mc.trk2_mc.gotoAndStop(1);
      _root.Av_Mult_Mc.trk3_mc.gotoAndStop(_loc3_ + 2);
      _root.Av_Mult_Mc.trk4_mc.gotoAndStop(_loc6_ + 2);
   }
   else
   {
      _root.Av_Mult_Mc.trk1_mc.gotoAndStop(1);
      _root.Av_Mult_Mc.trk2_mc.gotoAndStop(1);
      _root.Av_Mult_Mc.trk3_mc.gotoAndStop(1);
      _root.Av_Mult_Mc.trk4_mc.gotoAndStop(_loc6_ + 2);
   }
   _loc2_ = Number(bf_sts_Usv.STUP_USV_STS_TRKCNT);
   _loc5_ = _loc2_ / 1000 >> 0;
   _loc4_ = (_loc2_ - _loc5_ * 1000) / 100 >> 0;
   _loc3_ = (_loc2_ - _loc5_ * 1000 - _loc4_ * 100) / 10 >> 0;
   _loc6_ = _loc2_ - _loc5_ * 1000 - _loc4_ * 100 - _loc3_ * 10 >> 0;
   if(_loc2_ >= 1000)
   {
      _root.Av_Mult_Mc.all1_mc.gotoAndStop(_loc5_ + 2);
      _root.Av_Mult_Mc.all2_mc.gotoAndStop(_loc4_ + 2);
      _root.Av_Mult_Mc.all3_mc.gotoAndStop(_loc3_ + 2);
      _root.Av_Mult_Mc.all4_mc.gotoAndStop(_loc6_ + 2);
   }
   else if(_loc2_ >= 100)
   {
      _root.Av_Mult_Mc.all1_mc.gotoAndStop(_loc4_ + 2);
      _root.Av_Mult_Mc.all2_mc.gotoAndStop(_loc3_ + 2);
      _root.Av_Mult_Mc.all3_mc.gotoAndStop(_loc6_ + 2);
      _root.Av_Mult_Mc.all4_mc.gotoAndStop(1);
   }
   else if(_loc2_ >= 10)
   {
      _root.Av_Mult_Mc.all1_mc.gotoAndStop(_loc3_ + 2);
      _root.Av_Mult_Mc.all2_mc.gotoAndStop(_loc6_ + 2);
      _root.Av_Mult_Mc.all3_mc.gotoAndStop(1);
      _root.Av_Mult_Mc.all4_mc.gotoAndStop(1);
   }
   else
   {
      _root.Av_Mult_Mc.all1_mc.gotoAndStop(_loc6_ + 2);
      _root.Av_Mult_Mc.all2_mc.gotoAndStop(1);
      _root.Av_Mult_Mc.all3_mc.gotoAndStop(1);
      _root.Av_Mult_Mc.all4_mc.gotoAndStop(1);
   }
   _root.Av_Mult_Mc.slash.gotoAndStop(2);
}
function fc_com_UsvSetTim()
{
   var _loc2_;
   var _loc5_;
   var _loc4_;
   var _loc3_;
   if(Number(bf_sts_Usv.STUP_USV_STS_ATRTIME) == DRW_STSATR_CLR)
   {
      _root.Av_Mult_Mc.hourm_mc.gotoAndStop(1);
      _root.Av_Mult_Mc.hour1_mc.gotoAndStop(1);
      _root.Av_Mult_Mc.hour2_mc.gotoAndStop(1);
      _root.Av_Mult_Mc.minm_mc.gotoAndStop(1);
      _root.Av_Mult_Mc.min1_mc.gotoAndStop(1);
      _root.Av_Mult_Mc.min2_mc.gotoAndStop(1);
      _root.Av_Mult_Mc.sec1_mc.gotoAndStop(1);
      _root.Av_Mult_Mc.sec2_mc.gotoAndStop(1);
      _root.Av_Mult_Mc.plyhour_mc.gotoAndStop(1);
      _root.Av_Mult_Mc.plymin_mc.gotoAndStop(1);
      _root.Av_Mult_Mc.plysec_mc.gotoAndStop(1);
      _root.Usv_All_Mc.ply_hour1_mc.gotoAndStop(1);
      _root.Usv_All_Mc.ply_hour2_mc.gotoAndStop(1);
      _root.Usv_All_Mc.ply_min1_mc.gotoAndStop(1);
      _root.Usv_All_Mc.ply_min2_mc.gotoAndStop(1);
      _root.Usv_All_Mc.ply_sec1_mc.gotoAndStop(1);
      _root.Usv_All_Mc.ply_sec2_mc.gotoAndStop(1);
      _root.Usv_All_Mc.plyhour.gotoAndStop(1);
      _root.Usv_All_Mc.plymin.gotoAndStop(1);
      _root.Usv_All_Mc.plysec.gotoAndStop(1);
      _root.Usv_All_Mc.all_hour1_mc.gotoAndStop(1);
      _root.Usv_All_Mc.all_hour2_mc.gotoAndStop(1);
      _root.Usv_All_Mc.all_min1_mc.gotoAndStop(1);
      _root.Usv_All_Mc.all_min2_mc.gotoAndStop(1);
      _root.Usv_All_Mc.all_sec1_mc.gotoAndStop(1);
      _root.Usv_All_Mc.all_sec2_mc.gotoAndStop(1);
      _root.Usv_All_Mc.allhour.gotoAndStop(1);
      _root.Usv_All_Mc.allmin.gotoAndStop(1);
      _root.Usv_All_Mc.allsec.gotoAndStop(1);
      _root.Usv_All_Mc.timebar.gotoAndStop(1);
      return undefined;
   }
   if(bf_sts_Usv.STUP_USV_STS_PLYHOUR == "")
   {
      _root.Av_Mult_Mc.hourm_mc.gotoAndStop(1);
      _root.Av_Mult_Mc.hour1_mc.gotoAndStop(1);
      _root.Av_Mult_Mc.hour2_mc.gotoAndStop(1);
      _root.Av_Mult_Mc.plyhour_mc.gotoAndStop(1);
   }
   else
   {
      if(bf_sts_Usv.STUP_USV_STS_PLYHOUR.substr(0,1) == "-")
      {
         _loc2_ = bf_sts_Usv.STUP_USV_STS_PLYHOUR.substr(1,bf_sts_Usv.STUP_USV_STS_PLYHOUR.length - 1);
         _loc4_ = _loc2_ / 10 >> 0;
         _loc3_ = _loc2_ % 10 >> 0;
         if(_loc2_ >= 10)
         {
            _root.Av_Mult_Mc.hourm_mc.gotoAndStop(12);
            _root.Av_Mult_Mc.hour1_mc.gotoAndStop(_loc4_ + 2);
            _root.Av_Mult_Mc.hour2_mc.gotoAndStop(_loc3_ + 2);
         }
         else
         {
            _root.Av_Mult_Mc.hourm_mc.gotoAndStop(1);
            _root.Av_Mult_Mc.hour1_mc.gotoAndStop(12);
            _root.Av_Mult_Mc.hour2_mc.gotoAndStop(_loc3_ + 2);
         }
      }
      else
      {
         _loc2_ = Number(bf_sts_Usv.STUP_USV_STS_PLYHOUR);
         _loc4_ = _loc2_ / 10 >> 0;
         _loc3_ = _loc2_ % 10 >> 0;
         _root.Av_Mult_Mc.hourm_mc.gotoAndStop(1);
         if(_loc2_ >= 10)
         {
            _root.Av_Mult_Mc.hour1_mc.gotoAndStop(_loc4_ + 2);
            _root.Av_Mult_Mc.hour2_mc.gotoAndStop(_loc3_ + 2);
         }
         else
         {
            _root.Av_Mult_Mc.hour1_mc.gotoAndStop(1);
            _root.Av_Mult_Mc.hour2_mc.gotoAndStop(_loc3_ + 2);
         }
      }
      _root.Av_Mult_Mc.plyhour_mc.gotoAndStop(2);
   }
   if(bf_sts_Usv.STUP_USV_STS_PLYMIN.substr(0,1) == "-")
   {
      _loc2_ = bf_sts_Usv.STUP_USV_STS_PLYMIN.substr(1,bf_sts_Usv.STUP_USV_STS_PLYMIN.length - 1);
      _loc4_ = _loc2_ / 10 >> 0;
      _loc3_ = _loc2_ % 10 >> 0;
      if(_loc2_ >= 10)
      {
         _root.Av_Mult_Mc.minm_mc.gotoAndStop(12);
         _root.Av_Mult_Mc.min1_mc.gotoAndStop(_loc4_ + 2);
         _root.Av_Mult_Mc.min2_mc.gotoAndStop(_loc3_ + 2);
      }
      else
      {
         _root.Av_Mult_Mc.minm_mc.gotoAndStop(1);
         _root.Av_Mult_Mc.min1_mc.gotoAndStop(12);
         _root.Av_Mult_Mc.min2_mc.gotoAndStop(_loc3_ + 2);
      }
   }
   else
   {
      _loc2_ = Number(bf_sts_Usv.STUP_USV_STS_PLYMIN);
      _loc4_ = _loc2_ / 10 >> 0;
      _loc3_ = _loc2_ % 10 >> 0;
      _root.Av_Mult_Mc.minm_mc.gotoAndStop(1);
      if(_loc2_ >= 10)
      {
         _root.Av_Mult_Mc.min1_mc.gotoAndStop(_loc4_ + 2);
         _root.Av_Mult_Mc.min2_mc.gotoAndStop(_loc3_ + 2);
      }
      else
      {
         _root.Av_Mult_Mc.min1_mc.gotoAndStop(1);
         _root.Av_Mult_Mc.min2_mc.gotoAndStop(_loc3_ + 2);
      }
   }
   _root.Av_Mult_Mc.plymin_mc.gotoAndStop(2);
   _loc2_ = Number(bf_sts_Usv.STUP_USV_STS_PLYSEC);
   _loc4_ = _loc2_ / 10 >> 0;
   _loc3_ = _loc2_ % 10 >> 0;
   if(_loc2_ >= 10)
   {
      _root.Av_Mult_Mc.sec1_mc.gotoAndStop(_loc4_ + 2);
      _root.Av_Mult_Mc.sec2_mc.gotoAndStop(_loc3_ + 2);
   }
   else
   {
      _root.Av_Mult_Mc.sec1_mc.gotoAndStop(2);
      _root.Av_Mult_Mc.sec2_mc.gotoAndStop(_loc3_ + 2);
   }
   _root.Av_Mult_Mc.plysec_mc.gotoAndStop(2);
   if(bf_sts_Usv.STUP_USV_STS_PLYHOUR == "")
   {
      _root.Usv_All_Mc.ply_hour1_mc.gotoAndStop(1);
      _root.Usv_All_Mc.ply_hour2_mc.gotoAndStop(1);
      _root.Usv_All_Mc.plyhour.gotoAndStop(1);
   }
   else
   {
      if(bf_sts_Usv.STUP_USV_STS_PLYHOUR.substr(0,1) == "-")
      {
         _root.Usv_All_Mc.ply_hour1_mc.gotoAndStop(1);
         _root.Usv_All_Mc.ply_hour2_mc.gotoAndStop(2);
      }
      else
      {
         _loc2_ = Number(bf_sts_Usv.STUP_USV_STS_PLYHOUR);
         _loc4_ = _loc2_ / 10 >> 0;
         _loc3_ = _loc2_ % 10 >> 0;
         if(_loc2_ >= 10)
         {
            _root.Usv_All_Mc.ply_hour1_mc.gotoAndStop(_loc4_ + 2);
            _root.Usv_All_Mc.ply_hour2_mc.gotoAndStop(_loc3_ + 2);
         }
         else
         {
            _root.Usv_All_Mc.ply_hour1_mc.gotoAndStop(1);
            _root.Usv_All_Mc.ply_hour2_mc.gotoAndStop(_loc3_ + 2);
         }
      }
      _root.Usv_All_Mc.plyhour.gotoAndStop(2);
   }
   if(bf_sts_Usv.STUP_USV_STS_PLYMIN.substr(0,1) == "-")
   {
      _root.Usv_All_Mc.ply_min1_mc.gotoAndStop(1);
      _root.Usv_All_Mc.ply_min2_mc.gotoAndStop(2);
   }
   else
   {
      _loc2_ = Number(bf_sts_Usv.STUP_USV_STS_PLYMIN);
      _loc4_ = _loc2_ / 10 >> 0;
      _loc3_ = _loc2_ % 10 >> 0;
      if(_loc2_ >= 10)
      {
         _root.Usv_All_Mc.ply_min1_mc.gotoAndStop(_loc4_ + 2);
         _root.Usv_All_Mc.ply_min2_mc.gotoAndStop(_loc3_ + 2);
      }
      else
      {
         _root.Usv_All_Mc.ply_min1_mc.gotoAndStop(1);
         _root.Usv_All_Mc.ply_min2_mc.gotoAndStop(_loc3_ + 2);
      }
   }
   _root.Usv_All_Mc.plymin.gotoAndStop(2);
   if(bf_sts_Usv.STUP_USV_STS_PLYHOUR.substr(0,1) == "-" || bf_sts_Usv.STUP_USV_STS_PLYMIN.substr(0,1) == "-")
   {
      _root.Usv_All_Mc.ply_sec1_mc.gotoAndStop(2);
      _root.Usv_All_Mc.ply_sec2_mc.gotoAndStop(2);
   }
   else
   {
      _loc2_ = Number(bf_sts_Usv.STUP_USV_STS_PLYSEC);
      _loc4_ = _loc2_ / 10 >> 0;
      _loc3_ = _loc2_ % 10 >> 0;
      if(_loc2_ >= 10)
      {
         _root.Usv_All_Mc.ply_sec1_mc.gotoAndStop(_loc4_ + 2);
         _root.Usv_All_Mc.ply_sec2_mc.gotoAndStop(_loc3_ + 2);
      }
      else
      {
         _root.Usv_All_Mc.ply_sec1_mc.gotoAndStop(2);
         _root.Usv_All_Mc.ply_sec2_mc.gotoAndStop(_loc3_ + 2);
      }
   }
   _root.Usv_All_Mc.plysec.gotoAndStop(2);
   if(bf_sts_Usv.STUP_USV_STS_PLYHOUR == "")
   {
      _root.Usv_All_Mc.ply_hour1_mc._x = -500;
      _root.Usv_All_Mc.ply_hour2_mc._x = -500;
      _root.Usv_All_Mc.ply_min1_mc._x = 206;
      _root.Usv_All_Mc.ply_min2_mc._x = 215;
      _root.Usv_All_Mc.ply_sec1_mc._x = 230;
      _root.Usv_All_Mc.ply_sec2_mc._x = 239;
      _root.Usv_All_Mc.plyhour._x = -500;
      _root.Usv_All_Mc.plymin._x = 225;
      _root.Usv_All_Mc.plysec._x = 250;
   }
   else
   {
      _root.Usv_All_Mc.ply_hour1_mc._x = 207;
      _root.Usv_All_Mc.ply_hour2_mc._x = 216;
      _root.Usv_All_Mc.ply_min1_mc._x = 234;
      _root.Usv_All_Mc.ply_min2_mc._x = 243;
      _root.Usv_All_Mc.ply_sec1_mc._x = 258;
      _root.Usv_All_Mc.ply_sec2_mc._x = 267;
      _root.Usv_All_Mc.plyhour._x = 226;
      _root.Usv_All_Mc.plymin._x = 253;
      _root.Usv_All_Mc.plysec._x = 278;
   }
   if(bf_sts_Usv.STUP_USV_STS_ALLHOUR == "")
   {
      _root.Usv_All_Mc.all_hour1_mc.gotoAndStop(1);
      _root.Usv_All_Mc.all_hour2_mc.gotoAndStop(1);
      _root.Usv_All_Mc.allhour.gotoAndStop(1);
   }
   else
   {
      _loc2_ = Number(bf_sts_Usv.STUP_USV_STS_ALLHOUR);
      _loc4_ = _loc2_ / 10 >> 0;
      _loc3_ = _loc2_ % 10 >> 0;
      if(_loc2_ >= 10)
      {
         _root.Usv_All_Mc.all_hour1_mc.gotoAndStop(_loc4_ + 2);
         _root.Usv_All_Mc.all_hour2_mc.gotoAndStop(_loc3_ + 2);
      }
      else
      {
         _root.Usv_All_Mc.all_hour1_mc.gotoAndStop(1);
         _root.Usv_All_Mc.all_hour2_mc.gotoAndStop(_loc3_ + 2);
      }
      _root.Usv_All_Mc.allhour.gotoAndStop(2);
   }
   _loc2_ = Number(bf_sts_Usv.STUP_USV_STS_ALLMIN);
   _loc4_ = _loc2_ / 10 >> 0;
   _loc3_ = _loc2_ % 10 >> 0;
   if(_loc2_ >= 10)
   {
      _root.Usv_All_Mc.all_min1_mc.gotoAndStop(_loc4_ + 2);
      _root.Usv_All_Mc.all_min2_mc.gotoAndStop(_loc3_ + 2);
   }
   else
   {
      _root.Usv_All_Mc.all_min1_mc.gotoAndStop(1);
      _root.Usv_All_Mc.all_min2_mc.gotoAndStop(_loc3_ + 2);
   }
   _root.Usv_All_Mc.allmin.gotoAndStop(2);
   _loc2_ = Number(bf_sts_Usv.STUP_USV_STS_ALLSEC);
   _loc4_ = _loc2_ / 10 >> 0;
   _loc3_ = _loc2_ % 10 >> 0;
   if(_loc2_ >= 10)
   {
      _root.Usv_All_Mc.all_sec1_mc.gotoAndStop(_loc4_ + 2);
      _root.Usv_All_Mc.all_sec2_mc.gotoAndStop(_loc3_ + 2);
   }
   else
   {
      _root.Usv_All_Mc.all_sec1_mc.gotoAndStop(2);
      _root.Usv_All_Mc.all_sec2_mc.gotoAndStop(_loc3_ + 2);
   }
   _root.Usv_All_Mc.allsec.gotoAndStop(2);
   if(bf_sts_Usv.STUP_USV_STS_PLYMIN.substr(0,1) == "-" || bf_sts_Usv.STUP_USV_STS_PLYHOUR.substr(0,1) == "-")
   {
      _root.Usv_All_Mc.timebar.gotoAndStop(1);
   }
   else
   {
      ply_tim = Number(bf_sts_Usv.STUP_USV_STS_PLYMIN) * 60 + Number(bf_sts_Usv.STUP_USV_STS_PLYSEC);
      if(bf_sts_Usv.STUP_USV_STS_PLYHOUR != "")
      {
         ply_tim += Number(bf_sts_Usv.STUP_USV_STS_PLYHOUR) * 3600;
      }
      all_tim = Number(bf_sts_Usv.STUP_USV_STS_ALLMIN) * 60 + Number(bf_sts_Usv.STUP_USV_STS_ALLSEC);
      if(bf_sts_Usv.STUP_USV_STS_ALLHOUR != "")
      {
         all_tim += Number(bf_sts_Usv.STUP_USV_STS_ALLHOUR) * 3600;
      }
      if(ply_tim == 0)
      {
         _root.Usv_All_Mc.timebar.gotoAndStop(1);
      }
      else
      {
         _root.Usv_All_Mc.timebar.gotoAndStop(2);
         per = ply_tim / all_tim;
         if(per < 0)
         {
            _root.Usv_All_Mc.timebar.gotoAndStop(1);
         }
         else if(per > 1)
         {
            _root.Usv_All_Mc.timebar.gotoAndStop(2);
            _root.Usv_All_Mc.timebar._width = 262;
         }
         else
         {
            _root.Usv_All_Mc.timebar.gotoAndStop(2);
            _root.Usv_All_Mc.timebar._width = per * 262;
         }
      }
   }
}
if(this.nCurrentDispMode == this.N_MODE_NV)
{
   this.Av_Mult_Mc._x = this.N_MULTX_NV;
   this.Usv_All_Mc._x = this.N_FULLX_NV;
}
else if(this.nCurrentDispMode == this.N_MODE_MULT)
{
   this.Av_Mult_Mc._x = this.N_MULTX_MULT;
   this.Usv_All_Mc._x = this.N_FULLX_MULT;
   _root.Av_Mult_Mc.Pat_AvDisp_132x50_Mc._x = 58;
   _root.Av_Mult_Mc.Pat_AvDisp2_132x50_Mc._x = -1000;
}
else
{
   this.Av_Mult_Mc._x = this.N_MULTX_AV;
   this.Usv_All_Mc._x = this.N_FULLX_AV;
   _root.Av_Mult_Mc.Pat_AvDisp_132x50_Mc._x = -1000;
   _root.Av_Mult_Mc.Pat_AvDisp2_132x50_Mc._x = 58;
}
_root.Av_Mult_Mc.time_mc._y = N_TIME_POS_Y;
