function fc_btn_UsbTrkUpPressHdlr()
{
   MFExt.command(BID_USB_TRACKUP);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Av_Mult_Mc.btn_UsbTrkUp_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Av_Mult_Mc.btn_UsbTrkUp_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_UsbTrkUpReleaseHdlr",null);
   _root.tsw_inp = _root.Av_Mult_Mc.btn_UsbTrkUp_mc;
}
function fc_btn_UsbTrkUpReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Av_Mult_Mc.btn_UsbTrkUp_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_UsbUpdSts();
}
function fc_btn_UsbTrkDnPressHdlr()
{
   MFExt.command(BID_USB_TRACKDOWN);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Av_Mult_Mc.btn_UsbTrkDn_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Av_Mult_Mc.btn_UsbTrkDn_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_UsbTrkDnReleaseHdlr",null);
   _root.tsw_inp = _root.Av_Mult_Mc.btn_UsbTrkDn_mc;
}
function fc_btn_UsbTrkDnReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Av_Mult_Mc.btn_UsbTrkDn_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_UsbUpdSts();
}
function fc_btn_UsbFldUpPressHdlr()
{
   MFExt.command(BID_USB_FOLDERUP);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Av_Mult_Mc.btn_UsbFwdUp_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Av_Mult_Mc.btn_UsbFwdUp_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_UsbFldUpReleaseHdlr",null);
   _root.tsw_inp = _root.Av_Mult_Mc.btn_UsbFwdUp_mc;
}
function fc_btn_UsbFldUpReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Av_Mult_Mc.btn_UsbFwdUp_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_UsbUpdSts();
}
function fc_btn_UsbFldDnPressHdlr()
{
   MFExt.command(BID_USB_FOLDERDOWN);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Av_Mult_Mc.btn_UsbRwdDn_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Av_Mult_Mc.btn_UsbRwdDn_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_UsbFldDnReleaseHdlr",null);
   _root.tsw_inp = _root.Av_Mult_Mc.btn_UsbRwdDn_mc;
}
function fc_btn_UsbFldDnReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Av_Mult_Mc.btn_UsbRwdDn_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_UsbUpdSts();
}
function fc_btn_UsbLstUpPressHdlr()
{
   MFExt.command(BID_USB_LSTUP);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Usb_All_Mc.btn_listup_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Usb_All_Mc.btn_listup_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_UsbLstUpReleaseHdlr",null);
   _root.tsw_inp = _root.Usb_All_Mc.btn_listup_mc;
}
function fc_btn_UsbLstUpReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Usb_All_Mc.btn_listup_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_UsbUpdSts();
}
function fc_btn_UsbLstDnPressHdlr()
{
   MFExt.command(BID_USB_LSTDOWN);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Usb_All_Mc.btn_listdwn_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Usb_All_Mc.btn_listdwn_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_UsbLstDnReleaseHdlr",null);
   _root.tsw_inp = _root.Usb_All_Mc.btn_listdwn_mc;
}
function fc_btn_UsbLstDnReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Usb_All_Mc.btn_listdwn_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_UsbUpdSts();
}
function fc_btn_UsbLst1PressHdlr()
{
   MFExt.command(BID_USB_LST1);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Usb_All_Mc.btn_lst1_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Usb_All_Mc.btn_lst1_mc.gotoAndStop(_global.nBtnPress);
   _root.Usb_All_Mc.btn_lst1_mc.num_txt.textColor = N_TXTCOLOR_BLACK;
   _root.Usb_All_Mc.btn_lst1_mc.list_txt.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_UsbLst1ReleaseHdlr",null);
   _root.tsw_inp = _root.Usb_All_Mc.btn_lst1_mc;
}
function fc_btn_UsbLst1ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Usb_All_Mc.btn_lst1_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_UsbUpdSts();
}
function fc_btn_UsbLst2PressHdlr()
{
   MFExt.command(BID_USB_LST2);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Usb_All_Mc.btn_lst2_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Usb_All_Mc.btn_lst2_mc.gotoAndStop(_global.nBtnPress);
   _root.Usb_All_Mc.btn_lst2_mc.num_txt.textColor = N_TXTCOLOR_BLACK;
   _root.Usb_All_Mc.btn_lst2_mc.list_txt.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_UsbLst2ReleaseHdlr",null);
   _root.tsw_inp = _root.Usb_All_Mc.btn_lst2_mc;
}
function fc_btn_UsbLst2ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Usb_All_Mc.btn_lst2_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_UsbUpdSts();
}
function fc_btn_UsbLst3PressHdlr()
{
   MFExt.command(BID_USB_LST3);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Usb_All_Mc.btn_lst3_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Usb_All_Mc.btn_lst3_mc.gotoAndStop(_global.nBtnPress);
   _root.Usb_All_Mc.btn_lst3_mc.num_txt.textColor = N_TXTCOLOR_BLACK;
   _root.Usb_All_Mc.btn_lst3_mc.list_txt.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_UsbLst3ReleaseHdlr",null);
   _root.tsw_inp = _root.Usb_All_Mc.btn_lst3_mc;
}
function fc_btn_UsbLst3ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Usb_All_Mc.btn_lst3_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_UsbUpdSts();
}
function fc_btn_UsbLst4PressHdlr()
{
   MFExt.command(BID_USB_LST4);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Usb_All_Mc.btn_lst4_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Usb_All_Mc.btn_lst4_mc.gotoAndStop(_global.nBtnPress);
   _root.Usb_All_Mc.btn_lst4_mc.num_txt.textColor = N_TXTCOLOR_BLACK;
   _root.Usb_All_Mc.btn_lst4_mc.list_txt.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_UsbLst4ReleaseHdlr",null);
   _root.tsw_inp = _root.Usb_All_Mc.btn_lst4_mc;
}
function fc_btn_UsbLst4ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Usb_All_Mc.btn_lst4_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_UsbUpdSts();
}
function fc_btn_UsbLst5PressHdlr()
{
   MFExt.command(BID_USB_LST5);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Usb_All_Mc.btn_lst5_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Usb_All_Mc.btn_lst5_mc.gotoAndStop(_global.nBtnPress);
   _root.Usb_All_Mc.btn_lst5_mc.num_txt.textColor = N_TXTCOLOR_BLACK;
   _root.Usb_All_Mc.btn_lst5_mc.list_txt.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_UsbLst5ReleaseHdlr",null);
   _root.tsw_inp = _root.Usb_All_Mc.btn_lst5_mc;
}
function fc_btn_UsbLst5ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Usb_All_Mc.btn_lst5_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_UsbUpdSts();
}
function fc_btn_UsbLst6PressHdlr()
{
   MFExt.command(BID_USB_LST6);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Usb_All_Mc.btn_lst6_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Usb_All_Mc.btn_lst6_mc.gotoAndStop(_global.nBtnPress);
   _root.Usb_All_Mc.btn_lst6_mc.num_txt.textColor = N_TXTCOLOR_BLACK;
   _root.Usb_All_Mc.btn_lst6_mc.list_txt.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_UsbLst6ReleaseHdlr",null);
   _root.tsw_inp = _root.Usb_All_Mc.btn_lst6_mc;
}
function fc_btn_UsbLst6ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Usb_All_Mc.btn_lst6_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_UsbUpdSts();
}
function fc_btn_UsbSrhPressHdlr()
{
   MFExt.command(BID_USB_SELECT);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Usb_All_Mc.btn_sel_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Usb_All_Mc.btn_sel_mc.gotoAndStop(_global.nBtnPress);
   _root.Usb_All_Mc.btn_sel_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   if(Number(bf_sts_com.STUP_COM_DSPLNG) == M_SET_LNG_POL)
   {
      _root.Usb_All_Mc.btn_sel_mc.mullan_mc.gotoAndStop(2);
   }
   else
   {
      _root.Usb_All_Mc.btn_sel_mc.mullan_mc.gotoAndStop(1);
   }
   _root.startBtnInterval(this,"fc_btn_UsbSrhReleaseHdlr",null);
   _root.tsw_inp = _root.Usb_All_Mc.btn_sel_mc;
}
function fc_btn_UsbSrhReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Usb_All_Mc.btn_sel_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_UsbUpdSts();
}
function fc_btn_UsbVdoPressHdlr()
{
   MFExt.command(BID_USB_VIDEO);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Usb_All_Mc.btn_video_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Usb_All_Mc.btn_video_mc.gotoAndStop(_global.nBtnPress);
   _root.Usb_All_Mc.btn_video_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_UsbVdoReleaseHdlr",null);
   _root.tsw_inp = _root.Usb_All_Mc.btn_video_mc;
}
function fc_btn_UsbVdoReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Usb_All_Mc.btn_video_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_UsbUpdSts();
}
function fc_btn_UsbSetPressHdlr()
{
   MFExt.command(BID_USB_PREFRENCE);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Usb_All_Mc.btn_prefence_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Usb_All_Mc.btn_prefence_mc.gotoAndStop(_global.nBtnPress);
   _root.Usb_All_Mc.btn_prefence_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_UsbSetReleaseHdlr",null);
   _root.tsw_inp = _root.Usb_All_Mc.btn_prefence_mc;
}
function fc_btn_UsbSetReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Usb_All_Mc.btn_prefence_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_UsbUpdSts();
}
function fc_btn_UsbAbmScrPressHdlr()
{
   if(Number(bf_sts_Usb.STUP_USB_BTN_ABMSCR) < DRW_STRATR_LNML)
   {
      MFExt.command(BID_USB_ALBUMRIGHT,0);
   }
   else
   {
      MFExt.command(BID_USB_ALBUMLEFT,0);
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Usb_All_Mc.btn_tab1_mc.tdn == ON)
   {
      return undefined;
   }
   if(Number(bf_sts_Usb.STUP_USB_BTN_ABMSCR) < DRW_STRATR_LNML)
   {
      _root.Usb_All_Mc.fc_mcp_Tab1ChgCol(3);
   }
   else
   {
      _root.Usb_All_Mc.fc_mcp_Tab1ChgCol(7);
   }
   _root.startBtnInterval(this,"fc_btn_UsbAbmScrReleaseHdlr",null);
   _root.tsw_inp = _root.Usb_All_Mc.btn_tab1_mc;
}
function fc_btn_UsbAbmScrReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Usb_All_Mc.btn_tab1_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_UsbUpdSts();
}
function fc_btn_UsbTtlScrPressHdlr()
{
   if(Number(bf_sts_Usb.STUP_USB_BTN_TTLSCR) < DRW_STRATR_LNML)
   {
      MFExt.command(BID_USB_TITLERIGHT,0);
   }
   else
   {
      MFExt.command(BID_USB_TITLELEFT,0);
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Usb_All_Mc.btn_tab2_mc.tdn == ON)
   {
      return undefined;
   }
   if(Number(bf_sts_Usb.STUP_USB_BTN_TTLSCR) < DRW_STRATR_LNML)
   {
      _root.Usb_All_Mc.fc_mcp_Tab2ChgCol(3);
   }
   else
   {
      _root.Usb_All_Mc.fc_mcp_Tab2ChgCol(7);
   }
   _root.startBtnInterval(this,"fc_btn_UsbTtlScrReleaseHdlr",null);
   _root.tsw_inp = _root.Usb_All_Mc.btn_tab2_mc;
}
function fc_btn_UsbTtlScrReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Usb_All_Mc.btn_tab2_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_UsbUpdSts();
}
function fc_btn_UsbArtScrPressHdlr()
{
   if(Number(bf_sts_Usb.STUP_USB_BTN_ARTSCR) < DRW_STRATR_LNML)
   {
      MFExt.command(BID_USB_ARTISTRIGHT,0);
   }
   else
   {
      MFExt.command(BID_USB_ARTISTLEFT,0);
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Usb_All_Mc.btn_tab3_mc.tdn == ON)
   {
      return undefined;
   }
   if(Number(bf_sts_Usb.STUP_USB_BTN_ARTSCR) < DRW_STRATR_LNML)
   {
      _root.Usb_All_Mc.fc_mcp_Tab3ChgCol(3);
   }
   else
   {
      _root.Usb_All_Mc.fc_mcp_Tab3ChgCol(7);
   }
   _root.startBtnInterval(this,"fc_btn_UsbArtScrReleaseHdlr",null);
   _root.tsw_inp = _root.Usb_All_Mc.btn_tab3_mc;
}
function fc_btn_UsbArtScrReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Usb_All_Mc.btn_tab3_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_UsbUpdSts();
}
function fc_btn_UsbBckPressHdlr()
{
   MFExt.command(BID_USB_BACK);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Usb_All_Mc.btn_back_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Usb_All_Mc.btn_back_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_UsbBckReleaseHdlr",null);
   _root.tsw_inp = _root.Usb_All_Mc.btn_back_mc;
}
function fc_btn_UsbBckReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Usb_All_Mc.btn_back_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_UsbUpdSts();
}
function fc_btn_UsbSbrPressHdlr()
{
   MFExt.command(BID_USB_SCROLLBAR);
}
