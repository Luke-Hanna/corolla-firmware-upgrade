function fc_com_IpdSetTopHdlr()
{
   _root.Av_Mult_Mc.btn_ipodTrkUp_mc.onPress = fc_btn_IpdTrkUpPressHdlr;
   _root.Av_Mult_Mc.btn_ipodTrkUp_mc.onRelease = fc_btn_IpdTrkUpReleaseHdlr;
   _root.Av_Mult_Mc.btn_ipodTrkUp_mc.onReleaseOutside = fc_btn_IpdTrkUpReleaseHdlr;
   _root.Av_Mult_Mc.btn_ipodTrkUp_mc.tdn = OFF;
   _root.Av_Mult_Mc.btn_ipodTrkDn_mc.onPress = fc_btn_IpdTrkDnPressHdlr;
   _root.Av_Mult_Mc.btn_ipodTrkDn_mc.onRelease = fc_btn_IpdTrkDnReleaseHdlr;
   _root.Av_Mult_Mc.btn_ipodTrkDn_mc.onReleaseOutside = fc_btn_IpdTrkDnReleaseHdlr;
   _root.Av_Mult_Mc.btn_ipodTrkDn_mc.tdn = OFF;
   _root.Av_Mult_Mc.btn_shufflesongs_mc.onPress = fc_btn_IpdShlSngPressHdlr;
   _root.Av_Mult_Mc.btn_shufflesongs_mc.onRelease = fc_btn_IpdShlSngReleaseHdlr;
   _root.Av_Mult_Mc.btn_shufflesongs_mc.onReleaseOutside = fc_btn_IpdShlSngReleaseHdlr;
   _root.Av_Mult_Mc.btn_shufflesongs_mc.tdn = OFF;
   _root.iPod_All_Mc.btn_sel_mc.onPress = fc_btn_IpdSrhPressHdlr;
   _root.iPod_All_Mc.btn_sel_mc.onRelease = fc_btn_IpdSrhReleaseHdlr;
   _root.iPod_All_Mc.btn_sel_mc.onReleaseOutside = fc_btn_IpdSrhReleaseHdlr;
   _root.iPod_All_Mc.btn_sel_mc.tdn = OFF;
   _root.iPod_All_Mc.btn_video_mc.onPress = fc_btn_IpdVdoPressHdlr;
   _root.iPod_All_Mc.btn_video_mc.onRelease = fc_btn_IpdVdoReleaseHdlr;
   _root.iPod_All_Mc.btn_video_mc.onReleaseOutside = fc_btn_IpdVdoReleaseHdlr;
   _root.iPod_All_Mc.btn_video_mc.tdn = OFF;
   _root.iPod_All_Mc.btn_prefence_mc.onPress = fc_btn_IpdSetPressHdlr;
   _root.iPod_All_Mc.btn_prefence_mc.onRelease = fc_btn_IpdSetReleaseHdlr;
   _root.iPod_All_Mc.btn_prefence_mc.onReleaseOutside = fc_btn_IpdSetReleaseHdlr;
   _root.iPod_All_Mc.btn_prefence_mc.tdn = OFF;
   _root.iPod_All_Mc.btn_tab1_mc.onPress = fc_btn_IpdAbmScrPressHdlr;
   _root.iPod_All_Mc.btn_tab1_mc.onRelease = fc_btn_IpdAbmScrReleaseHdlr;
   _root.iPod_All_Mc.btn_tab1_mc.onReleaseOutside = fc_btn_IpdAbmScrReleaseHdlr;
   _root.iPod_All_Mc.btn_tab1_mc.tdn = OFF;
   _root.iPod_All_Mc.btn_tab2_mc.onPress = fc_btn_IpdSngScrPressHdlr;
   _root.iPod_All_Mc.btn_tab2_mc.onRelease = fc_btn_IpdSngScrReleaseHdlr;
   _root.iPod_All_Mc.btn_tab2_mc.onReleaseOutside = fc_btn_IpdSngScrReleaseHdlr;
   _root.iPod_All_Mc.btn_tab2_mc.tdn = OFF;
   _root.iPod_All_Mc.btn_tab3_mc.onPress = fc_btn_IpdArtScrPressHdlr;
   _root.iPod_All_Mc.btn_tab3_mc.onRelease = fc_btn_IpdArtScrReleaseHdlr;
   _root.iPod_All_Mc.btn_tab3_mc.onReleaseOutside = fc_btn_IpdArtScrReleaseHdlr;
   _root.iPod_All_Mc.btn_tab3_mc.tdn = OFF;
}
function fc_com_IpdDelTtlHdlr()
{
   _root.tsw_inp = null;
   delete _root.Av_Mult_Mc.btn_ipodTrkUp_mc.onPress;
   delete _root.Av_Mult_Mc.btn_ipodTrkUp_mc.onRelease;
   delete _root.Av_Mult_Mc.btn_ipodTrkUp_mc.onReleaseOutside;
   delete _root.Av_Mult_Mc.btn_ipodTrkDn_mc.onPress;
   delete _root.Av_Mult_Mc.btn_ipodTrkDn_mc.onRelease;
   delete _root.Av_Mult_Mc.btn_ipodTrkDn_mc.onReleaseOutside;
   delete _root.Av_Mult_Mc.btn_shufflesongs_mc.onPress;
   delete _root.Av_Mult_Mc.btn_shufflesongs_mc.onRelease;
   delete _root.Av_Mult_Mc.btn_shufflesongs_mc.onReleaseOutside;
   delete _root.iPod_All_Mc.btn_sel_mc.onPress;
   delete _root.iPod_All_Mc.btn_sel_mc.onRelease;
   delete _root.iPod_All_Mc.btn_sel_mc.onReleaseOutside;
   delete _root.iPod_All_Mc.btn_video_mc.onPress;
   delete _root.iPod_All_Mc.btn_video_mc.onRelease;
   delete _root.iPod_All_Mc.btn_video_mc.onReleaseOutside;
   delete _root.iPod_All_Mc.btn_prefence_mc.onPress;
   delete _root.iPod_All_Mc.btn_prefence_mc.onRelease;
   delete _root.iPod_All_Mc.btn_prefence_mc.onReleaseOutside;
   delete _root.iPod_All_Mc.btn_tab1_mc.onPress;
   delete _root.iPod_All_Mc.btn_tab1_mc.onRelease;
   delete _root.iPod_All_Mc.btn_tab1_mc.onReleaseOutside;
   delete _root.iPod_All_Mc.btn_tab2_mc.onPress;
   delete _root.iPod_All_Mc.btn_tab2_mc.onRelease;
   delete _root.iPod_All_Mc.btn_tab2_mc.onReleaseOutside;
   delete _root.iPod_All_Mc.btn_tab3_mc.onPress;
   delete _root.iPod_All_Mc.btn_tab3_mc.onRelease;
   delete _root.iPod_All_Mc.btn_tab3_mc.onReleaseOutside;
}
function fc_com_IpdSetLstHdlr()
{
   _root.Av_Mult_Mc.btn_ipodTrkUp_mc.onPress = fc_btn_IpdTrkUpPressHdlr;
   _root.Av_Mult_Mc.btn_ipodTrkUp_mc.onRelease = fc_btn_IpdTrkUpReleaseHdlr;
   _root.Av_Mult_Mc.btn_ipodTrkUp_mc.onReleaseOutside = fc_btn_IpdTrkUpReleaseHdlr;
   _root.Av_Mult_Mc.btn_ipodTrkUp_mc.tdn = OFF;
   _root.Av_Mult_Mc.btn_ipodTrkDn_mc.onPress = fc_btn_IpdTrkDnPressHdlr;
   _root.Av_Mult_Mc.btn_ipodTrkDn_mc.onRelease = fc_btn_IpdTrkDnReleaseHdlr;
   _root.Av_Mult_Mc.btn_ipodTrkDn_mc.onReleaseOutside = fc_btn_IpdTrkDnReleaseHdlr;
   _root.Av_Mult_Mc.btn_ipodTrkDn_mc.tdn = OFF;
   _root.iPod_All_Mc.tab_music_mc.tBtn_ListUp_mc.onPress = fc_btn_IpdLstUpPressHdlr;
   _root.iPod_All_Mc.tab_music_mc.tBtn_ListUp_mc.onRelease = fc_btn_IpdLstUpReleaseHdlr;
   _root.iPod_All_Mc.tab_music_mc.tBtn_ListUp_mc.onReleaseOutside = fc_btn_IpdLstUpReleaseHdlr;
   _root.iPod_All_Mc.tab_music_mc.tBtn_ListUp_mc.tdn = OFF;
   _root.iPod_All_Mc.tab_music_mc.tBtn_ListDown_mc.onPress = fc_btn_IpdLstDnPressHdlr;
   _root.iPod_All_Mc.tab_music_mc.tBtn_ListDown_mc.onRelease = fc_btn_IpdLstDnReleaseHdlr;
   _root.iPod_All_Mc.tab_music_mc.tBtn_ListDown_mc.onReleaseOutside = fc_btn_IpdLstDnReleaseHdlr;
   _root.iPod_All_Mc.tab_music_mc.tBtn_ListDown_mc.tdn = OFF;
   _root.iPod_All_Mc.tab_music_mc.tBtn_SearchUp_mc.onPress = fc_btn_IpdAlhUpPressHdlr;
   _root.iPod_All_Mc.tab_music_mc.tBtn_SearchUp_mc.onRelease = fc_btn_IpdAlhUpReleaseHdlr;
   _root.iPod_All_Mc.tab_music_mc.tBtn_SearchUp_mc.onReleaseOutside = fc_btn_IpdAlhUpReleaseHdlr;
   _root.iPod_All_Mc.tab_music_mc.tBtn_SearchUp_mc.tdn = OFF;
   _root.iPod_All_Mc.tab_music_mc.tBtn_SearchDown_mc.onPress = fc_btn_IpdAlhDnPressHdlr;
   _root.iPod_All_Mc.tab_music_mc.tBtn_SearchDown_mc.onRelease = fc_btn_IpdAlhDnReleaseHdlr;
   _root.iPod_All_Mc.tab_music_mc.tBtn_SearchDown_mc.onReleaseOutside = fc_btn_IpdAlhDnReleaseHdlr;
   _root.iPod_All_Mc.tab_music_mc.tBtn_SearchDown_mc.tdn = OFF;
   _root.iPod_All_Mc.tab_music_mc.tBtn_List1_mc.onPress = fc_btn_IpdLst1PressHdlr;
   _root.iPod_All_Mc.tab_music_mc.tBtn_List1_mc.onRelease = fc_btn_IpdLst1ReleaseHdlr;
   _root.iPod_All_Mc.tab_music_mc.tBtn_List1_mc.onReleaseOutside = fc_btn_IpdLst1ReleaseHdlr;
   _root.iPod_All_Mc.tab_music_mc.tBtn_List1_mc.tdn = OFF;
   _root.iPod_All_Mc.tab_music_mc.tBtn_List2_mc.onPress = fc_btn_IpdLst2PressHdlr;
   _root.iPod_All_Mc.tab_music_mc.tBtn_List2_mc.onRelease = fc_btn_IpdLst2ReleaseHdlr;
   _root.iPod_All_Mc.tab_music_mc.tBtn_List2_mc.onReleaseOutside = fc_btn_IpdLst2ReleaseHdlr;
   _root.iPod_All_Mc.tab_music_mc.tBtn_List2_mc.tdn = OFF;
   _root.iPod_All_Mc.tab_music_mc.tBtn_List3_mc.onPress = fc_btn_IpdLst3PressHdlr;
   _root.iPod_All_Mc.tab_music_mc.tBtn_List3_mc.onRelease = fc_btn_IpdLst3ReleaseHdlr;
   _root.iPod_All_Mc.tab_music_mc.tBtn_List3_mc.onReleaseOutside = fc_btn_IpdLst3ReleaseHdlr;
   _root.iPod_All_Mc.tab_music_mc.tBtn_List3_mc.tdn = OFF;
   _root.iPod_All_Mc.tab_music_mc.tBtn_List4_mc.onPress = fc_btn_IpdLst4PressHdlr;
   _root.iPod_All_Mc.tab_music_mc.tBtn_List4_mc.onRelease = fc_btn_IpdLst4ReleaseHdlr;
   _root.iPod_All_Mc.tab_music_mc.tBtn_List4_mc.onReleaseOutside = fc_btn_IpdLst4ReleaseHdlr;
   _root.iPod_All_Mc.tab_music_mc.tBtn_List4_mc.tdn = OFF;
   _root.iPod_All_Mc.tab_music_mc.tBtn_List5_mc.onPress = fc_btn_IpdLst5PressHdlr;
   _root.iPod_All_Mc.tab_music_mc.tBtn_List5_mc.onRelease = fc_btn_IpdLst5ReleaseHdlr;
   _root.iPod_All_Mc.tab_music_mc.tBtn_List5_mc.onReleaseOutside = fc_btn_IpdLst5ReleaseHdlr;
   _root.iPod_All_Mc.tab_music_mc.tBtn_List5_mc.tdn = OFF;
   _root.iPod_All_Mc.tab_btn_mc.tBtn_playList_mc.onPress = fc_btn_IpdTabPlyPressHdlr;
   _root.iPod_All_Mc.tab_btn_mc.tBtn_playList_mc.onRelease = fc_btn_IpdTabPlyReleaseHdlr;
   _root.iPod_All_Mc.tab_btn_mc.tBtn_playList_mc.onReleaseOutside = fc_btn_IpdTabPlyReleaseHdlr;
   _root.iPod_All_Mc.tab_btn_mc.tBtn_playList_mc.tdn = OFF;
   _root.iPod_All_Mc.tab_btn_mc.tBtn_album_mc.onPress = fc_btn_IpdTabAbmPressHdlr;
   _root.iPod_All_Mc.tab_btn_mc.tBtn_album_mc.onRelease = fc_btn_IpdTabAbmReleaseHdlr;
   _root.iPod_All_Mc.tab_btn_mc.tBtn_album_mc.onReleaseOutside = fc_btn_IpdTabAbmReleaseHdlr;
   _root.iPod_All_Mc.tab_btn_mc.tBtn_album_mc.tdn = OFF;
   _root.iPod_All_Mc.tab_btn_mc.tBtn_artist_mc.onPress = fc_btn_IpdTabArtPressHdlr;
   _root.iPod_All_Mc.tab_btn_mc.tBtn_artist_mc.onRelease = fc_btn_IpdTabArtReleaseHdlr;
   _root.iPod_All_Mc.tab_btn_mc.tBtn_artist_mc.onReleaseOutside = fc_btn_IpdTabArtReleaseHdlr;
   _root.iPod_All_Mc.tab_btn_mc.tBtn_artist_mc.tdn = OFF;
   _root.iPod_All_Mc.tab_btn_mc.tBtn_genre_mc.onPress = fc_btn_IpdTabSngPressHdlr;
   _root.iPod_All_Mc.tab_btn_mc.tBtn_genre_mc.onRelease = fc_btn_IpdTabSngReleaseHdlr;
   _root.iPod_All_Mc.tab_btn_mc.tBtn_genre_mc.onReleaseOutside = fc_btn_IpdTabSngReleaseHdlr;
   _root.iPod_All_Mc.tab_btn_mc.tBtn_genre_mc.tdn = OFF;
   _root.iPod_All_Mc.tab_btn_mc.tBtn_other_mc.onPress = fc_btn_IpdTabOthPressHdlr;
   _root.iPod_All_Mc.tab_btn_mc.tBtn_other_mc.onRelease = fc_btn_IpdTabOthReleaseHdlr;
   _root.iPod_All_Mc.tab_btn_mc.tBtn_other_mc.onReleaseOutside = fc_btn_IpdTabOthReleaseHdlr;
   _root.iPod_All_Mc.tab_btn_mc.tBtn_other_mc.tdn = OFF;
   _root.iPod_All_Mc.bck_btn_mc.onPress = fc_btn_IpdBckPressHdlr;
   _root.iPod_All_Mc.bck_btn_mc.onRelease = fc_btn_IpdBckReleaseHdlr;
   _root.iPod_All_Mc.bck_btn_mc.onReleaseOutside = fc_btn_IpdBckReleaseHdlr;
   _root.iPod_All_Mc.bck_btn_mc.tdn = OFF;
   _root.iPod_All_Mc.tab_music_mc.btn_scrBar_mc.onPress = fc_btn_NonPressHdlr;
   _root.iPod_All_Mc.tab_music_mc.btn_scrBas_mc.onPress = fc_btn_IpdSbrPressHdlr;
}
function fc_com_IpdDelLstHdlr()
{
   _root.tsw_inp = null;
   delete _root.Av_Mult_Mc.btn_ipodTrkUp_mc.onPress;
   delete _root.Av_Mult_Mc.btn_ipodTrkUp_mc.onRelease;
   delete _root.Av_Mult_Mc.btn_ipodTrkUp_mc.onReleaseOutside;
   delete _root.Av_Mult_Mc.btn_ipodTrkDn_mc.onPress;
   delete _root.Av_Mult_Mc.btn_ipodTrkDn_mc.onRelease;
   delete _root.Av_Mult_Mc.btn_ipodTrkDn_mc.onReleaseOutside;
   delete _root.iPod_All_Mc.tab_music_mc.tBtn_ListUp_mc.onPress;
   delete _root.iPod_All_Mc.tab_music_mc.tBtn_ListUp_mc.onRelease;
   delete _root.iPod_All_Mc.tab_music_mc.tBtn_ListUp_mc.onReleaseOutside;
   delete _root.iPod_All_Mc.tab_music_mc.tBtn_ListDown_mc.onPress;
   delete _root.iPod_All_Mc.tab_music_mc.tBtn_ListDown_mc.onRelease;
   delete _root.iPod_All_Mc.tab_music_mc.tBtn_ListDown_mc.onReleaseOutside;
   delete _root.iPod_All_Mc.tab_music_mc.tBtn_SearchUp_mc.onPress;
   delete _root.iPod_All_Mc.tab_music_mc.tBtn_SearchUp_mc.onRelease;
   delete _root.iPod_All_Mc.tab_music_mc.tBtn_SearchUp_mc.onReleaseOutside;
   delete _root.iPod_All_Mc.tab_music_mc.tBtn_SearchDown_mc.onPress;
   delete _root.iPod_All_Mc.tab_music_mc.tBtn_SearchDown_mc.onRelease;
   delete _root.iPod_All_Mc.tab_music_mc.tBtn_SearchDown_mc.onReleaseOutside;
   delete _root.iPod_All_Mc.tab_music_mc.tBtn_List1_mc.onPress;
   delete _root.iPod_All_Mc.tab_music_mc.tBtn_List1_mc.onRelease;
   delete _root.iPod_All_Mc.tab_music_mc.tBtn_List1_mc.onReleaseOutside;
   delete _root.iPod_All_Mc.tab_music_mc.tBtn_List2_mc.onPress;
   delete _root.iPod_All_Mc.tab_music_mc.tBtn_List2_mc.onRelease;
   delete _root.iPod_All_Mc.tab_music_mc.tBtn_List2_mc.onReleaseOutside;
   delete _root.iPod_All_Mc.tab_music_mc.tBtn_List3_mc.onPress;
   delete _root.iPod_All_Mc.tab_music_mc.tBtn_List3_mc.onRelease;
   delete _root.iPod_All_Mc.tab_music_mc.tBtn_List3_mc.onReleaseOutside;
   delete _root.iPod_All_Mc.tab_music_mc.tBtn_List4_mc.onPress;
   delete _root.iPod_All_Mc.tab_music_mc.tBtn_List4_mc.onRelease;
   delete _root.iPod_All_Mc.tab_music_mc.tBtn_List4_mc.onReleaseOutside;
   delete _root.iPod_All_Mc.tab_music_mc.tBtn_List5_mc.onPress;
   delete _root.iPod_All_Mc.tab_music_mc.tBtn_List5_mc.onRelease;
   delete _root.iPod_All_Mc.tab_music_mc.tBtn_List5_mc.onReleaseOutside;
   delete _root.iPod_All_Mc.tab_btn_mc.tBtn_playList_mc.onPress;
   delete _root.iPod_All_Mc.tab_btn_mc.tBtn_playList_mc.onRelease;
   delete _root.iPod_All_Mc.tab_btn_mc.tBtn_playList_mc.onReleaseOutside;
   delete _root.iPod_All_Mc.tab_btn_mc.tBtn_album_mc.onPress;
   delete _root.iPod_All_Mc.tab_btn_mc.tBtn_album_mc.onRelease;
   delete _root.iPod_All_Mc.tab_btn_mc.tBtn_album_mc.onReleaseOutside;
   delete _root.iPod_All_Mc.tab_btn_mc.tBtn_artist_mc.onPress;
   delete _root.iPod_All_Mc.tab_btn_mc.tBtn_artist_mc.onRelease;
   delete _root.iPod_All_Mc.tab_btn_mc.tBtn_artist_mc.onReleaseOutside;
   delete _root.iPod_All_Mc.tab_btn_mc.tBtn_genre_mc.onPress;
   delete _root.iPod_All_Mc.tab_btn_mc.tBtn_genre_mc.onRelease;
   delete _root.iPod_All_Mc.tab_btn_mc.tBtn_genre_mc.onReleaseOutside;
   delete _root.iPod_All_Mc.tab_btn_mc.tBtn_other_mc.onPress;
   delete _root.iPod_All_Mc.tab_btn_mc.tBtn_other_mc.onRelease;
   delete _root.iPod_All_Mc.tab_btn_mc.tBtn_other_mc.onReleaseOutside;
   delete _root.iPod_All_Mc.bck_btn_mc.onPress;
   delete _root.iPod_All_Mc.bck_btn_mc.onRelease;
   delete _root.iPod_All_Mc.bck_btn_mc.onReleaseOutside;
   delete _root.iPod_All_Mc.tab_music_mc.btn_scrBar_mc.onPress;
   delete _root.iPod_All_Mc.tab_music_mc.btn_scrBas_mc.onPress;
}
function fc_com_IpdUpdSts()
{
   var _loc3_;
   var _loc9_;
   var _loc21_;
   var _loc22_;
   var _loc20_;
   var _loc5_;
   var _loc10_ = new Array();
   var _loc7_ = new Array();
   var _loc8_ = new Array();
   var _loc4_ = new Array();
   var _loc6_ = new Array();
   var _loc11_ = [0,18,26,35,43,52];
   var _loc14_ = [193,174,166,157,149,140];
   var _loc13_ = [5,24,32,41,49,58];
   _loc10_[0] = bf_sts_Ipd.STUP_IPD_STS_LSTTTL1;
   _loc10_[1] = bf_sts_Ipd.STUP_IPD_STS_LSTTTL2;
   _loc10_[2] = bf_sts_Ipd.STUP_IPD_STS_LSTTTL3;
   _loc10_[3] = bf_sts_Ipd.STUP_IPD_STS_LSTTTL4;
   _loc10_[4] = bf_sts_Ipd.STUP_IPD_STS_LSTTTL5;
   _loc7_[0] = bf_sts_Ipd.STUP_IPD_STS_LSTNUM1;
   _loc7_[1] = bf_sts_Ipd.STUP_IPD_STS_LSTNUM2;
   _loc7_[2] = bf_sts_Ipd.STUP_IPD_STS_LSTNUM3;
   _loc7_[3] = bf_sts_Ipd.STUP_IPD_STS_LSTNUM4;
   _loc7_[4] = bf_sts_Ipd.STUP_IPD_STS_LSTNUM5;
   _loc8_[0] = bf_sts_Ipd.STUP_IPD_BTN_LSTSEL1;
   _loc8_[1] = bf_sts_Ipd.STUP_IPD_BTN_LSTSEL2;
   _loc8_[2] = bf_sts_Ipd.STUP_IPD_BTN_LSTSEL3;
   _loc8_[3] = bf_sts_Ipd.STUP_IPD_BTN_LSTSEL4;
   _loc8_[4] = bf_sts_Ipd.STUP_IPD_BTN_LSTSEL5;
   _loc4_[0] = _root.iPod_All_Mc.tab_music_mc.tBtn_List1_mc;
   _loc4_[1] = _root.iPod_All_Mc.tab_music_mc.tBtn_List2_mc;
   _loc4_[2] = _root.iPod_All_Mc.tab_music_mc.tBtn_List3_mc;
   _loc4_[3] = _root.iPod_All_Mc.tab_music_mc.tBtn_List4_mc;
   _loc4_[4] = _root.iPod_All_Mc.tab_music_mc.tBtn_List5_mc;
   _loc6_[0] = _root.iPod_All_Mc.tab_music_mc.SkinChg_List1_mc;
   _loc6_[1] = _root.iPod_All_Mc.tab_music_mc.SkinChg_List2_mc;
   _loc6_[2] = _root.iPod_All_Mc.tab_music_mc.SkinChg_List3_mc;
   _loc6_[3] = _root.iPod_All_Mc.tab_music_mc.SkinChg_List4_mc;
   _loc6_[4] = _root.iPod_All_Mc.tab_music_mc.SkinChg_List5_mc;
   _loc9_ = M_LST_UPDATE_OK;
   _loc3_ = 0;
   while(_loc3_ < M_IPD_LST_NUM)
   {
      if(_root.tsw_inp == _loc4_[_loc3_])
      {
         _loc9_ = M_LST_UPDATE_NG;
         break;
      }
      _loc3_ = _loc3_ + 1;
   }
   fc_com_SetBtn(_root.Av_Mult_Mc.btn_ipodTrkUp_mc,Number(bf_sts_Ipd.STUP_IPD_BTN_TRKUP));
   fc_com_SetBtn(_root.Av_Mult_Mc.btn_ipodTrkDn_mc,Number(bf_sts_Ipd.STUP_IPD_BTN_TRKDN));
   fc_com_SetBtn(_root.Av_Mult_Mc.btn_shufflesongs_mc,Number(bf_sts_Ipd.STUP_IPD_BTN_SHULE));
   if(Number(bf_sts_Ipd.STUP_IPD_BTN_SHULE) == DRW_BTNATR_NONE)
   {
      _root.Av_Mult_Mc.SkinChg_shufflesongs_mc.gotoAndStop(1);
   }
   else
   {
      _root.Av_Mult_Mc.SkinChg_shufflesongs_mc.gotoAndStop(2);
   }
   if(_loc9_ == M_LST_UPDATE_OK)
   {
      fc_com_SetBtn(_root.iPod_All_Mc.tab_music_mc.tBtn_ListUp_mc,Number(bf_sts_Ipd.STUP_IPD_BTN_LSTUP));
      if(Number(bf_sts_Ipd.STUP_IPD_BTN_LSTUP) == DRW_BTNATR_NONE)
      {
         _root.iPod_All_Mc.tab_music_mc.SkinChg_ListUp_mc.gotoAndStop(1);
      }
      else
      {
         _root.iPod_All_Mc.tab_music_mc.SkinChg_ListUp_mc.gotoAndStop(2);
      }
   }
   if(_loc9_ == M_LST_UPDATE_OK)
   {
      fc_com_SetBtn(_root.iPod_All_Mc.tab_music_mc.tBtn_ListDown_mc,Number(bf_sts_Ipd.STUP_IPD_BTN_LSTDN));
      if(Number(bf_sts_Ipd.STUP_IPD_BTN_LSTDN) == DRW_BTNATR_NONE)
      {
         _root.iPod_All_Mc.tab_music_mc.SkinChg_ListDown_mc.gotoAndStop(1);
      }
      else
      {
         _root.iPod_All_Mc.tab_music_mc.SkinChg_ListDown_mc.gotoAndStop(2);
      }
   }
   if(_loc9_ == M_LST_UPDATE_OK)
   {
      fc_com_SetBtn(_root.iPod_All_Mc.tab_music_mc.tBtn_SearchUp_mc,Number(bf_sts_Ipd.STUP_IPD_BTN_ALHUP));
      if(Number(bf_sts_Ipd.STUP_IPD_BTN_ALHUP) == DRW_BTNATR_NONE)
      {
         _root.iPod_All_Mc.tab_music_mc.SkinChg_SearchUp_mc.gotoAndStop(1);
      }
      else
      {
         _root.iPod_All_Mc.tab_music_mc.SkinChg_SearchUp_mc.gotoAndStop(2);
      }
   }
   if(_loc9_ == M_LST_UPDATE_OK)
   {
      fc_com_SetBtn(_root.iPod_All_Mc.tab_music_mc.tBtn_SearchDown_mc,Number(bf_sts_Ipd.STUP_IPD_BTN_ALHDN));
      if(Number(bf_sts_Ipd.STUP_IPD_BTN_ALHDN) == DRW_BTNATR_NONE)
      {
         _root.iPod_All_Mc.tab_music_mc.SkinChg_SearchDown_mc.gotoAndStop(1);
      }
      else
      {
         _root.iPod_All_Mc.tab_music_mc.SkinChg_SearchDown_mc.gotoAndStop(2);
      }
   }
   fc_com_SetBtn(_root.iPod_All_Mc.tab_btn_mc.tBtn_playList_mc,Number(bf_sts_Ipd.STUP_IPD_BTN_PLYLST));
   fc_com_SetBtn(_root.iPod_All_Mc.tab_btn_mc.tBtn_album_mc,Number(bf_sts_Ipd.STUP_IPD_BTN_ALBUM));
   fc_com_SetBtn(_root.iPod_All_Mc.tab_btn_mc.tBtn_artist_mc,Number(bf_sts_Ipd.STUP_IPD_BTN_ARTIST));
   fc_com_SetBtn(_root.iPod_All_Mc.tab_btn_mc.tBtn_genre_mc,Number(bf_sts_Ipd.STUP_IPD_BTN_SONG));
   fc_com_SetBtn(_root.iPod_All_Mc.tab_btn_mc.tBtn_other_mc,Number(bf_sts_Ipd.STUP_IPD_BTN_OHTER));
   fc_com_SetBtn(_root.iPod_All_Mc.btn_sel_mc,Number(bf_sts_Ipd.STUP_IPD_BTN_SEARCH));
   fc_com_SetBtn(_root.iPod_All_Mc.btn_video_mc,Number(bf_sts_Ipd.STUP_IPD_BTN_VIDEO));
   if(Number(bf_sts_Ipd.STUP_IPD_BTN_VIDEO) == DRW_BTNATR_NONE)
   {
      _root.iPod_All_Mc.SkinChg_video_mc.gotoAndStop(1);
   }
   else
   {
      _root.iPod_All_Mc.SkinChg_video_mc.gotoAndStop(2);
   }
   fc_com_SetBtn(_root.iPod_All_Mc.btn_prefence_mc,Number(bf_sts_Ipd.STUP_IPD_BTN_SETTING));
   fc_com_SetScrBtn(_root.iPod_All_Mc.btn_tab1_mc,Number(bf_sts_Ipd.STUP_IPD_BTN_ABMSCR));
   fc_com_SetScrBtn(_root.iPod_All_Mc.btn_tab2_mc,Number(bf_sts_Ipd.STUP_IPD_BTN_SNGSCR));
   fc_com_SetScrBtn(_root.iPod_All_Mc.btn_tab3_mc,Number(bf_sts_Ipd.STUP_IPD_BTN_ARTSCR));
   fc_com_SetBtn(_root.iPod_All_Mc.bck_btn_mc,Number(bf_sts_Ipd.STUP_IPD_BTN_BACK));
   if(Number(bf_sts_Ipd.STUP_IPD_STS_ATRTRK) == DRW_STSATR_CLR)
   {
      _root.Av_Mult_Mc.img_mc.gotoAndStop(IMG_FRAME_NON);
   }
   else
   {
      _root.Av_Mult_Mc.img_mc.gotoAndStop(IMG_FRAME_IPOD);
   }
   fc_com_IpdSetTrk();
   fc_com_IpdSetTim();
   switch(Number(bf_sts_Ipd.STUP_IPD_STS_RPT))
   {
      case 1:
         _root.iPod_All_Mc.repeat_mc.gotoAndStop(RPT_FRM_RPT);
         break;
      case 0:
      default:
         _root.iPod_All_Mc.repeat_mc.gotoAndStop(RPT_FRM_OFF);
   }
   switch(Number(bf_sts_Ipd.STUP_IPD_STS_SHFL))
   {
      case 1:
         _root.iPod_All_Mc.shuffle_mc.gotoAndStop(RAND_FRM_RAND);
         break;
      case 2:
         _root.iPod_All_Mc.shuffle_mc.gotoAndStop(RAND_FRM_ALBM);
         break;
      case 0:
      default:
         _root.iPod_All_Mc.shuffle_mc.gotoAndStop(RAND_FRM_OFF);
   }
   _root.iPod_All_Mc.title_album_text.text = bf_sts_Ipd.STUP_IPD_STS_ABMTXT;
   if(this.nCurrentDispMode == this.N_MODE_MULT)
   {
      _root.Av_Mult_Mc.split_ipod_song.text = bf_sts_Ipd.STUP_IPD_STS_SNGTXT;
      _root.iPod_All_Mc.title_song_text.text = "";
   }
   else
   {
      _root.Av_Mult_Mc.split_ipod_song.text = "";
      _root.iPod_All_Mc.title_song_text.text = bf_sts_Ipd.STUP_IPD_STS_SNGTXT;
   }
   if(_loc9_ == M_LST_UPDATE_OK)
   {
      _loc3_ = 0;
      while(_loc3_ < M_LST_NUM)
      {
         fc_com_SetBtn(_loc4_[_loc3_],Number(_loc8_[_loc3_]));
         _loc4_[_loc3_].list_txt.text = _loc10_[_loc3_];
         _loc4_[_loc3_].num_txt.text = _loc7_[_loc3_] + ".";
         if(Number(_loc8_[_loc3_]) == DRW_BTNATR_NONE)
         {
            _loc6_[_loc3_].gotoAndStop(1);
         }
         else
         {
            _loc6_[_loc3_].gotoAndStop(2);
         }
         _loc5_ = _loc7_[_loc3_].length;
         if(_loc5_ > 5)
         {
            _loc5_ = 5;
         }
         _loc4_[_loc3_].num_txt._width = _loc11_[_loc5_];
         _loc4_[_loc3_].list_txt._width = _loc14_[_loc5_];
         _loc4_[_loc3_].list_txt._x = _loc13_[_loc5_];
         _loc3_ = _loc3_ + 1;
      }
   }
   if(_loc9_ == M_LST_UPDATE_OK)
   {
      _root.iPod_All_Mc.tab_music_mc.alphabet_text.text = bf_sts_Ipd.STUP_IPD_STS_ALPHA;
   }
   if(_loc9_ == M_LST_UPDATE_OK)
   {
      if(Number(bf_sts_Ipd.STUP_IPD_BTN_LSTDN) == DRW_BTNATR_NONE && Number(bf_sts_Ipd.STUP_IPD_BTN_LSTUP) == DRW_BTNATR_NONE)
      {
         _root.iPod_All_Mc.tab_music_mc.btn_scrBas_mc.gotoAndStop(2);
      }
      else
      {
         _root.iPod_All_Mc.tab_music_mc.btn_scrBas_mc.gotoAndStop(1);
      }
      if(Number(bf_sts_Ipd.STUP_IPD_STS_LSTSIZ) == 0)
      {
         _root.iPod_All_Mc.tab_music_mc.btn_scrBar_mc._height = 0;
      }
      else
      {
         _root.iPod_All_Mc.tab_music_mc.btn_scrBar_mc._y = 95 + Number(bf_sts_Ipd.STUP_IPD_STS_LSTOFS);
         _root.iPod_All_Mc.tab_music_mc.btn_scrBar_mc._height = Number(bf_sts_Ipd.STUP_IPD_STS_LSTSIZ);
      }
   }
   var _loc12_;
   var _loc15_;
   var _loc17_;
   var _loc16_;
   var _loc19_;
   var _loc18_;
   if(Number(bf_sts_Ipd.STUP_IPD_STS_ATRTRK) == DRW_STSATR_CLR)
   {
      _root.Av_Mult_Mc.art_mc.unloadMovie();
      _root.Av_Mult_Mc.art_mc.removeMovieClip();
      bf_sts_Ipd.abm_art = "OFF";
   }
   else if(bf_sts_Ipd.abm_art == "ON")
   {
      switch(Number(bf_sts_Ipd.STUP_IPD_STS_ABMART))
      {
         case STS_ART_LOAD_COMPLETE:
            bf_sts_Ipd.abm_art = "ON";
            break;
         case STS_ART_LOAD_NONE:
         case STS_ART_LOAD_LOADING:
         case STS_ART_LOAD_DISPLAY:
         default:
            _root.Av_Mult_Mc.art_mc.unloadMovie();
            _root.Av_Mult_Mc.art_mc.removeMovieClip();
            bf_sts_Ipd.abm_art = "OFF";
      }
   }
   else
   {
      switch(Number(bf_sts_Ipd.STUP_IPD_STS_ABMART))
      {
         case STS_ART_LOAD_COMPLETE:
            _root.Av_Mult_Mc.createEmptyMovieClip("art_mc",10);
            _root.Av_Mult_Mc.art_mc.loadMovie("ALBUMART.jpg300");
            _loc12_ = 108 / Number(bf_sts_Ipd.STUP_IPD_STS_ABMWID);
            _loc15_ = 60 / Number(bf_sts_Ipd.STUP_IPD_STS_ABMHGT);
            if(_loc12_ > _loc15_)
            {
               _loc12_ = _loc15_;
            }
            _loc17_ = _loc12_ * Number(bf_sts_Ipd.STUP_IPD_STS_ABMWID);
            _loc16_ = _loc12_ * Number(bf_sts_Ipd.STUP_IPD_STS_ABMHGT);
            _loc19_ = (108 - _loc17_) / 2;
            _loc18_ = (60 - _loc16_) / 2;
            _root.Av_Mult_Mc.art_mc._x = 68 + _loc19_;
            _root.Av_Mult_Mc.art_mc._y = 87 + _loc18_;
            _root.Av_Mult_Mc.art_mc._xscale *= _loc12_;
            _root.Av_Mult_Mc.art_mc._yscale *= _loc12_;
            bf_sts_Ipd.abm_art = "ON";
            break;
         case STS_ART_LOAD_NONE:
         case STS_ART_LOAD_LOADING:
         case STS_ART_LOAD_DISPLAY:
         default:
            bf_sts_Ipd.abm_art = "OFF";
      }
   }
   if(bf_sts_Ipd.abm_art == "ON")
   {
      _root.Av_Mult_Mc.img_mc.gotoAndStop(IMG_FRAME_NON);
   }
   _root.Av_Mult_Mc.btn_shufflesongs_mc.btn_text.text = bf_sts_Ipd.STUP_IPD_STR_BTNSHULE;
   switch(Number(bf_sts_com.STUP_COM_DSPLNG))
   {
      case M_SET_LNG_DUT:
         _root.iPod_All_Mc.tab_btn_mc.tBtn_playList_mc.mullan_mc.gotoAndStop(2);
         _root.iPod_All_Mc.tab_btn_mc.tBtn_playList_mc.btn_text.text = "";
         _root.iPod_All_Mc.tab_btn_mc.tBtn_playList_mc.btn_text1.text = "";
         _root.iPod_All_Mc.tab_btn_mc.tBtn_playList_mc.btn_text2.text = "";
         break;
      case M_SET_LNG_SLO:
         _root.iPod_All_Mc.tab_btn_mc.tBtn_playList_mc.mullan_mc.gotoAndStop(3);
         _root.iPod_All_Mc.tab_btn_mc.tBtn_playList_mc.btn_text.text = "";
         _root.iPod_All_Mc.tab_btn_mc.tBtn_playList_mc.btn_text1.text = "";
         _root.iPod_All_Mc.tab_btn_mc.tBtn_playList_mc.btn_text2.text = "";
         break;
      default:
         _root.iPod_All_Mc.tab_btn_mc.tBtn_playList_mc.mullan_mc.gotoAndStop(1);
         _root.iPod_All_Mc.tab_btn_mc.tBtn_playList_mc.btn_text.text = bf_sts_Ipd.STUP_IPD_STR_BTNPLYLST;
         _root.iPod_All_Mc.tab_btn_mc.tBtn_playList_mc.btn_text1.text = bf_sts_Ipd.STUP_IPD_STR_BTNPLYLST1;
         _root.iPod_All_Mc.tab_btn_mc.tBtn_playList_mc.btn_text2.text = bf_sts_Ipd.STUP_IPD_STR_BTNPLYLST2;
   }
   switch(Number(bf_sts_com.STUP_COM_DSPLNG))
   {
      case M_SET_LNG_ESP_NA:
         _root.iPod_All_Mc.tab_btn_mc.tBtn_album_mc.mullan_mc.gotoAndStop(3);
         _root.iPod_All_Mc.tab_btn_mc.tBtn_album_mc.btn_text.text = "";
         _root.iPod_All_Mc.tab_btn_mc.tBtn_album_mc.btn_text1.text = "";
         _root.iPod_All_Mc.tab_btn_mc.tBtn_album_mc.btn_text2.text = "";
         break;
      case M_SET_LNG_ESP_EU:
         _root.iPod_All_Mc.tab_btn_mc.tBtn_album_mc.mullan_mc.gotoAndStop(5);
         _root.iPod_All_Mc.tab_btn_mc.tBtn_album_mc.btn_text.text = "";
         _root.iPod_All_Mc.tab_btn_mc.tBtn_album_mc.btn_text1.text = "";
         _root.iPod_All_Mc.tab_btn_mc.tBtn_album_mc.btn_text2.text = "";
         break;
      case M_SET_LNG_RUS:
         _root.iPod_All_Mc.tab_btn_mc.tBtn_album_mc.mullan_mc.gotoAndStop(4);
         _root.iPod_All_Mc.tab_btn_mc.tBtn_album_mc.btn_text.text = "";
         _root.iPod_All_Mc.tab_btn_mc.tBtn_album_mc.btn_text1.text = "";
         _root.iPod_All_Mc.tab_btn_mc.tBtn_album_mc.btn_text2.text = "";
         break;
      case M_SET_LNG_HUN:
         _root.iPod_All_Mc.tab_btn_mc.tBtn_album_mc.mullan_mc.gotoAndStop(2);
         _root.iPod_All_Mc.tab_btn_mc.tBtn_album_mc.btn_text.text = "";
         _root.iPod_All_Mc.tab_btn_mc.tBtn_album_mc.btn_text1.text = "";
         _root.iPod_All_Mc.tab_btn_mc.tBtn_album_mc.btn_text2.text = "";
         break;
      default:
         _root.iPod_All_Mc.tab_btn_mc.tBtn_album_mc.mullan_mc.gotoAndStop(1);
         _root.iPod_All_Mc.tab_btn_mc.tBtn_album_mc.btn_text.text = bf_sts_Ipd.STUP_IPD_STR_BTNALBUM;
         _root.iPod_All_Mc.tab_btn_mc.tBtn_album_mc.btn_text1.text = bf_sts_Ipd.STUP_IPD_STR_BTNALBUM1;
         _root.iPod_All_Mc.tab_btn_mc.tBtn_album_mc.btn_text2.text = bf_sts_Ipd.STUP_IPD_STR_BTNALBUM2;
   }
   var _loc0_;
   if((_loc0_ = Number(bf_sts_com.STUP_COM_DSPLNG)) !== M_SET_LNG_RUS)
   {
      _root.iPod_All_Mc.tab_btn_mc.tBtn_artist_mc.mullan_mc.gotoAndStop(1);
      _root.iPod_All_Mc.tab_btn_mc.tBtn_artist_mc.btn_text.text = bf_sts_Ipd.STUP_IPD_STR_BTNARTIST;
      _root.iPod_All_Mc.tab_btn_mc.tBtn_artist_mc.btn_text1.text = bf_sts_Ipd.STUP_IPD_STR_BTNARTIST1;
      _root.iPod_All_Mc.tab_btn_mc.tBtn_artist_mc.btn_text2.text = bf_sts_Ipd.STUP_IPD_STR_BTNARTIST2;
   }
   else
   {
      _root.iPod_All_Mc.tab_btn_mc.tBtn_artist_mc.mullan_mc.gotoAndStop(2);
      _root.iPod_All_Mc.tab_btn_mc.tBtn_artist_mc.btn_text.text = "";
      _root.iPod_All_Mc.tab_btn_mc.tBtn_artist_mc.btn_text1.text = "";
      _root.iPod_All_Mc.tab_btn_mc.tBtn_artist_mc.btn_text2.text = "";
   }
   switch(Number(bf_sts_com.STUP_COM_DSPLNG))
   {
      case M_SET_LNG_ESP_NA:
         _root.iPod_All_Mc.tab_btn_mc.tBtn_genre_mc.mullan_mc.gotoAndStop(3);
         _root.iPod_All_Mc.tab_btn_mc.tBtn_genre_mc.btn_text.text = "";
         _root.iPod_All_Mc.tab_btn_mc.tBtn_genre_mc.btn_text1.text = "";
         _root.iPod_All_Mc.tab_btn_mc.tBtn_genre_mc.btn_text2.text = "";
         break;
      case M_SET_LNG_ESP_EU:
         _root.iPod_All_Mc.tab_btn_mc.tBtn_genre_mc.mullan_mc.gotoAndStop(2);
         _root.iPod_All_Mc.tab_btn_mc.tBtn_genre_mc.btn_text.text = "";
         _root.iPod_All_Mc.tab_btn_mc.tBtn_genre_mc.btn_text1.text = "";
         _root.iPod_All_Mc.tab_btn_mc.tBtn_genre_mc.btn_text2.text = "";
         break;
      default:
         _root.iPod_All_Mc.tab_btn_mc.tBtn_genre_mc.mullan_mc.gotoAndStop(1);
         _root.iPod_All_Mc.tab_btn_mc.tBtn_genre_mc.btn_text.text = bf_sts_Ipd.STUP_IPD_STR_BTNSONG;
         _root.iPod_All_Mc.tab_btn_mc.tBtn_genre_mc.btn_text1.text = bf_sts_Ipd.STUP_IPD_STR_BTNSONG1;
         _root.iPod_All_Mc.tab_btn_mc.tBtn_genre_mc.btn_text2.text = bf_sts_Ipd.STUP_IPD_STR_BTNSONG2;
   }
   _root.iPod_All_Mc.tab_btn_mc.tBtn_other_mc.btn_text.text = bf_sts_Ipd.STUP_IPD_STR_BTNOTHER;
   _root.iPod_All_Mc.tab_btn_mc.tBtn_other_mc.btn_text1.text = bf_sts_Ipd.STUP_IPD_STR_BTNOTHER1;
   _root.iPod_All_Mc.tab_btn_mc.tBtn_other_mc.btn_text2.text = bf_sts_Ipd.STUP_IPD_STR_BTNOTHER2;
   if(Number(bf_sts_com.STUP_COM_DSPLNG) == M_SET_LNG_POL)
   {
      _root.iPod_All_Mc.btn_sel_mc.mullan_mc.gotoAndStop(2);
      _root.iPod_All_Mc.btn_sel_mc.btn_text.text = "";
   }
   else
   {
      _root.iPod_All_Mc.btn_sel_mc.mullan_mc.gotoAndStop(1);
      _root.iPod_All_Mc.btn_sel_mc.btn_text.text = bf_sts_Ipd.STUP_IPD_STR_BTNSEARCH;
   }
   _root.iPod_All_Mc.btn_video_mc.btn_text.text = bf_sts_Ipd.STUP_IPD_STR_BTNVIDEO;
   _root.iPod_All_Mc.btn_prefence_mc.btn_text.text = bf_sts_Ipd.STUP_IPD_STR_BTNSETTING;
   fc_com_IpdBtnColUpd();
   if(_root.ons == ON)
   {
      fc_com_OnsSetStsIpd();
   }
}
function fc_com_IpdSetTrk()
{
   var _loc2_;
   var _loc5_;
   var _loc4_;
   var _loc3_;
   var _loc6_;
   if(Number(bf_sts_Ipd.STUP_IPD_STS_ATRTRK) == DRW_STSATR_CLR)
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
   _loc2_ = Number(bf_sts_Ipd.STUP_IPD_STS_TRKNUM);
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
   _loc2_ = Number(bf_sts_Ipd.STUP_IPD_STS_TRKCNT);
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
function fc_com_IpdSetTim()
{
   var _loc2_;
   var _loc5_;
   var _loc4_;
   var _loc3_;
   if(Number(bf_sts_Ipd.STUP_IPD_STS_ATRTIME) == DRW_STSATR_CLR)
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
      _root.iPod_All_Mc.ply_hour1_mc.gotoAndStop(1);
      _root.iPod_All_Mc.ply_hour2_mc.gotoAndStop(1);
      _root.iPod_All_Mc.ply_min1_mc.gotoAndStop(1);
      _root.iPod_All_Mc.ply_min2_mc.gotoAndStop(1);
      _root.iPod_All_Mc.ply_sec1_mc.gotoAndStop(1);
      _root.iPod_All_Mc.ply_sec2_mc.gotoAndStop(1);
      _root.iPod_All_Mc.plyhour.gotoAndStop(1);
      _root.iPod_All_Mc.plymin.gotoAndStop(1);
      _root.iPod_All_Mc.plysec.gotoAndStop(1);
      _root.iPod_All_Mc.all_hour1_mc.gotoAndStop(1);
      _root.iPod_All_Mc.all_hour2_mc.gotoAndStop(1);
      _root.iPod_All_Mc.all_min1_mc.gotoAndStop(1);
      _root.iPod_All_Mc.all_min2_mc.gotoAndStop(1);
      _root.iPod_All_Mc.all_sec1_mc.gotoAndStop(1);
      _root.iPod_All_Mc.all_sec2_mc.gotoAndStop(1);
      _root.iPod_All_Mc.allhour.gotoAndStop(1);
      _root.iPod_All_Mc.allmin.gotoAndStop(1);
      _root.iPod_All_Mc.allsec.gotoAndStop(1);
      _root.iPod_All_Mc.timebar.gotoAndStop(1);
      return undefined;
   }
   if(bf_sts_Ipd.STUP_IPD_STS_PLYHOUR == "")
   {
      _root.Av_Mult_Mc.hourm_mc.gotoAndStop(1);
      _root.Av_Mult_Mc.hour1_mc.gotoAndStop(1);
      _root.Av_Mult_Mc.hour2_mc.gotoAndStop(1);
      _root.Av_Mult_Mc.plyhour_mc.gotoAndStop(1);
   }
   else
   {
      if(bf_sts_Ipd.STUP_IPD_STS_PLYHOUR.substr(0,1) == "-")
      {
         _loc2_ = bf_sts_Ipd.STUP_IPD_STS_PLYHOUR.substr(1,bf_sts_Ipd.STUP_IPD_STS_PLYHOUR.length - 1);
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
         _loc2_ = Number(bf_sts_Ipd.STUP_IPD_STS_PLYHOUR);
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
   if(bf_sts_Ipd.STUP_IPD_STS_PLYMIN.substr(0,1) == "-")
   {
      _loc2_ = bf_sts_Ipd.STUP_IPD_STS_PLYMIN.substr(1,bf_sts_Ipd.STUP_IPD_STS_PLYMIN.length - 1);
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
      _loc2_ = Number(bf_sts_Ipd.STUP_IPD_STS_PLYMIN);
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
   _loc2_ = Number(bf_sts_Ipd.STUP_IPD_STS_PLYSEC);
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
   if(bf_sts_Ipd.STUP_IPD_STS_PLYHOUR == "")
   {
      _root.iPod_All_Mc.ply_hour1_mc.gotoAndStop(1);
      _root.iPod_All_Mc.ply_hour2_mc.gotoAndStop(1);
      _root.iPod_All_Mc.plyhour.gotoAndStop(1);
   }
   else
   {
      if(bf_sts_Ipd.STUP_IPD_STS_PLYHOUR.substr(0,1) == "-")
      {
         _root.iPod_All_Mc.ply_hour1_mc.gotoAndStop(1);
         _root.iPod_All_Mc.ply_hour2_mc.gotoAndStop(2);
      }
      else
      {
         _loc2_ = Number(bf_sts_Ipd.STUP_IPD_STS_PLYHOUR);
         _loc4_ = _loc2_ / 10 >> 0;
         _loc3_ = _loc2_ % 10 >> 0;
         if(_loc2_ >= 10)
         {
            _root.iPod_All_Mc.ply_hour1_mc.gotoAndStop(_loc4_ + 2);
            _root.iPod_All_Mc.ply_hour2_mc.gotoAndStop(_loc3_ + 2);
         }
         else
         {
            _root.iPod_All_Mc.ply_hour1_mc.gotoAndStop(1);
            _root.iPod_All_Mc.ply_hour2_mc.gotoAndStop(_loc3_ + 2);
         }
      }
      _root.iPod_All_Mc.plyhour.gotoAndStop(2);
   }
   if(bf_sts_Ipd.STUP_IPD_STS_PLYMIN.substr(0,1) == "-")
   {
      _root.iPod_All_Mc.ply_min1_mc.gotoAndStop(1);
      _root.iPod_All_Mc.ply_min2_mc.gotoAndStop(2);
   }
   else
   {
      _loc2_ = Number(bf_sts_Ipd.STUP_IPD_STS_PLYMIN);
      _loc4_ = _loc2_ / 10 >> 0;
      _loc3_ = _loc2_ % 10 >> 0;
      if(_loc2_ >= 10)
      {
         _root.iPod_All_Mc.ply_min1_mc.gotoAndStop(_loc4_ + 2);
         _root.iPod_All_Mc.ply_min2_mc.gotoAndStop(_loc3_ + 2);
      }
      else
      {
         _root.iPod_All_Mc.ply_min1_mc.gotoAndStop(1);
         _root.iPod_All_Mc.ply_min2_mc.gotoAndStop(_loc3_ + 2);
      }
   }
   _root.iPod_All_Mc.plymin.gotoAndStop(2);
   if(bf_sts_Ipd.STUP_IPD_STS_PLYHOUR.substr(0,1) == "-" || bf_sts_Ipd.STUP_IPD_STS_PLYMIN.substr(0,1) == "-")
   {
      _root.iPod_All_Mc.ply_sec1_mc.gotoAndStop(2);
      _root.iPod_All_Mc.ply_sec2_mc.gotoAndStop(2);
   }
   else
   {
      _loc2_ = Number(bf_sts_Ipd.STUP_IPD_STS_PLYSEC);
      _loc4_ = _loc2_ / 10 >> 0;
      _loc3_ = _loc2_ % 10 >> 0;
      if(_loc2_ >= 10)
      {
         _root.iPod_All_Mc.ply_sec1_mc.gotoAndStop(_loc4_ + 2);
         _root.iPod_All_Mc.ply_sec2_mc.gotoAndStop(_loc3_ + 2);
      }
      else
      {
         _root.iPod_All_Mc.ply_sec1_mc.gotoAndStop(2);
         _root.iPod_All_Mc.ply_sec2_mc.gotoAndStop(_loc3_ + 2);
      }
   }
   _root.iPod_All_Mc.plysec.gotoAndStop(2);
   if(bf_sts_Ipd.STUP_IPD_STS_PLYHOUR == "")
   {
      _root.iPod_All_Mc.ply_hour1_mc._x = -500;
      _root.iPod_All_Mc.ply_hour2_mc._x = -500;
      _root.iPod_All_Mc.ply_min1_mc._x = 206;
      _root.iPod_All_Mc.ply_min2_mc._x = 215;
      _root.iPod_All_Mc.ply_sec1_mc._x = 230;
      _root.iPod_All_Mc.ply_sec2_mc._x = 239;
      _root.iPod_All_Mc.plyhour._x = -500;
      _root.iPod_All_Mc.plymin._x = 225;
      _root.iPod_All_Mc.plysec._x = 250;
   }
   else
   {
      _root.iPod_All_Mc.ply_hour1_mc._x = 207;
      _root.iPod_All_Mc.ply_hour2_mc._x = 216;
      _root.iPod_All_Mc.ply_min1_mc._x = 234;
      _root.iPod_All_Mc.ply_min2_mc._x = 243;
      _root.iPod_All_Mc.ply_sec1_mc._x = 258;
      _root.iPod_All_Mc.ply_sec2_mc._x = 267;
      _root.iPod_All_Mc.plyhour._x = 226;
      _root.iPod_All_Mc.plymin._x = 253;
      _root.iPod_All_Mc.plysec._x = 278;
   }
   if(bf_sts_Ipd.STUP_IPD_STS_ALLHOUR == "")
   {
      _root.iPod_All_Mc.all_hour1_mc.gotoAndStop(1);
      _root.iPod_All_Mc.all_hour2_mc.gotoAndStop(1);
      _root.iPod_All_Mc.allhour.gotoAndStop(1);
   }
   else
   {
      _loc2_ = Number(bf_sts_Ipd.STUP_IPD_STS_ALLHOUR);
      _loc4_ = _loc2_ / 10 >> 0;
      _loc3_ = _loc2_ % 10 >> 0;
      if(_loc2_ >= 10)
      {
         _root.iPod_All_Mc.all_hour1_mc.gotoAndStop(_loc4_ + 2);
         _root.iPod_All_Mc.all_hour2_mc.gotoAndStop(_loc3_ + 2);
      }
      else
      {
         _root.iPod_All_Mc.all_hour1_mc.gotoAndStop(1);
         _root.iPod_All_Mc.all_hour2_mc.gotoAndStop(_loc3_ + 2);
      }
      _root.iPod_All_Mc.allhour.gotoAndStop(2);
   }
   _loc2_ = Number(bf_sts_Ipd.STUP_IPD_STS_ALLMIN);
   _loc4_ = _loc2_ / 10 >> 0;
   _loc3_ = _loc2_ % 10 >> 0;
   if(_loc2_ >= 10)
   {
      _root.iPod_All_Mc.all_min1_mc.gotoAndStop(_loc4_ + 2);
      _root.iPod_All_Mc.all_min2_mc.gotoAndStop(_loc3_ + 2);
   }
   else
   {
      _root.iPod_All_Mc.all_min1_mc.gotoAndStop(1);
      _root.iPod_All_Mc.all_min2_mc.gotoAndStop(_loc3_ + 2);
   }
   _root.iPod_All_Mc.allmin.gotoAndStop(2);
   _loc2_ = Number(bf_sts_Ipd.STUP_IPD_STS_ALLSEC);
   _loc4_ = _loc2_ / 10 >> 0;
   _loc3_ = _loc2_ % 10 >> 0;
   if(_loc2_ >= 10)
   {
      _root.iPod_All_Mc.all_sec1_mc.gotoAndStop(_loc4_ + 2);
      _root.iPod_All_Mc.all_sec2_mc.gotoAndStop(_loc3_ + 2);
   }
   else
   {
      _root.iPod_All_Mc.all_sec1_mc.gotoAndStop(2);
      _root.iPod_All_Mc.all_sec2_mc.gotoAndStop(_loc3_ + 2);
   }
   _root.iPod_All_Mc.allsec.gotoAndStop(2);
   if(bf_sts_Ipd.STUP_IPD_STS_PLYMIN.substr(0,1) == "-" || bf_sts_Ipd.STUP_IPD_STS_PLYHOUR.substr(0,1) == "-")
   {
      _root.iPod_All_Mc.timebar.gotoAndStop(1);
   }
   else
   {
      ply_tim = Number(bf_sts_Ipd.STUP_IPD_STS_PLYMIN) * 60 + Number(bf_sts_Ipd.STUP_IPD_STS_PLYSEC);
      if(bf_sts_Ipd.STUP_IPD_STS_PLYHOUR != "")
      {
         ply_tim += Number(bf_sts_Ipd.STUP_IPD_STS_PLYHOUR) * 3600;
      }
      all_tim = Number(bf_sts_Ipd.STUP_IPD_STS_ALLMIN) * 60 + Number(bf_sts_Ipd.STUP_IPD_STS_ALLSEC);
      if(bf_sts_Ipd.STUP_IPD_STS_ALLHOUR != "")
      {
         all_tim += Number(bf_sts_Ipd.STUP_IPD_STS_ALLHOUR) * 3600;
      }
      if(ply_tim == 0)
      {
         _root.iPod_All_Mc.timebar.gotoAndStop(1);
      }
      else
      {
         _root.iPod_All_Mc.timebar.gotoAndStop(2);
         per = ply_tim / all_tim;
         if(per < 0)
         {
            _root.iPod_All_Mc.timebar.gotoAndStop(1);
         }
         else if(per > 1)
         {
            _root.iPod_All_Mc.timebar.gotoAndStop(2);
            _root.iPod_All_Mc.timebar._width = 262;
         }
         else
         {
            _root.iPod_All_Mc.timebar.gotoAndStop(2);
            _root.iPod_All_Mc.timebar._width = per * 262;
         }
      }
   }
}
function fc_com_IpdBtnColUpd()
{
   var _loc2_;
   var _loc4_;
   var _loc3_ = new Array();
   _loc3_[0] = _root.iPod_All_Mc.tab_music_mc.tBtn_List1_mc;
   _loc3_[1] = _root.iPod_All_Mc.tab_music_mc.tBtn_List2_mc;
   _loc3_[2] = _root.iPod_All_Mc.tab_music_mc.tBtn_List3_mc;
   _loc3_[3] = _root.iPod_All_Mc.tab_music_mc.tBtn_List4_mc;
   _loc3_[4] = _root.iPod_All_Mc.tab_music_mc.tBtn_List5_mc;
   _loc3_[5] = _root.iPod_All_Mc.tab_music_mc.tBtn_List6_mc;
   _loc4_ = M_LST_UPDATE_OK;
   _loc2_ = 0;
   while(_loc2_ < M_LST_NUM)
   {
      if(_root.tsw_inp == _loc3_[_loc2_])
      {
         _loc4_ = M_LST_UPDATE_NG;
         break;
      }
      _loc2_ = _loc2_ + 1;
   }
   _root.ipd_btn_shuf = fc_com_SkinClrBtnUpd(_root.ipd_btn_shuf,_root.Av_Mult_Mc.SkinChg_shufflesongs_mc,Number(bf_sts_Ipd.STUP_IPD_BTN_SHULE));
   _root.ipd_btn_video = fc_com_SkinClrBtnUpd(_root.ipd_btn_video,_root.iPod_All_Mc.SkinChg_video_mc,Number(bf_sts_Ipd.STUP_IPD_BTN_VIDEO));
   _root.ipd_btn_src1 = fc_com_SkinClrScrBtnUpd(_root.ipd_btn_src1,_root.iPod_All_Mc.SkinChg_tab1_mc,Number(bf_sts_Ipd.STUP_IPD_BTN_ABMSCR));
   _root.ipd_btn_src2 = fc_com_SkinClrScrBtnUpd(_root.ipd_btn_src2,_root.iPod_All_Mc.SkinChg_tab2_mc,Number(bf_sts_Ipd.STUP_IPD_BTN_SNGSCR));
   _root.ipd_btn_src3 = fc_com_SkinClrScrBtnUpd(_root.ipd_btn_src3,_root.iPod_All_Mc.SkinChg_tab3_mc,Number(bf_sts_Ipd.STUP_IPD_BTN_ARTSCR));
   _root.ipd_vbtn_lst1 = fc_com_SkinClrBtnUpd(_root.ipd_vbtn_lst1,_root.iPod_All_Mc.tab_video_mc.SkinChg_List1_mc,Number(bf_sts_Ipd.STUP_IPD_BTN_LSTSEL1));
   _root.ipd_vbtn_lst2 = fc_com_SkinClrBtnUpd(_root.ipd_vbtn_lst2,_root.iPod_All_Mc.tab_video_mc.SkinChg_List2_mc,Number(bf_sts_Ipd.STUP_IPD_BTN_LSTSEL2));
   _root.ipd_vbtn_lst3 = fc_com_SkinClrBtnUpd(_root.ipd_vbtn_lst3,_root.iPod_All_Mc.tab_video_mc.SkinChg_List3_mc,Number(bf_sts_Ipd.STUP_IPD_BTN_LSTSEL3));
   _root.ipd_vbtn_lst4 = fc_com_SkinClrBtnUpd(_root.ipd_vbtn_lst4,_root.iPod_All_Mc.tab_video_mc.SkinChg_List4_mc,Number(bf_sts_Ipd.STUP_IPD_BTN_LSTSEL4));
   _root.ipd_vbtn_lst5 = fc_com_SkinClrBtnUpd(_root.ipd_vbtn_lst5,_root.iPod_All_Mc.tab_video_mc.SkinChg_List5_mc,Number(bf_sts_Ipd.STUP_IPD_BTN_LSTSEL5));
   _root.ipd_vbtn_lst6 = fc_com_SkinClrBtnUpd(_root.ipd_vbtn_lst6,_root.iPod_All_Mc.tab_video_mc.SkinChg_List6_mc,Number(bf_sts_Ipd.STUP_IPD_BTN_LSTSEL6));
   _root.ipd_vbtn_srhup = fc_com_SkinClrBtnUpd(_root.ipd_vbtn_srhup,_root.iPod_All_Mc.tab_video_mc.SkinChg_SearchUp_mc,Number(bf_sts_Ipd.STUP_IPD_BTN_ALHUP));
   _root.ipd_vbtn_srhdn = fc_com_SkinClrBtnUpd(_root.ipd_vbtn_srhdn,_root.iPod_All_Mc.tab_video_mc.SkinChg_SearchDown_mc,Number(bf_sts_Ipd.STUP_IPD_BTN_ALHDN));
   _root.ipd_vbtn_up = fc_com_SkinClrBtnUpd(_root.ipd_vbtn_up,_root.iPod_All_Mc.tab_video_mc.SkinChg_ListUp_mc,Number(bf_sts_Ipd.STUP_IPD_BTN_LSTUP));
   _root.ipd_vbtn_dn = fc_com_SkinClrBtnUpd(_root.ipd_vbtn_dn,_root.iPod_All_Mc.tab_video_mc.SkinChg_ListDown_mc,Number(bf_sts_Ipd.STUP_IPD_BTN_LISTDN));
   if(_loc4_ == M_LST_UPDATE_OK)
   {
      _root.ipd_mbtn_lst1 = fc_com_SkinClrBtnUpd(_root.ipd_mbtn_lst1,_root.iPod_All_Mc.tab_music_mc.SkinChg_List1_mc,Number(bf_sts_Ipd.STUP_IPD_BTN_LSTSEL1));
      _root.ipd_mbtn_lst2 = fc_com_SkinClrBtnUpd(_root.ipd_mbtn_lst2,_root.iPod_All_Mc.tab_music_mc.SkinChg_List2_mc,Number(bf_sts_Ipd.STUP_IPD_BTN_LSTSEL2));
      _root.ipd_mbtn_lst3 = fc_com_SkinClrBtnUpd(_root.ipd_mbtn_lst3,_root.iPod_All_Mc.tab_music_mc.SkinChg_List3_mc,Number(bf_sts_Ipd.STUP_IPD_BTN_LSTSEL3));
      _root.ipd_mbtn_lst4 = fc_com_SkinClrBtnUpd(_root.ipd_mbtn_lst4,_root.iPod_All_Mc.tab_music_mc.SkinChg_List4_mc,Number(bf_sts_Ipd.STUP_IPD_BTN_LSTSEL4));
      _root.ipd_mbtn_lst5 = fc_com_SkinClrBtnUpd(_root.ipd_mbtn_lst5,_root.iPod_All_Mc.tab_music_mc.SkinChg_List5_mc,Number(bf_sts_Ipd.STUP_IPD_BTN_LSTSEL5));
      _root.ipd_mbtn_lst6 = fc_com_SkinClrBtnUpd(_root.ipd_mbtn_lst6,_root.iPod_All_Mc.tab_music_mc.SkinChg_List6_mc,Number(bf_sts_Ipd.STUP_IPD_BTN_LSTSEL6));
      _root.ipd_mbtn_srhup = fc_com_SkinClrBtnUpd(_root.ipd_mbtn_srhup,_root.iPod_All_Mc.tab_music_mc.SkinChg_SearchUp_mc,Number(bf_sts_Ipd.STUP_IPD_BTN_ALHUP));
      _root.ipd_mbtn_srhdn = fc_com_SkinClrBtnUpd(_root.ipd_mbtn_srhdn,_root.iPod_All_Mc.tab_music_mc.SkinChg_SearchDown_mc,Number(bf_sts_Ipd.STUP_IPD_BTN_ALHDN));
      _root.ipd_mbtn_up = fc_com_SkinClrBtnUpd(_root.ipd_mbtn_up,_root.iPod_All_Mc.tab_music_mc.SkinChg_ListUp_mc,Number(bf_sts_Ipd.STUP_IPD_BTN_LSTUP));
      _root.ipd_mbtn_dn = fc_com_SkinClrBtnUpd(_root.ipd_mbtn_dn,_root.iPod_All_Mc.tab_music_mc.SkinChg_ListDown_mc,Number(bf_sts_Ipd.STUP_IPD_BTN_LSTDN));
   }
}
if(this.nCurrentDispMode == this.N_MODE_NV)
{
   this.Av_Mult_Mc._x = this.N_MULTX_NV;
   this.iPod_All_Mc._x = this.N_FULLX_NV;
}
else if(this.nCurrentDispMode == this.N_MODE_MULT)
{
   this.Av_Mult_Mc._x = this.N_MULTX_MULT;
   this.iPod_All_Mc._x = this.N_FULLX_MULT;
   _root.Av_Mult_Mc.Pat_AvDisp_132x50_Mc._x = 58;
   _root.Av_Mult_Mc.Pat_AvDisp2_132x50_Mc._x = -1000;
}
else
{
   this.Av_Mult_Mc._x = this.N_MULTX_AV;
   this.iPod_All_Mc._x = this.N_FULLX_AV;
   _root.Av_Mult_Mc.Pat_AvDisp_132x50_Mc._x = -1000;
   _root.Av_Mult_Mc.Pat_AvDisp2_132x50_Mc._x = 58;
}
_root.Av_Mult_Mc.time_mc._y = N_TIME_POS_Y;
