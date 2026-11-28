function fc_com_HfTelSetHdlr()
{
   _root.Av_Mult_Mc.btn_onHook_mc.onPress = fc_btn_HfpMulOnHookBtnPressHdlr;
   _root.Av_Mult_Mc.btn_onHook_mc.onRelease = _root.Av_Mult_Mc.btn_onHook_mc.onReleaseOutside = fc_btn_HfpMulOnHookBtnReleaseHdlr;
   _root.Av_Mult_Mc.btn_offHook_mc.onPress = fc_btn_HfpHookBtnPressHdlr;
   _root.Av_Mult_Mc.btn_offHook_mc.onRelease = _root.Av_Mult_Mc.btn_offHook_mc.onReleaseOutside = fc_btn_HfpHookBtnReleaseHdlr;
   _root.Av_Mult_Mc.btn_micLevel_mc.onPress = fc_btn_HfpMulMicLevBtnPressHdlr;
   _root.Av_Mult_Mc.btn_micLevel_mc.onRelease = _root.Av_Mult_Mc.btn_micLevel_mc.onReleaseOutside = fc_btn_HfpMulMicLevBtnReleaseHdlr;
   switch(Number(bf_sts_HfTel.STUP_HFTEL_STS_MOD))
   {
      case DRW_BLTEL_MOD_MICLEV:
         fc_com_HfTelMicSetHdlr();
         return;
      case DRW_BLTEL_MOD_COMMIN:
      case DRW_BLTEL_MOD_COMMOUT:
      case DRW_BLTEL_MOD_CALL:
      case DRW_BLTEL_MOD_RECV:
         fc_com_HfTelCalSetHdlr();
         return;
      case DRW_BLTEL_MOD_TONE:
         fc_com_HfTelTonSetHdlr();
         return;
      default:
         return;
   }
}
function fc_com_HfTelCalSetHdlr()
{
   _root.All_HfTel_Mc.btn_transfer_mc.onPress = fc_btn_HfpTransferBtnPressHdlr;
   _root.All_HfTel_Mc.btn_transfer_mc.onRelease = _root.All_HfTel_Mc.btn_transfer_mc.onReleaseOutside = fc_btn_HfpTransferBtnReleaseHdlr;
   _root.All_HfTel_Mc.btn_dialTone_mc.onPress = fc_btn_HfpDialToneBtnPressHdlr;
   _root.All_HfTel_Mc.btn_dialTone_mc.onRelease = _root.All_HfTel_Mc.btn_dialTone_mc.onReleaseOutside = fc_btn_HfpDialToneBtnReleaseHdlr;
}
function fc_com_HfTelMicSetHdlr()
{
   _root.All_HfTel_Mc.btn_VolPlus_mc.onPress = fc_btn_HfpMicLevUpPressHdlr;
   _root.All_HfTel_Mc.btn_VolPlus_mc.onRelease = _root.All_HfTel_Mc.btn_VolPlus_mc.onReleaseOutside = fc_btn_HfpMicLevUpReleaseHdlr;
   _root.All_HfTel_Mc.btn_VolMin_mc.onPress = fc_btn_HfpMicLevDnPressHdlr;
   _root.All_HfTel_Mc.btn_VolMin_mc.onRelease = _root.All_HfTel_Mc.btn_VolMin_mc.onReleaseOutside = fc_btn_HfpMicLevDnReleaseHdlr;
   _root.All_HfTel_Mc.btn_back_mc.onPress = fc_btn_HfpSpdDialBackBtnPressHdlr;
   _root.All_HfTel_Mc.btn_back_mc.onRelease = _root.All_HfTel_Mc.btn_back_mc.onReleaseOutside = fc_btn_HfpSpdDialBackBtnReleaseHdlr;
}
function fc_com_HfTelTonSetHdlr()
{
   _root.All_HfTel_Mc.btn_back_mc.onPress = fc_btn_HfpSpdDialBackBtnPressHdlr;
   _root.All_HfTel_Mc.btn_back_mc.onRelease = _root.All_HfTel_Mc.btn_back_mc.onReleaseOutside = fc_btn_HfpSpdDialBackBtnReleaseHdlr;
   _root.All_HfTel_Mc.btn_clear_mc.onPress = fc_btn_HfpDialClearBtnPressHdlr;
   _root.All_HfTel_Mc.btn_clear_mc.onRelease = _root.All_HfTel_Mc.btn_clear_mc.onReleaseOutside = fc_btn_HfpDialClearBtnReleaseHdlr;
   _root.All_HfTel_Mc.btn_send_mc.onPress = fc_btn_HfpDialSendBtnPressHdlr;
   _root.All_HfTel_Mc.btn_send_mc.onRelease = _root.All_HfTel_Mc.btn_send_mc.onReleaseOutside = fc_btn_HfpSpdDialSendBtnReleaseHdlr;
   _root.All_HfTel_Mc.btn_exit_mc.onPress = fc_btn_HfpDialExitBtnPressHdlr;
   _root.All_HfTel_Mc.btn_exit_mc.onRelease = _root.All_HfTel_Mc.btn_exit_mc.onReleaseOutside = fc_btn_HfpSpdDialExitBtnReleaseHdlr;
   _root.Av_Mult_Mc.btn_onHook_mc.onPress = fc_btn_HfpMulOnHookBtnPressHdlr;
   _root.Av_Mult_Mc.btn_onHook_mc.onRelease = _root.Av_Mult_Mc.btn_onHook_mc.onReleaseOutside = fc_btn_HfpMulOnHookBtnReleaseHdlr;
   _root.Av_Mult_Mc.btn_micLevel_mc.onPress = fc_btn_HfpMulMicLevBtnPressHdlr;
   _root.Av_Mult_Mc.btn_micLevel_mc.onRelease = _root.Av_Mult_Mc.btn_micLevel_mc.onReleaseOutside = fc_btn_HfpMulMicLevBtnReleaseHdlr;
   _root.All_HfTel_Mc.tab_dial_mc.btn_key0_mc.onPress = fc_btn_HfpDialKey0BtnPressHdlr;
   _root.All_HfTel_Mc.tab_dial_mc.btn_key0_mc.onRelease = _root.All_HfTel_Mc.tab_dial_mc.btn_key0_mc.onReleaseOutside = fc_btn_HfpDialKey0BtnReleaseHdlr;
   _root.All_HfTel_Mc.tab_dial_mc.btn_key1_mc.onPress = fc_btn_HfpDialKey1BtnPressHdlr;
   _root.All_HfTel_Mc.tab_dial_mc.btn_key1_mc.onRelease = _root.All_HfTel_Mc.tab_dial_mc.btn_key1_mc.onReleaseOutside = fc_btn_HfpDialKey1BtnReleaseHdlr;
   _root.All_HfTel_Mc.tab_dial_mc.btn_key2_mc.onPress = fc_btn_HfpDialKey2BtnPressHdlr;
   _root.All_HfTel_Mc.tab_dial_mc.btn_key2_mc.onRelease = _root.All_HfTel_Mc.tab_dial_mc.btn_key2_mc.onReleaseOutside = fc_btn_HfpDialKey2BtnReleaseHdlr;
   _root.All_HfTel_Mc.tab_dial_mc.btn_key3_mc.onPress = fc_btn_HfpDialKey3BtnPressHdlr;
   _root.All_HfTel_Mc.tab_dial_mc.btn_key3_mc.onRelease = _root.All_HfTel_Mc.tab_dial_mc.btn_key3_mc.onReleaseOutside = fc_btn_HfpDialKey3BtnReleaseHdlr;
   _root.All_HfTel_Mc.tab_dial_mc.btn_key4_mc.onPress = fc_btn_HfpDialKey4BtnPressHdlr;
   _root.All_HfTel_Mc.tab_dial_mc.btn_key4_mc.onRelease = _root.All_HfTel_Mc.tab_dial_mc.btn_key4_mc.onReleaseOutside = fc_btn_HfpDialKey4BtnReleaseHdlr;
   _root.All_HfTel_Mc.tab_dial_mc.btn_key5_mc.onPress = fc_btn_HfpDialKey5BtnPressHdlr;
   _root.All_HfTel_Mc.tab_dial_mc.btn_key5_mc.onRelease = _root.All_HfTel_Mc.tab_dial_mc.btn_key5_mc.onReleaseOutside = fc_btn_HfpDialKey5BtnReleaseHdlr;
   _root.All_HfTel_Mc.tab_dial_mc.btn_key6_mc.onPress = fc_btn_HfpDialKey6BtnPressHdlr;
   _root.All_HfTel_Mc.tab_dial_mc.btn_key6_mc.onRelease = _root.All_HfTel_Mc.tab_dial_mc.btn_key6_mc.onReleaseOutside = fc_btn_HfpDialKey6BtnReleaseHdlr;
   _root.All_HfTel_Mc.tab_dial_mc.btn_key7_mc.onPress = fc_btn_HfpDialKey7BtnPressHdlr;
   _root.All_HfTel_Mc.tab_dial_mc.btn_key7_mc.onRelease = _root.All_HfTel_Mc.tab_dial_mc.btn_key7_mc.onReleaseOutside = fc_btn_HfpDialKey7BtnReleaseHdlr;
   _root.All_HfTel_Mc.tab_dial_mc.btn_key8_mc.onPress = fc_btn_HfpDialKey8BtnPressHdlr;
   _root.All_HfTel_Mc.tab_dial_mc.btn_key8_mc.onRelease = _root.All_HfTel_Mc.tab_dial_mc.btn_key8_mc.onReleaseOutside = fc_btn_HfpDialKey8BtnReleaseHdlr;
   _root.All_HfTel_Mc.tab_dial_mc.btn_key9_mc.onPress = fc_btn_HfpDialKey9BtnPressHdlr;
   _root.All_HfTel_Mc.tab_dial_mc.btn_key9_mc.onRelease = _root.All_HfTel_Mc.tab_dial_mc.btn_key9_mc.onReleaseOutside = fc_btn_HfpDialKey9BtnReleaseHdlr;
   _root.All_HfTel_Mc.tab_dial_mc.btn_keyStar_mc.onPress = fc_btn_HfpDialKeyStarBtnPressHdlr;
   _root.All_HfTel_Mc.tab_dial_mc.btn_keyStar_mc.onRelease = _root.All_HfTel_Mc.tab_dial_mc.btn_keyStar_mc.onReleaseOutside = fc_btn_HfpDialKeyStarBtnReleaseHdlr;
   _root.All_HfTel_Mc.tab_dial_mc.btn_keyPnd_mc.onPress = fc_btn_HfpDialKeyPndBtnPressHdlr;
   _root.All_HfTel_Mc.tab_dial_mc.btn_keyPnd_mc.onRelease = _root.All_HfTel_Mc.tab_dial_mc.btn_keyPnd_mc.onReleaseOutside = fc_btn_HfpDialKeyPndBtnReleaseHdlr;
}
function fc_com_HfTelDelHdlr()
{
   delete _root.Av_Mult_Mc.btn_onHook_mc.onPress;
   delete _root.Av_Mult_Mc.btn_onHook_mc.onRelease;
   delete _root.Av_Mult_Mc.btn_onHook_mc.onReleaseOutside;
   delete _root.Av_Mult_Mc.btn_offHook_mc.onPress;
   delete _root.Av_Mult_Mc.btn_offHook_mc.onRelease;
   delete _root.Av_Mult_Mc.btn_offHook_mc.onReleaseOutside;
   delete _root.Av_Mult_Mc.btn_micLevel_mc.onPress;
   delete _root.Av_Mult_Mc.btn_micLevel_mc.onRelease;
   delete _root.Av_Mult_Mc.btn_micLevel_mc.onReleaseOutside;
   switch(Number(bf_sts_HfTel.STUP_HFTEL_STS_MOD))
   {
      case DRW_BLTEL_MOD_MICLEV:
         fc_com_HfTelMicDelHdlr();
         return;
      case DRW_BLTEL_MOD_COMMIN:
      case DRW_BLTEL_MOD_COMMOUT:
      case DRW_BLTEL_MOD_CALL:
      case DRW_BLTEL_MOD_RECV:
         fc_com_HfTelCalDelHdlr();
         return;
      case DRW_BLTEL_MOD_TONE:
         fc_com_HfTelTonDelHdlr();
         return;
      default:
         return;
   }
}
function fc_com_HfTelCalDelHdlr()
{
   delete _root.All_HfTel_Mc.btn_transfer_mc.onPress;
   delete _root.All_HfTel_Mc.btn_transfer_mc.onRelease;
   delete _root.All_HfTel_Mc.btn_transfer_mc.onReleaseOutside;
   delete _root.All_HfTel_Mc.btn_dialTone_mc.onPress;
   delete _root.All_HfTel_Mc.btn_dialTone_mc.onRelease;
   delete _root.All_HfTel_Mc.btn_dialTone_mc.onReleaseOutside;
}
function fc_com_HfTelMicDelHdlr()
{
   delete _root.All_HfTel_Mc.btn_VolPlus_mc.onPress;
   delete _root.All_HfTel_Mc.btn_VolPlus_mc.onRelease;
   delete _root.All_HfTel_Mc.btn_VolPlus_mc.onReleaseOutside;
   delete _root.All_HfTel_Mc.btn_VolMin_mc.onPress;
   delete _root.All_HfTel_Mc.btn_VolMin_mc.onRelease;
   delete _root.All_HfTel_Mc.btn_VolMin_mc.onReleaseOutside;
   delete _root.bf_sts_HfTel.btn_back_mc.onPress;
   delete _root.bf_sts_HfTel.btn_back_mc.onRelease;
   delete _root.bf_sts_HfTel.btn_back_mc.onReleaseOutside;
}
function fc_com_HfTelTonDelHdlr()
{
   delete _root.bf_sts_HfTel.btn_back_mc.onPress;
   delete _root.bf_sts_HfTel.btn_back_mc.onRelease;
   delete _root.bf_sts_HfTel.btn_back_mc.onReleaseOutside;
   delete _root.bf_sts_HfTel.btn_clear_mc.onPress;
   delete _root.bf_sts_HfTel.btn_clear_mc.onRelease;
   delete _root.bf_sts_HfTel.btn_clear_mc.onReleaseOutside;
   delete _root.bf_sts_HfTel.btn_send_mc.onPress;
   delete _root.bf_sts_HfTel.btn_send_mc.onRelease;
   delete _root.bf_sts_HfTel.btn_send_mc.onReleaseOutside;
   delete _root.bf_sts_HfTel.btn_exit_mc.onPress;
   delete _root.bf_sts_HfTel.btn_exit_mc.onRelease;
   delete _root.bf_sts_HfTel.btn_exit_mc.onReleaseOutside;
   delete _root.Av_Mult_Mc.btn_onHook_mc.onPress;
   delete _root.Av_Mult_Mc.btn_onHook_mc.onRelease;
   delete _root.Av_Mult_Mc.btn_onHook_mc.onReleaseOutside;
   delete _root.Av_Mult_Mc.btn_micLevel_mc.onPress;
   delete _root.Av_Mult_Mc.btn_micLevel_mc.onRelease;
   delete _root.Av_Mult_Mc.btn_micLevel_mc.onReleaseOutside;
   delete _root.bf_sts_HfTel.tab_dial_mc.btn_key0_mc.onPress;
   delete _root.bf_sts_HfTel.tab_dial_mc.btn_key0_mc.onRelease;
   delete _root.bf_sts_HfTel.tab_dial_mc.btn_key0_mc.onReleaseOutside;
   delete _root.bf_sts_HfTel.tab_dial_mc.btn_key1_mc.onPress;
   delete _root.bf_sts_HfTel.tab_dial_mc.btn_key1_mc.onRelease;
   delete _root.bf_sts_HfTel.tab_dial_mc.btn_key1_mc.onReleaseOutside;
   delete _root.bf_sts_HfTel.tab_dial_mc.btn_key2_mc.onPress;
   delete _root.bf_sts_HfTel.tab_dial_mc.btn_key2_mc.onRelease;
   delete _root.bf_sts_HfTel.tab_dial_mc.btn_key2_mc.onReleaseOutside;
   delete _root.bf_sts_HfTel.tab_dial_mc.btn_key3_mc.onPress;
   delete _root.bf_sts_HfTel.tab_dial_mc.btn_key3_mc.onRelease;
   delete _root.bf_sts_HfTel.tab_dial_mc.btn_key3_mc.onReleaseOutside;
   delete _root.bf_sts_HfTel.tab_dial_mc.btn_key4_mc.onPress;
   delete _root.bf_sts_HfTel.tab_dial_mc.btn_key4_mc.onRelease;
   delete _root.bf_sts_HfTel.tab_dial_mc.btn_key4_mc.onReleaseOutside;
   delete _root.bf_sts_HfTel.tab_dial_mc.btn_key5_mc.onPress;
   delete _root.bf_sts_HfTel.tab_dial_mc.btn_key5_mc.onRelease;
   delete _root.bf_sts_HfTel.tab_dial_mc.btn_key5_mc.onReleaseOutside;
   delete _root.bf_sts_HfTel.tab_dial_mc.btn_key6_mc.onPress;
   delete _root.bf_sts_HfTel.tab_dial_mc.btn_key6_mc.onRelease;
   delete _root.bf_sts_HfTel.tab_dial_mc.btn_key6_mc.onReleaseOutside;
   delete _root.bf_sts_HfTel.tab_dial_mc.btn_key7_mc.onPress;
   delete _root.bf_sts_HfTel.tab_dial_mc.btn_key7_mc.onRelease;
   delete _root.bf_sts_HfTel.tab_dial_mc.btn_key7_mc.onReleaseOutside;
   delete _root.bf_sts_HfTel.tab_dial_mc.btn_key8_mc.onPress;
   delete _root.bf_sts_HfTel.tab_dial_mc.btn_key8_mc.onRelease;
   delete _root.bf_sts_HfTel.tab_dial_mc.btn_key8_mc.onReleaseOutside;
   delete _root.bf_sts_HfTel.tab_dial_mc.btn_key9_mc.onPress;
   delete _root.bf_sts_HfTel.tab_dial_mc.btn_key9_mc.onRelease;
   delete _root.bf_sts_HfTel.tab_dial_mc.btn_key9_mc.onReleaseOutside;
   delete _root.bf_sts_HfTel.tab_dial_mc.btn_keyStar_mc.onPress;
   delete _root.bf_sts_HfTel.tab_dial_mc.btn_keyStar_mc.onRelease;
   delete _root.bf_sts_HfTel.tab_dial_mc.btn_keyStar_mc.onReleaseOutside;
   delete _root.bf_sts_HfTel.tab_dial_mc.btn_keyPnd_mc.onPress;
   delete _root.bf_sts_HfTel.tab_dial_mc.btn_keyPnd_mc.onRelease;
   delete _root.bf_sts_HfTel.tab_dial_mc.btn_keyPnd_mc.onReleaseOutside;
}
function fc_com_HfTelUpdBtn()
{
   fc_com_SetBtn(_root.Av_Mult_Mc.btn_onHook_mc,Number(bf_sts_HfTel.STUP_HFTEL_BTN_ONHK));
   switch(Number(bf_sts_HfTel.STUP_HFTEL_STS_MOD))
   {
      case DRW_BLTEL_MOD_MICLEV:
         fc_com_HfTelMicUpdBtn();
         break;
      case DRW_BLTEL_MOD_COMMIN:
      case DRW_BLTEL_MOD_COMMOUT:
      case DRW_BLTEL_MOD_CALL:
      case DRW_BLTEL_MOD_RECV:
         fc_com_HfTelCalUpdBtn();
         break;
      case DRW_BLTEL_MOD_TONE:
         fc_com_HfTelTonUpdBtn();
   }
   fc_com_HfTelBtnColUpd();
}
function fc_com_HfTelBtnColUpd()
{
   _root.hftel_btn_onhk = fc_com_SkinClrBtnUpd(_root.hftel_btn_onhk,_root.Av_Mult_Mc.SkinChg_onHook_mc,Number(bf_sts_HfTel.STUP_HFTEL_BTN_ONHK));
   _root.hftel_btn_offhk = fc_com_SkinClrBtnUpd(_root.hftel_btn_offhk,_root.Av_Mult_Mc.SkinChg_offHook_mc,Number(bf_sts_HfTel.STUP_HFTEL_BTN_OFFHK));
   _root.hftel_btn_mic = fc_com_SkinClrBtnUpd(_root.hftel_btn_mic,_root.Av_Mult_Mc.SkinChg_micLevel_mc,Number(bf_sts_HfTel.STUP_HFTEL_BTN_MICLV));
   _root.hftel_btn_tra = fc_com_SkinClrBtnUpd(_root.hftel_btn_tra,_root.All_HfTel_Mc.SkinChg_transfer_mc,Number(bf_sts_HfTel.STUP_HFTEL_BTN_TRN));
   _root.hftel_btn_ton = fc_com_SkinClrBtnUpd(_root.hftel_btn_ton,_root.All_HfTel_Mc.SkinChg_dialTone_mc,Number(bf_sts_HfTel.STUP_HFTEL_BTN_TONE));
}
function fc_com_HfTelCalUpdBtn()
{
   fc_com_SetBtn(_root.Av_Mult_Mc.btn_micLevel_mc,Number(bf_sts_HfTel.STUP_HFTEL_BTN_MICLV));
   fc_com_SetBtn(_root.Av_Mult_Mc.btn_offHook_mc,Number(bf_sts_HfTel.STUP_HFTEL_BTN_OFFHK));
   fc_com_SetBtn(_root.All_HfTel_Mc.btn_transfer_mc,Number(bf_sts_HfTel.STUP_HFTEL_BTN_TRN));
   fc_com_SetBtn(_root.All_HfTel_Mc.btn_dialTone_mc,Number(bf_sts_HfTel.STUP_HFTEL_BTN_TONE));
}
function fc_com_HfTelMicUpdBtn()
{
   fc_com_SetBtn(_root.Av_Mult_Mc.btn_micLevel_mc,Number(bf_sts_HfTel.STUP_HFTEL_BTN_MICLV));
   fc_com_SetBtn(_root.Av_Mult_Mc.btn_offHook_mc,Number(bf_sts_HfTel.STUP_HFTEL_BTN_OFFHK));
   fc_com_SetBtn(_root.All_HfTel_Mc.btn_VolMin_mc,Number(bf_sts_HfTel.STUP_HFTEL_BTN_LVDN));
   fc_com_SetBtn(_root.All_HfTel_Mc.btn_VolPlus_mc,Number(bf_sts_HfTel.STUP_HFTEL_BTN_LVUP));
   fc_com_SetBtn(_root.All_HfTel_Mc.btn_back_mc,Number(bf_sts_HfTel.STUP_HFTEL_BTN_BACK));
}
function fc_com_HfTelTonUpdBtn()
{
   fc_com_SetBtn(_root.Av_Mult_Mc.btn_micLevel_mc,Number(bf_sts_HfTel.STUP_HFTEL_BTN_MICLV));
   fc_com_SetBtn(_root.Av_Mult_Mc.btn_offHook_mc,Number(bf_sts_HfTel.STUP_HFTEL_BTN_OFFHK));
   fc_com_SetBtn(_root.All_HfTel_Mc.btn_send_mc,Number(bf_sts_HfTel.STUP_HFTEL_BTN_SEND));
   fc_com_SetBtn(_root.All_HfTel_Mc.btn_exit_mc,Number(bf_sts_HfTel.STUP_HFTEL_BTN_EXIT));
   fc_com_SetBtn(_root.All_HfTel_Mc.tab_dial_mc.btn_key0_mc,Number(bf_sts_HfTel.STUP_HFTEL_BTN_TEN));
   fc_com_SetBtn(_root.All_HfTel_Mc.tab_dial_mc.btn_key1_mc,Number(bf_sts_HfTel.STUP_HFTEL_BTN_TEN));
   fc_com_SetBtn(_root.All_HfTel_Mc.tab_dial_mc.btn_key2_mc,Number(bf_sts_HfTel.STUP_HFTEL_BTN_TEN));
   fc_com_SetBtn(_root.All_HfTel_Mc.tab_dial_mc.btn_key3_mc,Number(bf_sts_HfTel.STUP_HFTEL_BTN_TEN));
   fc_com_SetBtn(_root.All_HfTel_Mc.tab_dial_mc.btn_key4_mc,Number(bf_sts_HfTel.STUP_HFTEL_BTN_TEN));
   fc_com_SetBtn(_root.All_HfTel_Mc.tab_dial_mc.btn_key5_mc,Number(bf_sts_HfTel.STUP_HFTEL_BTN_TEN));
   fc_com_SetBtn(_root.All_HfTel_Mc.tab_dial_mc.btn_key6_mc,Number(bf_sts_HfTel.STUP_HFTEL_BTN_TEN));
   fc_com_SetBtn(_root.All_HfTel_Mc.tab_dial_mc.btn_key7_mc,Number(bf_sts_HfTel.STUP_HFTEL_BTN_TEN));
   fc_com_SetBtn(_root.All_HfTel_Mc.tab_dial_mc.btn_key8_mc,Number(bf_sts_HfTel.STUP_HFTEL_BTN_TEN));
   fc_com_SetBtn(_root.All_HfTel_Mc.tab_dial_mc.btn_key9_mc,Number(bf_sts_HfTel.STUP_HFTEL_BTN_TEN));
   fc_com_SetBtn(_root.All_HfTel_Mc.tab_dial_mc.btn_keyStar_mc,Number(bf_sts_HfTel.STUP_HFTEL_BTN_TEN));
   fc_com_SetBtn(_root.All_HfTel_Mc.tab_dial_mc.btn_keyPnd_mc,Number(bf_sts_HfTel.STUP_HFTEL_BTN_TEN));
   fc_com_SetBtn(_root.All_HfTel_Mc.btn_back_mc,Number(bf_sts_HfTel.STUP_HFTEL_BTN_BACK));
}
function fc_com_HfTelUpdSts()
{
   _root.All_HfTel_Mc.fc_mcp_HfTelAllUpdSts(bf_sts_HfTel.STUP_HFTEL_STS_TTL,bf_sts_HfTel.STUP_HFTEL_STS_TELNAME,bf_sts_HfTel.STUP_HFTEL_STS_HOUR,bf_sts_HfTel.STUP_HFTEL_STS_MIN,bf_sts_HfTel.STUP_HFTEL_STS_SEC,bf_sts_HfTel.STUP_HFTEL_STS_KIND,bf_sts_HfTel.STUP_HFTEL_STS_ICON,bf_sts_HfTel.STUP_HFTEL_STS_NAME,bf_sts_HfTel.STUP_HFTEL_STS_NUM,Number(bf_sts_HfTel.STUP_HFTEL_STS_ATRTIM));
   _root.Av_Mult_Mc.fc_mcp_HfpMultUpdSts(Number(bf_sts_HfTel.STUP_HFTEL_STS_ANT),Number(bf_sts_HfTel.STUP_HFTEL_STS_BLT),Number(bf_sts_HfTel.STUP_HFTEL_STS_BAT),Number(bf_sts_HfTel.STUP_HFTEL_STS_RMA));
   switch(Number(bf_sts_HfTel.STUP_HFTEL_STS_MOD))
   {
      case DRW_BLTEL_MOD_MICLEV:
         fc_com_HfTelMicUpdSts();
         fc_com_HfTelCalSts();
         break;
      case DRW_BLTEL_MOD_COMMIN:
      case DRW_BLTEL_MOD_COMMOUT:
      case DRW_BLTEL_MOD_CALL:
      case DRW_BLTEL_MOD_RECV:
         fc_com_HfTelCalSts();
         break;
      case DRW_BLTEL_MOD_TONE:
         fc_com_HfTelTonUpdSts();
         fc_com_HfTelCalSts();
   }
   fc_com_HfpTelUpdStsStr();
   if(_root.ons == ON)
   {
      fc_com_OnsSetStsBthf();
   }
}
function fc_com_HfTelMicUpdSts()
{
   _root.All_HfTel_Mc.volInd_mc.gotoAndStop(Number(bf_sts_HfTel.STUP_HFTEL_STS_MIC) + 1);
   if(Number(bf_sts_HfTel.STUP_HFTEL_STS_MIC) > 5)
   {
      _root.All_HfTel_Mc.vol_mark.text = "+";
      _root.All_HfTel_Mc.vol_num.text = Number(bf_sts_HfTel.STUP_HFTEL_STS_MIC - 5);
   }
   else if(Number(bf_sts_HfTel.STUP_HFTEL_STS_MIC) == 5)
   {
      _root.All_HfTel_Mc.vol_mark.text = "";
      _root.All_HfTel_Mc.vol_num.text = "0";
   }
   else
   {
      _root.All_HfTel_Mc.vol_mark.text = "-";
      switch(Number(bf_sts_HfTel.STUP_HFTEL_STS_MIC))
      {
         case 0:
            _root.All_HfTel_Mc.vol_num.text = "5";
            break;
         case 1:
            _root.All_HfTel_Mc.vol_num.text = "4";
            break;
         case 2:
            _root.All_HfTel_Mc.vol_num.text = "3";
            break;
         case 3:
            _root.All_HfTel_Mc.vol_num.text = "2";
            break;
         case 4:
            _root.All_HfTel_Mc.vol_num.text = "1";
            break;
         default:
            _root.All_HfTel_Mc.vol_num.text = "";
      }
   }
   _root.All_HfTel_Mc.micLevel_text.text = bf_sts_HfTel.STUP_HFTEL_STR_MICLEV + ":";
}
function fc_com_HfTelCalSts()
{
   if(this.nCurrentDispMode == this.N_MODE_MULT)
   {
      _root.Av_Mult_Mc.status_text.text = bf_sts_HfTel.STUP_HFTEL_STS_SPLTTL1;
      _root.Av_Mult_Mc.status_text1.text = bf_sts_HfTel.STUP_HFTEL_STS_SPLTTL2;
      _root.Av_Mult_Mc.status_text2.text = bf_sts_HfTel.STUP_HFTEL_STS_SPLTTL3;
      _root.Av_Mult_Mc.phoneKind_text.text = bf_sts_HfTel.STUP_HFTEL_STS_KIND;
      if(Number(bf_sts_HfTel.STUP_HFTEL_STS_NAMEATR) == DRW_STSATR_OFF)
      {
         _root.Av_Mult_Mc.PhoneName_text.text = bf_sts_HfTel.STUP_HFTEL_STS_NAME;
      }
      else
      {
         _root.Av_Mult_Mc.PhoneName_text.text = bf_sts_HfTel.STUP_HFTEL_STS_NUM;
      }
      _root.Av_Mult_Mc.phoneIcon_mc.gotoAndStop(Number(bf_sts_HfTel.STUP_HFTEL_STS_ICON) + 1);
   }
   else
   {
      _root.Av_Mult_Mc.status_text.text = "";
      _root.Av_Mult_Mc.status_text1.text = "";
      _root.Av_Mult_Mc.status_text2.text = "";
      _root.Av_Mult_Mc.phoneKind_text.text = "";
      _root.Av_Mult_Mc.PhoneName_text.text = "";
      _root.Av_Mult_Mc.phoneIcon_mc.gotoAndStop(1);
   }
}
function fc_com_HfTelTonUpdSts()
{
   _root.All_HfTel_Mc.phoneNum_text.text = bf_sts_HfTel.STUP_HFTEL_STS_INP;
}
function fc_com_HfpTelUpdStsStr()
{
   _root.All_HfTel_Mc.btn_transfer_mc.btn_text.text = bf_sts_HfTel.STUP_HFTEL_STR_TRN;
   _root.All_HfTel_Mc.btn_dialTone_mc.btn_text.text = bf_sts_HfTel.STUP_HFTEL_STR_TONE;
   _root.Av_Mult_Mc.btn_micLevel_mc.btn_text.text = bf_sts_HfTel.STUP_HFTEL_STR_MICLEV;
   _root.All_HfTel_Mc.Dialing_text.text = bf_sts_HfTel.STUP_HFTEL_STS_TTL;
   _root.All_HfTel_Mc.name_text.text = bf_sts_HfTel.STUP_HFTEL_STS_NAME;
   _root.All_HfTel_Mc.phoneType_text.text = bf_sts_HfTel.STUP_HFTEL_STS_KIND;
   _root.All_HfTel_Mc.btn_send_mc.btn_text.text = bf_sts_HfTel.STUP_HFTEL_STR_SEND;
   _root.All_HfTel_Mc.btn_exit_mc.btn_text.text = bf_sts_HfTel.STUP_HFTEL_STR_EXIT;
}
if(this.nCurrentDispMode == this.N_MODE_NV)
{
   this.Av_Mult_Mc._x = this.N_MULTX_NV;
   this.All_HfTel_Mc._x = this.N_FULLX_NV;
}
else if(this.nCurrentDispMode == this.N_MODE_MULT)
{
   this.Av_Mult_Mc._x = this.N_MULTX_MULT;
   this.All_HfTel_Mc._x = this.N_FULLX_MULT;
   _root.Av_Mult_Mc.Pat_AvDisp_132x50_Mc._x = 58;
   _root.Av_Mult_Mc.Pat_AvDisp2_132x50_Mc._x = -1000;
}
else
{
   this.Av_Mult_Mc._x = this.N_MULTX_AV;
   this.All_HfTel_Mc._x = this.N_FULLX_AV;
   _root.Av_Mult_Mc.Pat_AvDisp_132x50_Mc._x = -1000;
   _root.Av_Mult_Mc.Pat_AvDisp2_132x50_Mc._x = 58;
}
_root.Av_Mult_Mc.time_mc._y = N_TIME_POS_Y;
