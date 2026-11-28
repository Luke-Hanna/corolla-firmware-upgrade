function fc_com_FmSetPstHdlr()
{
   _root.Av_Mult_Mc.btn_fm_tuneDn_mc.onPress = fc_btn_FmTneDnPressHdlr;
   _root.Av_Mult_Mc.btn_fm_tuneDn_mc.onRelease = fc_btn_FmTneDnReleaseHdlr;
   _root.Av_Mult_Mc.btn_fm_tuneDn_mc.onReleaseOutside = fc_btn_FmTneDnReleaseHdlr;
   _root.Av_Mult_Mc.btn_fm_tuneUp_mc.onPress = fc_btn_FmTneUpPressHdlr;
   _root.Av_Mult_Mc.btn_fm_tuneUp_mc.onRelease = fc_btn_FmTneUpReleaseHdlr;
   _root.Av_Mult_Mc.btn_fm_tuneUp_mc.onReleaseOutside = fc_btn_FmTneUpReleaseHdlr;
   _root.Av_Mult_Mc.btn_fm_PchDn_mc.onPress = fc_btn_FmPchDnPressHdlr;
   _root.Av_Mult_Mc.btn_fm_PchDn_mc.onRelease = fc_btn_FmPchDnReleaseHdlr;
   _root.Av_Mult_Mc.btn_fm_PchDn_mc.onReleaseOutside = fc_btn_FmPchDnReleaseHdlr;
   _root.Av_Mult_Mc.btn_fm_PchUp_mc.onPress = fc_btn_FmPchUpPressHdlr;
   _root.Av_Mult_Mc.btn_fm_PchUp_mc.onRelease = fc_btn_FmPchUpReleaseHdlr;
   _root.Av_Mult_Mc.btn_fm_PchUp_mc.onReleaseOutside = fc_btn_FmPchUpReleaseHdlr;
   _root.Fm_All_Mc.btn_list0_mc.onPress = fc_btn_FmPch1PressHdlr;
   _root.Fm_All_Mc.btn_list0_mc.onRelease = fc_btn_FmPch1ReleaseHdlr;
   _root.Fm_All_Mc.btn_list0_mc.onReleaseOutside = fc_btn_FmPch1ReleaseHdlr;
   _root.Fm_All_Mc.btn_list1_mc.onPress = fc_btn_FmPch2PressHdlr;
   _root.Fm_All_Mc.btn_list1_mc.onRelease = fc_btn_FmPch2ReleaseHdlr;
   _root.Fm_All_Mc.btn_list1_mc.onReleaseOutside = fc_btn_FmPch2ReleaseHdlr;
   _root.Fm_All_Mc.btn_list2_mc.onPress = fc_btn_FmPch3PressHdlr;
   _root.Fm_All_Mc.btn_list2_mc.onRelease = fc_btn_FmPch3ReleaseHdlr;
   _root.Fm_All_Mc.btn_list2_mc.onReleaseOutside = fc_btn_FmPch3ReleaseHdlr;
   _root.Fm_All_Mc.btn_list3_mc.onPress = fc_btn_FmPch4PressHdlr;
   _root.Fm_All_Mc.btn_list3_mc.onRelease = fc_btn_FmPch4ReleaseHdlr;
   _root.Fm_All_Mc.btn_list3_mc.onReleaseOutside = fc_btn_FmPch4ReleaseHdlr;
   _root.Fm_All_Mc.btn_list4_mc.onPress = fc_btn_FmPch5PressHdlr;
   _root.Fm_All_Mc.btn_list4_mc.onRelease = fc_btn_FmPch5ReleaseHdlr;
   _root.Fm_All_Mc.btn_list4_mc.onReleaseOutside = fc_btn_FmPch5ReleaseHdlr;
   _root.Fm_All_Mc.btn_list5_mc.onPress = fc_btn_FmPch6PressHdlr;
   _root.Fm_All_Mc.btn_list5_mc.onRelease = fc_btn_FmPch6ReleaseHdlr;
   _root.Fm_All_Mc.btn_list5_mc.onReleaseOutside = fc_btn_FmPch6ReleaseHdlr;
   _root.Av_Mult_Mc.btn_tag_mc.onPress = fc_btn_FmTagPressHdlr;
   _root.Av_Mult_Mc.btn_tag_mc.onRelease = fc_btn_FmTagReleaseHdlr;
   _root.Av_Mult_Mc.btn_tag_mc.onReleaseOutside = fc_btn_FmTagReleaseHdlr;
   _root.Av_Mult_Mc.btn_subch_mc.onPress = fc_btn_FmSubPressHdlr;
   _root.Av_Mult_Mc.btn_subch_mc.onRelease = fc_btn_FmSubReleaseHdlr;
   _root.Av_Mult_Mc.btn_subch_mc.onReleaseOutside = fc_btn_FmSubReleaseHdlr;
   _root.Fm_All_Mc.btn_title_mc.onPress = fc_btn_FmTtlPressHdlr;
   _root.Fm_All_Mc.btn_title_mc.onRelease = fc_btn_FmTtlReleaseHdlr;
   _root.Fm_All_Mc.btn_title_mc.onReleaseOutside = fc_btn_FmTtlReleaseHdlr;
   _root.Fm_All_Mc.btn_HDRadio_mc.onPress = fc_btn_FmHdrPressHdlr;
   _root.Fm_All_Mc.btn_HDRadio_mc.onRelease = fc_btn_FmHdrReleaseHdlr;
   _root.Fm_All_Mc.btn_HDRadio_mc.onReleaseOutside = fc_btn_FmHdrReleaseHdlr;
   _root.Fm_All_Mc.btn_setting_mc.onPress = fc_btn_FmSetPressHdlr;
   _root.Fm_All_Mc.btn_setting_mc.onRelease = fc_btn_FmSetReleaseHdlr;
   _root.Fm_All_Mc.btn_setting_mc.onReleaseOutside = fc_btn_FmSetReleaseHdlr;
   _root.Av_Mult_Mc.lu_mc.onPress = fc_btn_FmLUPressHdlr;
   _root.Fm_All_Mc.ru_mc.onPress = fc_btn_FmRUPressHdlr;
}
function fc_com_FmDelPstHdlr()
{
   _root.tsw_inp = null;
   delete _root.Av_Mult_Mc.btn_fm_tuneDn_mc.onPress;
   delete _root.Av_Mult_Mc.btn_fm_tuneDn_mc.onRelease;
   delete _root.Av_Mult_Mc.btn_fm_tuneDn_mc.onReleaseOutside;
   delete _root.Av_Mult_Mc.btn_fm_tuneUp_mc.onPress;
   delete _root.Av_Mult_Mc.btn_fm_tuneUp_mc.onRelease;
   delete _root.Av_Mult_Mc.btn_fm_tuneUp_mc.onReleaseOutside;
   delete _root.Av_Mult_Mc.btn_fm_PchDn_mc.onPress;
   delete _root.Av_Mult_Mc.btn_fm_PchDn_mc.onRelease;
   delete _root.Av_Mult_Mc.btn_fm_PchDn_mc.onReleaseOutside;
   delete _root.Av_Mult_Mc.btn_fm_PchUp_mc.onPress;
   delete _root.Av_Mult_Mc.btn_fm_PchUp_mc.onRelease;
   delete _root.Av_Mult_Mc.btn_fm_PchUp_mc.onReleaseOutside;
   delete _root.Fm_All_Mc.btn_list0_mc.onPress;
   delete _root.Fm_All_Mc.btn_list0_mc.onRelease;
   delete _root.Fm_All_Mc.btn_list0_mc.onReleaseOutside;
   delete _root.Fm_All_Mc.btn_list1_mc.onPress;
   delete _root.Fm_All_Mc.btn_list1_mc.onRelease;
   delete _root.Fm_All_Mc.btn_list1_mc.onReleaseOutside;
   delete _root.Fm_All_Mc.btn_list2_mc.onPress;
   delete _root.Fm_All_Mc.btn_list2_mc.onRelease;
   delete _root.Fm_All_Mc.btn_list2_mc.onReleaseOutside;
   delete _root.Fm_All_Mc.btn_list3_mc.onPress;
   delete _root.Fm_All_Mc.btn_list3_mc.onRelease;
   delete _root.Fm_All_Mc.btn_list3_mc.onReleaseOutside;
   delete _root.Fm_All_Mc.btn_list4_mc.onPress;
   delete _root.Fm_All_Mc.btn_list4_mc.onRelease;
   delete _root.Fm_All_Mc.btn_list4_mc.onReleaseOutside;
   delete _root.Fm_All_Mc.btn_list5_mc.onPress;
   delete _root.Fm_All_Mc.btn_list5_mc.onRelease;
   delete _root.Fm_All_Mc.btn_list5_mc.onReleaseOutside;
   delete _root.Av_Mult_Mc.btn_tag_mc.onPress;
   delete _root.Av_Mult_Mc.btn_tag_mc.onRelease;
   delete _root.Av_Mult_Mc.btn_tag_mc.onReleaseOutside;
   delete _root.Av_Mult_Mc.btn_subch_mc.onPress;
   delete _root.Av_Mult_Mc.btn_subch_mc.onRelease;
   delete _root.Av_Mult_Mc.btn_subch_mc.onReleaseOutside;
   delete _root.Fm_All_Mc.btn_title_mc.onPress;
   delete _root.Fm_All_Mc.btn_title_mc.onRelease;
   delete _root.Fm_All_Mc.btn_title_mc.onReleaseOutside;
   delete _root.Fm_All_Mc.btn_HDRadio_mc.onPress;
   delete _root.Fm_All_Mc.btn_HDRadio_mc.onRelease;
   delete _root.Fm_All_Mc.btn_HDRadio_mc.onReleaseOutside;
   delete _root.Fm_All_Mc.btn_setting_mc.onPress;
   delete _root.Fm_All_Mc.btn_setting_mc.onRelease;
   delete _root.Fm_All_Mc.btn_setting_mc.onReleaseOutside;
   delete _root.Av_Mult_Mc.lu_mc.onPress;
   delete _root.Fm_All_Mc.ru_mc.onPress;
}
function fc_com_FmSetTtlHdlr()
{
   _root.Av_Mult_Mc.btn_fm_tuneDn_mc.onPress = fc_btn_FmTneDnPressHdlr;
   _root.Av_Mult_Mc.btn_fm_tuneDn_mc.onRelease = fc_btn_FmTneDnReleaseHdlr;
   _root.Av_Mult_Mc.btn_fm_tuneDn_mc.onReleaseOutside = fc_btn_FmTneDnReleaseHdlr;
   _root.Av_Mult_Mc.btn_fm_tuneUp_mc.onPress = fc_btn_FmTneUpPressHdlr;
   _root.Av_Mult_Mc.btn_fm_tuneUp_mc.onRelease = fc_btn_FmTneUpReleaseHdlr;
   _root.Av_Mult_Mc.btn_fm_tuneUp_mc.onReleaseOutside = fc_btn_FmTneUpReleaseHdlr;
   _root.Av_Mult_Mc.btn_fm_PchDn_mc.onPress = fc_btn_FmPchDnPressHdlr;
   _root.Av_Mult_Mc.btn_fm_PchDn_mc.onRelease = fc_btn_FmPchDnReleaseHdlr;
   _root.Av_Mult_Mc.btn_fm_PchDn_mc.onReleaseOutside = fc_btn_FmPchDnReleaseHdlr;
   _root.Av_Mult_Mc.btn_fm_PchUp_mc.onPress = fc_btn_FmPchUpPressHdlr;
   _root.Av_Mult_Mc.btn_fm_PchUp_mc.onRelease = fc_btn_FmPchUpReleaseHdlr;
   _root.Av_Mult_Mc.btn_fm_PchUp_mc.onReleaseOutside = fc_btn_FmPchUpReleaseHdlr;
   _root.Av_Mult_Mc.btn_tag_mc.onPress = fc_btn_FmTagPressHdlr;
   _root.Av_Mult_Mc.btn_tag_mc.onRelease = fc_btn_FmTagReleaseHdlr;
   _root.Av_Mult_Mc.btn_tag_mc.onReleaseOutside = fc_btn_FmTagReleaseHdlr;
   _root.Av_Mult_Mc.btn_subch_mc.onPress = fc_btn_FmSubPressHdlr;
   _root.Av_Mult_Mc.btn_subch_mc.onRelease = fc_btn_FmSubReleaseHdlr;
   _root.Av_Mult_Mc.btn_subch_mc.onReleaseOutside = fc_btn_FmSubReleaseHdlr;
   _root.Fm_All_Mc.btn_preset_mc.onPress = fc_btn_FmPstPressHdlr;
   _root.Fm_All_Mc.btn_preset_mc.onRelease = fc_btn_FmPstReleaseHdlr;
   _root.Fm_All_Mc.btn_preset_mc.onReleaseOutside = fc_btn_FmPstReleaseHdlr;
   _root.Fm_All_Mc.btn_HDRadio_mc.onPress = fc_btn_FmHdrPressHdlr;
   _root.Fm_All_Mc.btn_HDRadio_mc.onRelease = fc_btn_FmHdrReleaseHdlr;
   _root.Fm_All_Mc.btn_HDRadio_mc.onReleaseOutside = fc_btn_FmHdrReleaseHdlr;
   _root.Fm_All_Mc.btn_setting_mc.onPress = fc_btn_FmSetPressHdlr;
   _root.Fm_All_Mc.btn_setting_mc.onRelease = fc_btn_FmSetReleaseHdlr;
   _root.Fm_All_Mc.btn_setting_mc.onReleaseOutside = fc_btn_FmSetReleaseHdlr;
   _root.Fm_All_Mc.Fm_Album_Txt_mc.onPress = fc_btn_FmAbmScrPressHdlr;
   _root.Fm_All_Mc.Fm_Album_Txt_mc.onRelease = fc_btn_FmAbmScrReleaseHdlr;
   _root.Fm_All_Mc.Fm_Album_Txt_mc.onReleaseOutside = fc_btn_FmAbmScrReleaseHdlr;
   _root.Fm_All_Mc.Fm_Title_Txt_mc.onPress = fc_btn_FmTtlScrPressHdlr;
   _root.Fm_All_Mc.Fm_Title_Txt_mc.onRelease = fc_btn_FmTtlScrReleaseHdlr;
   _root.Fm_All_Mc.Fm_Title_Txt_mc.onReleaseOutside = fc_btn_FmTtlScrReleaseHdlr;
   _root.Fm_All_Mc.Fm_Artist_Txt_mc.onPress = fc_btn_FmArtScrPressHdlr;
   _root.Fm_All_Mc.Fm_Artist_Txt_mc.onRelease = fc_btn_FmArtScrReleaseHdlr;
   _root.Fm_All_Mc.Fm_Artist_Txt_mc.onReleaseOutside = fc_btn_FmArtScrReleaseHdlr;
   _root.Fm_All_Mc.Fm_Genre_Txt_mc.onPress = fc_btn_FmGnrScrPressHdlr;
   _root.Fm_All_Mc.Fm_Genre_Txt_mc.onRelease = fc_btn_FmGnrScrReleaseHdlr;
   _root.Fm_All_Mc.Fm_Genre_Txt_mc.onReleaseOutside = fc_btn_FmGnrScrReleaseHdlr;
}
function fc_com_FmDelTtlHdlr()
{
   _root.tsw_inp = null;
   delete _root.Av_Mult_Mc.btn_fm_tuneDn_mc.onPress;
   delete _root.Av_Mult_Mc.btn_fm_tuneDn_mc.onRelease;
   delete _root.Av_Mult_Mc.btn_fm_tuneDn_mc.onReleaseOutside;
   delete _root.Av_Mult_Mc.btn_fm_tuneUp_mc.onPress;
   delete _root.Av_Mult_Mc.btn_fm_tuneUp_mc.onRelease;
   delete _root.Av_Mult_Mc.btn_fm_tuneUp_mc.onReleaseOutside;
   delete _root.Av_Mult_Mc.btn_fm_PchDn_mc.onPress;
   delete _root.Av_Mult_Mc.btn_fm_PchDn_mc.onRelease;
   delete _root.Av_Mult_Mc.btn_fm_PchDn_mc.onReleaseOutside;
   delete _root.Av_Mult_Mc.btn_fm_PchUp_mc.onPress;
   delete _root.Av_Mult_Mc.btn_fm_PchUp_mc.onRelease;
   delete _root.Av_Mult_Mc.btn_fm_PchUp_mc.onReleaseOutside;
   delete _root.Av_Mult_Mc.btn_tag_mc.onPress;
   delete _root.Av_Mult_Mc.btn_tag_mc.onRelease;
   delete _root.Av_Mult_Mc.btn_tag_mc.onReleaseOutside;
   delete _root.Av_Mult_Mc.btn_subch_mc.onPress;
   delete _root.Av_Mult_Mc.btn_subch_mc.onRelease;
   delete _root.Av_Mult_Mc.btn_subch_mc.onReleaseOutside;
   delete _root.Fm_All_Mc.btn_preset_mc.onPress;
   delete _root.Fm_All_Mc.btn_preset_mc.onRelease;
   delete _root.Fm_All_Mc.btn_preset_mc.onReleaseOutside;
   delete _root.Fm_All_Mc.btn_HDRadio_mc.onPress;
   delete _root.Fm_All_Mc.btn_HDRadio_mc.onRelease;
   delete _root.Fm_All_Mc.btn_HDRadio_mc.onReleaseOutside;
   delete _root.Fm_All_Mc.btn_setting_mc.onPress;
   delete _root.Fm_All_Mc.btn_setting_mc.onRelease;
   delete _root.Fm_All_Mc.btn_setting_mc.onReleaseOutside;
   delete _root.Fm_All_Mc.Fm_Album_Txt_mc.onPress;
   delete _root.Fm_All_Mc.Fm_Album_Txt_mc.onRelease;
   delete _root.Fm_All_Mc.Fm_Album_Txt_mc.onReleaseOutside;
   delete _root.Fm_All_Mc.Fm_Title_Txt_mc.onPress;
   delete _root.Fm_All_Mc.Fm_Title_Txt_mc.onRelease;
   delete _root.Fm_All_Mc.Fm_Title_Txt_mc.onReleaseOutside;
   delete _root.Fm_All_Mc.Fm_Artist_Txt_mc.onPress;
   delete _root.Fm_All_Mc.Fm_Artist_Txt_mc.onRelease;
   delete _root.Fm_All_Mc.Fm_Artist_Txt_mc.onReleaseOutside;
   delete _root.Fm_All_Mc.Fm_Genre_Txt_mc.onPress;
   delete _root.Fm_All_Mc.Fm_Genre_Txt_mc.onRelease;
   delete _root.Fm_All_Mc.Fm_Genre_Txt_mc.onReleaseOutside;
}
function fc_com_FmUpdSts()
{
   fc_com_SetBtn(_root.Av_Mult_Mc.btn_fm_tuneDn_mc,Number(bf_sts_Fm.STUP_FM_BTN_TUNEDW));
   fc_com_SetBtn(_root.Av_Mult_Mc.btn_fm_tuneUp_mc,Number(bf_sts_Fm.STUP_FM_BTN_TUNEUP));
   fc_com_SetBtn(_root.Av_Mult_Mc.btn_fm_PchDn_mc,Number(bf_sts_Fm.STUP_FM_BTN_PCHDW));
   fc_com_SetBtn(_root.Av_Mult_Mc.btn_fm_PchUp_mc,Number(bf_sts_Fm.STUP_FM_BTN_PCHUP));
   fc_com_SetBtn(_root.Fm_All_Mc.btn_list0_mc,Number(bf_sts_Fm.STUP_FM_BTN_PCH1));
   fc_com_SetBtn(_root.Fm_All_Mc.btn_list1_mc,Number(bf_sts_Fm.STUP_FM_BTN_PCH2));
   fc_com_SetBtn(_root.Fm_All_Mc.btn_list2_mc,Number(bf_sts_Fm.STUP_FM_BTN_PCH3));
   fc_com_SetBtn(_root.Fm_All_Mc.btn_list3_mc,Number(bf_sts_Fm.STUP_FM_BTN_PCH4));
   fc_com_SetBtn(_root.Fm_All_Mc.btn_list4_mc,Number(bf_sts_Fm.STUP_FM_BTN_PCH5));
   fc_com_SetBtn(_root.Fm_All_Mc.btn_list5_mc,Number(bf_sts_Fm.STUP_FM_BTN_PCH6));
   fc_com_SetBtn(_root.Av_Mult_Mc.btn_tag_mc,Number(bf_sts_Fm.STUP_FM_BTN_TAG));
   fc_com_SetBtn(_root.Av_Mult_Mc.btn_subch_mc,Number(bf_sts_Fm.STUP_FM_BTN_SUBCH));
   fc_com_SetBtn(_root.Fm_All_Mc.btn_title_mc,Number(bf_sts_Fm.STUP_FM_BTN_TTL));
   fc_com_SetBtn(_root.Fm_All_Mc.btn_preset_mc,Number(bf_sts_Fm.STUP_FM_BTN_PRESET));
   fc_com_SetBtn(_root.Fm_All_Mc.btn_HDRadio_mc,Number(bf_sts_Fm.STUP_FM_BTN_HDRDO));
   fc_com_SetBtn(_root.Fm_All_Mc.btn_setting_mc,Number(bf_sts_Fm.STUP_FM_BTN_SETTING));
   fc_com_SetScrBtn(_root.Fm_All_Mc.Fm_Album_Txt_mc,Number(bf_sts_Fm.STUP_FM_BTN_ALBUMSCR));
   fc_com_SetScrBtn(_root.Fm_All_Mc.Fm_Title_Txt_mc,Number(bf_sts_Fm.STUP_FM_BTN_TITLESCR));
   fc_com_SetScrBtn(_root.Fm_All_Mc.Fm_Artist_Txt_mc,Number(bf_sts_Fm.STUP_FM_BTN_ARTISTSCR));
   fc_com_SetScrBtn(_root.Fm_All_Mc.Fm_Genre_Txt_mc,Number(bf_sts_Fm.STUP_FM_BTN_GENRESCR));
   fc_com_FmBtnColUpd();
   _root.Av_Mult_Mc.img_mc.gotoAndStop(IMG_FRAME_FM);
   fc_com_FmSetFrq(bf_sts_Fm.STUP_FM_STS_CRNFRQ);
   switch(Number(bf_sts_Fm.STUP_FM_STS_PCHNUM))
   {
      case 1:
         _root.Fm_All_Mc.Pch_num.gotoAndStop("PCH1");
         break;
      case 2:
         _root.Fm_All_Mc.Pch_num.gotoAndStop("PCH2");
         break;
      case 3:
         _root.Fm_All_Mc.Pch_num.gotoAndStop("PCH3");
         break;
      case 4:
         _root.Fm_All_Mc.Pch_num.gotoAndStop("PCH4");
         break;
      case 5:
         _root.Fm_All_Mc.Pch_num.gotoAndStop("PCH5");
         break;
      case 6:
         _root.Fm_All_Mc.Pch_num.gotoAndStop("PCH6");
         break;
      default:
         _root.Fm_All_Mc.Pch_num.gotoAndStop("NONE");
   }
   switch(Number(bf_sts_com.STUP_COM_DSPLNG))
   {
      case M_SET_LNG_ENG_NA:
         _root.Fm_All_Mc.Pch_num.mlng_mc.gotoAndStop("ENG_NA");
         break;
      case M_SET_LNG_FRN_NA:
         _root.Fm_All_Mc.Pch_num.mlng_mc.gotoAndStop("FRN_NA");
         break;
      case M_SET_LNG_ESP_NA:
         _root.Fm_All_Mc.Pch_num.mlng_mc.gotoAndStop("ESP_NA");
         break;
      case M_SET_LNG_CZE:
         _root.Fm_All_Mc.Pch_num.mlng_mc.gotoAndStop("CZE");
         break;
      case M_SET_LNG_DAN:
         _root.Fm_All_Mc.Pch_num.mlng_mc.gotoAndStop("DAN");
         break;
      case M_SET_LNG_GER:
         _root.Fm_All_Mc.Pch_num.mlng_mc.gotoAndStop("GER");
         break;
      case M_SET_LNG_GRE:
         _root.Fm_All_Mc.Pch_num.mlng_mc.gotoAndStop("GRE");
         break;
      case M_SET_LNG_ENG_EU:
         _root.Fm_All_Mc.Pch_num.mlng_mc.gotoAndStop("ENG_EU");
         break;
      case M_SET_LNG_ESP_EU:
         _root.Fm_All_Mc.Pch_num.mlng_mc.gotoAndStop("ESP_EU");
         break;
      case M_SET_LNG_FRN_EU:
         _root.Fm_All_Mc.Pch_num.mlng_mc.gotoAndStop("FRN_EU");
         break;
      case M_SET_LNG_ITA:
         _root.Fm_All_Mc.Pch_num.mlng_mc.gotoAndStop("ITA");
         break;
      case M_SET_LNG_ROM:
         _root.Fm_All_Mc.Pch_num.mlng_mc.gotoAndStop("ROM");
         break;
      case M_SET_LNG_HUN:
         _root.Fm_All_Mc.Pch_num.mlng_mc.gotoAndStop("HUN");
         break;
      case M_SET_LNG_DUT:
         _root.Fm_All_Mc.Pch_num.mlng_mc.gotoAndStop("DUT");
         break;
      case M_SET_LNG_NOR:
         _root.Fm_All_Mc.Pch_num.mlng_mc.gotoAndStop("NOR");
         break;
      case M_SET_LNG_POL:
         _root.Fm_All_Mc.Pch_num.mlng_mc.gotoAndStop("POL");
         break;
      case M_SET_LNG_POR:
         _root.Fm_All_Mc.Pch_num.mlng_mc.gotoAndStop("POR");
         break;
      case M_SET_LNG_RUS:
         _root.Fm_All_Mc.Pch_num.mlng_mc.gotoAndStop("RUS");
         break;
      case M_SET_LNG_SLO:
         _root.Fm_All_Mc.Pch_num.mlng_mc.gotoAndStop("SLO");
         break;
      case M_SET_LNG_FIN:
         _root.Fm_All_Mc.Pch_num.mlng_mc.gotoAndStop("FIN");
         break;
      case M_SET_LNG_SWE:
         _root.Fm_All_Mc.Pch_num.mlng_mc.gotoAndStop("SWE");
         break;
      case M_SET_LNG_TUR:
         _root.Fm_All_Mc.Pch_num.mlng_mc.gotoAndStop("TUR");
         break;
      case M_SET_LNG_UKR:
         _root.Fm_All_Mc.Pch_num.mlng_mc.gotoAndStop("UKR");
         break;
      case M_SET_LNG_ENG_AU:
         _root.Fm_All_Mc.Pch_num.mlng_mc.gotoAndStop("AU");
         break;
      default:
         _root.Fm_All_Mc.Pch_num.mlng_mc.gotoAndStop("NONE");
   }
   if(this.nCurrentDispMode == this.N_MODE_MULT)
   {
      _root.Av_Mult_Mc.split_fm_broadcastname.text = bf_sts_Fm.STUP_FM_STS_CRNPSN;
      _root.Fm_All_Mc.broadcast_name.text = "";
   }
   else
   {
      _root.Av_Mult_Mc.split_fm_broadcastname.text = "";
      _root.Fm_All_Mc.broadcast_name.text = bf_sts_Fm.STUP_FM_STS_CRNPSN;
   }
   _root.Fm_All_Mc.btn_list0_mc.num_txt.text = bf_sts_Fm.STUP_FM_STS_LST1NUM + ".";
   _root.Fm_All_Mc.btn_list0_mc.list_txt.text = bf_sts_Fm.STUP_FM_STS_LST1TXT;
   var _loc0_;
   if((_loc0_ = Number(bf_sts_Fm.STUP_FM_STS_LST1HDR)) !== 1)
   {
      _root.Fm_All_Mc.ind_hd0_mc.gotoAndStop(1);
      _root.Fm_All_Mc.ch0_txt.text = "";
   }
   else
   {
      _root.Fm_All_Mc.ind_hd0_mc.gotoAndStop(3);
      _root.Fm_All_Mc.ch0_txt.text = bf_sts_Fm.STUP_FM_STS_RCVMCCH;
   }
   _root.Fm_All_Mc.btn_list1_mc.num_txt.text = bf_sts_Fm.STUP_FM_STS_LST2NUM + ".";
   _root.Fm_All_Mc.btn_list1_mc.list_txt.text = bf_sts_Fm.STUP_FM_STS_LST2TXT;
   if((_loc0_ = Number(bf_sts_Fm.STUP_FM_STS_LST2HDR)) !== 1)
   {
      _root.Fm_All_Mc.ind_hd1_mc.gotoAndStop(1);
      _root.Fm_All_Mc.ch1_txt.text = "";
   }
   else
   {
      _root.Fm_All_Mc.ind_hd1_mc.gotoAndStop(3);
      _root.Fm_All_Mc.ch1_txt.text = bf_sts_Fm.STUP_FM_STS_RCVMCCH;
   }
   _root.Fm_All_Mc.btn_list2_mc.num_txt.text = bf_sts_Fm.STUP_FM_STS_LST3NUM + ".";
   _root.Fm_All_Mc.btn_list2_mc.list_txt.text = bf_sts_Fm.STUP_FM_STS_LST3TXT;
   if((_loc0_ = Number(bf_sts_Fm.STUP_FM_STS_LST3HDR)) !== 1)
   {
      _root.Fm_All_Mc.ind_hd2_mc.gotoAndStop(1);
      _root.Fm_All_Mc.ch2_txt.text = "";
   }
   else
   {
      _root.Fm_All_Mc.ind_hd2_mc.gotoAndStop(3);
      _root.Fm_All_Mc.ch2_txt.text = bf_sts_Fm.STUP_FM_STS_RCVMCCH;
   }
   _root.Fm_All_Mc.btn_list3_mc.num_txt.text = bf_sts_Fm.STUP_FM_STS_LST4NUM + ".";
   _root.Fm_All_Mc.btn_list3_mc.list_txt.text = bf_sts_Fm.STUP_FM_STS_LST4TXT;
   if((_loc0_ = Number(bf_sts_Fm.STUP_FM_STS_LST4HDR)) !== 1)
   {
      _root.Fm_All_Mc.ind_hd3_mc.gotoAndStop(1);
      _root.Fm_All_Mc.ch3_txt.text = "";
   }
   else
   {
      _root.Fm_All_Mc.ind_hd3_mc.gotoAndStop(3);
      _root.Fm_All_Mc.ch3_txt.text = bf_sts_Fm.STUP_FM_STS_RCVMCCH;
   }
   _root.Fm_All_Mc.btn_list4_mc.num_txt.text = bf_sts_Fm.STUP_FM_STS_LST5NUM + ".";
   _root.Fm_All_Mc.btn_list4_mc.list_txt.text = bf_sts_Fm.STUP_FM_STS_LST5TXT;
   if((_loc0_ = Number(bf_sts_Fm.STUP_FM_STS_LST5HDR)) !== 1)
   {
      _root.Fm_All_Mc.ind_hd4_mc.gotoAndStop(1);
      _root.Fm_All_Mc.ch4_txt.text = "";
   }
   else
   {
      _root.Fm_All_Mc.ind_hd4_mc.gotoAndStop(3);
      _root.Fm_All_Mc.ch4_txt.text = bf_sts_Fm.STUP_FM_STS_RCVMCCH;
   }
   _root.Fm_All_Mc.btn_list5_mc.num_txt.text = bf_sts_Fm.STUP_FM_STS_LST6NUM + ".";
   _root.Fm_All_Mc.btn_list5_mc.list_txt.text = bf_sts_Fm.STUP_FM_STS_LST6TXT;
   if((_loc0_ = Number(bf_sts_Fm.STUP_FM_STS_LST6HDR)) !== 1)
   {
      _root.Fm_All_Mc.ind_hd5_mc.gotoAndStop(1);
      _root.Fm_All_Mc.ch5_txt.text = "";
   }
   else
   {
      _root.Fm_All_Mc.ind_hd5_mc.gotoAndStop(3);
      _root.Fm_All_Mc.ch5_txt.text = bf_sts_Fm.STUP_FM_STS_RCVMCCH;
   }
   _root.Av_Mult_Mc.mode_text.text = bf_sts_Fm.STUP_FM_STS_FMMODE;
   switch(Number(bf_sts_Fm.STUP_FM_STS_ST))
   {
      case 1:
         _root.Fm_All_Mc.indi_st_mc.gotoAndStop(2);
         break;
      case 0:
      default:
         _root.Fm_All_Mc.indi_st_mc.gotoAndStop(1);
   }
   switch(Number(bf_sts_Fm.STUP_FM_STS_DIGI))
   {
      case 1:
         _root.Fm_All_Mc.indi_dgt_mc.gotoAndStop(2);
         _root.Fm_All_Mc.indi_dgt_mc.txt.text = bf_sts_Fm.STUP_FM_STR_DIGI;
         _root.Fm_All_Mc.indi_dgt_mc.txt.textColor = N_TXTCOLOR_BLACK;
         break;
      case 0:
      default:
         _root.Fm_All_Mc.indi_dgt_mc.gotoAndStop(1);
         _root.Fm_All_Mc.indi_dgt_mc.txt.text = "";
   }
   switch(Number(bf_sts_Fm.STUP_FM_STS_IBOC))
   {
      case 0:
      case 1:
      case 2:
         _root.Fm_All_Mc.indi_auto_mc.gotoAndStop(2);
         _root.Fm_All_Mc.indi_auto_mc.txt.text = bf_sts_Fm.STUP_FM_STR_IBOC;
         _root.Fm_All_Mc.indi_auto_mc.txt.textColor = N_TXTCOLOR_BLACK;
         break;
      default:
         _root.Fm_All_Mc.indi_auto_mc.gotoAndStop(1);
         _root.Fm_All_Mc.indi_auto_mc.txt.text = "";
   }
   if((_loc0_ = Number(bf_sts_Fm.STUP_FM_STS_HDRDO)) !== DRW_STSATR_OFF)
   {
      _root.Fm_All_Mc.indi_hdradio_mc.gotoAndStop(2);
   }
   else
   {
      _root.Fm_All_Mc.indi_hdradio_mc.gotoAndStop(1);
   }
   switch(Number(bf_sts_Fm.STUP_FM_STS_HDICON))
   {
      case DRW_RDO_HDICN_GRAY:
         _root.Av_Mult_Mc.ind_fmhd_mc.gotoAndStop(2);
         break;
      case DRW_RDO_HDICN_AMBER:
         _root.Av_Mult_Mc.ind_fmhd_mc.gotoAndStop(3);
         break;
      default:
         _root.Av_Mult_Mc.ind_fmhd_mc.gotoAndStop(1);
   }
   _root.Fm_All_Mc.rcv_mcch.text = bf_sts_Fm.STUP_FM_STS_RCVMCCH;
   _root.Fm_All_Mc.mcch_cnt.text = bf_sts_Fm.STUP_FM_STS_MCCHCNT;
   if(bf_sts_Fm.STUP_FM_STS_MCCHCNT != "")
   {
      _root.Fm_All_Mc.of_mc.gotoAndStop(2);
   }
   else
   {
      _root.Fm_All_Mc.of_mc.gotoAndStop(1);
   }
   _root.Fm_All_Mc.btn_title_mc.btn_text.text = bf_sts_Fm.STUP_FM_STR_BTNTTL;
   _root.Fm_All_Mc.btn_setting_mc.btn_text.text = bf_sts_Fm.STUP_FM_STR_BTNSETTING;
   _root.Av_Mult_Mc.btn_tag_mc.btn_text.text = bf_sts_Fm.STUP_FM_STR_BTNTAG;
   _root.Av_Mult_Mc.btn_subch_mc.btn_text.text = bf_sts_Fm.STUP_FM_STR_BTNSUBCH;
   _root.Fm_All_Mc.btn_HDRadio_mc.btn_text.text = bf_sts_Fm.STUP_FM_STR_BTNHDRDO;
   _root.Fm_All_Mc.btn_preset_mc.btn_text.text = bf_sts_Fm.STUP_FM_STR_BTNPRESET;
   _root.Av_Mult_Mc.Pch_text.text = bf_sts_Fm.STUP_FM_STR_DSPPCH;
   if(_root.ons == ON)
   {
      fc_com_OnsSetStsFm();
   }
}
function fc_com_FmSetFrq(frq)
{
   var _loc3_;
   var _loc2_;
   var _loc4_;
   _loc3_ = frq.split(".");
   len = _loc3_[1].length;
   _loc2_ = _loc3_[0];
   _loc4_ = _loc3_[1];
   _root.Av_Mult_Mc.frq1_mc._x = 94;
   _root.Av_Mult_Mc.frq2_mc._x = 105;
   _root.Av_Mult_Mc.frq3_mc._x = 116;
   _root.Av_Mult_Mc.frq4_mc._x = 132;
   _root.Av_Mult_Mc.dot_mc._x = 127;
   _root.Av_Mult_Mc.MHz_mc._x = 144;
   var _loc0_;
   if(frq.length != 0)
   {
      if((_loc0_ = _loc2_.length) !== 3)
      {
         _root.Av_Mult_Mc.frq1_mc.gotoAndStop(1);
         _root.Av_Mult_Mc.frq2_mc.gotoAndStop(1);
         _root.Av_Mult_Mc.frq3_mc.gotoAndStop(2);
      }
      else
      {
         if(_loc2_.charAt(0) == " ")
         {
            _root.Av_Mult_Mc.frq1_mc.gotoAndStop(1);
         }
         else
         {
            _root.Av_Mult_Mc.frq1_mc.gotoAndStop(Number(_loc2_.charAt(0)) + 2);
         }
         if(_loc2_.charAt(1) == " ")
         {
            _root.Av_Mult_Mc.frq2_mc.gotoAndStop(1);
         }
         else
         {
            _root.Av_Mult_Mc.frq2_mc.gotoAndStop(Number(_loc2_.charAt(1)) + 2);
         }
         if(_loc2_.charAt(2) == " ")
         {
            _root.Av_Mult_Mc.frq3_mc.gotoAndStop(1);
         }
         else
         {
            _root.Av_Mult_Mc.frq3_mc.gotoAndStop(Number(_loc2_.charAt(2)) + 2);
         }
      }
      if((_loc0_ = _loc4_.length) !== 1)
      {
         _root.Av_Mult_Mc.frq4_mc.gotoAndStop(2);
         _root.Av_Mult_Mc.frq5_mc.gotoAndStop(1);
      }
      else
      {
         _root.Av_Mult_Mc.frq4_mc.gotoAndStop(Number(_loc4_.charAt(0)) + 2);
         _root.Av_Mult_Mc.frq5_mc.gotoAndStop(1);
      }
      _root.Av_Mult_Mc.MHz_mc.gotoAndStop(2);
      _root.Av_Mult_Mc.dot_mc.gotoAndStop(2);
   }
   else
   {
      _root.Av_Mult_Mc.frq1_mc.gotoAndStop(1);
      _root.Av_Mult_Mc.frq2_mc.gotoAndStop(1);
      _root.Av_Mult_Mc.frq3_mc.gotoAndStop(1);
      _root.Av_Mult_Mc.frq4_mc.gotoAndStop(1);
      _root.Av_Mult_Mc.frq5_mc.gotoAndStop(1);
      _root.Av_Mult_Mc.dot_mc.gotoAndStop(1);
      _root.Av_Mult_Mc.MHz_mc.gotoAndStop(1);
   }
}
function fc_com_FmBtnColUpd()
{
   _root.fm_btn_src1 = fc_com_SkinClrScrBtnUpd(_root.fm_btn_src1,_root.Fm_All_Mc.SkinChg_Fm_Album_Txt_mc,Number(bf_sts_Fm.STUP_FM_BTN_ALBUMSCR));
   _root.fm_btn_src2 = fc_com_SkinClrScrBtnUpd(_root.fm_btn_src2,_root.Fm_All_Mc.SkinChg_Fm_Title_Txt_mc,Number(bf_sts_Fm.STUP_FM_BTN_TITLESCR));
   _root.fm_btn_src3 = fc_com_SkinClrScrBtnUpd(_root.fm_btn_src3,_root.Fm_All_Mc.SkinChg_Fm_Artist_Txt_mc,Number(bf_sts_Fm.STUP_FM_BTN_ARTISTSCR));
   _root.fm_btn_src4 = fc_com_SkinClrScrBtnUpd(_root.fm_btn_src4,_root.Fm_All_Mc.SkinChg_Fm_Genre_Txt_mc,Number(bf_sts_Fm.STUP_FM_BTN_GENRESCR));
}
if(this.nCurrentDispMode == this.N_MODE_NV)
{
   this.Av_Mult_Mc._x = this.N_MULTX_NV;
   this.Fm_All_Mc._x = this.N_FULLX_NV;
}
else if(this.nCurrentDispMode == this.N_MODE_MULT)
{
   this.Av_Mult_Mc._x = this.N_MULTX_MULT;
   this.Fm_All_Mc._x = this.N_FULLX_MULT;
   _root.Av_Mult_Mc.Pat_AvDisp_132x50_Mc._x = 58;
   _root.Av_Mult_Mc.Pat_AvDisp2_132x50_Mc._x = -1000;
}
else
{
   this.Av_Mult_Mc._x = this.N_MULTX_AV;
   this.Fm_All_Mc._x = this.N_FULLX_AV;
   _root.Av_Mult_Mc.Pat_AvDisp_132x50_Mc._x = -1000;
   _root.Av_Mult_Mc.Pat_AvDisp2_132x50_Mc._x = 58;
}
_root.Av_Mult_Mc.time_mc._y = N_TIME_POS_Y;
