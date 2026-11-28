function fc_btn_HfpMailBackPressHdlr()
{
   MFExt.command(BID_MAILREAD_BACK,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfMsg_Mc.btn_back_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfMsg_Mc.btn_back_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_HfpMailBackReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfMsg_Mc.btn_back_mc;
}
function fc_btn_HfpMailBackReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfMsg_Mc.btn_back_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfMsgUpdBtn();
   fc_com_HfMsgUpdSts();
}
function fc_btn_HfpMailMsgTab1PressHdlr()
{
   if(Number(bf_sts_HfMsg.STUP_HFMSG_BTN_SRC1) < DRW_STRATR_LNML)
   {
      MFExt.command(BID_MAILREAD_TXTSCRR1,0);
   }
   else
   {
      MFExt.command(BID_MAILREAD_TXTSCRL1,0);
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfMsg_Mc.btn_nameTab_mc.tdn == ON)
   {
      return undefined;
   }
   if(Number(bf_sts_HfMsg.STUP_HFMSG_BTN_SRC1) < DRW_STRATR_LNML)
   {
      _root.All_HfMsg_Mc.btn_nameTab_mc.gotoAndStop(3);
   }
   else
   {
      _root.All_HfMsg_Mc.btn_nameTab_mc.gotoAndStop(7);
   }
   _root.startBtnInterval(this,"fc_btn_HfpMailMsgTab1ReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfMsg_Mc.btn_nameTab_mc;
}
function fc_btn_HfpMailMsgTab1ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfMsg_Mc.btn_nameTab_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfMsgUpdBtn();
   fc_com_HfMsgUpdSts();
}
function fc_btn_HfpMailMsgTab2PressHdlr()
{
   if(Number(bf_sts_HfMsg.STUP_HFMSG_BTN_SRC2) < DRW_STRATR_LNML)
   {
      MFExt.command(BID_MAILREAD_TXTSCRR2,0);
   }
   else
   {
      MFExt.command(BID_MAILREAD_TXTSCRL2,0);
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfMsg_Mc.btn_subTab_mc.tdn == ON)
   {
      return undefined;
   }
   if(Number(bf_sts_HfMsg.STUP_HFMSG_BTN_SRC2) < DRW_STRATR_LNML)
   {
      _root.All_HfMsg_Mc.btn_subTab_mc.gotoAndStop(3);
   }
   else
   {
      _root.All_HfMsg_Mc.btn_subTab_mc.gotoAndStop(7);
   }
   _root.startBtnInterval(this,"fc_btn_HfpMailMsgTab2ReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfMsg_Mc.btn_subTab_mc;
}
function fc_btn_HfpMailMsgTab2ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfMsg_Mc.btn_subTab_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfMsgUpdBtn();
   fc_com_HfMsgUpdSts();
}
function fc_btn_HfpMailMsgUpPressHdlr()
{
   MFExt.command(BID_MAILREAD_MESSCRPRE,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfMsg_Mc.btn_msgUp_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfMsg_Mc.btn_msgUp_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_HfpMailMsgUpReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfMsg_Mc.btn_msgUp_mc;
}
function fc_btn_HfpMailMsgUpReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfMsg_Mc.btn_msgUp_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfMsgUpdBtn();
   fc_com_HfMsgUpdSts();
}
function fc_btn_HfpMailMsgDnPressHdlr()
{
   MFExt.command(BID_MAILREAD_MESSCRNXT,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfMsg_Mc.btn_msgDn_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfMsg_Mc.btn_msgDn_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_HfpMailMsgDnReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfMsg_Mc.btn_msgDn_mc;
}
function fc_btn_HfpMailMsgDnReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfMsg_Mc.btn_msgDn_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfMsgUpdBtn();
   fc_com_HfMsgUpdSts();
}
function fc_btn_HfpMailMsgPrePressHdlr()
{
   MFExt.command(BID_MAILREAD_MAILSCRPRE,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfMsg_Mc.btn_prev_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfMsg_Mc.btn_prev_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_HfpMailMsgPreReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfMsg_Mc.btn_prev_mc;
}
function fc_btn_HfpMailMsgPreReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfMsg_Mc.btn_prev_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfMsgUpdBtn();
   fc_com_HfMsgUpdSts();
}
function fc_btn_HfpMailMsgNxtPressHdlr()
{
   MFExt.command(BID_MAILREAD_MAILSCRNXT,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfMsg_Mc.btn_nxt_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfMsg_Mc.btn_nxt_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_HfpMailMsgNxtReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfMsg_Mc.btn_nxt_mc;
}
function fc_btn_HfpMailMsgNxtReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfMsg_Mc.btn_nxt_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfMsgUpdBtn();
   fc_com_HfMsgUpdSts();
}
function fc_btn_HfpMailMsgOffHookPressHdlr()
{
   MFExt.command(BID_MAILREAD_OFFHOOK,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfMsg_Mc.btn_offHook_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfMsg_Mc.btn_offHook_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_HfpMailMsgOffHookReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfMsg_Mc.btn_offHook_mc;
}
function fc_btn_HfpMailMsgOffHookReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfMsg_Mc.btn_offHook_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfMsgUpdBtn();
   fc_com_HfMsgUpdSts();
}
function fc_btn_HfpMailMsgRlyPressHdlr()
{
   MFExt.command(BID_MAILREAD_REPLY,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfMsg_Mc.btn_reply_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfMsg_Mc.btn_reply_mc.gotoAndStop(_global.nBtnPress);
   _root.All_HfMsg_Mc.btn_reply_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_HfpMailMsgRlyReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfMsg_Mc.btn_reply_mc;
}
function fc_btn_HfpMailMsgRlyReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfMsg_Mc.btn_reply_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfMsgUpdBtn();
   fc_com_HfMsgUpdSts();
}
function fc_btn_HfpMailMsgRdPlayPressHdlr()
{
   if(Number(bf_sts_HfMsg.STUP_HFMSG_STS_PLYSTS) == 1)
   {
      MFExt.command(BID_MAILREAD_PLAY,0);
   }
   else
   {
      MFExt.command(BID_MAILREAD_STOP,0);
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfMsg_Mc.btn_play_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfMsg_Mc.btn_play_mc.gotoAndStop(_global.nBtnPress);
   _root.All_HfMsg_Mc.btn_play_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_HfpMailMsgRdPlayReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfMsg_Mc.btn_play_mc;
}
function fc_btn_HfpMailMsgRdPlayReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfMsg_Mc.btn_play_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfMsgUpdBtn();
   fc_com_HfMsgUpdSts();
}
function fc_btn_HfpSrcBarPressHdlr()
{
   MFExt.command(BID_MAILREAD_MESSCRBAR);
}
