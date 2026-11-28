function fc_com_IpdSetSetHdlr()
{
   _root.iPod_Setting_Mc.btn_repeatOn_mc.onPress = fc_btn_IpdSetRptOnPressHdlr;
   _root.iPod_Setting_Mc.btn_repeatOn_mc.onRelease = fc_btn_IpdSetRptOnReleaseHdlr;
   _root.iPod_Setting_Mc.btn_repeatOn_mc.onReleaseOutside = fc_btn_IpdSetRptONReleaseHdlr;
   _root.iPod_Setting_Mc.btn_repeatOff_mc.onPress = fc_btn_IpdSetRptOffPressHdlr;
   _root.iPod_Setting_Mc.btn_repeatOff_mc.onRelease = fc_btn_IpdSetRptOffReleaseHdlr;
   _root.iPod_Setting_Mc.btn_repeatOff_mc.onReleaseOutside = fc_btn_IpdSetRptOffReleaseHdlr;
   _root.iPod_Setting_Mc.btn_shufAlbum_mc.onPress = fc_btn_IpdSetShlAbmPressHdlr;
   _root.iPod_Setting_Mc.btn_shufAlbum_mc.onRelease = fc_btn_IpdSetShlAbmReleaseHdlr;
   _root.iPod_Setting_Mc.btn_shufAlbum_mc.onReleaseOutside = fc_btn_IpdSetShlAbmReleaseHdlr;
   _root.iPod_Setting_Mc.btn_shufSong_mc.onPress = fc_btn_IpdSetShlSngPressHdlr;
   _root.iPod_Setting_Mc.btn_shufSong_mc.onRelease = fc_btn_IpdSetShlSngReleaseHdlr;
   _root.iPod_Setting_Mc.btn_shufSong_mc.onReleaseOutside = fc_btn_IpdSetShlSngReleaseHdlr;
   _root.iPod_Setting_Mc.btn_shufOff_mc.onPress = fc_btn_IpdSetShlOffPressHdlr;
   _root.iPod_Setting_Mc.btn_shufOff_mc.onRelease = fc_btn_IpdSetShlOffReleaseHdlr;
   _root.iPod_Setting_Mc.btn_shufOff_mc.onReleaseOutside = fc_btn_IpdSetShlOffReleaseHdlr;
   _root.iPod_Setting_Mc.btn_slow_mc.onPress = fc_btn_IpdSetSpdSlwPressHdlr;
   _root.iPod_Setting_Mc.btn_slow_mc.onRelease = fc_btn_IpdSetSpdSlwReleaseHdlr;
   _root.iPod_Setting_Mc.btn_slow_mc.onReleaseOutside = fc_btn_IpdSetSpdSlwReleaseHdlr;
   _root.iPod_Setting_Mc.btn_normal_mc.onPress = fc_btn_IpdSetSpdNmlPressHdlr;
   _root.iPod_Setting_Mc.btn_normal_mc.onRelease = fc_btn_IpdSetSpdNmlReleaseHdlr;
   _root.iPod_Setting_Mc.btn_normal_mc.onReleaseOutside = fc_btn_IpdSetSpdNmlReleaseHdlr;
   _root.iPod_Setting_Mc.btn_fast_mc.onPress = fc_btn_IpdSetSpdFstPressHdlr;
   _root.iPod_Setting_Mc.btn_fast_mc.onRelease = fc_btn_IpdSetSpdFstReleaseHdlr;
   _root.iPod_Setting_Mc.btn_fast_mc.onReleaseOutside = fc_btn_IpdSetSpdFstReleaseHdlr;
   _root.iPod_Setting_Mc.btn_back_mc.onPress = fc_btn_IpdSetBckPressHdlr;
   _root.iPod_Setting_Mc.btn_back_mc.onRelease = fc_btn_IpdSetBckReleaseHdlr;
   _root.iPod_Setting_Mc.btn_back_mc.onReleaseOutside = fc_btn_IpdSetBckReleaseHdlr;
   _root.iPod_Setting_Mc.non_mc.onPress = fc_btn_NonPressHdlr;
}
function fc_com_IpdSetDelHdlr()
{
   _root.tsw_inp = null;
   delete _root.iPod_Setting_Mc.btn_repeatOn_mc.onPress;
   delete _root.iPod_Setting_Mc.btn_repeatOn_mc.onRelease;
   delete _root.iPod_Setting_Mc.btn_repeatOn_mc.onReleaseOutside;
   delete _root.iPod_Setting_Mc.btn_repeatOff_mc.onPress;
   delete _root.iPod_Setting_Mc.btn_repeatOff_mc.onRelease;
   delete _root.iPod_Setting_Mc.btn_repeatOff_mc.onReleaseOutside;
   delete _root.iPod_Setting_Mc.btn_shufAlbum_mc.onPress;
   delete _root.iPod_Setting_Mc.btn_shufAlbum_mc.onRelease;
   delete _root.iPod_Setting_Mc.btn_shufAlbum_mc.onReleaseOutside;
   delete _root.iPod_Setting_Mc.btn_shufSong_mc.onPress;
   delete _root.iPod_Setting_Mc.btn_shufSong_mc.onRelease;
   delete _root.iPod_Setting_Mc.btn_shufSong_mc.onReleaseOutside;
   delete _root.iPod_Setting_Mc.btn_shufOff_mc.onPress;
   delete _root.iPod_Setting_Mc.btn_shufOff_mc.onRelease;
   delete _root.iPod_Setting_Mc.btn_shufOff_mc.onReleaseOutside;
   delete _root.iPod_Setting_Mc.btn_slow_mc.onPress;
   delete _root.iPod_Setting_Mc.btn_slow_mc.onRelease;
   delete _root.iPod_Setting_Mc.btn_slow_mc.onReleaseOutside;
   delete _root.iPod_Setting_Mc.btn_normal_mc.onPress;
   delete _root.iPod_Setting_Mc.btn_normal_mc.onRelease;
   delete _root.iPod_Setting_Mc.btn_normal_mc.onReleaseOutside;
   delete _root.iPod_Setting_Mc.btn_fast_mc.onPress;
   delete _root.iPod_Setting_Mc.btn_fast_mc.onRelease;
   delete _root.iPod_Setting_Mc.btn_fast_mc.onReleaseOutside;
   delete _root.iPod_Setting_Mc.btn_back_mc.onPress;
   delete _root.iPod_Setting_Mc.btn_back_mc.onRelease;
   delete _root.iPod_Setting_Mc.btn_back_mc.onReleaseOutside;
   delete _root.iPod_Setting_Mc.non_mc.onPress;
}
function fc_com_IpdSetUpdSts()
{
   fc_com_SetBtn(_root.iPod_Setting_Mc.btn_repeatOn_mc,Number(bf_sts_IpdSet.STUP_IPDSET_BTN_RPTON));
   fc_com_SetBtn(_root.iPod_Setting_Mc.btn_repeatOff_mc,Number(bf_sts_IpdSet.STUP_IPDSET_BTN_RPTOFF));
   fc_com_SetBtn(_root.iPod_Setting_Mc.btn_shufAlbum_mc,Number(bf_sts_IpdSet.STUP_IPDSET_BTN_SHFLABM));
   fc_com_SetBtn(_root.iPod_Setting_Mc.btn_shufSong_mc,Number(bf_sts_IpdSet.STUP_IPDSET_BTN_SHFLSNG));
   fc_com_SetBtn(_root.iPod_Setting_Mc.btn_shufOff_mc,Number(bf_sts_IpdSet.STUP_IPDSET_BTN_SHFLOFF));
   fc_com_SetBtn(_root.iPod_Setting_Mc.btn_slow_mc,Number(bf_sts_IpdSet.STUP_IPDSET_BTN_ASPDSLW));
   fc_com_SetBtn(_root.iPod_Setting_Mc.btn_normal_mc,Number(bf_sts_IpdSet.STUP_IPDSET_BTN_ASPDNML));
   fc_com_SetBtn(_root.iPod_Setting_Mc.btn_fast_mc,Number(bf_sts_IpdSet.STUP_IPDSET_BTN_ASPDFST));
   fc_com_SetBtn(_root.iPod_Setting_Mc.btn_back_mc,Number(bf_sts_IpdSet.STUP_IPDSET_BTN_BACK));
   _root.iPod_Setting_Mc.btn_repeatOn_mc.btn_text.text = bf_sts_IpdSet.STUP_IPDSET_STR_BTNRPTON;
   _root.iPod_Setting_Mc.btn_repeatOff_mc.btn_text.text = bf_sts_IpdSet.STUP_IPDSET_STR_BTNRPTOFF;
   _root.iPod_Setting_Mc.btn_shufAlbum_mc.btn_text.text = bf_sts_IpdSet.STUP_IPDSET_STR_BTNAHFLABM;
   _root.iPod_Setting_Mc.btn_shufSong_mc.btn_text.text = bf_sts_IpdSet.STUP_IPDSET_STR_BTNAHFLSNG;
   _root.iPod_Setting_Mc.btn_shufOff_mc.btn_text.text = bf_sts_IpdSet.STUP_IPDSET_STR_BTNAHFLOFF;
   _root.iPod_Setting_Mc.btn_slow_mc.btn_text.text = bf_sts_IpdSet.STUP_IPDSET_STR_BTNASPDSLW;
   _root.iPod_Setting_Mc.btn_normal_mc.btn_text.text = bf_sts_IpdSet.STUP_IPDSET_STR_BTNASPDNML;
   _root.iPod_Setting_Mc.btn_fast_mc.btn_text.text = bf_sts_IpdSet.STUP_IPDSET_STR_BTNASPDFST;
   _root.iPod_Setting_Mc.preference_text.text = bf_sts_IpdSet.STUP_IPDSET_STR_TTLBAS;
   _root.iPod_Setting_Mc.repeat_text.text = bf_sts_IpdSet.STUP_IPDSET_STR_DSPRPT;
   _root.iPod_Setting_Mc.allShufflt_text.text = bf_sts_IpdSet.STUP_IPDSET_STR_DSPSHFL;
   _root.iPod_Setting_Mc.audioBook_text.text = bf_sts_IpdSet.STUP_IPDSET_STR_DSPASPD;
}
_root.Av_Mult_Mc.time_mc._y = N_TIME_POS_Y;
_root.iPod_Setting_Mc._x = 0;
_root.Av_Mult_Mc._x = 0;
_root.iPod_All_Mc._x = 0;
