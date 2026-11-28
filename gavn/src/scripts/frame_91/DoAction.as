function fc_hfmsg_SkinClrBtnUpd()
{
   fc_comFirst_SkinClrScrBtnUpd(_root.All_HfMsg_Mc.SkinChg_nameTab_mc,Number(bf_sts_HfMsg.STUP_HFMSG_BTN_SRC1));
   fc_comFirst_SkinClrScrBtnUpd(_root.All_HfMsg_Mc.SkinChg_subTab_mc,Number(bf_sts_HfMsg.STUP_HFMSG_BTN_SRC2));
}
stop();
switch(Number(bf_sts_HfMsg.STUP_HFMSG_STS_MOD))
{
   case M_BL_MSG_MOD_MMS:
      _root.All_HfMsg_Mc.gotoAndStop("MMS");
      scrTxtMc[1] = _root.All_HfMsg_Mc.subName_text;
      scrTxtMc[1].text = bf_sts_HfMsg.STUP_HFMSG_STS_MSGSUB;
      break;
   case M_BL_MSG_MOD_SMS:
      _root.All_HfMsg_Mc.gotoAndStop("SMS");
}
scrTxtSav[0] = "";
scrTxtSav[1] = "";
scrTxtMc[0] = _root.All_HfMsg_Mc.fromName_text;
scrTxtMc[0].text = bf_sts_HfMsg.STUP_HFMSG_STS_MSGINF;
fc_com_getTxtLen();
lastscrflg = scrFlag;
this.fc_com_HfMsgDelHdlr();
this.fc_com_HfMsgSetHdlr();
fc_hfmsg_SkinClrBtnUpd();
ColorCh_mc1 = [_root.All_HfMsg_Mc.SkinChg_msgUp_mc,_root.All_HfMsg_Mc.SkinChg_msgDn_mc,_root.All_HfMsg_Mc.SkinChg_nameTab_mc,_root.All_HfMsg_Mc.SkinChg_subTab_mc,_root.All_HfMsg_Mc.SkinChg_prev_mc,_root.All_HfMsg_Mc.SkinChg_play_mc,_root.All_HfMsg_Mc.SkinChg_offHook_mc,_root.All_HfMsg_Mc.SkinChg_reply_mc,_root.All_HfMsg_Mc.SkinChg_nxt_mc];
ColorCh_mc2 = [_root.All_HfMsg_Mc.Pat_Bg_Mc];
ColorCh_mc3 = [_root.Av_Mult_Mc.btn_AvSource_mc.SkinChg_Source1_Mc,_root.Av_Mult_Mc.btn_AvSource_mc.SkinChg_Source2_Mc,_root.Av_Mult_Mc.btn_AvSource_mc.SkinChg_Source3_Mc,_root.Av_Mult_Mc.btn_AvSource_mc.SkinChg_Source4_Mc,_root.Av_Mult_Mc.btn_AvSource_mc.SkinChg_Source5_Mc,_root.Av_Mult_Mc.btn_AvSource_mc.SkinChg_SourceUD_Mc,_root.Av_Mult_Mc.btn_AvSource_mc.SkinChg_Source6_Mc];
ColorCh_mc8 = [_root.All_HfMsg_Mc.PAT_Frame_378x113_Mc,_root.All_HfMsg_Mc.PAT_Base_151x26_Mc1,_root.All_HfMsg_Mc.PAT_Base_138x26_Mc,_root.All_HfMsg_Mc.PAT_Base_138x26_Mc1,_root.All_HfMsg_Mc.PAT_Base_138x26_Mc2,_root.All_HfMsg_Mc.PAT_Base_151x26_Mc2];
ColorCh_mc9 = [_root.All_HfMsg_Mc.PAT_AVDisp_base_372x50_Mc];
ColorCh_mc12 = [_root.All_HfMsg_Mc.btn_scrBas_mc];
SrcBgColorCh_mc = [_root.Av_Mult_Mc.btn_AvSource_mc.Pat_SrcSwBg_Mc];
if(nCurrentSkin == N_SKIN_BLUE)
{
   ColorCh_Cmd(ColorCh_mc1,ColorSet_Blue1);
   ColorCh_Cmd(ColorCh_mc2,ColorSet_Blue2);
   ColorCh_Cmd(ColorCh_mc3,ColorSet_Blue3);
   ColorCh_Cmd(ColorCh_mc8,ColorSet_Blue8);
   ColorCh_Cmd(ColorCh_mc9,ColorSet_Blue9);
   ColorCh_Cmd(ColorCh_mc12,ColorSet_Blue12);
   ColorCh_Cmd(SrcBgColorCh_mc,ColorSet_Blue4);
}
else if(nCurrentSkin == N_SKIN_GREEN)
{
   ColorCh_Cmd(ColorCh_mc1,ColorSet_Green1);
   ColorCh_Cmd(ColorCh_mc2,ColorSet_Green2);
   ColorCh_Cmd(ColorCh_mc8,ColorSet_Green8);
   ColorCh_Cmd(ColorCh_mc9,ColorSet_Green9);
   ColorCh_Cmd(ColorCh_mc12,ColorSet_Green12);
   ColorCh_Cmd(SrcBgColorCh_mc,ColorSet_Green4);
}
else if(nCurrentSkin == N_SKIN_AMBER)
{
   ColorCh_Cmd(ColorCh_mc1,ColorSet_Amber1);
   ColorCh_Cmd(ColorCh_mc2,ColorSet_Amber2);
   ColorCh_Cmd(ColorCh_mc3,ColorSet_Amber3);
   ColorCh_Cmd(ColorCh_mc8,ColorSet_Amber8);
   ColorCh_Cmd(ColorCh_mc9,ColorSet_Amber9);
   ColorCh_Cmd(ColorCh_mc12,ColorSet_Amber12);
   ColorCh_Cmd(SrcBgColorCh_mc,ColorSet_Amber4);
}
else
{
   ColorCh_Cmd(ColorCh_mc1,ColorSet_Black);
   ColorCh_Cmd(ColorCh_mc2,ColorSet_Black);
   ColorCh_Cmd(ColorCh_mc3,ColorSet_Black);
   ColorCh_Cmd(ColorCh_mc8,ColorSet_Black);
   ColorCh_Cmd(ColorCh_mc9,ColorSet_Black);
   ColorCh_Cmd(ColorCh_mc12,ColorSet_Black);
   ColorCh_Cmd(SrcBgColorCh_mc,ColorSet_Black);
}
this.fc_com_HfMsgUpdSts();
this.fc_com_HfMsgUpdBtn();
sclSav = undefine;
maxsclSav = undefine;
