function fc_com_HfMsgSetHdlr()
{
   _root.All_HfMsg_Mc.btn_back_mc.onPress = fc_btn_HfpMailBackPressHdlr;
   _root.All_HfMsg_Mc.btn_back_mc.onRelease = _root.All_HfMsg_Mc.btn_back_mc.onReleaseOutside = fc_btn_HfpMailBackReleaseHdlr;
   _root.All_HfMsg_Mc.btn_nameTab_mc.onPress = fc_btn_HfpMailMsgTab1PressHdlr;
   _root.All_HfMsg_Mc.btn_nameTab_mc.onRelease = _root.All_HfMsg_Mc.btn_nameTab_mc.onReleaseOutside = fc_btn_HfpMailMsgTab1ReleaseHdlr;
   _root.All_HfMsg_Mc.btn_subTab_mc.onPress = fc_btn_HfpMailMsgTab2PressHdlr;
   _root.All_HfMsg_Mc.btn_subTab_mc.onRelease = _root.All_HfMsg_Mc.btn_subTab_mc.onReleaseOutside = fc_btn_HfpMailMsgTab2ReleaseHdlr;
   _root.All_HfMsg_Mc.btn_msgUp_mc.onPress = fc_btn_HfpMailMsgUpPressHdlr;
   _root.All_HfMsg_Mc.btn_msgUp_mc.onRelease = _root.All_HfMsg_Mc.btn_msgUp_mc.onReleaseOutside = fc_btn_HfpMailMsgUpReleaseHdlr;
   _root.All_HfMsg_Mc.btn_msgDn_mc.onPress = fc_btn_HfpMailMsgDnPressHdlr;
   _root.All_HfMsg_Mc.btn_msgDn_mc.onRelease = _root.All_HfMsg_Mc.btn_msgDn_mc.onReleaseOutside = fc_btn_HfpMailMsgDnReleaseHdlr;
   _root.All_HfMsg_Mc.btn_prev_mc.onPress = fc_btn_HfpMailMsgPrePressHdlr;
   _root.All_HfMsg_Mc.btn_prev_mc.onRelease = _root.All_HfMsg_Mc.btn_prev_mc.onReleaseOutside = fc_btn_HfpMailMsgPreReleaseHdlr;
   _root.All_HfMsg_Mc.btn_nxt_mc.onPress = fc_btn_HfpMailMsgNxtPressHdlr;
   _root.All_HfMsg_Mc.btn_nxt_mc.onRelease = _root.All_HfMsg_Mc.btn_nxt_mc.onReleaseOutside = fc_btn_HfpMailMsgNxtReleaseHdlr;
   _root.All_HfMsg_Mc.btn_offHook_mc.onPress = fc_btn_HfpMailMsgOffHookPressHdlr;
   _root.All_HfMsg_Mc.btn_offHook_mc.onRelease = _root.All_HfMsg_Mc.btn_offHook_mc.onReleaseOutside = fc_btn_HfpMailMsgOffHookReleaseHdlr;
   _root.All_HfMsg_Mc.btn_reply_mc.onPress = fc_btn_HfpMailMsgRlyPressHdlr;
   _root.All_HfMsg_Mc.btn_reply_mc.onRelease = _root.All_HfMsg_Mc.btn_reply_mc.onReleaseOutside = fc_btn_HfpMailMsgRlyReleaseHdlr;
   _root.All_HfMsg_Mc.btn_play_mc.onPress = fc_btn_HfpMailMsgRdPlayPressHdlr;
   _root.All_HfMsg_Mc.btn_play_mc.onRelease = _root.All_HfMsg_Mc.btn_play_mc.onReleaseOutside = fc_btn_HfpMailMsgRdPlayReleaseHdlr;
   _root.All_HfMsg_Mc.btn_scrBas_mc.onPress = fc_btn_HfpSrcBarPressHdlr;
   _root.All_HfMsg_Mc.btn_scrBar_mc.onPress = fc_btn_NonPressHdlr;
}
function fc_com_HfMsgDelHdlr()
{
   delete _root.All_HfMsg_Mc.btn_back_mc.onPress;
   delete _root.All_HfMsg_Mc.btn_back_mc.onRelease;
   delete _root.All_HfMsg_Mc.btn_back_mc.onReleaseOutside;
   delete _root.All_HfMsg_Mc.btn_nameTab_mc.onPress;
   delete _root.All_HfMsg_Mc.btn_nameTab_mc.onRelease;
   delete _root.All_HfMsg_Mc.btn_nameTab_mc.onReleaseOutside;
   delete _root.All_HfMsg_Mc.btn_subTab_mc.onPress;
   delete _root.All_HfMsg_Mc.btn_subTab_mc.onRelease;
   delete _root.All_HfMsg_Mc.btn_subTab_mc.onReleaseOutside;
   delete _root.All_HfMsg_Mc.btn_msgUp_mc.onPress;
   delete _root.All_HfMsg_Mc.btn_msgUp_mc.onRelease;
   delete _root.All_HfMsg_Mc.btn_msgUp_mc.onReleaseOutside;
   delete _root.All_HfMsg_Mc.btn_msgDn_mc.onPress;
   delete _root.All_HfMsg_Mc.btn_msgDn_mc.onRelease;
   delete _root.All_HfMsg_Mc.btn_msgDn_mc.onReleaseOutside;
   delete _root.All_HfMsg_Mc.btn_prev_mc.onPress;
   delete _root.All_HfMsg_Mc.btn_prev_mc.onRelease;
   delete _root.All_HfMsg_Mc.btn_prev_mc.onReleaseOutside;
   delete _root.All_HfMsg_Mc.btn_nxt_mc.onPress;
   delete _root.All_HfMsg_Mc.btn_nxt_mc.onRelease;
   delete _root.All_HfMsg_Mc.btn_nxt_mc.onReleaseOutside;
   delete _root.All_HfMsg_Mc.btn_offHook_mc.onPress;
   delete _root.All_HfMsg_Mc.btn_offHook_mc.onRelease;
   delete _root.All_HfMsg_Mc.btn_offHook_mc.onReleaseOutside;
   delete _root.All_HfMsg_Mc.btn_reply_mc.onPress;
   delete _root.All_HfMsg_Mc.btn_reply_mc.onRelease;
   delete _root.All_HfMsg_Mc.btn_reply_mc.onReleaseOutside;
   delete _root.All_HfMsg_Mc.btn_play_mc.onPress;
   delete _root.All_HfMsg_Mc.btn_play_mc.onRelease;
   delete _root.All_HfMsg_Mc.btn_play_mc.onReleaseOutside;
   delete _root.All_HfMsg_Mc.btn_scrBas_mc.onPress;
   delete _root.All_HfMsg_Mc.btn_scrBar_mc.onPress;
}
function fc_com_HfMsgUpdBtn()
{
   fc_com_SetScrBtn(_root.All_HfMsg_Mc.btn_nameTab_mc,Number(bf_sts_HfMsg.STUP_HFMSG_BTN_SRC1));
   fc_com_SetScrBtn(_root.All_HfMsg_Mc.btn_subTab_mc,Number(bf_sts_HfMsg.STUP_HFMSG_BTN_SRC2));
   fc_com_SetBtn(_root.All_HfMsg_Mc.btn_msgUp_mc,Number(bf_sts_HfMsg.STUP_HFMSG_BTN_MSGUP));
   fc_com_SetBtn(_root.All_HfMsg_Mc.btn_msgDn_mc,Number(bf_sts_HfMsg.STUP_HFMSG_BTN_MSGDN));
   fc_com_SetBtn(_root.All_HfMsg_Mc.btn_prev_mc,Number(bf_sts_HfMsg.STUP_HFMSG_BTN_PRE));
   fc_com_SetBtn(_root.All_HfMsg_Mc.btn_nxt_mc,Number(bf_sts_HfMsg.STUP_HFMSG_BTN_NEXT));
   fc_com_SetBtn(_root.All_HfMsg_Mc.btn_offHook_mc,Number(bf_sts_HfMsg.STUP_HFMSG_BTN_MSGOFFHK));
   fc_com_SetBtn(_root.All_HfMsg_Mc.btn_play_mc,Number(bf_sts_HfMsg.STUP_HFMSG_BTN_PLAY));
   fc_com_SetBtn(_root.All_HfMsg_Mc.btn_back_mc,Number(bf_sts_HfMsg.STUP_HFMSG_BTN_BACK));
   fc_com_SetBtn(_root.All_HfMsg_Mc.btn_reply_mc,Number(bf_sts_HfMsg.STUP_HFMSG_BTN_REPLY));
   fc_com_HfMsgBtnColUpd();
}
function fc_com_HfMsgUpdSts()
{
   var _loc2_;
   _root.All_HfMsg_Mc.eleLevel_mc.gotoAndStop(Number(bf_sts_HfMsg.STUP_HFMSG_STS_ANT));
   _root.All_HfMsg_Mc.BT_mc.gotoAndStop(Number(bf_sts_HfMsg.STUP_HFMSG_STS_BLT));
   _root.All_HfMsg_Mc.battery_mc.gotoAndStop(Number(bf_sts_HfMsg.STUP_HFMSG_STS_BAT));
   _root.All_HfMsg_Mc.ram_mc.gotoAndStop(Number(bf_sts_HfMsg.STUP_HFMSG_STS_RMA));
   _root.All_HfMsg_Mc.data_text.text = bf_sts_HfMsg.STUP_HFMSG_STS_MSGDATE;
   _root.All_HfMsg_Mc.time_text.text = bf_sts_HfMsg.STUP_HFMSG_STS_MSGTIME;
   _root.All_HfMsg_Mc.amOrPm_text.text = bf_sts_HfMsg.STUP_HFMSG_STS_MSGAMPM;
   _root.All_HfMsg_Mc.clip_text.text = bf_sts_HfMsg.STUP_HFMSG_STS_MSGACCOUNT;
   _root.All_HfMsg_Mc.clip_mc.gotoAndStop(Number(bf_sts_HfMsg.STUP_HFMSG_STS_MSGCLIP));
   if(Number(bf_sts_HfMsg.STUP_HFMSG_STS_LSTCNT) == 1)
   {
      if(Number(bf_sts_HfMsg.STUP_HFMSG_STS_OPE) == BLT_OPE_UP)
      {
         _root.All_HfMsg_Mc.msgLn1_text.scroll -= Number(bf_sts_HfMsg.STUP_HFMSG_STS_SCR);
      }
      else
      {
         _root.All_HfMsg_Mc.msgLn1_text.scroll += Number(bf_sts_HfMsg.STUP_HFMSG_STS_SCR);
      }
   }
   _root.All_HfMsg_Mc.msgLn1_text.text = bf_sts_HfMsg.STUP_HFMSG_STS_MSG0;
   switch(Number(bf_sts_HfMsg.STUP_HFMSG_STS_MOD))
   {
      case M_BL_MSG_MOD_MMS:
         BLT_LST_MAX = 3;
         _loc2_ = _root.fc_com_GetScrBarInf(_root.DRW_ESBR_L5_41,_root.All_HfMsg_Mc.msgLn1_text.maxscroll + BLT_LST_MAX,_root.All_HfMsg_Mc.msgLn1_text.scroll - 1);
         _root.All_HfMsg_Mc.btn_scrBar_mc._y = 152 + _loc2_.ofs;
         _root.All_HfMsg_Mc.btn_scrBar_mc._height = _loc2_.siz;
         break;
      case M_BL_MSG_MOD_SMS:
         BLT_LST_MAX = 4;
         _loc2_ = _root.fc_com_GetScrBarInf(_root.DRW_ESBR_L6_41,_root.All_HfMsg_Mc.msgLn1_text.maxscroll + BLT_LST_MAX,_root.All_HfMsg_Mc.msgLn1_text.scroll - 1);
         _root.All_HfMsg_Mc.btn_scrBar_mc._y = 132 + _loc2_.ofs;
         _root.All_HfMsg_Mc.btn_scrBar_mc._height = _loc2_.siz;
   }
   _root.All_HfMsg_Mc.message_text.text = bf_sts_HfMsg.STUP_HFMSG_STR_TIL;
   _root.All_HfMsg_Mc.from_text.text = bf_sts_HfMsg.STUP_HFMSG_STR_FROM;
   _root.All_HfMsg_Mc.subject_text.text = bf_sts_HfMsg.STUP_HFMSG_STR_SUB;
   _root.All_HfMsg_Mc.btn_reply_mc.btn_text.text = bf_sts_HfMsg.STUP_HFMSG_STR_REPLY;
   _root.All_HfMsg_Mc.btn_play_mc.btn_text.text = bf_sts_HfMsg.STUP_HFMSG_STR_PLAY;
   fc_com_HfMsgMilInfSts();
}
function fc_com_HfMsgBtnColUpd()
{
   _root.hfmsg_btn_stsChg = fc_com_SkinClrBtnUpd(_root.hfmsg_btn_stsChg,_root.All_HfMsg_Mc.SkinChg_stsChg_mc,Number(bf_sts_HfMsg.STUP_HFMSG_BTN_READ));
   _root.hfmsg_btn_src1 = fc_com_SkinClrScrBtnUpd(_root.hfmsg_btn_src1,_root.All_HfMsg_Mc.SkinChg_nameTab_mc,Number(bf_sts_HfMsg.STUP_HFMSG_BTN_SRC1));
   _root.hfmsg_btn_src2 = fc_com_SkinClrScrBtnUpd(_root.hfmsg_btn_src2,_root.All_HfMsg_Mc.SkinChg_subTab_mc,Number(bf_sts_HfMsg.STUP_HFMSG_BTN_SRC2));
}
function fc_com_HfMsgMilInfSts()
{
   scl = fc_com_HfMsgMilLen(_root.All_HfMsg_Mc.msgLn1_text.scroll);
   maxscl = fc_com_HfMsgMilLen(_root.All_HfMsg_Mc.msgLn1_text.maxscroll + BLT_LST_MAX);
   if(scl != sclSav || maxscl != maxsclSav || msgSav != bf_sts_HfMsg.STUP_HFMSG_STS_MSG0)
   {
      maxsclSav = maxscl;
      sclSav = scl;
      msgSav = bf_sts_HfMsg.STUP_HFMSG_STS_MSG0;
      MFExt.command("9" + scl + maxscl);
   }
}
function fc_com_HfMsgMilLen(num)
{
   var _loc1_;
   _loc1_ = "" + num;
   if(_loc1_.length == 5)
   {
      _loc1_;
   }
   else if(_loc1_.length == 4)
   {
      _loc1_ = "0" + _loc1_;
   }
   else if(_loc1_.length == 3)
   {
      _loc1_ = "00" + _loc1_;
   }
   else if(_loc1_.length == 2)
   {
      _loc1_ = "000" + _loc1_;
   }
   else if(_loc1_.length == 1)
   {
      _loc1_ = "0000" + _loc1_;
   }
   return _loc1_;
}
var scl;
var maxscl;
var sclSav;
var maxsclSav;
var msgSav;
if(this.nCurrentDispMode == this.N_MODE_NV)
{
   this.Av_Mult_Mc._x = this.N_MULTX_NV;
   this.All_HfMsg_Mc._x = this.N_FULLX_NV;
}
else if(this.nCurrentDispMode == this.N_MODE_MULT)
{
   this.Av_Mult_Mc._x = this.N_MULTX_MULT;
   this.All_HfMsg_Mc._x = this.N_FULLX_MULT;
   _root.Av_Mult_Mc.Pat_AvDisp_132x50_Mc._x = 58;
   _root.Av_Mult_Mc.Pat_AvDisp2_132x50_Mc._x = -1000;
}
else
{
   this.Av_Mult_Mc._x = this.N_MULTX_AV;
   this.All_HfMsg_Mc._x = this.N_FULLX_AV;
   _root.Av_Mult_Mc.Pat_AvDisp_132x50_Mc._x = -1000;
   _root.Av_Mult_Mc.Pat_AvDisp2_132x50_Mc._x = 58;
}
_root.Av_Mult_Mc.time_mc._y = N_TIME_NON;
