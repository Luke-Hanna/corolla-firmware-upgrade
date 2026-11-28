function fc_btn_HfpDbsBckPressHdlr()
{
   MFExt.command(BID_BTHFDBS_BACK);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfDbs_Mc.btn_back_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfDbs_Mc.btn_back_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_HfpDbsBckReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfDbs_Mc.btn_back_mc;
}
function fc_btn_HfpDbsBckReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfDbs_Mc.btn_back_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_HfDbsUpdBtn();
   fc_com_HfDbsUpdSts();
}
function fc_btn_HfpDbsPhOnPressHdlr()
{
   MFExt.command(BID_BTHFDBS_PHON,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfDbs_Mc.btn_phoneOn_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfDbs_Mc.btn_phoneOn_mc.gotoAndStop(_global.nBtnPress);
   _root.All_HfDbs_Mc.btn_phoneOn_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_HfpDbsPhOnReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfDbs_Mc.btn_phoneOn_mc;
}
function fc_btn_HfpDbsPhOnReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfDbs_Mc.btn_phoneOn_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_HfDbsUpdBtn();
   fc_com_HfDbsUpdSts();
}
function fc_btn_HfpDbsPhOffPressHdlr()
{
   MFExt.command(BID_BTHFDBS_PHOFF,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfDbs_Mc.btn_phoneOff_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfDbs_Mc.btn_phoneOff_mc.gotoAndStop(_global.nBtnPress);
   _root.All_HfDbs_Mc.btn_phoneOff_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_HfpDbsPhOffReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfDbs_Mc.btn_phoneOff_mc;
}
function fc_btn_HfpDbsPhOffReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfDbs_Mc.btn_phoneOff_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_HfDbsUpdBtn();
   fc_com_HfDbsUpdSts();
}
function fc_btn_HfpDbsPlaOnPressHdlr()
{
   MFExt.command(BID_BTHFDBS_PLAON,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfDbs_Mc.btn_playerOn_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfDbs_Mc.btn_playerOn_mc.gotoAndStop(_global.nBtnPress);
   _root.All_HfDbs_Mc.btn_playerOn_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_HfpDbsPlaOnReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfDbs_Mc.btn_playerOn_mc;
}
function fc_btn_HfpDbsPlaOnReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfDbs_Mc.btn_playerOn_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_HfDbsUpdBtn();
   fc_com_HfDbsUpdSts();
}
function fc_btn_HfpDbsPlaOffPressHdlr()
{
   MFExt.command(BID_BTHFDBS_PLAOFF,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfDbs_Mc.btn_playerOff_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfDbs_Mc.btn_playerOff_mc.gotoAndStop(_global.nBtnPress);
   _root.All_HfDbs_Mc.btn_playerOff_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_HfpDbsPlaOffReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfDbs_Mc.btn_playerOff_mc;
}
function fc_btn_HfpDbsPlaOffReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfDbs_Mc.btn_playerOff_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_HfDbsUpdBtn();
   fc_com_HfDbsUpdSts();
}
function fc_btn_HfpDbsDefaultPressHdlr()
{
   MFExt.command(BID_BTHFDBS_INITIALIZE,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfDbs_Mc.btn_default_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfDbs_Mc.btn_default_mc.gotoAndStop(_global.nBtnPress);
   _root.All_HfDbs_Mc.btn_default_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_HfpDbsDefaultReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfDbs_Mc.btn_default_mc;
}
function fc_btn_HfpDbsDefaultReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfDbs_Mc.btn_default_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_HfDbsUpdBtn();
   fc_com_HfDbsUpdSts();
}
