function fc_btn_VoiRecRptPressHdlr()
{
   MFExt.command(BID_VOICE_REPEAT,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Voi_All_Mc.btn_rpt_mc.tdn == ON)
   {
      return undefined;
   }
   Voi_All_Mc.fc_mcp_RptBtnChgCol(_global.nBtnPress);
   _root.Voi_All_Mc.btn_rpt_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_VoiRecRptReleaseHdlr",null);
   _root.tsw_inp = _root.Voi_All_Mc.btn_rpt_mc;
}
function fc_btn_VoiRecRptReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Voi_All_Mc.btn_rpt_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_VoiUpdBtn();
   fc_com_VoiUpdSts(bf_sts_Voi.STUP_VOIREC_STS_MOD);
}
function fc_btn_VoiRecCanclPressHdlr()
{
   MFExt.command(BID_VOICE_CANCEL,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Voi_All_Mc.btn_cancl_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Voi_All_Mc.fc_mcp_CanclBtnChgCol(_global.nBtnPress);
   _root.Voi_All_Mc.btn_cancl_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_VoiRecCanclReleaseHdlr",null);
   _root.tsw_inp = _root.Voi_All_Mc.btn_cancl_mc;
}
function fc_btn_VoiRecCanclReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Voi_All_Mc.btn_cancl_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_VoiUpdBtn();
   fc_com_VoiUpdSts(bf_sts_Voi.STUP_VOIREC_STS_MOD);
}
function fc_btn_VoiRecChgPressHdlr()
{
   MFExt.command(BID_VOICE_CHANGE,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Voi_All_Mc.btn_chang_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Voi_All_Mc.fc_mcp_ChgBtnChgCol(_global.nBtnPress);
   _root.Voi_All_Mc.btn_chang_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_VoiRecChgReleaseHdlr",null);
   _root.tsw_inp = _root.Voi_All_Mc.btn_chang_mc;
}
function fc_btn_VoiRecChgReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Voi_All_Mc.btn_chang_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_VoiUpdBtn();
   fc_com_VoiUpdSts(bf_sts_Voi.STUP_VOIREC_STS_MOD);
}
function fc_btn_VoiRecBckPressHdlr()
{
   MFExt.command(BID_VOICE_BACK,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Voi_All_Mc.btn_bck_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Voi_All_Mc.fc_mcp_BckBtnChgCol(_global.nBtnPress);
   _root.Voi_All_Mc.btn_bck_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_VoiRecBckReleaseHdlr",null);
   _root.tsw_inp = _root.Voi_All_Mc.btn_bck_mc;
}
function fc_btn_VoiRecBckReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Voi_All_Mc.btn_bck_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_VoiUpdBtn();
   fc_com_VoiUpdSts(bf_sts_Voi.STUP_VOIREC_STS_MOD);
}
function fc_btn_VoiRecTimPressHdlr()
{
   MFExt.command(BID_VOICE_TIME,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Voi_All_Mc.btn_tim_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Voi_All_Mc.fc_mcp_TimBtnChgCol(_global.nBtnPress);
   _root.Voi_All_Mc.btn_tim_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_VoiRecTimReleaseHdlr",null);
   _root.tsw_inp = _root.Voi_All_Mc.btn_tim_mc;
}
function fc_btn_VoiRecTimReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Voi_All_Mc.btn_tim_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_VoiUpdBtn();
   fc_com_VoiUpdSts(bf_sts_Voi.STUP_VOIREC_STS_MOD);
}
function fc_btn_VoiRecHelpLstUpPressHdlr()
{
   MFExt.command(BID_VOICE_LSTUP,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Voi_All_Mc.lst_ctrl_mc.lst_up_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Voi_All_Mc.fc_mcp_HelpLstUpBtnChgCol(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_VoiRecHelpLstUpReleaseHdlr",null);
   _root.tsw_inp = _root.Voi_All_Mc.lst_ctrl_mc.lst_up_mc;
}
function fc_btn_VoiRecHelpLstUpReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Voi_All_Mc.lst_ctrl_mc.lst_up_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_VoiUpdBtn();
   fc_com_VoiUpdSts(bf_sts_Voi.STUP_VOIREC_STS_MOD);
}
function fc_btn_VoiRecHelpLstDnPressHdlr()
{
   MFExt.command(BID_VOICE_LSTDWN,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Voi_All_Mc.lst_ctrl_mc.lst_dwn_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Voi_All_Mc.fc_mcp_HelpLstDnBtnChgCol(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_VoiRecHelpLstDnReleaseHdlr",null);
   _root.tsw_inp = _root.Voi_All_Mc.lst_ctrl_mc.lst_dwn_mc;
}
function fc_btn_VoiRecHelpLstDnReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Voi_All_Mc.lst_ctrl_mc.lst_dwn_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_VoiUpdBtn();
   fc_com_VoiUpdSts(bf_sts_Voi.STUP_VOIREC_STS_MOD);
}
function fc_btn_VoiRecLstUpPressHdlr()
{
   MFExt.command(BID_VOICE_LSTUP,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Voi_All_Mc.lst_up_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Voi_All_Mc.fc_mcp_LstUpBtnChgCol(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_VoiRecLstUpReleaseHdlr",null);
   _root.tsw_inp = _root.Voi_All_Mc.lst_up_mc;
}
function fc_btn_VoiRecLstUpReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Voi_All_Mc.lst_up_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_VoiUpdBtn();
   fc_com_VoiUpdSts(bf_sts_Voi.STUP_VOIREC_STS_MOD);
}
function fc_btn_VoiRecLstDnPressHdlr()
{
   MFExt.command(BID_VOICE_LSTDWN,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Voi_All_Mc.lst_dwn_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Voi_All_Mc.fc_mcp_LstDnBtnChgCol(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_VoiRecLstDnReleaseHdlr",null);
   _root.tsw_inp = _root.Voi_All_Mc.lst_dwn_mc;
}
function fc_btn_VoiRecLstDnReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Voi_All_Mc.lst_dwn_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_VoiUpdBtn();
   fc_com_VoiUpdSts(bf_sts_Voi.STUP_VOIREC_STS_MOD);
}
function fc_btn_VoiRevHelpSbrPressHdlr()
{
   MFExt.command(BID_VOICE_LSTSCL);
}
function fc_btn_VoiRecAvOpePressHdlr()
{
   MFExt.command(BID_VOICE_AVOPERATION,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Voi_All_Mc.btn_ope_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Voi_All_Mc.fc_mcp_AVOpeBtnChgCol(_global.nBtnPress);
   _root.Voi_All_Mc.btn_ope_mc.btn_text1.textColor = N_TXTCOLOR_BLACK;
   _root.Voi_All_Mc.btn_ope_mc.btn_text2.textColor = N_TXTCOLOR_BLACK;
   _root.Voi_All_Mc.btn_ope_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_VoiRecAvOpeReleaseHdlr",null);
   _root.tsw_inp = _root.Voi_All_Mc.btn_ope_mc;
}
function fc_btn_VoiRecAvOpeReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Voi_All_Mc.btn_ope_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_VoiUpdBtn();
   fc_com_VoiUpdSts(bf_sts_Voi.STUP_VOIREC_STS_MOD);
}
function fc_btn_VoiRecAvSrcPressHdlr()
{
   MFExt.command(BID_VOICE_AVSOURCE,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Voi_All_Mc.btn_src_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Voi_All_Mc.fc_mcp_AVSrcBtnChgCol(_global.nBtnPress);
   _root.Voi_All_Mc.btn_src_mc.btn_text1.textColor = N_TXTCOLOR_BLACK;
   _root.Voi_All_Mc.btn_src_mc.btn_text2.textColor = N_TXTCOLOR_BLACK;
   _root.Voi_All_Mc.btn_src_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_VoiRecAvSrcReleaseHdlr",null);
   _root.tsw_inp = _root.Voi_All_Mc.btn_src_mc;
}
function fc_btn_VoiRecAvSrcReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Voi_All_Mc.btn_src_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_VoiUpdBtn();
   fc_com_VoiUpdSts(bf_sts_Voi.STUP_VOIREC_STS_MOD);
}
function fc_btn_VoiRecPhonePressHdlr()
{
   MFExt.command(BID_VOICE_PHONE,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Voi_All_Mc.btn_phone_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Voi_All_Mc.fc_mcp_PhoneBtnChgCol(_global.nBtnPress);
   _root.Voi_All_Mc.btn_phone_mc.btn_text1.textColor = N_TXTCOLOR_BLACK;
   _root.Voi_All_Mc.btn_phone_mc.btn_text2.textColor = N_TXTCOLOR_BLACK;
   _root.Voi_All_Mc.btn_phone_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_VoiRecPhoneReleaseHdlr",null);
   _root.tsw_inp = _root.Voi_All_Mc.btn_phone_mc;
}
function fc_btn_VoiRecPhoneReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Voi_All_Mc.btn_phone_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_VoiUpdBtn();
   fc_com_VoiUpdSts(bf_sts_Voi.STUP_VOIREC_STS_MOD);
}
function fc_btn_VoiRecNaviPressHdlr()
{
   MFExt.command(BID_VOICE_NAVIGATION,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Voi_All_Mc.btn_nav_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Voi_All_Mc.fc_mcp_NaviBtnChgCol(_global.nBtnPress);
   _root.Voi_All_Mc.btn_nav_mc.btn_text1.textColor = N_TXTCOLOR_BLACK;
   _root.Voi_All_Mc.btn_nav_mc.btn_text2.textColor = N_TXTCOLOR_BLACK;
   _root.Voi_All_Mc.btn_nav_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_VoiRecNaviReleaseHdlr",null);
   _root.tsw_inp = _root.Voi_All_Mc.btn_nav_mc;
}
function fc_btn_VoiRecNaviReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Voi_All_Mc.btn_nav_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_VoiUpdBtn();
   fc_com_VoiUpdSts(bf_sts_Voi.STUP_VOIREC_STS_MOD);
}
function fc_btn_VoiNonPressHdlr()
{
   MFExt.command("00000");
}
