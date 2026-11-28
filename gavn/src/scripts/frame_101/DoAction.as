function fc_Pic_SkinClrBtnUpd()
{
   fc_comFirst_SkinClrBtnUpd(_root.Pct_All_Mc.SkinChg_play_mc,Number(bf_sts_Pct.STUP_PCT_BTN_SLIDE));
   fc_comFirst_SkinClrBtnUpd(_root.Pct_All_Mc.SkinChg_config_mc,Number(bf_sts_Pct.STUP_PCT_BTN_CONF));
   fc_comFirst_SkinClrBtnUpd(__root.Pct_All_Mc.SkinChg_lstup_mc,Number(bf_sts_Pct.STUP_PCT_BTN_UP));
   fc_comFirst_SkinClrBtnUpd(_root.Pct_All_Mc.SkinChg_lstdn_mc,Number(bf_sts_Pct.STUP_PCT_BTN_DOWN));
   fc_comFirst_SkinClrBtnUpd(_root.Pct_All_Mc.SkinChg_lst1_mc,Number(bf_sts_Pct.STUP_PCT_BTN_LST1));
   fc_comFirst_SkinClrBtnUpd(_root.Pct_All_Mc.SkinChg_lst2_mc,Number(bf_sts_Pct.STUP_PCT_BTN_LST2));
   fc_comFirst_SkinClrBtnUpd(_root.Pct_All_Mc.SkinChg_lst3_mc,Number(bf_sts_Pct.STUP_PCT_BTN_LST3));
   fc_comFirst_SkinClrBtnUpd(_root.Pct_All_Mc.SkinChg_lst4_mc,Number(bf_sts_Pct.STUP_PCT_BTN_LST4));
   fc_comFirst_SkinClrBtnUpd(_root.Pct_All_Mc.SkinChg_lst5_mc,Number(bf_sts_Pct.STUP_PCT_BTN_LST5));
   fc_comFirst_SkinClrBtnUpd(_root.Pct_All_Mc.SkinChg_lst6_mc,Number(bf_sts_Pct.STUP_PCT_BTN_LST6));
}
stop();
_root.fc_com_PctBtnDelHdl();
var _loc0_;
switch(Number(bf_sts_Pct.STUP_PCT_STS_MOD))
{
   case N_STS_PCT_FULSCR:
      _root.Pct_All_Mc.gotoAndStop("PIC_FULL");
      break;
   case N_STS_PCT_MAIN:
      _root.Pct_All_Mc.gotoAndStop("PIC_CTRL");
      ColorCh_mc1 = [_root.Pct_All_Mc.SkinChg_menu_mc,_root.Pct_All_Mc.SkinChg_rewind_mc,_root.Pct_All_Mc.SkinChg_fastfoward_mc,_root.Pct_All_Mc.SkinChg_play_mc,_root.Pct_All_Mc.SkinChg_startup_mc,_root.Pct_All_Mc.SkinChg_split_mc];
      break;
   case N_STS_PCT_MENU:
      _root.Pct_All_Mc.gotoAndStop("PIC_MENU");
      ColorCh_mc1 = [_root.Pct_All_Mc.SkinChg_select_mc,_root.Pct_All_Mc.SkinChg_config_mc];
      break;
   case N_STS_PCT_SLIDESHOW:
      _root.Pct_All_Mc.gotoAndStop("PIC_SLIDE");
      ColorCh_mc1 = [_root.Pct_All_Mc.SkinChg_minus_mc,_root.Pct_All_Mc.SkinChg_add_mc,_root.Pct_All_Mc.SkinChg_prev_mc,_root.Pct_All_Mc.SkinChg_next_mc];
      break;
   case N_STS_PCT_LIST:
      _root.Pct_All_Mc.gotoAndStop("PIC_LIST");
      ColorCh_mc1 = [_root.Pct_All_Mc.SkinChg_lstup_mc,_root.Pct_All_Mc.SkinChg_lstdn_mc,_root.Pct_All_Mc.SkinChg_lst1_mc,_root.Pct_All_Mc.SkinChg_lst2_mc,_root.Pct_All_Mc.SkinChg_lst3_mc,_root.Pct_All_Mc.SkinChg_lst4_mc,_root.Pct_All_Mc.SkinChg_lst5_mc,_root.Pct_All_Mc.SkinChg_lst6_mc];
      _root.Pct_All_Mc.img_mc.pct_mc.removeMovieClip();
      _root.Pct_All_Mc.img_mc.createEmptyMovieClip("pct_mc",_root.Pct_All_Mc.img_mc.getNextHighestDepth());
      _root.Pct_All_Mc.img_mc.pct_mc.loadMovie(loadImage);
      _root.Pct_All_Mc.img_mc.pct_mc.onPress = fc_btn_PctSmlWinPressHdlr;
      var _temp_2 = _root.Pct_All_Mc.img_mc.pct_mc;
      var _temp_1 = "onRelease";
      _root.Pct_All_Mc.img_mc.pct_mc.onReleaseOutside = _loc0_ = fc_btn_PctSmlWinReleaseHdlr;
      _temp_2[_temp_1] = _loc0_;
      _root.Pct_All_Mc.folder_text.text = bf_sts_Pct.STUP_PCT_STS_FOLDERNAME;
      _root.Pct_All_Mc.file_text.text = bf_sts_Pct.STUP_PCT_STS_FILENAME;
}
_root.fc_com_PctBtnSetHdl();
fc_Pic_SkinClrBtnUpd();
ColorCh_mc2 = [_root.Pct_All_Mc.Pat_Bg_Mc,_root.Pct_All_Mc.btn_screen_mc];
ColorCh_mc5 = [_root.Pct_All_Mc.Pat_AvDisp_480x50_Mc];
ColorCh_mc8 = [_root.Pct_All_Mc.Pat_Base190x26_1_Mc,_root.Pct_All_Mc.Pat_Base190x26_2_Mc,_root.Pct_All_Mc.Pat_Base116x26_1_Mc,_root.Pct_All_Mc.Pat_Base116x26_2_Mc,_root.Pct_All_Mc.Pat_Base190x26_3_Mc,_root.Pct_All_Mc.Pat_Base190x26_4_Mc];
ColorCh_mc12 = [_root.Pct_All_Mc.ind_scrollBase_mc];
if(nCurrentSkin == N_SKIN_BLUE)
{
   ColorCh_Cmd(ColorCh_mc1,ColorSet_Blue1);
   ColorCh_Cmd(ColorCh_mc2,ColorSet_Blue2);
   ColorCh_Cmd(ColorCh_mc5,ColorSet_Blue5);
   ColorCh_Cmd(ColorCh_mc8,ColorSet_Blue8);
   ColorCh_Cmd(ColorCh_mc12,ColorSet_Blue12);
}
else if(nCurrentSkin == N_SKIN_GREEN)
{
   ColorCh_Cmd(ColorCh_mc1,ColorSet_Green1);
   ColorCh_Cmd(ColorCh_mc2,ColorSet_Green2);
   ColorCh_Cmd(ColorCh_mc5,ColorSet_Green5);
   ColorCh_Cmd(ColorCh_mc8,ColorSet_Green8);
   ColorCh_Cmd(ColorCh_mc12,ColorSet_Green12);
}
else if(nCurrentSkin == N_SKIN_AMBER)
{
   ColorCh_Cmd(ColorCh_mc1,ColorSet_Amber1);
   ColorCh_Cmd(ColorCh_mc2,ColorSet_Amber2);
   ColorCh_Cmd(ColorCh_mc5,ColorSet_Amber5);
   ColorCh_Cmd(ColorCh_mc8,ColorSet_Amber8);
   ColorCh_Cmd(ColorCh_mc12,ColorSet_Amber12);
}
else
{
   ColorCh_Cmd(ColorCh_mc1,ColorSet_Black);
   ColorCh_Cmd(ColorCh_mc2,ColorSet_Black);
   ColorCh_Cmd(ColorCh_mc5,ColorSet_Black);
   ColorCh_Cmd(ColorCh_mc8,ColorSet_Black);
   ColorCh_Cmd(ColorCh_mc12,ColorSet_Black);
}
_root.fc_com_PctUpdSts();
_root.fc_com_PctUpdBtn();
