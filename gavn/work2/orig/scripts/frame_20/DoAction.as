function fc_com_Mp3SetSetHdlr()
{
   _root.Mp3_Setting_Mc.btn_rpt_folder.onPress = fc_btn_Mp3SetRptFldPressHdlr;
   _root.Mp3_Setting_Mc.btn_rpt_folder.onRelease = fc_btn_Mp3SetRptFldReleaseHdlr;
   _root.Mp3_Setting_Mc.btn_rpt_folder.onReleaseOutside = fc_btn_Mp3SetRptFldReleaseHdlr;
   _root.Mp3_Setting_Mc.btn_rpt_song.onPress = fc_btn_Mp3SetRptFilPressHdlr;
   _root.Mp3_Setting_Mc.btn_rpt_song.onRelease = fc_btn_Mp3SetRptFilReleaseHdlr;
   _root.Mp3_Setting_Mc.btn_rpt_song.onReleaseOutside = fc_btn_Mp3SetRptFilReleaseHdlr;
   _root.Mp3_Setting_Mc.btn_rpt_off.onPress = fc_btn_Mp3SetRptOffPressHdlr;
   _root.Mp3_Setting_Mc.btn_rpt_off.onRelease = fc_btn_Mp3SetRptOffReleaseHdlr;
   _root.Mp3_Setting_Mc.btn_rpt_off.onReleaseOutside = fc_btn_Mp3SetRptOffReleaseHdlr;
   _root.Mp3_Setting_Mc.btn_rand_media.onPress = fc_btn_Mp3SetRandAllPressHdlr;
   _root.Mp3_Setting_Mc.btn_rand_media.onRelease = fc_btn_Mp3SetRandAllReleaseHdlr;
   _root.Mp3_Setting_Mc.btn_rand_media.onReleaseOutside = fc_btn_Mp3SetRandAllReleaseHdlr;
   _root.Mp3_Setting_Mc.btn_rand_folder.onPress = fc_btn_Mp3SetRandFldPressHdlr;
   _root.Mp3_Setting_Mc.btn_rand_folder.onRelease = fc_btn_Mp3SetRandFldReleaseHdlr;
   _root.Mp3_Setting_Mc.btn_rand_folder.onReleaseOutside = fc_btn_Mp3SetRandFldReleaseHdlr;
   _root.Mp3_Setting_Mc.btn_rand_off.onPress = fc_btn_Mp3SetRandOffPressHdlr;
   _root.Mp3_Setting_Mc.btn_rand_off.onRelease = fc_btn_Mp3SetRandOffReleaseHdlr;
   _root.Mp3_Setting_Mc.btn_rand_off.onReleaseOutside = fc_btn_Mp3SetRandOffReleaseHdlr;
   _root.Mp3_Setting_Mc.btn_close_mc.onPress = fc_btn_Mp3SetBckPressHdlr;
   _root.Mp3_Setting_Mc.btn_close_mc.onRelease = fc_btn_Mp3SetBckReleaseHdlr;
   _root.Mp3_Setting_Mc.btn_close_mc.onReleaseOutside = fc_btn_Mp3SetBckReleaseHdlr;
   _root.Mp3_Setting_Mc.non_mc.onPress = fc_btn_NonPressHdlr;
}
function fc_com_Mp3DelSetHdlr()
{
   delete _root.Mp3_Setting_Mc.btn_rpt_folder.onPress;
   delete _root.Mp3_Setting_Mc.btn_rpt_folder.onRelease;
   delete _root.Mp3_Setting_Mc.btn_rpt_folder.onReleaseOutside;
   delete _root.Mp3_Setting_Mc.btn_rpt_song.onPress;
   delete _root.Mp3_Setting_Mc.btn_rpt_song.onRelease;
   delete _root.Mp3_Setting_Mc.btn_rpt_song.onReleaseOutside;
   delete _root.Mp3_Setting_Mc.btn_rpt_off.onPress;
   delete _root.Mp3_Setting_Mc.btn_rpt_off.onRelease;
   delete _root.Mp3_Setting_Mc.btn_rpt_off.onReleaseOutside;
   delete _root.Mp3_Setting_Mc.btn_rand_media.onPress;
   delete _root.Mp3_Setting_Mc.btn_rand_media.onRelease;
   delete _root.Mp3_Setting_Mc.btn_rand_media.onReleaseOutside;
   delete _root.Mp3_Setting_Mc.btn_rand_folder.onPress;
   delete _root.Mp3_Setting_Mc.btn_rand_folder.onRelease;
   delete _root.Mp3_Setting_Mc.btn_rand_folder.onReleaseOutside;
   delete _root.Mp3_Setting_Mc.btn_rand_off.onPress;
   delete _root.Mp3_Setting_Mc.btn_rand_off.onRelease;
   delete _root.Mp3_Setting_Mc.btn_rand_off.onReleaseOutside;
   delete _root.Mp3_Setting_Mc.btn_close_mc.onPress;
   delete _root.Mp3_Setting_Mc.btn_close_mc.onRelease;
   delete _root.Mp3_Setting_Mc.btn_close_mc.onReleaseOutside;
   delete _root.Mp3_Setting_Mc.non_mc.onPress;
}
function fc_com_Mp3SetUpdSts()
{
   fc_com_SetBtn(_root.Mp3_Setting_Mc.btn_rpt_folder,Number(bf_sts_Mp3Set.STUP_MP3SET_BTN_RPTFLD));
   fc_com_SetBtn(_root.Mp3_Setting_Mc.btn_rpt_song,Number(bf_sts_Mp3Set.STUP_MP3SET_BTN_RPTFIL));
   fc_com_SetBtn(_root.Mp3_Setting_Mc.btn_rpt_off,Number(bf_sts_Mp3Set.STUP_MP3SET_BTN_RPTOFF));
   fc_com_SetBtn(_root.Mp3_Setting_Mc.btn_rand_media,Number(bf_sts_Mp3Set.STUP_MP3SET_BTN_RANDALL));
   fc_com_SetBtn(_root.Mp3_Setting_Mc.btn_rand_folder,Number(bf_sts_Mp3Set.STUP_MP3SET_BTN_RANDFLD));
   fc_com_SetBtn(_root.Mp3_Setting_Mc.btn_rand_off,Number(bf_sts_Mp3Set.STUP_MP3SET_BTN_RANDOFF));
   fc_com_SetBtn(_root.Mp3_Setting_Mc.btn_close_mc,Number(bf_sts_Mp3Set.STUP_MP3SET_BTN_BACK));
   _root.Mp3_Setting_Mc.btn_rpt_folder.btn_text.text = bf_sts_Mp3Set.STUP_MP3SET_STR_BTNRPTFLD;
   _root.Mp3_Setting_Mc.btn_rpt_song.btn_text.text = bf_sts_Mp3Set.STUP_MP3SET_STR_BTNRPTFIL;
   _root.Mp3_Setting_Mc.btn_rpt_off.btn_text.text = bf_sts_Mp3Set.STUP_MP3SET_STR_BTNRPTOFF;
   _root.Mp3_Setting_Mc.btn_rand_media.btn_text.text = bf_sts_Mp3Set.STUP_MP3SET_STR_BTNRANDALL;
   _root.Mp3_Setting_Mc.btn_rand_folder.btn_text.text = bf_sts_Mp3Set.STUP_MP3SET_STR_BTNRANDFLD;
   _root.Mp3_Setting_Mc.btn_rand_off.btn_text.text = bf_sts_Mp3Set.STUP_MP3SET_STR_BTNRANDOFF;
   _root.Mp3_Setting_Mc.title_txt.text = bf_sts_Mp3Set.STUP_MP3SET_STR_TTLBAS;
   _root.Mp3_Setting_Mc.rpt_txt.text = bf_sts_Mp3Set.STUP_MP3SET_STR_DSPRPT;
   _root.Mp3_Setting_Mc.rand_txt.text = bf_sts_Mp3Set.STUP_MP3SET_STR_DSPRAND1;
   _root.Mp3_Setting_Mc.rand_1_txt.text = bf_sts_Mp3Set.STUP_MP3SET_STR_DSPRAND2;
   _root.Mp3_Setting_Mc.rand_2_txt.text = bf_sts_Mp3Set.STUP_MP3SET_STR_DSPRAND3;
}
_root.Av_Mult_Mc.time_mc._y = N_TIME_POS_Y;
_root.Mp3_Setting_Mc._x = 0;
_root.Av_Mult_Mc._x = 0;
_root.Mp3_All_Mc._x = 0;
