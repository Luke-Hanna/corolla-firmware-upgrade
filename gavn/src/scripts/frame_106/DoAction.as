function fc_com_VoiRecComSetHdlr()
{
   _root.Voi_All_Mc.btn_rpt_mc.onPress = fc_btn_VoiRecRptPressHdlr;
   _root.Voi_All_Mc.btn_rpt_mc.onRelease = _root.Voi_All_Mc.btn_rpt_mc.onReleaseOutside = fc_btn_VoiRecRptReleaseHdlr;
   _root.Voi_All_Mc.btn_cancl_mc.onPress = fc_btn_VoiRecCanclPressHdlr;
   _root.Voi_All_Mc.btn_cancl_mc.onRelease = _root.Voi_All_Mc.btn_cancl_mc.onReleaseOutside = fc_btn_VoiRecCanclReleaseHdlr;
   _root.Voi_All_Mc.btn_bck_mc.onPress = fc_btn_VoiRecBckPressHdlr;
   _root.Voi_All_Mc.btn_bck_mc.onRelease = _root.Voi_All_Mc.btn_bck_mc.onReleaseOutside = fc_btn_VoiRecBckReleaseHdlr;
   fc_com_VoiRecTimSetHdlr();
   _root.Voi_All_Mc.non_mc.onPress = fc_btn_VoiNonPressHdlr;
}
function fc_com_VoiRecComDelHdlr()
{
   delete _root.Voi_All_Mc.btn_rpt_mc.onPress;
   delete _root.Voi_All_Mc.btn_rpt_mc.onRelease;
   delete _root.Voi_All_Mc.btn_rpt_mc.onReleaseOutside;
   delete _root.Voi_All_Mc.btn_cancl_mc.onPress;
   delete _root.Voi_All_Mc.btn_cancl_mc.onRelease;
   delete _root.Voi_All_Mc.btn_cancl_mc.onReleaseOutside;
   delete _root.Voi_All_Mc.btn_bck_mc.onPress;
   delete _root.Voi_All_Mc.btn_bck_mc.onRelease;
   delete _root.Voi_All_Mc.btn_bck_mc.onReleaseOutside;
}
function fc_com_VoiRecChgSetHdlr()
{
   _root.Voi_All_Mc.btn_chang_mc.onPress = fc_btn_VoiRecChgPressHdlr;
   _root.Voi_All_Mc.btn_chang_mc.onRelease = _root.Voi_All_Mc.btn_chang_mc.onReleaseOutside = fc_btn_VoiRecChgReleaseHdlr;
}
function fc_com_VoiRecChgDelHdlr()
{
   delete _root.Voi_All_Mc.btn_chang_mc.onPress;
   delete _root.Voi_All_Mc.btn_chang_mc.onRelease;
   delete _root.Voi_All_Mc.btn_chang_mc.onReleaseOutside;
}
function fc_com_VoiRecTimSetHdlr()
{
   _root.Voi_All_Mc.btn_tim_mc.onPress = fc_btn_VoiRecTimPressHdlr;
   _root.Voi_All_Mc.btn_tim_mc.onRelease = _root.Voi_All_Mc.btn_tim_mc.onReleaseOutside = fc_btn_VoiRecTimReleaseHdlr;
}
function fc_com_VoiRecTimDelHdlr()
{
   delete _root.Voi_All_Mc.btn_tim_mc.onPress;
   delete _root.Voi_All_Mc.btn_tim_mc.onRelease;
   delete _root.Voi_All_Mc.btn_tim_mc.onReleaseOutside;
}
function fc_com_VoiRecHelpSetHdlr()
{
   _root.Voi_All_Mc.lst_ctrl_mc.lst_up_mc.onPress = fc_btn_VoiRecHelpLstUpPressHdlr;
   _root.Voi_All_Mc.lst_ctrl_mc.lst_up_mc.onRelease = _root.Voi_All_Mc.lst_ctrl_mc.lst_up_mc.onReleaseOutside = fc_btn_VoiRecHelpLstUpReleaseHdlr;
   _root.Voi_All_Mc.lst_ctrl_mc.lst_dwn_mc.onPress = fc_btn_VoiRecHelpLstDnPressHdlr;
   _root.Voi_All_Mc.lst_ctrl_mc.lst_dwn_mc.onRelease = _root.Voi_All_Mc.lst_ctrl_mc.lst_dwn_mc.onReleaseOutside = fc_btn_VoiRecHelpLstDnReleaseHdlr;
   _root.Voi_All_Mc.btn_ope_mc.onPress = fc_btn_VoiRecAvOpePressHdlr;
   _root.Voi_All_Mc.btn_ope_mc.onRelease = _root.Voi_All_Mc.btn_ope_mc.onReleaseOutside = fc_btn_VoiRecAvOpeReleaseHdlr;
   _root.Voi_All_Mc.btn_src_mc.onPress = fc_btn_VoiRecAvSrcPressHdlr;
   _root.Voi_All_Mc.btn_src_mc.onRelease = _root.Voi_All_Mc.btn_src_mc.onReleaseOutside = fc_btn_VoiRecAvSrcReleaseHdlr;
   _root.Voi_All_Mc.btn_phone_mc.onPress = fc_btn_VoiRecPhonePressHdlr;
   _root.Voi_All_Mc.btn_phone_mc.onRelease = _root.Voi_All_Mc.btn_phone_mc.onReleaseOutside = fc_btn_VoiRecPhoneReleaseHdlr;
   _root.Voi_All_Mc.btn_nav_mc.onPress = fc_btn_VoiRecNaviPressHdlr;
   _root.Voi_All_Mc.btn_nav_mc.onRelease = _root.Voi_All_Mc.btn_nav_mc.onReleaseOutside = fc_btn_VoiRecNaviReleaseHdlr;
   _root.Voi_All_Mc.lst_ctrl_mc.Pat_SclBase_Mc.onPress = fc_btn_VoiRevHelpSbrPressHdlr;
   _root.Voi_All_Mc.lst_ctrl_mc.ScrollBar_Mc.onPress = fc_btn_NonPressHdlr;
}
function fc_com_VoiRecHelpDelHdlr()
{
   delete _root.Voi_All_Mc.lst_ctrl_mc.lst_up_mc.onPress;
   delete _root.Voi_All_Mc.lst_ctrl_mc.lst_up_mc.onRelease;
   delete _root.Voi_All_Mc.lst_ctrl_mc.lst_up_mc.onReleaseOutside;
   delete _root.Voi_All_Mc.lst_ctrl_mc.lst_dwn_mc.onPress;
   delete _root.Voi_All_Mc.lst_ctrl_mc.lst_dwn_mc.onRelease;
   delete _root.Voi_All_Mc.lst_ctrl_mc.lst_dwn_mc.onReleaseOutside;
   delete _root.Voi_All_Mc.lst_ctrl_mc.Pat_SclBase_Mc.onPress;
   delete _root.Voi_All_Mc.lst_ctrl_mc.ScrollBar_Mc.onPress;
   delete _root.Voi_All_Mc.btn_ope_mc.onPress;
   delete _root.Voi_All_Mc.btn_ope_mc.onRelease;
   delete _root.Voi_All_Mc.btn_ope_mc.onReleaseOutside;
   delete _root.Voi_All_Mc.btn_src_mc.onPress;
   delete _root.Voi_All_Mc.btn_src_mc.onRelease;
   delete _root.Voi_All_Mc.btn_src_mc.onReleaseOutside;
   delete _root.Voi_All_Mc.btn_phone_mc.onPress;
   delete _root.Voi_All_Mc.btn_phone_mc.onRelease;
   delete _root.Voi_All_Mc.btn_phone_mc.onReleaseOutside;
   delete _root.Voi_All_Mc.btn_nav_mc.onPress;
   delete _root.Voi_All_Mc.btn_nav_mc.onRelease;
   delete _root.Voi_All_Mc.btn_nav_mc.onReleaseOutside;
}
function fc_com_VoiRecLstCtrlSetHdlr()
{
   _root.Voi_All_Mc.lst_up_mc.onPress = fc_btn_VoiRecLstUpPressHdlr;
   _root.Voi_All_Mc.lst_up_mc.onRelease = _root.Voi_All_Mc.lst_up_mc.onReleaseOutside = fc_btn_VoiRecLstUpReleaseHdlr;
   _root.Voi_All_Mc.lst_dwn_mc.onPress = fc_btn_VoiRecLstDnPressHdlr;
   _root.Voi_All_Mc.lst_dwn_mc.onRelease = _root.Voi_All_Mc.lst_dwn_mc.onReleaseOutside = fc_btn_VoiRecLstDnReleaseHdlr;
   _root.Voi_All_Mc.Pat_SclBase_Mc.onPress = fc_btn_VoiRevHelpSbrPressHdlr;
   _root.Voi_All_Mc.ScrollBar_Mc.onPress = fc_btn_NonPressHdlr;
}
function fc_com_VoiRecLstCtrlDelHdlr()
{
   delete _root.Voi_All_Mc.lst_up_mc.onPress;
   delete _root.Voi_All_Mc.lst_up_mc.onRelease;
   delete _root.Voi_All_Mc.lst_up_mc.onReleaseOutside;
   delete _root.Voi_All_Mc.lst_dwn_mc.onPress;
   delete _root.Voi_All_Mc.lst_dwn_mc.onRelease;
   delete _root.Voi_All_Mc.lst_dwn_mc.onReleaseOutside;
   delete _root.Voi_All_Mc.ScrollBar_Mc.onPress;
   delete _root.Voi_All_Mc.Pat_SclBase_Mc.onPress;
}
function fc_com_VoiBtnSetHdl(VdtMode)
{
   switch(VdtMode)
   {
      case M_VDT_MOD_OFF:
         fc_com_VoiRecComSetHdlr();
         fc_com_VoiRecTimSetHdlr();
         return;
      case M_VDT_MOD_HELP:
         fc_com_VoiRecComSetHdlr();
         fc_com_VoiRecTimSetHdlr();
         fc_com_VoiRecChgSetHdlr();
         fc_com_VoiRecHelpSetHdlr();
         return;
      case M_VDT_MOD_SART:
         fc_com_VoiRecComSetHdlr();
         return;
      case M_VDT_MOD_SALB:
         fc_com_VoiRecComSetHdlr();
         return;
      case M_VDT_MOD_SGNR:
         fc_com_VoiRecComSetHdlr();
         return;
      case M_VDT_MOD_SPLY:
         fc_com_VoiRecComSetHdlr();
         return;
      case M_VDT_MOD_SFLD:
         fc_com_VoiRecComSetHdlr();
         return;
      case M_VDT_MOD_PHONE:
         fc_com_VoiRecComSetHdlr();
         return;
      case M_VDT_MOD_NSEL:
         fc_com_VoiRecComSetHdlr();
         return;
      case M_VDT_MOD_CALL:
         fc_com_VoiRecComSetHdlr();
         return;
      case M_VDT_MOD_HSEL:
         fc_com_VoiRecComSetHdlr();
         return;
      case M_VDT_MOD_DIAL:
         fc_com_VoiRecComSetHdlr();
         return;
      case M_VDT_MOD_SDIAL:
         fc_com_VoiRecComSetHdlr();
         fc_com_VoiRecChgSetHdlr();
         fc_com_VoiRecLstCtrlSetHdlr();
         return;
      case M_VDT_MOD_HSTINC:
         fc_com_VoiRecComSetHdlr();
         fc_com_VoiRecChgSetHdlr();
         fc_com_VoiRecLstCtrlSetHdlr();
         return;
      case M_VDT_MOD_HSTOUT:
         fc_com_VoiRecComSetHdlr();
         fc_com_VoiRecChgSetHdlr();
         fc_com_VoiRecLstCtrlSetHdlr();
         return;
      default:
         return;
   }
}
function fc_com_VoiBtnDelHdl(VdtMode)
{
   switch(VdtMode)
   {
      case M_VDT_MOD_OFF:
         fc_com_VoiRecComDelHdlr();
         fc_com_VoiRecTimDelHdlr();
         return;
      case M_VDT_MOD_HELP:
         fc_com_VoiRecComDelHdlr();
         fc_com_VoiRecTimDelHdlr();
         fc_com_VoiRecChgDelHdlr();
         fc_com_VoiRecHelpDelHdlr();
         return;
      case M_VDT_MOD_SART:
         fc_com_VoiRecComDelHdlr();
         return;
      case M_VDT_MOD_SALB:
         fc_com_VoiRecComDelHdlr();
         return;
      case M_VDT_MOD_SGNR:
         fc_com_VoiRecComDelHdlr();
         return;
      case M_VDT_MOD_SPLY:
         fc_com_VoiRecComDelHdlr();
         return;
      case M_VDT_MOD_SFLD:
         fc_com_VoiRecComDelHdlr();
         return;
      case M_VDT_MOD_PHONE:
         fc_com_VoiRecComDelHdlr();
         return;
      case M_VDT_MOD_NSEL:
         fc_com_VoiRecComDelHdlr();
         return;
      case M_VDT_MOD_CALL:
         fc_com_VoiRecComDelHdlr();
         return;
      case M_VDT_MOD_HSEL:
         fc_com_VoiRecComDelHdlr();
         return;
      case M_VDT_MOD_DIAL:
         fc_com_VoiRecComDelHdlr();
         return;
      case M_VDT_MOD_SDIAL:
         fc_com_VoiRecComDelHdlr();
         fc_com_VoiRecChgDelHdlr();
         fc_com_VoiRecLstCtrlDelHdlr();
         return;
      case M_VDT_MOD_HSTINC:
         fc_com_VoiRecComDelHdlr();
         fc_com_VoiRecChgDelHdlr();
         fc_com_VoiRecLstCtrlDelHdlr();
         return;
      case M_VDT_MOD_HSTOUT:
         fc_com_VoiRecComDelHdlr();
         fc_com_VoiRecChgDelHdlr();
         fc_com_VoiRecLstCtrlDelHdlr();
         return;
      default:
         return;
   }
}
function fc_com_VoiUpdSts(VdtMode)
{
   switch(VdtMode)
   {
      case M_VDT_MOD_OFF:
         fc_mcp_VoiRecMainmenuUpdate();
         break;
      case M_VDT_MOD_HELP:
         fc_mcp_VoiRecHelpUpdate();
         break;
      case M_VDT_MOD_SART:
         fc_mcp_VoiRecSchArtistUpdate();
         break;
      case M_VDT_MOD_SALB:
         fc_mcp_VoiRecSchAlbumUpdate();
         break;
      case M_VDT_MOD_SGNR:
         fc_mcp_VoiRecSchGenreUpdate();
         break;
      case M_VDT_MOD_SPLY:
         fc_mcp_VoiRecSchPlyLstUpdate();
         break;
      case M_VDT_MOD_SFLD:
         fc_mcp_VoiRecSchFolderUpdate();
         break;
      case M_VDT_MOD_PHONE:
         fc_mcp_VoiRecPhoneMenuUpdate();
         break;
      case M_VDT_MOD_NSEL:
         fc_mcp_VoiRecLocChoiceUpdate();
         break;
      case M_VDT_MOD_CALL:
         fc_mcp_VoiRecCallingUpdate();
         break;
      case M_VDT_MOD_HSEL:
         fc_mcp_VoiRecLstChoiceUpdate();
         break;
      case M_VDT_MOD_SDIAL:
         fc_mcp_VoiRecSpeedDialUpdate();
         break;
      case M_VDT_MOD_HSTINC:
         fc_mcp_VoiRecHisInCallUpdate();
         break;
      case M_VDT_MOD_HSTOUT:
         fc_mcp_VoiRecHisOutCallUpdate();
         break;
      case M_VDT_MOD_DIAL:
         fc_mcp_VoiRecDialUpdate();
   }
   if(_root.tb_com_Msg[N_MSGMOD_SAV] == MSG_MCTYP_VOI)
   {
      _root.Voi_All_Mc.Pat_Voi_Icon_mc.gotoAndStop(2);
   }
   else
   {
      _root.Voi_All_Mc.Pat_Voi_Icon_mc.gotoAndStop(1);
   }
}
function fc_mcp_VoiRecMainmenuUpdate()
{
   fc_mcp_VoiRecBtnTextUpdate();
   fc_mcp_VoiRecMainmenuUpdStsStr();
}
function fc_mcp_VoiRecHelpUpdate()
{
   fc_mcp_VoiRecBtnTextUpdate();
   if(Number(bf_sts_Voi.STUP_VOIREC_STS_HELPLST1STS) == DRW_STSATR_CLR)
   {
      _root.Voi_All_Mc.lst_ctrl_mc.lst1_mc.gotoAndStop(N_OBFRAME);
   }
   else
   {
      _root.Voi_All_Mc.lst_ctrl_mc.lst1_mc.gotoAndStop(N_NDFRAME);
   }
   if(Number(bf_sts_Voi.STUP_VOIREC_STS_HELPLST2STS) == DRW_STSATR_CLR)
   {
      _root.Voi_All_Mc.lst_ctrl_mc.lst2_mc.gotoAndStop(N_OBFRAME);
   }
   else
   {
      _root.Voi_All_Mc.lst_ctrl_mc.lst2_mc.gotoAndStop(N_NDFRAME);
   }
   if(Number(bf_sts_Voi.STUP_VOIREC_STS_HELPLST3STS) == DRW_STSATR_CLR)
   {
      _root.Voi_All_Mc.lst_ctrl_mc.lst3_mc.gotoAndStop(N_OBFRAME);
   }
   else
   {
      _root.Voi_All_Mc.lst_ctrl_mc.lst3_mc.gotoAndStop(N_NDFRAME);
   }
   if(Number(bf_sts_Voi.STUP_VOIREC_STS_HELPLST4STS) == DRW_STSATR_CLR)
   {
      _root.Voi_All_Mc.lst_ctrl_mc.lst4_mc.gotoAndStop(N_OBFRAME);
   }
   else
   {
      _root.Voi_All_Mc.lst_ctrl_mc.lst4_mc.gotoAndStop(N_NDFRAME);
   }
   if(Number(bf_sts_Voi.STUP_VOIREC_STS_HELPLST5STS) == DRW_STSATR_CLR)
   {
      _root.Voi_All_Mc.lst_ctrl_mc.lst5_mc.gotoAndStop(N_OBFRAME);
   }
   else
   {
      _root.Voi_All_Mc.lst_ctrl_mc.lst5_mc.gotoAndStop(N_NDFRAME);
   }
   if(Number(bf_sts_Voi.STUP_VOIREC_STS_HELPLST6STS) == DRW_STSATR_CLR)
   {
      _root.Voi_All_Mc.lst_ctrl_mc.lst6_mc.gotoAndStop(N_OBFRAME);
   }
   else
   {
      _root.Voi_All_Mc.lst_ctrl_mc.lst6_mc.gotoAndStop(N_NDFRAME);
   }
   if(bf_sts_Voi.STUP_VOIREC_STS_HELPLST1STR == "******")
   {
      _root.Voi_All_Mc.lst_ctrl_mc.lst1_mc.lst_text.text = "";
      _root.Voi_All_Mc.lst_ctrl_mc.lst1_mc.Preset_Number_Mc.gotoAndStop(2);
   }
   else
   {
      _root.Voi_All_Mc.lst_ctrl_mc.lst1_mc.lst_text.text = bf_sts_Voi.STUP_VOIREC_STS_HELPLST1STR;
      _root.Voi_All_Mc.lst_ctrl_mc.lst1_mc.Preset_Number_Mc.gotoAndStop(1);
   }
   if(bf_sts_Voi.STUP_VOIREC_STS_HELPLST2STR == "******")
   {
      _root.Voi_All_Mc.lst_ctrl_mc.lst2_mc.lst_text.text = "";
      _root.Voi_All_Mc.lst_ctrl_mc.lst2_mc.Preset_Number_Mc.gotoAndStop(2);
   }
   else
   {
      _root.Voi_All_Mc.lst_ctrl_mc.lst2_mc.lst_text.text = bf_sts_Voi.STUP_VOIREC_STS_HELPLST2STR;
      _root.Voi_All_Mc.lst_ctrl_mc.lst2_mc.Preset_Number_Mc.gotoAndStop(1);
   }
   if(bf_sts_Voi.STUP_VOIREC_STS_HELPLST3STR == "******")
   {
      _root.Voi_All_Mc.lst_ctrl_mc.lst3_mc.lst_text.text = "";
      _root.Voi_All_Mc.lst_ctrl_mc.lst3_mc.Preset_Number_Mc.gotoAndStop(2);
   }
   else
   {
      _root.Voi_All_Mc.lst_ctrl_mc.lst3_mc.lst_text.text = bf_sts_Voi.STUP_VOIREC_STS_HELPLST3STR;
      _root.Voi_All_Mc.lst_ctrl_mc.lst3_mc.Preset_Number_Mc.gotoAndStop(1);
   }
   if(bf_sts_Voi.STUP_VOIREC_STS_HELPLST4STR == "******")
   {
      _root.Voi_All_Mc.lst_ctrl_mc.lst4_mc.lst_text.text = "";
      _root.Voi_All_Mc.lst_ctrl_mc.lst4_mc.Preset_Number_Mc.gotoAndStop(2);
   }
   else
   {
      _root.Voi_All_Mc.lst_ctrl_mc.lst4_mc.lst_text.text = bf_sts_Voi.STUP_VOIREC_STS_HELPLST4STR;
      _root.Voi_All_Mc.lst_ctrl_mc.lst4_mc.Preset_Number_Mc.gotoAndStop(1);
   }
   if(bf_sts_Voi.STUP_VOIREC_STS_HELPLST5STR == "******")
   {
      _root.Voi_All_Mc.lst_ctrl_mc.lst5_mc.lst_text.text = "";
      _root.Voi_All_Mc.lst_ctrl_mc.lst5_mc.Preset_Number_Mc.gotoAndStop(2);
   }
   else
   {
      _root.Voi_All_Mc.lst_ctrl_mc.lst5_mc.lst_text.text = bf_sts_Voi.STUP_VOIREC_STS_HELPLST5STR;
      _root.Voi_All_Mc.lst_ctrl_mc.lst5_mc.Preset_Number_Mc.gotoAndStop(1);
   }
   if(bf_sts_Voi.STUP_VOIREC_STS_HELPLST6STR == "******")
   {
      _root.Voi_All_Mc.lst_ctrl_mc.lst6_mc.lst_text.text = "";
      _root.Voi_All_Mc.lst_ctrl_mc.lst6_mc.Preset_Number_Mc.gotoAndStop(2);
   }
   else
   {
      _root.Voi_All_Mc.lst_ctrl_mc.lst6_mc.lst_text.text = bf_sts_Voi.STUP_VOIREC_STS_HELPLST6STR;
      _root.Voi_All_Mc.lst_ctrl_mc.lst6_mc.Preset_Number_Mc.gotoAndStop(1);
   }
   _root.Voi_All_Mc.Pat_SclBase_Mc.gotoAndStop(1);
   if(Number(bf_sts_Voi.STUP_VOIREC_STS_LSTSIZ) == 0)
   {
      _root.Voi_All_Mc.lst_ctrl_mc.ScrollBar_Mc._height = 0;
   }
   else
   {
      _root.Voi_All_Mc.lst_ctrl_mc.ScrollBar_Mc._y = 42 + Number(bf_sts_Voi.STUP_VOIREC_STS_LSTOFS);
      _root.Voi_All_Mc.lst_ctrl_mc.ScrollBar_Mc._height = Number(bf_sts_Voi.STUP_VOIREC_STS_LSTSIZ);
   }
   fc_mcp_VoiRecHelpUpdStsStr();
}
function fc_mcp_VoiRecSchArtistUpdate()
{
   fc_mcp_VoiRecBtnTextUpdate();
   _root.Voi_All_Mc.lst_name_mc.gotoAndStop(N_OBFRAME);
   fc_mcp_VoiRecSchArtistUpdStsStr();
}
function fc_mcp_VoiRecSchAlbumUpdate()
{
   fc_mcp_VoiRecBtnTextUpdate();
   _root.Voi_All_Mc.lst_name_mc.gotoAndStop(N_OBFRAME);
   fc_mcp_VoiRecSchFolderUpdStsStr();
}
function fc_mcp_VoiRecSchGenreUpdate()
{
   fc_mcp_VoiRecBtnTextUpdate();
   _root.Voi_All_Mc.lst_name_mc.gotoAndStop(N_OBFRAME);
   fc_mcp_VoiRecSchGenreUpdStsStr();
}
function fc_mcp_VoiRecSchPlyLstUpdate()
{
   fc_mcp_VoiRecBtnTextUpdate();
   _root.Voi_All_Mc.lst_name_mc.gotoAndStop(N_OBFRAME);
   fc_mcp_VoiRecSchPlyLstUpdStsStr();
}
function fc_mcp_VoiRecSchFolderUpdate()
{
   fc_mcp_VoiRecBtnTextUpdate();
   _root.Voi_All_Mc.lst_name_mc.gotoAndStop(N_OBFRAME);
   fc_mcp_VoiRecSchFolderUpdStsStr();
}
function fc_mcp_VoiRecPhoneMenuUpdate()
{
   fc_mcp_VoiRecBtnTextUpdate();
   _root.Voi_All_Mc.title_txt.text = bf_sts_Voi.STUP_VOIREC_STR_PHMNTITLE;
   arr_handsfree_sts[0] = Number(_root.bf_sts_Voi.STUP_VOIREC_STS_PHOMENULST1STS);
   arr_handsfree_sts[1] = Number(_root.bf_sts_Voi.STUP_VOIREC_STS_PHOMENULST2STS);
   arr_handsfree_sts[2] = Number(_root.bf_sts_Voi.STUP_VOIREC_STS_PHOMENULST3STS);
   arr_handsfree_sts[3] = Number(_root.bf_sts_Voi.STUP_VOIREC_STS_PHOMENULST4STS);
   arr_handsfree_sts[4] = Number(_root.bf_sts_Voi.STUP_VOIREC_STS_PHOMENULST5STS);
   arr_handsfree_sts[5] = Number(_root.bf_sts_Voi.STUP_VOIREC_STS_PHOMENULST6STS);
   arr_handsfree_lstmc[0] = _root.Voi_All_Mc.lst1_mc;
   arr_handsfree_lstmc[1] = _root.Voi_All_Mc.lst2_mc;
   arr_handsfree_lstmc[2] = _root.Voi_All_Mc.lst3_mc;
   arr_handsfree_lstmc[3] = _root.Voi_All_Mc.lst4_mc;
   arr_handsfree_lstmc[4] = _root.Voi_All_Mc.lst5_mc;
   arr_handsfree_lstmc[5] = _root.Voi_All_Mc.lst6_mc;
   var _loc5_ = new Array(bf_sts_Voi.STUP_VOIREC_STR_PHOMENULST1,bf_sts_Voi.STUP_VOIREC_STR_PHOMENULST2,bf_sts_Voi.STUP_VOIREC_STR_PHOMENULST3,bf_sts_Voi.STUP_VOIREC_STR_PHOMENULST4,bf_sts_Voi.STUP_VOIREC_STR_PHOMENULST5,bf_sts_Voi.STUP_VOIREC_STR_PHOMENULST6);
   var _loc2_;
   var _loc3_ = 0;
   _loc2_ = 0;
   while(_loc2_ < 6)
   {
      if(arr_handsfree_sts[_loc2_] == DRW_STSATR_OFF)
      {
         arr_handsfree_lstmc[_loc3_].gotoAndStop(N_OBFRAME);
         arr_handsfree_lstmc[_loc3_].lst_text.text = _loc5_[_loc2_];
         _loc3_ = _loc3_ + 1;
      }
      _loc2_ = _loc2_ + 1;
   }
   var _loc4_;
   _loc4_ = 6 - _loc3_;
   while(_loc4_ > 0)
   {
      arr_handsfree_lstmc[6 - _loc4_].gotoAndStop(1);
      _loc4_ = _loc4_ - 1;
   }
}
function fc_mcp_VoiRecLocChoiceUpdate()
{
   fc_mcp_VoiRecBtnTextUpdate();
   _root.Voi_All_Mc.name_text.text = bf_sts_Voi.STUP_VOIREC_STR_LCTCHCNAME + " " + bf_sts_Voi.STUP_VOIREC_STS_LCTCHCNAME;
   arr_locachoice_sts[0] = bf_sts_Voi.STUP_VOIREC_STS_LCTCHCLST1STS;
   arr_locachoice_sts[1] = bf_sts_Voi.STUP_VOIREC_STS_LCTCHCLST2STS;
   arr_locachoice_sts[2] = bf_sts_Voi.STUP_VOIREC_STS_LCTCHCLST3STS;
   arr_locachoice_sts[3] = bf_sts_Voi.STUP_VOIREC_STS_LCTCHCLST4STS;
   arr_locachoice_lstmc[0] = _root.Voi_All_Mc.LClst1_mc;
   arr_locachoice_lstmc[1] = _root.Voi_All_Mc.LClst2_mc;
   arr_locachoice_lstmc[2] = _root.Voi_All_Mc.LClst3_mc;
   arr_locachoice_lstmc[3] = _root.Voi_All_Mc.LClst4_mc;
   arr_locachoice_basemc[0] = _root.Voi_All_Mc.locationlst1_mc;
   arr_locachoice_basemc[1] = _root.Voi_All_Mc.locationlst2_mc;
   arr_locachoice_basemc[2] = _root.Voi_All_Mc.locationlst3_mc;
   arr_locachoice_basemc[3] = _root.Voi_All_Mc.locationlst4_mc;
   arr_locachoice_basetext[0] = bf_sts_Voi.STUP_VOIREC_STS_LCTCHCLST1VAL;
   arr_locachoice_basetext[1] = bf_sts_Voi.STUP_VOIREC_STS_LCTCHCLST2VAL;
   arr_locachoice_basetext[2] = bf_sts_Voi.STUP_VOIREC_STS_LCTCHCLST3VAL;
   arr_locachoice_basetext[3] = bf_sts_Voi.STUP_VOIREC_STS_LCTCHCLST4VAL;
   var _loc3_;
   var _loc2_ = 0;
   _loc3_ = 0;
   while(_loc3_ < 4)
   {
      if(Number(arr_locachoice_sts[_loc3_]) == DRW_STSATR_OFF)
      {
         arr_locachoice_lstmc[_loc2_].gotoAndStop(N_OBFRAME);
         arr_locachoice_basemc[_loc2_].gotoAndStop(N_OBFRAME);
         arr_locachoice_basemc[_loc2_].lst_text.text = arr_locachoice_basetext[_loc3_];
         _loc2_ = _loc2_ + 1;
      }
      else
      {
         arr_locachoice_lstmc[_loc2_].gotoAndStop(1);
         arr_locachoice_basemc[_loc2_].gotoAndStop(1);
      }
      _loc3_ = _loc3_ + 1;
   }
   fc_mcp_VoiRecLocChoiceUpdStsStr();
}
function fc_mcp_VoiRecCallingUpdate()
{
   fc_mcp_VoiRecBtnTextUpdate();
   _root.Voi_All_Mc.callname_text.text = bf_sts_Voi.STUP_VOIREC_STR_CALLNAMETXT + " " + bf_sts_Voi.STUP_VOIREC_STS_CALLNAME;
   _root.Voi_All_Mc.callhome_text.text = bf_sts_Voi.STUP_VOIREC_STS_LOCATION + " " + bf_sts_Voi.STUP_VOIREC_STS_LOCATIONNUM;
   _root.Voi_All_Mc.callComand1_mc.gotoAndStop(N_OBFRAME);
   _root.Voi_All_Mc.callComand2_mc.gotoAndStop(N_OBFRAME);
   fc_mcp_VoiRecCallingUpdStsStr();
}
function fc_mcp_VoiRecLstChoiceUpdate()
{
   fc_mcp_VoiRecBtnTextUpdate();
   if(Number(bf_sts_Voi.STUP_VOIREC_STS_LSTCHCLST1STS) == DRW_STSATR_OFF)
   {
      _root.Voi_All_Mc.numlst1_mc.gotoAndStop(N_OBFRAME);
      _root.Voi_All_Mc.lstchoicebase1_mc.gotoAndStop(N_OBFRAME);
   }
   else
   {
      _root.Voi_All_Mc.numlst1_mc.gotoAndStop(1);
      _root.Voi_All_Mc.lstchoicebase1_mc.gotoAndStop(1);
   }
   if(Number(bf_sts_Voi.STUP_VOIREC_STS_LSTCHCLST2STS) == DRW_STSATR_OFF)
   {
      _root.Voi_All_Mc.numlst2_mc.gotoAndStop(N_OBFRAME);
      _root.Voi_All_Mc.lstchoicebase2_mc.gotoAndStop(N_OBFRAME);
   }
   else
   {
      _root.Voi_All_Mc.numlst2_mc.gotoAndStop(1);
      _root.Voi_All_Mc.lstchoicebase2_mc.gotoAndStop(1);
   }
   if(Number(bf_sts_Voi.STUP_VOIREC_STS_LSTCHCLST3STS) == DRW_STSATR_OFF)
   {
      _root.Voi_All_Mc.numlst3_mc.gotoAndStop(N_OBFRAME);
      _root.Voi_All_Mc.lstchoicebase3_mc.gotoAndStop(N_OBFRAME);
   }
   else
   {
      _root.Voi_All_Mc.numlst3_mc.gotoAndStop(1);
      _root.Voi_All_Mc.lstchoicebase3_mc.gotoAndStop(1);
   }
   _root.Voi_All_Mc.lstchoicebase1_mc.name_text.text = bf_sts_Voi.STUP_VOIREC_STS_LSTCHCLST1NAME;
   _root.Voi_All_Mc.lstchoicebase2_mc.name_text.text = bf_sts_Voi.STUP_VOIREC_STS_LSTCHCLST2NAME;
   _root.Voi_All_Mc.lstchoicebase3_mc.name_text.text = bf_sts_Voi.STUP_VOIREC_STS_LSTCHCLST3NAME;
   _root.Voi_All_Mc.lstchoicebase1_mc.num_text.text = bf_sts_Voi.STUP_VOIREC_STS_LSTCHCLST1L + " : " + bf_sts_Voi.STUP_VOIREC_STS_LSTCHCLST1R;
   _root.Voi_All_Mc.lstchoicebase2_mc.num_text.text = bf_sts_Voi.STUP_VOIREC_STS_LSTCHCLST2L + " : " + bf_sts_Voi.STUP_VOIREC_STS_LSTCHCLST2R;
   _root.Voi_All_Mc.lstchoicebase3_mc.num_text.text = bf_sts_Voi.STUP_VOIREC_STS_LSTCHCLST3L + " : " + bf_sts_Voi.STUP_VOIREC_STS_LSTCHCLST3R;
   _root.Voi_All_Mc.numlst1_mc.lst_text.text = "1";
   _root.Voi_All_Mc.numlst2_mc.lst_text.text = "2";
   _root.Voi_All_Mc.numlst3_mc.lst_text.text = "3";
   fc_mcp_VoiRecLstChoiceUpdStsStr();
}
function fc_mcp_VoiRecSpeedDialUpdate()
{
   fc_mcp_VoiRecBtnTextUpdate();
   if(Number(bf_sts_Voi.STUP_VOIREC_STS_SPDDIALLST1STS) == DRW_STSATR_OFF)
   {
      _root.Voi_All_Mc.SDlst1_mc.gotoAndStop(N_OBFRAME);
      _root.Voi_All_Mc.base1_mc.gotoAndStop(N_OBFRAME);
      _root.Voi_All_Mc.base1_mc.ttext._width = 223;
   }
   else
   {
      _root.Voi_All_Mc.SDlst1_mc.gotoAndStop(N_NDFRAME);
      _root.Voi_All_Mc.base1_mc.gotoAndStop(N_NDFRAME);
   }
   if(Number(bf_sts_Voi.STUP_VOIREC_STS_SPDDIALLST2STS) == DRW_STSATR_OFF)
   {
      _root.Voi_All_Mc.SDlst2_mc.gotoAndStop(N_OBFRAME);
      _root.Voi_All_Mc.base2_mc.gotoAndStop(N_OBFRAME);
      _root.Voi_All_Mc.base2_mc.ttext._width = 223;
   }
   else
   {
      _root.Voi_All_Mc.SDlst2_mc.gotoAndStop(N_NDFRAME);
      _root.Voi_All_Mc.base2_mc.gotoAndStop(N_NDFRAME);
   }
   if(Number(bf_sts_Voi.STUP_VOIREC_STS_SPDDIALLST3STS) == DRW_STSATR_OFF)
   {
      _root.Voi_All_Mc.SDlst3_mc.gotoAndStop(N_OBFRAME);
      _root.Voi_All_Mc.base3_mc.gotoAndStop(N_OBFRAME);
      _root.Voi_All_Mc.base3_mc.ttext._width = 223;
   }
   else
   {
      _root.Voi_All_Mc.SDlst3_mc.gotoAndStop(N_NDFRAME);
      _root.Voi_All_Mc.base3_mc.gotoAndStop(N_NDFRAME);
   }
   if(Number(bf_sts_Voi.STUP_VOIREC_STS_SPDDIALLST4STS) == DRW_STSATR_OFF)
   {
      _root.Voi_All_Mc.SDlst4_mc.gotoAndStop(N_OBFRAME);
      _root.Voi_All_Mc.base4_mc.gotoAndStop(N_OBFRAME);
      _root.Voi_All_Mc.base4_mc.ttext._width = 223;
   }
   else
   {
      _root.Voi_All_Mc.SDlst4_mc.gotoAndStop(N_NDFRAME);
      _root.Voi_All_Mc.base4_mc.gotoAndStop(N_NDFRAME);
   }
   if(Number(bf_sts_Voi.STUP_VOIREC_STS_SPDDIALLST5STS) == DRW_STSATR_OFF)
   {
      _root.Voi_All_Mc.SDlst5_mc.gotoAndStop(N_OBFRAME);
      _root.Voi_All_Mc.base5_mc.gotoAndStop(N_OBFRAME);
      _root.Voi_All_Mc.base5_mc.ttext._width = 223;
   }
   else
   {
      _root.Voi_All_Mc.SDlst5_mc.gotoAndStop(N_NDFRAME);
      _root.Voi_All_Mc.base5_mc.gotoAndStop(N_NDFRAME);
   }
   _root.Voi_All_Mc.SDlst1_mc.lst_text.text = bf_sts_Voi.STUP_VOIREC_STS_SPDDIALLSTNO1;
   _root.Voi_All_Mc.SDlst2_mc.lst_text.text = bf_sts_Voi.STUP_VOIREC_STS_SPDDIALLSTNO2;
   _root.Voi_All_Mc.SDlst3_mc.lst_text.text = bf_sts_Voi.STUP_VOIREC_STS_SPDDIALLSTNO3;
   _root.Voi_All_Mc.SDlst4_mc.lst_text.text = bf_sts_Voi.STUP_VOIREC_STS_SPDDIALLSTNO4;
   _root.Voi_All_Mc.SDlst5_mc.lst_text.text = bf_sts_Voi.STUP_VOIREC_STS_SPDDIALLSTNO5;
   _root.Voi_All_Mc.base1_mc.ttext.text = bf_sts_Voi.STUP_VOIREC_STS_SPDDIALLST1;
   _root.Voi_All_Mc.base2_mc.ttext.text = bf_sts_Voi.STUP_VOIREC_STS_SPDDIALLST2;
   _root.Voi_All_Mc.base3_mc.ttext.text = bf_sts_Voi.STUP_VOIREC_STS_SPDDIALLST3;
   _root.Voi_All_Mc.base4_mc.ttext.text = bf_sts_Voi.STUP_VOIREC_STS_SPDDIALLST4;
   _root.Voi_All_Mc.base5_mc.ttext.text = bf_sts_Voi.STUP_VOIREC_STS_SPDDIALLST5;
   _root.Voi_All_Mc.Pat_SclBase_Mc.gotoAndStop(1);
   if(Number(bf_sts_Voi.STUP_VOIREC_STS_LSTSIZ) == 0)
   {
      _root.Voi_All_Mc.ScrollBar_Mc._height = 0;
   }
   else
   {
      _root.Voi_All_Mc.ScrollBar_Mc._y = 95 + Number(bf_sts_Voi.STUP_VOIREC_STS_LSTOFS);
      _root.Voi_All_Mc.ScrollBar_Mc._height = Number(bf_sts_Voi.STUP_VOIREC_STS_LSTSIZ);
   }
   fc_mcp_VoiRecSpeedDialUpdStsStr();
}
function fc_mcp_VoiRecHisInCallUpdate()
{
   fc_mcp_VoiRecBtnTextUpdate();
   if(DRW_STSATR_OFF == Number(bf_sts_Voi.STUP_VOIREC_STS_HISGOINGSTS))
   {
      _root.Voi_All_Mc.InOutChange_mc.gotoAndStop(N_OBFRAME);
   }
   else
   {
      _root.Voi_All_Mc.InOutChange_mc.gotoAndStop(N_NDFRAME);
   }
   if(Number(bf_sts_Voi.STUP_VOIREC_STS_HISLST1STS) == DRW_STSATR_OFF)
   {
      _root.Voi_All_Mc.historyLst1_mc.gotoAndStop(N_OBFRAME);
      _root.Voi_All_Mc.base1_mc.gotoAndStop(N_OBFRAME);
   }
   else
   {
      _root.Voi_All_Mc.historyLst1_mc.gotoAndStop(N_NDFRAME);
      _root.Voi_All_Mc.base1_mc.gotoAndStop(N_NDFRAME);
   }
   if(Number(bf_sts_Voi.STUP_VOIREC_STS_HISLST2STS) == DRW_STSATR_OFF)
   {
      _root.Voi_All_Mc.historyLst2_mc.gotoAndStop(N_OBFRAME);
      _root.Voi_All_Mc.base2_mc.gotoAndStop(N_OBFRAME);
   }
   else
   {
      _root.Voi_All_Mc.historyLst2_mc.gotoAndStop(N_NDFRAME);
      _root.Voi_All_Mc.base2_mc.gotoAndStop(N_NDFRAME);
   }
   if(Number(bf_sts_Voi.STUP_VOIREC_STS_HISLST3STS) == DRW_STSATR_OFF)
   {
      _root.Voi_All_Mc.historyLst3_mc.gotoAndStop(N_OBFRAME);
      _root.Voi_All_Mc.base3_mc.gotoAndStop(N_OBFRAME);
   }
   else
   {
      _root.Voi_All_Mc.historyLst3_mc.gotoAndStop(N_NDFRAME);
      _root.Voi_All_Mc.base3_mc.gotoAndStop(N_NDFRAME);
   }
   if(Number(bf_sts_Voi.STUP_VOIREC_STS_HISLST4STS) == DRW_STSATR_OFF)
   {
      _root.Voi_All_Mc.historyLst4_mc.gotoAndStop(N_OBFRAME);
      _root.Voi_All_Mc.base4_mc.gotoAndStop(N_OBFRAME);
   }
   else
   {
      _root.Voi_All_Mc.historyLst4_mc.gotoAndStop(N_NDFRAME);
      _root.Voi_All_Mc.base4_mc.gotoAndStop(N_NDFRAME);
   }
   if(Number(bf_sts_Voi.STUP_VOIREC_STS_HISLST5STS) == DRW_STSATR_OFF)
   {
      _root.Voi_All_Mc.historyLst5_mc.gotoAndStop(N_OBFRAME);
      _root.Voi_All_Mc.base5_mc.gotoAndStop(N_OBFRAME);
   }
   else
   {
      _root.Voi_All_Mc.historyLst5_mc.gotoAndStop(N_NDFRAME);
      _root.Voi_All_Mc.base5_mc.gotoAndStop(N_NDFRAME);
   }
   if(Number(bf_sts_Voi.STUP_VOIREC_STS_HISLST1ICON) == DRW_STSATR_OFF)
   {
      _root.Voi_All_Mc.MissedCall1_mc.gotoAndStop(N_OBFRAME);
      _root.Voi_All_Mc.base1_mc.ttext._width = 185;
   }
   else
   {
      _root.Voi_All_Mc.MissedCall1_mc.gotoAndStop(N_NDFRAME);
      _root.Voi_All_Mc.base1_mc.ttext._width = 223;
   }
   if(Number(bf_sts_Voi.STUP_VOIREC_STS_HISLST2ICON) == DRW_STSATR_OFF)
   {
      _root.Voi_All_Mc.MissedCall2_mc.gotoAndStop(N_OBFRAME);
      _root.Voi_All_Mc.base2_mc.ttext._width = 185;
   }
   else
   {
      _root.Voi_All_Mc.MissedCall2_mc.gotoAndStop(N_NDFRAME);
      _root.Voi_All_Mc.base2_mc.ttext._width = 223;
   }
   if(Number(bf_sts_Voi.STUP_VOIREC_STS_HISLST3ICON) == DRW_STSATR_OFF)
   {
      _root.Voi_All_Mc.MissedCall3_mc.gotoAndStop(N_OBFRAME);
      _root.Voi_All_Mc.base3_mc.ttext._width = 185;
   }
   else
   {
      _root.Voi_All_Mc.MissedCall3_mc.gotoAndStop(N_NDFRAME);
      _root.Voi_All_Mc.base3_mc.ttext._width = 223;
   }
   if(Number(bf_sts_Voi.STUP_VOIREC_STS_HISLST4ICON) == DRW_STSATR_OFF)
   {
      _root.Voi_All_Mc.MissedCall4_mc.gotoAndStop(N_OBFRAME);
      _root.Voi_All_Mc.base4_mc.ttext._width = 185;
   }
   else
   {
      _root.Voi_All_Mc.MissedCall4_mc.gotoAndStop(N_NDFRAME);
      _root.Voi_All_Mc.base4_mc.ttext._width = 223;
   }
   if(Number(bf_sts_Voi.STUP_VOIREC_STS_HISLST5ICON) == DRW_STSATR_OFF)
   {
      _root.Voi_All_Mc.MissedCall5_mc.gotoAndStop(N_OBFRAME);
      _root.Voi_All_Mc.base5_mc.ttext._width = 185;
   }
   else
   {
      _root.Voi_All_Mc.MissedCall5_mc.gotoAndStop(N_NDFRAME);
      _root.Voi_All_Mc.base5_mc.ttext._width = 223;
   }
   _root.Voi_All_Mc.historyLst1_mc.lst_text.text = bf_sts_Voi.STUP_VOIREC_STS_HISLST1VAL;
   _root.Voi_All_Mc.historyLst2_mc.lst_text.text = bf_sts_Voi.STUP_VOIREC_STS_HISLST2VAL;
   _root.Voi_All_Mc.historyLst3_mc.lst_text.text = bf_sts_Voi.STUP_VOIREC_STS_HISLST3VAL;
   _root.Voi_All_Mc.historyLst4_mc.lst_text.text = bf_sts_Voi.STUP_VOIREC_STS_HISLST4VAL;
   _root.Voi_All_Mc.historyLst5_mc.lst_text.text = bf_sts_Voi.STUP_VOIREC_STS_HISLST5VAL;
   _root.Voi_All_Mc.base1_mc.ttext.text = bf_sts_Voi.STUP_VOIREC_STS_HISLST1;
   _root.Voi_All_Mc.base2_mc.ttext.text = bf_sts_Voi.STUP_VOIREC_STS_HISLST2;
   _root.Voi_All_Mc.base3_mc.ttext.text = bf_sts_Voi.STUP_VOIREC_STS_HISLST3;
   _root.Voi_All_Mc.base4_mc.ttext.text = bf_sts_Voi.STUP_VOIREC_STS_HISLST4;
   _root.Voi_All_Mc.base5_mc.ttext.text = bf_sts_Voi.STUP_VOIREC_STS_HISLST5;
   _root.Voi_All_Mc.Pat_SclBase_Mc.gotoAndStop(1);
   if(Number(bf_sts_Voi.STUP_VOIREC_STS_LSTSIZ) == 0)
   {
      _root.Voi_All_Mc.ScrollBar_Mc._height = 0;
   }
   else
   {
      _root.Voi_All_Mc.ScrollBar_Mc._y = 95 + Number(bf_sts_Voi.STUP_VOIREC_STS_LSTOFS);
      _root.Voi_All_Mc.ScrollBar_Mc._height = Number(bf_sts_Voi.STUP_VOIREC_STS_LSTSIZ);
   }
   fc_mcp_VoiRecHisInCallUpdStsStr();
}
function fc_mcp_VoiRecHisOutCallUpdate()
{
   fc_mcp_VoiRecBtnTextUpdate();
   if(DRW_STSATR_OFF == Number(bf_sts_Voi.STUP_VOIREC_STS_HISGOINGSTS))
   {
      _root.Voi_All_Mc.InOutChange_mc.gotoAndStop(N_OBFRAME);
   }
   else
   {
      _root.Voi_All_Mc.InOutChange_mc.gotoAndStop(N_NDFRAME);
   }
   if(Number(bf_sts_Voi.STUP_VOIREC_STS_HISLST1STS) == DRW_STSATR_OFF)
   {
      _root.Voi_All_Mc.historyLst1_mc.gotoAndStop(N_OBFRAME);
      _root.Voi_All_Mc.base1_mc.gotoAndStop(N_OBFRAME);
      _root.Voi_All_Mc.base1_mc.ttext._width = 223;
   }
   else
   {
      _root.Voi_All_Mc.historyLst1_mc.gotoAndStop(N_NDFRAME);
      _root.Voi_All_Mc.base1_mc.gotoAndStop(N_NDFRAME);
   }
   if(Number(bf_sts_Voi.STUP_VOIREC_STS_HISLST2STS) == DRW_STSATR_OFF)
   {
      _root.Voi_All_Mc.historyLst2_mc.gotoAndStop(N_OBFRAME);
      _root.Voi_All_Mc.base2_mc.gotoAndStop(N_OBFRAME);
      _root.Voi_All_Mc.base2_mc.ttext._width = 223;
   }
   else
   {
      _root.Voi_All_Mc.historyLst2_mc.gotoAndStop(N_NDFRAME);
      _root.Voi_All_Mc.base2_mc.gotoAndStop(N_NDFRAME);
   }
   if(Number(bf_sts_Voi.STUP_VOIREC_STS_HISLST3STS) == DRW_STSATR_OFF)
   {
      _root.Voi_All_Mc.historyLst3_mc.gotoAndStop(N_OBFRAME);
      _root.Voi_All_Mc.base3_mc.gotoAndStop(N_OBFRAME);
      _root.Voi_All_Mc.base3_mc.ttext._width = 223;
   }
   else
   {
      _root.Voi_All_Mc.historyLst3_mc.gotoAndStop(N_NDFRAME);
      _root.Voi_All_Mc.base3_mc.gotoAndStop(N_NDFRAME);
   }
   if(Number(bf_sts_Voi.STUP_VOIREC_STS_HISLST4STS) == DRW_STSATR_OFF)
   {
      _root.Voi_All_Mc.historyLst4_mc.gotoAndStop(N_OBFRAME);
      _root.Voi_All_Mc.base4_mc.gotoAndStop(N_OBFRAME);
      _root.Voi_All_Mc.base4_mc.ttext._width = 223;
   }
   else
   {
      _root.Voi_All_Mc.historyLst4_mc.gotoAndStop(N_NDFRAME);
      _root.Voi_All_Mc.base4_mc.gotoAndStop(N_NDFRAME);
   }
   if(Number(bf_sts_Voi.STUP_VOIREC_STS_HISLST5STS) == DRW_STSATR_OFF)
   {
      _root.Voi_All_Mc.historyLst5_mc.gotoAndStop(N_OBFRAME);
      _root.Voi_All_Mc.base5_mc.gotoAndStop(N_OBFRAME);
      _root.Voi_All_Mc.base5_mc.ttext._width = 223;
   }
   else
   {
      _root.Voi_All_Mc.historyLst5_mc.gotoAndStop(N_NDFRAME);
      _root.Voi_All_Mc.base5_mc.gotoAndStop(N_NDFRAME);
   }
   _root.Voi_All_Mc.historyLst1_mc.lst_text.text = bf_sts_Voi.STUP_VOIREC_STS_HISLST1VAL;
   _root.Voi_All_Mc.historyLst2_mc.lst_text.text = bf_sts_Voi.STUP_VOIREC_STS_HISLST2VAL;
   _root.Voi_All_Mc.historyLst3_mc.lst_text.text = bf_sts_Voi.STUP_VOIREC_STS_HISLST3VAL;
   _root.Voi_All_Mc.historyLst4_mc.lst_text.text = bf_sts_Voi.STUP_VOIREC_STS_HISLST4VAL;
   _root.Voi_All_Mc.historyLst5_mc.lst_text.text = bf_sts_Voi.STUP_VOIREC_STS_HISLST5VAL;
   _root.Voi_All_Mc.base1_mc.ttext.text = bf_sts_Voi.STUP_VOIREC_STS_HISLST1;
   _root.Voi_All_Mc.base2_mc.ttext.text = bf_sts_Voi.STUP_VOIREC_STS_HISLST2;
   _root.Voi_All_Mc.base3_mc.ttext.text = bf_sts_Voi.STUP_VOIREC_STS_HISLST3;
   _root.Voi_All_Mc.base4_mc.ttext.text = bf_sts_Voi.STUP_VOIREC_STS_HISLST4;
   _root.Voi_All_Mc.base5_mc.ttext.text = bf_sts_Voi.STUP_VOIREC_STS_HISLST5;
   _root.Voi_All_Mc.Pat_SclBase_Mc.gotoAndStop(1);
   if(Number(bf_sts_Voi.STUP_VOIREC_STS_LSTSIZ) == 0)
   {
      _root.Voi_All_Mc.ScrollBar_Mc._height = 0;
   }
   else
   {
      _root.Voi_All_Mc.ScrollBar_Mc._y = 95 + Number(bf_sts_Voi.STUP_VOIREC_STS_LSTOFS);
      _root.Voi_All_Mc.ScrollBar_Mc._height = Number(bf_sts_Voi.STUP_VOIREC_STS_LSTSIZ);
   }
   fc_mcp_VoiRecHisOutCallUpdStsStr();
}
function fc_mcp_VoiRecDialUpdate()
{
   fc_mcp_VoiRecBtnTextUpdate();
   _root.Voi_All_Mc.dial_text.text = bf_sts_Voi.STUP_VOIREC_STS_DIALNUM;
   _root.Voi_All_Mc.dialLst1_mc.gotoAndStop(N_OBFRAME);
   if(Number(bf_sts_Voi.STUP_VOIREC_STS_DIALLSTSTS) == DRW_STSATR_OFF)
   {
      _root.Voi_All_Mc.dialLst2_mc.gotoAndStop(N_OBFRAME);
      _root.Voi_All_Mc.dialLst3_mc.gotoAndStop(N_OBFRAME);
      _root.Voi_All_Mc.Pat_Base285x26_Mc.gotoAndStop(N_OBFRAME);
   }
   else
   {
      _root.Voi_All_Mc.dialLst2_mc.gotoAndStop(N_NDFRAME);
      _root.Voi_All_Mc.dialLst3_mc.gotoAndStop(N_NDFRAME);
      _root.Voi_All_Mc.Pat_Base285x26_Mc.gotoAndStop(N_NDFRAME);
   }
   fc_mcp_VoiRecDialUpdStsStr();
}
function fc_mcp_VoiRecBtnTextUpdate()
{
   fc_mcp_VoiRecBtnTextUpdStsStr();
}
function fc_com_VoiUpdBtn()
{
   fc_com_SetBtn(_root.Voi_All_Mc.btn_chang_mc,Number(bf_sts_Voi.STUP_VOIREC_BTN_CHANGE));
   fc_com_SetBtn(_root.Voi_All_Mc.btn_ope_mc,Number(bf_sts_Voi.STUP_VOIREC_BTN_AVOPE));
   fc_com_SetBtn(_root.Voi_All_Mc.btn_src_mc,Number(bf_sts_Voi.STUP_VOIREC_BTN_AVSRC));
   fc_com_SetBtn(_root.Voi_All_Mc.btn_phone_mc,Number(bf_sts_Voi.STUP_VOIREC_BTN_PHONE));
   fc_com_SetBtn(_root.Voi_All_Mc.btn_nav_mc,Number(bf_sts_Voi.STUP_VOIREC_BTN_NAVI));
   fc_com_SetBtn(_root.Voi_All_Mc.lst_up_mc,Number(bf_sts_Voi.STUP_VOIREC_BTN_LSTUP));
   fc_com_SetBtn(_root.Voi_All_Mc.lst_ctrl_mc.lst_up_mc,Number(bf_sts_Voi.STUP_VOIREC_BTN_LSTUP));
   fc_com_SetBtn(_root.Voi_All_Mc.lst_dwn_mc,Number(bf_sts_Voi.STUP_VOIREC_BTN_LSTDN));
   fc_com_SetBtn(_root.Voi_All_Mc.lst_ctrl_mc.lst_dwn_mc,Number(bf_sts_Voi.STUP_VOIREC_BTN_LSTDN));
   fc_com_SetBtn(_root.Voi_All_Mc.btn_cancl_mc,Number(bf_sts_Voi.STUP_VOIREC_BTN_CANCEL));
   fc_com_SetBtn(_root.Voi_All_Mc.btn_bck_mc,Number(bf_sts_Voi.STUP_VOIREC_BTN_BACK));
   fc_com_SetBtn(_root.Voi_All_Mc.btn_tim_mc,Number(bf_sts_Voi.STUP_VOIREC_BTN_TIME));
   fc_com_SetBtn(_root.Voi_All_Mc.btn_rpt_mc,Number(bf_sts_Voi.STUP_VOIREC_BTN_RPT));
   _root.voi_chang_mc = fc_com_SkinClrBtnUpd(_root.voi_chang_mc,_root.Voi_All_Mc.SkinChg_chang_mc,Number(bf_sts_Voi.STUP_VOIREC_BTN_CHANGE));
}
function fc_mcp_VoiRecBtnTextUpdStsStr()
{
   _root.Voi_All_Mc.btn_cancl_mc.btn_text.text = bf_sts_Voi.STUP_VOIREC_STR_CANCEL;
   _root.Voi_All_Mc.btn_bck_mc.btn_text.text = bf_sts_Voi.STUP_VOIREC_STR_BACK;
   _root.Voi_All_Mc.btn_tim_mc.btn_text.text = bf_sts_Voi.STUP_VOIREC_STR_TIME;
   _root.Voi_All_Mc.btn_rpt_mc.btn_text.text = bf_sts_Voi.STUP_VOIREC_STR_REPEAT;
   _root.Voi_All_Mc.btn_chang_mc.btn_text.text = bf_sts_Voi.STUP_VOIREC_STR_CHANGE;
}
function fc_mcp_VoiRecMainmenuUpdStsStr()
{
   _root.Voi_All_Mc.title_txt.text = bf_sts_Voi.STUP_VOIREC_STR_MAINMENU;
   _root.Voi_All_Mc.help_txt.text = bf_sts_Voi.STUP_VOIREC_STR_MAINHELP;
}
function fc_mcp_VoiRecHelpUpdStsStr()
{
   _root.Voi_All_Mc.btn_ope_mc.btn_text.text = bf_sts_Voi.STUP_VOIREC_STR_AVOPE;
   _root.Voi_All_Mc.btn_ope_mc.btn_text1.text = bf_sts_Voi.STUP_VOIREC_STR_AVOPE1;
   _root.Voi_All_Mc.btn_ope_mc.btn_text2.text = bf_sts_Voi.STUP_VOIREC_STR_AVOPE2;
   _root.Voi_All_Mc.btn_src_mc.btn_text.text = bf_sts_Voi.STUP_VOIREC_STR_AVSRC;
   _root.Voi_All_Mc.btn_src_mc.btn_text1.text = bf_sts_Voi.STUP_VOIREC_STR_AVSRC1;
   _root.Voi_All_Mc.btn_src_mc.btn_text2.text = bf_sts_Voi.STUP_VOIREC_STR_AVSRC2;
   _root.Voi_All_Mc.btn_phone_mc.btn_text.text = bf_sts_Voi.STUP_VOIREC_STR_PHONE;
   _root.Voi_All_Mc.btn_phone_mc.btn_text1.text = bf_sts_Voi.STUP_VOIREC_STR_PHONE1;
   _root.Voi_All_Mc.btn_phone_mc.btn_text2.text = bf_sts_Voi.STUP_VOIREC_STR_PHONE2;
   _root.Voi_All_Mc.btn_nav_mc.btn_text.text = bf_sts_Voi.STUP_VOIREC_STR_NAVI;
   _root.Voi_All_Mc.btn_nav_mc.btn_text1.text = bf_sts_Voi.STUP_VOIREC_STR_NAVI1;
   _root.Voi_All_Mc.btn_nav_mc.btn_text2.text = bf_sts_Voi.STUP_VOIREC_STR_NAVI2;
   _root.Voi_All_Mc.title_txt.text = bf_sts_Voi.STUP_VOIREC_STR_HELPTITLE;
}
function fc_mcp_VoiRecSchArtistUpdStsStr()
{
   _root.Voi_All_Mc.title_txt.text = bf_sts_Voi.STUP_VOIREC_STR_SCHARTTITLE;
   _root.Voi_All_Mc.lst_name_mc.lst_text.text = bf_sts_Voi.STUP_VOIREC_STR_SCHARTLST;
}
function fc_mcp_VoiRecSchGenreUpdStsStr()
{
   _root.Voi_All_Mc.title_txt.text = bf_sts_Voi.STUP_VOIREC_STR_SCHGENTITLE;
   _root.Voi_All_Mc.lst_name_mc.lst_text.text = bf_sts_Voi.STUP_VOIREC_STR_SCHGENLST;
}
function fc_mcp_VoiRecSchPlyLstUpdStsStr()
{
   _root.Voi_All_Mc.title_txt.text = bf_sts_Voi.STUP_VOIREC_STR_SCHPLYTITLE;
   switch(Number(bf_sts_com.STUP_COM_DSPLNG))
   {
      case M_SET_LNG_ESP_NA:
         _root.Voi_All_Mc.lst_name_mc.lst_textmc.gotoAndStop(2);
         _root.Voi_All_Mc.lst_name_mc.lst_text.text = "";
         return;
      case M_SET_LNG_ESP_EU:
         _root.Voi_All_Mc.lst_name_mc.lst_textmc.gotoAndStop(3);
         _root.Voi_All_Mc.lst_name_mc.lst_text.text = "";
         return;
      case M_SET_LNG_RUS:
         _root.Voi_All_Mc.lst_name_mc.lst_textmc.gotoAndStop(4);
         _root.Voi_All_Mc.lst_name_mc.lst_text.text = "";
         return;
      default:
         _root.Voi_All_Mc.lst_name_mc.lst_textmc.gotoAndStop(1);
         _root.Voi_All_Mc.lst_name_mc.lst_text.text = bf_sts_Voi.STUP_VOIREC_STR_SCHPLYLST;
         return;
   }
}
function fc_mcp_VoiRecLocChoiceUpdStsStr()
{
   _root.Voi_All_Mc.title_txt.text = bf_sts_Voi.STUP_VOIREC_STR_LCTCHCTITLE;
   arr_locachoice_sts[0] = bf_sts_Voi.STUP_VOIREC_STS_LCTCHCLST1STS;
   arr_locachoice_sts[1] = bf_sts_Voi.STUP_VOIREC_STS_LCTCHCLST2STS;
   arr_locachoice_sts[2] = bf_sts_Voi.STUP_VOIREC_STS_LCTCHCLST3STS;
   arr_locachoice_sts[3] = bf_sts_Voi.STUP_VOIREC_STS_LCTCHCLST4STS;
   arr_locachoice_lstmc[0] = _root.Voi_All_Mc.LClst1_mc;
   arr_locachoice_lstmc[1] = _root.Voi_All_Mc.LClst2_mc;
   arr_locachoice_lstmc[2] = _root.Voi_All_Mc.LClst3_mc;
   arr_locachoice_lstmc[3] = _root.Voi_All_Mc.LClst4_mc;
   var _loc4_ = new Array(bf_sts_Voi.STUP_VOIREC_STR_LCTCHCLST1,bf_sts_Voi.STUP_VOIREC_STR_LCTCHCLST2,bf_sts_Voi.STUP_VOIREC_STR_LCTCHCLST3,bf_sts_Voi.STUP_VOIREC_STR_LCTCHCLST4);
   var _loc2_;
   var _loc3_ = 0;
   _loc2_ = 0;
   while(_loc2_ < 4)
   {
      if(Number(arr_locachoice_sts[_loc2_]) == DRW_STSATR_OFF)
      {
         arr_locachoice_lstmc[_loc3_].lst_text.text = _loc4_[_loc2_];
         _loc3_ = _loc3_ + 1;
      }
      _loc2_ = _loc2_ + 1;
   }
}
function fc_mcp_VoiRecCallingUpdStsStr()
{
   _root.Voi_All_Mc.title_txt.text = bf_sts_Voi.STUP_VOIREC_STR_CALLTITLE;
   _root.Voi_All_Mc.callComand1_mc.lst_text.text = bf_sts_Voi.STUP_VOIREC_STR_CALLYES;
   _root.Voi_All_Mc.callComand2_mc.lst_text.text = bf_sts_Voi.STUP_VOIREC_STR_CALLNO;
}
function fc_mcp_VoiRecLstChoiceUpdStsStr()
{
   _root.Voi_All_Mc.title_txt.text = bf_sts_Voi.STUP_VOIREC_STR_LSTCHCTITLE;
}
function fc_mcp_VoiRecSpeedDialUpdStsStr()
{
   _root.Voi_All_Mc.title_txt.text = bf_sts_Voi.STUP_VOIREC_STR_SPDDIALTITLE;
}
function fc_mcp_VoiRecHisInCallUpdStsStr()
{
   _root.Voi_All_Mc.title_txt.text = bf_sts_Voi.STUP_VOIREC_STR_HISINCTITLE;
   _root.Voi_All_Mc.InOutChange_mc.lst_text.text = bf_sts_Voi.STUP_VOIREC_STR_HISINCOUT;
}
function fc_mcp_VoiRecHisOutCallUpdStsStr()
{
   _root.Voi_All_Mc.title_txt.text = bf_sts_Voi.STUP_VOIREC_STR_HISOUTCTITLE;
   _root.Voi_All_Mc.InOutChange_mc.lst_text.text = bf_sts_Voi.STUP_VOIREC_STR_HISOUTCIN;
}
function fc_mcp_VoiRecDialUpdStsStr()
{
   _root.Voi_All_Mc.title_txt.text = bf_sts_Voi.STUP_VOIREC_STR_DALTITLE;
   _root.Voi_All_Mc.dialLst1_mc.lst_text.text = bf_sts_Voi.STUP_VOIREC_STR_DIALNUM;
   _root.Voi_All_Mc.dialLst2_mc.lst_text.text = bf_sts_Voi.STUP_VOIREC_STR_DALCAL;
   _root.Voi_All_Mc.dialLst3_mc.lst_text.text = bf_sts_Voi.STUP_VOIREC_STR_DALDEL;
}
function fc_mcp_VoiRecSchFolderUpdStsStr()
{
   _root.Voi_All_Mc.title_txt.text = bf_sts_Voi.STUP_VOIREC_STR_SCHFDTITLE;
   _root.Voi_All_Mc.lst_name_mc.lst_text.text = bf_sts_Voi.STUP_VOIREC_STR_SCHFDNAME;
}
var voi_fmt16BL = new TextFormat();
voi_fmt16BL.bold = true;
voi_fmt16BL.font = "Tahoma";
voi_fmt16BL.size = 16;
voi_fmt16BL.align = "left";
voi_fmt16BL.color = 16777215;
var voi_fmt18BL = new TextFormat();
voi_fmt18BL.bold = true;
voi_fmt18BL.font = "Tahoma";
voi_fmt18BL.size = 18;
voi_fmt18BL.align = "left";
voi_fmt18BL.color = 16777215;
var voi_fmt12BC = new TextFormat();
voi_fmt12BC.bold = true;
voi_fmt12BC.font = "Tahoma";
voi_fmt12BC.size = 12;
voi_fmt12BC.align = "center";
voi_fmt12BC.color = 16777215;
var voi_fmt14BC = new TextFormat();
voi_fmt14BC.bold = true;
voi_fmt14BC.font = "Tahoma";
voi_fmt14BC.size = 14;
voi_fmt14BC.align = "center";
voi_fmt14BC.color = 16777215;
var voi_fmt16BC = new TextFormat();
voi_fmt16BC.bold = true;
voi_fmt16BC.font = "Tahoma";
voi_fmt16BC.size = 16;
voi_fmt16BC.align = "center";
voi_fmt16BC.color = 16777215;
var arr_handsfree_sts = new Array(6);
var arr_handsfree_lstmc = new Array(6);
var arr_handsfree_lstval = new Array("Call <Name>","Call <Name> Mobile/Office","Speed Dial <Number>","History","Dial <Number>","Redial");
var arr_locachoice_sts = new Array(4);
var arr_locachoice_lstmc = new Array(4);
var arr_locachoice_basemc = new Array(4);
var arr_locachoice_basetext = new Array(4);
var arr_locachoice_lstval = new Array("Mobile","Office","Home","Other");
this.Av_Mult_Mc._x = this.N_MULTX_NV;
