function fc_Usb_SkinClrBtnUpd()
{
   fc_comFirst_SkinClrBtnUpd(_root.Usb_All_Mc.SkinChg_listup_mc,Number(bf_sts_Usb.STUP_USB_BTN_LSTUP));
   fc_comFirst_SkinClrBtnUpd(_root.Usb_All_Mc.SkinChg_listdwn_mc,Number(bf_sts_Usb.STUP_USB_BTN_LSTDN));
   fc_comFirst_SkinClrScrBtnUpd(_root.Usb_All_Mc.SkinChg_tab1_mc,Number(bf_sts_Usb.STUP_USB_BTN_ABMSCR));
   fc_comFirst_SkinClrScrBtnUpd(_root.Usb_All_Mc.SkinChg_tab2_mc,Number(bf_sts_Usb.STUP_USB_BTN_TTLSCR));
   fc_comFirst_SkinClrScrBtnUpd(_root.Usb_All_Mc.SkinChg_tab3_mc,Number(bf_sts_Usb.STUP_USB_BTN_ARTSCR));
}
stop();
_root.mcAvFull = _root.Usb_All_Mc;
_root.mcAvSet = _root.Usb_Setting_Mc;
switch(Number(bf_sts_Usb.STUP_COM_DSCMOD))
{
   case M_DSC_MOD_OFF:
      fc_com_UsbDelLstHdlr();
      _root.Usb_All_Mc.gotoAndStop("MUSIC_TOP");
      fc_com_UsbSetTtlHdlr();
      scrTxtSav[0] = "";
      scrTxtSav[1] = "";
      scrTxtSav[2] = "";
      scrTxtMc[0] = _root.Usb_All_Mc.cd_text;
      scrTxtMc[1] = _root.Usb_All_Mc.track_text;
      scrTxtMc[2] = _root.Usb_All_Mc.artist_text;
      scrTxtMc[0].text = bf_sts_Usb.STUP_USB_STS_ABMTXT;
      scrTxtMc[1].text = bf_sts_Usb.STUP_USB_STS_TTLTXT;
      scrTxtMc[2].text = bf_sts_Usb.STUP_USB_STS_ARTTXT;
      fc_com_getTxtLen();
      lastscrflg = scrFlag;
      break;
   case M_DSC_MOD_LST:
      fc_com_UsbDelTtlHdlr();
      _root.Usb_All_Mc.gotoAndStop("MUSIC_LIST");
      fc_com_UsbSetLstHdlr();
}
fc_Usb_SkinClrBtnUpd();
ColorCh_mc1 = [_root.Usb_All_Mc.SkinChg_sel_mc,_root.Usb_All_Mc.SkinChg_video_mc,_root.Usb_All_Mc.SkinChg_prefence_mc,_root.Usb_All_Mc.SkinChg_lst1_mc,_root.Usb_All_Mc.SkinChg_lst2_mc,_root.Usb_All_Mc.SkinChg_lst3_mc,_root.Usb_All_Mc.SkinChg_lst4_mc,_root.Usb_All_Mc.SkinChg_lst5_mc,_root.Usb_All_Mc.SkinChg_lst6_mc,_root.Usb_All_Mc.SkinChg_listup_mc,_root.Usb_All_Mc.SkinChg_listdwn_mc,_root.Usb_All_Mc.SkinChg_tab1_mc,_root.Usb_All_Mc.SkinChg_tab2_mc,_root.Usb_All_Mc.SkinChg_tab3_mc,_root.Av_Mult_Mc.SkinChg_UsbTrkUp_mc,_root.Av_Mult_Mc.SkinChg_UsbTrkDn_mc,_root.Av_Mult_Mc.SkinChg_UsbRwdDn_mc,_root.Av_Mult_Mc.SkinChg_UsbFwdUp_mc,_root.Av_Mult_Mc.SkinChg_sound_mc];
ColorCh_mc2 = [_root.Usb_All_Mc.Pat_Bg_Mc];
ColorCh_mc9 = [_root.Usb_All_Mc.Pat_AvDisp_372x50_Mc];
ColorCh_mc10 = [_root.Usb_All_Mc.PAT_AV_DispLine_Mc];
ColorCh_mc12 = [_root.Usb_All_Mc.ind_listbase_mc];
MltBgColorCh_mc = [_root.Av_Mult_Mc.Pat_BgLeft_190x272_Mc];
MltTtlColorCh_mc = [_root.Av_Mult_Mc.Pat_AvDisp_132x50_Mc,_root.Av_Mult_Mc.Pat_AvDisp2_132x50_Mc];
SrcBgColorCh_mc = [_root.Av_Mult_Mc.btn_AvSource_mc.Pat_SrcSwBg_Mc];
if(nCurrentSkin == N_SKIN_BLUE)
{
   ColorCh_Cmd(ColorCh_mc1,ColorSet_Blue1);
   ColorCh_Cmd(ColorCh_mc2,ColorSet_Blue2);
   ColorCh_Cmd(ColorCh_mc9,ColorSet_Blue9);
   ColorCh_Cmd(ColorCh_mc10,ColorSet_Blue10);
   ColorCh_Cmd(ColorCh_mc12,ColorSet_Blue12);
   ColorCh_Cmd(MltBgColorCh_mc,ColorSet_Blue2);
   ColorCh_Cmd(MltTtlColorCh_mc,ColorSet_Blue9);
   ColorCh_Cmd(SrcBgColorCh_mc,ColorSet_Blue4);
}
else if(nCurrentSkin == N_SKIN_GREEN)
{
   ColorCh_Cmd(ColorCh_mc1,ColorSet_Green1);
   ColorCh_Cmd(ColorCh_mc2,ColorSet_Green2);
   ColorCh_Cmd(ColorCh_mc9,ColorSet_Green9);
   ColorCh_Cmd(ColorCh_mc10,ColorSet_Green10);
   ColorCh_Cmd(ColorCh_mc12,ColorSet_Green12);
   ColorCh_Cmd(MltBgColorCh_mc,ColorSet_Green2);
   ColorCh_Cmd(MltTtlColorCh_mc,ColorSet_Green9);
   ColorCh_Cmd(SrcBgColorCh_mc,ColorSet_Green4);
}
else if(nCurrentSkin == N_SKIN_AMBER)
{
   ColorCh_Cmd(ColorCh_mc1,ColorSet_Amber1);
   ColorCh_Cmd(ColorCh_mc2,ColorSet_Amber2);
   ColorCh_Cmd(ColorCh_mc9,ColorSet_Amber9);
   ColorCh_Cmd(ColorCh_mc10,ColorSet_Amber10);
   ColorCh_Cmd(ColorCh_mc12,ColorSet_Amber12);
   ColorCh_Cmd(MltBgColorCh_mc,ColorSet_Amber2);
   ColorCh_Cmd(MltTtlColorCh_mc,ColorSet_Amber9);
   ColorCh_Cmd(SrcBgColorCh_mc,ColorSet_Amber4);
}
else
{
   ColorCh_Cmd(ColorCh_mc1,ColorSet_Black);
   ColorCh_Cmd(ColorCh_mc2,ColorSet_Black);
   ColorCh_Cmd(ColorCh_mc9,ColorSet_Black);
   ColorCh_Cmd(ColorCh_mc10,ColorSet_Black);
   ColorCh_Cmd(ColorCh_mc12,ColorSet_Black);
   ColorCh_Cmd(MltBgColorCh_mc,ColorSet_Black);
   ColorCh_Cmd(MltTtlColorCh_mc,ColorSet_Black);
   ColorCh_Cmd(SrcBgColorCh_mc,ColorSet_Black);
}
fc_com_UsbUpdSts();
