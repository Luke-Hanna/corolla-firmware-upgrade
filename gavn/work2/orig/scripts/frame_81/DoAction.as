function fc_HfRcv_SkinClrBtnUpd()
{
   fc_comFirst_SkinClrScrBtnUpd(_root.All_HfRcv_Mc.SkinChg_tab1_mc,Number(bf_sts_HfRcv.STUP_HFRCV_BTN_SRCTAB1));
   fc_comFirst_SkinClrScrBtnUpd(_root.All_HfRcv_Mc.SkinChg_tab2_mc,Number(bf_sts_HfRcv.STUP_HFRCV_BTN_SRCTAB2));
   fc_comFirst_SkinClrScrBtnUpd(_root.All_HfRcv_Mc.SkinChg_tab3_mc,Number(bf_sts_HfRcv.STUP_HFRCV_BTN_SRCTAB3));
   fc_comFirst_SkinClrScrBtnUpd(_root.All_HfRcv_Mc.SkinChg_tab4_mc,Number(bf_sts_HfRcv.STUP_HFRCV_BTN_SRCTAB4));
   fc_comFirst_SkinClrScrBtnUpd(_root.All_HfRcv_Mc.SkinChg_tab5_mc,Number(bf_sts_HfRcv.STUP_HFRCV_BTN_SRCTAB5));
}
stop();
_root.mcAvSet = _root.All_HfmSet_Mc;
this.fc_com_HfRcvDelHdlr();
this.fc_com_HfRcvSetHdlr();
fc_HfRcv_SkinClrBtnUpd();
ColorCh_mc1 = [_root.All_HfRcv_Mc.SkinChg_lst1_mc,_root.All_HfRcv_Mc.SkinChg_lst2_mc,_root.All_HfRcv_Mc.SkinChg_lst3_mc,_root.All_HfRcv_Mc.SkinChg_lst4_mc,_root.All_HfRcv_Mc.SkinChg_lst5_mc,_root.All_HfRcv_Mc.SkinChg_lstUp_mc,_root.All_HfRcv_Mc.SkinChg_lstDn_mc,_root.All_HfRcv_Mc.SkinChg_prev_mc,_root.All_HfRcv_Mc.SkinChg_next_mc,_root.All_HfRcv_Mc.SkinChg_msg1_mc,_root.All_HfRcv_Mc.SkinChg_msg2_mc,_root.All_HfRcv_Mc.SkinChg_msg3_mc,_root.All_HfRcv_Mc.SkinChg_setting_mc,_root.All_HfRcv_Mc.SkinChg_tab1_mc,_root.All_HfRcv_Mc.SkinChg_tab2_mc,_root.All_HfRcv_Mc.SkinChg_tab3_mc,_root.All_HfRcv_Mc.SkinChg_tab4_mc,_root.All_HfRcv_Mc.SkinChg_tab5_mc,_root.All_HfRcv_Mc.SkinChg_msgtrn_mc];
ColorCh_mc2 = [_root.All_HfRcv_Mc.Pat_Bg_Mc];
ColorCh_mc8 = [_root.All_HfRcv_Mc.PAT_BG_420x149_Mc];
ColorCh_mc9 = [_root.All_HfRcv_Mc.Pat_AvDisp_372x50_Mc];
ColorCh_mc12 = [_root.All_HfRcv_Mc.btn_scrBas_mc];
SrcBgColorCh_mc = [_root.Av_Mult_Mc.btn_AvSource_mc.Pat_SrcSwBg_Mc];
if(nCurrentSkin == N_SKIN_BLUE)
{
   ColorCh_Cmd(ColorCh_mc1,ColorSet_Blue1);
   ColorCh_Cmd(ColorCh_mc2,ColorSet_Blue2);
   ColorCh_Cmd(ColorCh_mc8,ColorSet_Blue8);
   ColorCh_Cmd(ColorCh_mc9,ColorSet_Blue9);
   ColorCh_Cmd(ColorCh_mc12,ColorSet_Blue12);
   ColorCh_Cmd(SrcBgColorCh_mc,ColorSet_Blue4);
}
if(nCurrentSkin == N_SKIN_GREEN)
{
   ColorCh_Cmd(ColorCh_mc1,ColorSet_Green1);
   ColorCh_Cmd(ColorCh_mc2,ColorSet_Green2);
   ColorCh_Cmd(ColorCh_mc8,ColorSet_Green8);
   ColorCh_Cmd(ColorCh_mc9,ColorSet_Green9);
   ColorCh_Cmd(ColorCh_mc12,ColorSet_Green12);
   ColorCh_Cmd(SrcBgColorCh_mc,ColorSet_Green4);
}
if(nCurrentSkin == N_SKIN_AMBER)
{
   ColorCh_Cmd(ColorCh_mc1,ColorSet_Amber1);
   ColorCh_Cmd(ColorCh_mc2,ColorSet_Amber2);
   ColorCh_Cmd(ColorCh_mc8,ColorSet_Amber8);
   ColorCh_Cmd(ColorCh_mc9,ColorSet_Amber9);
   ColorCh_Cmd(ColorCh_mc12,ColorSet_Amber12);
   ColorCh_Cmd(SrcBgColorCh_mc,ColorSet_Amber4);
}
if(nCurrentSkin == N_SKIN_BLACK)
{
   ColorCh_Cmd(ColorCh_mc1,ColorSet_Black);
   ColorCh_Cmd(ColorCh_mc2,ColorSet_Black);
   ColorCh_Cmd(ColorCh_mc8,ColorSet_Black);
   ColorCh_Cmd(ColorCh_mc9,ColorSet_Black);
   ColorCh_Cmd(ColorCh_mc12,ColorSet_Black);
   ColorCh_Cmd(SrcBgColorCh_mc,ColorSet_Black);
}
this.fc_com_HfRcvUpdSts();
this.fc_com_HfRcvUpdBtn();
scrTxtSav[0] = "";
scrTxtSav[1] = "";
scrTxtSav[2] = "";
scrTxtSav[3] = "";
scrTxtSav[4] = "";
scrTxtMc[0] = _root.All_HfRcv_Mc.btn_lst1_mc.btn_text;
scrTxtMc[1] = _root.All_HfRcv_Mc.btn_lst2_mc.btn_text;
scrTxtMc[2] = _root.All_HfRcv_Mc.btn_lst3_mc.btn_text;
scrTxtMc[3] = _root.All_HfRcv_Mc.btn_lst4_mc.btn_text;
scrTxtMc[4] = _root.All_HfRcv_Mc.btn_lst5_mc.btn_text;
scrTxtMc[0].text = bf_sts_HfRcv.STUP_HFRCV_STS_LIST1;
scrTxtMc[1].text = bf_sts_HfRcv.STUP_HFRCV_STS_LIST2;
scrTxtMc[2].text = bf_sts_HfRcv.STUP_HFRCV_STS_LIST3;
scrTxtMc[3].text = bf_sts_HfRcv.STUP_HFRCV_STS_LIST4;
scrTxtMc[4].text = bf_sts_HfRcv.STUP_HFRCV_STS_LIST5;
fc_com_getTxtLen();
lastscrflg = scrFlag;
