function fc_btn_XmTuneDownPressHdlr()
{
   MFExt.command(_root.BID_XM_CHNDN,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Av_Mult_Mc.btn_Xm_tuneDn_mc.tdn == ON)
   {
      return undefined;
   }
   _root.tsw_inp = _root.Av_Mult_Mc.btn_Xm_tuneDn_mc;
   _root.Av_Mult_Mc.btn_Xm_tuneDn_mc.gotoAndStop(2);
   _root.startBtnInterval(this,"fc_btn_XmTuneDownReleaseHdlr",null);
}
function fc_btn_XmTuneDownReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Av_Mult_Mc.btn_Xm_tuneDn_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_SatUpdBtn();
   fc_com_SatUpdSts();
}
function fc_btn_XmTuneUpPressHdlr()
{
   MFExt.command(_root.BID_XM_CHNUP,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Av_Mult_Mc.btn_Xm_tuneUp_mc.tdn == ON)
   {
      return undefined;
   }
   _root.tsw_inp = _root.Av_Mult_Mc.btn_Xm_tuneUp_mc;
   _root.Av_Mult_Mc.btn_Xm_tuneUp_mc.gotoAndStop(2);
   _root.startBtnInterval(this,"fc_btn_XmTuneUpReleaseHdlr",null);
}
function fc_btn_XmTuneUpReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Av_Mult_Mc.btn_Xm_tuneUp_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_SatUpdBtn();
   fc_com_SatUpdSts();
}
function fc_btn_XmRwdDownPressHdlr()
{
   MFExt.command(_root.BID_XM_PCHDN,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Av_Mult_Mc.btn_Xm_RwdDn_mc.tdn == ON)
   {
      return undefined;
   }
   _root.tsw_inp = _root.Av_Mult_Mc.btn_Xm_RwdDn_mc;
   _root.Av_Mult_Mc.fc_mcp_XmRwdDownChgCol(2);
   _root.startBtnInterval(this,"fc_btn_XmRwdDownReleaseHdlr",null);
}
function fc_btn_XmRwdDownReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Av_Mult_Mc.btn_Xm_RwdDn_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_SatUpdBtn();
   fc_com_SatUpdSts();
}
function fc_btn_XmFwdUpPressHdlr()
{
   MFExt.command(_root.BID_XM_PCHUP,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Av_Mult_Mc.btn_Xm_FwdUp_mc.tdn == ON)
   {
      return undefined;
   }
   _root.tsw_inp = _root.Av_Mult_Mc.btn_Xm_FwdUp_mc;
   _root.Av_Mult_Mc.fc_mcp_XmFwdUpChgCol(2);
   _root.startBtnInterval(this,"fc_btn_XmFwdUpReleaseHdlr",null);
}
function fc_btn_XmFwdUpReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Av_Mult_Mc.btn_Xm_FwdUp_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_SatUpdBtn();
   fc_com_SatUpdSts();
}
function fc_btn_SelectPressHdlr()
{
   MFExt.command(_root.BID_XM_SELECT,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Xm_All_Mc.btn_sel_mc.tdn == ON)
   {
      return undefined;
   }
   _root.tsw_inp = _root.Xm_All_Mc.btn_sel_mc;
   _root.Xm_All_Mc.fc_mcp_SelectChgCol(2);
   _root.Xm_All_Mc.btn_sel_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   if(Number(bf_sts_com.STUP_COM_DSPLNG) == M_SET_LNG_POL)
   {
      _root.Xm_All_Mc.btn_sel_mc.mullan_mc.gotoAndStop(2);
   }
   else
   {
      _root.Xm_All_Mc.btn_sel_mc.mullan_mc.gotoAndStop(1);
   }
   _root.startBtnInterval(this,"fc_btn_SelectReleaseHdlr",null);
}
function fc_btn_SelectReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Xm_All_Mc.btn_sel_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Xm_All_Mc.fc_mcp_SelectChgCol(1);
   _root.Xm_All_Mc.btn_sel_mc.btn_text.textColor = N_TXTCOLOR_WHITE;
}
function fc_btn_BandPressHdlr()
{
   MFExt.command(_root.BID_XM_BAND,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Xm_All_Mc.btn_band_mc.tdn == ON)
   {
      return undefined;
   }
   _root.tsw_inp = _root.Xm_All_Mc.btn_band_mc;
   _root.Xm_All_Mc.fc_mcp_BandChgCol(2);
   _root.Xm_All_Mc.btn_band_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_BandReleaseHdlr",null);
}
function fc_btn_BandReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Xm_All_Mc.btn_band_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Xm_All_Mc.fc_mcp_BandChgCol(1);
   _root.Xm_All_Mc.btn_band_mc.btn_text.textColor = N_TXTCOLOR_WHITE;
}
function fc_btn_PreferencePressHdlr()
{
   MFExt.command(_root.BID_XM_PREFEREN,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Xm_All_Mc.btn_prefence_mc.tdn == ON)
   {
      return undefined;
   }
   _root.tsw_inp = _root.Xm_All_Mc.btn_prefence_mc;
   _root.Xm_All_Mc.fc_mcp_PrefenceChgCol(2);
   _root.Xm_All_Mc.btn_prefence_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_PreferenceReleaseHdlr",null);
}
function fc_btn_PreferenceReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Xm_All_Mc.btn_prefence_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Xm_All_Mc.fc_mcp_PrefenceChgCol(1);
   _root.Xm_All_Mc.btn_prefence_mc.btn_text.textColor = N_TXTCOLOR_WHITE;
}
function fc_btn_BackPressHdlr()
{
   MFExt.command(_root.BID_XM_BACK,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Xm_All_Mc.btn_bck_mc.tdn == ON)
   {
      return undefined;
   }
   _root.tsw_inp = _root.Xm_All_Mc.btn_bck_mc;
   _root.Xm_All_Mc.btn_bck_mc.gotoAndStop(2);
   _root.startBtnInterval(this,"fc_btn_BackReleaseHdlr",null);
}
function fc_btn_BackReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Xm_All_Mc.btn_bck_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Xm_All_Mc.btn_bck_mc.gotoAndStop(1);
}
function fc_btn_PresetPressHdlr()
{
   MFExt.command(_root.BID_XM_PRESET,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Xm_All_Mc.btn_preset_mc.tdn == ON)
   {
      return undefined;
   }
   _root.tsw_inp = _root.Xm_All_Mc.btn_preset_mc;
   _root.Xm_All_Mc.btn_preset_mc.gotoAndStop(_global.nBtnPress);
   _root.Xm_All_Mc.btn_preset_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_PresetReleaseHdlr",null);
}
function fc_btn_PresetReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Xm_All_Mc.btn_preset_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_SatUpdBtn();
   fc_com_SatUpdSts();
}
function fc_btn_ChannelPressHdlr()
{
   MFExt.command(_root.BID_XM_CHANNEL,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Xm_All_Mc.btn_channel_mc.tdn == ON)
   {
      return undefined;
   }
   _root.tsw_inp = _root.Xm_All_Mc.btn_channel_mc;
   _root.Xm_All_Mc.btn_channel_mc.gotoAndStop(_global.nBtnPress);
   _root.Xm_All_Mc.btn_channel_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_ChannelReleaseHdlr",null);
}
function fc_btn_ChannelReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Xm_All_Mc.btn_channel_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_SatUpdBtn();
   fc_com_SatUpdSts();
}
function fc_btn_DirectPressHdlr()
{
   MFExt.command(_root.BID_XM_DIRECT,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Xm_All_Mc.btn_direct_mc.tdn == ON)
   {
      return undefined;
   }
   _root.tsw_inp = _root.Xm_All_Mc.btn_direct_mc;
   _root.Xm_All_Mc.btn_direct_mc.gotoAndStop(_global.nBtnPress);
   _root.Xm_All_Mc.btn_direct_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_DirectReleaseHdlr",null);
}
function fc_btn_DirectReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Xm_All_Mc.btn_direct_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_SatUpdBtn();
   fc_com_SatUpdSts();
}
function fc_btn_CategoryPressHdlr()
{
   MFExt.command(_root.BID_XM_CATE,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Xm_All_Mc.btn_category_mc.tdn == ON)
   {
      return undefined;
   }
   _root.tsw_inp = _root.Xm_All_Mc.btn_category_mc;
   _root.Xm_All_Mc.btn_category_mc.gotoAndStop(_global.nBtnPress);
   _root.Xm_All_Mc.btn_category_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_CategoryReleaseHdlr",null);
}
function fc_btn_CategoryReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Xm_All_Mc.btn_category_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_SatUpdBtn();
   fc_com_SatUpdSts();
}
function fc_btn_Lst0PressHdlr()
{
   MFExt.command(_root.BID_XM_PCH1,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Xm_All_Mc.btn_lst0_mc.tdn == ON)
   {
      return undefined;
   }
   _root.tsw_inp = _root.Xm_All_Mc.btn_lst0_mc;
   _root.Xm_All_Mc.btn_lst0_mc.gotoAndStop(_global.nBtnPress);
   _root.Xm_All_Mc.btn_lst0_mc.Num_Text.textColor = N_TXTCOLOR_BLACK;
   _root.Xm_All_Mc.btn_lst0_mc.Word_Text.textColor = N_TXTCOLOR_BLACK;
   _root.Xm_All_Mc.btn_lst0_mc.num_txt.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_Lst0ReleaseHdlr",null);
}
function fc_btn_Lst0ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Xm_All_Mc.btn_lst0_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_SatUpdBtn();
   fc_com_SatUpdSts();
}
function fc_btn_Lst1PressHdlr()
{
   MFExt.command(_root.BID_XM_PCH2,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Xm_All_Mc.btn_lst1_mc.tdn == ON)
   {
      return undefined;
   }
   _root.tsw_inp = _root.Xm_All_Mc.btn_lst1_mc;
   _root.Xm_All_Mc.btn_lst1_mc.gotoAndStop(_global.nBtnPress);
   _root.Xm_All_Mc.btn_lst1_mc.Num_Text.textColor = N_TXTCOLOR_BLACK;
   _root.Xm_All_Mc.btn_lst1_mc.Word_Text.textColor = N_TXTCOLOR_BLACK;
   _root.Xm_All_Mc.btn_lst1_mc.num_txt.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_Lst1ReleaseHdlr",null);
}
function fc_btn_Lst1ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Xm_All_Mc.btn_lst1_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_SatUpdBtn();
   fc_com_SatUpdSts();
}
function fc_btn_Lst2PressHdlr()
{
   MFExt.command(_root.BID_XM_PCH3,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Xm_All_Mc.btn_lst2_mc.tdn == ON)
   {
      return undefined;
   }
   _root.tsw_inp = _root.Xm_All_Mc.btn_lst2_mc;
   _root.Xm_All_Mc.btn_lst2_mc.gotoAndStop(_global.nBtnPress);
   _root.Xm_All_Mc.btn_lst2_mc.Num_Text.textColor = N_TXTCOLOR_BLACK;
   _root.Xm_All_Mc.btn_lst2_mc.Word_Text.textColor = N_TXTCOLOR_BLACK;
   _root.Xm_All_Mc.btn_lst2_mc.num_txt.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_Lst2ReleaseHdlr",null);
}
function fc_btn_Lst2ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Xm_All_Mc.btn_lst2_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_SatUpdBtn();
   fc_com_SatUpdSts();
}
function fc_btn_Lst3PressHdlr()
{
   MFExt.command(_root.BID_XM_PCH4,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Xm_All_Mc.btn_lst3_mc.tdn == ON)
   {
      return undefined;
   }
   _root.tsw_inp = _root.Xm_All_Mc.btn_lst3_mc;
   _root.Xm_All_Mc.btn_lst3_mc.gotoAndStop(_global.nBtnPress);
   _root.Xm_All_Mc.btn_lst3_mc.Num_Text.textColor = N_TXTCOLOR_BLACK;
   _root.Xm_All_Mc.btn_lst3_mc.Word_Text.textColor = N_TXTCOLOR_BLACK;
   _root.Xm_All_Mc.btn_lst3_mc.num_txt.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_Lst3ReleaseHdlr",null);
}
function fc_btn_Lst3ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Xm_All_Mc.btn_lst3_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_SatUpdBtn();
   fc_com_SatUpdSts();
}
function fc_btn_Lst4PressHdlr()
{
   MFExt.command(_root.BID_XM_PCH5,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Xm_All_Mc.btn_lst4_mc.tdn == ON)
   {
      return undefined;
   }
   _root.tsw_inp = _root.Xm_All_Mc.btn_lst4_mc;
   _root.Xm_All_Mc.btn_lst4_mc.gotoAndStop(_global.nBtnPress);
   _root.Xm_All_Mc.btn_lst4_mc.Num_Text.textColor = N_TXTCOLOR_BLACK;
   _root.Xm_All_Mc.btn_lst4_mc.Word_Text.textColor = N_TXTCOLOR_BLACK;
   _root.Xm_All_Mc.btn_lst4_mc.num_txt.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_Lst4ReleaseHdlr",null);
}
function fc_btn_Lst4ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Xm_All_Mc.btn_lst4_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_SatUpdBtn();
   fc_com_SatUpdSts();
}
function fc_btn_Lst5PressHdlr()
{
   MFExt.command(_root.BID_XM_PCH6,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Xm_All_Mc.btn_lst5_mc.tdn == ON)
   {
      return undefined;
   }
   _root.tsw_inp = _root.Xm_All_Mc.btn_lst5_mc;
   _root.Xm_All_Mc.btn_lst5_mc.gotoAndStop(_global.nBtnPress);
   _root.Xm_All_Mc.btn_lst5_mc.Num_Text.textColor = N_TXTCOLOR_BLACK;
   _root.Xm_All_Mc.btn_lst5_mc.Word_Text.textColor = N_TXTCOLOR_BLACK;
   _root.Xm_All_Mc.btn_lst5_mc.num_txt.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_Lst5ReleaseHdlr",null);
}
function fc_btn_Lst5ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Xm_All_Mc.btn_lst5_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_SatUpdBtn();
   fc_com_SatUpdSts();
}
function fc_btn_PchLst0PressHdlr()
{
   MFExt.command(_root.BID_XM_PCH1,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Xm_All_Mc.btn_pchlst0_mc.tdn == ON)
   {
      return undefined;
   }
   _root.tsw_inp = _root.Xm_All_Mc.btn_pchlst0_mc;
   _root.Xm_All_Mc.btn_pchlst0_mc.gotoAndStop(_global.nBtnPress);
   _root.Xm_All_Mc.btn_pchlst0_mc.Num_Text.textColor = N_TXTCOLOR_BLACK;
   _root.Xm_All_Mc.btn_pchlst0_mc.Word_Text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_PchLst0ReleaseHdlr",null);
}
function fc_btn_PchLst0ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Xm_All_Mc.btn_pchlst0_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_SatUpdBtn();
   fc_com_SatUpdSts();
}
function fc_btn_PchLst1PressHdlr()
{
   MFExt.command(_root.BID_XM_PCH2,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Xm_All_Mc.btn_pchlst1_mc.tdn == ON)
   {
      return undefined;
   }
   _root.tsw_inp = _root.Xm_All_Mc.btn_pchlst1_mc;
   _root.Xm_All_Mc.btn_pchlst1_mc.gotoAndStop(_global.nBtnPress);
   _root.Xm_All_Mc.btn_pchlst1_mc.Num_Text.textColor = N_TXTCOLOR_BLACK;
   _root.Xm_All_Mc.btn_pchlst1_mc.Word_Text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_PchLst1ReleaseHdlr",null);
}
function fc_btn_PchLst1ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Xm_All_Mc.btn_pchlst1_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_SatUpdBtn();
   fc_com_SatUpdSts();
}
function fc_btn_PchLst2PressHdlr()
{
   MFExt.command(_root.BID_XM_PCH3,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Xm_All_Mc.btn_pchlst2_mc.tdn == ON)
   {
      return undefined;
   }
   _root.tsw_inp = _root.Xm_All_Mc.btn_pchlst2_mc;
   _root.Xm_All_Mc.btn_pchlst2_mc.gotoAndStop(_global.nBtnPress);
   _root.Xm_All_Mc.btn_pchlst2_mc.Num_Text.textColor = N_TXTCOLOR_BLACK;
   _root.Xm_All_Mc.btn_pchlst2_mc.Word_Text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_PchLst2ReleaseHdlr",null);
}
function fc_btn_PchLst2ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Xm_All_Mc.btn_pchlst2_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_SatUpdBtn();
   fc_com_SatUpdSts();
}
function fc_btn_PchLst3PressHdlr()
{
   MFExt.command(_root.BID_XM_PCH4,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Xm_All_Mc.btn_pchlst3_mc.tdn == ON)
   {
      return undefined;
   }
   _root.tsw_inp = _root.Xm_All_Mc.btn_pchlst3_mc;
   _root.Xm_All_Mc.btn_pchlst3_mc.gotoAndStop(_global.nBtnPress);
   _root.Xm_All_Mc.btn_pchlst3_mc.Num_Text.textColor = N_TXTCOLOR_BLACK;
   _root.Xm_All_Mc.btn_pchlst3_mc.Word_Text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_PchLst3ReleaseHdlr",null);
}
function fc_btn_PchLst3ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Xm_All_Mc.btn_pchlst3_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_SatUpdBtn();
   fc_com_SatUpdSts();
}
function fc_btn_PchLst4PressHdlr()
{
   MFExt.command(_root.BID_XM_PCH5,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Xm_All_Mc.btn_pchlst4_mc.tdn == ON)
   {
      return undefined;
   }
   _root.tsw_inp = _root.Xm_All_Mc.btn_pchlst4_mc;
   _root.Xm_All_Mc.btn_pchlst4_mc.gotoAndStop(_global.nBtnPress);
   _root.Xm_All_Mc.btn_pchlst4_mc.Num_Text.textColor = N_TXTCOLOR_BLACK;
   _root.Xm_All_Mc.btn_pchlst4_mc.Word_Text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_PchLst4ReleaseHdlr",null);
}
function fc_btn_PchLst4ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Xm_All_Mc.btn_pchlst4_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_SatUpdBtn();
   fc_com_SatUpdSts();
}
function fc_btn_PchLst5PressHdlr()
{
   MFExt.command(_root.BID_XM_PCH6,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Xm_All_Mc.btn_pchlst5_mc.tdn == ON)
   {
      return undefined;
   }
   _root.tsw_inp = _root.Xm_All_Mc.btn_pchlst5_mc;
   _root.Xm_All_Mc.btn_pchlst5_mc.gotoAndStop(_global.nBtnPress);
   _root.Xm_All_Mc.btn_pchlst5_mc.Num_Text.textColor = N_TXTCOLOR_BLACK;
   _root.Xm_All_Mc.btn_pchlst5_mc.Word_Text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_PchLst5ReleaseHdlr",null);
}
function fc_btn_PchLst5ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Xm_All_Mc.btn_pchlst5_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_SatUpdBtn();
   fc_com_SatUpdSts();
}
function fc_btn_CatLst0PressHdlr()
{
   MFExt.command(_root.BID_XM_PCH1,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Xm_All_Mc.btn_catlst0_mc.tdn == ON)
   {
      return undefined;
   }
   _root.tsw_inp = _root.Xm_All_Mc.btn_catlst0_mc;
   _root.Xm_All_Mc.btn_catlst0_mc.gotoAndStop(_global.nBtnPress);
   _root.Xm_All_Mc.btn_catlst0_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_CatLst0ReleaseHdlr",null);
}
function fc_btn_CatLst0ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Xm_All_Mc.btn_catlst0_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_SatUpdBtn();
   fc_com_SatUpdSts();
}
function fc_btn_CatLst1PressHdlr()
{
   MFExt.command(_root.BID_XM_PCH2,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Xm_All_Mc.btn_catlst1_mc.tdn == ON)
   {
      return undefined;
   }
   _root.tsw_inp = _root.Xm_All_Mc.btn_catlst1_mc;
   _root.Xm_All_Mc.btn_catlst1_mc.gotoAndStop(_global.nBtnPress);
   _root.Xm_All_Mc.btn_catlst1_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_CatLst1ReleaseHdlr",null);
}
function fc_btn_CatLst1ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Xm_All_Mc.btn_catlst1_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_SatUpdBtn();
   fc_com_SatUpdSts();
}
function fc_btn_CatLst2PressHdlr()
{
   MFExt.command(_root.BID_XM_PCH3,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Xm_All_Mc.btn_catlst2_mc.tdn == ON)
   {
      return undefined;
   }
   _root.tsw_inp = _root.Xm_All_Mc.btn_catlst2_mc;
   _root.Xm_All_Mc.btn_catlst2_mc.gotoAndStop(_global.nBtnPress);
   _root.Xm_All_Mc.btn_catlst2_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_CatLst2ReleaseHdlr",null);
}
function fc_btn_CatLst2ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Xm_All_Mc.btn_catlst2_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_SatUpdBtn();
   fc_com_SatUpdSts();
}
function fc_btn_CatLst3PressHdlr()
{
   MFExt.command(_root.BID_XM_PCH4,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Xm_All_Mc.btn_catlst3_mc.tdn == ON)
   {
      return undefined;
   }
   _root.tsw_inp = _root.Xm_All_Mc.btn_catlst3_mc;
   _root.Xm_All_Mc.btn_catlst3_mc.gotoAndStop(_global.nBtnPress);
   _root.Xm_All_Mc.btn_catlst3_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_CatLst3ReleaseHdlr",null);
}
function fc_btn_CatLst3ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Xm_All_Mc.btn_catlst3_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_SatUpdBtn();
   fc_com_SatUpdSts();
}
function fc_btn_CatLst4PressHdlr()
{
   MFExt.command(_root.BID_XM_PCH5,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Xm_All_Mc.btn_catlst4_mc.tdn == ON)
   {
      return undefined;
   }
   _root.tsw_inp = _root.Xm_All_Mc.btn_catlst4_mc;
   _root.Xm_All_Mc.btn_catlst4_mc.gotoAndStop(_global.nBtnPress);
   _root.Xm_All_Mc.btn_catlst4_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_CatLst4ReleaseHdlr",null);
}
function fc_btn_CatLst4ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Xm_All_Mc.btn_catlst4_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_SatUpdBtn();
   fc_com_SatUpdSts();
}
function fc_btn_CatLst5PressHdlr()
{
   MFExt.command(_root.BID_XM_PCH6,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Xm_All_Mc.btn_catlst5_mc.tdn == ON)
   {
      return undefined;
   }
   _root.tsw_inp = _root.Xm_All_Mc.btn_catlst5_mc;
   _root.Xm_All_Mc.btn_catlst5_mc.gotoAndStop(_global.nBtnPress);
   _root.Xm_All_Mc.btn_catlst5_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_CatLst5ReleaseHdlr",null);
}
function fc_btn_CatLst5ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Xm_All_Mc.btn_catlst5_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_SatUpdBtn();
   fc_com_SatUpdSts();
}
function fc_btn_LstUpPressHdlr()
{
   MFExt.command(_root.BID_XM_LSTUP,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Xm_All_Mc.btn_listup_mc.tdn == ON)
   {
      return undefined;
   }
   _root.tsw_inp = _root.Xm_All_Mc.btn_listup_mc;
   _root.Xm_All_Mc.btn_listup_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_LstUpReleaseHdlr",null);
}
function fc_btn_LstUpReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Xm_All_Mc.btn_listup_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_SatUpdBtn();
   fc_com_SatUpdSts();
}
function fc_btn_LstDnPressHdlr()
{
   MFExt.command(_root.BID_XM_LSTDN,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Xm_All_Mc.btn_listdwn_mc.tdn == ON)
   {
      return undefined;
   }
   _root.tsw_inp = _root.Xm_All_Mc.btn_listdwn_mc;
   _root.Xm_All_Mc.btn_listdwn_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_LstDnReleaseHdlr",null);
}
function fc_btn_LstDnReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Xm_All_Mc.btn_listdwn_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_SatUpdBtn();
   fc_com_SatUpdSts();
}
function fc_btn_Num1PressHdlr()
{
   MFExt.command(_root.BID_XM_KEY1,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Xm_All_Mc.btn_1_mc.tdn == ON)
   {
      return undefined;
   }
   _root.tsw_inp = _root.Xm_All_Mc.btn_1_mc;
   _root.Xm_All_Mc.fc_mcp_Num1ChgCol(2);
   _root.Xm_All_Mc.btn_1_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_Num1ReleaseHdlr",null);
}
function fc_btn_Num1ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Xm_All_Mc.btn_1_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_SatUpdBtn();
   fc_com_SatUpdSts();
}
function fc_btn_Num2PressHdlr()
{
   MFExt.command(_root.BID_XM_KEY2,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Xm_All_Mc.btn_2_mc.tdn == ON)
   {
      return undefined;
   }
   _root.tsw_inp = _root.Xm_All_Mc.btn_2_mc;
   _root.Xm_All_Mc.fc_mcp_Num2ChgCol(2);
   _root.Xm_All_Mc.btn_2_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_Num2ReleaseHdlr",null);
}
function fc_btn_Num2ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Xm_All_Mc.btn_2_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_SatUpdBtn();
   fc_com_SatUpdSts();
}
function fc_btn_Num3PressHdlr()
{
   MFExt.command(_root.BID_XM_KEY3,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Xm_All_Mc.btn_3_mc.tdn == ON)
   {
      return undefined;
   }
   _root.tsw_inp = _root.Xm_All_Mc.btn_3_mc;
   _root.Xm_All_Mc.fc_mcp_Num3ChgCol(2);
   _root.Xm_All_Mc.btn_3_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_Num3ReleaseHdlr",null);
}
function fc_btn_Num3ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Xm_All_Mc.btn_3_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_SatUpdBtn();
   fc_com_SatUpdSts();
}
function fc_btn_Num4PressHdlr()
{
   MFExt.command(_root.BID_XM_KEY4,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Xm_All_Mc.btn_4_mc.tdn == ON)
   {
      return undefined;
   }
   _root.tsw_inp = _root.Xm_All_Mc.btn_4_mc;
   _root.Xm_All_Mc.fc_mcp_Num4ChgCol(2);
   _root.Xm_All_Mc.btn_4_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_Num4ReleaseHdlr",null);
}
function fc_btn_Num4ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Xm_All_Mc.btn_4_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_SatUpdBtn();
   fc_com_SatUpdSts();
}
function fc_btn_Num5PressHdlr()
{
   MFExt.command(_root.BID_XM_KEY5,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Xm_All_Mc.btn_5_mc.tdn == ON)
   {
      return undefined;
   }
   _root.tsw_inp = _root.Xm_All_Mc.btn_5_mc;
   _root.Xm_All_Mc.fc_mcp_Num5ChgCol(2);
   _root.Xm_All_Mc.btn_5_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_Num5ReleaseHdlr",null);
}
function fc_btn_Num5ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Xm_All_Mc.btn_5_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_SatUpdBtn();
   fc_com_SatUpdSts();
}
function fc_btn_Num6PressHdlr()
{
   MFExt.command(_root.BID_XM_KEY6,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Xm_All_Mc.btn_6_mc.tdn == ON)
   {
      return undefined;
   }
   _root.tsw_inp = _root.Xm_All_Mc.btn_6_mc;
   _root.Xm_All_Mc.fc_mcp_Num6ChgCol(2);
   _root.Xm_All_Mc.btn_6_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_Num6ReleaseHdlr",null);
}
function fc_btn_Num6ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Xm_All_Mc.btn_6_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_SatUpdBtn();
   fc_com_SatUpdSts();
}
function fc_btn_Num7PressHdlr()
{
   MFExt.command(_root.BID_XM_KEY7,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Xm_All_Mc.btn_7_mc.tdn == ON)
   {
      return undefined;
   }
   _root.tsw_inp = _root.Xm_All_Mc.btn_7_mc;
   _root.Xm_All_Mc.fc_mcp_Num7ChgCol(2);
   _root.Xm_All_Mc.btn_7_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_Num7ReleaseHdlr",null);
}
function fc_btn_Num7ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Xm_All_Mc.btn_7_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_SatUpdBtn();
   fc_com_SatUpdSts();
}
function fc_btn_Num8PressHdlr()
{
   MFExt.command(_root.BID_XM_KEY8,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Xm_All_Mc.btn_8_mc.tdn == ON)
   {
      return undefined;
   }
   _root.tsw_inp = _root.Xm_All_Mc.btn_8_mc;
   _root.Xm_All_Mc.fc_mcp_Num8ChgCol(2);
   _root.Xm_All_Mc.btn_8_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_Num8ReleaseHdlr",null);
}
function fc_btn_Num8ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Xm_All_Mc.btn_8_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_SatUpdBtn();
   fc_com_SatUpdSts();
}
function fc_btn_Num9PressHdlr()
{
   MFExt.command(_root.BID_XM_KEY9,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Xm_All_Mc.btn_9_mc.tdn == ON)
   {
      return undefined;
   }
   _root.tsw_inp = _root.Xm_All_Mc.btn_9_mc;
   _root.Xm_All_Mc.fc_mcp_Num9ChgCol(2);
   _root.Xm_All_Mc.btn_9_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_Num9ReleaseHdlr",null);
}
function fc_btn_Num9ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Xm_All_Mc.btn_9_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_SatUpdBtn();
   fc_com_SatUpdSts();
}
function fc_btn_Num0PressHdlr()
{
   MFExt.command(_root.BID_XM_KEY0,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Xm_All_Mc.btn_0_mc.tdn == ON)
   {
      return undefined;
   }
   _root.tsw_inp = _root.Xm_All_Mc.btn_0_mc;
   _root.Xm_All_Mc.fc_mcp_Num0ChgCol(2);
   _root.Xm_All_Mc.btn_0_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_Num0ReleaseHdlr",null);
}
function fc_btn_Num0ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Xm_All_Mc.btn_0_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_SatUpdBtn();
   fc_com_SatUpdSts();
}
function fc_btn_BSPressHdlr()
{
   MFExt.command(_root.BID_XM_BS,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Xm_All_Mc.btn_return_mc.tdn == ON)
   {
      return undefined;
   }
   _root.tsw_inp = _root.Xm_All_Mc.btn_return_mc;
   _root.Xm_All_Mc.fc_mcp_BSChgCol(2);
   _root.startBtnInterval(this,"fc_btn_BSReleaseHdlr",null);
}
function fc_btn_BSReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Xm_All_Mc.btn_return_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_SatUpdBtn();
   fc_com_SatUpdSts();
}
function fc_btn_DonePressHdlr()
{
   MFExt.command(_root.BID_XM_DONE,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Xm_All_Mc.btn_done_mc.tdn == ON)
   {
      return undefined;
   }
   _root.tsw_inp = _root.Xm_All_Mc.btn_done_mc;
   _root.Xm_All_Mc.fc_mcp_DoneChgCol(2);
   _root.Xm_All_Mc.btn_done_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_DoneReleaseHdlr",null);
}
function fc_btn_DoneReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Xm_All_Mc.btn_done_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_SatUpdBtn();
   fc_com_SatUpdSts();
}
function fc_btn_SearchPressHdlr()
{
   MFExt.command(_root.BID_XM_SELECT,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Xm_All_Mc.btn_search_mc.tdn == ON)
   {
      return undefined;
   }
   _root.tsw_inp = _root.Xm_All_Mc.btn_search_mc;
   _root.Xm_All_Mc.fc_mcp_SearchChgCol(2);
   _root.startBtnInterval(this,"fc_btn_SearchReleaseHdlr",null);
}
function fc_btn_SearchReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Xm_All_Mc.btn_search_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Xm_All_Mc.fc_mcp_SearchChgCol(1);
}
function fc_btn_tab1PressHdlr()
{
   if(Number(bf_sts_Sat.STUP_XM_BTN_ABMSCR) < DRW_STRATR_LNML)
   {
      MFExt.command(_root.BID_XM_ALBUMR,0);
   }
   else
   {
      MFExt.command(_root.BID_XM_ALBUML,0);
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Xm_All_Mc.btn_tab1_mc.tdn == ON)
   {
      return undefined;
   }
   _root.tsw_inp = _root.Xm_All_Mc.btn_tab1_mc;
   if(Number(bf_sts_Sat.STUP_XM_BTN_ABMSCR) < DRW_STRATR_LNML)
   {
      _root.Xm_All_Mc.btn_tab1_mc.gotoAndStop(3);
   }
   else
   {
      _root.Xm_All_Mc.btn_tab1_mc.gotoAndStop(7);
   }
   _root.startBtnInterval(this,"fc_btn_tab1ReleaseHdlr",null);
   _root.tsw_inp = _root.Xm_All_Mc.btn_tab1_mc;
}
function fc_btn_tab1ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Xm_All_Mc.btn_tab1_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_SatUpdBtn();
   fc_com_SatUpdSts();
}
function fc_btn_tab2PressHdlr()
{
   if(Number(bf_sts_Sat.STUP_XM_BTN_TTLSCR) < DRW_STRATR_LNML)
   {
      MFExt.command(_root.BID_XM_TITLER,0);
   }
   else
   {
      MFExt.command(_root.BID_XM_TITLEL,0);
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Xm_All_Mc.btn_tab2_mc.tdn == ON)
   {
      return undefined;
   }
   _root.tsw_inp = _root.Xm_All_Mc.btn_tab2_mc;
   if(Number(bf_sts_Sat.STUP_XM_BTN_TTLSCR) < DRW_STRATR_LNML)
   {
      _root.Xm_All_Mc.btn_tab2_mc.gotoAndStop(3);
   }
   else
   {
      _root.Xm_All_Mc.btn_tab2_mc.gotoAndStop(7);
   }
   _root.startBtnInterval(this,"fc_btn_tab2ReleaseHdlr",null);
   _root.tsw_inp = _root.Xm_All_Mc.btn_tab2_mc;
}
function fc_btn_tab2ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Xm_All_Mc.btn_tab2_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_SatUpdBtn();
   fc_com_SatUpdSts();
}
function fc_btn_tab3PressHdlr()
{
   if(Number(bf_sts_Sat.STUP_XM_BTN_ARTSCR) < DRW_STRATR_LNML)
   {
      MFExt.command(_root.BID_XM_ARTISTR,0);
   }
   else
   {
      MFExt.command(_root.BID_XM_ARTISTL,0);
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Xm_All_Mc.btn_tab3_mc.tdn == ON)
   {
      return undefined;
   }
   _root.tsw_inp = _root.Xm_All_Mc.btn_tab3_mc;
   if(Number(bf_sts_Sat.STUP_XM_BTN_ARTSCR) < DRW_STRATR_LNML)
   {
      _root.Xm_All_Mc.btn_tab3_mc.gotoAndStop(3);
   }
   else
   {
      _root.Xm_All_Mc.btn_tab3_mc.gotoAndStop(7);
   }
   _root.startBtnInterval(this,"fc_btn_tab3ReleaseHdlr",null);
   _root.tsw_inp = _root.Xm_All_Mc.btn_tab3_mc;
}
function fc_btn_tab3ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Xm_All_Mc.btn_tab3_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_SatUpdBtn();
   fc_com_SatUpdSts();
}
function fc_btn_tab4PressHdlr()
{
   if(Number(bf_sts_Sat.STUP_XM_BTN_CONSCR) < DRW_STRATR_LNML)
   {
      MFExt.command(_root.BID_XM_COMPOSR,0);
   }
   else
   {
      MFExt.command(_root.BID_XM_COMPOSL,0);
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Xm_All_Mc.btn_tab4_mc.tdn == ON)
   {
      return undefined;
   }
   _root.tsw_inp = _root.Xm_All_Mc.btn_tab4_mc;
   if(Number(bf_sts_Sat.STUP_XM_BTN_CONSCR) < DRW_STRATR_LNML)
   {
      _root.Xm_All_Mc.btn_tab4_mc.gotoAndStop(3);
   }
   else
   {
      _root.Xm_All_Mc.btn_tab4_mc.gotoAndStop(7);
   }
   _root.startBtnInterval(this,"fc_btn_tab4ReleaseHdlr",null);
   _root.tsw_inp = _root.Xm_All_Mc.btn_tab4_mc;
}
function fc_btn_tab4ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Xm_All_Mc.btn_tab4_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_SatUpdBtn();
   fc_com_SatUpdSts();
}
function fc_btn_SrcBarPressHdlr()
{
   MFExt.command(_root.BID_XM_SCRBAR,0);
}
function fc_btn_ErrDagLPressHdlr()
{
   MFExt.command(BID_XM_ERRDAGL);
}
function fc_btn_ErrDagRPressHdlr()
{
   MFExt.command(BID_XM_ERRDAGR);
}
