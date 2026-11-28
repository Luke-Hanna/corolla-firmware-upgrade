function fc_com_SetHdlrXmMult()
{
   _root.Av_Mult_Mc.btn_Xm_tuneDn_mc.onPress = fc_btn_XmTuneDownPressHdlr;
   _root.Av_Mult_Mc.btn_Xm_tuneDn_mc.onRelease = _root.Av_Mult_Mc.btn_Xm_tuneDn_mc.onReleaseOutside = fc_btn_XmTuneDownReleaseHdlr;
   _root.Av_Mult_Mc.btn_Xm_tuneUp_mc.onPress = fc_btn_XmTuneUpPressHdlr;
   _root.Av_Mult_Mc.btn_Xm_tuneUp_mc.onRelease = _root.Av_Mult_Mc.btn_Xm_tuneUp_mc.onReleaseOutside = fc_btn_XmTuneUpReleaseHdlr;
   _root.Av_Mult_Mc.btn_Xm_RwdDn_mc.onPress = fc_btn_XmRwdDownPressHdlr;
   _root.Av_Mult_Mc.btn_Xm_RwdDn_mc.onRelease = _root.Av_Mult_Mc.btn_Xm_RwdDn_mc.onReleaseOutside = fc_btn_XmRwdDownReleaseHdlr;
   _root.Av_Mult_Mc.btn_Xm_FwdUp_mc.onPress = fc_btn_XmFwdUpPressHdlr;
   _root.Av_Mult_Mc.btn_Xm_FwdUp_mc.onRelease = _root.Av_Mult_Mc.btn_Xm_FwdUp_mc.onReleaseOutside = fc_btn_XmFwdUpReleaseHdlr;
}
function fc_com_DelHdlrXmMult()
{
   delete _root.Av_Mult_Mc.btn_Xm_tuneDn_mc.onPress;
   delete _root.Av_Mult_Mc.btn_Xm_tuneDn_mc.onRelease;
   delete _root.Av_Mult_Mc.btn_Xm_tuneDn_mc.onReleaseOutside;
   delete _root.Av_Mult_Mc.btn_Xm_tuneUp_mc.onPress;
   delete _root.Av_Mult_Mc.btn_Xm_tuneUp_mc.onRelease;
   delete _root.Av_Mult_Mc.btn_Xm_tuneUp_mc.onReleaseOutside;
   delete _root.Av_Mult_Mc.btn_Xm_RwdDn_mc.onPress;
   delete _root.Av_Mult_Mc.btn_Xm_RwdDn_mc.onRelease;
   delete _root.Av_Mult_Mc.btn_Xm_RwdDn_mc.onReleaseOutside;
   delete _root.Av_Mult_Mc.btn_Xm_FwdUp_mc.onPress;
   delete _root.Av_Mult_Mc.btn_Xm_FwdUp_mc.onRelease;
   delete _root.Av_Mult_Mc.btn_Xm_FwdUp_mc.onReleaseOutside;
}
function fc_com_SetHdlrXmAllTop()
{
   _root.Xm_All_Mc.btn_sel_mc.onPress = fc_btn_SelectPressHdlr;
   _root.Xm_All_Mc.btn_sel_mc.onRelease = _root.Xm_All_Mc.btn_sel_mc.onReleaseOutside = fc_btn_SelectReleaseHdlr;
   _root.Xm_All_Mc.btn_prefence_mc.onPress = fc_btn_PreferencePressHdlr;
   _root.Xm_All_Mc.btn_prefence_mc.onRelease = _root.Xm_All_Mc.btn_prefence_mc.onReleaseOutside = fc_btn_PreferenceReleaseHdlr;
   _root.Xm_All_Mc.btn_tab1_mc.onPress = fc_btn_tab1PressHdlr;
   _root.Xm_All_Mc.btn_tab1_mc.onRelease = _root.Xm_All_Mc.btn_tab1_mc.onReleaseOutside = fc_btn_tab1ReleaseHdlr;
   _root.Xm_All_Mc.btn_tab2_mc.onPress = fc_btn_tab2PressHdlr;
   _root.Xm_All_Mc.btn_tab2_mc.onRelease = _root.Xm_All_Mc.btn_tab2_mc.onReleaseOutside = fc_btn_tab2ReleaseHdlr;
   _root.Xm_All_Mc.btn_tab3_mc.onPress = fc_btn_tab3PressHdlr;
   _root.Xm_All_Mc.btn_tab3_mc.onRelease = _root.Xm_All_Mc.btn_tab3_mc.onReleaseOutside = fc_btn_tab3ReleaseHdlr;
   _root.Xm_All_Mc.btn_tab4_mc.onPress = fc_btn_tab4PressHdlr;
   _root.Xm_All_Mc.btn_tab4_mc.onRelease = _root.Xm_All_Mc.btn_tab4_mc.onReleaseOutside = fc_btn_tab4ReleaseHdlr;
}
function fc_com_DelHdlrXmAllTop()
{
   delete _root.Xm_All_Mc.btn_sel_mc.onPress;
   delete _root.Xm_All_Mc.btn_sel_mc.onRelease;
   delete _root.Xm_All_Mc.btn_sel_mc.onReleaseOutside;
   delete _root.Xm_All_Mc.btn_prefence_mc.onPress;
   delete _root.Xm_All_Mc.btn_prefence_mc.onRelease;
   delete _root.Xm_All_Mc.btn_prefence_mc.onReleaseOutside;
   delete _root.Xm_All_Mc.btn_tab1_mc.onPress;
   delete _root.Xm_All_Mc.btn_tab1_mc.onRelease;
   delete _root.Xm_All_Mc.btn_tab1_mc.onReleaseOutside;
   delete _root.Xm_All_Mc.btn_tab2_mc.onPress;
   delete _root.Xm_All_Mc.btn_tab2_mc.onRelease;
   delete _root.Xm_All_Mc.btn_tab2_mc.onReleaseOutside;
   delete _root.Xm_All_Mc.btn_tab3_mc.onPress;
   delete _root.Xm_All_Mc.btn_tab3_mc.onRelease;
   delete _root.Xm_All_Mc.btn_tab3_mc.onReleaseOutside;
   delete _root.Xm_All_Mc.btn_tab4_mc.onPress;
   delete _root.Xm_All_Mc.btn_tab4_mc.onRelease;
   delete _root.Xm_All_Mc.btn_tab4_mc.onReleaseOutside;
}
function fc_com_SetHdlrXmAllCh()
{
   _root.Xm_All_Mc.btn_sel_mc.onPress = fc_btn_SelectPressHdlr;
   _root.Xm_All_Mc.btn_sel_mc.onRelease = _root.Xm_All_Mc.btn_sel_mc.onReleaseOutside = fc_btn_SelectReleaseHdlr;
   _root.Xm_All_Mc.btn_prefence_mc.onPress = fc_btn_PreferencePressHdlr;
   _root.Xm_All_Mc.btn_prefence_mc.onRelease = _root.Xm_All_Mc.btn_prefence_mc.onReleaseOutside = fc_btn_PreferenceReleaseHdlr;
}
function fc_com_DelHdlrXmAllCh()
{
   delete _root.Xm_All_Mc.btn_sel_mc.onPress;
   delete _root.Xm_All_Mc.btn_sel_mc.onRelease;
   delete _root.Xm_All_Mc.btn_sel_mc.onReleaseOutside;
   delete _root.Xm_All_Mc.btn_prefence_mc.onPress;
   delete _root.Xm_All_Mc.btn_prefence_mc.onRelease;
   delete _root.Xm_All_Mc.btn_prefence_mc.onReleaseOutside;
}
function fc_com_SetHdlrXmAllTab()
{
   _root.Xm_All_Mc.btn_bck_mc.onPress = fc_btn_BackPressHdlr;
   _root.Xm_All_Mc.btn_bck_mc.onRelease = _root.Xm_All_Mc.btn_bck_mc.onReleaseOutside = fc_btn_BackReleaseHdlr;
   _root.Xm_All_Mc.btn_preset_mc.onPress = fc_btn_PresetPressHdlr;
   _root.Xm_All_Mc.btn_preset_mc.onRelease = _root.Xm_All_Mc.btn_preset_mc.onReleaseOutside = fc_btn_PresetReleaseHdlr;
   _root.Xm_All_Mc.btn_channel_mc.onPress = fc_btn_ChannelPressHdlr;
   _root.Xm_All_Mc.btn_channel_mc.onRelease = _root.Xm_All_Mc.btn_channel_mc.onReleaseOutside = fc_btn_ChannelReleaseHdlr;
   _root.Xm_All_Mc.btn_direct_mc.onPress = fc_btn_DirectPressHdlr;
   _root.Xm_All_Mc.btn_direct_mc.onRelease = _root.Xm_All_Mc.btn_direct_mc.onReleaseOutside = fc_btn_DirectReleaseHdlr;
   _root.Xm_All_Mc.btn_category_mc.onPress = fc_btn_CategoryPressHdlr;
   _root.Xm_All_Mc.btn_category_mc.onRelease = _root.Xm_All_Mc.btn_category_mc.onReleaseOutside = fc_btn_CategoryReleaseHdlr;
}
function fc_com_DelHdlrXmAllTab()
{
   delete _root.Xm_All_Mc.btn_bck_mc.onPress;
   delete _root.Xm_All_Mc.btn_bck_mc.onRelease;
   delete _root.Xm_All_Mc.btn_bck_mc.onReleaseOutside;
   delete _root.Xm_All_Mc.btn_preset_mc.onPress;
   delete _root.Xm_All_Mc.btn_preset_mc.onRelease;
   delete _root.Xm_All_Mc.btn_preset_mc.onReleaseOutside;
   delete _root.Xm_All_Mc.btn_direct_mc.onPress;
   delete _root.Xm_All_Mc.btn_direct_mc.onRelease;
   delete _root.Xm_All_Mc.btn_direct_mc.onReleaseOutside;
   delete _root.Xm_All_Mc.btn_channel_mc.onPress;
   delete _root.Xm_All_Mc.btn_channel_mc.onRelease;
   delete _root.Xm_All_Mc.btn_channel_mc.onReleaseOutside;
   delete _root.Xm_All_Mc.btn_category_mc.onPress;
   delete _root.Xm_All_Mc.btn_category_mc.onRelease;
   delete _root.Xm_All_Mc.btn_category_mc.onReleaseOutside;
}
function fc_com_SetHdlrXmAllLst()
{
   _root.fc_com_SetHdlrXmAllTab();
   _root.Xm_All_Mc.btn_lst0_mc.onPress = fc_btn_Lst0PressHdlr;
   _root.Xm_All_Mc.btn_lst0_mc.onRelease = _root.Xm_All_Mc.btn_lst0_mc.onReleaseOutside = fc_btn_Lst0ReleaseHdlr;
   _root.Xm_All_Mc.btn_lst1_mc.onPress = fc_btn_Lst1PressHdlr;
   _root.Xm_All_Mc.btn_lst1_mc.onRelease = _root.Xm_All_Mc.btn_lst1_mc.onReleaseOutside = fc_btn_Lst1ReleaseHdlr;
   _root.Xm_All_Mc.btn_lst2_mc.onPress = fc_btn_Lst2PressHdlr;
   _root.Xm_All_Mc.btn_lst2_mc.onRelease = _root.Xm_All_Mc.btn_lst2_mc.onReleaseOutside = fc_btn_Lst2ReleaseHdlr;
   _root.Xm_All_Mc.btn_lst3_mc.onPress = fc_btn_Lst3PressHdlr;
   _root.Xm_All_Mc.btn_lst3_mc.onRelease = _root.Xm_All_Mc.btn_lst3_mc.onReleaseOutside = fc_btn_Lst3ReleaseHdlr;
   _root.Xm_All_Mc.btn_lst4_mc.onPress = fc_btn_Lst4PressHdlr;
   _root.Xm_All_Mc.btn_lst4_mc.onRelease = _root.Xm_All_Mc.btn_lst4_mc.onReleaseOutside = fc_btn_Lst4ReleaseHdlr;
   _root.Xm_All_Mc.btn_lst5_mc.onPress = fc_btn_Lst5PressHdlr;
   _root.Xm_All_Mc.btn_lst5_mc.onRelease = _root.Xm_All_Mc.btn_lst5_mc.onReleaseOutside = fc_btn_Lst5ReleaseHdlr;
   _root.Xm_All_Mc.btn_listup_mc.onPress = fc_btn_LstUpPressHdlr;
   _root.Xm_All_Mc.btn_listup_mc.onRelease = _root.Xm_All_Mc.btn_listup_mc.onReleaseOutside = fc_btn_LstUpReleaseHdlr;
   _root.Xm_All_Mc.btn_listdwn_mc.onPress = fc_btn_LstDnPressHdlr;
   _root.Xm_All_Mc.btn_listdwn_mc.onRelease = _root.Xm_All_Mc.btn_listdwn_mc.onReleaseOutside = fc_btn_LstDnReleaseHdlr;
   _root.Xm_All_Mc.ind_scrollBase_mc.onPress = fc_btn_SrcBarPressHdlr;
   _root.Xm_All_Mc.xm_scrollbar_mc.onPress = fc_btn_NonPressHdlr;
}
function fc_com_DelHdlrXmAllLst()
{
   _root.fc_com_DelHdlrXmAllTab();
   delete _root.Xm_All_Mc.btn_lst0_mc.onPress;
   delete _root.Xm_All_Mc.btn_lst0_mc.onRelease;
   delete _root.Xm_All_Mc.btn_lst0_mc.onReleaseOutside;
   delete _root.Xm_All_Mc.btn_lst1_mc.onPress;
   delete _root.Xm_All_Mc.btn_lst1_mc.onRelease;
   delete _root.Xm_All_Mc.btn_lst1_mc.onReleaseOutside;
   delete _root.Xm_All_Mc.btn_lst2_mc.onPress;
   delete _root.Xm_All_Mc.btn_lst2_mc.onRelease;
   delete _root.Xm_All_Mc.btn_lst2_mc.onReleaseOutside;
   delete _root.Xm_All_Mc.btn_lst3_mc.onPress;
   delete _root.Xm_All_Mc.btn_lst3_mc.onRelease;
   delete _root.Xm_All_Mc.btn_lst3_mc.onReleaseOutside;
   delete _root.Xm_All_Mc.btn_lst4_mc.onPress;
   delete _root.Xm_All_Mc.btn_lst4_mc.onRelease;
   delete _root.Xm_All_Mc.btn_lst4_mc.onReleaseOutside;
   delete _root.Xm_All_Mc.btn_lst5_mc.onPress;
   delete _root.Xm_All_Mc.btn_lst5_mc.onRelease;
   delete _root.Xm_All_Mc.btn_lst5_mc.onReleaseOutside;
   delete _root.Xm_All_Mc.btn_listup_mc.onPress;
   delete _root.Xm_All_Mc.btn_listup_mc.onRelease;
   delete _root.Xm_All_Mc.btn_listup_mc.onReleaseOutside;
   delete _root.Xm_All_Mc.btn_listdwn_mc.onPress;
   delete _root.Xm_All_Mc.btn_listdwn_mc.onRelease;
   delete _root.Xm_All_Mc.btn_listdwn_mc.onReleaseOutside;
}
function fc_com_SetHdlrXmPchLst()
{
   _root.fc_com_SetHdlrXmAllTab();
   _root.Xm_All_Mc.btn_pchlst0_mc.onPress = fc_btn_PchLst0PressHdlr;
   _root.Xm_All_Mc.btn_pchlst0_mc.onRelease = _root.Xm_All_Mc.btn_pchlst0_mc.onReleaseOutside = fc_btn_PchLst0ReleaseHdlr;
   _root.Xm_All_Mc.btn_pchlst1_mc.onPress = fc_btn_PchLst1PressHdlr;
   _root.Xm_All_Mc.btn_pchlst1_mc.onRelease = _root.Xm_All_Mc.btn_pchlst1_mc.onReleaseOutside = fc_btn_PchLst1ReleaseHdlr;
   _root.Xm_All_Mc.btn_pchlst2_mc.onPress = fc_btn_PchLst2PressHdlr;
   _root.Xm_All_Mc.btn_pchlst2_mc.onRelease = _root.Xm_All_Mc.btn_pchlst2_mc.onReleaseOutside = fc_btn_PchLst2ReleaseHdlr;
   _root.Xm_All_Mc.btn_pchlst3_mc.onPress = fc_btn_PchLst3PressHdlr;
   _root.Xm_All_Mc.btn_pchlst3_mc.onRelease = _root.Xm_All_Mc.btn_pchlst3_mc.onReleaseOutside = fc_btn_PchLst3ReleaseHdlr;
   _root.Xm_All_Mc.btn_pchlst4_mc.onPress = fc_btn_PchLst4PressHdlr;
   _root.Xm_All_Mc.btn_pchlst4_mc.onRelease = _root.Xm_All_Mc.btn_pchlst4_mc.onReleaseOutside = fc_btn_PchLst4ReleaseHdlr;
   _root.Xm_All_Mc.btn_pchlst5_mc.onPress = fc_btn_PchLst5PressHdlr;
   _root.Xm_All_Mc.btn_pchlst5_mc.onRelease = _root.Xm_All_Mc.btn_pchlst5_mc.onReleaseOutside = fc_btn_PchLst5ReleaseHdlr;
}
function fc_com_DelHdlrXmPchLst()
{
   delete _root.Xm_All_Mc.btn_pchlst0_mc.onPress;
   delete _root.Xm_All_Mc.btn_pchlst0_mc.onRelease;
   delete _root.Xm_All_Mc.btn_pchlst0_mc.onReleaseOutside;
   delete _root.Xm_All_Mc.btn_pchlst1_mc.onPress;
   delete _root.Xm_All_Mc.btn_pchlst1_mc.onRelease;
   delete _root.Xm_All_Mc.btn_pchlst1_mc.onReleaseOutside;
   delete _root.Xm_All_Mc.btn_pchlst2_mc.onPress;
   delete _root.Xm_All_Mc.btn_pchlst2_mc.onRelease;
   delete _root.Xm_All_Mc.btn_pchlst2_mc.onReleaseOutside;
   delete _root.Xm_All_Mc.btn_pchlst3_mc.onPress;
   delete _root.Xm_All_Mc.btn_pchlst3_mc.onRelease;
   delete _root.Xm_All_Mc.btn_pchlst3_mc.onReleaseOutside;
   delete _root.Xm_All_Mc.btn_pchlst4_mc.onPress;
   delete _root.Xm_All_Mc.btn_pchlst4_mc.onRelease;
   delete _root.Xm_All_Mc.btn_pchlst4_mc.onReleaseOutside;
   delete _root.Xm_All_Mc.btn_pchlst5_mc.onPress;
   delete _root.Xm_All_Mc.btn_pchlst5_mc.onRelease;
   delete _root.Xm_All_Mc.btn_pchlst5_mc.onReleaseOutside;
}
function fc_com_SetHdlrXmCatLst()
{
   _root.fc_com_SetHdlrXmAllTab();
   _root.Xm_All_Mc.btn_catlst0_mc.onPress = fc_btn_CatLst0PressHdlr;
   _root.Xm_All_Mc.btn_catlst0_mc.onRelease = _root.Xm_All_Mc.btn_catlst0_mc.onReleaseOutside = fc_btn_CatLst0ReleaseHdlr;
   _root.Xm_All_Mc.btn_catlst1_mc.onPress = fc_btn_CatLst1PressHdlr;
   _root.Xm_All_Mc.btn_catlst1_mc.onRelease = _root.Xm_All_Mc.btn_catlst1_mc.onReleaseOutside = fc_btn_CatLst1ReleaseHdlr;
   _root.Xm_All_Mc.btn_catlst2_mc.onPress = fc_btn_CatLst2PressHdlr;
   _root.Xm_All_Mc.btn_catlst2_mc.onRelease = _root.Xm_All_Mc.btn_catlst2_mc.onReleaseOutside = fc_btn_CatLst2ReleaseHdlr;
   _root.Xm_All_Mc.btn_catlst3_mc.onPress = fc_btn_CatLst3PressHdlr;
   _root.Xm_All_Mc.btn_catlst3_mc.onRelease = _root.Xm_All_Mc.btn_catlst3_mc.onReleaseOutside = fc_btn_CatLst3ReleaseHdlr;
   _root.Xm_All_Mc.btn_catlst4_mc.onPress = fc_btn_CatLst4PressHdlr;
   _root.Xm_All_Mc.btn_catlst4_mc.onRelease = _root.Xm_All_Mc.btn_catlst4_mc.onReleaseOutside = fc_btn_CatLst4ReleaseHdlr;
   _root.Xm_All_Mc.btn_catlst5_mc.onPress = fc_btn_CatLst5PressHdlr;
   _root.Xm_All_Mc.btn_catlst5_mc.onRelease = _root.Xm_All_Mc.btn_catlst5_mc.onReleaseOutside = fc_btn_CatLst5ReleaseHdlr;
   _root.Xm_All_Mc.btn_listup_mc.onPress = fc_btn_LstUpPressHdlr;
   _root.Xm_All_Mc.btn_listup_mc.onRelease = _root.Xm_All_Mc.btn_listup_mc.onReleaseOutside = fc_btn_LstUpReleaseHdlr;
   _root.Xm_All_Mc.btn_listdwn_mc.onPress = fc_btn_LstDnPressHdlr;
   _root.Xm_All_Mc.btn_listdwn_mc.onRelease = _root.Xm_All_Mc.btn_listdwn_mc.onReleaseOutside = fc_btn_LstDnReleaseHdlr;
   _root.Xm_All_Mc.ind_scrollBase_mc.onPress = fc_btn_SrcBarPressHdlr;
   _root.Xm_All_Mc.xm_scrollbar_mc.onPress = fc_btn_NonPressHdlr;
}
function fc_com_DelHdlrXmCatLst()
{
   delete _root.Xm_All_Mc.btn_catlst0_mc.onPress;
   delete _root.Xm_All_Mc.btn_catlst0_mc.onRelease;
   delete _root.Xm_All_Mc.btn_catlst0_mc.onReleaseOutside;
   delete _root.Xm_All_Mc.btn_catlst1_mc.onPress;
   delete _root.Xm_All_Mc.btn_catlst1_mc.onRelease;
   delete _root.Xm_All_Mc.btn_catlst1_mc.onReleaseOutside;
   delete _root.Xm_All_Mc.btn_catlst2_mc.onPress;
   delete _root.Xm_All_Mc.btn_catlst2_mc.onRelease;
   delete _root.Xm_All_Mc.btn_catlst2_mc.onReleaseOutside;
   delete _root.Xm_All_Mc.btn_catlst3_mc.onPress;
   delete _root.Xm_All_Mc.btn_catlst3_mc.onRelease;
   delete _root.Xm_All_Mc.btn_catlst3_mc.onReleaseOutside;
   delete _root.Xm_All_Mc.btn_catlst4_mc.onPress;
   delete _root.Xm_All_Mc.btn_catlst4_mc.onRelease;
   delete _root.Xm_All_Mc.btn_catlst4_mc.onReleaseOutside;
   delete _root.Xm_All_Mc.btn_catlst5_mc.onPress;
   delete _root.Xm_All_Mc.btn_catlst5_mc.onRelease;
   delete _root.Xm_All_Mc.btn_catlst5_mc.onReleaseOutside;
   delete _root.Xm_All_Mc.btn_listup_mc.onPress;
   delete _root.Xm_All_Mc.btn_listup_mc.onRelease;
   delete _root.Xm_All_Mc.btn_listup_mc.onReleaseOutside;
   delete _root.Xm_All_Mc.btn_listdwn_mc.onPress;
   delete _root.Xm_All_Mc.btn_listdwn_mc.onRelease;
   delete _root.Xm_All_Mc.btn_listdwn_mc.onReleaseOutside;
}
function fc_com_SetHdlrXmAllDirect()
{
   _root.fc_com_SetHdlrXmAllTab();
   _root.Xm_All_Mc.btn_1_mc.onPress = fc_btn_Num1PressHdlr;
   _root.Xm_All_Mc.btn_1_mc.onRelease = _root.Xm_All_Mc.btn_1_mc.onReleaseOutside = fc_btn_Num1ReleaseHdlr;
   _root.Xm_All_Mc.btn_2_mc.onPress = fc_btn_Num2PressHdlr;
   _root.Xm_All_Mc.btn_2_mc.onRelease = _root.Xm_All_Mc.btn_2_mc.onReleaseOutside = fc_btn_Num2ReleaseHdlr;
   _root.Xm_All_Mc.btn_3_mc.onPress = fc_btn_Num3PressHdlr;
   _root.Xm_All_Mc.btn_3_mc.onRelease = _root.Xm_All_Mc.btn_3_mc.onReleaseOutside = fc_btn_Num3ReleaseHdlr;
   _root.Xm_All_Mc.btn_4_mc.onPress = fc_btn_Num4PressHdlr;
   _root.Xm_All_Mc.btn_4_mc.onRelease = _root.Xm_All_Mc.btn_4_mc.onReleaseOutside = fc_btn_Num4ReleaseHdlr;
   _root.Xm_All_Mc.btn_5_mc.onPress = fc_btn_Num5PressHdlr;
   _root.Xm_All_Mc.btn_5_mc.onRelease = _root.Xm_All_Mc.btn_5_mc.onReleaseOutside = fc_btn_Num5ReleaseHdlr;
   _root.Xm_All_Mc.btn_6_mc.onPress = fc_btn_Num6PressHdlr;
   _root.Xm_All_Mc.btn_6_mc.onRelease = _root.Xm_All_Mc.btn_6_mc.onReleaseOutside = fc_btn_Num6ReleaseHdlr;
   _root.Xm_All_Mc.btn_7_mc.onPress = fc_btn_Num7PressHdlr;
   _root.Xm_All_Mc.btn_7_mc.onRelease = _root.Xm_All_Mc.btn_7_mc.onReleaseOutside = fc_btn_Num7ReleaseHdlr;
   _root.Xm_All_Mc.btn_8_mc.onPress = fc_btn_Num8PressHdlr;
   _root.Xm_All_Mc.btn_8_mc.onRelease = _root.Xm_All_Mc.btn_8_mc.onReleaseOutside = fc_btn_Num8ReleaseHdlr;
   _root.Xm_All_Mc.btn_9_mc.onPress = fc_btn_Num9PressHdlr;
   _root.Xm_All_Mc.btn_9_mc.onRelease = _root.Xm_All_Mc.btn_9_mc.onReleaseOutside = fc_btn_Num9ReleaseHdlr;
   _root.Xm_All_Mc.btn_0_mc.onPress = fc_btn_Num0PressHdlr;
   _root.Xm_All_Mc.btn_0_mc.onRelease = _root.Xm_All_Mc.btn_0_mc.onReleaseOutside = fc_btn_Num0ReleaseHdlr;
   _root.Xm_All_Mc.btn_done_mc.onPress = fc_btn_DonePressHdlr;
   _root.Xm_All_Mc.btn_done_mc.onRelease = _root.Xm_All_Mc.btn_done_mc.onReleaseOutside = fc_btn_DoneReleaseHdlr;
   _root.Xm_All_Mc.btn_return_mc.onPress = fc_btn_BSPressHdlr;
   _root.Xm_All_Mc.btn_return_mc.onRelease = _root.Xm_All_Mc.btn_return_mc.onReleaseOutside = fc_btn_BSReleaseHdlr;
}
function fc_com_DelHdlrXmAllDirect()
{
   _root.fc_com_DelHdlrXmAllTab();
   delete _root.Xm_All_Mc.btn_1_mc.onPress;
   delete _root.Xm_All_Mc.btn_1_mc.onRelease;
   delete _root.Xm_All_Mc.btn_1_mc.onReleaseOutside;
   delete _root.Xm_All_Mc.btn_2_mc.onPress;
   delete _root.Xm_All_Mc.btn_2_mc.onRelease;
   delete _root.Xm_All_Mc.btn_2_mc.onReleaseOutside;
   delete _root.Xm_All_Mc.btn_3_mc.onPress;
   delete _root.Xm_All_Mc.btn_3_mc.onRelease;
   delete _root.Xm_All_Mc.btn_3_mc.onReleaseOutside;
   delete _root.Xm_All_Mc.btn_4_mc.onPress;
   delete _root.Xm_All_Mc.btn_4_mc.onRelease;
   delete _root.Xm_All_Mc.btn_4_mc.onReleaseOutside;
   delete _root.Xm_All_Mc.btn_5_mc.onPress;
   delete _root.Xm_All_Mc.btn_5_mc.onRelease;
   delete _root.Xm_All_Mc.btn_5_mc.onReleaseOutside;
   delete _root.Xm_All_Mc.btn_6_mc.onPress;
   delete _root.Xm_All_Mc.btn_6_mc.onRelease;
   delete _root.Xm_All_Mc.btn_6_mc.onReleaseOutside;
   delete _root.Xm_All_Mc.btn_7_mc.onPress;
   delete _root.Xm_All_Mc.btn_7_mc.onRelease;
   delete _root.Xm_All_Mc.btn_7_mc.onReleaseOutside;
   delete _root.Xm_All_Mc.btn_8_mc.onPress;
   delete _root.Xm_All_Mc.btn_8_mc.onRelease;
   delete _root.Xm_All_Mc.btn_8_mc.onReleaseOutside;
   delete _root.Xm_All_Mc.btn_9_mc.onPress;
   delete _root.Xm_All_Mc.btn_9_mc.onRelease;
   delete _root.Xm_All_Mc.btn_9_mc.onReleaseOutside;
   delete _root.Xm_All_Mc.btn_0_mc.onPress;
   delete _root.Xm_All_Mc.btn_0_mc.onRelease;
   delete _root.Xm_All_Mc.btn_0_mc.onReleaseOutside;
   delete _root.Xm_All_Mc.btn_done_mc.onPress;
   delete _root.Xm_All_Mc.btn_done_mc.onRelease;
   delete _root.Xm_All_Mc.btn_done_mc.onReleaseOutside;
   delete _root.Xm_All_Mc.btn_return_mc.onPress;
   delete _root.Xm_All_Mc.btn_return_mc.onRelease;
   delete _root.Xm_All_Mc.btn_return_mc.onReleaseOutside;
}
function fc_com_SetHdlrXmDiag()
{
   _root.fc_com_SetHdlrXmAllTab();
   _root.Xm_All_Mc.btn_lst0_mc.onPress = fc_btn_Lst0PressHdlr;
   _root.Xm_All_Mc.btn_lst0_mc.onRelease = _root.Xm_All_Mc.btn_lst0_mc.onReleaseOutside = fc_btn_Lst0ReleaseHdlr;
   _root.Xm_All_Mc.btn_lst1_mc.onPress = fc_btn_Lst1PressHdlr;
   _root.Xm_All_Mc.btn_lst1_mc.onRelease = _root.Xm_All_Mc.btn_lst1_mc.onReleaseOutside = fc_btn_Lst1ReleaseHdlr;
   _root.Xm_All_Mc.btn_lst2_mc.onPress = fc_btn_Lst2PressHdlr;
   _root.Xm_All_Mc.btn_lst2_mc.onRelease = _root.Xm_All_Mc.btn_lst2_mc.onReleaseOutside = fc_btn_Lst2ReleaseHdlr;
   _root.Xm_All_Mc.btn_lst3_mc.onPress = fc_btn_Lst3PressHdlr;
   _root.Xm_All_Mc.btn_lst3_mc.onRelease = _root.Xm_All_Mc.btn_lst3_mc.onReleaseOutside = fc_btn_Lst3ReleaseHdlr;
   _root.Xm_All_Mc.btn_lst4_mc.onPress = fc_btn_Lst4PressHdlr;
   _root.Xm_All_Mc.btn_lst4_mc.onRelease = _root.Xm_All_Mc.btn_lst4_mc.onReleaseOutside = fc_btn_Lst4ReleaseHdlr;
   _root.Xm_All_Mc.btn_lst5_mc.onPress = fc_btn_Lst5PressHdlr;
   _root.Xm_All_Mc.btn_lst5_mc.onRelease = _root.Xm_All_Mc.btn_lst5_mc.onReleaseOutside = fc_btn_Lst5ReleaseHdlr;
}
function fc_com_DelHdlrXmDiag()
{
   _root.fc_com_DelHdlrXmAllTab();
   delete _root.Xm_All_Mc.btn_lst0_mc.onPress;
   delete _root.Xm_All_Mc.btn_lst0_mc.onRelease;
   delete _root.Xm_All_Mc.btn_lst0_mc.onReleaseOutside;
   delete _root.Xm_All_Mc.btn_lst1_mc.onPress;
   delete _root.Xm_All_Mc.btn_lst1_mc.onRelease;
   delete _root.Xm_All_Mc.btn_lst1_mc.onReleaseOutside;
   delete _root.Xm_All_Mc.btn_lst2_mc.onPress;
   delete _root.Xm_All_Mc.btn_lst2_mc.onRelease;
   delete _root.Xm_All_Mc.btn_lst2_mc.onReleaseOutside;
   delete _root.Xm_All_Mc.btn_lst3_mc.onPress;
   delete _root.Xm_All_Mc.btn_lst3_mc.onRelease;
   delete _root.Xm_All_Mc.btn_lst3_mc.onReleaseOutside;
   delete _root.Xm_All_Mc.btn_lst4_mc.onPress;
   delete _root.Xm_All_Mc.btn_lst4_mc.onRelease;
   delete _root.Xm_All_Mc.btn_lst4_mc.onReleaseOutside;
   delete _root.Xm_All_Mc.btn_lst5_mc.onPress;
   delete _root.Xm_All_Mc.btn_lst5_mc.onRelease;
   delete _root.Xm_All_Mc.btn_lst5_mc.onReleaseOutside;
}
function fc_com_SetHdlrXmErrDag()
{
   _root.Av_Mult_Mc.edl_mc.onPress = fc_btn_ErrDagLPressHdlr;
   _root.Xm_All_Mc.edr_mc.onPress = fc_btn_ErrDagRPressHdlr;
}
function fc_com_DelHdlrXmErrDag()
{
   delete _root.Av_Mult_Mc.edl_mc.onPress;
   delete _root.Xm_All_Mc.edr_mc.onPress;
}
function fc_com_SatUpdBtn()
{
   fc_com_SetBtn(_root.Av_Mult_Mc.btn_Xm_tuneDn_mc,Number(bf_sts_Sat.STUP_XM_BTN_CHDN));
   fc_com_SetBtn(_root.Av_Mult_Mc.btn_Xm_tuneUp_mc,Number(bf_sts_Sat.STUP_XM_BTN_CHUP));
   fc_com_SetBtn(_root.Av_Mult_Mc.btn_Xm_RwdDn_mc,Number(bf_sts_Sat.STUP_XM_BTN_PCHDN));
   fc_com_SetBtn(_root.Av_Mult_Mc.btn_Xm_FwdUp_mc,Number(bf_sts_Sat.STUP_XM_BTN_PCHUP));
   fc_com_SetBtn(_root.Xm_All_Mc.btn_sel_mc,Number(bf_sts_Sat.STUP_XM_BTN_SEARCH));
   fc_com_SetBtn(_root.Xm_All_Mc.btn_prefence_mc,Number(bf_sts_Sat.STUP_XM_BTN_SETTING));
   fc_com_SetBtn(_root.Xm_All_Mc.btn_bck_mc,Number(bf_sts_Sat.STUP_XM_BTN_BACK));
   fc_com_SetScrBtn(_root.Xm_All_Mc.btn_tab1_mc,Number(bf_sts_Sat.STUP_XM_BTN_ABMSCR));
   fc_com_SetScrBtn(_root.Xm_All_Mc.btn_tab2_mc,Number(bf_sts_Sat.STUP_XM_BTN_TTLSCR));
   fc_com_SetScrBtn(_root.Xm_All_Mc.btn_tab3_mc,Number(bf_sts_Sat.STUP_XM_BTN_ARTSCR));
   fc_com_SetScrBtn(_root.Xm_All_Mc.btn_tab4_mc,Number(bf_sts_Sat.STUP_XM_BTN_CONSCR));
   if(Number(bf_sts_Sat.STUP_COM_XMMOD) != DRW_XM_MOD_TOP && Number(bf_sts_Sat.STUP_COM_XMMOD) != DRW_XM_MOD_CH0 && Number(bf_sts_Sat.STUP_COM_XMMOD) != DRW_XM_MOD_DAG)
   {
      fc_com_SetBtn(_root.Xm_All_Mc.btn_preset_mc,Number(bf_sts_Sat.STUP_XM_BTN_PCH));
      fc_com_SetBtn(_root.Xm_All_Mc.btn_channel_mc,Number(bf_sts_Sat.STUP_XM_BTN_CH));
      fc_com_SetBtn(_root.Xm_All_Mc.btn_direct_mc,Number(bf_sts_Sat.STUP_XM_BTN_DIR));
      fc_com_SetBtn(_root.Xm_All_Mc.btn_category_mc,Number(bf_sts_Sat.STUP_XM_BTN_CAT));
   }
   fc_com_SetBtn(_root.Xm_All_Mc.btn_lst0_mc,Number(bf_sts_Sat.STUP_XM_BTN_LST1));
   fc_com_SetBtn(_root.Xm_All_Mc.btn_lst1_mc,Number(bf_sts_Sat.STUP_XM_BTN_LST2));
   fc_com_SetBtn(_root.Xm_All_Mc.btn_lst2_mc,Number(bf_sts_Sat.STUP_XM_BTN_LST3));
   fc_com_SetBtn(_root.Xm_All_Mc.btn_lst3_mc,Number(bf_sts_Sat.STUP_XM_BTN_LST4));
   fc_com_SetBtn(_root.Xm_All_Mc.btn_lst4_mc,Number(bf_sts_Sat.STUP_XM_BTN_LST5));
   fc_com_SetBtn(_root.Xm_All_Mc.btn_lst5_mc,Number(bf_sts_Sat.STUP_XM_BTN_LST6));
   fc_com_SetBtn(_root.Xm_All_Mc.btn_pchlst0_mc,Number(bf_sts_Sat.STUP_XM_BTN_PCHLST1));
   fc_com_SetBtn(_root.Xm_All_Mc.btn_pchlst1_mc,Number(bf_sts_Sat.STUP_XM_BTN_PCHLST2));
   fc_com_SetBtn(_root.Xm_All_Mc.btn_pchlst2_mc,Number(bf_sts_Sat.STUP_XM_BTN_PCHLST3));
   fc_com_SetBtn(_root.Xm_All_Mc.btn_pchlst3_mc,Number(bf_sts_Sat.STUP_XM_BTN_PCHLST4));
   fc_com_SetBtn(_root.Xm_All_Mc.btn_pchlst4_mc,Number(bf_sts_Sat.STUP_XM_BTN_PCHLST5));
   fc_com_SetBtn(_root.Xm_All_Mc.btn_pchlst5_mc,Number(bf_sts_Sat.STUP_XM_BTN_PCHLST6));
   fc_com_SetBtn(_root.Xm_All_Mc.btn_catlst0_mc,Number(bf_sts_Sat.STUP_XM_BTN_LST1));
   fc_com_SetBtn(_root.Xm_All_Mc.btn_catlst1_mc,Number(bf_sts_Sat.STUP_XM_BTN_LST2));
   fc_com_SetBtn(_root.Xm_All_Mc.btn_catlst2_mc,Number(bf_sts_Sat.STUP_XM_BTN_LST3));
   fc_com_SetBtn(_root.Xm_All_Mc.btn_catlst3_mc,Number(bf_sts_Sat.STUP_XM_BTN_LST4));
   fc_com_SetBtn(_root.Xm_All_Mc.btn_catlst4_mc,Number(bf_sts_Sat.STUP_XM_BTN_LST5));
   fc_com_SetBtn(_root.Xm_All_Mc.btn_catlst5_mc,Number(bf_sts_Sat.STUP_XM_BTN_LST6));
   if(Number(bf_sts_Sat.STUP_COM_XMMOD) == DRW_XM_MOD_CH || Number(bf_sts_Sat.STUP_COM_XMMOD) == DRW_XM_MOD_CATCH || Number(bf_sts_Sat.STUP_COM_XMMOD) == DRW_XM_MOD_CAT)
   {
      fc_com_SetBtn(_root.Xm_All_Mc.btn_listdwn_mc,Number(bf_sts_Sat.STUP_XM_BTN_LSTDN));
      fc_com_SetBtn(_root.Xm_All_Mc.btn_listup_mc,Number(bf_sts_Sat.STUP_XM_BTN_LSTUP));
   }
   fc_com_SetBtn(_root.Xm_All_Mc.btn_return_mc,Number(bf_sts_Sat.STUP_XM_BTN_BS));
   fc_com_SetBtn(_root.Xm_All_Mc.btn_done_mc,Number(bf_sts_Sat.STUP_XM_BTN_DONE));
   fc_com_SetBtn(_root.Xm_All_Mc.btn_0_mc,Number(bf_sts_Sat.STUP_XM_BTN_BT0));
   fc_com_SetBtn(_root.Xm_All_Mc.btn_1_mc,Number(bf_sts_Sat.STUP_XM_BTN_BT1));
   fc_com_SetBtn(_root.Xm_All_Mc.btn_2_mc,Number(bf_sts_Sat.STUP_XM_BTN_BT2));
   fc_com_SetBtn(_root.Xm_All_Mc.btn_3_mc,Number(bf_sts_Sat.STUP_XM_BTN_BT3));
   fc_com_SetBtn(_root.Xm_All_Mc.btn_4_mc,Number(bf_sts_Sat.STUP_XM_BTN_BT4));
   fc_com_SetBtn(_root.Xm_All_Mc.btn_5_mc,Number(bf_sts_Sat.STUP_XM_BTN_BT5));
   fc_com_SetBtn(_root.Xm_All_Mc.btn_6_mc,Number(bf_sts_Sat.STUP_XM_BTN_BT6));
   fc_com_SetBtn(_root.Xm_All_Mc.btn_7_mc,Number(bf_sts_Sat.STUP_XM_BTN_BT7));
   fc_com_SetBtn(_root.Xm_All_Mc.btn_8_mc,Number(bf_sts_Sat.STUP_XM_BTN_BT8));
   fc_com_SetBtn(_root.Xm_All_Mc.btn_9_mc,Number(bf_sts_Sat.STUP_XM_BTN_BT9));
   fc_com_SatBtnColUpd();
}
function fc_com_SatUpdSts()
{
   var _loc12_;
   var _loc10_;
   var _loc8_;
   var _loc9_;
   var _loc11_;
   var _loc7_;
   var _loc5_;
   var _loc6_;
   _root.Av_Mult_Mc.xm_band_text.text = bf_sts_Sat.STUP_XM_STS_BAND;
   if(Number(bf_sts_Sat.STUP_COM_XMMOD) == DRW_XM_MOD_DAG)
   {
      _root.Xm_All_Mc.xm_band_text.text = bf_sts_Sat.STUP_XM_STS_BAND;
   }
   if(this.nCurrentDispMode == this.N_MODE_MULT)
   {
      if(Number(bf_sts_Sat.STUP_XM_STS_TCHNO) == 0)
      {
         _root.Av_Mult_Mc.split_xm_chname.text = "";
      }
      else
      {
         _root.Av_Mult_Mc.split_xm_chname.text = bf_sts_Sat.STUP_XM_STS_CHNAME;
      }
      _root.Av_Mult_Mc.xm_pchnum_mc.gotoAndStop("NONE");
   }
   else
   {
      _root.Av_Mult_Mc.split_xm_chname.text = "";
      switch(Number(bf_sts_Sat.STUP_COM_XMMOD))
      {
         case DRW_XM_MOD_TOP:
            _root.Xm_All_Mc.xm_top_chname_text.text = bf_sts_Sat.STUP_XM_STS_CHNAME;
            break;
         case DRW_XM_MOD_CH0:
            _root.Xm_All_Mc.xm_ch0_chname_text.text = bf_sts_Sat.STUP_XM_STS_CHNAME;
            break;
         case DRW_XM_MOD_PCH:
            _root.Xm_All_Mc.xm_pch_chname_text.text = bf_sts_Sat.STUP_XM_STS_CHNAME;
            break;
         case DRW_XM_MOD_CH:
         case DRW_XM_MOD_CATCH:
            _root.Xm_All_Mc.xm_channel_chname_text.text = bf_sts_Sat.STUP_XM_STS_CHNAME;
            break;
         case DRW_XM_MOD_CAT:
            _root.Xm_All_Mc.xm_cat_chname_text.text = bf_sts_Sat.STUP_XM_STS_CHNAME;
            break;
         case DRW_XM_MOD_DIR:
            _root.Xm_All_Mc.xm_dir_chname_text.text = bf_sts_Sat.STUP_XM_STS_CHNAME;
      }
      if(Number(bf_sts_Sat.STUP_XM_STS_TCHNO) == 0 || Number(bf_sts_Sat.STUP_COM_XMMOD) == DRW_XM_MOD_DAG)
      {
         _root.Av_Mult_Mc.xm_pchnum_mc.gotoAndStop("NONE");
      }
      else
      {
         switch(Number(bf_sts_Sat.STUP_XM_STS_PCHNO))
         {
            case 1:
               _root.Av_Mult_Mc.xm_pchnum_mc.gotoAndStop("PCH1");
               break;
            case 2:
               _root.Av_Mult_Mc.xm_pchnum_mc.gotoAndStop("PCH2");
               break;
            case 3:
               _root.Av_Mult_Mc.xm_pchnum_mc.gotoAndStop("PCH3");
               break;
            case 4:
               _root.Av_Mult_Mc.xm_pchnum_mc.gotoAndStop("PCH4");
               break;
            case 5:
               _root.Av_Mult_Mc.xm_pchnum_mc.gotoAndStop("PCH5");
               break;
            case 6:
               _root.Av_Mult_Mc.xm_pchnum_mc.gotoAndStop("PCH6");
               break;
            default:
               _root.Av_Mult_Mc.xm_pchnum_mc.gotoAndStop("NONE");
         }
         switch(Number(bf_sts_com.STUP_COM_DSPLNG))
         {
            case M_SET_LNG_ENG_NA:
               _root.Av_Mult_Mc.xm_pchnum_mc.mlng_mc.gotoAndStop("ENG_NA");
               break;
            case M_SET_LNG_FRN_NA:
               _root.Av_Mult_Mc.xm_pchnum_mc.mlng_mc.gotoAndStop("FRN_NA");
               break;
            case M_SET_LNG_ESP_NA:
               _root.Av_Mult_Mc.xm_pchnum_mc.mlng_mc.gotoAndStop("ESP_NA");
               break;
            default:
               _root.Av_Mult_Mc.xm_pchnum_mc.mlng_mc.gotoAndStop("NONE");
         }
      }
   }
   if(Number(bf_sts_Sat.STUP_XM_STS_TCHNO) == 0)
   {
      _root.Xm_All_Mc.xm_top_catename_text.text = "";
      _root.Xm_All_Mc.xm_pch_catename_text.text = "";
      _root.Xm_All_Mc.xm_channel_catename_text.text = "";
      _root.Xm_All_Mc.xm_cat_catename_text.text = "";
      _root.Xm_All_Mc.xm_dir_catename_text.text = "";
   }
   else
   {
      switch(Number(bf_sts_Sat.STUP_COM_XMMOD))
      {
         case DRW_XM_MOD_TOP:
            _root.Xm_All_Mc.xm_top_catename_text.text = bf_sts_Sat.STUP_XM_STS_CATEGORY;
            break;
         case DRW_XM_MOD_CH0:
            break;
         case DRW_XM_MOD_PCH:
            _root.Xm_All_Mc.xm_pch_catename_text.text = bf_sts_Sat.STUP_XM_STS_CATEGORY;
            break;
         case DRW_XM_MOD_CH:
         case DRW_XM_MOD_CATCH:
            _root.Xm_All_Mc.xm_channel_catename_text.text = bf_sts_Sat.STUP_XM_STS_CATEGORY;
            break;
         case DRW_XM_MOD_CAT:
            _root.Xm_All_Mc.xm_cat_catename_text.text = bf_sts_Sat.STUP_XM_STS_CATEGORY;
            break;
         case DRW_XM_MOD_DIR:
            _root.Xm_All_Mc.xm_dir_catename_text.text = bf_sts_Sat.STUP_XM_STS_CATEGORY;
      }
   }
   if(Number(bf_sts_Sat.STUP_COM_XMMOD) == DRW_XM_MOD_DAG)
   {
      _root.Av_Mult_Mc.xm_chnum1_mc.gotoAndStop(1);
      _root.Av_Mult_Mc.xm_chnum2_mc.gotoAndStop(1);
      _root.Av_Mult_Mc.xm_chnum3_mc.gotoAndStop(1);
      _root.Av_Mult_Mc.xm_chnumm_mc.gotoAndStop(1);
   }
   else if(Number(bf_sts_Sat.STUP_XM_STS_TCHNO) == 0)
   {
      if(Number(bf_sts_Sat.STUP_COM_XMMOD) == DRW_XM_MOD_DIR || Number(bf_sts_Sat.STUP_COM_XMMOD) == DRW_XM_MOD_CAT || Number(bf_sts_Sat.STUP_COM_XMMOD) == DRW_XM_MOD_CATCH)
      {
         _root.Av_Mult_Mc.xm_chnum1_mc.gotoAndStop(1);
         _root.Av_Mult_Mc.xm_chnum2_mc.gotoAndStop(1);
         _root.Av_Mult_Mc.xm_chnum3_mc.gotoAndStop(1);
         _root.Av_Mult_Mc.xm_chnumm_mc.gotoAndStop(1);
      }
      else
      {
         _root.Av_Mult_Mc.xm_chnum1_mc.gotoAndStop(1);
         _root.Av_Mult_Mc.xm_chnum2_mc.gotoAndStop(1);
         _root.Av_Mult_Mc.xm_chnum3_mc.gotoAndStop(2);
         _root.Av_Mult_Mc.xm_chnumm_mc._x = 129;
         switch(Number(bf_sts_com.STUP_COM_DSPLNG))
         {
            case M_SET_LNG_ENG_NA:
               _root.Av_Mult_Mc.xm_chnumm_mc.gotoAndStop("US");
               break;
            case M_SET_LNG_FRN_NA:
               _root.Av_Mult_Mc.xm_chnumm_mc.gotoAndStop("NFrance");
               break;
            case M_SET_LNG_ESP_NA:
               _root.Av_Mult_Mc.xm_chnumm_mc.gotoAndStop("NSpain");
               break;
            default:
               _root.Av_Mult_Mc.xm_chnumm_mc.gotoAndStop("NONE");
         }
      }
   }
   else
   {
      _loc10_ = Number(bf_sts_Sat.STUP_XM_STS_CHNO);
      _loc8_ = _loc10_ / 100 >> 0;
      _loc9_ = (_loc10_ - _loc8_ * 100) / 10 >> 0;
      _loc11_ = _loc10_ - _loc8_ * 100 - _loc9_ * 10 >> 0;
      if(_loc8_ == 0)
      {
         _root.Av_Mult_Mc.xm_chnum1_mc.gotoAndStop(1);
      }
      else
      {
         _root.Av_Mult_Mc.xm_chnum1_mc.gotoAndStop(_loc8_ + 2);
      }
      if(_loc9_ == 0 && _loc8_ == 0)
      {
         _root.Av_Mult_Mc.xm_chnum2_mc.gotoAndStop(1);
      }
      else
      {
         _root.Av_Mult_Mc.xm_chnum2_mc.gotoAndStop(_loc9_ + 2);
      }
      _root.Av_Mult_Mc.xm_chnum3_mc.gotoAndStop(_loc11_ + 2);
      _root.Av_Mult_Mc.xm_chnumm_mc._x = 107;
      switch(Number(bf_sts_com.STUP_COM_DSPLNG))
      {
         case M_SET_LNG_ENG_NA:
            _root.Av_Mult_Mc.xm_chnumm_mc.gotoAndStop("US");
            break;
         case M_SET_LNG_FRN_NA:
            _root.Av_Mult_Mc.xm_chnumm_mc.gotoAndStop("NFrance");
            break;
         case M_SET_LNG_ESP_NA:
            _root.Av_Mult_Mc.xm_chnumm_mc.gotoAndStop("NSpain");
            break;
         default:
            _root.Av_Mult_Mc.xm_chnumm_mc.gotoAndStop("NONE");
      }
   }
   _root.Xm_All_Mc.xm_inpcode_text.text = bf_sts_Sat.STUP_XM_STS_INPCODE;
   _root.Xm_All_Mc.id_text.text = bf_sts_Sat.STUP_XM_STS_RADIOID;
   _root.Xm_All_Mc.xm_diag_text.text = bf_sts_Sat.STUP_XM_STS_DIAGTEXT;
   _root.Xm_All_Mc.xm_scrollbar_mc._height = Number(bf_sts_Sat.STUP_XM_STS_LSTSIZ);
   _root.Xm_All_Mc.xm_scrollbar_mc._y = Number(bf_sts_Sat.STUP_XM_STS_LSTOFS) + 95;
   if(Number(bf_sts_Sat.STUP_XM_STS_ICONDSP) == _root.DRW_STSATR_OFF)
   {
      _root.Av_Mult_Mc.img_mc.gotoAndStop(IMG_FRAME_XM);
   }
   else
   {
      _root.Av_Mult_Mc.img_mc.gotoAndStop(1);
   }
   var _loc3_;
   var _loc0_;
   var _loc4_;
   if(Number(bf_sts_Sat.STUP_COM_XMMOD) == DRW_XM_MOD_PCH)
   {
      _root.Xm_All_Mc.btn_pchlst0_mc.Num_Text.text = "1.";
      _root.Xm_All_Mc.btn_pchlst1_mc.Num_Text.text = "2.";
      _root.Xm_All_Mc.btn_pchlst2_mc.Num_Text.text = "3.";
      _root.Xm_All_Mc.btn_pchlst3_mc.Num_Text.text = "4.";
      _root.Xm_All_Mc.btn_pchlst4_mc.Num_Text.text = "5.";
      _root.Xm_All_Mc.btn_pchlst5_mc.Num_Text.text = "6.";
      _root.Xm_All_Mc.btn_pchlst0_mc.Word_Text.text = bf_sts_Sat.STUP_XM_STS_PCHLSTTIL1;
      _root.Xm_All_Mc.btn_pchlst1_mc.Word_Text.text = bf_sts_Sat.STUP_XM_STS_PCHLSTTIL2;
      _root.Xm_All_Mc.btn_pchlst2_mc.Word_Text.text = bf_sts_Sat.STUP_XM_STS_PCHLSTTIL3;
      _root.Xm_All_Mc.btn_pchlst3_mc.Word_Text.text = bf_sts_Sat.STUP_XM_STS_PCHLSTTIL4;
      _root.Xm_All_Mc.btn_pchlst4_mc.Word_Text.text = bf_sts_Sat.STUP_XM_STS_PCHLSTTIL5;
      _root.Xm_All_Mc.btn_pchlst5_mc.Word_Text.text = bf_sts_Sat.STUP_XM_STS_PCHLSTTIL6;
   }
   else if(Number(bf_sts_Sat.STUP_COM_XMMOD) == DRW_XM_MOD_DAG)
   {
      _root.Xm_All_Mc.btn_lst0_mc.num_txt.text = "1.";
      _root.Xm_All_Mc.btn_lst1_mc.num_txt.text = "2.";
      _root.Xm_All_Mc.btn_lst2_mc.num_txt.text = "3.";
      _root.Xm_All_Mc.btn_lst3_mc.num_txt.text = "4.";
      _root.Xm_All_Mc.btn_lst4_mc.num_txt.text = "5.";
      _root.Xm_All_Mc.btn_lst5_mc.num_txt.text = "6.";
   }
   else if(Number(bf_sts_Sat.STUP_COM_XMMOD) == DRW_XM_MOD_CAT)
   {
      _root.Xm_All_Mc.btn_catlst0_mc.btn_text.text = bf_sts_Sat.STUP_XM_STS_LSTCAT1;
      _root.Xm_All_Mc.btn_catlst1_mc.btn_text.text = bf_sts_Sat.STUP_XM_STS_LSTCAT2;
      _root.Xm_All_Mc.btn_catlst2_mc.btn_text.text = bf_sts_Sat.STUP_XM_STS_LSTCAT3;
      _root.Xm_All_Mc.btn_catlst3_mc.btn_text.text = bf_sts_Sat.STUP_XM_STS_LSTCAT4;
      _root.Xm_All_Mc.btn_catlst4_mc.btn_text.text = bf_sts_Sat.STUP_XM_STS_LSTCAT5;
      _root.Xm_All_Mc.btn_catlst5_mc.btn_text.text = bf_sts_Sat.STUP_XM_STS_LSTCAT6;
   }
   else
   {
      arr_xmlst_chnum[0] = bf_sts_Sat.STUP_XM_STS_LSTCHNO1;
      arr_xmlst_chnum[1] = bf_sts_Sat.STUP_XM_STS_LSTCHNO2;
      arr_xmlst_chnum[2] = bf_sts_Sat.STUP_XM_STS_LSTCHNO3;
      arr_xmlst_chnum[3] = bf_sts_Sat.STUP_XM_STS_LSTCHNO4;
      arr_xmlst_chnum[4] = bf_sts_Sat.STUP_XM_STS_LSTCHNO5;
      arr_xmlst_chnum[5] = bf_sts_Sat.STUP_XM_STS_LSTCHNO6;
      arr_xmlst_mc[0] = _root.Xm_All_Mc.btn_lst0_mc;
      arr_xmlst_mc[1] = _root.Xm_All_Mc.btn_lst1_mc;
      arr_xmlst_mc[2] = _root.Xm_All_Mc.btn_lst2_mc;
      arr_xmlst_mc[3] = _root.Xm_All_Mc.btn_lst3_mc;
      arr_xmlst_mc[4] = _root.Xm_All_Mc.btn_lst4_mc;
      arr_xmlst_mc[5] = _root.Xm_All_Mc.btn_lst5_mc;
      _loc3_ = 0;
      while(_loc3_ < 6)
      {
         if(arr_xmlst_chnum[_loc3_] == "No")
         {
            arr_xmlst_mc[_loc3_].Num_Text.text = "";
         }
         else
         {
            arr_xmlst_mc[_loc3_].Num_Text.text = bf_sts_Sat.STUP_XM_STR_CH + arr_xmlst_chnum[_loc3_];
         }
         _loc3_ = _loc3_ + 1;
      }
      if((_loc0_ = Number(bf_sts_com.STUP_COM_DSPLNG)) !== M_SET_LNG_FRN_NA)
      {
         _loc7_ = 47;
         _loc5_ = 55;
         _loc6_ = 173;
      }
      else
      {
         _loc7_ = 61;
         _loc5_ = 68;
         _loc6_ = 160;
      }
      _loc4_ = 0;
      while(_loc4_ < 6)
      {
         arr_xmlst_mc[_loc4_].Num_Text._width = _loc7_;
         arr_xmlst_mc[_loc4_].Word_Text._x = _loc5_;
         arr_xmlst_mc[_loc4_].Word_Text._width = _loc6_;
         _loc4_ = _loc4_ + 1;
      }
      _root.Xm_All_Mc.btn_lst0_mc.Word_Text.text = bf_sts_Sat.STUP_XM_STS_LSTTIL1;
      _root.Xm_All_Mc.btn_lst1_mc.Word_Text.text = bf_sts_Sat.STUP_XM_STS_LSTTIL2;
      _root.Xm_All_Mc.btn_lst2_mc.Word_Text.text = bf_sts_Sat.STUP_XM_STS_LSTTIL3;
      _root.Xm_All_Mc.btn_lst3_mc.Word_Text.text = bf_sts_Sat.STUP_XM_STS_LSTTIL4;
      _root.Xm_All_Mc.btn_lst4_mc.Word_Text.text = bf_sts_Sat.STUP_XM_STS_LSTTIL5;
      _root.Xm_All_Mc.btn_lst5_mc.Word_Text.text = bf_sts_Sat.STUP_XM_STS_LSTTIL6;
   }
   fc_com_SatUpdStsStr();
   if(_root.ons == ON)
   {
      fc_com_OnsSetStsXm();
   }
}
function fc_com_SatUpdStsStr()
{
   if(Number(bf_sts_com.STUP_COM_DSPLNG) == M_SET_LNG_POL)
   {
      _root.Xm_All_Mc.btn_sel_mc.mullan_mc.gotoAndStop(2);
      _root.Xm_All_Mc.btn_sel_mc.btn_text.text = "";
   }
   else
   {
      _root.Xm_All_Mc.btn_sel_mc.mullan_mc.gotoAndStop(1);
      _root.Xm_All_Mc.btn_sel_mc.btn_text.text = bf_sts_Sat.STUP_XM_STR_SEARCH;
   }
   _root.Xm_All_Mc.btn_prefence_mc.btn_text.text = bf_sts_Sat.STUP_XM_STR_SET;
   _root.Xm_All_Mc.btn_preset_mc.btn_text.text = bf_sts_Sat.STUP_XM_STR_PRESENT;
   _root.Xm_All_Mc.btn_channel_mc.btn_text.text = bf_sts_Sat.STUP_XM_STR_CHANNEL;
   _root.Xm_All_Mc.btn_direct_mc.btn_text.text = bf_sts_Sat.STUP_XM_STR_DIRECT;
   _root.Xm_All_Mc.btn_category_mc.btn_text.text = bf_sts_Sat.STUP_XM_STR_CATEGORY;
   _root.Xm_All_Mc.btn_done_mc.btn_text.text = bf_sts_Sat.STUP_XM_STR_DONE;
   _root.Av_Mult_Mc.preset_text.text = bf_sts_Sat.STUP_XM_STR_PCH;
   _root.Xm_All_Mc.radio_text.text = bf_sts_Sat.STUP_XM_STR_RADIO;
}
function fc_com_SatBtnColUpd()
{
   _root.sat_btn_src1 = fc_com_SkinClrScrBtnUpd(_root.sat_btn_src1,_root.Xm_All_Mc.SkinChg_tab1_mc,Number(bf_sts_Sat.STUP_XM_BTN_ABMSCR));
   _root.sat_btn_src2 = fc_com_SkinClrScrBtnUpd(_root.sat_btn_src2,_root.Xm_All_Mc.SkinChg_tab2_mc,Number(bf_sts_Sat.STUP_XM_BTN_TTLSCR));
   _root.sat_btn_src3 = fc_com_SkinClrScrBtnUpd(_root.sat_btn_src3,_root.Xm_All_Mc.SkinChg_tab3_mc,Number(bf_sts_Sat.STUP_XM_BTN_ARTSCR));
   _root.sat_btn_src4 = fc_com_SkinClrScrBtnUpd(_root.sat_btn_src4,_root.Xm_All_Mc.SkinChg_tab4_mc,Number(bf_sts_Sat.STUP_XM_BTN_CONSCR));
   _root.sat_btn_chdn = fc_com_SkinClrBtnUpd(_root.sat_btn_chdn,_root.Av_Mult_Mc.SkinChg_Xm_tuneDn_mc,Number(bf_sts_Sat.STUP_XM_BTN_CHDN));
   _root.sat_btn_chup = fc_com_SkinClrBtnUpd(_root.sat_btn_chup,_root.Av_Mult_Mc.SkinChg_Xm_tuneUp_mc,Number(bf_sts_Sat.STUP_XM_BTN_CHUP));
   _root.sat_btn_rddn = fc_com_SkinClrBtnUpd(_root.sat_btn_rddn,_root.Av_Mult_Mc.SkinChg_Xm_RwdDn_mc,Number(bf_sts_Sat.STUP_XM_BTN_PCHDN));
   _root.sat_btn_rdup = fc_com_SkinClrBtnUpd(_root.sat_btn_rdup,_root.Av_Mult_Mc.SkinChg_Xm_FwdUp_mc,Number(bf_sts_Sat.STUP_XM_BTN_PCHUP));
}
var text14BLFnt = new TextFormat();
text14BLFnt.bold = true;
text14BLFnt.font = "Tahoma";
text14BLFnt.size = 14;
text14BLFnt.align = "left";
text14BLFnt.color = 16777215;
var text16BRFnt = new TextFormat();
text16BRFnt.bold = true;
text16BRFnt.font = "Tahoma";
text16BRFnt.size = 16;
text16BRFnt.align = "right";
text16BRFnt.color = 16777215;
var text16BLFnt = new TextFormat();
text16BLFnt.bold = true;
text16BLFnt.font = "Tahoma";
text16BLFnt.size = 16;
text16BLFnt.align = "left";
text16BLFnt.color = 16777215;
if(this.nCurrentDispMode == this.N_MODE_NV)
{
   this.Av_Mult_Mc._x = this.N_MULTX_NV;
   this.Xm_All_Mc._x = this.N_FULLX_NV;
}
else if(this.nCurrentDispMode == this.N_MODE_MULT)
{
   this.Av_Mult_Mc._x = this.N_MULTX_MULT;
   this.Xm_All_Mc._x = this.N_FULLX_MULT;
   _root.Av_Mult_Mc.Pat_AvDisp_132x50_Mc._x = 58;
   _root.Av_Mult_Mc.Pat_AvDisp2_132x50_Mc._x = -1000;
}
else
{
   this.Av_Mult_Mc._x = this.N_MULTX_AV;
   this.Xm_All_Mc._x = this.N_FULLX_AV;
   _root.Av_Mult_Mc.Pat_AvDisp_132x50_Mc._x = -1000;
   _root.Av_Mult_Mc.Pat_AvDisp2_132x50_Mc._x = 58;
}
_root.Av_Mult_Mc.time_mc._y = N_TIME_POS_Y;
var arr_xmlst_chnum = new Array(6);
var arr_xmlst_mc = new Array(6);
