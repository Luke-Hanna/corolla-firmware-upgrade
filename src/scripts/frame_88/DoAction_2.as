function fc_btn_HfOdlList1BtnPressHdlr()
{
   MFExt.command(_root.BID_BTHF_SPDDIALLST1,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfOdl_Mc.tab_spdDialList_mc.ArrayListBtn[0].mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfOdl_Mc.tab_spdDialList_mc.apiArrayListBtn(0,_global.nBtnPress);
   _root.All_HfOdl_Mc.tab_spdDialList_mc.ArrayListBtn[0].mc.listNo_txt.textColor = N_TXTCOLOR_BLACK;
   _root.All_HfOdl_Mc.tab_spdDialList_mc.ArrayListBtn[0].mc.list_txt.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_HfOdlList1BtnReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfOdl_Mc.tab_spdDialList_mc.ArrayListBtn[0].mc;
}
function fc_btn_HfOdlList1BtnReleaseHdlr()
{
   _root.tsw_inp = null;
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfOdl_Mc.tab_spdDialList_mc.ArrayListBtn[0].mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_HfOdlUpdBtn();
   fc_com_HfOdlUpdSts();
}
function fc_btn_HfOdlList2BtnPressHdlr()
{
   MFExt.command(_root.BID_BTHF_SPDDIALLST2,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfOdl_Mc.tab_spdDialList_mc.ArrayListBtn[1].mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfOdl_Mc.tab_spdDialList_mc.apiArrayListBtn(1,_global.nBtnPress);
   _root.All_HfOdl_Mc.tab_spdDialList_mc.ArrayListBtn[1].mc.listNo_txt.textColor = N_TXTCOLOR_BLACK;
   _root.All_HfOdl_Mc.tab_spdDialList_mc.ArrayListBtn[1].mc.list_txt.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_HfOdlList2BtnReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfOdl_Mc.tab_spdDialList_mc.ArrayListBtn[1].mc;
}
function fc_btn_HfOdlList2BtnReleaseHdlr()
{
   _root.tsw_inp = null;
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfOdl_Mc.tab_spdDialList_mc.ArrayListBtn[1].mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_HfOdlUpdBtn();
   fc_com_HfOdlUpdSts();
}
function fc_btn_HfOdlList3BtnPressHdlr()
{
   MFExt.command(_root.BID_BTHF_SPDDIALLST3,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfOdl_Mc.tab_spdDialList_mc.ArrayListBtn[2].mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfOdl_Mc.tab_spdDialList_mc.apiArrayListBtn(2,_global.nBtnPress);
   _root.All_HfOdl_Mc.tab_spdDialList_mc.ArrayListBtn[2].mc.listNo_txt.textColor = N_TXTCOLOR_BLACK;
   _root.All_HfOdl_Mc.tab_spdDialList_mc.ArrayListBtn[2].mc.list_txt.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_HfOdlList3BtnReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfOdl_Mc.tab_spdDialList_mc.ArrayListBtn[2].mc;
}
function fc_btn_HfOdlList3BtnReleaseHdlr()
{
   _root.tsw_inp = null;
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfOdl_Mc.tab_spdDialList_mc.ArrayListBtn[2].mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_HfOdlUpdBtn();
   fc_com_HfOdlUpdSts();
}
function fc_btn_HfOdlList4BtnPressHdlr()
{
   MFExt.command(_root.BID_BTHF_SPDDIALLST4,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfOdl_Mc.tab_spdDialList_mc.ArrayListBtn[3].mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfOdl_Mc.tab_spdDialList_mc.apiArrayListBtn(3,_global.nBtnPress);
   _root.All_HfOdl_Mc.tab_spdDialList_mc.ArrayListBtn[3].mc.listNo_txt.textColor = N_TXTCOLOR_BLACK;
   _root.All_HfOdl_Mc.tab_spdDialList_mc.ArrayListBtn[3].mc.list_txt.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_HfOdlList4BtnReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfOdl_Mc.tab_spdDialList_mc.ArrayListBtn[3].mc;
}
function fc_btn_HfOdlList4BtnReleaseHdlr()
{
   _root.tsw_inp = null;
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfOdl_Mc.tab_spdDialList_mc.ArrayListBtn[3].mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_HfOdlUpdBtn();
   fc_com_HfOdlUpdSts();
}
function fc_btn_HfOdlList5BtnPressHdlr()
{
   MFExt.command(_root.BID_BTHF_SPDDIALLST5,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfOdl_Mc.tab_spdDialList_mc.ArrayListBtn[4].mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfOdl_Mc.tab_spdDialList_mc.apiArrayListBtn(4,_global.nBtnPress);
   _root.All_HfOdl_Mc.tab_spdDialList_mc.ArrayListBtn[4].mc.listNo_txt.textColor = N_TXTCOLOR_BLACK;
   _root.All_HfOdl_Mc.tab_spdDialList_mc.ArrayListBtn[4].mc.list_txt.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_HfOdlList5BtnReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfOdl_Mc.tab_spdDialList_mc.ArrayListBtn[4].mc;
}
function fc_btn_HfOdlList5BtnReleaseHdlr()
{
   _root.tsw_inp = null;
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfOdl_Mc.tab_spdDialList_mc.ArrayListBtn[4].mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_HfOdlUpdBtn();
   fc_com_HfOdlUpdSts();
}
function fc_btn_HfOdlBackBtnPressHdlr()
{
   MFExt.command(_root.BID_BTHF_BACK,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfOdl_Mc.btn_back_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfOdl_Mc.btn_back_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_HfOdlBackBtnReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfOdl_Mc.btn_back_mc;
}
function fc_btn_HfOdlBackBtnReleaseHdlr()
{
   _root.tsw_inp = null;
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfOdl_Mc.btn_back_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_HfOdlUpdBtn();
   fc_com_HfOdlUpdSts();
}
function fc_btn_HfOdlListUpBtnPressHdlr()
{
   MFExt.command(_root.BID_BTHF_LSTUP,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfOdl_Mc.btn_listUp_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfOdl_Mc.fc_mcp_HfpListUpChgCol(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_HfOdlListUpBtnReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfOdl_Mc.btn_listUp_mc;
}
function fc_btn_HfOdlListUpBtnReleaseHdlr()
{
   _root.tsw_inp = null;
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfOdl_Mc.btn_listUp_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_HfOdlUpdBtn();
   fc_com_HfOdlUpdSts();
}
function fc_btn_HfOdlListDownBtnPressHdlr()
{
   MFExt.command(_root.BID_BTHF_LSTDOWN,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfOdl_Mc.btn_listDown_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfOdl_Mc.fc_mcp_HfpListDownChgCol(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_HfOdlListDownBtnReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfOdl_Mc.btn_listDown_mc;
}
function fc_btn_HfOdlListDownBtnReleaseHdlr()
{
   _root.tsw_inp = null;
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfOdl_Mc.btn_listDown_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_HfOdlUpdBtn();
   fc_com_HfOdlUpdSts();
}
function fc_btn_HfOdlBtnPressHdlr()
{
   MFExt.command(_root.BID_BTHF_SPDDIAL,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfOdl_Mc.tab_btn_mc.btn_speedDial_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfOdl_Mc.tab_btn_mc.btn_speedDial_mc.gotoAndStop(_global.nBtnPress);
   _root.All_HfOdl_Mc.tab_btn_mc.btn_speedDial_mc.btn_text1.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_HfOdlBtnReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfOdl_Mc.tab_btn_mc.btn_speedDial_mc;
}
function fc_btn_HfOdlBtnReleaseHdlr()
{
   _root.tsw_inp = null;
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfOdl_Mc.tab_btn_mc.btn_speedDial_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_HfOdlUpdBtn();
   fc_com_HfOdlUpdSts();
}
function fc_btn_HfOdlPheBkBtnPressHdlr()
{
   MFExt.command(_root.BID_BTHF_PHOTOBOOK,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfOdl_Mc.tab_btn_mc.btn_phoneBook_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfOdl_Mc.tab_btn_mc.btn_phoneBook_mc.gotoAndStop(_global.nBtnPress);
   _root.All_HfOdl_Mc.tab_btn_mc.btn_phoneBook_mc.btn_text1.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_HfOdlPheBkBtnReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfOdl_Mc.tab_btn_mc.btn_phoneBook_mc;
}
function fc_btn_HfOdlPheBkBtnReleaseHdlr()
{
   _root.tsw_inp = null;
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfOdl_Mc.tab_btn_mc.btn_phoneBook_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_HfOdlUpdBtn();
   fc_com_HfOdlUpdSts();
}
function fc_btn_HfOdlOutGoCallBtnPressHdlr()
{
   MFExt.command(_root.BID_BTHF_OUTGOINGCALLS,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfOdl_Mc.tab_btn_mc.btn_outGoingCall_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfOdl_Mc.tab_btn_mc.btn_outGoingCall_mc.gotoAndStop(_global.nBtnPress);
   _root.All_HfOdl_Mc.tab_btn_mc.btn_outGoingCall_mc.btn_text1.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_HfOdlOutGoCallBtnReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfOdl_Mc.tab_btn_mc.btn_outGoingCall_mc;
}
function fc_btn_HfOdlOutGoCallBtnReleaseHdlr()
{
   _root.tsw_inp = null;
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfOdl_Mc.tab_btn_mc.btn_outGoingCall_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_HfOdlUpdBtn();
   fc_com_HfOdlUpdSts();
}
function fc_btn_HfOdlInComCallBtnPressHdlr()
{
   MFExt.command(_root.BID_BTHF_INCOMINGCALLS,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfOdl_Mc.tab_btn_mc.btn_inComingCall_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfOdl_Mc.tab_btn_mc.btn_inComingCall_mc.gotoAndStop(_global.nBtnPress);
   _root.All_HfOdl_Mc.tab_btn_mc.btn_inComingCall_mc.btn_text1.textColor = N_TXTCOLOR_BLACK;
   if(Number(bf_sts_com.STUP_COM_DSPLNG) == M_SET_LNG_POL)
   {
      _root.All_HfOdl_Mc.tab_btn_mc.btn_inComingCall_mc.mullan_mc.gotoAndStop(2);
   }
   else
   {
      _root.All_HfOdl_Mc.tab_btn_mc.btn_inComingCall_mc.mullan_mc.gotoAndStop(1);
   }
   _root.startBtnInterval(this,"fc_btn_HfOdlInComCallBtnReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfOdl_Mc.tab_btn_mc.btn_inComingCall_mc;
}
function fc_btn_HfOdlInComCallBtnReleaseHdlr()
{
   _root.tsw_inp = null;
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfOdl_Mc.tab_btn_mc.btn_inComingCall_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_HfOdlUpdBtn();
   fc_com_HfOdlUpdSts();
}
function fc_btn_HfOdlDeletAllBtnPressHdlr()
{
   MFExt.command(_root.BID_BTHF_DELCALL,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfOdl_Mc.btn_deleteAll_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfOdl_Mc.btn_deleteAll_mc.gotoAndStop(_global.nBtnPress);
   _root.All_HfOdl_Mc.btn_deleteAll_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_HfOdlDeletAllBtnReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfOdl_Mc.btn_deleteAll_mc;
}
function fc_btn_HfOdlDeletAllBtnReleaseHdlr()
{
   _root.tsw_inp = null;
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfOdl_Mc.btn_deleteAll_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_HfOdlUpdBtn();
   fc_com_HfOdlUpdSts();
}
function fc_btn_HfpSrcBarPressHdlr()
{
   MFExt.command(BID_BTHF_SCROLLBAR);
}
