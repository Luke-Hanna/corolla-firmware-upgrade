function fc_com_SetHdlrXmSetPre()
{
   _root.Xm_Setting_Mc.btn_close_mc.onPress = fc_btn_XmSetClosePressHdlr;
   _root.Xm_Setting_Mc.btn_close_mc.onRelease = _root.Xm_Setting_Mc.btn_close_mc.onReleaseOutside = fc_btn_XmSetCloseReleaseHdlr;
   _root.Xm_Setting_Mc.btn_parentalLock_mc.onPress = fc_btn_XmSetParentalLockPressHdlr;
   _root.Xm_Setting_Mc.btn_parentalLock_mc.onRelease = _root.Xm_Setting_Mc.btn_parentalLock_mc.onReleaseOutside = fc_btn_XmSetParentalLockReleaseHdlr;
   _root.Xm_Setting_Mc.non_mc.onPress = fc_btn_NonPressHdlr;
}
function fc_com_DelHdlrXmSetPre()
{
   delete _root.Xm_Setting_Mc.btn_close_mc.onPress;
   delete _root.Xm_Setting_Mc.btn_close_mc.onRelease;
   delete _root.Xm_Setting_Mc.btn_close_mc.onReleaseOutside;
   delete _root.Xm_Setting_Mc.btn_parentalLock_mc.onPress;
   delete _root.Xm_Setting_Mc.btn_parentalLock_mc.onRelease;
   delete _root.Xm_Setting_Mc.btn_parentalLock_mc.onReleaseOutside;
}
function fc_com_SetHdlrXmSetPreLockCode()
{
   _root.Xm_Setting_Mc.btn_back_mc.onPress = fc_btn_XmSetBackPressHdlr;
   _root.Xm_Setting_Mc.btn_back_mc.onRelease = _root.Xm_Setting_Mc.btn_back_mc.onReleaseOutside = fc_btn_XmSetBackReleaseHdlr;
   _root.Xm_Setting_Mc.btn_dig1_mc.onPress = fc_btn_Num1PressHdlr;
   _root.Xm_Setting_Mc.btn_dig1_mc.onRelease = _root.Xm_Setting_Mc.btn_dig1_mc.onReleaseOutside = fc_btn_Num1ReleaseHdlr;
   _root.Xm_Setting_Mc.btn_dig2_mc.onPress = fc_btn_Num2PressHdlr;
   _root.Xm_Setting_Mc.btn_dig2_mc.onRelease = _root.Xm_Setting_Mc.btn_dig2_mc.onReleaseOutside = fc_btn_Num2ReleaseHdlr;
   _root.Xm_Setting_Mc.btn_dig3_mc.onPress = fc_btn_Num3PressHdlr;
   _root.Xm_Setting_Mc.btn_dig3_mc.onRelease = _root.Xm_Setting_Mc.btn_dig3_mc.onReleaseOutside = fc_btn_Num3ReleaseHdlr;
   _root.Xm_Setting_Mc.btn_dig4_mc.onPress = fc_btn_Num4PressHdlr;
   _root.Xm_Setting_Mc.btn_dig4_mc.onRelease = _root.Xm_Setting_Mc.btn_dig4_mc.onReleaseOutside = fc_btn_Num4ReleaseHdlr;
   _root.Xm_Setting_Mc.btn_dig5_mc.onPress = fc_btn_Num5PressHdlr;
   _root.Xm_Setting_Mc.btn_dig5_mc.onRelease = _root.Xm_Setting_Mc.btn_dig5_mc.onReleaseOutside = fc_btn_Num5ReleaseHdlr;
   _root.Xm_Setting_Mc.btn_dig6_mc.onPress = fc_btn_Num6PressHdlr;
   _root.Xm_Setting_Mc.btn_dig6_mc.onRelease = _root.Xm_Setting_Mc.btn_dig6_mc.onReleaseOutside = fc_btn_Num6ReleaseHdlr;
   _root.Xm_Setting_Mc.btn_dig7_mc.onPress = fc_btn_Num7PressHdlr;
   _root.Xm_Setting_Mc.btn_dig7_mc.onRelease = _root.Xm_Setting_Mc.btn_dig7_mc.onReleaseOutside = fc_btn_Num7ReleaseHdlr;
   _root.Xm_Setting_Mc.btn_dig8_mc.onPress = fc_btn_Num8PressHdlr;
   _root.Xm_Setting_Mc.btn_dig8_mc.onRelease = _root.Xm_Setting_Mc.btn_dig8_mc.onReleaseOutside = fc_btn_Num8ReleaseHdlr;
   _root.Xm_Setting_Mc.btn_dig9_mc.onPress = fc_btn_Num9PressHdlr;
   _root.Xm_Setting_Mc.btn_dig9_mc.onRelease = _root.Xm_Setting_Mc.btn_dig9_mc.onReleaseOutside = fc_btn_Num9ReleaseHdlr;
   _root.Xm_Setting_Mc.btn_dig0_mc.onPress = fc_btn_Num0PressHdlr;
   _root.Xm_Setting_Mc.btn_dig0_mc.onRelease = _root.Xm_Setting_Mc.btn_dig0_mc.onReleaseOutside = fc_btn_Num0ReleaseHdlr;
   _root.Xm_Setting_Mc.btn_bs_mc.onPress = fc_btn_XmSetBsPressHdlr;
   _root.Xm_Setting_Mc.btn_bs_mc.onRelease = _root.Xm_Setting_Mc.btn_bs_mc.onReleaseOutside = fc_btn_XmSetBsReleaseHdlr;
   _root.Xm_Setting_Mc.btn_done_mc.onPress = fc_btn_XmSetDonePressHdlr;
   _root.Xm_Setting_Mc.btn_done_mc.onRelease = _root.Xm_Setting_Mc.btn_done_mc.onReleaseOutside = fc_btn_XmSetDoneReleaseHdlr;
   _root.Xm_Setting_Mc.non_mc.onPress = fc_btn_NonPressHdlr;
}
function fc_com_DelHdlrXmSetPreLockCode()
{
   delete _root.Xm_Setting_Mc.btn_back_mc.onPress;
   delete _root.Xm_Setting_Mc.btn_back_mc.onRelease;
   delete _root.Xm_Setting_Mc.btn_back_mc.onReleaseOutside;
   delete _root.Xm_Setting_Mc.btn_dig1_mc.onPress;
   delete _root.Xm_Setting_Mc.btn_dig1_mc.onRelease;
   delete _root.Xm_Setting_Mc.btn_dig1_mc.onReleaseOutside;
   delete _root.Xm_Setting_Mc.btn_dig2_mc.onPress;
   delete _root.Xm_Setting_Mc.btn_dig2_mc.onRelease;
   delete _root.Xm_Setting_Mc.btn_dig2_mc.onReleaseOutside;
   delete _root.Xm_Setting_Mc.btn_dig3_mc.onPress;
   delete _root.Xm_Setting_Mc.btn_dig3_mc.onRelease;
   delete _root.Xm_Setting_Mc.btn_dig3_mc.onReleaseOutside;
   delete _root.Xm_Setting_Mc.btn_dig4_mc.onPress;
   delete _root.Xm_Setting_Mc.btn_dig4_mc.onRelease;
   delete _root.Xm_Setting_Mc.btn_dig4_mc.onReleaseOutside;
   delete _root.Xm_Setting_Mc.btn_dig5_mc.onPress;
   delete _root.Xm_Setting_Mc.btn_dig5_mc.onRelease;
   delete _root.Xm_Setting_Mc.btn_dig5_mc.onReleaseOutside;
   delete _root.Xm_Setting_Mc.btn_dig6_mc.onPress;
   delete _root.Xm_Setting_Mc.btn_dig6_mc.onRelease;
   delete _root.Xm_Setting_Mc.btn_dig6_mc.onReleaseOutside;
   delete _root.Xm_Setting_Mc.btn_dig7_mc.onPress;
   delete _root.Xm_Setting_Mc.btn_dig7_mc.onRelease;
   delete _root.Xm_Setting_Mc.btn_dig7_mc.onReleaseOutside;
   delete _root.Xm_Setting_Mc.btn_dig8_mc.onPress;
   delete _root.Xm_Setting_Mc.btn_dig8_mc.onRelease;
   delete _root.Xm_Setting_Mc.btn_dig8_mc.onReleaseOutside;
   delete _root.Xm_Setting_Mc.btn_dig9_mc.onPress;
   delete _root.Xm_Setting_Mc.btn_dig9_mc.onRelease;
   delete _root.Xm_Setting_Mc.btn_dig9_mc.onReleaseOutside;
   delete _root.Xm_Setting_Mc.btn_dig0_mc.onPress;
   delete _root.Xm_Setting_Mc.btn_dig0_mc.onRelease;
   delete _root.Xm_Setting_Mc.btn_dig0_mc.onReleaseOutside;
   delete _root.Xm_Setting_Mc.btn_bs_mc.onPress;
   delete _root.Xm_Setting_Mc.btn_bs_mc.onRelease;
   delete _root.Xm_Setting_Mc.btn_bs_mc.onReleaseOutside;
   delete _root.Xm_Setting_Mc.btn_done_mc.onPress;
   delete _root.Xm_Setting_Mc.btn_done_mc.onRelease;
   delete _root.Xm_Setting_Mc.btn_done_mc.onReleaseOutside;
}
function fc_com_SetHdlrXmSetPreLockCode2()
{
   _root.Xm_Setting_Mc.btn_back_mc.onPress = fc_btn_XmSetBackPressHdlr;
   _root.Xm_Setting_Mc.btn_back_mc.onRelease = _root.Xm_Setting_Mc.btn_back_mc.onReleaseOutside = fc_btn_XmSetBackReleaseHdlr;
   _root.Xm_Setting_Mc.btn_dig1_mc.onPress = fc_btn_Num1PressHdlr;
   _root.Xm_Setting_Mc.btn_dig1_mc.onRelease = _root.Xm_Setting_Mc.btn_dig1_mc.onReleaseOutside = fc_btn_Num1ReleaseHdlr;
   _root.Xm_Setting_Mc.btn_dig2_mc.onPress = fc_btn_Num2PressHdlr;
   _root.Xm_Setting_Mc.btn_dig2_mc.onRelease = _root.Xm_Setting_Mc.btn_dig2_mc.onReleaseOutside = fc_btn_Num2ReleaseHdlr;
   _root.Xm_Setting_Mc.btn_dig3_mc.onPress = fc_btn_Num3PressHdlr;
   _root.Xm_Setting_Mc.btn_dig3_mc.onRelease = _root.Xm_Setting_Mc.btn_dig3_mc.onReleaseOutside = fc_btn_Num3ReleaseHdlr;
   _root.Xm_Setting_Mc.btn_dig4_mc.onPress = fc_btn_Num4PressHdlr;
   _root.Xm_Setting_Mc.btn_dig4_mc.onRelease = _root.Xm_Setting_Mc.btn_dig4_mc.onReleaseOutside = fc_btn_Num4ReleaseHdlr;
   _root.Xm_Setting_Mc.btn_dig5_mc.onPress = fc_btn_Num5PressHdlr;
   _root.Xm_Setting_Mc.btn_dig5_mc.onRelease = _root.Xm_Setting_Mc.btn_dig5_mc.onReleaseOutside = fc_btn_Num5ReleaseHdlr;
   _root.Xm_Setting_Mc.btn_dig6_mc.onPress = fc_btn_Num6PressHdlr;
   _root.Xm_Setting_Mc.btn_dig6_mc.onRelease = _root.Xm_Setting_Mc.btn_dig6_mc.onReleaseOutside = fc_btn_Num6ReleaseHdlr;
   _root.Xm_Setting_Mc.btn_dig7_mc.onPress = fc_btn_Num7PressHdlr;
   _root.Xm_Setting_Mc.btn_dig7_mc.onRelease = _root.Xm_Setting_Mc.btn_dig7_mc.onReleaseOutside = fc_btn_Num7ReleaseHdlr;
   _root.Xm_Setting_Mc.btn_dig8_mc.onPress = fc_btn_Num8PressHdlr;
   _root.Xm_Setting_Mc.btn_dig8_mc.onRelease = _root.Xm_Setting_Mc.btn_dig8_mc.onReleaseOutside = fc_btn_Num8ReleaseHdlr;
   _root.Xm_Setting_Mc.btn_dig9_mc.onPress = fc_btn_Num9PressHdlr;
   _root.Xm_Setting_Mc.btn_dig9_mc.onRelease = _root.Xm_Setting_Mc.btn_dig9_mc.onReleaseOutside = fc_btn_Num9ReleaseHdlr;
   _root.Xm_Setting_Mc.btn_dig0_mc.onPress = fc_btn_Num0PressHdlr;
   _root.Xm_Setting_Mc.btn_dig0_mc.onRelease = _root.Xm_Setting_Mc.btn_dig0_mc.onReleaseOutside = fc_btn_Num0ReleaseHdlr;
   _root.Xm_Setting_Mc.btn_bs_mc.onPress = fc_btn_XmSetBsPressHdlr;
   _root.Xm_Setting_Mc.btn_bs_mc.onRelease = _root.Xm_Setting_Mc.btn_bs_mc.onReleaseOutside = fc_btn_XmSetBsReleaseHdlr;
   _root.Xm_Setting_Mc.btn_done_mc.onPress = fc_btn_XmSetDonePressHdlr;
   _root.Xm_Setting_Mc.btn_done_mc.onRelease = _root.Xm_Setting_Mc.btn_done_mc.onReleaseOutside = fc_btn_XmSetDoneReleaseHdlr;
   _root.Xm_Setting_Mc.non_mc.onPress = fc_btn_NonPressHdlr;
}
function fc_com_DelHdlrXmSetPreLockCode2()
{
   delete _root.Xm_Setting_Mc.btn_back_mc.onPress;
   delete _root.Xm_Setting_Mc.btn_back_mc.onRelease;
   delete _root.Xm_Setting_Mc.btn_back_mc.onReleaseOutside;
   delete _root.Xm_Setting_Mc.btn_dig1_mc.onPress;
   delete _root.Xm_Setting_Mc.btn_dig1_mc.onRelease;
   delete _root.Xm_Setting_Mc.btn_dig1_mc.onReleaseOutside;
   delete _root.Xm_Setting_Mc.btn_dig2_mc.onPress;
   delete _root.Xm_Setting_Mc.btn_dig2_mc.onRelease;
   delete _root.Xm_Setting_Mc.btn_dig2_mc.onReleaseOutside;
   delete _root.Xm_Setting_Mc.btn_dig3_mc.onPress;
   delete _root.Xm_Setting_Mc.btn_dig3_mc.onRelease;
   delete _root.Xm_Setting_Mc.btn_dig3_mc.onReleaseOutside;
   delete _root.Xm_Setting_Mc.btn_dig4_mc.onPress;
   delete _root.Xm_Setting_Mc.btn_dig4_mc.onRelease;
   delete _root.Xm_Setting_Mc.btn_dig4_mc.onReleaseOutside;
   delete _root.Xm_Setting_Mc.btn_dig5_mc.onPress;
   delete _root.Xm_Setting_Mc.btn_dig5_mc.onRelease;
   delete _root.Xm_Setting_Mc.btn_dig5_mc.onReleaseOutside;
   delete _root.Xm_Setting_Mc.btn_dig6_mc.onPress;
   delete _root.Xm_Setting_Mc.btn_dig6_mc.onRelease;
   delete _root.Xm_Setting_Mc.btn_dig6_mc.onReleaseOutside;
   delete _root.Xm_Setting_Mc.btn_dig7_mc.onPress;
   delete _root.Xm_Setting_Mc.btn_dig7_mc.onRelease;
   delete _root.Xm_Setting_Mc.btn_dig7_mc.onReleaseOutside;
   delete _root.Xm_Setting_Mc.btn_dig8_mc.onPress;
   delete _root.Xm_Setting_Mc.btn_dig8_mc.onRelease;
   delete _root.Xm_Setting_Mc.btn_dig8_mc.onReleaseOutside;
   delete _root.Xm_Setting_Mc.btn_dig9_mc.onPress;
   delete _root.Xm_Setting_Mc.btn_dig9_mc.onRelease;
   delete _root.Xm_Setting_Mc.btn_dig9_mc.onReleaseOutside;
   delete _root.Xm_Setting_Mc.btn_dig0_mc.onPress;
   delete _root.Xm_Setting_Mc.btn_dig0_mc.onRelease;
   delete _root.Xm_Setting_Mc.btn_dig0_mc.onReleaseOutside;
   delete _root.Xm_Setting_Mc.btn_bs_mc.onPress;
   delete _root.Xm_Setting_Mc.btn_bs_mc.onRelease;
   delete _root.Xm_Setting_Mc.btn_bs_mc.onReleaseOutside;
   delete _root.Xm_Setting_Mc.btn_done_mc.onPress;
   delete _root.Xm_Setting_Mc.btn_done_mc.onRelease;
   delete _root.Xm_Setting_Mc.btn_done_mc.onReleaseOutside;
}
function fc_com_SetHdlrXmSetPreLockChanSelect()
{
   _root.Xm_Setting_Mc.btn_back_mc.onPress = fc_btn_XmSetBackPressHdlr;
   _root.Xm_Setting_Mc.btn_back_mc.onRelease = _root.Xm_Setting_Mc.btn_back_mc.onReleaseOutside = fc_btn_XmSetBackReleaseHdlr;
   _root.Xm_Setting_Mc.btn_lockUnlock_mc.onPress = fc_btn_XmSetLockUnlockPressHdlr;
   _root.Xm_Setting_Mc.btn_lockUnlock_mc.onRelease = _root.Xm_Setting_Mc.btn_lockUnlock_mc.onReleaseOutside = fc_btn_XmSetLockUnlockReleaseHdlr;
   _root.Xm_Setting_Mc.btn_allunlock_mc.onPress = fc_btn_XmSetAllUnlockPressHdlr;
   _root.Xm_Setting_Mc.btn_allunlock_mc.onRelease = _root.Xm_Setting_Mc.btn_allunlock_mc.onReleaseOutside = fc_btn_XmSetAllUnlockReleaseHdlr;
   _root.Xm_Setting_Mc.btn_lst0_mc.onPress = fc_btn_Lst0PressHdlr;
   _root.Xm_Setting_Mc.btn_lst0_mc.onRelease = _root.Xm_Setting_Mc.btn_lst0_mc.onReleaseOutside = fc_btn_Lst0ReleaseHdlr;
   _root.Xm_Setting_Mc.btn_lst1_mc.onPress = fc_btn_Lst1PressHdlr;
   _root.Xm_Setting_Mc.btn_lst1_mc.onRelease = _root.Xm_Setting_Mc.btn_lst1_mc.onReleaseOutside = fc_btn_Lst1ReleaseHdlr;
   _root.Xm_Setting_Mc.btn_lst2_mc.onPress = fc_btn_Lst2PressHdlr;
   _root.Xm_Setting_Mc.btn_lst2_mc.onRelease = _root.Xm_Setting_Mc.btn_lst2_mc.onReleaseOutside = fc_btn_Lst2ReleaseHdlr;
   _root.Xm_Setting_Mc.btn_lst3_mc.onPress = fc_btn_Lst3PressHdlr;
   _root.Xm_Setting_Mc.btn_lst3_mc.onRelease = _root.Xm_Setting_Mc.btn_lst3_mc.onReleaseOutside = fc_btn_Lst3ReleaseHdlr;
   _root.Xm_Setting_Mc.btn_lst4_mc.onPress = fc_btn_Lst4PressHdlr;
   _root.Xm_Setting_Mc.btn_lst4_mc.onRelease = _root.Xm_Setting_Mc.btn_lst4_mc.onReleaseOutside = fc_btn_Lst4ReleaseHdlr;
   _root.Xm_Setting_Mc.btn_lst5_mc.onPress = fc_btn_Lst5PressHdlr;
   _root.Xm_Setting_Mc.btn_lst5_mc.onRelease = _root.Xm_Setting_Mc.btn_lst5_mc.onReleaseOutside = fc_btn_Lst5ReleaseHdlr;
   _root.Xm_Setting_Mc.btn_scrlup_mc.onPress = fc_btn_XmSetScrollUpPressHdlr;
   _root.Xm_Setting_Mc.btn_scrlup_mc.onRelease = _root.Xm_Setting_Mc.btn_scrlup_mc.onReleaseOutside = fc_btn_XmSetScrollUpReleaseHdlr;
   _root.Xm_Setting_Mc.btn_scrldwn_mc.onPress = fc_btn_XmSetScrollDownPressHdlr;
   _root.Xm_Setting_Mc.btn_scrldwn_mc.onRelease = _root.Xm_Setting_Mc.btn_scrldwn_mc.onReleaseOutside = fc_btn_XmSetScrollDownReleaseHdlr;
   _root.Xm_Setting_Mc.ind_scrollBase_mc.onPress = fc_btn_SrcBarPressHdlr;
   _root.Xm_Setting_Mc.xm_scrollbar_mc.onPress = fc_btn_NonPressHdlr;
}
function fc_com_DelHdlrXmSetPreLockChanSelect()
{
   delete _root.Xm_Setting_Mc.btn_back_mc.onPress;
   delete _root.Xm_Setting_Mc.btn_back_mc.onRelease;
   delete _root.Xm_Setting_Mc.btn_back_mc.onReleaseOutside;
   delete _root.Xm_Setting_Mc.btn_lockUnlock_mc.onPress;
   delete _root.Xm_Setting_Mc.btn_lockUnlock_mc.onRelease;
   delete _root.Xm_Setting_Mc.btn_lockUnlock_mc.onReleaseOutside;
   delete _root.Xm_Setting_Mc.btn_allunlock_mc.onPress;
   delete _root.Xm_Setting_Mc.btn_allunlock_mc.onRelease;
   delete _root.Xm_Setting_Mc.btn_allunlock_mc.onReleaseOutside;
   delete _root.Xm_Setting_Mc.ext_mc.btn_lock_mc.onPress;
   delete _root.Xm_Setting_Mc.ext_mc.btn_lock_mc.onRelease;
   delete _root.Xm_Setting_Mc.ext_mc.btn_lock_mc.onReleaseOutside;
   delete _root.Xm_Setting_Mc.ext_mc.btn_unlock_mc.onPress;
   delete _root.Xm_Setting_Mc.ext_mc.btn_unlock_mc.onRelease;
   delete _root.Xm_Setting_Mc.ext_mc.btn_unlock_mc.onReleaseOutside;
   delete _root.Xm_Setting_Mc.btn_allunlock_mc.onPress;
   delete _root.Xm_Setting_Mc.btn_allunlock_mc.onRelease;
   delete _root.Xm_Setting_Mc.btn_allunlock_mc.onReleaseOutside;
   delete _root.Xm_Setting_Mc.btn_prelst0_mc.onPress;
   delete _root.Xm_Setting_Mc.btn_prelst0_mc.onRelease;
   delete _root.Xm_Setting_Mc.btn_prelst0_mc.onReleaseOutside;
   delete _root.Xm_Setting_Mc.btn_prelst1_mc.onPress;
   delete _root.Xm_Setting_Mc.btn_prelst1_mc.onRelease;
   delete _root.Xm_Setting_Mc.btn_prelst1_mc.onReleaseOutside;
   delete _root.Xm_Setting_Mc.btn_prelst2_mc.onPress;
   delete _root.Xm_Setting_Mc.btn_prelst2_mc.onRelease;
   delete _root.Xm_Setting_Mc.btn_prelst2_mc.onReleaseOutside;
   delete _root.Xm_Setting_Mc.btn_prelst3_mc.onPress;
   delete _root.Xm_Setting_Mc.btn_prelst3_mc.onRelease;
   delete _root.Xm_Setting_Mc.btn_prelst3_mc.onReleaseOutside;
   delete _root.Xm_Setting_Mc.btn_prelst4_mc.onPress;
   delete _root.Xm_Setting_Mc.btn_prelst4_mc.onRelease;
   delete _root.Xm_Setting_Mc.btn_prelst4_mc.onReleaseOutside;
   delete _root.Xm_Setting_Mc.btn_prelst5_mc.onPress;
   delete _root.Xm_Setting_Mc.btn_prelst5_mc.onRelease;
   delete _root.Xm_Setting_Mc.btn_prelst5_mc.onReleaseOutside;
   delete _root.Xm_Setting_Mc.btn_scrlup_mc.onPress;
   delete _root.Xm_Setting_Mc.btn_scrlup_mc.onRelease;
   delete _root.Xm_Setting_Mc.btn_scrlup_mc.onReleaseOutside;
   delete _root.Xm_Setting_Mc.btn_scrldwn_mc.onPress;
   delete _root.Xm_Setting_Mc.btn_scrldwn_mc.onRelease;
   delete _root.Xm_Setting_Mc.btn_scrldwn_mc.onReleaseOutside;
   delete _root.Xm_Setting_Mc.ind_scrollBase_mc.onPress;
   delete _root.Xm_Setting_Mc.xm_scrollbar_mc.onPress;
}
function fc_com_SatSetUpdBtn()
{
   fc_com_SetBtn(_root.Xm_Setting_Mc.btn_lst0_mc,Number(bf_sts_SatSet.STUP_XMSET_BTN_LST1));
   fc_com_SetBtn(_root.Xm_Setting_Mc.btn_lst1_mc,Number(bf_sts_SatSet.STUP_XMSET_BTN_LST2));
   fc_com_SetBtn(_root.Xm_Setting_Mc.btn_lst2_mc,Number(bf_sts_SatSet.STUP_XMSET_BTN_LST3));
   fc_com_SetBtn(_root.Xm_Setting_Mc.btn_lst3_mc,Number(bf_sts_SatSet.STUP_XMSET_BTN_LST4));
   fc_com_SetBtn(_root.Xm_Setting_Mc.btn_lst4_mc,Number(bf_sts_SatSet.STUP_XMSET_BTN_LST5));
   fc_com_SetBtn(_root.Xm_Setting_Mc.btn_lst5_mc,Number(bf_sts_SatSet.STUP_XMSET_BTN_LST6));
   fc_com_SetBtn(_root.Xm_Setting_Mc.btn_scrldwn_mc,Number(bf_sts_SatSet.STUP_XMSET_BTN_LSTDN));
   fc_com_SetBtn(_root.Xm_Setting_Mc.btn_scrlup_mc,Number(bf_sts_SatSet.STUP_XMSET_BTN_LSTUP));
   fc_com_SetBtn(_root.Xm_Setting_Mc.btn_lockUnlock_mc,Number(bf_sts_SatSet.STUP_XMSET_BTN_LOCK));
   fc_com_SetBtn(_root.Xm_Setting_Mc.btn_allunlock_mc,Number(bf_sts_SatSet.STUP_XMSET_BTN_ALLLOCK));
   fc_com_SetBtn(_root.Xm_Setting_Mc.btn_bs_mc,Number(bf_sts_SatSet.STUP_XMSET_BTN_BS));
   fc_com_SetBtn(_root.Xm_Setting_Mc.btn_done_mc,Number(bf_sts_SatSet.STUP_XMSET_BTN_DONE));
   fc_com_SetBtn(_root.Xm_Setting_Mc.btn_parentalLock_mc,Number(bf_sts_SatSet.STUP_XMSET_BTN_PARLOCK));
   fc_com_SetBtn(_root.Xm_Setting_Mc.btn_close_mc,Number(bf_sts_SatSet.STUP_XMSET_BTN_BACK));
   fc_com_SetBtn(_root.Xm_Setting_Mc.btn_back_mc,Number(bf_sts_SatSet.STUP_XMSET_BTN_BACK));
   fc_com_SetBtn(_root.Xm_Setting_Mc.btn_dig0_mc,Number(bf_sts_SatSet.STUP_XMSET_BTN_KEY0));
   fc_com_SetBtn(_root.Xm_Setting_Mc.btn_dig1_mc,Number(bf_sts_SatSet.STUP_XMSET_BTN_KEY1));
   fc_com_SetBtn(_root.Xm_Setting_Mc.btn_dig2_mc,Number(bf_sts_SatSet.STUP_XMSET_BTN_KEY2));
   fc_com_SetBtn(_root.Xm_Setting_Mc.btn_dig3_mc,Number(bf_sts_SatSet.STUP_XMSET_BTN_KEY3));
   fc_com_SetBtn(_root.Xm_Setting_Mc.btn_dig4_mc,Number(bf_sts_SatSet.STUP_XMSET_BTN_KEY4));
   fc_com_SetBtn(_root.Xm_Setting_Mc.btn_dig5_mc,Number(bf_sts_SatSet.STUP_XMSET_BTN_KEY5));
   fc_com_SetBtn(_root.Xm_Setting_Mc.btn_dig6_mc,Number(bf_sts_SatSet.STUP_XMSET_BTN_KEY6));
   fc_com_SetBtn(_root.Xm_Setting_Mc.btn_dig7_mc,Number(bf_sts_SatSet.STUP_XMSET_BTN_KEY7));
   fc_com_SetBtn(_root.Xm_Setting_Mc.btn_dig8_mc,Number(bf_sts_SatSet.STUP_XMSET_BTN_KEY8));
   fc_com_SetBtn(_root.Xm_Setting_Mc.btn_dig9_mc,Number(bf_sts_SatSet.STUP_XMSET_BTN_KEY9));
   _root.xmset_lstup_mc = fc_com_SkinClrBtnUpd(_root.xmset_lstup_mc,_root.Xm_Setting_Mc.SkinChg_lstup_mc,Number(bf_sts_SatSet.STUP_XMSET_BTN_LSTUP));
   _root.xmset_lstdn_mc = fc_com_SkinClrBtnUpd(_root.xmset_lstdn_mc,_root.Xm_Setting_Mc.SkinChg_lstdn_mc,Number(bf_sts_SatSet.STUP_XMSET_BTN_LSTDN));
}
function fc_com_SatSetUpdSts()
{
   var _loc7_;
   var _loc6_;
   var _loc4_;
   var _loc5_;
   var _loc3_ = new Array(6);
   _root.Xm_Setting_Mc.text.text = bf_sts_SatSet.STUP_XMSET_STS_INPCODE;
   if(Number(bf_sts_SatSet.STUP_XMSET_STS_LSTSIZ) == 0)
   {
      _root.Xm_Setting_Mc.ind_scrollBase_mc.gotoAndStop(2);
      _root.Xm_Setting_Mc.xm_scrollbar_mc._height = 0;
   }
   else
   {
      _root.Xm_Setting_Mc.ind_scrollBase_mc.gotoAndStop(1);
      _root.Xm_Setting_Mc.xm_scrollbar_mc._y = 99 + Number(bf_sts_SatSet.STUP_XMSET_STS_LSTOFS);
      _root.Xm_Setting_Mc.xm_scrollbar_mc._height = Number(bf_sts_SatSet.STUP_XMSET_STS_LSTSIZ);
   }
   _root.Xm_Setting_Mc.btn_lst0_mc.Word_Text.text = bf_sts_SatSet.STUP_XMSET_STS_LSTTIL1;
   _root.Xm_Setting_Mc.btn_lst0_mc.Num_Text.text = bf_sts_SatSet.STUP_XMSET_STR_SETCH + bf_sts_SatSet.STUP_XMSET_STS_LSTCHNO1;
   _root.Xm_Setting_Mc.btn_lst1_mc.Word_Text.text = bf_sts_SatSet.STUP_XMSET_STS_LSTTIL2;
   _root.Xm_Setting_Mc.btn_lst1_mc.Num_Text.text = bf_sts_SatSet.STUP_XMSET_STR_SETCH + bf_sts_SatSet.STUP_XMSET_STS_LSTCHNO2;
   _root.Xm_Setting_Mc.btn_lst2_mc.Word_Text.text = bf_sts_SatSet.STUP_XMSET_STS_LSTTIL3;
   _root.Xm_Setting_Mc.btn_lst2_mc.Num_Text.text = bf_sts_SatSet.STUP_XMSET_STR_SETCH + bf_sts_SatSet.STUP_XMSET_STS_LSTCHNO3;
   _root.Xm_Setting_Mc.btn_lst3_mc.Word_Text.text = bf_sts_SatSet.STUP_XMSET_STS_LSTTIL4;
   _root.Xm_Setting_Mc.btn_lst3_mc.Num_Text.text = bf_sts_SatSet.STUP_XMSET_STR_SETCH + bf_sts_SatSet.STUP_XMSET_STS_LSTCHNO4;
   _root.Xm_Setting_Mc.btn_lst4_mc.Word_Text.text = bf_sts_SatSet.STUP_XMSET_STS_LSTTIL5;
   _root.Xm_Setting_Mc.btn_lst4_mc.Num_Text.text = bf_sts_SatSet.STUP_XMSET_STR_SETCH + bf_sts_SatSet.STUP_XMSET_STS_LSTCHNO5;
   if(Number(bf_sts_SatSet.STUP_XMSET_STS_CRNMOD) == DRW_XMSET_MOD_PSEL)
   {
      _root.Xm_Setting_Mc.fc_mcp_LockUnlockBtnText();
   }
   if(Number(bf_sts_SatSet.STUP_XMSET_STS_LSTICON1) == 1)
   {
      _root.Xm_Setting_Mc.key_icon1.gotoAndStop(2);
   }
   else
   {
      _root.Xm_Setting_Mc.key_icon1.gotoAndStop(1);
   }
   if(Number(bf_sts_SatSet.STUP_XMSET_STS_LSTICON2) == 1)
   {
      _root.Xm_Setting_Mc.key_icon2.gotoAndStop(2);
   }
   else
   {
      _root.Xm_Setting_Mc.key_icon2.gotoAndStop(1);
   }
   if(Number(bf_sts_SatSet.STUP_XMSET_STS_LSTICON3) == 1)
   {
      _root.Xm_Setting_Mc.key_icon3.gotoAndStop(2);
   }
   else
   {
      _root.Xm_Setting_Mc.key_icon3.gotoAndStop(1);
   }
   if(Number(bf_sts_SatSet.STUP_XMSET_STS_LSTICON4) == 1)
   {
      _root.Xm_Setting_Mc.key_icon4.gotoAndStop(2);
   }
   else
   {
      _root.Xm_Setting_Mc.key_icon4.gotoAndStop(1);
   }
   if(Number(bf_sts_SatSet.STUP_XMSET_STS_LSTICON5) == 1)
   {
      _root.Xm_Setting_Mc.key_icon5.gotoAndStop(2);
   }
   else
   {
      _root.Xm_Setting_Mc.key_icon5.gotoAndStop(1);
   }
   if(Number(bf_sts_SatSet.STUP_XMSET_STS_LSTICON6) == 1)
   {
      _root.Xm_Setting_Mc.key_icon6.gotoAndStop(2);
   }
   else
   {
      _root.Xm_Setting_Mc.key_icon6.gotoAndStop(1);
   }
   _loc3_[0] = _root.Xm_Setting_Mc.btn_lst0_mc;
   _loc3_[1] = _root.Xm_Setting_Mc.btn_lst1_mc;
   _loc3_[2] = _root.Xm_Setting_Mc.btn_lst2_mc;
   _loc3_[3] = _root.Xm_Setting_Mc.btn_lst3_mc;
   _loc3_[4] = _root.Xm_Setting_Mc.btn_lst4_mc;
   var _loc0_;
   if((_loc0_ = Number(bf_sts_com.STUP_COM_DSPLNG)) !== M_SET_LNG_FRN_NA)
   {
      _loc6_ = 47;
      _loc4_ = 55;
      _loc5_ = 173;
   }
   else
   {
      _loc6_ = 61;
      _loc4_ = 68;
      _loc5_ = 160;
   }
   var _loc2_ = 0;
   while(_loc2_ < 5)
   {
      _loc3_[_loc2_].Num_Text._width = _loc6_;
      _loc3_[_loc2_].Word_Text._x = _loc4_;
      _loc3_[_loc2_].Word_Text._width = _loc5_;
      _loc2_ = _loc2_ + 1;
   }
   fc_com_SatSetUpdStsStr();
}
function fc_com_SatSetUpdStsStr()
{
   _root.Xm_Setting_Mc.btn_parentalLock_mc.btn_text.text = bf_sts_SatSet.STUP_XMSET_STR_PARLOCK;
   _root.Xm_Setting_Mc.btn_done_mc.btn_text.text = bf_sts_SatSet.STUP_XMSET_STR_DONE;
   if(bf_sts_SatSet.STUP_XMSET_STS_LOCKSTS == 1)
   {
      _root.Xm_Setting_Mc.btn_lockUnlock_mc.btn_text.text = bf_sts_SatSet.STUP_XMSET_STR_LOCK;
   }
   else if(bf_sts_SatSet.STUP_XMSET_STS_LOCKSTS == 0)
   {
      _root.Xm_Setting_Mc.btn_lockUnlock_mc.btn_text.text = bf_sts_SatSet.STUP_XMSET_STR_UNLOCK;
   }
   _root.Xm_Setting_Mc.btn_allunlock_mc.btn_text.text = bf_sts_SatSet.STUP_XMSET_STR_ALLUNLOCK;
   switch(Number(bf_sts_SatSet.STUP_XMSET_STS_CRNMOD))
   {
      case DRW_XMSET_MOD_TOP:
         _root.Xm_Setting_Mc.xm_top_title_text.text = bf_sts_SatSet.STUP_XMSET_STR_SETTING;
         return;
      case DRW_XMSET_MOD_PSET:
         _root.Xm_Setting_Mc.xm_parset_title_text.text = bf_sts_SatSet.STUP_XMSET_STR_PARLOCKCODE;
         return;
      case DRW_XMSET_MOD_PSEL:
         _root.Xm_Setting_Mc.xm_parsel_title_text.text = bf_sts_SatSet.STUP_XMSET_STR_PARLOCKCSEL;
         return;
      case DRW_XMSET_MOD_PUNL:
         _root.Xm_Setting_Mc.xm_parrem_title_text.text = bf_sts_SatSet.STUP_XMSET_STR_PARLOCKCODE;
         return;
      default:
         return;
   }
}
_root.Av_Mult_Mc.time_mc._y = N_TIME_POS_Y;
_root.Xm_Setting_Mc._x = 0;
_root.Av_Mult_Mc._x = 0;
_root.Xm_All_Mc._x = 0;
