function fc_com_CdSetTtlHdlr()
{
   _root.Av_Mult_Mc.btn_cd_TrackU_mc.onPress = fc_btn_CdTrkUpPressHdlr;
   _root.Av_Mult_Mc.btn_cd_TrackU_mc.onRelease = fc_btn_CdTrkUpReleaseHdlr;
   _root.Av_Mult_Mc.btn_cd_TrackU_mc.onReleaseOutside = fc_btn_CdTrkUpReleaseHdlr;
   _root.Av_Mult_Mc.btn_cd_TrackU_mc.tdn = OFF;
   _root.Av_Mult_Mc.btn_cd_TrackD_mc.onPress = fc_btn_CdTrkDnPressHdlr;
   _root.Av_Mult_Mc.btn_cd_TrackD_mc.onRelease = fc_btn_CdTrkDnReleaseHdlr;
   _root.Av_Mult_Mc.btn_cd_TrackD_mc.onReleaseOutside = fc_btn_CdTrkDnReleaseHdlr;
   _root.Av_Mult_Mc.btn_cd_TrackD_mc.tdn = OFF;
   _root.Cd_All_Mc.btn_cd_list_mc.onPress = fc_btn_CdSrhPressHdlr;
   _root.Cd_All_Mc.btn_cd_list_mc.onRelease = fc_btn_CdSrhReleaseHdlr;
   _root.Cd_All_Mc.btn_cd_list_mc.onReleaseOutside = fc_btn_CdSrhReleaseHdlr;
   _root.Cd_All_Mc.btn_cd_list_mc.tdn = OFF;
   _root.Cd_All_Mc.btn_cd_pre_mc.onPress = fc_btn_CdSetPressHdlr;
   _root.Cd_All_Mc.btn_cd_pre_mc.onRelease = fc_btn_CdSetReleaseHdlr;
   _root.Cd_All_Mc.btn_cd_pre_mc.onReleaseOutside = fc_btn_CdSetReleaseHdlr;
   _root.Cd_All_Mc.btn_cd_pre_mc.tdn = OFF;
   _root.Cd_All_Mc.Cd_Album_Txt_mc.onPress = fc_btn_CdAbmScrPressHdlr;
   _root.Cd_All_Mc.Cd_Album_Txt_mc.onRelease = fc_btn_CdAbmScrReleaseHdlr;
   _root.Cd_All_Mc.Cd_Album_Txt_mc.onReleaseOutside = fc_btn_CdAbmScrReleaseHdlr;
   _root.Cd_All_Mc.Cd_Album_Txt_mc.tdn = OFF;
   _root.Cd_All_Mc.Cd_Track_Txt_mc.onPress = fc_btn_CdTrkScrPressHdlr;
   _root.Cd_All_Mc.Cd_Track_Txt_mc.onRelease = fc_btn_CdTrkScrReleaseHdlr;
   _root.Cd_All_Mc.Cd_Track_Txt_mc.onReleaseOutside = fc_btn_CdTrkScrReleaseHdlr;
   _root.Cd_All_Mc.Cd_Track_Txt_mc.tdn = OFF;
   _root.Cd_All_Mc.Cd_Artist_Txt_mc.onPress = fc_btn_CdArtScrPressHdlr;
   _root.Cd_All_Mc.Cd_Artist_Txt_mc.onRelease = fc_btn_CdArtScrReleaseHdlr;
   _root.Cd_All_Mc.Cd_Artist_Txt_mc.onReleaseOutside = fc_btn_CdArtScrReleaseHdlr;
   _root.Cd_All_Mc.Cd_Artist_Txt_mc.tdn = OFF;
}
function fc_com_CdDelTtlHdlr()
{
   _root.tsw_inp = null;
   delete _root.Av_Mult_Mc.btn_cd_TrackU_mc.onPress;
   delete _root.Av_Mult_Mc.btn_cd_TrackU_mc.onRelease;
   delete _root.Av_Mult_Mc.btn_cd_TrackU_mc.onReleaseOutside;
   delete _root.Av_Mult_Mc.btn_cd_TrackD_mc.onPress;
   delete _root.Av_Mult_Mc.btn_cd_TrackD_mc.onRelease;
   delete _root.Av_Mult_Mc.btn_cd_TrackD_mc.onReleaseOutside;
   delete _root.Cd_All_Mc.btn_cd_list_mc.onPress;
   delete _root.Cd_All_Mc.btn_cd_list_mc.onRelease;
   delete _root.Cd_All_Mc.btn_cd_list_mc.onReleaseOutside;
   delete _root.Cd_All_Mc.btn_cd_pre_mc.onPress;
   delete _root.Cd_All_Mc.btn_cd_pre_mc.onRelease;
   delete _root.Cd_All_Mc.btn_cd_pre_mc.onReleaseOutside;
   delete _root.Cd_All_Mc.Cd_Album_Txt_mc.onPress;
   delete _root.Cd_All_Mc.Cd_Album_Txt_mc.onRelease;
   delete _root.Cd_All_Mc.Cd_Album_Txt_mc.onReleaseOutside;
   delete _root.Cd_All_Mc.Cd_Track_Txt_mc.onPress;
   delete _root.Cd_All_Mc.Cd_Track_Txt_mc.onRelease;
   delete _root.Cd_All_Mc.Cd_Track_Txt_mc.onReleaseOutside;
   delete _root.Cd_All_Mc.Cd_Artist_Txt_mc.onPress;
   delete _root.Cd_All_Mc.Cd_Artist_Txt_mc.onRelease;
   delete _root.Cd_All_Mc.Cd_Artist_Txt_mc.onReleaseOutside;
}
function fc_com_CdSetLstHdlr()
{
   _root.Av_Mult_Mc.btn_cd_TrackU_mc.onPress = fc_btn_CdTrkUpPressHdlr;
   _root.Av_Mult_Mc.btn_cd_TrackU_mc.onRelease = fc_btn_CdTrkUpReleaseHdlr;
   _root.Av_Mult_Mc.btn_cd_TrackU_mc.onReleaseOutside = fc_btn_CdTrkUpReleaseHdlr;
   _root.Av_Mult_Mc.btn_cd_TrackU_mc.tdn = OFF;
   _root.Av_Mult_Mc.btn_cd_TrackD_mc.onPress = fc_btn_CdTrkDnPressHdlr;
   _root.Av_Mult_Mc.btn_cd_TrackD_mc.onRelease = fc_btn_CdTrkDnReleaseHdlr;
   _root.Av_Mult_Mc.btn_cd_TrackD_mc.onReleaseOutside = fc_btn_CdTrkDnReleaseHdlr;
   _root.Av_Mult_Mc.btn_cd_TrackD_mc.tdn = OFF;
   _root.Cd_All_Mc.lstu_mc.onPress = fc_btn_CdLstUpPressHdlr;
   _root.Cd_All_Mc.lstu_mc.onRelease = fc_btn_CdLstUpReleaseHdlr;
   _root.Cd_All_Mc.lstu_mc.onReleaseOutside = fc_btn_CdLstUpReleaseHdlr;
   _root.Cd_All_Mc.lstu_mc.tdn = OFF;
   _root.Cd_All_Mc.lstd_mc.onPress = fc_btn_CdLstDnPressHdlr;
   _root.Cd_All_Mc.lstd_mc.onRelease = fc_btn_CdLstDnReleaseHdlr;
   _root.Cd_All_Mc.lstd_mc.onReleaseOutside = fc_btn_CdLstDnReleaseHdlr;
   _root.Cd_All_Mc.lstd_mc.tdn = OFF;
   _root.Cd_All_Mc.lst1_mc.onPress = fc_btn_CdLst1PressHdlr;
   _root.Cd_All_Mc.lst1_mc.onRelease = fc_btn_CdLst1ReleaseHdlr;
   _root.Cd_All_Mc.lst1_mc.onReleaseOutside = fc_btn_CdLst1ReleaseHdlr;
   _root.Cd_All_Mc.lst1_mc.tdn = OFF;
   _root.Cd_All_Mc.lst2_mc.onPress = fc_btn_CdLst2PressHdlr;
   _root.Cd_All_Mc.lst2_mc.onRelease = fc_btn_CdLst2ReleaseHdlr;
   _root.Cd_All_Mc.lst2_mc.onReleaseOutside = fc_btn_CdLst2ReleaseHdlr;
   _root.Cd_All_Mc.lst2_mc.tdn = OFF;
   _root.Cd_All_Mc.lst3_mc.onPress = fc_btn_CdLst3PressHdlr;
   _root.Cd_All_Mc.lst3_mc.onRelease = fc_btn_CdLst3ReleaseHdlr;
   _root.Cd_All_Mc.lst3_mc.onReleaseOutside = fc_btn_CdLst3ReleaseHdlr;
   _root.Cd_All_Mc.lst3_mc.tdn = OFF;
   _root.Cd_All_Mc.lst4_mc.onPress = fc_btn_CdLst4PressHdlr;
   _root.Cd_All_Mc.lst4_mc.onRelease = fc_btn_CdLst4ReleaseHdlr;
   _root.Cd_All_Mc.lst4_mc.onReleaseOutside = fc_btn_CdLst4ReleaseHdlr;
   _root.Cd_All_Mc.lst4_mc.tdn = OFF;
   _root.Cd_All_Mc.lst5_mc.onPress = fc_btn_CdLst5PressHdlr;
   _root.Cd_All_Mc.lst5_mc.onRelease = fc_btn_CdLst5ReleaseHdlr;
   _root.Cd_All_Mc.lst5_mc.onReleaseOutside = fc_btn_CdLst5ReleaseHdlr;
   _root.Cd_All_Mc.lst5_mc.tdn = OFF;
   _root.Cd_All_Mc.lst6_mc.onPress = fc_btn_CdLst6PressHdlr;
   _root.Cd_All_Mc.lst6_mc.onRelease = fc_btn_CdLst6ReleaseHdlr;
   _root.Cd_All_Mc.lst6_mc.onReleaseOutside = fc_btn_CdLst6ReleaseHdlr;
   _root.Cd_All_Mc.lst6_mc.tdn = OFF;
   _root.Cd_All_Mc.btn_back_mc.onPress = fc_btn_CdBckPressHdlr;
   _root.Cd_All_Mc.btn_back_mc.onRelease = fc_btn_CdBckReleaseHdlr;
   _root.Cd_All_Mc.btn_back_mc.onReleaseOutside = fc_btn_CdBckReleaseHdlr;
   _root.Cd_All_Mc.btn_back_mc.tdn = OFF;
   _root.Cd_All_Mc.ind_listbar_mc.onPress = fc_btn_NonPressHdlr;
   _root.Cd_All_Mc.ind_listbase_mc.onPress = fc_btn_CdSbrPressHdlr;
}
function fc_com_CdDelLstHdlr()
{
   _root.tsw_inp = null;
   delete _root.Av_Mult_Mc.btn_cd_TrackU_mc.onPress;
   delete _root.Av_Mult_Mc.btn_cd_TrackU_mc.onRelease;
   delete _root.Av_Mult_Mc.btn_cd_TrackU_mc.onReleaseOutside;
   delete _root.Av_Mult_Mc.btn_cd_TrackD_mc.onPress;
   delete _root.Av_Mult_Mc.btn_cd_TrackD_mc.onRelease;
   delete _root.Av_Mult_Mc.btn_cd_TrackD_mc.onReleaseOutside;
   delete _root.Cd_All_Mc.lstu_mc.onPress;
   delete _root.Cd_All_Mc.lstu_mc.onRelease;
   delete _root.Cd_All_Mc.lstu_mc.onReleaseOutside;
   delete _root.Cd_All_Mc.lstd_mc.onPress;
   delete _root.Cd_All_Mc.lstd_mc.onRelease;
   delete _root.Cd_All_Mc.lstd_mc.onReleaseOutside;
   delete _root.Cd_All_Mc.lst1_mc.onPress;
   delete _root.Cd_All_Mc.lst1_mc.onRelease;
   delete _root.Cd_All_Mc.lst1_mc.onReleaseOutside;
   delete _root.Cd_All_Mc.lst2_mc.onPress;
   delete _root.Cd_All_Mc.lst2_mc.onRelease;
   delete _root.Cd_All_Mc.lst2_mc.onReleaseOutside;
   delete _root.Cd_All_Mc.lst3_mc.onPress;
   delete _root.Cd_All_Mc.lst3_mc.onRelease;
   delete _root.Cd_All_Mc.lst3_mc.onReleaseOutside;
   delete _root.Cd_All_Mc.lst4_mc.onPress;
   delete _root.Cd_All_Mc.lst4_mc.onRelease;
   delete _root.Cd_All_Mc.lst4_mc.onReleaseOutside;
   delete _root.Cd_All_Mc.lst5_mc.onPress;
   delete _root.Cd_All_Mc.lst5_mc.onRelease;
   delete _root.Cd_All_Mc.lst5_mc.onReleaseOutside;
   delete _root.Cd_All_Mc.lst6_mc.onPress;
   delete _root.Cd_All_Mc.lst6_mc.onRelease;
   delete _root.Cd_All_Mc.lst6_mc.onReleaseOutside;
   delete _root.Cd_All_Mc.btn_back_mc.onPress;
   delete _root.Cd_All_Mc.btn_back_mc.onRelease;
   delete _root.Cd_All_Mc.btn_back_mc.onReleaseOutside;
   delete _root.Cd_All_Mc.ind_listbar_mc.onPress;
   delete _root.Cd_All_Mc.ind_listbase_mc.onPress;
}
function fc_com_CdUpdSts()
{
   var _loc13_;
   var _loc14_;
   var _loc12_;
   var _loc4_;
   var _loc8_ = new Array();
   var _loc6_ = new Array();
   var _loc7_ = new Array();
   var _loc3_ = new Array();
   var _loc5_ = new Array();
   var _loc9_ = [0,18,26,35,43,52];
   var _loc11_ = [224,204,196,187,179,170];
   var _loc10_ = [5,24,32,41,49,58];
   _loc8_[0] = bf_sts_Cd.STUP_CDP_STS_LSTTTL1;
   _loc8_[1] = bf_sts_Cd.STUP_CDP_STS_LSTTTL2;
   _loc8_[2] = bf_sts_Cd.STUP_CDP_STS_LSTTTL3;
   _loc8_[3] = bf_sts_Cd.STUP_CDP_STS_LSTTTL4;
   _loc8_[4] = bf_sts_Cd.STUP_CDP_STS_LSTTTL5;
   _loc8_[5] = bf_sts_Cd.STUP_CDP_STS_LSTTTL6;
   _loc6_[0] = bf_sts_Cd.STUP_CDP_STS_LSTNUM1;
   _loc6_[1] = bf_sts_Cd.STUP_CDP_STS_LSTNUM2;
   _loc6_[2] = bf_sts_Cd.STUP_CDP_STS_LSTNUM3;
   _loc6_[3] = bf_sts_Cd.STUP_CDP_STS_LSTNUM4;
   _loc6_[4] = bf_sts_Cd.STUP_CDP_STS_LSTNUM5;
   _loc6_[5] = bf_sts_Cd.STUP_CDP_STS_LSTNUM6;
   _loc7_[0] = bf_sts_Cd.STUP_CDP_BTN_LSTSEL1;
   _loc7_[1] = bf_sts_Cd.STUP_CDP_BTN_LSTSEL2;
   _loc7_[2] = bf_sts_Cd.STUP_CDP_BTN_LSTSEL3;
   _loc7_[3] = bf_sts_Cd.STUP_CDP_BTN_LSTSEL4;
   _loc7_[4] = bf_sts_Cd.STUP_CDP_BTN_LSTSEL5;
   _loc7_[5] = bf_sts_Cd.STUP_CDP_BTN_LSTSEL6;
   _loc3_[0] = _root.Cd_All_Mc.lst1_mc;
   _loc3_[1] = _root.Cd_All_Mc.lst2_mc;
   _loc3_[2] = _root.Cd_All_Mc.lst3_mc;
   _loc3_[3] = _root.Cd_All_Mc.lst4_mc;
   _loc3_[4] = _root.Cd_All_Mc.lst5_mc;
   _loc3_[5] = _root.Cd_All_Mc.lst6_mc;
   _loc5_[0] = _root.Cd_All_Mc.SkinChg_lst1_mc;
   _loc5_[1] = _root.Cd_All_Mc.SkinChg_lst2_mc;
   _loc5_[2] = _root.Cd_All_Mc.SkinChg_lst3_mc;
   _loc5_[3] = _root.Cd_All_Mc.SkinChg_lst4_mc;
   _loc5_[4] = _root.Cd_All_Mc.SkinChg_lst5_mc;
   _loc5_[5] = _root.Cd_All_Mc.SkinChg_lst6_mc;
   fc_com_SetBtn(_root.Av_Mult_Mc.btn_cd_TrackU_mc,Number(bf_sts_Cd.STUP_CDP_BTN_TRKUP));
   fc_com_SetBtn(_root.Av_Mult_Mc.btn_cd_TrackD_mc,Number(bf_sts_Cd.STUP_CDP_BTN_TRKDN));
   fc_com_SetBtn(_root.Cd_All_Mc.lstu_mc,Number(bf_sts_Cd.STUP_CDP_BTN_LSTUP));
   if(Number(bf_sts_Cd.STUP_CDP_BTN_LSTUP) == DRW_BTNATR_NONE)
   {
      _root.Cd_All_Mc.SkinChg_lstu_mc.gotoAndStop(1);
   }
   else
   {
      _root.Cd_All_Mc.SkinChg_lstu_mc.gotoAndStop(2);
   }
   fc_com_SetBtn(_root.Cd_All_Mc.lstd_mc,Number(bf_sts_Cd.STUP_CDP_BTN_LSTDN));
   if(Number(bf_sts_Cd.STUP_CDP_BTN_LSTDN) == DRW_BTNATR_NONE)
   {
      _root.Cd_All_Mc.SkinChg_lstd_mc.gotoAndStop(1);
   }
   else
   {
      _root.Cd_All_Mc.SkinChg_lstd_mc.gotoAndStop(2);
   }
   fc_com_SetBtn(_root.Cd_All_Mc.btn_cd_list_mc,Number(bf_sts_Cd.STUP_CDP_BTN_SEARCH));
   fc_com_SetBtn(_root.Cd_All_Mc.btn_cd_pre_mc,Number(bf_sts_Cd.STUP_CDP_BTN_SETTING));
   fc_com_SetScrBtn(_root.Cd_All_Mc.Cd_Album_Txt_mc,Number(bf_sts_Cd.STUP_CDP_BTN_DSCSCR));
   fc_com_SetScrBtn(_root.Cd_All_Mc.Cd_Track_Txt_mc,Number(bf_sts_Cd.STUP_CDP_BTN_TRKSCR));
   fc_com_SetScrBtn(_root.Cd_All_Mc.Cd_Artist_Txt_mc,Number(bf_sts_Cd.STUP_CDP_BTN_ARTSCR));
   fc_com_SetBtn(_root.Cd_All_Mc.btn_back_mc,Number(bf_sts_Cd.STUP_CDP_BTN_BACK));
   fc_com_CdBtnColUpd();
   if(Number(bf_sts_Cd.STUP_CDP_STS_ATRTRK) == DRW_STSATR_CLR)
   {
      _root.Av_Mult_Mc.img_mc.gotoAndStop(IMG_FRAME_NON);
   }
   else
   {
      _root.Av_Mult_Mc.img_mc.gotoAndStop(IMG_FRAME_CDDA);
   }
   fc_com_CdSetTrk();
   fc_com_CdSetTim();
   switch(Number(bf_sts_Cd.STUP_CDP_STS_RPT))
   {
      case 1:
         _root.Cd_All_Mc.cd_rpt_mc.gotoAndStop(2);
         break;
      case 0:
      default:
         _root.Cd_All_Mc.cd_rpt_mc.gotoAndStop(1);
   }
   switch(Number(bf_sts_Cd.STUP_CDP_STS_RAND))
   {
      case 1:
         _root.Cd_All_Mc.cd_rand_mc.gotoAndStop(2);
         break;
      case 0:
      default:
         _root.Cd_All_Mc.cd_rand_mc.gotoAndStop(1);
   }
   switch(Number(bf_sts_Cd.STUP_CDP_STS_DSCICON))
   {
      case DRW_STSATR_OFF:
         _root.Cd_All_Mc.cd_album.gotoAndStop(2);
         break;
      case DRW_STSATR_CLR:
      default:
         _root.Cd_All_Mc.cd_album.gotoAndStop(1);
   }
   switch(Number(bf_sts_Cd.STUP_CDP_STS_TRKICON))
   {
      case DRW_STSATR_OFF:
         _root.Cd_All_Mc.cd_track.gotoAndStop(2);
         break;
      case DRW_STSATR_CLR:
      default:
         _root.Cd_All_Mc.cd_track.gotoAndStop(1);
   }
   switch(Number(bf_sts_Cd.STUP_CDP_STS_ARTICON))
   {
      case DRW_STSATR_OFF:
         _root.Cd_All_Mc.cd_artist.gotoAndStop(2);
         break;
      case DRW_STSATR_CLR:
      default:
         _root.Cd_All_Mc.cd_artist.gotoAndStop(1);
   }
   if(this.nCurrentDispMode == this.N_MODE_MULT)
   {
      _root.Av_Mult_Mc.split_trk_ttl.text = bf_sts_Cd.STUP_CDP_STS_TRKTTL;
      _root.Cd_All_Mc.trk_ttl_txt.text = "";
   }
   else
   {
      _root.Av_Mult_Mc.split_trk_ttl.text = "";
      _root.Cd_All_Mc.trk_ttl_txt.text = bf_sts_Cd.STUP_CDP_STS_TRKTTL;
   }
   _root.Cd_All_Mc.dsc_ttl_txt.text = bf_sts_Cd.STUP_CDP_STS_DSCTTL;
   i = 0;
   while(i < M_LST_NUM)
   {
      fc_com_SetBtn(_loc3_[i],Number(_loc7_[i]));
      _loc3_[i].list_txt.text = _loc8_[i];
      _loc3_[i].num_txt.text = _loc6_[i] + ".";
      _loc4_ = _loc6_[i].length;
      if(_loc4_ > 5)
      {
         _loc4_ = 5;
      }
      _loc3_[i].num_txt._width = _loc9_[_loc4_];
      _loc3_[i].list_txt._width = _loc11_[_loc4_];
      _loc3_[i].list_txt._x = _loc10_[_loc4_];
      if(Number(_loc7_[i]) == DRW_BTNATR_NONE)
      {
         _loc5_[i].gotoAndStop(1);
      }
      else
      {
         _loc5_[i].gotoAndStop(2);
      }
      i++;
   }
   if(Number(bf_sts_Cd.STUP_CDP_STS_LSTSIZ) == 0)
   {
      _root.Cd_All_Mc.ind_listbase_mc.gotoAndStop(2);
      _root.Cd_All_Mc.ind_listbar_mc._height = 0;
   }
   else
   {
      _root.Cd_All_Mc.ind_listbase_mc.gotoAndStop(1);
      _root.Cd_All_Mc.ind_listbar_mc._y = 95 + Number(bf_sts_Cd.STUP_CDP_STS_LSTOFS);
      _root.Cd_All_Mc.ind_listbar_mc._height = Number(bf_sts_Cd.STUP_CDP_STS_LSTSIZ);
   }
   if(Number(bf_sts_com.STUP_COM_DSPLNG) == M_SET_LNG_POL)
   {
      _root.Cd_All_Mc.btn_cd_list_mc.mullan_mc.gotoAndStop(2);
      _root.Cd_All_Mc.btn_cd_list_mc.btn_text.text = "";
   }
   else
   {
      _root.Cd_All_Mc.btn_cd_list_mc.mullan_mc.gotoAndStop(1);
      _root.Cd_All_Mc.btn_cd_list_mc.btn_text.text = bf_sts_Cd.STUP_CDP_STR_BTNSEARCH;
   }
   _root.Cd_All_Mc.btn_cd_pre_mc.btn_text.text = bf_sts_Cd.STUP_CDP_STR_BTNSETTING;
   if(_root.ons == ON)
   {
      fc_com_OnsSetStsCd();
   }
}
function fc_com_CdSetTrk()
{
   var _loc2_;
   var _loc4_;
   var _loc3_;
   var _loc5_;
   if(Number(bf_sts_Cd.STUP_CDP_STS_ATRTRK) == DRW_STSATR_CLR)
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
   _loc2_ = Number(bf_sts_Cd.STUP_CDP_STS_TRKNUM);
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
   _loc2_ = Number(bf_sts_Cd.STUP_CDP_STS_TRKCNT);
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
function fc_com_CdSetTim()
{
   var _loc2_;
   var _loc5_;
   var _loc4_;
   var _loc3_;
   if(Number(bf_sts_Cd.STUP_CDP_STS_ATRTIME) == DRW_STSATR_CLR)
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
      _root.Cd_All_Mc.ply_hour1_mc.gotoAndStop(1);
      _root.Cd_All_Mc.ply_hour2_mc.gotoAndStop(1);
      _root.Cd_All_Mc.ply_min1_mc.gotoAndStop(1);
      _root.Cd_All_Mc.ply_min2_mc.gotoAndStop(1);
      _root.Cd_All_Mc.ply_sec1_mc.gotoAndStop(1);
      _root.Cd_All_Mc.ply_sec2_mc.gotoAndStop(1);
      _root.Cd_All_Mc.plyhour.gotoAndStop(1);
      _root.Cd_All_Mc.plymin.gotoAndStop(1);
      _root.Cd_All_Mc.plysec.gotoAndStop(1);
      _root.Cd_All_Mc.all_hour1_mc.gotoAndStop(1);
      _root.Cd_All_Mc.all_hour2_mc.gotoAndStop(1);
      _root.Cd_All_Mc.all_min1_mc.gotoAndStop(1);
      _root.Cd_All_Mc.all_min2_mc.gotoAndStop(1);
      _root.Cd_All_Mc.all_sec1_mc.gotoAndStop(1);
      _root.Cd_All_Mc.all_sec2_mc.gotoAndStop(1);
      _root.Cd_All_Mc.allhour.gotoAndStop(1);
      _root.Cd_All_Mc.allmin.gotoAndStop(1);
      _root.Cd_All_Mc.allsec.gotoAndStop(1);
      _root.Cd_All_Mc.timebar.gotoAndStop(1);
      return undefined;
   }
   if(bf_sts_Cd.STUP_CDP_STS_PLYHOUR == "")
   {
      _root.Av_Mult_Mc.hourm_mc.gotoAndStop(1);
      _root.Av_Mult_Mc.hour1_mc.gotoAndStop(1);
      _root.Av_Mult_Mc.hour2_mc.gotoAndStop(1);
      _root.Av_Mult_Mc.plyhour_mc.gotoAndStop(1);
   }
   else
   {
      if(bf_sts_Cd.STUP_CDP_STS_PLYHOUR.substr(0,1) == "-")
      {
         _loc2_ = bf_sts_Cd.STUP_CDP_STS_PLYHOUR.substr(1,bf_sts_Cd.STUP_CDP_STS_PLYHOUR.length - 1);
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
         _loc2_ = Number(bf_sts_Cd.STUP_CDP_STS_PLYHOUR);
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
   if(bf_sts_Cd.STUP_CDP_STS_PLYMIN.substr(0,1) == "-")
   {
      _loc2_ = bf_sts_Cd.STUP_CDP_STS_PLYMIN.substr(1,bf_sts_Cd.STUP_CDP_STS_PLYMIN.length - 1);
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
      _loc2_ = Number(bf_sts_Cd.STUP_CDP_STS_PLYMIN);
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
   _loc2_ = Number(bf_sts_Cd.STUP_CDP_STS_PLYSEC);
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
   if(bf_sts_Cd.STUP_CDP_STS_PLYHOUR == "")
   {
      _root.Cd_All_Mc.ply_hour1_mc.gotoAndStop(1);
      _root.Cd_All_Mc.ply_hour2_mc.gotoAndStop(1);
      _root.Cd_All_Mc.plyhour.gotoAndStop(1);
   }
   else
   {
      if(bf_sts_Cd.STUP_CDP_STS_PLYHOUR.substr(0,1) == "-")
      {
         _root.Cd_All_Mc.ply_hour1_mc.gotoAndStop(1);
         _root.Cd_All_Mc.ply_hour2_mc.gotoAndStop(2);
      }
      else
      {
         _loc2_ = Number(bf_sts_Cd.STUP_CDP_STS_PLYHOUR);
         _loc4_ = _loc2_ / 10 >> 0;
         _loc3_ = _loc2_ % 10 >> 0;
         if(_loc2_ >= 10)
         {
            _root.Cd_All_Mc.ply_hour1_mc.gotoAndStop(_loc4_ + 2);
            _root.Cd_All_Mc.ply_hour2_mc.gotoAndStop(_loc3_ + 2);
         }
         else
         {
            _root.Cd_All_Mc.ply_hour1_mc.gotoAndStop(1);
            _root.Cd_All_Mc.ply_hour2_mc.gotoAndStop(_loc3_ + 2);
         }
      }
      _root.Cd_All_Mc.plyhour.gotoAndStop(2);
   }
   if(bf_sts_Cd.STUP_CDP_STS_PLYMIN.substr(0,1) == "-")
   {
      _root.Cd_All_Mc.ply_min1_mc.gotoAndStop(1);
      _root.Cd_All_Mc.ply_min2_mc.gotoAndStop(2);
   }
   else
   {
      _loc2_ = Number(bf_sts_Cd.STUP_CDP_STS_PLYMIN);
      _loc4_ = _loc2_ / 10 >> 0;
      _loc3_ = _loc2_ % 10 >> 0;
      if(_loc2_ >= 10)
      {
         _root.Cd_All_Mc.ply_min1_mc.gotoAndStop(_loc4_ + 2);
         _root.Cd_All_Mc.ply_min2_mc.gotoAndStop(_loc3_ + 2);
      }
      else
      {
         _root.Cd_All_Mc.ply_min1_mc.gotoAndStop(1);
         _root.Cd_All_Mc.ply_min2_mc.gotoAndStop(_loc3_ + 2);
      }
   }
   _root.Cd_All_Mc.plymin.gotoAndStop(2);
   if(bf_sts_Cd.STUP_CDP_STS_PLYHOUR.substr(0,1) == "-" || bf_sts_Cd.STUP_CDP_STS_PLYMIN.substr(0,1) == "-")
   {
      _root.Cd_All_Mc.ply_sec1_mc.gotoAndStop(2);
      _root.Cd_All_Mc.ply_sec2_mc.gotoAndStop(2);
   }
   else
   {
      _loc2_ = Number(bf_sts_Cd.STUP_CDP_STS_PLYSEC);
      _loc4_ = _loc2_ / 10 >> 0;
      _loc3_ = _loc2_ % 10 >> 0;
      if(_loc2_ >= 10)
      {
         _root.Cd_All_Mc.ply_sec1_mc.gotoAndStop(_loc4_ + 2);
         _root.Cd_All_Mc.ply_sec2_mc.gotoAndStop(_loc3_ + 2);
      }
      else
      {
         _root.Cd_All_Mc.ply_sec1_mc.gotoAndStop(2);
         _root.Cd_All_Mc.ply_sec2_mc.gotoAndStop(_loc3_ + 2);
      }
   }
   _root.Cd_All_Mc.plysec.gotoAndStop(2);
   if(bf_sts_Cd.STUP_CDP_STS_PLYHOUR == "")
   {
      _root.Cd_All_Mc.ply_hour1_mc._x = -500;
      _root.Cd_All_Mc.ply_hour2_mc._x = -500;
      _root.Cd_All_Mc.ply_min1_mc._x = 206;
      _root.Cd_All_Mc.ply_min2_mc._x = 215;
      _root.Cd_All_Mc.ply_sec1_mc._x = 230;
      _root.Cd_All_Mc.ply_sec2_mc._x = 239;
      _root.Cd_All_Mc.plyhour._x = -500;
      _root.Cd_All_Mc.plymin._x = 225;
      _root.Cd_All_Mc.plysec._x = 250;
   }
   else
   {
      _root.Cd_All_Mc.ply_hour1_mc._x = 207;
      _root.Cd_All_Mc.ply_hour2_mc._x = 216;
      _root.Cd_All_Mc.ply_min1_mc._x = 234;
      _root.Cd_All_Mc.ply_min2_mc._x = 243;
      _root.Cd_All_Mc.ply_sec1_mc._x = 258;
      _root.Cd_All_Mc.ply_sec2_mc._x = 267;
      _root.Cd_All_Mc.plyhour._x = 226;
      _root.Cd_All_Mc.plymin._x = 253;
      _root.Cd_All_Mc.plysec._x = 278;
   }
   if(bf_sts_Cd.STUP_CDP_STS_ALLHOUR == "")
   {
      _root.Cd_All_Mc.all_hour1_mc.gotoAndStop(1);
      _root.Cd_All_Mc.all_hour2_mc.gotoAndStop(1);
      _root.Cd_All_Mc.allhour.gotoAndStop(1);
   }
   else
   {
      _loc2_ = Number(bf_sts_Cd.STUP_CDP_STS_ALLHOUR);
      _loc4_ = _loc2_ / 10 >> 0;
      _loc3_ = _loc2_ % 10 >> 0;
      if(_loc2_ >= 10)
      {
         _root.Cd_All_Mc.all_hour1_mc.gotoAndStop(_loc4_ + 2);
         _root.Cd_All_Mc.all_hour2_mc.gotoAndStop(_loc3_ + 2);
      }
      else
      {
         _root.Cd_All_Mc.all_hour1_mc.gotoAndStop(1);
         _root.Cd_All_Mc.all_hour2_mc.gotoAndStop(_loc3_ + 2);
      }
      _root.Cd_All_Mc.allhour.gotoAndStop(2);
   }
   _loc2_ = Number(bf_sts_Cd.STUP_CDP_STS_ALLMIN);
   _loc4_ = _loc2_ / 10 >> 0;
   _loc3_ = _loc2_ % 10 >> 0;
   if(_loc2_ >= 10)
   {
      _root.Cd_All_Mc.all_min1_mc.gotoAndStop(_loc4_ + 2);
      _root.Cd_All_Mc.all_min2_mc.gotoAndStop(_loc3_ + 2);
   }
   else
   {
      _root.Cd_All_Mc.all_min1_mc.gotoAndStop(1);
      _root.Cd_All_Mc.all_min2_mc.gotoAndStop(_loc3_ + 2);
   }
   _root.Cd_All_Mc.allmin.gotoAndStop(2);
   _loc2_ = Number(bf_sts_Cd.STUP_CDP_STS_ALLSEC);
   _loc4_ = _loc2_ / 10 >> 0;
   _loc3_ = _loc2_ % 10 >> 0;
   if(_loc2_ >= 10)
   {
      _root.Cd_All_Mc.all_sec1_mc.gotoAndStop(_loc4_ + 2);
      _root.Cd_All_Mc.all_sec2_mc.gotoAndStop(_loc3_ + 2);
   }
   else
   {
      _root.Cd_All_Mc.all_sec1_mc.gotoAndStop(2);
      _root.Cd_All_Mc.all_sec2_mc.gotoAndStop(_loc3_ + 2);
   }
   _root.Cd_All_Mc.allsec.gotoAndStop(2);
   if(bf_sts_Cd.STUP_CDP_STS_PLYMIN.substr(0,1) == "-" || bf_sts_Cd.STUP_CDP_STS_PLYHOUR.substr(0,1) == "-")
   {
      _root.Cd_All_Mc.timebar.gotoAndStop(1);
   }
   else
   {
      ply_tim = Number(bf_sts_Cd.STUP_CDP_STS_PLYMIN) * 60 + Number(bf_sts_Cd.STUP_CDP_STS_PLYSEC);
      if(bf_sts_Cd.STUP_CDP_STS_PLYHOUR != "")
      {
         ply_tim += Number(bf_sts_Cd.STUP_CDP_STS_PLYHOUR) * 3600;
      }
      all_tim = Number(bf_sts_Cd.STUP_CDP_STS_ALLMIN) * 60 + Number(bf_sts_Cd.STUP_CDP_STS_ALLSEC);
      if(bf_sts_Cd.STUP_CDP_STS_ALLHOUR != "")
      {
         all_tim += Number(bf_sts_Cd.STUP_CDP_STS_ALLHOUR) * 3600;
      }
      if(ply_tim == 0)
      {
         _root.Cd_All_Mc.timebar.gotoAndStop(1);
      }
      else
      {
         _root.Cd_All_Mc.timebar.gotoAndStop(2);
         per = ply_tim / all_tim;
         if(per < 0)
         {
            _root.Cd_All_Mc.timebar.gotoAndStop(1);
         }
         else if(per > 1)
         {
            _root.Cd_All_Mc.timebar.gotoAndStop(2);
            _root.Cd_All_Mc.timebar._width = 262;
         }
         else
         {
            _root.Cd_All_Mc.timebar.gotoAndStop(2);
            _root.Cd_All_Mc.timebar._width = per * 262;
         }
      }
   }
}
function fc_com_CdBtnColUpd()
{
   _root.cd_btn_src1 = fc_com_SkinClrScrBtnUpd(_root.cd_btn_src1,_root.Cd_All_Mc.SkinChg_Cd_Album_Txt_mc,Number(bf_sts_Cd.STUP_CDP_BTN_DSCSCR));
   _root.cd_btn_src2 = fc_com_SkinClrScrBtnUpd(_root.cd_btn_src2,_root.Cd_All_Mc.SkinChg_Cd_Track_Txt_mc,Number(bf_sts_Cd.STUP_CDP_BTN_TRKSCR));
   _root.cd_btn_src3 = fc_com_SkinClrScrBtnUpd(_root.cd_btn_src3,_root.Cd_All_Mc.SkinChg_Cd_Artist_Txt_mc,Number(bf_sts_Cd.STUP_CDP_BTN_ARTSCR));
}
var cd_album_scrstr;
var cd_track_scrstr;
var cd_artist_scrstr;
if(this.nCurrentDispMode == this.N_MODE_NV)
{
   this.Av_Mult_Mc._x = this.N_MULTX_NV;
   this.Cd_All_Mc._x = this.N_FULLX_NV;
}
else if(this.nCurrentDispMode == this.N_MODE_MULT)
{
   this.Av_Mult_Mc._x = this.N_MULTX_MULT;
   this.Cd_All_Mc._x = this.N_FULLX_MULT;
   _root.Av_Mult_Mc.Pat_AvDisp_132x50_Mc._x = 58;
   _root.Av_Mult_Mc.Pat_AvDisp2_132x50_Mc._x = -1000;
}
else
{
   this.Av_Mult_Mc._x = this.N_MULTX_AV;
   this.Cd_All_Mc._x = this.N_FULLX_AV;
   _root.Av_Mult_Mc.Pat_AvDisp_132x50_Mc._x = -1000;
   _root.Av_Mult_Mc.Pat_AvDisp2_132x50_Mc._x = 58;
}
_root.Av_Mult_Mc.time_mc._y = N_TIME_POS_Y;
