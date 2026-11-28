function fc_btn_HfpSetBckPressHdlr()
{
   MFExt.command(BID_MAILREADSET_BACK);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfmVol_Mc.btn_back_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfmVol_Mc.btn_back_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_HfpSetBckReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfmVol_Mc.btn_back_mc;
}
function fc_btn_HfpSetBckReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfmVol_Mc.btn_back_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfmVolUpdBtn();
   fc_com_HfmVolUpdSts();
}
function fc_btn_HfmVolOnPressHdlr()
{
   MFExt.command(BID_MAILREADSET_VOISETON,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfmVol_Mc.btn_on_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfmVol_Mc.btn_on_mc.gotoAndStop(_global.nBtnPress);
   _root.All_HfmVol_Mc.btn_on_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_HfmVolOnReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfmVol_Mc.btn_on_mc;
}
function fc_btn_HfmVolOnReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfmVol_Mc.btn_on_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfmVolUpdBtn();
   fc_com_HfmVolUpdSts();
}
function fc_btn_HfmVolOffPressHdlr()
{
   MFExt.command(BID_MAILREADSET_VOISETOFF,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfmVol_Mc.btn_off_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfmVol_Mc.btn_off_mc.gotoAndStop(_global.nBtnPress);
   _root.All_HfmVol_Mc.btn_off_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_HfmVolOffReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfmVol_Mc.btn_off_mc;
}
function fc_btn_HfmVolOffReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfmVol_Mc.btn_off_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfmVolUpdBtn();
   fc_com_HfmVolUpdSts();
}
function fc_btn_HfmVolMinPressHdlr()
{
   MFExt.command(BID_MAILREADSET_MESVOLDWN,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfmVol_Mc.btn_VolMin_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfmVol_Mc.btn_VolMin_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_HfmVolMinReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfmVol_Mc.btn_VolMin_mc;
}
function fc_btn_HfmVolMinReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfmVol_Mc.btn_VolMin_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfmVolUpdBtn();
   fc_com_HfmVolUpdSts();
}
function fc_btn_HfmVolPlusPressHdlr()
{
   MFExt.command(BID_MAILREADSET_MESVOLUP);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfmVol_Mc.btn_VolPlus_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfmVol_Mc.btn_VolPlus_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_HfmVolPlusReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfmVol_Mc.btn_VolPlus_mc;
}
function fc_btn_HfmVolPlusReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfmVol_Mc.btn_VolPlus_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfmVolUpdBtn();
   fc_com_HfmVolUpdSts();
}
function fc_btn_HfmVolBckPressHdlr()
{
   MFExt.command(BID_MAILREADSET_READVOLDWN,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfmVol_Mc.btn_bck_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfmVol_Mc.btn_bck_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_HfmVolBckReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfmVol_Mc.btn_bck_mc;
}
function fc_btn_HfmVolBckReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfmVol_Mc.btn_bck_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfmVolUpdBtn();
   fc_com_HfmVolUpdSts();
}
function fc_btn_HfmVolNxtPressHdlr()
{
   MFExt.command(BID_MAILREADSET_READVOLUP,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfmVol_Mc.btn_nxt_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfmVol_Mc.btn_nxt_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_HfmVolNxtReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfmVol_Mc.btn_nxt_mc;
}
function fc_btn_HfmVolNxtReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfmVol_Mc.btn_nxt_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfmVolUpdBtn();
   fc_com_HfmVolUpdSts();
}
function fc_btn_HfmVolDfltPressHdlr()
{
   MFExt.command(BID_MAILREADSET_DEFAULT);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfmVol_Mc.btn_default_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfmVol_Mc.btn_default_mc.gotoAndStop(_global.nBtnPress);
   _root.All_HfmVol_Mc.btn_default_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_HfmVolDfltReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfmVol_Mc.btn_default_mc;
}
function fc_btn_HfmVolDfltReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.All_HfmVol_Mc.btn_default_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_HfmVolUpdBtn();
   fc_com_HfmVolUpdSts();
}
