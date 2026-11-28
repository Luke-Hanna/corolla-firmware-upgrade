stop();
switch(bf_sts_Voi.STUP_VOIREC_STS_MOD)
{
   case M_VDT_MOD_OFF:
      _root.Voi_All_Mc.gotoAndStop("MAIN_MENU");
      ColorCh_mc1 = [_root.Voi_All_Mc.SkinChg_tim_mc,_root.Voi_All_Mc.SkinChg_rpt_mc,_root.Voi_All_Mc.SkinChg_cancl_mc];
      break;
   case M_VDT_MOD_HELP:
      _root.Voi_All_Mc.gotoAndStop("HELP");
      ColorCh_mc1 = [_root.Voi_All_Mc.SkinChg_rpt_mc,_root.Voi_All_Mc.SkinChg_cancl_mc,_root.Voi_All_Mc.SkinChg_chang_mc,_root.Voi_All_Mc.SkinChg_ope_mc,_root.Voi_All_Mc.SkinChg_src_mc,_root.Voi_All_Mc.SkinChg_phone_mc,_root.Voi_All_Mc.SkinChg_nav_mc,_root.Voi_All_Mc.lst_ctrl_mc.SkinChg_up_mc,_root.Voi_All_Mc.lst_ctrl_mc.SkinChg_dwn_mc];
      break;
   case M_VDT_MOD_SART:
      _root.Voi_All_Mc.gotoAndStop("SEARCH_ARTIST");
      ColorCh_mc1 = [_root.Voi_All_Mc.SkinChg_rpt_mc,_root.Voi_All_Mc.SkinChg_cancl_mc];
      break;
   case M_VDT_MOD_SALB:
      _root.Voi_All_Mc.gotoAndStop("SEARCH_FOLDER");
      ColorCh_mc1 = [_root.Voi_All_Mc.SkinChg_rpt_mc,_root.Voi_All_Mc.SkinChg_cancl_mc];
      break;
   case M_VDT_MOD_SGNR:
      _root.Voi_All_Mc.gotoAndStop("SEARCH_GENRE");
      ColorCh_mc1 = [_root.Voi_All_Mc.SkinChg_rpt_mc,_root.Voi_All_Mc.SkinChg_cancl_mc];
      break;
   case M_VDT_MOD_SPLY:
      _root.Voi_All_Mc.gotoAndStop("SEARCH_PLAYLIST");
      ColorCh_mc1 = [_root.Voi_All_Mc.SkinChg_rpt_mc,_root.Voi_All_Mc.SkinChg_cancl_mc];
      break;
   case M_VDT_MOD_SFLD:
      _root.Voi_All_Mc.gotoAndStop("SEARCH_FOLDER");
      ColorCh_mc1 = [_root.Voi_All_Mc.SkinChg_rpt_mc,_root.Voi_All_Mc.SkinChg_cancl_mc];
      break;
   case M_VDT_MOD_PHONE:
      _root.Voi_All_Mc.gotoAndStop("PHONE_MENU");
      ColorCh_mc1 = [_root.Voi_All_Mc.SkinChg_rpt_mc,_root.Voi_All_Mc.SkinChg_cancl_mc];
      break;
   case M_VDT_MOD_NSEL:
      _root.Voi_All_Mc.gotoAndStop("LOCATION_CHOICE");
      ColorCh_mc1 = [_root.Voi_All_Mc.SkinChg_rpt_mc,_root.Voi_All_Mc.SkinChg_cancl_mc];
      break;
   case M_VDT_MOD_HSEL:
      _root.Voi_All_Mc.gotoAndStop("LIST_CHOICE");
      ColorCh_mc1 = [_root.Voi_All_Mc.SkinChg_rpt_mc,_root.Voi_All_Mc.SkinChg_cancl_mc];
      break;
   case M_VDT_MOD_SDIAL:
      _root.Voi_All_Mc.gotoAndStop("SPEED_DIAL");
      ColorCh_mc1 = [_root.Voi_All_Mc.SkinChg_rpt_mc,_root.Voi_All_Mc.SkinChg_cancl_mc,_root.Voi_All_Mc.SkinChg_chang_mc,_root.Voi_All_Mc.SkinChg_up_mc,_root.Voi_All_Mc.SkinChg_dwn_mc];
      break;
   case M_VDT_MOD_HSTINC:
      _root.Voi_All_Mc.gotoAndStop("HISTORY_INCALL");
      ColorCh_mc1 = [_root.Voi_All_Mc.SkinChg_rpt_mc,_root.Voi_All_Mc.SkinChg_cancl_mc,_root.Voi_All_Mc.SkinChg_chang_mc,_root.Voi_All_Mc.SkinChg_up_mc,_root.Voi_All_Mc.SkinChg_dwn_mc];
      break;
   case M_VDT_MOD_HSTOUT:
      _root.Voi_All_Mc.gotoAndStop("HISTORY_OUTCALL");
      ColorCh_mc1 = [_root.Voi_All_Mc.SkinChg_rpt_mc,_root.Voi_All_Mc.SkinChg_cancl_mc,_root.Voi_All_Mc.SkinChg_chang_mc,_root.Voi_All_Mc.SkinChg_up_mc,_root.Voi_All_Mc.SkinChg_dwn_mc];
      break;
   case M_VDT_MOD_CALL:
      _root.Voi_All_Mc.gotoAndStop("CALLING");
      ColorCh_mc1 = [_root.Voi_All_Mc.SkinChg_rpt_mc,_root.Voi_All_Mc.SkinChg_cancl_mc];
      break;
   case M_VDT_MOD_DIAL:
      _root.Voi_All_Mc.gotoAndStop("DIAL");
      ColorCh_mc1 = [_root.Voi_All_Mc.SkinChg_rpt_mc,_root.Voi_All_Mc.SkinChg_cancl_mc];
}
fc_comFirst_SkinClrBtnUpd(_root.Voi_All_Mc.SkinChg_chang_mc,Number(bf_sts_Voi.STUP_VOIREC_BTN_CHANGE));
ColorCh_mc2 = [_root.Voi_All_Mc.backgroud_mc];
ColorCh_mc5 = [_root.Voi_All_Mc.Pat_AvDisp_480x50_Mc];
ColorCh_mc8 = [_root.Voi_All_Mc.Pat_Base285x26_1_Mc,_root.Voi_All_Mc.Pat_Base285x26_2_Mc,_root.Voi_All_Mc.Pat_Base285x26_3_Mc,_root.Voi_All_Mc.Pat_Base285x26_Mc,_root.Voi_All_Mc.lst_ctrl_mc.PAT_Frame_338x179_Mc,_root.Voi_All_Mc.locationlst1_mc,_root.Voi_All_Mc.locationlst2_mc,_root.Voi_All_Mc.locationlst3_mc,_root.Voi_All_Mc.locationlst4_mc,_root.Voi_All_Mc.lstchoicebase1_mc,_root.Voi_All_Mc.lstchoicebase2_mc,_root.Voi_All_Mc.lstchoicebase3_mc,_root.Voi_All_Mc.base1_mc,_root.Voi_All_Mc.base2_mc,_root.Voi_All_Mc.base3_mc,_root.Voi_All_Mc.base4_mc,_root.Voi_All_Mc.base5_mc];
ColorCh_mc12 = [_root.Voi_All_Mc.Pat_SclBase_Mc,_root.Voi_All_Mc.lst_ctrl_mc.Pat_SclBase_Mc];
if(nCurrentSkin == N_SKIN_BLUE)
{
   ColorCh_Cmd(ColorCh_mc1,ColorSet_Blue1);
   ColorCh_Cmd(ColorCh_mc2,ColorSet_Blue2);
   ColorCh_Cmd(ColorCh_mc5,ColorSet_Blue5);
   ColorCh_Cmd(ColorCh_mc8,ColorSet_Blue8);
   ColorCh_Cmd(ColorCh_mc12,ColorSet_Blue12);
}
else if(nCurrentSkin == N_SKIN_GREEN)
{
   ColorCh_Cmd(ColorCh_mc1,ColorSet_Green1);
   ColorCh_Cmd(ColorCh_mc2,ColorSet_Green2);
   ColorCh_Cmd(ColorCh_mc5,ColorSet_Green5);
   ColorCh_Cmd(ColorCh_mc8,ColorSet_Green8);
   ColorCh_Cmd(ColorCh_mc12,ColorSet_Green12);
}
else if(nCurrentSkin == N_SKIN_AMBER)
{
   ColorCh_Cmd(ColorCh_mc1,ColorSet_Amber1);
   ColorCh_Cmd(ColorCh_mc2,ColorSet_Amber2);
   ColorCh_Cmd(ColorCh_mc5,ColorSet_Amber5);
   ColorCh_Cmd(ColorCh_mc8,ColorSet_Amber8);
   ColorCh_Cmd(ColorCh_mc12,ColorSet_Amber12);
}
else
{
   ColorCh_Cmd(ColorCh_mc1,ColorSet_Black);
   ColorCh_Cmd(ColorCh_mc2,ColorSet_Black);
   ColorCh_Cmd(ColorCh_mc5,ColorSet_Black);
   ColorCh_Cmd(ColorCh_mc8,ColorSet_Black);
   ColorCh_Cmd(ColorCh_mc12,ColorSet_Black);
}
fc_com_VoiBtnSetHdl(bf_sts_Voi.STUP_VOIREC_STS_MOD);
fc_com_VoiUpdSts(bf_sts_Voi.STUP_VOIREC_STS_MOD);
fc_com_VoiUpdBtn();
this.fc_com_VoiRecComSetHdlr();
this.fc_com_VoiUpdBtn();
