function fc_btn_AgrBckPressHdlr()
{
   MFExt.command(BID_AGREE_RETURN);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Agree_All_Mc.btn_back_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Agree_All_Mc.btn_back_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_AgrBckReleaseHdlr",null);
   _root.tsw_inp = _root.Agree_All_Mc.btn_back_mc;
}
function fc_btn_AgrBckReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Agree_All_Mc.btn_back_mc.tdn == ON)
   {
      return undefined;
   }
   switch(nCurrentMode)
   {
      case N_MODE_AGRLNA:
         fc_com_AgrLnaUpdSts();
         break;
      case N_MODE_AGRLE1:
         fc_com_AgrLe1UpdSts();
         break;
      case N_MODE_AGRLE2:
         fc_com_AgrLe2UpdSts();
      default:
         return;
   }
}
function fc_btn_AgrLngSelPressHdlr()
{
   MFExt.command(BID_AGREE_LANGUAGE);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Agree_All_Mc.btn_language_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Agree_All_Mc.btn_language_mc.gotoAndStop(_global.nBtnPress);
   _root.Agree_All_Mc.btn_language_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_AgrLngSelReleaseHdlr",null);
   _root.tsw_inp = _root.Agree_All_Mc.btn_language_mc;
}
function fc_btn_AgrLngSelReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Agree_All_Mc.btn_language_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_AgrTopUpdSts();
}
function fc_btn_AgrAgrPressHdlr()
{
   MFExt.command(BID_AGREE_AGREE);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Agree_All_Mc.btn_iagree_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Agree_All_Mc.btn_iagree_mc.gotoAndStop(_global.nBtnPress);
   _root.Agree_All_Mc.btn_iagree_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_AgrAgrReleaseHdlr",null);
   _root.tsw_inp = _root.Agree_All_Mc.btn_iagree_mc;
}
function fc_btn_AgrAgrReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Agree_All_Mc.btn_iagree_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_AgrTopUpdSts();
}
function fc_btn_AgrPupPressHdlr()
{
   MFExt.command(BID_AGREE_LIST_UP);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Agree_All_Mc.btn_up_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Agree_All_Mc.btn_up_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_AgrPupReleaseHdlr",null);
   _root.tsw_inp = _root.Agree_All_Mc.btn_up_mc;
}
function fc_btn_AgrPupReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Agree_All_Mc.btn_up_mc.tdn == ON)
   {
      return undefined;
   }
   switch(nCurrentMode)
   {
      case N_MODE_AGRLNA:
         fc_com_AgrLnaUpdSts();
         return;
      case N_MODE_AGRLE1:
         fc_com_AgrLe1UpdSts();
         return;
      case N_MODE_AGRLE2:
         fc_com_AgrLe2UpdSts();
         return;
      default:
         return;
   }
}
function fc_btn_AgrPdnPressHdlr()
{
   MFExt.command(BID_AGREE_LIST_DOWN);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Agree_All_Mc.btn_dn_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Agree_All_Mc.btn_dn_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_AgrPdnReleaseHdlr",null);
   _root.tsw_inp = _root.Agree_All_Mc.btn_dn_mc;
}
function fc_btn_AgrPdnReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Agree_All_Mc.btn_dn_mc.tdn == ON)
   {
      return undefined;
   }
   switch(nCurrentMode)
   {
      case N_MODE_AGRLNA:
         fc_com_AgrLnaUpdSts();
         return;
      case N_MODE_AGRLE1:
         fc_com_AgrLe1UpdSts();
         return;
      case N_MODE_AGRLE2:
         fc_com_AgrLe2UpdSts();
         return;
      default:
         return;
   }
}
function fc_btn_AgrLng1PressHdlr()
{
   MFExt.command(BID_AGREE_LANGUAGE_SEL_1);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Agree_All_Mc.btn_language1_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Agree_All_Mc.btn_language1_mc.gotoAndStop(_global.nBtnPress);
   _root.Agree_All_Mc.btn_language1_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_AgrLng1ReleaseHdlr",null);
   _root.tsw_inp = _root.Agree_All_Mc.btn_language1_mc;
}
function fc_btn_AgrLng1ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Agree_All_Mc.btn_language1_mc.tdn == ON)
   {
      return undefined;
   }
   switch(nCurrentMode)
   {
      case N_MODE_AGRLNA:
         fc_com_AgrLnaUpdSts();
         return;
      case N_MODE_AGRLE1:
         fc_com_AgrLe1UpdSts();
         return;
      case N_MODE_AGRLE2:
         fc_com_AgrLe2UpdSts();
         return;
      default:
         return;
   }
}
function fc_btn_AgrLng2PressHdlr()
{
   MFExt.command(BID_AGREE_LANGUAGE_SEL_2);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Agree_All_Mc.btn_language2_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Agree_All_Mc.btn_language2_mc.gotoAndStop(_global.nBtnPress);
   _root.Agree_All_Mc.btn_language2_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_AgrLng2ReleaseHdlr",null);
   _root.tsw_inp = _root.Agree_All_Mc.btn_language2_mc;
}
function fc_btn_AgrLng2ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Agree_All_Mc.btn_language2_mc.tdn == ON)
   {
      return undefined;
   }
   switch(nCurrentMode)
   {
      case N_MODE_AGRLNA:
         fc_com_AgrLnaUpdSts();
         return;
      case N_MODE_AGRLE1:
         fc_com_AgrLe1UpdSts();
         return;
      case N_MODE_AGRLE2:
         fc_com_AgrLe2UpdSts();
         return;
      default:
         return;
   }
}
function fc_btn_AgrLng3PressHdlr()
{
   MFExt.command(BID_AGREE_LANGUAGE_SEL_3);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Agree_All_Mc.btn_language3_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Agree_All_Mc.btn_language3_mc.gotoAndStop(_global.nBtnPress);
   _root.Agree_All_Mc.btn_language3_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_AgrLng3ReleaseHdlr",null);
   _root.tsw_inp = _root.Agree_All_Mc.btn_language3_mc;
}
function fc_btn_AgrLng3ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Agree_All_Mc.btn_language3_mc.tdn == ON)
   {
      return undefined;
   }
   switch(nCurrentMode)
   {
      case N_MODE_AGRLNA:
         fc_com_AgrLnaUpdSts();
         return;
      case N_MODE_AGRLE1:
         fc_com_AgrLe1UpdSts();
         return;
      case N_MODE_AGRLE2:
         fc_com_AgrLe2UpdSts();
         return;
      default:
         return;
   }
}
function fc_btn_AgrLng4PressHdlr()
{
   MFExt.command(BID_AGREE_LANGUAGE_SEL_4);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Agree_All_Mc.btn_language4_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Agree_All_Mc.btn_language4_mc.gotoAndStop(_global.nBtnPress);
   _root.Agree_All_Mc.btn_language4_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_AgrLng4ReleaseHdlr",null);
   _root.tsw_inp = _root.Agree_All_Mc.btn_language4_mc;
}
function fc_btn_AgrLng4ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Agree_All_Mc.btn_language4_mc.tdn == ON)
   {
      return undefined;
   }
   switch(nCurrentMode)
   {
      case N_MODE_AGRLNA:
         fc_com_AgrLnaUpdSts();
         return;
      case N_MODE_AGRLE1:
         fc_com_AgrLe1UpdSts();
         return;
      case N_MODE_AGRLE2:
         fc_com_AgrLe2UpdSts();
         return;
      default:
         return;
   }
}
function fc_btn_AgrLng5PressHdlr()
{
   MFExt.command(BID_AGREE_LANGUAGE_SEL_5);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Agree_All_Mc.btn_language5_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Agree_All_Mc.btn_language5_mc.gotoAndStop(_global.nBtnPress);
   _root.Agree_All_Mc.btn_language5_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_AgrLng5ReleaseHdlr",null);
   _root.tsw_inp = _root.Agree_All_Mc.btn_language5_mc;
}
function fc_btn_AgrLng5ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Agree_All_Mc.btn_language5_mc.tdn == ON)
   {
      return undefined;
   }
   switch(nCurrentMode)
   {
      case N_MODE_AGRLNA:
         fc_com_AgrLnaUpdSts();
         return;
      case N_MODE_AGRLE1:
         fc_com_AgrLe1UpdSts();
         return;
      case N_MODE_AGRLE2:
         fc_com_AgrLe2UpdSts();
         return;
      default:
         return;
   }
}
function fc_btn_AgrLng6PressHdlr()
{
   MFExt.command(BID_AGREE_LANGUAGE_SEL_6);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Agree_All_Mc.btn_language6_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Agree_All_Mc.btn_language6_mc.gotoAndStop(_global.nBtnPress);
   _root.Agree_All_Mc.btn_language6_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_AgrLng6ReleaseHdlr",null);
   _root.tsw_inp = _root.Agree_All_Mc.btn_language6_mc;
}
function fc_btn_AgrLng6ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Agree_All_Mc.btn_language6_mc.tdn == ON)
   {
      return undefined;
   }
   switch(nCurrentMode)
   {
      case N_MODE_AGRLNA:
         fc_com_AgrLnaUpdSts();
         return;
      case N_MODE_AGRLE1:
         fc_com_AgrLe1UpdSts();
         return;
      case N_MODE_AGRLE2:
         fc_com_AgrLe2UpdSts();
         return;
      default:
         return;
   }
}
function fc_btn_AgrLng7PressHdlr()
{
   MFExt.command(BID_AGREE_LANGUAGE_SEL_7);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Agree_All_Mc.btn_language7_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Agree_All_Mc.btn_language7_mc.gotoAndStop(_global.nBtnPress);
   _root.Agree_All_Mc.btn_language7_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_AgrLng7ReleaseHdlr",null);
   _root.tsw_inp = _root.Agree_All_Mc.btn_language7_mc;
}
function fc_btn_AgrLng7ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Agree_All_Mc.btn_language7_mc.tdn == ON)
   {
      return undefined;
   }
   switch(nCurrentMode)
   {
      case N_MODE_AGRLNA:
         fc_com_AgrLnaUpdSts();
         return;
      case N_MODE_AGRLE1:
         fc_com_AgrLe1UpdSts();
         return;
      case N_MODE_AGRLE2:
         fc_com_AgrLe2UpdSts();
         return;
      default:
         return;
   }
}
function fc_btn_AgrLng8PressHdlr()
{
   MFExt.command(BID_AGREE_LANGUAGE_SEL_8);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Agree_All_Mc.btn_language8_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Agree_All_Mc.btn_language8_mc.gotoAndStop(_global.nBtnPress);
   _root.Agree_All_Mc.btn_language8_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_AgrLng8ReleaseHdlr",null);
   _root.tsw_inp = _root.Agree_All_Mc.btn_language8_mc;
}
function fc_btn_AgrLng8ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Agree_All_Mc.btn_language8_mc.tdn == ON)
   {
      return undefined;
   }
   switch(nCurrentMode)
   {
      case N_MODE_AGRLNA:
         fc_com_AgrLnaUpdSts();
         return;
      case N_MODE_AGRLE1:
         fc_com_AgrLe1UpdSts();
         return;
      case N_MODE_AGRLE2:
         fc_com_AgrLe2UpdSts();
         return;
      default:
         return;
   }
}
function fc_btn_AgrLng9PressHdlr()
{
   MFExt.command(BID_AGREE_LANGUAGE_SEL_9);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Agree_All_Mc.btn_language9_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Agree_All_Mc.btn_language9_mc.gotoAndStop(_global.nBtnPress);
   _root.Agree_All_Mc.btn_language9_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_AgrLng9ReleaseHdlr",null);
   _root.tsw_inp = _root.Agree_All_Mc.btn_language9_mc;
}
function fc_btn_AgrLng9ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Agree_All_Mc.btn_language9_mc.tdn == ON)
   {
      return undefined;
   }
   switch(nCurrentMode)
   {
      case N_MODE_AGRLNA:
         fc_com_AgrLnaUpdSts();
         return;
      case N_MODE_AGRLE1:
         fc_com_AgrLe1UpdSts();
         return;
      case N_MODE_AGRLE2:
         fc_com_AgrLe2UpdSts();
         return;
      default:
         return;
   }
}
function fc_btn_AgrLng10PressHdlr()
{
   MFExt.command(BID_AGREE_LANGUAGE_SEL_10);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Agree_All_Mc.btn_language10_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Agree_All_Mc.btn_language10_mc.gotoAndStop(_global.nBtnPress);
   _root.Agree_All_Mc.btn_language10_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_AgrLng10ReleaseHdlr",null);
   _root.tsw_inp = _root.Agree_All_Mc.btn_language10_mc;
}
function fc_btn_AgrLng10ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Agree_All_Mc.btn_language10_mc.tdn == ON)
   {
      return undefined;
   }
   switch(nCurrentMode)
   {
      case N_MODE_AGRLNA:
         fc_com_AgrLnaUpdSts();
         return;
      case N_MODE_AGRLE1:
         fc_com_AgrLe1UpdSts();
         return;
      case N_MODE_AGRLE2:
         fc_com_AgrLe2UpdSts();
         return;
      default:
         return;
   }
}
function fc_btn_AgrOkPressHdlr()
{
   MFExt.command(BID_AGREE_SD_OK);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Agree_All_Mc.btn_ok_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Agree_All_Mc.btn_ok_mc.gotoAndStop(_global.nBtnPress);
   _root.Agree_All_Mc.btn_ok_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_AgrOkReleaseHdlr",null);
   _root.tsw_inp = _root.Agree_All_Mc.btn_ok_mc;
}
function fc_btn_AgrOkReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Agree_All_Mc.btn_ok_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_AgrSdeUpdSts();
}
function fc_btn_AgrNoDspPressHdlr()
{
   MFExt.command(BID_AGREE_SD_NODSP);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Agree_All_Mc.btn_nodsp_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Agree_All_Mc.btn_nodsp_mc.gotoAndStop(_global.nBtnPress);
   _root.Agree_All_Mc.btn_nodsp_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_AgrNoDspReleaseHdlr",null);
   _root.tsw_inp = _root.Agree_All_Mc.btn_nodsp_mc;
}
function fc_btn_AgrNoDspReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Agree_All_Mc.btn_nodsp_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_AgrSdeUpdSts();
}
function fc_btn_AgrLstSbrPressHdlr()
{
   MFExt.command(BID_AGREE_SCROLL_BAR);
}
