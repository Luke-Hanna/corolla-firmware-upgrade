function fc_btn_FmeTneDnPressHdlr()
{
   MFExt.command(BID_FME_TND);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Av_Mult_Mc.btn_fme_tuneDn_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Av_Mult_Mc.btn_fme_tuneDn_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_FmeTneDnReleaseHdlr",null);
   _root.tsw_inp = _root.Av_Mult_Mc.btn_fme_tuneDn_mc;
}
function fc_btn_FmeTneDnReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Av_Mult_Mc.btn_fme_tuneDn_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_FmeUpdSts();
}
function fc_btn_FmeTneUpPressHdlr()
{
   MFExt.command(BID_FME_TNU);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Av_Mult_Mc.btn_fme_tuneUp_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Av_Mult_Mc.btn_fme_tuneUp_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_FmeTneUpReleaseHdlr",null);
   _root.tsw_inp = _root.Av_Mult_Mc.btn_fme_tuneUp_mc;
}
function fc_btn_FmeTneUpReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Av_Mult_Mc.btn_fme_tuneUp_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_FmeUpdSts();
}
function fc_btn_FmePchDnPressHdlr()
{
   MFExt.command(BID_FME_PCHD);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Av_Mult_Mc.btn_fme_PchDn_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Av_Mult_Mc.btn_fme_PchDn_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_FmePchDnReleaseHdlr",null);
   _root.tsw_inp = _root.Av_Mult_Mc.btn_fme_PchDn_mc;
}
function fc_btn_FmePchDnReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Av_Mult_Mc.btn_fme_PchDn_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_FmeUpdSts();
}
function fc_btn_FmePchUpPressHdlr()
{
   MFExt.command(BID_FME_PCHU);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Av_Mult_Mc.btn_fme_PchUp_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Av_Mult_Mc.btn_fme_PchUp_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_FmePchUpReleaseHdlr",null);
   _root.tsw_inp = _root.Av_Mult_Mc.btn_fme_PchUp_mc;
}
function fc_btn_FmePchUpReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Av_Mult_Mc.btn_fme_PchUp_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_FmeUpdSts();
}
function fc_btn_FmePch1PressHdlr()
{
   var _loc4_;
   if(Number(bf_sts_Fme.STUP_COM_RDOMOD) == M_RDO_MOD_OFF)
   {
      _loc4_ = _root.Fme_All_Mc.btn_list0_mc;
   }
   else
   {
      _loc4_ = _root.Fme_All_Mc.btn_slist0_mc;
   }
   MFExt.command(BID_FME_PCH1);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_loc4_.tdn == ON)
   {
      return undefined;
   }
   _loc4_.gotoAndStop(_global.nBtnPress);
   _loc4_.num_txt.textColor = N_TXTCOLOR_BLACK;
   _loc4_.list_txt.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_FmePch1ReleaseHdlr",null);
   _root.tsw_inp = _loc4_;
}
function fc_btn_FmePch1ReleaseHdlr()
{
   var _loc2_;
   if(Number(bf_sts_Fme.STUP_COM_RDOMOD) == M_RDO_MOD_OFF)
   {
      _loc2_ = _root.Fme_All_Mc.btn_list0_mc;
   }
   else
   {
      _loc2_ = _root.Fme_All_Mc.btn_slist0_mc;
   }
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_loc2_.tdn == ON)
   {
      return undefined;
   }
   fc_com_FmeUpdSts();
}
function fc_btn_FmePch2PressHdlr()
{
   var _loc4_;
   if(Number(bf_sts_Fme.STUP_COM_RDOMOD) == M_RDO_MOD_OFF)
   {
      _loc4_ = _root.Fme_All_Mc.btn_list1_mc;
   }
   else
   {
      _loc4_ = _root.Fme_All_Mc.btn_slist1_mc;
   }
   MFExt.command(BID_FME_PCH2);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_loc4_.tdn == ON)
   {
      return undefined;
   }
   _loc4_.gotoAndStop(_global.nBtnPress);
   _loc4_.num_txt.textColor = N_TXTCOLOR_BLACK;
   _loc4_.list_txt.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_FmePch2ReleaseHdlr",null);
   _root.tsw_inp = _loc4_;
}
function fc_btn_FmePch2ReleaseHdlr()
{
   var _loc2_;
   if(Number(bf_sts_Fme.STUP_COM_RDOMOD) == M_RDO_MOD_OFF)
   {
      _loc2_ = _root.Fme_All_Mc.btn_list1_mc;
   }
   else
   {
      _loc2_ = _root.Fme_All_Mc.btn_slist1_mc;
   }
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_loc2_.tdn == ON)
   {
      return undefined;
   }
   fc_com_FmeUpdSts();
}
function fc_btn_FmePch3PressHdlr()
{
   var _loc4_;
   if(Number(bf_sts_Fme.STUP_COM_RDOMOD) == M_RDO_MOD_OFF)
   {
      _loc4_ = _root.Fme_All_Mc.btn_list2_mc;
   }
   else
   {
      _loc4_ = _root.Fme_All_Mc.btn_slist2_mc;
   }
   MFExt.command(BID_FME_PCH3);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_loc4_.tdn == ON)
   {
      return undefined;
   }
   _loc4_.gotoAndStop(_global.nBtnPress);
   _loc4_.num_txt.textColor = N_TXTCOLOR_BLACK;
   _loc4_.list_txt.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_FmePch3ReleaseHdlr",null);
   _root.tsw_inp = _loc4_;
}
function fc_btn_FmePch3ReleaseHdlr()
{
   var _loc2_;
   if(Number(bf_sts_Fme.STUP_COM_RDOMOD) == M_RDO_MOD_OFF)
   {
      _loc2_ = _root.Fme_All_Mc.btn_list2_mc;
   }
   else
   {
      _loc2_ = _root.Fme_All_Mc.btn_slist2_mc;
   }
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_loc2_.tdn == ON)
   {
      return undefined;
   }
   fc_com_FmeUpdSts();
}
function fc_btn_FmePch4PressHdlr()
{
   var _loc4_;
   if(Number(bf_sts_Fme.STUP_COM_RDOMOD) == M_RDO_MOD_OFF)
   {
      _loc4_ = _root.Fme_All_Mc.btn_list3_mc;
   }
   else
   {
      _loc4_ = _root.Fme_All_Mc.btn_slist3_mc;
   }
   MFExt.command(BID_FME_PCH4);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_loc4_.tdn == ON)
   {
      return undefined;
   }
   _loc4_.gotoAndStop(_global.nBtnPress);
   _loc4_.num_txt.textColor = N_TXTCOLOR_BLACK;
   _loc4_.list_txt.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_FmePch4ReleaseHdlr",null);
   _root.tsw_inp = _loc4_;
}
function fc_btn_FmePch4ReleaseHdlr()
{
   var _loc2_;
   if(Number(bf_sts_Fme.STUP_COM_RDOMOD) == M_RDO_MOD_OFF)
   {
      _loc2_ = _root.Fme_All_Mc.btn_list3_mc;
   }
   else
   {
      _loc2_ = _root.Fme_All_Mc.btn_slist3_mc;
   }
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_loc2_.tdn == ON)
   {
      return undefined;
   }
   fc_com_FmeUpdSts();
}
function fc_btn_FmePch5PressHdlr()
{
   var _loc4_;
   if(Number(bf_sts_Fme.STUP_COM_RDOMOD) == M_RDO_MOD_OFF)
   {
      _loc4_ = _root.Fme_All_Mc.btn_list4_mc;
   }
   else
   {
      _loc4_ = _root.Fme_All_Mc.btn_slist4_mc;
   }
   MFExt.command(BID_FME_PCH5);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_loc4_.tdn == ON)
   {
      return undefined;
   }
   _loc4_.gotoAndStop(_global.nBtnPress);
   _loc4_.num_txt.textColor = N_TXTCOLOR_BLACK;
   _loc4_.list_txt.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_FmePch5ReleaseHdlr",null);
   _root.tsw_inp = _loc4_;
}
function fc_btn_FmePch5ReleaseHdlr()
{
   var _loc2_;
   if(Number(bf_sts_Fme.STUP_COM_RDOMOD) == M_RDO_MOD_OFF)
   {
      _loc2_ = _root.Fme_All_Mc.btn_list4_mc;
   }
   else
   {
      _loc2_ = _root.Fme_All_Mc.btn_slist4_mc;
   }
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_loc2_.tdn == ON)
   {
      return undefined;
   }
   fc_com_FmeUpdSts();
}
function fc_btn_FmePch6PressHdlr()
{
   var _loc4_;
   if(Number(bf_sts_Fme.STUP_COM_RDOMOD) == M_RDO_MOD_OFF)
   {
      _loc4_ = _root.Fme_All_Mc.btn_list5_mc;
   }
   else
   {
      _loc4_ = _root.Fme_All_Mc.btn_slist5_mc;
   }
   MFExt.command(BID_FME_PCH6);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_loc4_.tdn == ON)
   {
      return undefined;
   }
   _loc4_.gotoAndStop(_global.nBtnPress);
   _loc4_.num_txt.textColor = N_TXTCOLOR_BLACK;
   _loc4_.list_txt.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_FmePch6ReleaseHdlr",null);
   _root.tsw_inp = _loc4_;
}
function fc_btn_FmePch6ReleaseHdlr()
{
   var _loc2_;
   if(Number(bf_sts_Fme.STUP_COM_RDOMOD) == M_RDO_MOD_OFF)
   {
      _loc2_ = _root.Fme_All_Mc.btn_list5_mc;
   }
   else
   {
      _loc2_ = _root.Fme_All_Mc.btn_slist5_mc;
   }
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_loc2_.tdn == ON)
   {
      return undefined;
   }
   fc_com_FmeUpdSts();
}
function fc_btn_FmeStaPressHdlr()
{
   MFExt.command(BID_FME_TTL);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Fme_All_Mc.btn_staList_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Fme_All_Mc.btn_staList_mc.gotoAndStop(_global.nBtnPress);
   _root.Fme_All_Mc.btn_staList_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_FmeStaReleaseHdlr",null);
   _root.tsw_inp = _root.Fme_All_Mc.btn_staList_mc;
}
function fc_btn_FmeStaReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Fme_All_Mc.btn_staList_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_FmeUpdSts();
}
function fc_btn_FmePstPressHdlr()
{
   MFExt.command(BID_FME_PSET);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Fme_All_Mc.btn_preset_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Fme_All_Mc.btn_preset_mc.gotoAndStop(_global.nBtnPress);
   _root.Fme_All_Mc.btn_preset_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_FmePstReleaseHdlr",null);
   _root.tsw_inp = _root.Fme_All_Mc.btn_preset_mc;
}
function fc_btn_FmePstReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Fme_All_Mc.btn_preset_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_FmeUpdSts();
}
function fc_btn_FmeSetPressHdlr()
{
   MFExt.command(BID_FME_PFE);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Fme_All_Mc.btn_setting_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Fme_All_Mc.btn_setting_mc.gotoAndStop(_global.nBtnPress);
   _root.Fme_All_Mc.btn_setting_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_FmeSetReleaseHdlr",null);
   _root.tsw_inp = _root.Fme_All_Mc.btn_setting_mc;
}
function fc_btn_FmeSetReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Fme_All_Mc.btn_setting_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_FmeUpdSts();
}
function fc_btn_FmeRdsPressHdlr()
{
   MFExt.command(BID_FME_RDSTXT);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Fme_All_Mc.btn_RDS_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Fme_All_Mc.btn_RDS_mc.gotoAndStop(_global.nBtnPress);
   _root.Fme_All_Mc.btn_RDS_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_FmeRdsReleaseHdlr",null);
   _root.tsw_inp = _root.Fme_All_Mc.btn_RDS_mc;
}
function fc_btn_FmeRdsReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Fme_All_Mc.btn_RDS_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_FmeUpdSts();
}
function fc_btn_FmeLupPressHdlr()
{
   MFExt.command(BID_FME_LSTU);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Fme_All_Mc.btn_listup_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Fme_All_Mc.btn_listup_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_FmeLupReleaseHdlr",null);
   _root.tsw_inp = _root.Fme_All_Mc.btn_listup_mc;
}
function fc_btn_FmeLupReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Fme_All_Mc.btn_listup_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_FmeUpdSts();
}
function fc_btn_FmeLdnPressHdlr()
{
   MFExt.command(BID_FME_LSTD);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Fme_All_Mc.btn_listdn_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Fme_All_Mc.btn_listdn_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_FmeLdnReleaseHdlr",null);
   _root.tsw_inp = _root.Fme_All_Mc.btn_listdn_mc;
}
function fc_btn_FmeLdnReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Fme_All_Mc.btn_listdn_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_FmeUpdSts();
}
function fc_btn_FmeSrcBarBtnPressHdlr()
{
   MFExt.command(BID_FME_LSTSC,0);
}
