function fc_btn_HfHstList1BtnPressHdlr()
{
   MFExt.command(_root.BID_BTHF_SPDDIALLST1,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfHst_Mc.tab_HfHstList_mc.ArrayListBtn[0].mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfHst_Mc.tab_HfHstList_mc.apiArrayListBtn(0,_global.nBtnPress);
   _root.All_HfHst_Mc.tab_HfHstList_mc.btn_list1_mc.listNo_txt.textColor = N_TXTCOLOR_BLACK;
   _root.All_HfHst_Mc.tab_HfHstList_mc.btn_list1_mc.list_txt.textColor = N_TXTCOLOR_BLACK;
   _root.All_HfHst_Mc.tab_HfHstList_mc.btn_list1_mc.date_txt.textColor = N_TXTCOLOR_BLACK;
   _root.All_HfHst_Mc.tab_HfHstList_mc.btn_list1_mc.time_txt.textColor = N_TXTCOLOR_BLACK;
   _root.All_HfHst_Mc.tab_HfHstList_mc.btn_list1_mc.ampm_mc.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_HfHstList1BtnReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfHst_Mc.tab_HfHstList_mc.ArrayListBtn[0].mc;
}
function fc_btn_HfHstList1BtnReleaseHdlr()
{
   _root.tsw_inp = null;
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfHst_Mc.tab_HfHstList_mc.ArrayListBtn[0].mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_HfHstUpdBtn();
   fc_com_HfHstUpdSts();
}
function fc_btn_HfHstList2BtnPressHdlr()
{
   MFExt.command(_root.BID_BTHF_SPDDIALLST2,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfHst_Mc.tab_HfHstList_mc.ArrayListBtn[1].mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfHst_Mc.tab_HfHstList_mc.apiArrayListBtn(1,_global.nBtnPress);
   _root.All_HfHst_Mc.tab_HfHstList_mc.btn_list2_mc.listNo_txt.textColor = N_TXTCOLOR_BLACK;
   _root.All_HfHst_Mc.tab_HfHstList_mc.btn_list2_mc.list_txt.textColor = N_TXTCOLOR_BLACK;
   _root.All_HfHst_Mc.tab_HfHstList_mc.btn_list2_mc.date_txt.textColor = N_TXTCOLOR_BLACK;
   _root.All_HfHst_Mc.tab_HfHstList_mc.btn_list2_mc.time_txt.textColor = N_TXTCOLOR_BLACK;
   _root.All_HfHst_Mc.tab_HfHstList_mc.btn_list2_mc.ampm_mc.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_HfHstList2BtnReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfHst_Mc.tab_HfHstList_mc.ArrayListBtn[1].mc;
}
function fc_btn_HfHstList2BtnReleaseHdlr()
{
   _root.tsw_inp = null;
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfHst_Mc.tab_HfHstList_mc.ArrayListBtn[1].mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_HfHstUpdBtn();
   fc_com_HfHstUpdSts();
}
function fc_btn_HfHstList3BtnPressHdlr()
{
   MFExt.command(_root.BID_BTHF_SPDDIALLST3,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfHst_Mc.tab_HfHstList_mc.ArrayListBtn[2].mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfHst_Mc.tab_HfHstList_mc.apiArrayListBtn(2,_global.nBtnPress);
   _root.All_HfHst_Mc.tab_HfHstList_mc.btn_list3_mc.listNo_txt.textColor = N_TXTCOLOR_BLACK;
   _root.All_HfHst_Mc.tab_HfHstList_mc.btn_list3_mc.list_txt.textColor = N_TXTCOLOR_BLACK;
   _root.All_HfHst_Mc.tab_HfHstList_mc.btn_list3_mc.date_txt.textColor = N_TXTCOLOR_BLACK;
   _root.All_HfHst_Mc.tab_HfHstList_mc.btn_list3_mc.time_txt.textColor = N_TXTCOLOR_BLACK;
   _root.All_HfHst_Mc.tab_HfHstList_mc.btn_list3_mc.ampm_mc.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_HfHstList3BtnReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfHst_Mc.tab_HfHstList_mc.ArrayListBtn[2].mc;
}
function fc_btn_HfHstList3BtnReleaseHdlr()
{
   _root.tsw_inp = null;
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfHst_Mc.tab_HfHstList_mc.ArrayListBtn[2].mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_HfHstUpdBtn();
   fc_com_HfHstUpdSts();
}
function fc_btn_HfHstList4BtnPressHdlr()
{
   MFExt.command(_root.BID_BTHF_SPDDIALLST4,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfHst_Mc.tab_HfHstList_mc.ArrayListBtn[3].mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfHst_Mc.tab_HfHstList_mc.apiArrayListBtn(3,_global.nBtnPress);
   _root.All_HfHst_Mc.tab_HfHstList_mc.btn_list4_mc.listNo_txt.textColor = N_TXTCOLOR_BLACK;
   _root.All_HfHst_Mc.tab_HfHstList_mc.btn_list4_mc.list_txt.textColor = N_TXTCOLOR_BLACK;
   _root.All_HfHst_Mc.tab_HfHstList_mc.btn_list4_mc.date_txt.textColor = N_TXTCOLOR_BLACK;
   _root.All_HfHst_Mc.tab_HfHstList_mc.btn_list4_mc.time_txt.textColor = N_TXTCOLOR_BLACK;
   _root.All_HfHst_Mc.tab_HfHstList_mc.btn_list4_mc.ampm_mc.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_HfHstList4BtnReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfHst_Mc.tab_HfHstList_mc.ArrayListBtn[3].mc;
}
function fc_btn_HfHstList4BtnReleaseHdlr()
{
   _root.tsw_inp = null;
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfHst_Mc.tab_HfHstList_mc.ArrayListBtn[3].mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_HfHstUpdBtn();
   fc_com_HfHstUpdSts();
}
function fc_btn_HfHstList5BtnPressHdlr()
{
   MFExt.command(_root.BID_BTHF_SPDDIALLST5,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfHst_Mc.tab_HfHstList_mc.ArrayListBtn[4].mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfHst_Mc.tab_HfHstList_mc.apiArrayListBtn(4,_global.nBtnPress);
   _root.All_HfHst_Mc.tab_HfHstList_mc.btn_list5_mc.listNo_txt.textColor = N_TXTCOLOR_BLACK;
   _root.All_HfHst_Mc.tab_HfHstList_mc.btn_list5_mc.list_txt.textColor = N_TXTCOLOR_BLACK;
   _root.All_HfHst_Mc.tab_HfHstList_mc.btn_list5_mc.date_txt.textColor = N_TXTCOLOR_BLACK;
   _root.All_HfHst_Mc.tab_HfHstList_mc.btn_list5_mc.time_txt.textColor = N_TXTCOLOR_BLACK;
   _root.All_HfHst_Mc.tab_HfHstList_mc.btn_list5_mc.ampm_mc.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_HfHstList5BtnReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfHst_Mc.tab_HfHstList_mc.ArrayListBtn[4].mc;
}
function fc_btn_HfHstList5BtnReleaseHdlr()
{
   _root.tsw_inp = null;
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfHst_Mc.tab_HfHstList_mc.ArrayListBtn[4].mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_HfHstUpdBtn();
   fc_com_HfHstUpdSts();
}
function fc_btn_HfHstSpdDialBtnPressHdlr()
{
   MFExt.command(_root.BID_BTHF_SPDDIAL,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfHst_Mc.tab_btn_mc.btn_speedDial_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfHst_Mc.tab_btn_mc.btn_speedDial_mc.gotoAndStop(_global.nBtnPress);
   _root.All_HfHst_Mc.tab_btn_mc.btn_speedDial_mc.btn_text1.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_HfHstSpdDialBtnReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfHst_Mc.tab_btn_mc.btn_speedDial_mc;
}
function fc_btn_HfHstSpdDialBtnReleaseHdlr()
{
   _root.tsw_inp = null;
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfHst_Mc.tab_btn_mc.btn_speedDial_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_HfHstUpdBtn();
   fc_com_HfHstUpdSts();
}
function fc_btn_HfHstPheBkBtnPressHdlr()
{
   MFExt.command(_root.BID_BTHF_PHOTOBOOK,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfHst_Mc.tab_btn_mc.btn_phoneBook_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfHst_Mc.tab_btn_mc.btn_phoneBook_mc.gotoAndStop(_global.nBtnPress);
   _root.All_HfHst_Mc.tab_btn_mc.btn_phoneBook_mc.btn_text1.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_HfHstPheBkBtnReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfHst_Mc.tab_btn_mc.btn_phoneBook_mc;
}
function fc_btn_HfHstPheBkBtnReleaseHdlr()
{
   _root.tsw_inp = null;
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfHst_Mc.tab_btn_mc.btn_phoneBook_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_HfHstUpdBtn();
   fc_com_HfHstUpdSts();
}
function fc_btn_HfHstOutGoCallBtnPressHdlr()
{
   MFExt.command(_root.BID_BTHF_OUTGOINGCALLS,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfHst_Mc.tab_btn_mc.btn_outGoingCall_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfHst_Mc.tab_btn_mc.btn_outGoingCall_mc.gotoAndStop(_global.nBtnPress);
   _root.All_HfHst_Mc.tab_btn_mc.btn_outGoingCall_mc.btn_text1.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_HfHstOutGoCallBtnReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfHst_Mc.tab_btn_mc.btn_outGoingCall_mc;
}
function fc_btn_HfHstOutGoCallBtnReleaseHdlr()
{
   _root.tsw_inp = null;
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfHst_Mc.tab_btn_mc.btn_outGoingCall_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_HfHstUpdBtn();
   fc_com_HfHstUpdSts();
}
function fc_btn_HfHstInComCallBtnPressHdlr()
{
   MFExt.command(_root.BID_BTHF_INCOMINGCALLS,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfHst_Mc.tab_btn_mc.btn_inComingCall_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfHst_Mc.tab_btn_mc.btn_inComingCall_mc.gotoAndStop(_global.nBtnPress);
   _root.All_HfHst_Mc.tab_btn_mc.btn_inComingCall_mc.btn_text1.textColor = N_TXTCOLOR_BLACK;
   if(Number(bf_sts_com.STUP_COM_DSPLNG) == M_SET_LNG_POL)
   {
      _root.All_HfHst_Mc.tab_btn_mc.btn_inComingCall_mc.mullan_mc.gotoAndStop(2);
   }
   else
   {
      _root.All_HfHst_Mc.tab_btn_mc.btn_inComingCall_mc.mullan_mc.gotoAndStop(1);
   }
   _root.startBtnInterval(this,"fc_btn_HfHstInComCallBtnReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfHst_Mc.tab_btn_mc.btn_inComingCall_mc;
}
function fc_btn_HfHstInComCallBtnReleaseHdlr()
{
   _root.tsw_inp = null;
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfHst_Mc.tab_btn_mc.btn_inComingCall_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_HfHstUpdBtn();
   fc_com_HfHstUpdSts();
}
function fc_btn_HfHstListUpBtnPressHdlr()
{
   MFExt.command(_root.BID_BTHF_LSTUP,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfHst_Mc.btn_listUp_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfHst_Mc.fc_mcp_HfHstListUpChgCol(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_HfHstListUpBtnReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfHst_Mc.btn_listUp_mc;
}
function fc_btn_HfHstListUpBtnReleaseHdlr()
{
   _root.tsw_inp = null;
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfHst_Mc.btn_listUp_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_HfHstUpdBtn();
   fc_com_HfHstUpdSts();
}
function fc_btn_HfHstListDownBtnPressHdlr()
{
   MFExt.command(_root.BID_BTHF_LSTDOWN,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfHst_Mc.btn_listDown_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfHst_Mc.fc_mcp_HfHstListDownChgCol(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_HfHstListDownBtnReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfHst_Mc.btn_listDown_mc;
}
function fc_btn_HfHstListDownBtnReleaseHdlr()
{
   _root.tsw_inp = null;
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfHst_Mc.btn_listDown_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_HfHstUpdBtn();
   fc_com_HfHstUpdSts();
}
function fc_btn_HfHstBackBtnPressHdlr()
{
   MFExt.command(_root.BID_BTHF_BACK,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfHst_Mc.btn_back_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfHst_Mc.fc_mcp_HfHstBackChgCol(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_HfHstBackBtnReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfHst_Mc.btn_back_mc;
}
function fc_btn_HfHstBackBtnReleaseHdlr()
{
   _root.tsw_inp = null;
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfHst_Mc.btn_back_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_HfHstUpdBtn();
   fc_com_HfHstUpdSts();
}
function fc_btn_HfpSrcBarPressHdlr()
{
   MFExt.command(BID_BTHF_SCROLLBAR);
}
