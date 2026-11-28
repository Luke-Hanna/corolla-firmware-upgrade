function fc_btn_HfPblList1BtnPressHdlr()
{
   MFExt.command(_root.BID_BTHF_SPDDIALLST1,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfPbl_Mc.tab_spdDialList_mc.ArrayListBtn[0].mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfPbl_Mc.tab_spdDialList_mc.apiArrayListBtn(0,_global.nBtnPress);
   _root.All_HfPbl_Mc.tab_spdDialList_mc.ArrayListBtn[0].mc.list_txt.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_HfPblList1BtnReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfPbl_Mc.tab_spdDialList_mc.ArrayListBtn[0].mc;
}
function fc_btn_HfPblList1BtnReleaseHdlr()
{
   _root.tsw_inp = null;
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfPbl_Mc.tab_spdDialList_mc.ArrayListBtn[0].mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_HfPblUpdBtn();
   fc_com_HfPblUpdSts();
}
function fc_btn_HfPblList2BtnPressHdlr()
{
   MFExt.command(_root.BID_BTHF_SPDDIALLST2,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfPbl_Mc.tab_spdDialList_mc.ArrayListBtn[1].mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfPbl_Mc.tab_spdDialList_mc.apiArrayListBtn(1,_global.nBtnPress);
   _root.All_HfPbl_Mc.tab_spdDialList_mc.ArrayListBtn[1].mc.list_txt.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_HfPblList2BtnReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfPbl_Mc.tab_spdDialList_mc.ArrayListBtn[1].mc;
}
function fc_btn_HfPblList2BtnReleaseHdlr()
{
   _root.tsw_inp = null;
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfPbl_Mc.tab_spdDialList_mc.ArrayListBtn[1].mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_HfPblUpdBtn();
   fc_com_HfPblUpdSts();
}
function fc_btn_HfPblList3BtnPressHdlr()
{
   MFExt.command(_root.BID_BTHF_SPDDIALLST3,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfPbl_Mc.tab_spdDialList_mc.ArrayListBtn[2].mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfPbl_Mc.tab_spdDialList_mc.apiArrayListBtn(2,_global.nBtnPress);
   _root.All_HfPbl_Mc.tab_spdDialList_mc.ArrayListBtn[2].mc.list_txt.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_HfPblList3BtnReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfPbl_Mc.tab_spdDialList_mc.ArrayListBtn[2].mc;
}
function fc_btn_HfPblList3BtnReleaseHdlr()
{
   _root.tsw_inp = null;
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfPbl_Mc.tab_spdDialList_mc.ArrayListBtn[2].mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_HfPblUpdBtn();
   fc_com_HfPblUpdSts();
}
function fc_btn_HfPblList4BtnPressHdlr()
{
   MFExt.command(_root.BID_BTHF_SPDDIALLST4,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfPbl_Mc.tab_spdDialList_mc.ArrayListBtn[3].mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfPbl_Mc.tab_spdDialList_mc.apiArrayListBtn(3,_global.nBtnPress);
   _root.All_HfPbl_Mc.tab_spdDialList_mc.ArrayListBtn[3].mc.list_txt.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_HfPblList4BtnReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfPbl_Mc.tab_spdDialList_mc.ArrayListBtn[3].mc;
}
function fc_btn_HfPblList4BtnReleaseHdlr()
{
   _root.tsw_inp = null;
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfPbl_Mc.tab_spdDialList_mc.ArrayListBtn[3].mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_HfPblUpdBtn();
   fc_com_HfPblUpdSts();
}
function fc_btn_HfPblList5BtnPressHdlr()
{
   MFExt.command(_root.BID_BTHF_SPDDIALLST5,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfPbl_Mc.tab_spdDialList_mc.ArrayListBtn[4].mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfPbl_Mc.tab_spdDialList_mc.apiArrayListBtn(4,_global.nBtnPress);
   _root.All_HfPbl_Mc.tab_spdDialList_mc.ArrayListBtn[4].mc.list_txt.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_HfPblList5BtnReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfPbl_Mc.tab_spdDialList_mc.ArrayListBtn[4].mc;
}
function fc_btn_HfPblList5BtnReleaseHdlr()
{
   _root.tsw_inp = null;
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfPbl_Mc.tab_spdDialList_mc.ArrayListBtn[4].mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_HfPblUpdBtn();
   fc_com_HfPblUpdSts();
}
function fc_btn_HfPblBackBtnPressHdlr()
{
   MFExt.command(_root.BID_BTHF_BACK,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfPbl_Mc.btn_back_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfPbl_Mc.fc_mcp_HfpBackChgCol(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_HfPblBackBtnReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfPbl_Mc.btn_back_mc;
}
function fc_btn_HfPblBackBtnReleaseHdlr()
{
   _root.tsw_inp = null;
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfPbl_Mc.btn_back_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_HfPblUpdBtn();
   fc_com_HfPblUpdSts();
}
function fc_btn_HfPblListUpBtnPressHdlr()
{
   MFExt.command(_root.BID_BTHF_LSTUP,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfPbl_Mc.btn_listUp_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfPbl_Mc.fc_mcp_HfpListUpChgCol(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_HfPblListUpBtnReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfPbl_Mc.btn_listUp_mc;
}
function fc_btn_HfPblListUpBtnReleaseHdlr()
{
   _root.tsw_inp = null;
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfPbl_Mc.btn_listUp_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_HfPblUpdBtn();
   fc_com_HfPblUpdSts();
}
function fc_btn_HfPblListDownBtnPressHdlr()
{
   MFExt.command(_root.BID_BTHF_LSTDOWN,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfPbl_Mc.btn_listDown_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfPbl_Mc.fc_mcp_HfpListDownChgCol(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_HfPblListDownBtnReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfPbl_Mc.btn_listDown_mc;
}
function fc_btn_HfPblListDownBtnReleaseHdlr()
{
   _root.tsw_inp = null;
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfPbl_Mc.btn_listDown_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_HfPblUpdBtn();
   fc_com_HfPblUpdSts();
}
function fc_btn_HfPblBtnPressHdlr()
{
   MFExt.command(_root.BID_BTHF_SPDDIAL,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfPbl_Mc.tab_btn_mc.btn_speedDial_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfPbl_Mc.tab_btn_mc.btn_speedDial_mc.gotoAndStop(_global.nBtnPress);
   _root.All_HfPbl_Mc.tab_btn_mc.btn_speedDial_mc.btn_text1.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_HfPblBtnReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfPbl_Mc.tab_btn_mc.btn_speedDial_mc;
}
function fc_btn_HfPblBtnReleaseHdlr()
{
   _root.tsw_inp = null;
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfPbl_Mc.tab_btn_mc.btn_speedDial_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_HfPblUpdBtn();
   fc_com_HfPblUpdSts();
}
function fc_btn_HfPblPheBkBtnPressHdlr()
{
   MFExt.command(_root.BID_BTHF_PHOTOBOOK,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfPbl_Mc.tab_btn_mc.btn_phoneBook_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfPbl_Mc.tab_btn_mc.btn_phoneBook_mc.gotoAndStop(_global.nBtnPress);
   _root.All_HfPbl_Mc.tab_btn_mc.btn_phoneBook_mc.btn_text1.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_HfPblPheBkBtnReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfPbl_Mc.tab_btn_mc.btn_phoneBook_mc;
}
function fc_btn_HfPblPheBkBtnReleaseHdlr()
{
   _root.tsw_inp = null;
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfPbl_Mc.tab_btn_mc.btn_phoneBook_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_HfPblUpdBtn();
   fc_com_HfPblUpdSts();
}
function fc_btn_HfPblOutGoCallBtnPressHdlr()
{
   MFExt.command(_root.BID_BTHF_OUTGOINGCALLS,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfPbl_Mc.tab_btn_mc.btn_outGoingCall_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfPbl_Mc.tab_btn_mc.btn_outGoingCall_mc.gotoAndStop(_global.nBtnPress);
   _root.All_HfPbl_Mc.tab_btn_mc.btn_outGoingCall_mc.btn_text1.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_HfPblOutGoCallBtnReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfPbl_Mc.tab_btn_mc.btn_outGoingCall_mc;
}
function fc_btn_HfPblOutGoCallBtnReleaseHdlr()
{
   _root.tsw_inp = null;
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfPbl_Mc.tab_btn_mc.btn_outGoingCall_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_HfPblUpdBtn();
   fc_com_HfPblUpdSts();
}
function fc_btn_HfPblInComCallBtnPressHdlr()
{
   MFExt.command(_root.BID_BTHF_INCOMINGCALLS,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfPbl_Mc.tab_btn_mc.btn_inComingCall_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfPbl_Mc.tab_btn_mc.btn_inComingCall_mc.gotoAndStop(_global.nBtnPress);
   _root.All_HfPbl_Mc.tab_btn_mc.btn_inComingCall_mc.btn_text1.textColor = N_TXTCOLOR_BLACK;
   if(Number(bf_sts_com.STUP_COM_DSPLNG) == M_SET_LNG_POL)
   {
      _root.All_HfPbl_Mc.tab_btn_mc.btn_inComingCall_mc.mullan_mc.gotoAndStop(2);
   }
   else
   {
      _root.All_HfPbl_Mc.tab_btn_mc.btn_inComingCall_mc.mullan_mc.gotoAndStop(1);
   }
   _root.startBtnInterval(this,"fc_btn_HfPblInComCallBtnReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfPbl_Mc.tab_btn_mc.btn_inComingCall_mc;
}
function fc_btn_HfPblInComCallBtnReleaseHdlr()
{
   _root.tsw_inp = null;
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfPbl_Mc.tab_btn_mc.btn_inComingCall_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_HfPblUpdBtn();
   fc_com_HfPblUpdSts();
}
function fc_btn_HfPblDeletAllBtnPressHdlr()
{
   MFExt.command(_root.BID_BTHF_DELCALL,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfPbl_Mc.btn_deleteAll_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfPbl_Mc.btn_deleteAll_mc.gotoAndStop(_global.nBtnPress);
   _root.All_HfPbl_Mc.btn_deleteAll_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_HfPblDeletAllBtnReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfPbl_Mc.btn_deleteAll_mc;
}
function fc_btn_HfPblDeletAllBtnReleaseHdlr()
{
   _root.tsw_inp = null;
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfPbl_Mc.btn_deleteAll_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_HfPblUpdBtn();
   fc_com_HfPblUpdSts();
}
function fc_btn_HfPblSrhUpBtnPressHdlr()
{
   MFExt.command(_root.BID_BTHF_SRHUP,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfPbl_Mc.btn_srhUp_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfPbl_Mc.btn_srhUp_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_HfPblSrhUpBtnReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfPbl_Mc.btn_srhUp_mc;
}
function fc_btn_HfPblSrhUpBtnReleaseHdlr()
{
   _root.tsw_inp = null;
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfPbl_Mc.btn_srhUp_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_HfPblUpdBtn();
   fc_com_HfPblUpdSts();
}
function fc_btn_HfPblSrhDnBtnPressHdlr()
{
   MFExt.command(_root.BID_BTHF_SRHDOWN,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfPbl_Mc.btn_srhDown_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfPbl_Mc.btn_srhDown_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_HfPblSrhDnBtnReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfPbl_Mc.btn_srhDown_mc;
}
function fc_btn_HfPblSrhDnBtnReleaseHdlr()
{
   _root.tsw_inp = null;
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfPbl_Mc.btn_srhDown_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_HfPblUpdBtn();
   fc_com_HfPblUpdSts();
}
function fc_btn_HfpDataTransferBtnPressHdlr()
{
   MFExt.command(_root.BID_BTHF_DATATRANSFER,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfPbl_Mc.btn_dataTransfer_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfPbl_Mc.btn_dataTransfer_mc.gotoAndStop(_global.nBtnPress);
   _root.All_HfPbl_Mc.btn_dataTransfer_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_HfpDataTransferBtnReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfPbl_Mc.btn_dataTransfer_mc;
}
function fc_btn_HfpDataTransferBtnReleaseHdlr()
{
   _root.tsw_inp = null;
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfPbl_Mc.btn_dataTransfer_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_HfPblUpdBtn();
   fc_com_HfPblUpdSts();
}
function fc_btn_HfpSrcBarPressHdlr()
{
   MFExt.command(BID_BTHF_SCROLLBAR);
}
function fc_btn_HfPblDtl1BtnPressHdlr()
{
   MFExt.command(_root.BID_BTHF_TELTYP1,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfPbl_Mc.tab_spdDialList4_mc.btn_list1_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfPbl_Mc.tab_spdDialList4_mc.btn_list1_mc.gotoAndStop(_global.nBtnPress);
   _root.All_HfPbl_Mc.tab_spdDialList4_mc.btn_list1_mc.list_txt.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_HfPblDtl1BtnReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfPbl_Mc.tab_spdDialList4_mc.btn_list1_mc;
}
function fc_btn_HfPblDtl1BtnReleaseHdlr()
{
   _root.tsw_inp = null;
   _root.RlsFlg = ON;
   if(_root.All_HfPbl_Mc.tab_spdDialList4_mc.btn_list1_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfPbl_Mc.tab_spdDialList4_mc.btn_list1_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_HfPblUpdBtn();
   fc_com_HfPblUpdSts();
}
function fc_btn_HfPblDtl2BtnPressHdlr()
{
   MFExt.command(_root.BID_BTHF_TELTYP2,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfPbl_Mc.tab_spdDialList4_mc.btn_list2_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfPbl_Mc.tab_spdDialList4_mc.btn_list2_mc.gotoAndStop(_global.nBtnPress);
   _root.All_HfPbl_Mc.tab_spdDialList4_mc.btn_list2_mc.list_txt.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_HfPblDtl2BtnReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfPbl_Mc.tab_spdDialList4_mc.btn_list2_mc;
}
function fc_btn_HfPblDtl2BtnReleaseHdlr()
{
   _root.tsw_inp = null;
   _root.RlsFlg = ON;
   if(_root.All_HfPbl_Mc.tab_spdDialList4_mc.btn_list2_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfPblUpdBtn();
   fc_com_HfPblUpdSts();
}
function fc_btn_HfPblDtl3BtnPressHdlr()
{
   MFExt.command(_root.BID_BTHF_TELTYP3,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfPbl_Mc.tab_spdDialList4_mc.btn_list3_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfPbl_Mc.tab_spdDialList4_mc.btn_list3_mc.gotoAndStop(_global.nBtnPress);
   _root.All_HfPbl_Mc.tab_spdDialList4_mc.btn_list3_mc.list_txt.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_HfPblDtl3BtnReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfPbl_Mc.tab_spdDialList4_mc.btn_list3_mc;
}
function fc_btn_HfPblDtl3BtnReleaseHdlr()
{
   _root.tsw_inp = null;
   _root.RlsFlg = ON;
   if(_root.All_HfPbl_Mc.tab_spdDialList4_mc.btn_list3_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfPblUpdBtn();
   fc_com_HfPblUpdSts();
}
function fc_btn_HfPblDtl4BtnPressHdlr()
{
   MFExt.command(_root.BID_BTHF_TELTYP4,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfPbl_Mc.tab_spdDialList4_mc.btn_list4_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfPbl_Mc.tab_spdDialList4_mc.btn_list4_mc.gotoAndStop(_global.nBtnPress);
   _root.All_HfPbl_Mc.tab_spdDialList4_mc.btn_list4_mc.list_txt.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_HfPblDtl4BtnReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfPbl_Mc.tab_spdDialList4_mc.btn_list4_mc;
}
function fc_btn_HfPblDtl4BtnReleaseHdlr()
{
   _root.tsw_inp = null;
   _root.RlsFlg = ON;
   if(_root.All_HfPbl_Mc.tab_spdDialList4_mc.btn_list4_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfPblUpdBtn();
   fc_com_HfPblUpdSts();
}
