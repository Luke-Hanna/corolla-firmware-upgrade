function fc_com_Mp3SetTtlHdlr()
{
   _root.Av_Mult_Mc.btn_mp3_trkup_mc.onPress = fc_btn_Mp3TrkUpPressHdlr;
   _root.Av_Mult_Mc.btn_mp3_trkup_mc.onRelease = fc_btn_Mp3TrkUpReleaseHdlr;
   _root.Av_Mult_Mc.btn_mp3_trkup_mc.onReleaseOutside = fc_btn_Mp3TrkUpReleaseHdlr;
   _root.Av_Mult_Mc.btn_mp3_trkdn_mc.onPress = fc_btn_Mp3TrkDnPressHdlr;
   _root.Av_Mult_Mc.btn_mp3_trkdn_mc.onRelease = fc_btn_Mp3TrkDnReleaseHdlr;
   _root.Av_Mult_Mc.btn_mp3_trkdn_mc.onReleaseOutside = fc_btn_Mp3TrkDnReleaseHdlr;
   _root.Av_Mult_Mc.btn_mp3_fldup_mc.onPress = fc_btn_Mp3FldUpPressHdlr;
   _root.Av_Mult_Mc.btn_mp3_fldup_mc.onRelease = fc_btn_Mp3FldUpReleaseHdlr;
   _root.Av_Mult_Mc.btn_mp3_fldup_mc.onReleaseOutside = fc_btn_Mp3FldUpReleaseHdlr;
   _root.Av_Mult_Mc.btn_mp3_flddn_mc.onPress = fc_btn_Mp3FldDnPressHdlr;
   _root.Av_Mult_Mc.btn_mp3_flddn_mc.onRelease = fc_btn_Mp3FldDnReleaseHdlr;
   _root.Av_Mult_Mc.btn_mp3_flddn_mc.onReleaseOutside = fc_btn_Mp3FldDnReleaseHdlr;
   _root.Mp3_All_Mc.btn_sel_mc.onPress = fc_btn_Mp3SrhPressHdlr;
   _root.Mp3_All_Mc.btn_sel_mc.onRelease = fc_btn_Mp3SrhReleaseHdlr;
   _root.Mp3_All_Mc.btn_sel_mc.onReleaseOutside = fc_btn_Mp3SrhReleaseHdlr;
   _root.Mp3_All_Mc.btn_setting_mc.onPress = fc_btn_Mp3SetPressHdlr;
   _root.Mp3_All_Mc.btn_setting_mc.onRelease = fc_btn_Mp3SetReleaseHdlr;
   _root.Mp3_All_Mc.btn_setting_mc.onReleaseOutside = fc_btn_Mp3SetReleaseHdlr;
   _root.Mp3_All_Mc.btn_dttlscr_mc.onPress = fc_btn_Mp3DscScrPressHdlr;
   _root.Mp3_All_Mc.btn_dttlscr_mc.onRelease = fc_btn_Mp3DscScrReleaseHdlr;
   _root.Mp3_All_Mc.btn_dttlscr_mc.onReleaseOutside = fc_btn_Mp3DscScrReleaseHdlr;
   _root.Mp3_All_Mc.btn_tttlscr_mc.onPress = fc_btn_Mp3TrkScrPressHdlr;
   _root.Mp3_All_Mc.btn_tttlscr_mc.onRelease = fc_btn_Mp3TrkScrReleaseHdlr;
   _root.Mp3_All_Mc.btn_tttlscr_mc.onReleaseOutside = fc_btn_Mp3TrkScrReleaseHdlr;
   _root.Mp3_All_Mc.btn_artscr_mc.onPress = fc_btn_Mp3ArtScrPressHdlr;
   _root.Mp3_All_Mc.btn_artscr_mc.onRelease = fc_btn_Mp3ArtScrReleaseHdlr;
   _root.Mp3_All_Mc.btn_artscr_mc.onReleaseOutside = fc_btn_Mp3ArtScrReleaseHdlr;
}
function fc_com_Mp3DelTtlHdlr()
{
   delete _root.Av_Mult_Mc.btn_mp3_trkup_mc.onPress;
   delete _root.Av_Mult_Mc.btn_mp3_trkup_mc.onRelease;
   delete _root.Av_Mult_Mc.btn_mp3_trkup_mc.onReleaseOutside;
   delete _root.Av_Mult_Mc.btn_mp3_trkdn_mc.onPress;
   delete _root.Av_Mult_Mc.btn_mp3_trkdn_mc.onRelease;
   delete _root.Av_Mult_Mc.btn_mp3_trkdn_mc.onReleaseOutside;
   delete _root.Av_Mult_Mc.btn_mp3_fldup_mc.onPress;
   delete _root.Av_Mult_Mc.btn_mp3_fldup_mc.onRelease;
   delete _root.Av_Mult_Mc.btn_mp3_fldup_mc.onReleaseOutside;
   delete _root.Av_Mult_Mc.btn_mp3_flddn_mc.onPress;
   delete _root.Av_Mult_Mc.btn_mp3_flddn_mc.onRelease;
   delete _root.Av_Mult_Mc.btn_mp3_flddn_mc.onReleaseOutside;
   delete _root.Mp3_All_Mc.btn_sel_mc.onPress;
   delete _root.Mp3_All_Mc.btn_sel_mc.onRelease;
   delete _root.Mp3_All_Mc.btn_sel_mc.onReleaseOutside;
   delete _root.Mp3_All_Mc.btn_setting_mc.onPress;
   delete _root.Mp3_All_Mc.btn_setting_mc.onRelease;
   delete _root.Mp3_All_Mc.btn_setting_mc.onReleaseOutside;
   delete _root.Mp3_All_Mc.btn_dttlscr_mc.onPress;
   delete _root.Mp3_All_Mc.btn_dttlscr_mc.onRelease;
   delete _root.Mp3_All_Mc.btn_dttlscr_mc.onReleaseOutside;
   delete _root.Mp3_All_Mc.btn_tttlscr_mc.onPress;
   delete _root.Mp3_All_Mc.btn_tttlscr_mc.onRelease;
   delete _root.Mp3_All_Mc.btn_tttlscr_mc.onReleaseOutside;
   delete _root.Mp3_All_Mc.btn_artscr_mc.onPress;
   delete _root.Mp3_All_Mc.btn_artscr_mc.onRelease;
   delete _root.Mp3_All_Mc.btn_artscr_mc.onReleaseOutside;
}
function fc_com_Mp3SetLstHdlr()
{
   _root.Av_Mult_Mc.btn_mp3_trkup_mc.onPress = fc_btn_Mp3TrkUpPressHdlr;
   _root.Av_Mult_Mc.btn_mp3_trkup_mc.onRelease = fc_btn_Mp3TrkUpReleaseHdlr;
   _root.Av_Mult_Mc.btn_mp3_trkup_mc.onReleaseOutside = fc_btn_Mp3TrkUpReleaseHdlr;
   _root.Av_Mult_Mc.btn_mp3_trkdn_mc.onPress = fc_btn_Mp3TrkDnPressHdlr;
   _root.Av_Mult_Mc.btn_mp3_trkdn_mc.onRelease = fc_btn_Mp3TrkDnReleaseHdlr;
   _root.Av_Mult_Mc.btn_mp3_trkdn_mc.onReleaseOutside = fc_btn_Mp3TrkDnReleaseHdlr;
   _root.Av_Mult_Mc.btn_mp3_fldup_mc.onPress = fc_btn_Mp3FldUpPressHdlr;
   _root.Av_Mult_Mc.btn_mp3_fldup_mc.onRelease = fc_btn_Mp3FldUpReleaseHdlr;
   _root.Av_Mult_Mc.btn_mp3_fldup_mc.onReleaseOutside = fc_btn_Mp3FldUpReleaseHdlr;
   _root.Av_Mult_Mc.btn_mp3_flddn_mc.onPress = fc_btn_Mp3FldDnPressHdlr;
   _root.Av_Mult_Mc.btn_mp3_flddn_mc.onRelease = fc_btn_Mp3FldDnReleaseHdlr;
   _root.Av_Mult_Mc.btn_mp3_flddn_mc.onReleaseOutside = fc_btn_Mp3FldDnReleaseHdlr;
   _root.Mp3_All_Mc.btn_lstup_mc.onPress = fc_btn_Mp3LstUpPressHdlr;
   _root.Mp3_All_Mc.btn_lstup_mc.onRelease = fc_btn_Mp3LstUpReleaseHdlr;
   _root.Mp3_All_Mc.btn_lstup_mc.onReleaseOutside = fc_btn_Mp3LstUpReleaseHdlr;
   _root.Mp3_All_Mc.btn_lstdn_mc.onPress = fc_btn_Mp3LstDnPressHdlr;
   _root.Mp3_All_Mc.btn_lstdn_mc.onRelease = fc_btn_Mp3LstDnReleaseHdlr;
   _root.Mp3_All_Mc.btn_lstdn_mc.onReleaseOutside = fc_btn_Mp3LstDnReleaseHdlr;
   _root.Mp3_All_Mc.btn_lst0_mc.onPress = fc_btn_Mp3Lst1PressHdlr;
   _root.Mp3_All_Mc.btn_lst0_mc.onRelease = fc_btn_Mp3Lst1ReleaseHdlr;
   _root.Mp3_All_Mc.btn_lst0_mc.onReleaseOutside = fc_btn_Mp3Lst1ReleaseHdlr;
   _root.Mp3_All_Mc.btn_lst1_mc.onPress = fc_btn_Mp3Lst2PressHdlr;
   _root.Mp3_All_Mc.btn_lst1_mc.onRelease = fc_btn_Mp3Lst2ReleaseHdlr;
   _root.Mp3_All_Mc.btn_lst1_mc.onReleaseOutside = fc_btn_Mp3Lst2ReleaseHdlr;
   _root.Mp3_All_Mc.btn_lst2_mc.onPress = fc_btn_Mp3Lst3PressHdlr;
   _root.Mp3_All_Mc.btn_lst2_mc.onRelease = fc_btn_Mp3Lst3ReleaseHdlr;
   _root.Mp3_All_Mc.btn_lst2_mc.onReleaseOutside = fc_btn_Mp3Lst3ReleaseHdlr;
   _root.Mp3_All_Mc.btn_lst3_mc.onPress = fc_btn_Mp3Lst4PressHdlr;
   _root.Mp3_All_Mc.btn_lst3_mc.onRelease = fc_btn_Mp3Lst4ReleaseHdlr;
   _root.Mp3_All_Mc.btn_lst3_mc.onReleaseOutside = fc_btn_Mp3Lst4ReleaseHdlr;
   _root.Mp3_All_Mc.btn_lst4_mc.onPress = fc_btn_Mp3Lst5PressHdlr;
   _root.Mp3_All_Mc.btn_lst4_mc.onRelease = fc_btn_Mp3Lst5ReleaseHdlr;
   _root.Mp3_All_Mc.btn_lst4_mc.onReleaseOutside = fc_btn_Mp3Lst5ReleaseHdlr;
   _root.Mp3_All_Mc.btn_lst5_mc.onPress = fc_btn_Mp3Lst6PressHdlr;
   _root.Mp3_All_Mc.btn_lst5_mc.onRelease = fc_btn_Mp3Lst6ReleaseHdlr;
   _root.Mp3_All_Mc.btn_lst5_mc.onReleaseOutside = fc_btn_Mp3Lst6ReleaseHdlr;
   _root.Mp3_All_Mc.btn_back_mc.onPress = fc_btn_Mp3BckPressHdlr;
   _root.Mp3_All_Mc.btn_back_mc.onRelease = fc_btn_Mp3BckReleaseHdlr;
   _root.Mp3_All_Mc.btn_back_mc.onReleaseOutside = fc_btn_Mp3BckReleaseHdlr;
   _root.Mp3_All_Mc.ind_scrlbar_mc.onPress = fc_btn_NonPressHdlr;
   _root.Mp3_All_Mc.ind_scrlbase_mc.onPress = fc_btn_Mp3SbrPressHdlr;
}
function fc_com_Mp3DelLstHdlr()
{
   delete _root.Av_Mult_Mc.btn_mp3_trkup_mc.onPress;
   delete _root.Av_Mult_Mc.btn_mp3_trkup_mc.onRelease;
   delete _root.Av_Mult_Mc.btn_mp3_trkup_mc.onReleaseOutside;
   delete _root.Av_Mult_Mc.btn_mp3_trkdn_mc.onPress;
   delete _root.Av_Mult_Mc.btn_mp3_trkdn_mc.onRelease;
   delete _root.Av_Mult_Mc.btn_mp3_trkdn_mc.onReleaseOutside;
   delete _root.Av_Mult_Mc.btn_mp3_fldup_mc.onPress;
   delete _root.Av_Mult_Mc.btn_mp3_fldup_mc.onRelease;
   delete _root.Av_Mult_Mc.btn_mp3_fldup_mc.onReleaseOutside;
   delete _root.Av_Mult_Mc.btn_mp3_flddn_mc.onPress;
   delete _root.Av_Mult_Mc.btn_mp3_flddn_mc.onRelease;
   delete _root.Av_Mult_Mc.btn_mp3_flddn_mc.onReleaseOutside;
   delete _root.Mp3_All_Mc.btn_lstup_mc.onPress;
   delete _root.Mp3_All_Mc.btn_lstup_mc.onRelease;
   delete _root.Mp3_All_Mc.btn_lstup_mc.onReleaseOutside;
   delete _root.Mp3_All_Mc.btn_lstdn_mc.onPress;
   delete _root.Mp3_All_Mc.btn_lstdn_mc.onRelease;
   delete _root.Mp3_All_Mc.btn_lstdn_mc.onReleaseOutside;
   delete _root.Mp3_All_Mc.btn_lst0_mc.onPress;
   delete _root.Mp3_All_Mc.btn_lst0_mc.onRelease;
   delete _root.Mp3_All_Mc.btn_lst0_mc.onReleaseOutside;
   delete _root.Mp3_All_Mc.btn_lst1_mc.onPress;
   delete _root.Mp3_All_Mc.btn_lst1_mc.onRelease;
   delete _root.Mp3_All_Mc.btn_lst1_mc.onReleaseOutside;
   delete _root.Mp3_All_Mc.btn_lst2_mc.onPress;
   delete _root.Mp3_All_Mc.btn_lst2_mc.onRelease;
   delete _root.Mp3_All_Mc.btn_lst2_mc.onReleaseOutside;
   delete _root.Mp3_All_Mc.btn_lst3_mc.onPress;
   delete _root.Mp3_All_Mc.btn_lst3_mc.onRelease;
   delete _root.Mp3_All_Mc.btn_lst3_mc.onReleaseOutside;
   delete _root.Mp3_All_Mc.btn_lst4_mc.onPress;
   delete _root.Mp3_All_Mc.btn_lst4_mc.onRelease;
   delete _root.Mp3_All_Mc.btn_lst4_mc.onReleaseOutside;
   delete _root.Mp3_All_Mc.btn_lst5_mc.onPress;
   delete _root.Mp3_All_Mc.btn_lst5_mc.onRelease;
   delete _root.Mp3_All_Mc.btn_lst5_mc.onReleaseOutside;
   delete _root.Mp3_All_Mc.btn_back_mc.onPress;
   delete _root.Mp3_All_Mc.btn_back_mc.onRelease;
   delete _root.Mp3_All_Mc.btn_back_mc.onReleaseOutside;
   delete _root.Mp3_All_Mc.ind_scrlbar_mc.onPress;
   delete _root.Mp3_All_Mc.ind_scrlbase_mc.onPress;
}
function fc_com_Mp3UpdSts()
{
   var _loc3_;
   var _loc12_;
   var _loc17_;
   var _loc18_;
   var _loc16_;
   var _loc5_;
   var _loc11_ = new Array();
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
   _loc11_[0] = bf_sts_Mp3.STUP_MP3_STS_LSTTTL1;
   _loc11_[1] = bf_sts_Mp3.STUP_MP3_STS_LSTTTL2;
   _loc11_[2] = bf_sts_Mp3.STUP_MP3_STS_LSTTTL3;
   _loc11_[3] = bf_sts_Mp3.STUP_MP3_STS_LSTTTL4;
   _loc11_[4] = bf_sts_Mp3.STUP_MP3_STS_LSTTTL5;
   _loc11_[5] = bf_sts_Mp3.STUP_MP3_STS_LSTTTL6;
   _loc8_[0] = bf_sts_Mp3.STUP_MP3_STS_LSTNUM1;
   _loc8_[1] = bf_sts_Mp3.STUP_MP3_STS_LSTNUM2;
   _loc8_[2] = bf_sts_Mp3.STUP_MP3_STS_LSTNUM3;
   _loc8_[3] = bf_sts_Mp3.STUP_MP3_STS_LSTNUM4;
   _loc8_[4] = bf_sts_Mp3.STUP_MP3_STS_LSTNUM5;
   _loc8_[5] = bf_sts_Mp3.STUP_MP3_STS_LSTNUM6;
   _loc9_[0] = bf_sts_Mp3.STUP_MP3_BTN_LSTSEL1;
   _loc9_[1] = bf_sts_Mp3.STUP_MP3_BTN_LSTSEL2;
   _loc9_[2] = bf_sts_Mp3.STUP_MP3_BTN_LSTSEL3;
   _loc9_[3] = bf_sts_Mp3.STUP_MP3_BTN_LSTSEL4;
   _loc9_[4] = bf_sts_Mp3.STUP_MP3_BTN_LSTSEL5;
   _loc9_[5] = bf_sts_Mp3.STUP_MP3_BTN_LSTSEL6;
   _loc10_[0] = bf_sts_Mp3.STUP_MP3_STS_LSTTYP1;
   _loc10_[1] = bf_sts_Mp3.STUP_MP3_STS_LSTTYP2;
   _loc10_[2] = bf_sts_Mp3.STUP_MP3_STS_LSTTYP3;
   _loc10_[3] = bf_sts_Mp3.STUP_MP3_STS_LSTTYP4;
   _loc10_[4] = bf_sts_Mp3.STUP_MP3_STS_LSTTYP5;
   _loc10_[5] = bf_sts_Mp3.STUP_MP3_STS_LSTTYP6;
   _loc4_[0] = _root.Mp3_All_Mc.btn_lst0_mc;
   _loc4_[1] = _root.Mp3_All_Mc.btn_lst1_mc;
   _loc4_[2] = _root.Mp3_All_Mc.btn_lst2_mc;
   _loc4_[3] = _root.Mp3_All_Mc.btn_lst3_mc;
   _loc4_[4] = _root.Mp3_All_Mc.btn_lst4_mc;
   _loc4_[5] = _root.Mp3_All_Mc.btn_lst5_mc;
   _loc6_[0] = _root.Mp3_All_Mc.ind_folder1;
   _loc6_[1] = _root.Mp3_All_Mc.ind_folder2;
   _loc6_[2] = _root.Mp3_All_Mc.ind_folder3;
   _loc6_[3] = _root.Mp3_All_Mc.ind_folder4;
   _loc6_[4] = _root.Mp3_All_Mc.ind_folder5;
   _loc6_[5] = _root.Mp3_All_Mc.ind_folder6;
   _loc7_[0] = _root.Mp3_All_Mc.SkinChg_lst0_mc;
   _loc7_[1] = _root.Mp3_All_Mc.SkinChg_lst1_mc;
   _loc7_[2] = _root.Mp3_All_Mc.SkinChg_lst2_mc;
   _loc7_[3] = _root.Mp3_All_Mc.SkinChg_lst3_mc;
   _loc7_[4] = _root.Mp3_All_Mc.SkinChg_lst4_mc;
   _loc7_[5] = _root.Mp3_All_Mc.SkinChg_lst5_mc;
   _loc12_ = M_LST_UPDATE_OK;
   _loc3_ = 0;
   while(_loc3_ < M_LST_NUM)
   {
      if(_root.tsw_inp == _loc4_[_loc3_])
      {
         _loc12_ = M_LST_UPDATE_NG;
         break;
      }
      _loc3_ = _loc3_ + 1;
   }
   fc_com_SetBtn(_root.Av_Mult_Mc.btn_mp3_trkup_mc,Number(bf_sts_Mp3.STUP_MP3_BTN_TRKUP));
   fc_com_SetBtn(_root.Av_Mult_Mc.btn_mp3_trkdn_mc,Number(bf_sts_Mp3.STUP_MP3_BTN_TRKDN));
   fc_com_SetBtn(_root.Av_Mult_Mc.btn_mp3_fldup_mc,Number(bf_sts_Mp3.STUP_MP3_BTN_FLDUP));
   if(Number(bf_sts_Mp3.STUP_MP3_BTN_FLDUP) == DRW_BTNATR_NONE)
   {
      _root.Av_Mult_Mc.SkinChg_mp3_fldup_mc.gotoAndStop(1);
   }
   else
   {
      _root.Av_Mult_Mc.SkinChg_mp3_fldup_mc.gotoAndStop(2);
   }
   fc_com_SetBtn(_root.Av_Mult_Mc.btn_mp3_flddn_mc,Number(bf_sts_Mp3.STUP_MP3_BTN_FLDDN));
   if(Number(bf_sts_Mp3.STUP_MP3_BTN_FLDDN) == DRW_BTNATR_NONE)
   {
      _root.Av_Mult_Mc.SkinChg_mp3_flddn_mc.gotoAndStop(1);
   }
   else
   {
      _root.Av_Mult_Mc.SkinChg_mp3_flddn_mc.gotoAndStop(2);
   }
   if(_loc12_ == M_LST_UPDATE_OK)
   {
      fc_com_SetBtn(_root.Mp3_All_Mc.btn_lstup_mc,Number(bf_sts_Mp3.STUP_MP3_BTN_LSTUP));
      if(Number(bf_sts_Mp3.STUP_MP3_BTN_LSTUP) == DRW_BTNATR_NONE)
      {
         _root.Mp3_All_Mc.SkinChg_lstup_mc.gotoAndStop(1);
      }
      else
      {
         _root.Mp3_All_Mc.SkinChg_lstup_mc.gotoAndStop(2);
      }
   }
   if(_loc12_ == M_LST_UPDATE_OK)
   {
      fc_com_SetBtn(_root.Mp3_All_Mc.btn_lstdn_mc,Number(bf_sts_Mp3.STUP_MP3_BTN_LSTDN));
      if(Number(bf_sts_Mp3.STUP_MP3_BTN_LSTDN) == DRW_BTNATR_NONE)
      {
         _root.Mp3_All_Mc.SkinChg_lstdn_mc.gotoAndStop(1);
      }
      else
      {
         _root.Mp3_All_Mc.SkinChg_lstdn_mc.gotoAndStop(2);
      }
   }
   fc_com_SetBtn(_root.Mp3_All_Mc.btn_sel_mc,Number(bf_sts_Mp3.STUP_MP3_BTN_SEARCH));
   fc_com_SetBtn(_root.Mp3_All_Mc.btn_setting_mc,Number(bf_sts_Mp3.STUP_MP3_BTN_SETTING));
   fc_com_SetScrBtn(_root.Mp3_All_Mc.btn_dttlscr_mc,Number(bf_sts_Mp3.STUP_MP3_BTN_DSCSCR));
   fc_com_SetScrBtn(_root.Mp3_All_Mc.btn_tttlscr_mc,Number(bf_sts_Mp3.STUP_MP3_BTN_TTLSCR));
   fc_com_SetScrBtn(_root.Mp3_All_Mc.btn_artscr_mc,Number(bf_sts_Mp3.STUP_MP3_BTN_ARTSCR));
   fc_com_SetBtn(_root.Mp3_All_Mc.btn_back_mc,Number(bf_sts_Mp3.STUP_MP3_BTN_BACK));
   if(Number(bf_sts_Mp3.STUP_MP3_STS_ATRTRK) == DRW_STSATR_CLR)
   {
      _root.Av_Mult_Mc.img_mc.gotoAndStop(IMG_FRAME_NONE);
   }
   else
   {
      switch(Number(bf_sts_Mp3.STUP_MP3_STS_FILTYP))
      {
         case MP3_FIL_TYP_MP3:
            _root.Av_Mult_Mc.img_mc.gotoAndStop(IMG_FRAME_DMP3);
            break;
         case MP3_FIL_TYP_WMA:
            _root.Av_Mult_Mc.img_mc.gotoAndStop(IMG_FRAME_DWMA);
            break;
         case MP3_FIL_TYP_AAC:
            _root.Av_Mult_Mc.img_mc.gotoAndStop(IMG_FRAME_DAAC);
            break;
         case MP3_FIL_TYP_NON:
         default:
            _root.Av_Mult_Mc.img_mc.gotoAndStop(IMG_FRAME_DNON);
      }
   }
   fc_com_Mp3SetTrk();
   fc_com_Mp3SetTim();
   switch(Number(bf_sts_Mp3.STUP_MP3_STS_RPT))
   {
      case 1:
         _root.Mp3_All_Mc.ind_rpt_mc.gotoAndStop(RPT_FRM_FILE);
         break;
      case 2:
         _root.Mp3_All_Mc.ind_rpt_mc.gotoAndStop(RPT_FRM_FOLD);
         break;
      case 0:
      default:
         _root.Mp3_All_Mc.ind_rpt_mc.gotoAndStop(RPT_FRM_OFF);
   }
   switch(Number(bf_sts_Mp3.STUP_MP3_STS_RAND))
   {
      case 1:
         _root.Mp3_All_Mc.ind_rand_mc.gotoAndStop(RAND_FRM_FOLD);
         break;
      case 2:
         _root.Mp3_All_Mc.ind_rand_mc.gotoAndStop(RAND_FRM_ALL);
         break;
      case 0:
      default:
         _root.Mp3_All_Mc.ind_rand_mc.gotoAndStop(RAND_FRM_OFF);
   }
   if(this.nCurrentDispMode == this.N_MODE_MULT)
   {
      _root.Av_Mult_Mc.split_mp3_file.text = bf_sts_Mp3.STUP_MP3_STS_FILTXT;
      _root.Mp3_All_Mc.mp3_file.text = "";
   }
   else
   {
      _root.Av_Mult_Mc.split_mp3_file.text = "";
      _root.Mp3_All_Mc.mp3_file.text = bf_sts_Mp3.STUP_MP3_STS_FILTXT;
   }
   _root.Mp3_All_Mc.mp3_folder.text = bf_sts_Mp3.STUP_MP3_STS_FLDTXT;
   switch(Number(bf_sts_Mp3.STUP_MP3_STS_DSCICON))
   {
      case DRW_STSATR_OFF:
         _root.Mp3_All_Mc.cd_album.gotoAndStop(2);
         break;
      case DRW_STSATR_CLR:
      default:
         _root.Mp3_All_Mc.cd_album.gotoAndStop(1);
   }
   switch(Number(bf_sts_Mp3.STUP_MP3_STS_TTLICON))
   {
      case DRW_STSATR_OFF:
         _root.Mp3_All_Mc.cd_track.gotoAndStop(2);
         break;
      case DRW_STSATR_CLR:
      default:
         _root.Mp3_All_Mc.cd_track.gotoAndStop(1);
   }
   switch(Number(bf_sts_Mp3.STUP_MP3_STS_ARTICON))
   {
      case DRW_STSATR_OFF:
         _root.Mp3_All_Mc.cd_artist.gotoAndStop(2);
         break;
      case DRW_STSATR_CLR:
      default:
         _root.Mp3_All_Mc.cd_artist.gotoAndStop(1);
   }
   switch(Number(bf_sts_Mp3.STUP_MP3_STS_FLDICON))
   {
      case DRW_STSATR_OFF:
         _root.Av_Mult_Mc.folder_icon.gotoAndStop(2);
         break;
      case DRW_STSATR_CLR:
      default:
         _root.Av_Mult_Mc.folder_icon.gotoAndStop(1);
   }
   if(_loc12_ == M_LST_UPDATE_OK)
   {
      _loc3_ = 0;
      while(_loc3_ < M_LST_NUM)
      {
         fc_com_SetBtn(_loc4_[_loc3_],Number(_loc9_[_loc3_]));
         _loc4_[_loc3_].list_txt.text = _loc11_[_loc3_];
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
   if(_loc12_ == M_LST_UPDATE_OK)
   {
      if(Number(bf_sts_Mp3.STUP_MP3_STS_LSTSIZ) == 0)
      {
         _root.Mp3_All_Mc.ind_scrlbase_mc.gotoAndStop(2);
         _root.Mp3_All_Mc.ind_scrlbar_mc._height = 0;
      }
      else
      {
         _root.Mp3_All_Mc.ind_scrlbase_mc.gotoAndStop(1);
         _root.Mp3_All_Mc.ind_scrlbar_mc._y = 95 + Number(bf_sts_Mp3.STUP_MP3_STS_LSTOFS);
         _root.Mp3_All_Mc.ind_scrlbar_mc._height = Number(bf_sts_Mp3.STUP_MP3_STS_LSTSIZ);
      }
   }
   if(Number(bf_sts_com.STUP_COM_DSPLNG) == M_SET_LNG_POL)
   {
      _root.Mp3_All_Mc.btn_sel_mc.mullan_mc.gotoAndStop(2);
      _root.Mp3_All_Mc.btn_sel_mc.btn_text.text = "";
   }
   else
   {
      _root.Mp3_All_Mc.btn_sel_mc.mullan_mc.gotoAndStop(1);
      _root.Mp3_All_Mc.btn_sel_mc.btn_text.text = bf_sts_Mp3.STUP_MP3_STR_BTNSEARCH;
   }
   _root.Mp3_All_Mc.btn_setting_mc.btn_text.text = bf_sts_Mp3.STUP_MP3_STR_BTNSETTING;
   _root.Av_Mult_Mc.mp3_folder_text.text = bf_sts_Mp3.STUP_MP3_STR_DSPFLD;
   fc_com_Mp3BtnColUpd();
   if(_root.ons == ON)
   {
      fc_com_OnsSetStsMp3();
   }
}
function fc_com_Mp3SetTrk()
{
   var _loc2_;
   var _loc4_;
   var _loc3_;
   var _loc5_;
   if(Number(bf_sts_Mp3.STUP_MP3_STS_ATRTRK) == DRW_STSATR_CLR)
   {
      _root.Av_Mult_Mc.trk1_mc.gotoAndStop(1);
      _root.Av_Mult_Mc.trk2_mc.gotoAndStop(1);
      _root.Av_Mult_Mc.trk3_mc.gotoAndStop(1);
      _root.Av_Mult_Mc.all1_mc.gotoAndStop(1);
      _root.Av_Mult_Mc.all2_mc.gotoAndStop(1);
      _root.Av_Mult_Mc.all3_mc.gotoAndStop(1);
      _root.Av_Mult_Mc.slash.gotoAndStop(1);
      return undefined;
   }
   _loc2_ = Number(bf_sts_Mp3.STUP_MP3_STS_TRKNUM);
   _loc4_ = _loc2_ / 100 >> 0;
   _loc3_ = (_loc2_ - _loc4_ * 100) / 10 >> 0;
   _loc5_ = _loc2_ - _loc4_ * 100 - _loc3_ * 10 >> 0;
   if(_loc2_ >= 100)
   {
      _root.Av_Mult_Mc.trk1_mc.gotoAndStop(_loc4_ + 2);
      _root.Av_Mult_Mc.trk2_mc.gotoAndStop(_loc3_ + 2);
      _root.Av_Mult_Mc.trk3_mc.gotoAndStop(_loc5_ + 2);
   }
   else if(_loc2_ >= 10)
   {
      _root.Av_Mult_Mc.trk1_mc.gotoAndStop(1);
      _root.Av_Mult_Mc.trk2_mc.gotoAndStop(_loc3_ + 2);
      _root.Av_Mult_Mc.trk3_mc.gotoAndStop(_loc5_ + 2);
   }
   else
   {
      _root.Av_Mult_Mc.trk1_mc.gotoAndStop(1);
      _root.Av_Mult_Mc.trk2_mc.gotoAndStop(1);
      _root.Av_Mult_Mc.trk3_mc.gotoAndStop(_loc5_ + 2);
   }
   _loc2_ = Number(bf_sts_Mp3.STUP_MP3_STS_TRKCNT);
   _loc4_ = _loc2_ / 100 >> 0;
   _loc3_ = (_loc2_ - _loc4_ * 100) / 10 >> 0;
   _loc5_ = _loc2_ - _loc4_ * 100 - _loc3_ * 10 >> 0;
   if(_loc2_ >= 100)
   {
      _root.Av_Mult_Mc.all1_mc.gotoAndStop(_loc4_ + 2);
      _root.Av_Mult_Mc.all2_mc.gotoAndStop(_loc3_ + 2);
      _root.Av_Mult_Mc.all3_mc.gotoAndStop(_loc5_ + 2);
   }
   else if(_loc2_ >= 10)
   {
      _root.Av_Mult_Mc.all1_mc.gotoAndStop(_loc3_ + 2);
      _root.Av_Mult_Mc.all2_mc.gotoAndStop(_loc5_ + 2);
      _root.Av_Mult_Mc.all3_mc.gotoAndStop(1);
   }
   else
   {
      _root.Av_Mult_Mc.all1_mc.gotoAndStop(_loc5_ + 2);
      _root.Av_Mult_Mc.all2_mc.gotoAndStop(1);
      _root.Av_Mult_Mc.all3_mc.gotoAndStop(1);
   }
   _root.Av_Mult_Mc.slash.gotoAndStop(2);
}
function fc_com_Mp3SetTim()
{
   var _loc2_;
   var _loc5_;
   var _loc4_;
   var _loc3_;
   if(Number(bf_sts_Mp3.STUP_MP3_STS_ATRTIME) == DRW_STSATR_CLR)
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
      _root.Mp3_All_Mc.ply_hour1_mc.gotoAndStop(1);
      _root.Mp3_All_Mc.ply_hour2_mc.gotoAndStop(1);
      _root.Mp3_All_Mc.ply_min1_mc.gotoAndStop(1);
      _root.Mp3_All_Mc.ply_min2_mc.gotoAndStop(1);
      _root.Mp3_All_Mc.ply_sec1_mc.gotoAndStop(1);
      _root.Mp3_All_Mc.ply_sec2_mc.gotoAndStop(1);
      _root.Mp3_All_Mc.plyhour.gotoAndStop(1);
      _root.Mp3_All_Mc.plymin.gotoAndStop(1);
      _root.Mp3_All_Mc.plysec.gotoAndStop(1);
      _root.Mp3_All_Mc.all_hour1_mc.gotoAndStop(1);
      _root.Mp3_All_Mc.all_hour2_mc.gotoAndStop(1);
      _root.Mp3_All_Mc.all_min1_mc.gotoAndStop(1);
      _root.Mp3_All_Mc.all_min2_mc.gotoAndStop(1);
      _root.Mp3_All_Mc.all_sec1_mc.gotoAndStop(1);
      _root.Mp3_All_Mc.all_sec2_mc.gotoAndStop(1);
      _root.Mp3_All_Mc.allhour.gotoAndStop(1);
      _root.Mp3_All_Mc.allmin.gotoAndStop(1);
      _root.Mp3_All_Mc.allsec.gotoAndStop(1);
      _root.Mp3_All_Mc.timebar_mc.gotoAndStop(1);
      return undefined;
   }
   if(bf_sts_Mp3.STUP_MP3_STS_PLYHOUR == "")
   {
      _root.Av_Mult_Mc.hourm_mc.gotoAndStop(1);
      _root.Av_Mult_Mc.hour1_mc.gotoAndStop(1);
      _root.Av_Mult_Mc.hour2_mc.gotoAndStop(1);
      _root.Av_Mult_Mc.plyhour_mc.gotoAndStop(1);
   }
   else
   {
      if(bf_sts_Mp3.STUP_MP3_STS_PLYHOUR.substr(0,1) == "-")
      {
         _loc2_ = bf_sts_Mp3.STUP_MP3_STS_PLYHOUR.substr(1,bf_sts_Mp3.STUP_MP3_STS_PLYHOUR.length - 1);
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
         _loc2_ = Number(bf_sts_Mp3.STUP_MP3_STS_PLYHOUR);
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
   if(bf_sts_Mp3.STUP_MP3_STS_PLYMIN.substr(0,1) == "-")
   {
      _loc2_ = bf_sts_Mp3.STUP_MP3_STS_PLYMIN.substr(1,bf_sts_Mp3.STUP_MP3_STS_PLYMIN.length - 1);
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
      _loc2_ = Number(bf_sts_Mp3.STUP_MP3_STS_PLYMIN);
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
   _loc2_ = Number(bf_sts_Mp3.STUP_MP3_STS_PLYSEC);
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
   if(bf_sts_Mp3.STUP_MP3_STS_PLYHOUR == "")
   {
      _root.Mp3_All_Mc.ply_hour1_mc.gotoAndStop(1);
      _root.Mp3_All_Mc.ply_hour2_mc.gotoAndStop(1);
      _root.Mp3_All_Mc.plyhour.gotoAndStop(1);
   }
   else
   {
      if(bf_sts_Mp3.STUP_MP3_STS_PLYHOUR.substr(0,1) == "-")
      {
         _root.Mp3_All_Mc.ply_hour1_mc.gotoAndStop(1);
         _root.Mp3_All_Mc.ply_hour2_mc.gotoAndStop(2);
      }
      else
      {
         _loc2_ = Number(bf_sts_Mp3.STUP_MP3_STS_PLYHOUR);
         _loc4_ = _loc2_ / 10 >> 0;
         _loc3_ = _loc2_ % 10 >> 0;
         if(_loc2_ >= 10)
         {
            _root.Mp3_All_Mc.ply_hour1_mc.gotoAndStop(_loc4_ + 2);
            _root.Mp3_All_Mc.ply_hour2_mc.gotoAndStop(_loc3_ + 2);
         }
         else
         {
            _root.Mp3_All_Mc.ply_hour1_mc.gotoAndStop(1);
            _root.Mp3_All_Mc.ply_hour2_mc.gotoAndStop(_loc3_ + 2);
         }
      }
      _root.Mp3_All_Mc.plyhour.gotoAndStop(2);
   }
   if(bf_sts_Mp3.STUP_MP3_STS_PLYMIN.substr(0,1) == "-")
   {
      _root.Mp3_All_Mc.ply_min1_mc.gotoAndStop(1);
      _root.Mp3_All_Mc.ply_min2_mc.gotoAndStop(2);
   }
   else
   {
      _loc2_ = Number(bf_sts_Mp3.STUP_MP3_STS_PLYMIN);
      _loc4_ = _loc2_ / 10 >> 0;
      _loc3_ = _loc2_ % 10 >> 0;
      if(_loc2_ >= 10)
      {
         _root.Mp3_All_Mc.ply_min1_mc.gotoAndStop(_loc4_ + 2);
         _root.Mp3_All_Mc.ply_min2_mc.gotoAndStop(_loc3_ + 2);
      }
      else
      {
         _root.Mp3_All_Mc.ply_min1_mc.gotoAndStop(1);
         _root.Mp3_All_Mc.ply_min2_mc.gotoAndStop(_loc3_ + 2);
      }
   }
   _root.Mp3_All_Mc.plymin.gotoAndStop(2);
   if(bf_sts_Mp3.STUP_MP3_STS_PLYHOUR.substr(0,1) == "-" || bf_sts_Mp3.STUP_MP3_STS_PLYMIN.substr(0,1) == "-")
   {
      _root.Mp3_All_Mc.ply_sec1_mc.gotoAndStop(2);
      _root.Mp3_All_Mc.ply_sec2_mc.gotoAndStop(2);
   }
   else
   {
      _loc2_ = Number(bf_sts_Mp3.STUP_MP3_STS_PLYSEC);
      _loc4_ = _loc2_ / 10 >> 0;
      _loc3_ = _loc2_ % 10 >> 0;
      if(_loc2_ >= 10)
      {
         _root.Mp3_All_Mc.ply_sec1_mc.gotoAndStop(_loc4_ + 2);
         _root.Mp3_All_Mc.ply_sec2_mc.gotoAndStop(_loc3_ + 2);
      }
      else
      {
         _root.Mp3_All_Mc.ply_sec1_mc.gotoAndStop(2);
         _root.Mp3_All_Mc.ply_sec2_mc.gotoAndStop(_loc3_ + 2);
      }
   }
   _root.Mp3_All_Mc.plysec.gotoAndStop(2);
   if(bf_sts_Mp3.STUP_MP3_STS_PLYHOUR == "")
   {
      _root.Mp3_All_Mc.ply_hour1_mc._x = -500;
      _root.Mp3_All_Mc.ply_hour2_mc._x = -500;
      _root.Mp3_All_Mc.ply_min1_mc._x = 206;
      _root.Mp3_All_Mc.ply_min2_mc._x = 215;
      _root.Mp3_All_Mc.ply_sec1_mc._x = 230;
      _root.Mp3_All_Mc.ply_sec2_mc._x = 239;
      _root.Mp3_All_Mc.plyhour._x = -500;
      _root.Mp3_All_Mc.plymin._x = 225;
      _root.Mp3_All_Mc.plysec._x = 250;
   }
   else
   {
      _root.Mp3_All_Mc.ply_hour1_mc._x = 207;
      _root.Mp3_All_Mc.ply_hour2_mc._x = 216;
      _root.Mp3_All_Mc.ply_min1_mc._x = 234;
      _root.Mp3_All_Mc.ply_min2_mc._x = 243;
      _root.Mp3_All_Mc.ply_sec1_mc._x = 258;
      _root.Mp3_All_Mc.ply_sec2_mc._x = 267;
      _root.Mp3_All_Mc.plyhour._x = 226;
      _root.Mp3_All_Mc.plymin._x = 253;
      _root.Mp3_All_Mc.plysec._x = 278;
   }
   if(bf_sts_Mp3.STUP_MP3_STS_ALLHOUR == "")
   {
      _root.Mp3_All_Mc.all_hour1_mc.gotoAndStop(1);
      _root.Mp3_All_Mc.all_hour2_mc.gotoAndStop(1);
      _root.Mp3_All_Mc.allhour.gotoAndStop(1);
   }
   else
   {
      _loc2_ = Number(bf_sts_Mp3.STUP_MP3_STS_ALLHOUR);
      _loc4_ = _loc2_ / 10 >> 0;
      _loc3_ = _loc2_ % 10 >> 0;
      if(_loc2_ >= 10)
      {
         _root.Mp3_All_Mc.all_hour1_mc.gotoAndStop(_loc4_ + 2);
         _root.Mp3_All_Mc.all_hour2_mc.gotoAndStop(_loc3_ + 2);
      }
      else
      {
         _root.Mp3_All_Mc.all_hour1_mc.gotoAndStop(1);
         _root.Mp3_All_Mc.all_hour2_mc.gotoAndStop(_loc3_ + 2);
      }
      _root.Mp3_All_Mc.allhour.gotoAndStop(2);
   }
   _loc2_ = Number(bf_sts_Mp3.STUP_MP3_STS_ALLMIN);
   _loc4_ = _loc2_ / 10 >> 0;
   _loc3_ = _loc2_ % 10 >> 0;
   if(_loc2_ >= 10)
   {
      _root.Mp3_All_Mc.all_min1_mc.gotoAndStop(_loc4_ + 2);
      _root.Mp3_All_Mc.all_min2_mc.gotoAndStop(_loc3_ + 2);
   }
   else
   {
      _root.Mp3_All_Mc.all_min1_mc.gotoAndStop(1);
      _root.Mp3_All_Mc.all_min2_mc.gotoAndStop(_loc3_ + 2);
   }
   _root.Mp3_All_Mc.allmin.gotoAndStop(2);
   _loc2_ = Number(bf_sts_Mp3.STUP_MP3_STS_ALLSEC);
   _loc4_ = _loc2_ / 10 >> 0;
   _loc3_ = _loc2_ % 10 >> 0;
   if(_loc2_ >= 10)
   {
      _root.Mp3_All_Mc.all_sec1_mc.gotoAndStop(_loc4_ + 2);
      _root.Mp3_All_Mc.all_sec2_mc.gotoAndStop(_loc3_ + 2);
   }
   else
   {
      _root.Mp3_All_Mc.all_sec1_mc.gotoAndStop(2);
      _root.Mp3_All_Mc.all_sec2_mc.gotoAndStop(_loc3_ + 2);
   }
   _root.Mp3_All_Mc.allsec.gotoAndStop(2);
   if(bf_sts_Mp3.STUP_MP3_STS_PLYMIN.substr(0,1) == "-" || bf_sts_Mp3.STUP_MP3_STS_PLYHOUR.substr(0,1) == "-")
   {
      _root.Mp3_All_Mc.timebar_mc.gotoAndStop(1);
   }
   else
   {
      ply_tim = Number(bf_sts_Mp3.STUP_MP3_STS_PLYMIN) * 60 + Number(bf_sts_Mp3.STUP_MP3_STS_PLYSEC);
      if(bf_sts_Mp3.STUP_MP3_STS_PLYHOUR != "")
      {
         ply_tim += Number(bf_sts_Mp3.STUP_MP3_STS_PLYHOUR) * 3600;
      }
      all_tim = Number(bf_sts_Mp3.STUP_MP3_STS_ALLMIN) * 60 + Number(bf_sts_Mp3.STUP_MP3_STS_ALLSEC);
      if(bf_sts_Mp3.STUP_MP3_STS_ALLHOUR != "")
      {
         all_tim += Number(bf_sts_Mp3.STUP_MP3_STS_ALLHOUR) * 3600;
      }
      if(ply_tim == 0)
      {
         _root.Mp3_All_Mc.timebar_mc.gotoAndStop(1);
      }
      else
      {
         _root.Mp3_All_Mc.timebar_mc.gotoAndStop(2);
         per = ply_tim / all_tim;
         if(per < 0)
         {
            _root.Mp3_All_Mc.timebar_mc.gotoAndStop(1);
         }
         else if(per > 1)
         {
            _root.Mp3_All_Mc.timebar_mc.gotoAndStop(2);
            _root.Mp3_All_Mc.timebar_mc._width = 262;
         }
         else
         {
            _root.Mp3_All_Mc.timebar_mc.gotoAndStop(2);
            _root.Mp3_All_Mc.timebar_mc._width = per * 262;
         }
      }
   }
}
function fc_com_Mp3BtnColUpd()
{
   _root.mp3_btn_src1 = fc_com_SkinClrScrBtnUpd(_root.mp3_btn_src1,_root.Mp3_All_Mc.SkinChg_artscr_mc,Number(bf_sts_Mp3.STUP_MP3_BTN_ARTSCR));
   _root.mp3_btn_src2 = fc_com_SkinClrScrBtnUpd(_root.mp3_btn_src2,_root.Mp3_All_Mc.SkinChg_tttlscr_mc,Number(bf_sts_Mp3.STUP_MP3_BTN_TTLSCR));
   _root.mp3_btn_src3 = fc_com_SkinClrScrBtnUpd(_root.mp3_btn_src3,_root.Mp3_All_Mc.SkinChg_dttlscr_mc,Number(bf_sts_Mp3.STUP_MP3_BTN_DSCSCR));
}
if(this.nCurrentDispMode == this.N_MODE_NV)
{
   this.Av_Mult_Mc._x = this.N_MULTX_NV;
   this.Mp3_All_Mc._x = this.N_FULLX_NV;
}
else if(this.nCurrentDispMode == this.N_MODE_MULT)
{
   this.Av_Mult_Mc._x = this.N_MULTX_MULT;
   this.Mp3_All_Mc._x = this.N_FULLX_MULT;
   _root.Av_Mult_Mc.Pat_AvDisp_132x50_Mc._x = 58;
   _root.Av_Mult_Mc.Pat_AvDisp2_132x50_Mc._x = -1000;
}
else
{
   this.Av_Mult_Mc._x = this.N_MULTX_AV;
   this.Mp3_All_Mc._x = this.N_FULLX_AV;
   _root.Av_Mult_Mc.Pat_AvDisp_132x50_Mc._x = -1000;
   _root.Av_Mult_Mc.Pat_AvDisp2_132x50_Mc._x = 58;
}
_root.Av_Mult_Mc.time_mc._y = N_TIME_POS_Y;
