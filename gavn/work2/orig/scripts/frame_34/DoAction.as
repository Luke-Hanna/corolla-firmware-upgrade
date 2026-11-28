function fc_com_UsbSetSetHdlr()
{
   _root.Usb_Setting_Mc.btn_RepeatFolder_mc.onPress = fc_btn_UsbSetRptFldPressHdlr;
   _root.Usb_Setting_Mc.btn_RepeatFolder_mc.onRelease = fc_btn_UsbSetRptFldReleaseHdlr;
   _root.Usb_Setting_Mc.btn_RepeatFolder_mc.onReleaseOutside = fc_btn_UsbSetRptFldReleaseHdlr;
   _root.Usb_Setting_Mc.btn_RepeatFolder_mc.tdn = OFF;
   _root.Usb_Setting_Mc.btn_file_mc.onPress = fc_btn_UsbSetRptFilPressHdlr;
   _root.Usb_Setting_Mc.btn_file_mc.onRelease = fc_btn_UsbSetRptFilReleaseHdlr;
   _root.Usb_Setting_Mc.btn_file_mc.onReleaseOutside = fc_btn_UsbSetRptFilReleaseHdlr;
   _root.Usb_Setting_Mc.btn_file_mc.tdn = OFF;
   _root.Usb_Setting_Mc.btn_RepeatOff_mc.onPress = fc_btn_UsbSetRptOffPressHdlr;
   _root.Usb_Setting_Mc.btn_RepeatOff_mc.onRelease = fc_btn_UsbSetRptOffReleaseHdlr;
   _root.Usb_Setting_Mc.btn_RepeatOff_mc.onReleaseOutside = fc_btn_UsbSetRptOffReleaseHdlr;
   _root.Usb_Setting_Mc.btn_RepeatOff_mc.tdn = OFF;
   _root.Usb_Setting_Mc.btn_media_mc.onPress = fc_btn_UsbSetRandAllPressHdlr;
   _root.Usb_Setting_Mc.btn_media_mc.onRelease = fc_btn_UsbSetRandAllReleaseHdlr;
   _root.Usb_Setting_Mc.btn_media_mc.onReleaseOutside = fc_btn_UsbSetRandAllReleaseHdlr;
   _root.Usb_Setting_Mc.btn_media_mc.tdn = OFF;
   _root.Usb_Setting_Mc.btn_RandomFolder_mc.onPress = fc_btn_UsbSetRandFldPressHdlr;
   _root.Usb_Setting_Mc.btn_RandomFolder_mc.onRelease = fc_btn_UsbSetRandFldReleaseHdlr;
   _root.Usb_Setting_Mc.btn_RandomFolder_mc.onReleaseOutside = fc_btn_UsbSetRandFldReleaseHdlr;
   _root.Usb_Setting_Mc.btn_RandomFolder_mc.tdn = OFF;
   _root.Usb_Setting_Mc.btn_RandomOff_mc.onPress = fc_btn_UsbSetRandOffPressHdlr;
   _root.Usb_Setting_Mc.btn_RandomOff_mc.onRelease = fc_btn_UsbSetRandOffReleaseHdlr;
   _root.Usb_Setting_Mc.btn_RandomOff_mc.onReleaseOutside = fc_btn_UsbSetRandOffReleaseHdlr;
   _root.Usb_Setting_Mc.btn_RandomOff_mc.tdn = OFF;
   _root.Usb_Setting_Mc.btn_close_mc.onPress = fc_btn_UsbSetBckPressHdlr;
   _root.Usb_Setting_Mc.btn_close_mc.onRelease = fc_btn_UsbSetBckReleaseHdlr;
   _root.Usb_Setting_Mc.btn_close_mc.onReleaseOutside = fc_btn_UsbSetBckReleaseHdlr;
   _root.Usb_Setting_Mc.btn_close_mc.tdn = OFF;
   _root.Usb_Setting_Mc.non_mc.onPress = fc_btn_NonPressHdlr;
}
function fc_com_UsbDelSetHdlr()
{
   _root.tsw_inp = null;
   delete _root.Usb_Setting_Mc.btn_RepeatFolder_mc.onPress;
   delete _root.Usb_Setting_Mc.btn_RepeatFolder_mc.onRelease;
   delete _root.Usb_Setting_Mc.btn_RepeatFolder_mc.onReleaseOutside;
   delete _root.Usb_Setting_Mc.btn_file_mc.onPress;
   delete _root.Usb_Setting_Mc.btn_file_mc.onRelease;
   delete _root.Usb_Setting_Mc.btn_file_mc.onReleaseOutside;
   delete _root.Usb_Setting_Mc.btn_RepeatOff_mc.onPress;
   delete _root.Usb_Setting_Mc.btn_RepeatOff_mc.onRelease;
   delete _root.Usb_Setting_Mc.btn_RepeatOff_mc.onReleaseOutside;
   delete _root.Usb_Setting_Mc.btn_media_mc.onPress;
   delete _root.Usb_Setting_Mc.btn_media_mc.onRelease;
   delete _root.Usb_Setting_Mc.btn_media_mc.onReleaseOutside;
   delete _root.Usb_Setting_Mc.btn_RandomFolder_mc.onPress;
   delete _root.Usb_Setting_Mc.btn_RandomFolder_mc.onRelease;
   delete _root.Usb_Setting_Mc.btn_RandomFolder_mc.onReleaseOutside;
   delete _root.Usb_Setting_Mc.btn_RandomOff_mc.onPress;
   delete _root.Usb_Setting_Mc.btn_RandomOff_mc.onRelease;
   delete _root.Usb_Setting_Mc.btn_RandomOff_mc.onReleaseOutside;
   delete _root.Usb_Setting_Mc.btn_close_mc.onPress;
   delete _root.Usb_Setting_Mc.btn_close_mc.onRelease;
   delete _root.Usb_Setting_Mc.btn_close_mc.onReleaseOutside;
   delete _root.Usb_Setting_Mc.non_mc.onPress;
}
function fc_com_UsbSetUpdSts()
{
   fc_com_SetBtn(_root.Usb_Setting_Mc.btn_RepeatFolder_mc,Number(bf_sts_UsbSet.STUP_USBSET_BTN_RPTFLD));
   fc_com_SetBtn(_root.Usb_Setting_Mc.btn_file_mc,Number(bf_sts_UsbSet.STUP_USBSET_BTN_RPTFIL));
   fc_com_SetBtn(_root.Usb_Setting_Mc.btn_RepeatOff_mc,Number(bf_sts_UsbSet.STUP_USBSET_BTN_RPTOFF));
   fc_com_SetBtn(_root.Usb_Setting_Mc.btn_media_mc,Number(bf_sts_UsbSet.STUP_USBSET_BTN_RANDALL));
   fc_com_SetBtn(_root.Usb_Setting_Mc.btn_RandomFolder_mc,Number(bf_sts_UsbSet.STUP_USBSET_BTN_RANDFLD));
   fc_com_SetBtn(_root.Usb_Setting_Mc.btn_RandomOff_mc,Number(bf_sts_UsbSet.STUP_USBSET_BTN_RANDOFF));
   fc_com_SetBtn(_root.Usb_Setting_Mc.btn_close_mc,Number(bf_sts_UsbSet.STUP_USBSET_BTN_BACK));
   _root.Usb_Setting_Mc.btn_RepeatFolder_mc.btn_text.text = bf_sts_UsbSet.STUP_USBSET_STR_BTNRPTFLD;
   _root.Usb_Setting_Mc.btn_file_mc.btn_text.text = bf_sts_UsbSet.STUP_USBSET_STR_BTNRPTFIL;
   _root.Usb_Setting_Mc.btn_RepeatOff_mc.btn_text.text = bf_sts_UsbSet.STUP_USBSET_STR_BTNRPTOFF;
   _root.Usb_Setting_Mc.btn_media_mc.btn_text.text = bf_sts_UsbSet.STUP_USBSET_STR_BTNRANDALL;
   _root.Usb_Setting_Mc.btn_RandomFolder_mc.btn_text.text = bf_sts_UsbSet.STUP_USBSET_STR_BTNRANDFLD;
   _root.Usb_Setting_Mc.btn_RandomOff_mc.btn_text.text = bf_sts_UsbSet.STUP_USBSET_STR_BTNRANDOFF;
   _root.Usb_Setting_Mc.title_text.text = bf_sts_UsbSet.STUP_USBSET_STR_TTLBAS;
   _root.Usb_Setting_Mc.repeat_text.text = bf_sts_UsbSet.STUP_USBSET_STR_DSPRPT;
   _root.Usb_Setting_Mc.random_text.text = bf_sts_UsbSet.STUP_USBSET_STR_DSPRAND;
}
_root.Av_Mult_Mc.time_mc._y = N_TIME_POS_Y;
_root.Usb_Setting_Mc._x = 0;
_root.Av_Mult_Mc._x = 0;
_root.Usb_All_Mc._x = 0;
