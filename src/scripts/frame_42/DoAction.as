function fc_com_InVerSetHdlr()
{
   _root.Info2_Setting_Mc.btn_back_mc.onPress = fc_btn_InVerBckPressHdlr;
   _root.Info2_Setting_Mc.btn_back_mc.onRelease = fc_btn_InVerBckReleaseHdlr;
   _root.Info2_Setting_Mc.btn_back_mc.onReleaseOutside = fc_btn_InVerBckReleaseHdlr;
   _root.Info2_Setting_Mc.btn_map_mc.onPress = fc_btn_InVerMapPressHdlr;
   _root.Info2_Setting_Mc.btn_map_mc.onRelease = fc_btn_InVerMapReleaseHdlr;
   _root.Info2_Setting_Mc.btn_map_mc.onReleaseOutside = fc_btn_InVerMapReleaseHdlr;
   _root.Info2_Setting_Mc.non_mc.onPress = fc_btn_NonPressHdlr;
}
function fc_com_AmDelSetHdlr()
{
   _root.tsw_inp = null;
   delete _root.Info2_Setting_Mc.btn_back_mc.onPress;
   delete _root.Info2_Setting_Mc.btn_back_mc.onRelease;
   delete _root.Info2_Setting_Mc.btn_back_mc.onReleaseOutside;
   delete _root.Info2_Setting_Mc.btn_map_mc.onPress;
   delete _root.Info2_Setting_Mc.btn_map_mc.onRelease;
   delete _root.Info2_Setting_Mc.btn_map_mc.onReleaseOutside;
   delete _root.Info2_Setting_Mc.non_mc.onPress;
}
function fc_com_InVerUpdSts()
{
   fc_com_SetBtn(_root.Info2_Setting_Mc.btn_back_mc,Number(bf_sts_InVer.STUP_INVER_BTN_BACK));
   fc_com_SetBtn(_root.Info2_Setting_Mc.btn_map_mc,Number(bf_sts_InVer.STUP_INVER_BTN_MAP));
   _root.Info2_Setting_Mc.NaviDate_text.text = bf_sts_InVer.STUP_INVER_STS_NAVDAY;
   _root.Info2_Setting_Mc.NaviVer_text.text = bf_sts_InVer.STUP_INVER_STS_NAVVER;
   if(bf_sts_InVer.STUP_INVER_STS_NAVDAY == "" && bf_sts_InVer.STUP_INVER_STS_NAVVER == "")
   {
      _root.Info2_Setting_Mc.Pat_Base200x26_Mc1._y = 1000;
   }
   _root.Info2_Setting_Mc.AudioDate_text.text = bf_sts_InVer.STUP_INVER_STS_AUDDAY;
   _root.Info2_Setting_Mc.AudioVer_text.text = bf_sts_InVer.STUP_INVER_STS_AUDVER1 + bf_sts_InVer.STUP_INVER_STS_AUDVER2;
   _root.Info2_Setting_Mc.btn_map_mc.btn_text.text = bf_sts_InVer.STUP_INVER_STR_BTNMAP;
   _root.Info2_Setting_Mc.AVSoftwareVer_Text.text = bf_sts_InVer.STUP_INVER_STR_TTLBAS;
   _root.Info2_Setting_Mc.Navigation_text.text = bf_sts_InVer.STUP_INVER_STR_DSPNAV;
   _root.Info2_Setting_Mc.Audio_text.text = bf_sts_InVer.STUP_INVER_STR_DSPAUD;
}
_root.Info_All_Mc._x = 0;
_root.Av_Mult_Mc._x = 0;
