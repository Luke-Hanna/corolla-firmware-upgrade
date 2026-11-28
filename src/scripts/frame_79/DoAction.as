function fc_HfRly_SkinClrBtnUpd()
{
   fc_comFirst_SkinClrScrBtnUpd(_root.All_HfRly_Mc.SkinChg_tab1_mc,Number(bf_sts_HfRly.STUP_HFRLY_BTN_SRCTAB1));
   fc_comFirst_SkinClrScrBtnUpd(_root.All_HfRly_Mc.SkinChg_tab2_mc,Number(bf_sts_HfRly.STUP_HFRLY_BTN_SRCTAB2));
   fc_comFirst_SkinClrScrBtnUpd(_root.All_HfRly_Mc.SkinChg_tab3_mc,Number(bf_sts_HfRly.STUP_HFRLY_BTN_SRCTAB3));
   fc_comFirst_SkinClrScrBtnUpd(_root.All_HfRly_Mc.SkinChg_tab4_mc,Number(bf_sts_HfRly.STUP_HFRLY_BTN_SRCTAB4));
   fc_comFirst_SkinClrScrBtnUpd(_root.All_HfRly_Mc.SkinChg_tab5_mc,Number(bf_sts_HfRly.STUP_HFRLY_BTN_SRCTAB5));
   fc_comFirst_SkinClrScrBtnUpd(_root.All_HfRly_Mc.SkinChg_tab6_mc,Number(bf_sts_HfRly.STUP_HFRLY_BTN_SRCTAB6));
}
stop();
this.fc_com_HfRlyDelHdlr();
this.fc_com_HfRlySetHdlr();
fc_HfRly_SkinClrBtnUpd();
ColorCh_mc1 = [_root.All_HfRly_Mc.SkinChg_lst1_mc,_root.All_HfRly_Mc.SkinChg_lst2_mc,_root.All_HfRly_Mc.SkinChg_lst3_mc,_root.All_HfRly_Mc.SkinChg_lst4_mc,_root.All_HfRly_Mc.SkinChg_lst5_mc,_root.All_HfRly_Mc.SkinChg_lst6_mc,_root.All_HfRly_Mc.SkinChg_free_mc,_root.All_HfRly_Mc.SkinChg_lstUp_mc,_root.All_HfRly_Mc.SkinChg_lstDn_mc,_root.All_HfRly_Mc.SkinChg_edit_mc,_root.All_HfRly_Mc.SkinChg_send_mc,_root.All_HfRly_Mc.SkinChg_tab1_mc,_root.All_HfRly_Mc.SkinChg_tab2_mc,_root.All_HfRly_Mc.SkinChg_tab3_mc,_root.All_HfRly_Mc.SkinChg_tab4_mc,_root.All_HfRly_Mc.SkinChg_tab5_mc,_root.All_HfRly_Mc.SkinChg_tab6_mc];
ColorCh_mc2 = [_root.All_HfRly_Mc.Pat_Bg_Mc];
ColorCh_mc9 = [_root.All_HfRly_Mc.PAT_AVDisp_base_372x50_Mc];
ColorCh_mc12 = [_root.All_HfRly_Mc.btn_scrBas_mc];
MltBgColorCh_mc = [_root.Av_Mult_Mc.Pat_BgLeft_190x272_Mc];
MltTtlColorCh_mc = [_root.Av_Mult_Mc.Pat_AvDisp_132x50_Mc,_root.Av_Mult_Mc.Pat_AvDisp2_132x50_Mc];
SrcBgColorCh_mc = [_root.Av_Mult_Mc.btn_AvSource_mc.Pat_SrcSwBg_Mc];
if(nCurrentSkin == N_SKIN_BLUE)
{
   ColorCh_Cmd(ColorCh_mc1,ColorSet_Blue1);
   ColorCh_Cmd(ColorCh_mc2,ColorSet_Blue2);
   ColorCh_Cmd(ColorCh_mc9,ColorSet_Blue9);
   ColorCh_Cmd(ColorCh_mc12,ColorSet_Blue12);
   ColorCh_Cmd(MltBgColorCh_mc,ColorSet_Blue2);
   ColorCh_Cmd(MltTtlColorCh_mc,ColorSet_Blue9);
   ColorCh_Cmd(SrcBgColorCh_mc,ColorSet_Blue4);
}
if(nCurrentSkin == N_SKIN_GREEN)
{
   ColorCh_Cmd(ColorCh_mc1,ColorSet_Green1);
   ColorCh_Cmd(ColorCh_mc2,ColorSet_Green2);
   ColorCh_Cmd(ColorCh_mc9,ColorSet_Green9);
   ColorCh_Cmd(ColorCh_mc12,ColorSet_Green12);
   ColorCh_Cmd(MltBgColorCh_mc,ColorSet_Green2);
   ColorCh_Cmd(MltTtlColorCh_mc,ColorSet_Green9);
   ColorCh_Cmd(SrcBgColorCh_mc,ColorSet_Green4);
}
if(nCurrentSkin == N_SKIN_AMBER)
{
   ColorCh_Cmd(ColorCh_mc1,ColorSet_Amber1);
   ColorCh_Cmd(ColorCh_mc2,ColorSet_Amber2);
   ColorCh_Cmd(ColorCh_mc9,ColorSet_Amber9);
   ColorCh_Cmd(ColorCh_mc12,ColorSet_Amber12);
   ColorCh_Cmd(MltBgColorCh_mc,ColorSet_Amber2);
   ColorCh_Cmd(MltTtlColorCh_mc,ColorSet_Amber9);
   ColorCh_Cmd(SrcBgColorCh_mc,ColorSet_Amber4);
}
if(nCurrentSkin == N_SKIN_BLACK)
{
   ColorCh_Cmd(ColorCh_mc1,ColorSet_Black);
   ColorCh_Cmd(ColorCh_mc2,ColorSet_Black);
   ColorCh_Cmd(ColorCh_mc9,ColorSet_Black);
   ColorCh_Cmd(ColorCh_mc12,ColorSet_Black);
   ColorCh_Cmd(MltBgColorCh_mc,ColorSet_Black);
   ColorCh_Cmd(MltTtlColorCh_mc,ColorSet_Black);
   ColorCh_Cmd(SrcBgColorCh_mc,ColorSet_Black);
}
this.fc_com_HfRlyUpdSts();
this.fc_com_HfRlyUpdBtn();
scrTxtSav[0] = "";
scrTxtSav[1] = "";
scrTxtSav[2] = "";
scrTxtSav[3] = "";
scrTxtSav[4] = "";
scrTxtSav[5] = "";
scrTxtMc[0] = _root.All_HfRly_Mc.btn_lst1_mc.list_txt;
scrTxtMc[1] = _root.All_HfRly_Mc.btn_lst2_mc.list_txt;
scrTxtMc[2] = _root.All_HfRly_Mc.btn_lst3_mc.list_txt;
scrTxtMc[3] = _root.All_HfRly_Mc.btn_lst4_mc.list_txt;
scrTxtMc[4] = _root.All_HfRly_Mc.btn_lst5_mc.list_txt;
scrTxtMc[5] = _root.All_HfRly_Mc.btn_lst6_mc.list_txt;
scrTxtMc[0].text = bf_sts_HfRly.STUP_HFRLY_STS_LIST1;
scrTxtMc[1].text = bf_sts_HfRly.STUP_HFRLY_STS_LIST2;
scrTxtMc[2].text = bf_sts_HfRly.STUP_HFRLY_STS_LIST3;
scrTxtMc[3].text = bf_sts_HfRly.STUP_HFRLY_STS_LIST4;
scrTxtMc[4].text = bf_sts_HfRly.STUP_HFRLY_STS_LIST5;
scrTxtMc[5].text = bf_sts_HfRly.STUP_HFRLY_STS_LIST6;
fc_com_getTxtLen();
lastscrflg = scrFlag;
