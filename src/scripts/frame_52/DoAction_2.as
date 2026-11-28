function fc_btn_HfpDmnLstBackPressHdlr()
{
   MFExt.command(BID_BTHFDMN_LSTBACK,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfDmn_Mc.btn_lstback_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfDmn_Mc.btn_lstback_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_HfpDmnLstBackReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfDmn_Mc.btn_lstback_mc;
}
function fc_btn_HfpDmnLstBackReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfDmn_Mc.btn_lstback_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   _root.All_HfDmn_Mc.btn_lstback_mc.gotoAndStop(_global.nBtnNormal);
   fc_com_HfDmnUpdBtn();
   fc_com_HfDmnUpdSts();
}
function fc_btn_HfpDmnLstAddnewPressHdlr()
{
   MFExt.command(BID_BTHFDMN_LSTADDNEW,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfDmn_Mc.btn_lst_addnew_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfDmn_Mc.btn_lst_addnew_mc.gotoAndStop(_global.nBtnPress);
   _root.All_HfDmn_Mc.btn_lst_addnew_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_HfpDmnLstAddnewReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfDmn_Mc.btn_lst_addnew_mc;
}
function fc_btn_HfpDmnLstAddnewReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfDmn_Mc.btn_lst_addnew_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfDmnUpdBtn();
   fc_com_HfDmnUpdSts();
}
function fc_btn_HfpDmnLstDelPressHdlr()
{
   MFExt.command(BID_BTHFDMN_LSTDELETE,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfDmn_Mc.btn_lst_del_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfDmn_Mc.btn_lst_del_mc.gotoAndStop(_global.nBtnPress);
   _root.All_HfDmn_Mc.btn_lst_del_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_HfpDmnLstDelReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfDmn_Mc.btn_lst_del_mc;
}
function fc_btn_HfpDmnLstDelReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfDmn_Mc.btn_lst_del_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfDmnUpdBtn();
   fc_com_HfDmnUpdSts();
}
function fc_btn_HfpDmnLstDtlPressHdlr()
{
   MFExt.command(BID_BTHFDMN_LSTDTL,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfDmn_Mc.btn_lst_dtl_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfDmn_Mc.btn_lst_dtl_mc.gotoAndStop(_global.nBtnPress);
   _root.All_HfDmn_Mc.btn_lst_dtl_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_HfpDmnLstDtlReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfDmn_Mc.btn_lst_dtl_mc;
}
function fc_btn_HfpDmnLstDtlReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfDmn_Mc.btn_lst_dtl_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfDmnUpdBtn();
   fc_com_HfDmnUpdSts();
}
function fc_btn_HfpDmnLstLst1PressHdlr()
{
   MFExt.command(BID_BTHFDMN_LSTSELDEV1,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfDmn_Mc.btn_lst_lst1_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfDmn_Mc.btn_lst_lst1_mc.gotoAndStop(_global.nBtnPress);
   _root.All_HfDmn_Mc.btn_lst_lst1_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_HfpDmnLstLst1ReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfDmn_Mc.btn_lst_lst1_mc;
}
function fc_btn_HfpDmnLstLst1ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfDmn_Mc.btn_lst_lst1_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfDmnUpdBtn();
   fc_com_HfDmnUpdSts();
}
function fc_btn_HfpDmnLstLst2PressHdlr()
{
   MFExt.command(BID_BTHFDMN_LSTSELDEV2,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfDmn_Mc.btn_lst_lst2_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfDmn_Mc.btn_lst_lst2_mc.gotoAndStop(_global.nBtnPress);
   _root.All_HfDmn_Mc.btn_lst_lst2_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_HfpDmnLstLst2ReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfDmn_Mc.btn_lst_lst2_mc;
}
function fc_btn_HfpDmnLstLst2ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfDmn_Mc.btn_lst_lst2_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfDmnUpdBtn();
   fc_com_HfDmnUpdSts();
}
function fc_btn_HfpDmnLstLst3PressHdlr()
{
   MFExt.command(BID_BTHFDMN_LSTSELDEV3,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfDmn_Mc.btn_lst_lst3_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfDmn_Mc.btn_lst_lst3_mc.gotoAndStop(_global.nBtnPress);
   _root.All_HfDmn_Mc.btn_lst_lst3_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_HfpDmnLstLst3ReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfDmn_Mc.btn_lst_lst3_mc;
}
function fc_btn_HfpDmnLstLst3ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfDmn_Mc.btn_lst_lst3_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfDmnUpdBtn();
   fc_com_HfDmnUpdSts();
}
function fc_btn_HfpDmnLstLst4PressHdlr()
{
   MFExt.command(BID_BTHFDMN_LSTSELDEV4,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfDmn_Mc.btn_lst_lst4_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfDmn_Mc.btn_lst_lst4_mc.gotoAndStop(_global.nBtnPress);
   _root.All_HfDmn_Mc.btn_lst_lst4_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_HfpDmnLstLst4ReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfDmn_Mc.btn_lst_lst4_mc;
}
function fc_btn_HfpDmnLstLst4ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfDmn_Mc.btn_lst_lst4_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfDmnUpdBtn();
   fc_com_HfDmnUpdSts();
}
function fc_btn_HfpDmnLstLst5PressHdlr()
{
   MFExt.command(BID_BTHFDMN_LSTSELDEV5,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfDmn_Mc.btn_lst_lst5_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfDmn_Mc.btn_lst_lst5_mc.gotoAndStop(_global.nBtnPress);
   _root.All_HfDmn_Mc.btn_lst_lst5_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_HfpDmnLstLst5ReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfDmn_Mc.btn_lst_lst5_mc;
}
function fc_btn_HfpDmnLstLst5ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfDmn_Mc.btn_lst_lst5_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfDmnUpdBtn();
   fc_com_HfDmnUpdSts();
}
function fc_btn_HfpDmnSelBackPressHdlr()
{
   MFExt.command(BID_BTHFDMN_SELBACK,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfDmn_Mc.btn_selback_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfDmn_Mc.btn_selback_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_HfpDmnSelBackReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfDmn_Mc.btn_selback_mc;
}
function fc_btn_HfpDmnSelBackReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfDmn_Mc.btn_selback_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   _root.All_HfDmn_Mc.btn_selback_mc.gotoAndStop(_global.nBtnNormal);
   fc_com_HfDmnUpdBtn();
   fc_com_HfDmnUpdSts();
}
function fc_btn_HfpDmnSelAddnewPressHdlr()
{
   MFExt.command(BID_BTHFDMN_SELADDNEW,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfDmn_Mc.btn_sel_addnew_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfDmn_Mc.btn_sel_addnew_mc.gotoAndStop(_global.nBtnPress);
   _root.All_HfDmn_Mc.btn_sel_addnew_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_HfpDmnSelAddnewReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfDmn_Mc.btn_sel_addnew_mc;
}
function fc_btn_HfpDmnSelAddnewReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfDmn_Mc.btn_sel_addnew_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfDmnUpdBtn();
   fc_com_HfDmnUpdSts();
}
function fc_btn_HfpDmnSelConPressHdlr()
{
   MFExt.command(BID_BTHFDMN_SELCONNECT,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfDmn_Mc.btn_sel_con_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfDmn_Mc.btn_sel_con_mc.gotoAndStop(_global.nBtnPress);
   _root.All_HfDmn_Mc.btn_sel_con_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_HfpDmnSelConReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfDmn_Mc.btn_sel_con_mc;
}
function fc_btn_HfpDmnSelConReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfDmn_Mc.btn_sel_con_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfDmnUpdBtn();
   fc_com_HfDmnUpdSts();
}
function fc_btn_HfpDmnSelDisconPressHdlr()
{
   MFExt.command(BID_BTHFDMN_SELDISCONNECT,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfDmn_Mc.btn_sel_discon_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfDmn_Mc.btn_sel_discon_mc.gotoAndStop(_global.nBtnPress);
   _root.All_HfDmn_Mc.btn_sel_discon_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_HfpDmnSelDisconReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfDmn_Mc.btn_sel_discon_mc;
}
function fc_btn_HfpDmnSelDisconReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfDmn_Mc.btn_sel_discon_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfDmnUpdBtn();
   fc_com_HfDmnUpdSts();
}
function fc_btn_HfpDmnSelLst1PressHdlr()
{
   MFExt.command(BID_BTHFDMN_SELSELDEV1,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfDmn_Mc.btn_sel_lst1_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfDmn_Mc.btn_sel_lst1_mc.gotoAndStop(_global.nBtnPress);
   _root.All_HfDmn_Mc.btn_sel_lst1_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_HfpDmnSelLst1ReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfDmn_Mc.btn_sel_lst1_mc;
}
function fc_btn_HfpDmnSelLst1ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfDmn_Mc.btn_sel_lst1_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfDmnUpdBtn();
   fc_com_HfDmnUpdSts();
}
function fc_btn_HfpDmnSelLst2PressHdlr()
{
   MFExt.command(BID_BTHFDMN_SELSELDEV2,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfDmn_Mc.btn_sel_lst2_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfDmn_Mc.btn_sel_lst2_mc.gotoAndStop(_global.nBtnPress);
   _root.All_HfDmn_Mc.btn_sel_lst2_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_HfpDmnSelLst2ReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfDmn_Mc.btn_sel_lst2_mc;
}
function fc_btn_HfpDmnSelLst2ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfDmn_Mc.btn_sel_lst2_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfDmnUpdBtn();
   fc_com_HfDmnUpdSts();
}
function fc_btn_HfpDmnSelLst3PressHdlr()
{
   MFExt.command(BID_BTHFDMN_SELSELDEV3,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfDmn_Mc.btn_sel_lst3_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfDmn_Mc.btn_sel_lst3_mc.gotoAndStop(_global.nBtnPress);
   _root.All_HfDmn_Mc.btn_sel_lst3_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_HfpDmnSelLst3ReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfDmn_Mc.btn_sel_lst3_mc;
}
function fc_btn_HfpDmnSelLst3ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfDmn_Mc.btn_sel_lst3_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfDmnUpdBtn();
   fc_com_HfDmnUpdSts();
}
function fc_btn_HfpDmnSelLst4PressHdlr()
{
   MFExt.command(BID_BTHFDMN_SELSELDEV4,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfDmn_Mc.btn_sel_lst4_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfDmn_Mc.btn_sel_lst4_mc.gotoAndStop(_global.nBtnPress);
   _root.All_HfDmn_Mc.btn_sel_lst4_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_HfpDmnSelLst4ReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfDmn_Mc.btn_sel_lst4_mc;
}
function fc_btn_HfpDmnSelLst4ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfDmn_Mc.btn_sel_lst4_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfDmnUpdBtn();
   fc_com_HfDmnUpdSts();
}
function fc_btn_HfpDmnSelLst5PressHdlr()
{
   MFExt.command(BID_BTHFDMN_SELSELDEV5,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfDmn_Mc.btn_sel_lst5_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfDmn_Mc.btn_sel_lst5_mc.gotoAndStop(_global.nBtnPress);
   _root.All_HfDmn_Mc.btn_sel_lst5_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_HfpDmnSelLst5ReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfDmn_Mc.btn_sel_lst5_mc;
}
function fc_btn_HfpDmnSelLst5ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfDmn_Mc.btn_sel_lst5_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfDmnUpdBtn();
   fc_com_HfDmnUpdSts();
}
function fc_btn_HfDmnNonPressHdlr()
{
   MFExt.command("00000");
}
