function fc_com_UsbSetTtlHdlr()
{
   _root.Av_Mult_Mc.btn_UsbTrkUp_mc.onPress = fc_btn_UsbTrkUpPressHdlr;
   _root.Av_Mult_Mc.btn_UsbTrkUp_mc.onRelease = fc_btn_UsbTrkUpReleaseHdlr;
   _root.Av_Mult_Mc.btn_UsbTrkUp_mc.onReleaseOutside = fc_btn_UsbTrkUpReleaseHdlr;
   _root.Av_Mult_Mc.btn_UsbTrkUp_mc.tdn = OFF;
   _root.Av_Mult_Mc.btn_UsbTrkDn_mc.onPress = fc_btn_UsbTrkDnPressHdlr;
   _root.Av_Mult_Mc.btn_UsbTrkDn_mc.onRelease = fc_btn_UsbTrkDnReleaseHdlr;
   _root.Av_Mult_Mc.btn_UsbTrkDn_mc.onReleaseOutside = fc_btn_UsbTrkDnReleaseHdlr;
   _root.Av_Mult_Mc.btn_UsbTrkDn_mc.tdn = OFF;
   _root.Av_Mult_Mc.btn_UsbFwdUp_mc.onPress = fc_btn_UsbFldUpPressHdlr;
   _root.Av_Mult_Mc.btn_UsbFwdUp_mc.onRelease = fc_btn_UsbFldUpReleaseHdlr;
   _root.Av_Mult_Mc.btn_UsbFwdUp_mc.onReleaseOutside = fc_btn_UsbFldUpReleaseHdlr;
   _root.Av_Mult_Mc.btn_UsbFwdUp_mc.tdn = OFF;
   _root.Av_Mult_Mc.btn_UsbRwdDn_mc.onPress = fc_btn_UsbFldDnPressHdlr;
   _root.Av_Mult_Mc.btn_UsbRwdDn_mc.onRelease = fc_btn_UsbFldDnReleaseHdlr;
   _root.Av_Mult_Mc.btn_UsbRwdDn_mc.onReleaseOutside = fc_btn_UsbFldDnReleaseHdlr;
   _root.Av_Mult_Mc.btn_UsbRwdDn_mc.tdn = OFF;
   _root.Usb_All_Mc.btn_sel_mc.onPress = fc_btn_UsbSrhPressHdlr;
   _root.Usb_All_Mc.btn_sel_mc.onRelease = fc_btn_UsbSrhReleaseHdlr;
   _root.Usb_All_Mc.btn_sel_mc.onReleaseOutside = fc_btn_UsbSrhReleaseHdlr;
   _root.Usb_All_Mc.btn_sel_mc.tdn = OFF;
   _root.Usb_All_Mc.btn_video_mc.onPress = fc_btn_UsbVdoPressHdlr;
   _root.Usb_All_Mc.btn_video_mc.onRelease = fc_btn_UsbVdoReleaseHdlr;
   _root.Usb_All_Mc.btn_video_mc.onReleaseOutside = fc_btn_UsbVdoReleaseHdlr;
   _root.Usb_All_Mc.btn_video_mc.tdn = OFF;
   _root.Usb_All_Mc.btn_prefence_mc.onPress = fc_btn_UsbSetPressHdlr;
   _root.Usb_All_Mc.btn_prefence_mc.onRelease = fc_btn_UsbSetReleaseHdlr;
   _root.Usb_All_Mc.btn_prefence_mc.onReleaseOutside = fc_btn_UsbSetReleaseHdlr;
   _root.Usb_All_Mc.btn_prefence_mc.tdn = OFF;
   _root.Usb_All_Mc.btn_tab1_mc.onPress = fc_btn_UsbAbmScrPressHdlr;
   _root.Usb_All_Mc.btn_tab1_mc.onRelease = fc_btn_UsbAbmScrReleaseHdlr;
   _root.Usb_All_Mc.btn_tab1_mc.onReleaseOutside = fc_btn_UsbAbmScrReleaseHdlr;
   _root.Usb_All_Mc.btn_tab1_mc.tdn = OFF;
   _root.Usb_All_Mc.btn_tab2_mc.onPress = fc_btn_UsbTtlScrPressHdlr;
   _root.Usb_All_Mc.btn_tab2_mc.onRelease = fc_btn_UsbTtlScrReleaseHdlr;
   _root.Usb_All_Mc.btn_tab2_mc.onReleaseOutside = fc_btn_UsbTtlScrReleaseHdlr;
   _root.Usb_All_Mc.btn_tab2_mc.tdn = OFF;
   _root.Usb_All_Mc.btn_tab3_mc.onPress = fc_btn_UsbArtScrPressHdlr;
   _root.Usb_All_Mc.btn_tab3_mc.onRelease = fc_btn_UsbArtScrReleaseHdlr;
   _root.Usb_All_Mc.btn_tab3_mc.onReleaseOutside = fc_btn_UsbArtScrReleaseHdlr;
   _root.Usb_All_Mc.btn_tab3_mc.tdn = OFF;
}
function fc_com_UsbDelTtlHdlr()
{
   _root.tsw_inp = null;
   delete _root.Av_Mult_Mc.btn_UsbTrkUp_mc.onPress;
   delete _root.Av_Mult_Mc.btn_UsbTrkUp_mc.onRelease;
   delete _root.Av_Mult_Mc.btn_UsbTrkUp_mc.onReleaseOutside;
   delete _root.Av_Mult_Mc.btn_UsbTrkDn_mc.onPress;
   delete _root.Av_Mult_Mc.btn_UsbTrkDn_mc.onRelease;
   delete _root.Av_Mult_Mc.btn_UsbTrkDn_mc.onReleaseOutside;
   delete _root.Av_Mult_Mc.btn_UsbFwdUp_mc.onPress;
   delete _root.Av_Mult_Mc.btn_UsbFwdUp_mc.onRelease;
   delete _root.Av_Mult_Mc.btn_UsbFwdUp_mc.onReleaseOutside;
   delete _root.Av_Mult_Mc.btn_UsbRwdDn_mc.onPress;
   delete _root.Av_Mult_Mc.btn_UsbRwdDn_mc.onRelease;
   delete _root.Av_Mult_Mc.btn_UsbRwdDn_mc.onReleaseOutside;
   delete _root.Usb_All_Mc.btn_sel_mc.onPress;
   delete _root.Usb_All_Mc.btn_sel_mc.onRelease;
   delete _root.Usb_All_Mc.btn_sel_mc.onReleaseOutside;
   delete _root.Usb_All_Mc.btn_video_mc.onPress;
   delete _root.Usb_All_Mc.btn_video_mc.onRelease;
   delete _root.Usb_All_Mc.btn_video_mc.onReleaseOutside;
   delete _root.Usb_All_Mc.btn_prefence_mc.onPress;
   delete _root.Usb_All_Mc.btn_prefence_mc.onRelease;
   delete _root.Usb_All_Mc.btn_prefence_mc.onReleaseOutside;
   delete _root.Usb_All_Mc.btn_tab1_mc.onPress;
   delete _root.Usb_All_Mc.btn_tab1_mc.onRelease;
   delete _root.Usb_All_Mc.btn_tab1_mc.onReleaseOutside;
   delete _root.Usb_All_Mc.btn_tab2_mc.onPress;
   delete _root.Usb_All_Mc.btn_tab2_mc.onRelease;
   delete _root.Usb_All_Mc.btn_tab2_mc.onReleaseOutside;
   delete _root.Usb_All_Mc.btn_tab3_mc.onPress;
   delete _root.Usb_All_Mc.btn_tab3_mc.onRelease;
   delete _root.Usb_All_Mc.btn_tab3_mc.onReleaseOutside;
}
function fc_com_UsbSetLstHdlr()
{
   _root.Av_Mult_Mc.btn_UsbTrkUp_mc.onPress = fc_btn_UsbTrkUpPressHdlr;
   _root.Av_Mult_Mc.btn_UsbTrkUp_mc.onRelease = fc_btn_UsbTrkUpReleaseHdlr;
   _root.Av_Mult_Mc.btn_UsbTrkUp_mc.onReleaseOutside = fc_btn_UsbTrkUpReleaseHdlr;
   _root.Av_Mult_Mc.btn_UsbTrkUp_mc.tdn = OFF;
   _root.Av_Mult_Mc.btn_UsbTrkDn_mc.onPress = fc_btn_UsbTrkDnPressHdlr;
   _root.Av_Mult_Mc.btn_UsbTrkDn_mc.onRelease = fc_btn_UsbTrkDnReleaseHdlr;
   _root.Av_Mult_Mc.btn_UsbTrkDn_mc.onReleaseOutside = fc_btn_UsbTrkDnReleaseHdlr;
   _root.Av_Mult_Mc.btn_UsbTrkDn_mc.tdn = OFF;
   _root.Av_Mult_Mc.btn_UsbFwdUp_mc.onPress = fc_btn_UsbFldUpPressHdlr;
   _root.Av_Mult_Mc.btn_UsbFwdUp_mc.onRelease = fc_btn_UsbFldUpReleaseHdlr;
   _root.Av_Mult_Mc.btn_UsbFwdUp_mc.onReleaseOutside = fc_btn_UsbFldUpReleaseHdlr;
   _root.Av_Mult_Mc.btn_UsbFwdUp_mc.tdn = OFF;
   _root.Av_Mult_Mc.btn_UsbRwdDn_mc.onPress = fc_btn_UsbFldDnPressHdlr;
   _root.Av_Mult_Mc.btn_UsbRwdDn_mc.onRelease = fc_btn_UsbFldDnReleaseHdlr;
   _root.Av_Mult_Mc.btn_UsbRwdDn_mc.onReleaseOutside = fc_btn_UsbFldDnReleaseHdlr;
   _root.Av_Mult_Mc.btn_UsbRwdDn_mc.tdn = OFF;
   _root.Usb_All_Mc.btn_listup_mc.onPress = fc_btn_UsbLstUpPressHdlr;
   _root.Usb_All_Mc.btn_listup_mc.onRelease = fc_btn_UsbLstUpReleaseHdlr;
   _root.Usb_All_Mc.btn_listup_mc.onReleaseOutside = fc_btn_UsbLstUpReleaseHdlr;
   _root.Usb_All_Mc.btn_listup_mc.tdn = OFF;
   _root.Usb_All_Mc.btn_listdwn_mc.onPress = fc_btn_UsbLstDnPressHdlr;
   _root.Usb_All_Mc.btn_listdwn_mc.onRelease = fc_btn_UsbLstDnReleaseHdlr;
   _root.Usb_All_Mc.btn_listdwn_mc.onReleaseOutside = fc_btn_UsbLstDnReleaseHdlr;
   _root.Usb_All_Mc.btn_listdwn_mc.tdn = OFF;
   _root.Usb_All_Mc.btn_lst1_mc.onPress = fc_btn_UsbLst1PressHdlr;
   _root.Usb_All_Mc.btn_lst1_mc.onRelease = fc_btn_UsbLst1ReleaseHdlr;
   _root.Usb_All_Mc.btn_lst1_mc.onReleaseOutside = fc_btn_UsbLst1ReleaseHdlr;
   _root.Usb_All_Mc.btn_lst1_mc.tdn = OFF;
   _root.Usb_All_Mc.btn_lst2_mc.onPress = fc_btn_UsbLst2PressHdlr;
   _root.Usb_All_Mc.btn_lst2_mc.onRelease = fc_btn_UsbLst2ReleaseHdlr;
   _root.Usb_All_Mc.btn_lst2_mc.onReleaseOutside = fc_btn_UsbLst2ReleaseHdlr;
   _root.Usb_All_Mc.btn_lst2_mc.tdn = OFF;
   _root.Usb_All_Mc.btn_lst3_mc.onPress = fc_btn_UsbLst3PressHdlr;
   _root.Usb_All_Mc.btn_lst3_mc.onRelease = fc_btn_UsbLst3ReleaseHdlr;
   _root.Usb_All_Mc.btn_lst3_mc.onReleaseOutside = fc_btn_UsbLst3ReleaseHdlr;
   _root.Usb_All_Mc.btn_lst3_mc.tdn = OFF;
   _root.Usb_All_Mc.btn_lst4_mc.onPress = fc_btn_UsbLst4PressHdlr;
   _root.Usb_All_Mc.btn_lst4_mc.onRelease = fc_btn_UsbLst4ReleaseHdlr;
   _root.Usb_All_Mc.btn_lst4_mc.onReleaseOutside = fc_btn_UsbLst4ReleaseHdlr;
   _root.Usb_All_Mc.btn_lst4_mc.tdn = OFF;
   _root.Usb_All_Mc.btn_lst5_mc.onPress = fc_btn_UsbLst5PressHdlr;
   _root.Usb_All_Mc.btn_lst5_mc.onRelease = fc_btn_UsbLst5ReleaseHdlr;
   _root.Usb_All_Mc.btn_lst5_mc.onReleaseOutside = fc_btn_UsbLst5ReleaseHdlr;
   _root.Usb_All_Mc.btn_lst5_mc.tdn = OFF;
   _root.Usb_All_Mc.btn_lst6_mc.onPress = fc_btn_UsbLst6PressHdlr;
   _root.Usb_All_Mc.btn_lst6_mc.onRelease = fc_btn_UsbLst6ReleaseHdlr;
   _root.Usb_All_Mc.btn_lst6_mc.onReleaseOutside = fc_btn_UsbLst6ReleaseHdlr;
   _root.Usb_All_Mc.btn_lst6_mc.tdn = OFF;
   _root.Usb_All_Mc.btn_back_mc.onPress = fc_btn_UsbBckPressHdlr;
   _root.Usb_All_Mc.btn_back_mc.onRelease = fc_btn_UsbBckReleaseHdlr;
   _root.Usb_All_Mc.btn_back_mc.onReleaseOutside = fc_btn_UsbBckReleaseHdlr;
   _root.Usb_All_Mc.btn_back_mc.tdn = OFF;
   _root.Usb_All_Mc.ScrollBar_Mc.onPress = fc_btn_NonPressHdlr;
   _root.Usb_All_Mc.ind_listbase_mc.onPress = fc_btn_UsbSbrPressHdlr;
}
function fc_com_UsbDelLstHdlr()
{
   _root.tsw_inp = null;
   delete _root.Av_Mult_Mc.btn_UsbTrkUp_mc.onPress;
   delete _root.Av_Mult_Mc.btn_UsbTrkUp_mc.onRelease;
   delete _root.Av_Mult_Mc.btn_UsbTrkUp_mc.onReleaseOutside;
   delete _root.Av_Mult_Mc.btn_UsbTrkDn_mc.onPress;
   delete _root.Av_Mult_Mc.btn_UsbTrkDn_mc.onRelease;
   delete _root.Av_Mult_Mc.btn_UsbTrkDn_mc.onReleaseOutside;
   delete _root.Av_Mult_Mc.btn_UsbFwdUp_mc.onPress;
   delete _root.Av_Mult_Mc.btn_UsbFwdUp_mc.onRelease;
   delete _root.Av_Mult_Mc.btn_UsbFwdUp_mc.onReleaseOutside;
   delete _root.Av_Mult_Mc.btn_UsbRwdDn_mc.onPress;
   delete _root.Av_Mult_Mc.btn_UsbRwdDn_mc.onRelease;
   delete _root.Av_Mult_Mc.btn_UsbRwdDn_mc.onReleaseOutside;
   delete _root.Usb_All_Mc.btn_listup_mc.onPress;
   delete _root.Usb_All_Mc.btn_listup_mc.onRelease;
   delete _root.Usb_All_Mc.btn_listup_mc.onReleaseOutside;
   delete _root.Usb_All_Mc.btn_listdwn_mc.onPress;
   delete _root.Usb_All_Mc.btn_listdwn_mc.onRelease;
   delete _root.Usb_All_Mc.btn_listdwn_mc.onReleaseOutside;
   delete _root.Usb_All_Mc.btn_lst1_mc.onPress;
   delete _root.Usb_All_Mc.btn_lst1_mc.onRelease;
   delete _root.Usb_All_Mc.btn_lst1_mc.onReleaseOutside;
   delete _root.Usb_All_Mc.btn_lst2_mc.onPress;
   delete _root.Usb_All_Mc.btn_lst2_mc.onRelease;
   delete _root.Usb_All_Mc.btn_lst2_mc.onReleaseOutside;
   delete _root.Usb_All_Mc.btn_lst3_mc.onPress;
   delete _root.Usb_All_Mc.btn_lst3_mc.onRelease;
   delete _root.Usb_All_Mc.btn_lst3_mc.onReleaseOutside;
   delete _root.Usb_All_Mc.btn_lst4_mc.onPress;
   delete _root.Usb_All_Mc.btn_lst4_mc.onRelease;
   delete _root.Usb_All_Mc.btn_lst4_mc.onReleaseOutside;
   delete _root.Usb_All_Mc.btn_lst5_mc.onPress;
   delete _root.Usb_All_Mc.btn_lst5_mc.onRelease;
   delete _root.Usb_All_Mc.btn_lst5_mc.onReleaseOutside;
   delete _root.Usb_All_Mc.btn_lst6_mc.onPress;
   delete _root.Usb_All_Mc.btn_lst6_mc.onRelease;
   delete _root.Usb_All_Mc.btn_lst6_mc.onReleaseOutside;
   delete _root.Usb_All_Mc.btn_back_mc.onPress;
   delete _root.Usb_All_Mc.btn_back_mc.onRelease;
   delete _root.Usb_All_Mc.btn_back_mc.onReleaseOutside;
   delete _root.Usb_All_Mc.ScrollBar_Mc.onPress;
   delete _root.Usb_All_Mc.ind_listbase_mc.onPress;
}
function fc_com_UsbUpdSts()
{
   var _loc3_;
   var _loc11_;
   var _loc23_;
   var _loc24_;
   var _loc22_;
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
   var _loc16_ = [224,204,196,187,179,170];
   var _loc15_ = [5,24,32,41,49,58];
   _loc12_[0] = bf_sts_Usb.STUP_USB_STS_LSTTTL1;
   _loc12_[1] = bf_sts_Usb.STUP_USB_STS_LSTTTL2;
   _loc12_[2] = bf_sts_Usb.STUP_USB_STS_LSTTTL3;
   _loc12_[3] = bf_sts_Usb.STUP_USB_STS_LSTTTL4;
   _loc12_[4] = bf_sts_Usb.STUP_USB_STS_LSTTTL5;
   _loc12_[5] = bf_sts_Usb.STUP_USB_STS_LSTTTL6;
   _loc8_[0] = bf_sts_Usb.STUP_USB_STS_LSTNUM1;
   _loc8_[1] = bf_sts_Usb.STUP_USB_STS_LSTNUM2;
   _loc8_[2] = bf_sts_Usb.STUP_USB_STS_LSTNUM3;
   _loc8_[3] = bf_sts_Usb.STUP_USB_STS_LSTNUM4;
   _loc8_[4] = bf_sts_Usb.STUP_USB_STS_LSTNUM5;
   _loc8_[5] = bf_sts_Usb.STUP_USB_STS_LSTNUM6;
   _loc9_[0] = bf_sts_Usb.STUP_USB_BTN_LSTSEL1;
   _loc9_[1] = bf_sts_Usb.STUP_USB_BTN_LSTSEL2;
   _loc9_[2] = bf_sts_Usb.STUP_USB_BTN_LSTSEL3;
   _loc9_[3] = bf_sts_Usb.STUP_USB_BTN_LSTSEL4;
   _loc9_[4] = bf_sts_Usb.STUP_USB_BTN_LSTSEL5;
   _loc9_[5] = bf_sts_Usb.STUP_USB_BTN_LSTSEL6;
   _loc10_[0] = bf_sts_Usb.STUP_USB_STS_LSTTYP1;
   _loc10_[1] = bf_sts_Usb.STUP_USB_STS_LSTTYP2;
   _loc10_[2] = bf_sts_Usb.STUP_USB_STS_LSTTYP3;
   _loc10_[3] = bf_sts_Usb.STUP_USB_STS_LSTTYP4;
   _loc10_[4] = bf_sts_Usb.STUP_USB_STS_LSTTYP5;
   _loc10_[5] = bf_sts_Usb.STUP_USB_STS_LSTTYP6;
   _loc4_[0] = _root.Usb_All_Mc.btn_lst1_mc;
   _loc4_[1] = _root.Usb_All_Mc.btn_lst2_mc;
   _loc4_[2] = _root.Usb_All_Mc.btn_lst3_mc;
   _loc4_[3] = _root.Usb_All_Mc.btn_lst4_mc;
   _loc4_[4] = _root.Usb_All_Mc.btn_lst5_mc;
   _loc4_[5] = _root.Usb_All_Mc.btn_lst6_mc;
   _loc6_[0] = _root.Usb_All_Mc.ind_folder1;
   _loc6_[1] = _root.Usb_All_Mc.ind_folder2;
   _loc6_[2] = _root.Usb_All_Mc.ind_folder3;
   _loc6_[3] = _root.Usb_All_Mc.ind_folder4;
   _loc6_[4] = _root.Usb_All_Mc.ind_folder5;
   _loc6_[5] = _root.Usb_All_Mc.ind_folder6;
   _loc7_[0] = _root.Usb_All_Mc.SkinChg_lst1_mc;
   _loc7_[1] = _root.Usb_All_Mc.SkinChg_lst2_mc;
   _loc7_[2] = _root.Usb_All_Mc.SkinChg_lst3_mc;
   _loc7_[3] = _root.Usb_All_Mc.SkinChg_lst4_mc;
   _loc7_[4] = _root.Usb_All_Mc.SkinChg_lst5_mc;
   _loc7_[5] = _root.Usb_All_Mc.SkinChg_lst6_mc;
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
   fc_com_SetBtn(_root.Av_Mult_Mc.btn_UsbTrkUp_mc,Number(bf_sts_Usb.STUP_USB_BTN_TRKUP));
   fc_com_SetBtn(_root.Av_Mult_Mc.btn_UsbTrkDn_mc,Number(bf_sts_Usb.STUP_USB_BTN_TRKDN));
   fc_com_SetBtn(_root.Av_Mult_Mc.btn_UsbFwdUp_mc,Number(bf_sts_Usb.STUP_USB_BTN_FLDUP));
   fc_com_SetBtn(_root.Av_Mult_Mc.btn_UsbRwdDn_mc,Number(bf_sts_Usb.STUP_USB_BTN_FLDDN));
   if(_loc11_ == M_LST_UPDATE_OK)
   {
      fc_com_SetBtn(_root.Usb_All_Mc.btn_listup_mc,Number(bf_sts_Usb.STUP_USB_BTN_LSTUP));
      if(Number(bf_sts_Usb.STUP_USB_BTN_LSTUP) == DRW_BTNATR_NONE)
      {
         _root.Usb_All_Mc.SkinChg_listup_mc.gotoAndStop(1);
      }
      else
      {
         _root.Usb_All_Mc.SkinChg_listup_mc.gotoAndStop(2);
      }
   }
   if(_loc11_ == M_LST_UPDATE_OK)
   {
      fc_com_SetBtn(_root.Usb_All_Mc.btn_listdwn_mc,Number(bf_sts_Usb.STUP_USB_BTN_LSTDN));
      if(Number(bf_sts_Usb.STUP_USB_BTN_LSTDN) == DRW_BTNATR_NONE)
      {
         _root.Usb_All_Mc.SkinChg_listdn_mc.gotoAndStop(1);
      }
      else
      {
         _root.Usb_All_Mc.SkinChg_listdn_mc.gotoAndStop(2);
      }
   }
   fc_com_SetBtn(_root.Usb_All_Mc.btn_sel_mc,Number(bf_sts_Usb.STUP_USB_BTN_SEARCH));
   fc_com_SetBtn(_root.Usb_All_Mc.btn_video_mc,Number(bf_sts_Usb.STUP_USB_BTN_VIDEO));
   if(Number(bf_sts_Usb.STUP_USB_BTN_VIDEO) == DRW_BTNATR_NONE)
   {
      _root.Usb_All_Mc.SkinChg_video_mc.gotoAndStop(1);
   }
   else
   {
      _root.Usb_All_Mc.SkinChg_video_mc.gotoAndStop(2);
   }
   fc_com_SetBtn(_root.Usb_All_Mc.btn_prefence_mc,Number(bf_sts_Usb.STUP_USB_BTN_SETTING));
   fc_com_SetScrBtn(_root.Usb_All_Mc.btn_tab1_mc,Number(bf_sts_Usb.STUP_USB_BTN_ABMSCR));
   fc_com_SetScrBtn(_root.Usb_All_Mc.btn_tab2_mc,Number(bf_sts_Usb.STUP_USB_BTN_TTLSCR));
   fc_com_SetScrBtn(_root.Usb_All_Mc.btn_tab3_mc,Number(bf_sts_Usb.STUP_USB_BTN_ARTSCR));
   fc_com_SetBtn(_root.Usb_All_Mc.btn_back_mc,Number(bf_sts_Usb.STUP_USB_BTN_BACK));
   if(_loc11_ == M_LST_UPDATE_OK)
   {
      _root.usb_listup_mc = fc_com_SkinClrBtnUpd(_root.usb_listup_mc,_root.Usb_All_Mc.SkinChg_listup_mc,Number(bf_sts_Usb.STUP_USB_BTN_LSTUP));
   }
   if(_loc11_ == M_LST_UPDATE_OK)
   {
      _root.usb_listdwn_mc = fc_com_SkinClrBtnUpd(_root.usb_listdwn_mc,_root.Usb_All_Mc.SkinChg_listdwn_mc,Number(bf_sts_Usb.STUP_USB_BTN_LSTDN));
   }
   _root.usb_btn_video = fc_com_SkinClrBtnUpd(_root.usb_btn_video,_root.Usb_All_Mc.SkinChg_video_mc,Number(bf_sts_Usb.STUP_USB_BTN_VIDEO));
   if(Number(bf_sts_Usb.STUP_USB_STS_ATRTRK) == DRW_STSATR_CLR)
   {
      _root.Av_Mult_Mc.img_mc.gotoAndStop(IMG_FRAME_NON);
   }
   else
   {
      switch(Number(bf_sts_Usb.STUP_USB_STS_FILTYP))
      {
         case USB_FIL_TYP_MP3:
            _root.Av_Mult_Mc.img_mc.gotoAndStop(IMG_FRAME_UMP3);
            break;
         case USB_FIL_TYP_WMA:
            _root.Av_Mult_Mc.img_mc.gotoAndStop(IMG_FRAME_UWMA);
            break;
         case USB_FIL_TYP_AAC:
            _root.Av_Mult_Mc.img_mc.gotoAndStop(IMG_FRAME_UAAC);
            break;
         case USB_FIL_TYP_NON:
         default:
            _root.Av_Mult_Mc.img_mc.gotoAndStop(IMG_FRAME_UNON);
      }
   }
   fc_com_UsbSetTrk();
   fc_com_UsbSetTim();
   switch(Number(bf_sts_Usb.STUP_USB_STS_RPT))
   {
      case 1:
         _root.Usb_All_Mc.repeat_mc.gotoAndStop(RPT_FRM_FILE);
         break;
      case 2:
         _root.Usb_All_Mc.repeat_mc.gotoAndStop(RPT_FRM_FOLD);
         break;
      case 0:
      default:
         _root.Usb_All_Mc.repeat_mc.gotoAndStop(RPT_FRM_OFF);
   }
   switch(Number(bf_sts_Usb.STUP_USB_STS_RAND))
   {
      case 1:
         _root.Usb_All_Mc.random_mc.gotoAndStop(RAND_FRM_FOLD);
         break;
      case 2:
         _root.Usb_All_Mc.random_mc.gotoAndStop(RAND_FRM_ALL);
         break;
      case 0:
      default:
         _root.Usb_All_Mc.random_mc.gotoAndStop(RAND_FRM_OFF);
   }
   if(this.nCurrentDispMode == this.N_MODE_MULT)
   {
      _root.Av_Mult_Mc.split_usb_file.text = bf_sts_Usb.STUP_USB_STS_FILTXT;
      _root.Usb_All_Mc.FileName_text.text = "";
   }
   else
   {
      _root.Av_Mult_Mc.split_usb_file.text = "";
      _root.Usb_All_Mc.FileName_text.text = bf_sts_Usb.STUP_USB_STS_FILTXT;
   }
   _root.Usb_All_Mc.FolderName_text.text = bf_sts_Usb.STUP_USB_STS_FLDTXT;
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
               _loc4_[_loc3_].list_txt._width = _loc16_[_loc5_];
               _loc4_[_loc3_].list_txt._x = _loc15_[_loc5_];
            }
         }
         _loc3_ = _loc3_ + 1;
      }
   }
   if(_loc11_ == M_LST_UPDATE_OK)
   {
      if(Number(bf_sts_Usb.STUP_USB_STS_LSTSIZ) == 0)
      {
         _root.Usb_All_Mc.ind_listbase_mc.gotoAndStop(2);
         _root.Usb_All_Mc.ScrollBar_Mc._height = 0;
      }
      else
      {
         _root.Usb_All_Mc.ind_listbase_mc.gotoAndStop(1);
         _root.Usb_All_Mc.ScrollBar_Mc._y = 95 + Number(bf_sts_Usb.STUP_USB_STS_LSTOFS);
         _root.Usb_All_Mc.ScrollBar_Mc._height = Number(bf_sts_Usb.STUP_USB_STS_LSTSIZ);
      }
   }
   var _loc14_;
   var _loc17_;
   var _loc19_;
   var _loc18_;
   var _loc21_;
   var _loc20_;
   if(Number(bf_sts_Usb.STUP_USB_STS_ATRTRK) == DRW_STSATR_CLR)
   {
      _root.Av_Mult_Mc.art_mc.unloadMovie();
      _root.Av_Mult_Mc.art_mc.removeMovieClip();
      bf_sts_Usb.abm_art = "OFF";
   }
   else if(bf_sts_Usb.abm_art == "ON")
   {
      switch(Number(bf_sts_Usb.STUP_USB_STS_ABMART))
      {
         case STS_ART_LOAD_COMPLETE:
            bf_sts_Usb.abm_art = "ON";
            break;
         case STS_ART_LOAD_NONE:
         case STS_ART_LOAD_LOADING:
         case STS_ART_LOAD_DISPLAY:
         default:
            _root.Av_Mult_Mc.art_mc.unloadMovie();
            _root.Av_Mult_Mc.art_mc.removeMovieClip();
            bf_sts_Usb.abm_art = "OFF";
      }
   }
   else
   {
      switch(Number(bf_sts_Usb.STUP_USB_STS_ABMART))
      {
         case STS_ART_LOAD_COMPLETE:
            _root.Av_Mult_Mc.createEmptyMovieClip("art_mc",10);
            _root.Av_Mult_Mc.art_mc.loadMovie("ALBUMART.jpg300");
            _loc14_ = 108 / Number(bf_sts_Usb.STUP_USB_STS_ABMWID);
            _loc17_ = 60 / Number(bf_sts_Usb.STUP_USB_STS_ABMHGT);
            if(_loc14_ > _loc17_)
            {
               _loc14_ = _loc17_;
            }
            _loc19_ = _loc14_ * Number(bf_sts_Usb.STUP_USB_STS_ABMWID);
            _loc18_ = _loc14_ * Number(bf_sts_Usb.STUP_USB_STS_ABMHGT);
            _loc21_ = (108 - _loc19_) / 2;
            _loc20_ = (60 - _loc18_) / 2;
            _root.Av_Mult_Mc.art_mc._x = 68 + _loc21_;
            _root.Av_Mult_Mc.art_mc._y = 87 + _loc20_;
            _root.Av_Mult_Mc.art_mc._xscale *= _loc14_;
            _root.Av_Mult_Mc.art_mc._yscale *= _loc14_;
            bf_sts_Usb.abm_art = "ON";
            break;
         case STS_ART_LOAD_NONE:
         case STS_ART_LOAD_LOADING:
         case STS_ART_LOAD_DISPLAY:
         default:
            bf_sts_Usb.abm_art = "OFF";
      }
   }
   if(bf_sts_Usb.abm_art == "ON")
   {
      _root.Av_Mult_Mc.img_mc.gotoAndStop(IMG_FRAME_NON);
   }
   if(Number(bf_sts_com.STUP_COM_DSPLNG) == M_SET_LNG_POL)
   {
      _root.Usb_All_Mc.btn_sel_mc.mullan_mc.gotoAndStop(2);
      _root.Usb_All_Mc.btn_sel_mc.btn_text.text = "";
   }
   else
   {
      _root.Usb_All_Mc.btn_sel_mc.mullan_mc.gotoAndStop(1);
      _root.Usb_All_Mc.btn_sel_mc.btn_text.text = bf_sts_Usb.STUP_USB_STR_BTNSEARCH;
   }
   _root.Usb_All_Mc.btn_video_mc.btn_text.text = bf_sts_Usb.STUP_USB_STR_BTNVIDEO;
   _root.Usb_All_Mc.btn_prefence_mc.btn_text.text = bf_sts_Usb.STUP_USB_STR_BTNSETTING;
   _root.Av_Mult_Mc.folder_text.text = bf_sts_Usb.STUP_USB_STR_DSPFLD;
   fc_com_UsbBtnColUpd();
   if(_root.ons == ON)
   {
      fc_com_OnsSetStsUsb();
   }
}
function fc_com_UsbSetTrk()
{
   var _loc2_;
   var _loc5_;
   var _loc4_;
   var _loc3_;
   var _loc6_;
   if(Number(bf_sts_Usb.STUP_USB_STS_ATRTRK) == DRW_STSATR_CLR)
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
   _loc2_ = Number(bf_sts_Usb.STUP_USB_STS_TRKNUM);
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
   _loc2_ = Number(bf_sts_Usb.STUP_USB_STS_TRKCNT);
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
function fc_com_UsbSetTim()
{
   var _loc2_;
   var _loc5_;
   var _loc4_;
   var _loc3_;
   if(Number(bf_sts_Usb.STUP_USB_STS_ATRTIME) == DRW_STSATR_CLR)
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
      _root.Usb_All_Mc.ply_hour1_mc.gotoAndStop(1);
      _root.Usb_All_Mc.ply_hour2_mc.gotoAndStop(1);
      _root.Usb_All_Mc.ply_min1_mc.gotoAndStop(1);
      _root.Usb_All_Mc.ply_min2_mc.gotoAndStop(1);
      _root.Usb_All_Mc.ply_sec1_mc.gotoAndStop(1);
      _root.Usb_All_Mc.ply_sec2_mc.gotoAndStop(1);
      _root.Usb_All_Mc.plyhour.gotoAndStop(1);
      _root.Usb_All_Mc.plymin.gotoAndStop(1);
      _root.Usb_All_Mc.plysec.gotoAndStop(1);
      _root.Usb_All_Mc.all_hour1_mc.gotoAndStop(1);
      _root.Usb_All_Mc.all_hour2_mc.gotoAndStop(1);
      _root.Usb_All_Mc.all_min1_mc.gotoAndStop(1);
      _root.Usb_All_Mc.all_min2_mc.gotoAndStop(1);
      _root.Usb_All_Mc.all_sec1_mc.gotoAndStop(1);
      _root.Usb_All_Mc.all_sec2_mc.gotoAndStop(1);
      _root.Usb_All_Mc.allhour.gotoAndStop(1);
      _root.Usb_All_Mc.allmin.gotoAndStop(1);
      _root.Usb_All_Mc.allsec.gotoAndStop(1);
      _root.Usb_All_Mc.timebar.gotoAndStop(1);
      return undefined;
   }
   if(bf_sts_Usb.STUP_USB_STS_PLYHOUR == "")
   {
      _root.Av_Mult_Mc.hourm_mc.gotoAndStop(1);
      _root.Av_Mult_Mc.hour1_mc.gotoAndStop(1);
      _root.Av_Mult_Mc.hour2_mc.gotoAndStop(1);
      _root.Av_Mult_Mc.plyhour_mc.gotoAndStop(1);
   }
   else
   {
      if(bf_sts_Usb.STUP_USB_STS_PLYHOUR.substr(0,1) == "-")
      {
         _loc2_ = bf_sts_Usb.STUP_USB_STS_PLYHOUR.substr(1,bf_sts_Usb.STUP_USB_STS_PLYHOUR.length - 1);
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
         _loc2_ = Number(bf_sts_Usb.STUP_USB_STS_PLYHOUR);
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
   if(bf_sts_Usb.STUP_USB_STS_PLYMIN.substr(0,1) == "-")
   {
      _loc2_ = bf_sts_Usb.STUP_USB_STS_PLYMIN.substr(1,bf_sts_Usb.STUP_USB_STS_PLYMIN.length - 1);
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
      _loc2_ = Number(bf_sts_Usb.STUP_USB_STS_PLYMIN);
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
   _loc2_ = Number(bf_sts_Usb.STUP_USB_STS_PLYSEC);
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
   if(bf_sts_Usb.STUP_USB_STS_PLYHOUR == "")
   {
      _root.Usb_All_Mc.ply_hour1_mc.gotoAndStop(1);
      _root.Usb_All_Mc.ply_hour2_mc.gotoAndStop(1);
      _root.Usb_All_Mc.plyhour.gotoAndStop(1);
   }
   else
   {
      if(bf_sts_Usb.STUP_USB_STS_PLYHOUR.substr(0,1) == "-")
      {
         _root.Usb_All_Mc.ply_hour1_mc.gotoAndStop(1);
         _root.Usb_All_Mc.ply_hour2_mc.gotoAndStop(2);
      }
      else
      {
         _loc2_ = Number(bf_sts_Usb.STUP_USB_STS_PLYHOUR);
         _loc4_ = _loc2_ / 10 >> 0;
         _loc3_ = _loc2_ % 10 >> 0;
         if(_loc2_ >= 10)
         {
            _root.Usb_All_Mc.ply_hour1_mc.gotoAndStop(_loc4_ + 2);
            _root.Usb_All_Mc.ply_hour2_mc.gotoAndStop(_loc3_ + 2);
         }
         else
         {
            _root.Usb_All_Mc.ply_hour1_mc.gotoAndStop(1);
            _root.Usb_All_Mc.ply_hour2_mc.gotoAndStop(_loc3_ + 2);
         }
      }
      _root.Usb_All_Mc.plyhour.gotoAndStop(2);
   }
   if(bf_sts_Usb.STUP_USB_STS_PLYMIN.substr(0,1) == "-")
   {
      _root.Usb_All_Mc.ply_min1_mc.gotoAndStop(1);
      _root.Usb_All_Mc.ply_min2_mc.gotoAndStop(2);
   }
   else
   {
      _loc2_ = Number(bf_sts_Usb.STUP_USB_STS_PLYMIN);
      _loc4_ = _loc2_ / 10 >> 0;
      _loc3_ = _loc2_ % 10 >> 0;
      if(_loc2_ >= 10)
      {
         _root.Usb_All_Mc.ply_min1_mc.gotoAndStop(_loc4_ + 2);
         _root.Usb_All_Mc.ply_min2_mc.gotoAndStop(_loc3_ + 2);
      }
      else
      {
         _root.Usb_All_Mc.ply_min1_mc.gotoAndStop(1);
         _root.Usb_All_Mc.ply_min2_mc.gotoAndStop(_loc3_ + 2);
      }
   }
   _root.Usb_All_Mc.plymin.gotoAndStop(2);
   if(bf_sts_Usb.STUP_USB_STS_PLYHOUR.substr(0,1) == "-" || bf_sts_Usb.STUP_USB_STS_PLYMIN.substr(0,1) == "-")
   {
      _root.Usb_All_Mc.ply_sec1_mc.gotoAndStop(2);
      _root.Usb_All_Mc.ply_sec2_mc.gotoAndStop(2);
   }
   else
   {
      _loc2_ = Number(bf_sts_Usb.STUP_USB_STS_PLYSEC);
      _loc4_ = _loc2_ / 10 >> 0;
      _loc3_ = _loc2_ % 10 >> 0;
      if(_loc2_ >= 10)
      {
         _root.Usb_All_Mc.ply_sec1_mc.gotoAndStop(_loc4_ + 2);
         _root.Usb_All_Mc.ply_sec2_mc.gotoAndStop(_loc3_ + 2);
      }
      else
      {
         _root.Usb_All_Mc.ply_sec1_mc.gotoAndStop(2);
         _root.Usb_All_Mc.ply_sec2_mc.gotoAndStop(_loc3_ + 2);
      }
   }
   _root.Usb_All_Mc.plysec.gotoAndStop(2);
   if(bf_sts_Usb.STUP_USB_STS_PLYHOUR == "")
   {
      _root.Usb_All_Mc.ply_hour1_mc._x = -500;
      _root.Usb_All_Mc.ply_hour2_mc._x = -500;
      _root.Usb_All_Mc.ply_min1_mc._x = 206;
      _root.Usb_All_Mc.ply_min2_mc._x = 215;
      _root.Usb_All_Mc.ply_sec1_mc._x = 230;
      _root.Usb_All_Mc.ply_sec2_mc._x = 239;
      _root.Usb_All_Mc.plyhour._x = -500;
      _root.Usb_All_Mc.plymin._x = 225;
      _root.Usb_All_Mc.plysec._x = 250;
   }
   else
   {
      _root.Usb_All_Mc.ply_hour1_mc._x = 207;
      _root.Usb_All_Mc.ply_hour2_mc._x = 216;
      _root.Usb_All_Mc.ply_min1_mc._x = 234;
      _root.Usb_All_Mc.ply_min2_mc._x = 243;
      _root.Usb_All_Mc.ply_sec1_mc._x = 258;
      _root.Usb_All_Mc.ply_sec2_mc._x = 267;
      _root.Usb_All_Mc.plyhour._x = 226;
      _root.Usb_All_Mc.plymin._x = 253;
      _root.Usb_All_Mc.plysec._x = 278;
   }
   if(bf_sts_Usb.STUP_USB_STS_ALLHOUR == "")
   {
      _root.Usb_All_Mc.all_hour1_mc.gotoAndStop(1);
      _root.Usb_All_Mc.all_hour2_mc.gotoAndStop(1);
      _root.Usb_All_Mc.allhour.gotoAndStop(1);
   }
   else
   {
      _loc2_ = Number(bf_sts_Usb.STUP_USB_STS_ALLHOUR);
      _loc4_ = _loc2_ / 10 >> 0;
      _loc3_ = _loc2_ % 10 >> 0;
      if(_loc2_ >= 10)
      {
         _root.Usb_All_Mc.all_hour1_mc.gotoAndStop(_loc4_ + 2);
         _root.Usb_All_Mc.all_hour2_mc.gotoAndStop(_loc3_ + 2);
      }
      else
      {
         _root.Usb_All_Mc.all_hour1_mc.gotoAndStop(1);
         _root.Usb_All_Mc.all_hour2_mc.gotoAndStop(_loc3_ + 2);
      }
      _root.Usb_All_Mc.allhour.gotoAndStop(2);
   }
   _loc2_ = Number(bf_sts_Usb.STUP_USB_STS_ALLMIN);
   _loc4_ = _loc2_ / 10 >> 0;
   _loc3_ = _loc2_ % 10 >> 0;
   if(_loc2_ >= 10)
   {
      _root.Usb_All_Mc.all_min1_mc.gotoAndStop(_loc4_ + 2);
      _root.Usb_All_Mc.all_min2_mc.gotoAndStop(_loc3_ + 2);
   }
   else
   {
      _root.Usb_All_Mc.all_min1_mc.gotoAndStop(1);
      _root.Usb_All_Mc.all_min2_mc.gotoAndStop(_loc3_ + 2);
   }
   _root.Usb_All_Mc.allmin.gotoAndStop(2);
   _loc2_ = Number(bf_sts_Usb.STUP_USB_STS_ALLSEC);
   _loc4_ = _loc2_ / 10 >> 0;
   _loc3_ = _loc2_ % 10 >> 0;
   if(_loc2_ >= 10)
   {
      _root.Usb_All_Mc.all_sec1_mc.gotoAndStop(_loc4_ + 2);
      _root.Usb_All_Mc.all_sec2_mc.gotoAndStop(_loc3_ + 2);
   }
   else
   {
      _root.Usb_All_Mc.all_sec1_mc.gotoAndStop(2);
      _root.Usb_All_Mc.all_sec2_mc.gotoAndStop(_loc3_ + 2);
   }
   _root.Usb_All_Mc.allsec.gotoAndStop(2);
   if(bf_sts_Usb.STUP_USB_STS_PLYMIN.substr(0,1) == "-" || bf_sts_Usb.STUP_USB_STS_PLYHOUR.substr(0,1) == "-")
   {
      _root.Usb_All_Mc.timebar.gotoAndStop(1);
   }
   else
   {
      ply_tim = Number(bf_sts_Usb.STUP_USB_STS_PLYMIN) * 60 + Number(bf_sts_Usb.STUP_USB_STS_PLYSEC);
      if(bf_sts_Usb.STUP_USB_STS_PLYHOUR != "")
      {
         ply_tim += Number(bf_sts_Usb.STUP_USB_STS_PLYHOUR) * 3600;
      }
      all_tim = Number(bf_sts_Usb.STUP_USB_STS_ALLMIN) * 60 + Number(bf_sts_Usb.STUP_USB_STS_ALLSEC);
      if(bf_sts_Usb.STUP_USB_STS_ALLHOUR != "")
      {
         all_tim += Number(bf_sts_Usb.STUP_USB_STS_ALLHOUR) * 3600;
      }
      if(ply_tim == 0)
      {
         _root.Usb_All_Mc.timebar.gotoAndStop(1);
      }
      else
      {
         _root.Usb_All_Mc.timebar.gotoAndStop(2);
         per = ply_tim / all_tim;
         if(per < 0)
         {
            _root.Usb_All_Mc.timebar.gotoAndStop(1);
         }
         else if(per > 1)
         {
            _root.Usb_All_Mc.timebar.gotoAndStop(2);
            _root.Usb_All_Mc.timebar._width = 262;
         }
         else
         {
            _root.Usb_All_Mc.timebar.gotoAndStop(2);
            _root.Usb_All_Mc.timebar._width = per * 262;
         }
      }
   }
}
function fc_com_UsbBtnColUpd()
{
   _root.usb_btn_src1 = fc_com_SkinClrScrBtnUpd(_root.usb_btn_src1,_root.Usb_All_Mc.SkinChg_tab1_mc,Number(bf_sts_Usb.STUP_USB_BTN_ABMSCR));
   _root.usb_btn_src2 = fc_com_SkinClrScrBtnUpd(_root.usb_btn_src2,_root.Usb_All_Mc.SkinChg_tab2_mc,Number(bf_sts_Usb.STUP_USB_BTN_TTLSCR));
   _root.usb_btn_src3 = fc_com_SkinClrScrBtnUpd(_root.usb_btn_src3,_root.Usb_All_Mc.SkinChg_tab3_mc,Number(bf_sts_Usb.STUP_USB_BTN_ARTSCR));
}
if(this.nCurrentDispMode == this.N_MODE_NV)
{
   this.Av_Mult_Mc._x = this.N_MULTX_NV;
   this.Usb_All_Mc._x = this.N_FULLX_NV;
}
else if(this.nCurrentDispMode == this.N_MODE_MULT)
{
   this.Av_Mult_Mc._x = this.N_MULTX_MULT;
   this.Usb_All_Mc._x = this.N_FULLX_MULT;
   _root.Av_Mult_Mc.Pat_AvDisp_132x50_Mc._x = 58;
   _root.Av_Mult_Mc.Pat_AvDisp2_132x50_Mc._x = -1000;
}
else
{
   this.Av_Mult_Mc._x = this.N_MULTX_AV;
   this.Usb_All_Mc._x = this.N_FULLX_AV;
   _root.Av_Mult_Mc.Pat_AvDisp_132x50_Mc._x = -1000;
   _root.Av_Mult_Mc.Pat_AvDisp2_132x50_Mc._x = 58;
}
_root.Av_Mult_Mc.time_mc._y = N_TIME_POS_Y;
