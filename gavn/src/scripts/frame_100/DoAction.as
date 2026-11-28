function fc_com_PctFulscrSetHdlr()
{
   _root.Pct_All_Mc.btn_screen_mc.onPress = fc_btn_PctFulScrPressHdlr;
   _root.Pct_All_Mc.btn_screen_mc.onRelease = _root.Pct_All_Mc.btn_screen_mc.onReleaseOutside = fc_btn_PctFulScrReleaseHdlr;
}
function fc_com_PctFulscrDelHdlr()
{
   delete _root.Pct_All_Mc.btn_screen_mc.onPress;
   delete _root.Pct_All_Mc.btn_screen_mc.onRelease;
   delete _root.Pct_All_Mc.btn_screen_mc.onReleaseOutside;
}
function fc_com_PctMainSetHdlr()
{
   _root.Pct_All_Mc.btn_menu_mc.onPress = fc_btn_PctMenuPressHdlr;
   _root.Pct_All_Mc.btn_menu_mc.onRelease = _root.Pct_All_Mc.btn_menu_mc.onReleaseOutside = fc_btn_PctMenuReleaseHdlr;
   _root.Pct_All_Mc.btn_rewind_mc.onPress = fc_btn_PctRewindPressHdlr;
   _root.Pct_All_Mc.btn_rewind_mc.onRelease = _root.Pct_All_Mc.btn_rewind_mc.onReleaseOutside = fc_btn_PctRewindReleaseHdlr;
   _root.Pct_All_Mc.btn_fastfoward_mc.onPress = fc_btn_PctFastforPressHdlr;
   _root.Pct_All_Mc.btn_fastfoward_mc.onRelease = _root.Pct_All_Mc.btn_fastfoward_mc.onReleaseOutside = fc_btn_PctFastforReleaseHdlr;
   _root.Pct_All_Mc.btn_play_mc.onPress = fc_btn_PctPlayPressHdlr;
   _root.Pct_All_Mc.btn_play_mc.onRelease = _root.Pct_All_Mc.btn_play_mc.onReleaseOutside = fc_btn_PctPlayReleaseHdlr;
   _root.Pct_All_Mc.btn_startup_mc.onPress = fc_btn_PctStartUpPressHdlr;
   _root.Pct_All_Mc.btn_startup_mc.onRelease = _root.Pct_All_Mc.btn_startup_mc.onReleaseOutside = fc_btn_PctStartUpReleaseHdlr;
   _root.Pct_All_Mc.btn_split_mc.onPress = fc_btn_PctSplitPressHdlr;
   _root.Pct_All_Mc.btn_split_mc.onRelease = _root.Pct_All_Mc.btn_split_mc.onReleaseOutside = fc_btn_PctSplitReleaseHdlr;
}
function fc_com_PctManiDelHdlr()
{
   delete _root.Pct_All_Mc.btn_menu_mc.onPress;
   delete _root.Pct_All_Mc.btn_menu_mc.onRelease;
   delete _root.Pct_All_Mc.btn_menu_mc.onReleaseOutside;
   delete _root.Pct_All_Mc.btn_rewind_mc.onPress;
   delete _root.Pct_All_Mc.btn_rewind_mc.onRelease;
   delete _root.Pct_All_Mc.btn_rewind_mc.onReleaseOutside;
   delete _root.Pct_All_Mc.btn_fastfoward_mc.onPress;
   delete _root.Pct_All_Mc.btn_fastfoward_mc.onRelease;
   delete _root.Pct_All_Mc.btn_fastfoward_mc.onReleaseOutside;
   delete _root.Pct_All_Mc.btn_play_mc.onPress;
   delete _root.Pct_All_Mc.btn_play_mc.onRelease;
   delete _root.Pct_All_Mc.btn_play_mc.onReleaseOutside;
   delete _root.Pct_All_Mc.btn_startup_mc.onPress;
   delete _root.Pct_All_Mc.btn_startup_mc.onRelease;
   delete _root.Pct_All_Mc.btn_startup_mc.onReleaseOutside;
   delete _root.Pct_All_Mc.btn_split_mc.onPress;
   delete _root.Pct_All_Mc.btn_split_mc.onRelease;
   delete _root.Pct_All_Mc.btn_split_mc.onReleaseOutside;
}
function fc_com_PctMenuSetHdlr()
{
   _root.Pct_All_Mc.btn_select_mc.onPress = fc_btn_PctSelPressHdlr;
   _root.Pct_All_Mc.btn_select_mc.onRelease = _root.Pct_All_Mc.btn_select_mc.onReleaseOutside = fc_btn_PctSelReleaseHdlr;
   _root.Pct_All_Mc.btn_config_mc.onPress = fc_btn_PctConfigPressHdlr;
   _root.Pct_All_Mc.btn_config_mc.onRelease = _root.Pct_All_Mc.btn_config_mc.onReleaseOutside = fc_btn_PctConfigReleaseHdlr;
}
function fc_com_PctMenuDelHdlr()
{
   delete _root.Pct_All_Mc.btn_select_mc.onPress;
   delete _root.Pct_All_Mc.btn_select_mc.onRelease;
   delete _root.Pct_All_Mc.btn_select_mc.onReleaseOutside;
   delete _root.Pct_All_Mc.btn_config_mc.onPress;
   delete _root.Pct_All_Mc.btn_config_mc.onRelease;
   delete _root.Pct_All_Mc.btn_config_mc.onReleaseOutside;
}
function fc_com_PctSlideSetHdlr()
{
   _root.Pct_All_Mc.btn_minus_mc.onPress = fc_btn_PctMinusPressHdlr;
   _root.Pct_All_Mc.btn_minus_mc.onRelease = _root.Pct_All_Mc.btn_minus_mc.onReleaseOutside = fc_btn_PctMinusReleaseHdlr;
   _root.Pct_All_Mc.btn_add_mc.onPress = fc_btn_PctAddPressHdlr;
   _root.Pct_All_Mc.btn_add_mc.onRelease = _root.Pct_All_Mc.btn_add_mc.onReleaseOutside = fc_btn_PctAddReleaseHdlr;
   _root.Pct_All_Mc.btn_prev_mc.onPress = fc_btn_PctPrePressHdlr;
   _root.Pct_All_Mc.btn_prev_mc.onRelease = _root.Pct_All_Mc.btn_prev_mc.onReleaseOutside = fc_btn_PctPreReleaseHdlr;
   _root.Pct_All_Mc.btn_next_mc.onPress = fc_btn_PctNxtPressHdlr;
   _root.Pct_All_Mc.btn_next_mc.onRelease = _root.Pct_All_Mc.btn_next_mc.onReleaseOutside = fc_btn_PctNxtReleaseHdlr;
}
function fc_com_PctSlideDelHdlr()
{
   delete _root.Pct_All_Mc.btn_minus_mc.onPress;
   delete _root.Pct_All_Mc.btn_minus_mc.onRelease;
   delete _root.Pct_All_Mc.btn_minus_mc.onReleaseOutside;
   delete _root.Pct_All_Mc.btn_add_mc.onPress;
   delete _root.Pct_All_Mc.btn_add_mc.onRelease;
   delete _root.Pct_All_Mc.btn_add_mc.onReleaseOutside;
   delete _root.Pct_All_Mc.btn_prev_mc.onPress;
   delete _root.Pct_All_Mc.btn_prev_mc.onRelease;
   delete _root.Pct_All_Mc.btn_prev_mc.onReleaseOutside;
   delete _root.Pct_All_Mc.btn_next_mc.onPress;
   delete _root.Pct_All_Mc.btn_next_mc.onRelease;
   delete _root.Pct_All_Mc.btn_next_mc.onReleaseOutside;
}
function fc_com_PctListSetHdlr()
{
   _root.Pct_All_Mc.btn_list1_mc.onPress = fc_btn_PctLst1PressHdlr;
   _root.Pct_All_Mc.btn_list1_mc.onRelease = _root.Pct_All_Mc.btn_list1_mc.onReleaseOutside = fc_btn_PctLst1ReleaseHdlr;
   _root.Pct_All_Mc.btn_list2_mc.onPress = fc_btn_PctLst2PressHdlr;
   _root.Pct_All_Mc.btn_list2_mc.onRelease = _root.Pct_All_Mc.btn_list2_mc.onReleaseOutside = fc_btn_PctLst2ReleaseHdlr;
   _root.Pct_All_Mc.btn_list3_mc.onPress = fc_btn_PctLst3PressHdlr;
   _root.Pct_All_Mc.btn_list3_mc.onRelease = _root.Pct_All_Mc.btn_list3_mc.onReleaseOutside = fc_btn_PctLst3ReleaseHdlr;
   _root.Pct_All_Mc.btn_list4_mc.onPress = fc_btn_PctLst4PressHdlr;
   _root.Pct_All_Mc.btn_list4_mc.onRelease = _root.Pct_All_Mc.btn_list4_mc.onReleaseOutside = fc_btn_PctLst4ReleaseHdlr;
   _root.Pct_All_Mc.btn_list5_mc.onPress = fc_btn_PctLst5PressHdlr;
   _root.Pct_All_Mc.btn_list5_mc.onRelease = _root.Pct_All_Mc.btn_list5_mc.onReleaseOutside = fc_btn_PctLst5ReleaseHdlr;
   _root.Pct_All_Mc.btn_list6_mc.onPress = fc_btn_PctLst6PressHdlr;
   _root.Pct_All_Mc.btn_list6_mc.onRelease = _root.Pct_All_Mc.btn_list6_mc.onReleaseOutside = fc_btn_PctLst6ReleaseHdlr;
   _root.Pct_All_Mc.ind_scrollBase_mc.onPress = fc_btn_PctScrbarPressHdlr;
   _root.Pct_All_Mc.ScrollBar_Mc.onPress = fc_btn_NonPressHdlr;
   _root.Pct_All_Mc.img_mc.onPress = fc_btn_PctSmlWinPressHdlr;
   _root.Pct_All_Mc.img_mc.onRelease = _root.Pct_All_Mc.img_mc.onReleaseOutside = fc_btn_PctSmlWinReleaseHdlr;
   _root.Pct_All_Mc.btn_lstup_mc.onPress = fc_btn_PctLstUpPressHdlr;
   _root.Pct_All_Mc.btn_lstup_mc.onRelease = _root.Pct_All_Mc.btn_lstup_mc.onReleaseOutside = fc_btn_PctLstUpReleaseHdlr;
   _root.Pct_All_Mc.btn_lstdn_mc.onPress = fc_btn_PctLstDnPressHdlr;
   _root.Pct_All_Mc.btn_lstdn_mc.onRelease = _root.Pct_All_Mc.btn_lstdn_mc.onReleaseOutside = fc_btn_PctLstDnReleaseHdlr;
}
function fc_com_PctSlideDelHdlr()
{
   delete _root.Pct_All_Mc.btn_list1_mc.onPress;
   delete _root.Pct_All_Mc.btn_list1_mc.onRelease;
   delete _root.Pct_All_Mc.btn_list1_mc.onReleaseOutside;
   delete _root.Pct_All_Mc.btn_list2_mc.onPress;
   delete _root.Pct_All_Mc.btn_list2_mc.onRelease;
   delete _root.Pct_All_Mc.btn_list2_mc.onReleaseOutside;
   delete _root.Pct_All_Mc.btn_list3_mc.onPress;
   delete _root.Pct_All_Mc.btn_list3_mc.onRelease;
   delete _root.Pct_All_Mc.btn_list3_mc.onReleaseOutside;
   delete _root.Pct_All_Mc.btn_list4_mc.onPress;
   delete _root.Pct_All_Mc.btn_list4_mc.onRelease;
   delete _root.Pct_All_Mc.btn_list4_mc.onReleaseOutside;
   delete _root.Pct_All_Mc.btn_list5_mc.onPress;
   delete _root.Pct_All_Mc.btn_list5_mc.onRelease;
   delete _root.Pct_All_Mc.btn_list5_mc.onReleaseOutside;
   delete _root.Pct_All_Mc.btn_list6_mc.onPress;
   delete _root.Pct_All_Mc.btn_list6_mc.onRelease;
   delete _root.Pct_All_Mc.btn_list6_mc.onReleaseOutside;
   delete _root.Pct_All_Mc.ind_scrollBase_mc.onPress;
   delete _root.Pct_All_Mc.ScrollBar_Mc.onPress;
   delete _root.Pct_All_Mc.btn_lstup_mc.onPress;
   delete _root.Pct_All_Mc.btn_lstup_mc.onRelease;
   delete _root.Pct_All_Mc.btn_lstup_mc.onReleaseOutside;
   delete _root.Pct_All_Mc.btn_lstdn_mc.onPress;
   delete _root.Pct_All_Mc.btn_lstdn_mc.onRelease;
   delete _root.Pct_All_Mc.btn_lstdn_mc.onReleaseOutside;
   delete _root.Pct_All_Mc.img_mc.onPress;
   delete _root.Pct_All_Mc.img_mc.onRelease;
   delete _root.Pct_All_Mc.img_mc.onReleaseOutside;
}
function fc_com_PctBtnBackSetHdlr()
{
   _root.Pct_All_Mc.btn_back_mc.onPress = fc_btn_PctBackPressHdlr;
   _root.Pct_All_Mc.btn_back_mc.onRelease = _root.Pct_All_Mc.btn_back_mc.onReleaseOutside = fc_btn_PctBackReleaseHdlr;
}
function fc_com_PctBtnBackDelHdlr()
{
   delete _root.Pct_All_Mc.btn_back_mc.onPress;
   delete _root.Pct_All_Mc.btn_back_mc.onRelease;
   delete _root.Pct_All_Mc.btn_back_mc.onReleaseOutside;
}
function fc_com_PctBtnSetHdl()
{
   switch(Number(bf_sts_Pct.STUP_PCT_STS_MOD))
   {
      case N_STS_PCT_FULSCR:
         fc_com_PctFulscrSetHdlr();
         return;
      case N_STS_PCT_MAIN:
         fc_com_PctFulscrSetHdlr();
         fc_com_PctMainSetHdlr();
         return;
      case N_STS_PCT_MENU:
         fc_com_PctMenuSetHdlr();
         fc_com_PctBtnBackSetHdlr();
         return;
      case N_STS_PCT_SLIDESHOW:
         fc_com_PctSlideSetHdlr();
         fc_com_PctBtnBackSetHdlr();
         return;
      case N_STS_PCT_LIST:
         fc_com_PctListSetHdlr();
         fc_com_PctBtnBackSetHdlr();
         return;
      default:
         return;
   }
}
function fc_com_PctBtnDelHdl()
{
   switch(Number(bf_sts_Pct.STUP_PCT_STS_MOD))
   {
      case N_STS_PCT_FULSCR:
         fc_com_PctFulscrDelHdlr();
         return;
      case N_STS_PCT_MAIN:
         fc_com_PctFulscrDelHdlr();
         fc_com_PctMainDelHdlr();
         return;
      case N_STS_PCT_MENU:
         fc_com_PctMenuDelHdlr();
         fc_com_PctBtnBackDelHdlr();
         return;
      case N_STS_PCT_SLIDESHOW:
         fc_com_PctSlideDelHdlr();
         fc_com_PctBtnBackDelHdlr();
         return;
      case N_STS_PCT_LIST:
         fc_com_PctListDelHdlr();
         fc_com_PctBtnBackDelHdlr();
         return;
      default:
         return;
   }
}
function fc_com_PctUpdSts()
{
   switch(Number(bf_sts_Pct.STUP_PCT_STS_MOD))
   {
      case N_STS_PCT_FULSCR:
         fc_mcp_PctFulScrStsUpdate();
         return;
      case N_STS_PCT_MAIN:
         fc_mcp_PctMainStsUpdate();
         fc_mcp_PctFulScrStsUpdate();
         return;
      case N_STS_PCT_MENU:
         fc_mcp_PctMenuStsUpdate();
         return;
      case N_STS_PCT_SLIDESHOW:
         fc_mcp_PctSlideStsUpdate();
         return;
      case N_STS_PCT_LIST:
         fc_mcp_PctFulScrStsUpdate();
         fc_mcp_PctListStsUpdate();
         return;
      default:
         return;
   }
}
function fc_mcp_PctFulScrStsUpdate()
{
   if(bf_sts_Pct.STUP_PCT_STS_PCT0_LOAD == "2" && Number(bf_sts_Pct.STUP_PCT_STS_PCT0_SERIAL) != arr_pct_serial_bk[0])
   {
      loadImage = "PICFULL.jpg200";
      _root.Pct_Full_Mc.pic1_mc.removeMovieClip();
      _root.Pct_Full_Mc.createEmptyMovieClip("pic1_mc",_root.Pct_Full_Mc.getNextHighestDepth());
      _root.Pct_Full_Mc.pic1_mc._x = -480;
      if(Number(bf_sts_Pct.STUP_PCT_STS_PCTSTS) == 0)
      {
         _root.Pct_Full_Mc.pic1_mc.loadMovie(loadImage);
         _root.Pct_Full_Mc.pic1_mc._x = 0;
         _root.Pct_Full_Mc.pic1_mc._y = 0;
         _root.Pct_Full_Mc.pic2_mc._x = -480;
      }
      else if(Number(bf_sts_Pct.STUP_PCT_STS_PCTSTS) == 1)
      {
         patternFlag = Number(bf_sts_Pct.STUP_PCT_STS_PATTERN);
         if(patternFlag == 5)
         {
            patternFlag = Math.round(Math.random() * 5 + 0.5) - 1;
         }
         fc_com_SetPctEff(_root.Pct_Full_Mc.pic2_mc,_root.Pct_Full_Mc.pic1_mc,patternFlag,loadImage);
         MFExt.command(BID_SLDSHW_CMD,0);
      }
      arr_pct_serial_bk[0] = Number(bf_sts_Pct.STUP_PCT_STS_PCT0_SERIAL);
      MFExt.command("[FLX]-->pct:0)" + arr_pct_serial_bk[0]);
      if(N_STS_PCT_LIST == Number(bf_sts_Pct.STUP_PCT_STS_MOD))
      {
         _root.Pct_All_Mc.img_mc.pct_mc.removeMovieClip();
         _root.Pct_All_Mc.img_mc.createEmptyMovieClip("pct_mc",_root.Pct_All_Mc.img_mc.getNextHighestDepth());
         _root.Pct_All_Mc.img_mc.pct_mc.loadMovie(loadImage);
         _root.Pct_All_Mc.img_mc.pct_mc.onPress = fc_btn_PctSmlWinPressHdlr;
         _root.Pct_All_Mc.img_mc.pct_mc.onRelease = _root.Pct_All_Mc.img_mc.pct_mc.onReleaseOutside = fc_btn_PctSmlWinReleaseHdlr;
         _root.Pct_All_Mc.folder_text.text = bf_sts_Pct.STUP_PCT_STS_FOLDERNAME;
         _root.Pct_All_Mc.file_text.text = bf_sts_Pct.STUP_PCT_STS_FILENAME;
      }
      _root.SpltBack_Mc.img_mc.pic_mc.removeMovieClip();
      _root.SpltBack_Mc.img_mc.createEmptyMovieClip("pic_mc",_root.SpltBack_Mc.img_mc.getNextHighestDepth());
      _root.SpltBack_Mc.img_mc.pic_mc.loadMovie(loadImage);
   }
   else if(bf_sts_Pct.STUP_PCT_STS_PCT1_LOAD == "2" && Number(bf_sts_Pct.STUP_PCT_STS_PCT1_SERIAL) != arr_pct_serial_bk[1])
   {
      loadImage = "PICFULL.jpg201";
      _root.Pct_Full_Mc.pic2_mc.removeMovieClip();
      _root.Pct_Full_Mc.createEmptyMovieClip("pic2_mc",_root.Pct_Full_Mc.getNextHighestDepth());
      _root.Pct_Full_Mc.pic2_mc._x = -480;
      if(Number(bf_sts_Pct.STUP_PCT_STS_PCTSTS) == 0)
      {
         _root.Pct_Full_Mc.pic2_mc.loadMovie(loadImage);
         _root.Pct_Full_Mc.pic2_mc._x = 0;
         _root.Pct_Full_Mc.pic2_mc._y = 0;
         _root.Pct_Full_Mc.pic1_mc._x = -480;
      }
      else if(Number(bf_sts_Pct.STUP_PCT_STS_PCTSTS) == 1)
      {
         patternFlag = Number(bf_sts_Pct.STUP_PCT_STS_PATTERN);
         if(patternFlag == 5)
         {
            patternFlag = Math.round(Math.random() * 5 + 0.5) - 1;
         }
         fc_com_SetPctEff(_root.Pct_Full_Mc.pic1_mc,_root.Pct_Full_Mc.pic2_mc,patternFlag,loadImage);
         MFExt.command(BID_SLDSHW_CMD,0);
      }
      arr_pct_serial_bk[1] = Number(bf_sts_Pct.STUP_PCT_STS_PCT1_SERIAL);
      MFExt.command("[FLX]-->pct:1)" + arr_pct_serial_bk[1]);
      if(N_STS_PCT_LIST == Number(bf_sts_Pct.STUP_PCT_STS_MOD))
      {
         _root.Pct_All_Mc.img_mc.pct_mc.removeMovieClip();
         _root.Pct_All_Mc.img_mc.createEmptyMovieClip("pct_mc",_root.Pct_All_Mc.img_mc.getNextHighestDepth());
         _root.Pct_All_Mc.img_mc.pct_mc.loadMovie(loadImage);
         _root.Pct_All_Mc.img_mc.pct_mc.onPress = fc_btn_PctSmlWinPressHdlr;
         _root.Pct_All_Mc.img_mc.pct_mc.onRelease = _root.Pct_All_Mc.img_mc.pct_mc.onReleaseOutside = fc_btn_PctSmlWinReleaseHdlr;
         _root.Pct_All_Mc.folder_text.text = bf_sts_Pct.STUP_PCT_STS_FOLDERNAME;
         _root.Pct_All_Mc.file_text.text = bf_sts_Pct.STUP_PCT_STS_FILENAME;
      }
      _root.SpltBack_Mc.img_mc.pic_mc.removeMovieClip();
      _root.SpltBack_Mc.img_mc.createEmptyMovieClip("pic_mc",_root.SpltBack_Mc.img_mc.getNextHighestDepth());
      _root.SpltBack_Mc.img_mc.pic_mc.loadMovie(loadImage);
   }
   _root.picload = OFF;
}
function fc_mcp_PctMainStsUpdate()
{
   _root.Pct_All_Mc.btn_menu_mc.btn_text.text = bf_sts_Pct.STUP_PCT_STR_MENU;
   _root.Pct_All_Mc.btn_startup_mc.btn_text.text = bf_sts_Pct.STUP_PCT_STR_STARTUP;
   _root.Pct_All_Mc.btn_split_mc.btn_text.text = bf_sts_Pct.STUP_PCT_STR_SPLIT;
}
function fc_mcp_PctMenuStsUpdate()
{
   _root.Pct_All_Mc.btn_select_mc.btn_text.text = bf_sts_Pct.STUP_PCT_STR_SEARCH;
   _root.Pct_All_Mc.btn_config_mc.btn_text.text = bf_sts_Pct.STUP_PCT_STR_CONF;
   _root.Pct_All_Mc.menutext1.text = bf_sts_Pct.STUP_PCT_STR_PICTURE;
   _root.Pct_All_Mc.menutext2.text = bf_sts_Pct.STUP_PCT_STR_SLIDESHOW;
   _root.Pct_All_Mc.menutitle_text.text = bf_sts_Pct.STUP_PCT_STR_MENU2;
}
function fc_mcp_PctSlideStsUpdate()
{
   _root.Pct_All_Mc.slidetext3.text = bf_sts_Pct.STUP_PCT_STS_INTERVAL + bf_sts_Pct.STUP_PCT_STR_SEC;
   _root.Pct_All_Mc.slidetext1.text = bf_sts_Pct.STUP_PCT_STR_INTERVAL;
   _root.Pct_All_Mc.slidetext2.text = bf_sts_Pct.STUP_PCT_STR_PATTERN;
   _root.Pct_All_Mc.slidetitle_text.text = bf_sts_Pct.STUP_PCT_STR_SLDSHWCONF;
   _root.Pct_All_Mc.slidetext4.text = bf_sts_Pct.STUP_PCT_STR_KIND;
}
function fc_mcp_PctListStsUpdate()
{
   var _loc2_;
   var _loc3_;
   arr_lst_mc[0] = _root.Pct_All_Mc.btn_list1_mc;
   arr_lst_mc[1] = _root.Pct_All_Mc.btn_list2_mc;
   arr_lst_mc[2] = _root.Pct_All_Mc.btn_list3_mc;
   arr_lst_mc[3] = _root.Pct_All_Mc.btn_list4_mc;
   arr_lst_mc[4] = _root.Pct_All_Mc.btn_list5_mc;
   arr_lst_mc[5] = _root.Pct_All_Mc.btn_list6_mc;
   _loc3_ = M_LST_UPDATE_OK;
   _loc2_ = 0;
   while(_loc2_ < M_LST_NUM)
   {
      if(_root.tsw_inp == arr_lst_mc[_loc2_])
      {
         _loc3_ = M_LST_UPDATE_NG;
         break;
      }
      _loc2_ = _loc2_ + 1;
   }
   if(_loc3_ == M_LST_UPDATE_OK)
   {
      _root.Pct_All_Mc.ScrollBar_Mc._y = 95 + Number(bf_sts_Pct.STUP_PCT_STS_SCROFS);
      _root.Pct_All_Mc.ScrollBar_Mc._height = Number(bf_sts_Pct.STUP_PCT_STS_SCRSIZ);
      arr_lst_type[0] = bf_sts_Pct.STUP_PCT_STS_LST1TYP;
      arr_lst_type[1] = bf_sts_Pct.STUP_PCT_STS_LST2TYP;
      arr_lst_type[2] = bf_sts_Pct.STUP_PCT_STS_LST3TYP;
      arr_lst_type[3] = bf_sts_Pct.STUP_PCT_STS_LST4TYP;
      arr_lst_type[4] = bf_sts_Pct.STUP_PCT_STS_LST5TYP;
      arr_lst_type[5] = bf_sts_Pct.STUP_PCT_STS_LST6TYP;
      arr_lst_mc[0].btn_text.text = bf_sts_Pct.STUP_PCT_STS_LST1NAME;
      arr_lst_mc[1].btn_text.text = bf_sts_Pct.STUP_PCT_STS_LST2NAME;
      arr_lst_mc[2].btn_text.text = bf_sts_Pct.STUP_PCT_STS_LST3NAME;
      arr_lst_mc[3].btn_text.text = bf_sts_Pct.STUP_PCT_STS_LST4NAME;
      arr_lst_mc[4].btn_text.text = bf_sts_Pct.STUP_PCT_STS_LST5NAME;
      arr_lst_mc[5].btn_text.text = bf_sts_Pct.STUP_PCT_STS_LST6NAME;
      arr_lst_mc[0].btn_text1.text = bf_sts_Pct.STUP_PCT_STS_LST1SIZE + bf_sts_Pct.STUP_PCT_STS_LST1SIZUNI;
      arr_lst_mc[1].btn_text1.text = bf_sts_Pct.STUP_PCT_STS_LST2SIZE + bf_sts_Pct.STUP_PCT_STS_LST2SIZUNI;
      arr_lst_mc[2].btn_text1.text = bf_sts_Pct.STUP_PCT_STS_LST3SIZE + bf_sts_Pct.STUP_PCT_STS_LST3SIZUNI;
      arr_lst_mc[3].btn_text1.text = bf_sts_Pct.STUP_PCT_STS_LST4SIZE + bf_sts_Pct.STUP_PCT_STS_LST4SIZUNI;
      arr_lst_mc[4].btn_text1.text = bf_sts_Pct.STUP_PCT_STS_LST5SIZE + bf_sts_Pct.STUP_PCT_STS_LST5SIZUNI;
      arr_lst_mc[5].btn_text1.text = bf_sts_Pct.STUP_PCT_STS_LST6SIZE + bf_sts_Pct.STUP_PCT_STS_LST6SIZUNI;
      arr_lst_mc[0].btn_text2.text = bf_sts_Pct.STUP_PCT_STS_LST1DATE;
      arr_lst_mc[1].btn_text2.text = bf_sts_Pct.STUP_PCT_STS_LST2DATE;
      arr_lst_mc[2].btn_text2.text = bf_sts_Pct.STUP_PCT_STS_LST3DATE;
      arr_lst_mc[3].btn_text2.text = bf_sts_Pct.STUP_PCT_STS_LST4DATE;
      arr_lst_mc[4].btn_text2.text = bf_sts_Pct.STUP_PCT_STS_LST5DATE;
      arr_lst_mc[5].btn_text2.text = bf_sts_Pct.STUP_PCT_STS_LST6DATE;
      _loc2_ = 0;
      while(_loc2_ < 6)
      {
         if(arr_lst_type[_loc2_] == "2")
         {
            arr_lst_mc[_loc2_].btn_text._x = 30;
            arr_lst_mc[_loc2_].btn_text._width = 198;
            arr_lst_mc[_loc2_].btn_text1._width = 0;
            arr_lst_mc[_loc2_].btn_text2._width = 0;
            arr_lst_mc[_loc2_].folder_mc.gotoAndStop(2);
         }
         else
         {
            arr_lst_mc[_loc2_].btn_text._x = 6;
            arr_lst_mc[_loc2_].btn_text._width = 74;
            arr_lst_mc[_loc2_].btn_text1._width = 48;
            arr_lst_mc[_loc2_].btn_text2._width = 90;
            arr_lst_mc[_loc2_].folder_mc.gotoAndStop(1);
         }
         _loc2_ = _loc2_ + 1;
      }
   }
}
function fc_com_PctUpdBtn()
{
   var _loc2_;
   arr_lst_mc[0] = _root.Pct_All_Mc.btn_list1_mc;
   arr_lst_mc[1] = _root.Pct_All_Mc.btn_list2_mc;
   arr_lst_mc[2] = _root.Pct_All_Mc.btn_list3_mc;
   arr_lst_mc[3] = _root.Pct_All_Mc.btn_list4_mc;
   arr_lst_mc[4] = _root.Pct_All_Mc.btn_list5_mc;
   arr_lst_mc[5] = _root.Pct_All_Mc.btn_list6_mc;
   _loc2_ = M_LST_UPDATE_OK;
   i = 0;
   while(i < M_LST_NUM)
   {
      if(_root.tsw_inp == arr_lst_mc[i])
      {
         _loc2_ = M_LST_UPDATE_NG;
         break;
      }
      i++;
   }
   if(Number(bf_sts_Pct.STUP_PCT_BTN_SLIDE) == DRW_BTNATR_NONE)
   {
      _root.Pct_All_Mc.btn_play_mc.gotoAndStop(9);
   }
   else
   {
      fc_com_SetBtn(_root.Pct_All_Mc.btn_play_mc,Number(bf_sts_Pct.STUP_PCT_BTN_SLIDE));
   }
   fc_com_SetBtn(_root.Pct_All_Mc.btn_fastfoward_mc,Number(bf_sts_Pct.STUP_PCT_BTN_NEXT));
   fc_com_SetBtn(_root.Pct_All_Mc.btn_rewind_mc,Number(bf_sts_Pct.STUP_PCT_BTN_PREV));
   fc_com_SetBtn(_root.Pct_All_Mc.btn_startup_mc,Number(bf_sts_Pct.STUP_PCT_BTN_STARTUP));
   fc_com_SetBtn(_root.Pct_All_Mc.btn_config_mc,Number(bf_sts_Pct.STUP_PCT_BTN_CONF));
   fc_com_SetBtn(_root.Pct_All_Mc.btn_select_mc,Number(bf_sts_Pct.STUP_PCT_BTN_SELECT));
   fc_com_SetBtn(_root.Pct_All_Mc.btn_add_mc,Number(bf_sts_Pct.STUP_PCT_BTN_ADD));
   fc_com_SetBtn(_root.Pct_All_Mc.btn_minus_mc,Number(bf_sts_Pct.STUP_PCT_BTN_MINUS));
   fc_com_SetBtn(_root.Pct_All_Mc.btn_prev_mc,Number(bf_sts_Pct.STUP_PCT_BTN_UP));
   fc_com_SetBtn(_root.Pct_All_Mc.btn_next_mc,Number(bf_sts_Pct.STUP_PCT_BTN_DOWN));
   if(_loc2_ == M_LST_UPDATE_OK)
   {
      fc_com_SetBtn(_root.Pct_All_Mc.btn_list1_mc,Number(bf_sts_Pct.STUP_PCT_BTN_LST1));
      fc_com_SetBtn(_root.Pct_All_Mc.btn_list2_mc,Number(bf_sts_Pct.STUP_PCT_BTN_LST2));
      fc_com_SetBtn(_root.Pct_All_Mc.btn_list3_mc,Number(bf_sts_Pct.STUP_PCT_BTN_LST3));
      fc_com_SetBtn(_root.Pct_All_Mc.btn_list4_mc,Number(bf_sts_Pct.STUP_PCT_BTN_LST4));
      fc_com_SetBtn(_root.Pct_All_Mc.btn_list5_mc,Number(bf_sts_Pct.STUP_PCT_BTN_LST5));
      fc_com_SetBtn(_root.Pct_All_Mc.btn_list6_mc,Number(bf_sts_Pct.STUP_PCT_BTN_LST6));
      fc_com_SetBtn(_root.Pct_All_Mc.btn_lstdn_mc,Number(bf_sts_Pct.STUP_PCT_BTN_LSTDN));
      fc_com_SetBtn(_root.Pct_All_Mc.btn_lstup_mc,Number(bf_sts_Pct.STUP_PCT_BTN_LSTUP));
   }
   fc_com_SetBtn(_root.Pct_All_Mc.btn_menu_mc,Number(bf_sts_Pct.STUP_PCT_BTN_MENU));
   if(Number(bf_sts_Pct.STUP_PCT_BTN_MENU) == DRW_BTNATR_NONE)
   {
      _root.Pct_All_Mc.SkinChg_menu_mc.gotoAndStop(1);
   }
   else
   {
      _root.Pct_All_Mc.SkinChg_menu_mc.gotoAndStop(2);
   }
   fc_com_SetBtn(_root.Pct_All_Mc.btn_back_mc,Number(bf_sts_Pct.STUP_PCT_BTN_BACK));
   fc_com_SetBtn(_root.Pct_All_Mc.btn_split_mc,Number(bf_sts_Pct.STUP_PCT_BTN_SPLIT));
   _root.pic_play_mc = fc_com_SkinClrBtnUpd(_root.pic_play_mc,_root.Pct_All_Mc.SkinChg_play_mc,Number(bf_sts_Pct.STUP_PCT_BTN_SLIDE));
   _root.pic_config_mc = fc_com_SkinClrBtnUpd(_root.pic_config_mc,_root.Pct_All_Mc.SkinChg_config_mc,Number(bf_sts_Pct.STUP_PCT_BTN_CONF));
   if(_loc2_ == M_LST_UPDATE_OK)
   {
      _root.pic_lstup_mc = fc_com_SkinClrBtnUpd(_root.pic_lstup_mc,_root.Pct_All_Mc.SkinChg_lstup_mc,Number(bf_sts_Pct.STUP_PCT_BTN_UP));
      _root.pic_lstdn_mc = fc_com_SkinClrBtnUpd(_root.pic_lstdn_mc,_root.Pct_All_Mc.SkinChg_lstdn_mc,Number(bf_sts_Pct.STUP_PCT_BTN_DOWN));
      _root.pic_lst1_mc = fc_com_SkinClrBtnUpd(_root.pic_lst1_mc,_root.Pct_All_Mc.SkinChg_lst1_mc,Number(bf_sts_Pct.STUP_PCT_BTN_LST1));
      _root.pic_lst2_mc = fc_com_SkinClrBtnUpd(_root.pic_lst2_mc,_root.Pct_All_Mc.SkinChg_lst2_mc,Number(bf_sts_Pct.STUP_PCT_BTN_LST2));
      _root.pic_lst1_mc = fc_com_SkinClrBtnUpd(_root.pic_lst3_mc,_root.Pct_All_Mc.SkinChg_lst3_mc,Number(bf_sts_Pct.STUP_PCT_BTN_LST3));
      _root.pic_lst4_mc = fc_com_SkinClrBtnUpd(_root.pic_lst4_mc,_root.Pct_All_Mc.SkinChg_lst4_mc,Number(bf_sts_Pct.STUP_PCT_BTN_LST4));
      _root.pic_lst5_mc = fc_com_SkinClrBtnUpd(_root.pic_lst5_mc,_root.Pct_All_Mc.SkinChg_lst5_mc,Number(bf_sts_Pct.STUP_PCT_BTN_LST5));
      _root.pic_lst6_mc = fc_com_SkinClrBtnUpd(_root.pic_lst6_mc,_root.Pct_All_Mc.SkinChg_lst6_mc,Number(bf_sts_Pct.STUP_PCT_BTN_LST6));
   }
}
_root.Pct_All_Mc._x = 0;
_root.Av_Mult_Mc._x = -190;
var pct_fmt = new TextFormat();
pct_fmt.bold = true;
pct_fmt.font = "Tahoma";
pct_fmt.color = N_TXTCOLOR_WHITE;
var arr_lst_type = new Array(6);
var arr_lst_mc = new Array(6);
