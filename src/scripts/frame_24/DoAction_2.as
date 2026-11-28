function fc_btn_IpdSetRptOnPressHdlr()
{
   MFExt.command(BID_IPDSET_REPEATON);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.iPod_Setting_Mc.btn_repeatOn_mc.tdn == ON)
   {
      return undefined;
   }
   _root.iPod_Setting_Mc.btn_repeatOn_mc.gotoAndStop(_global.nBtnPress);
   _root.iPod_Setting_Mc.btn_repeatOn_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_IpdSetRptOnReleaseHdlr",null);
   _root.tsw_inp = _root.iPod_Setting_Mc.btn_repeatOn_mc;
}
function fc_btn_IpdSetRptOnReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.iPod_Setting_Mc.btn_repeatOn_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_IpdSetUpdSts();
}
function fc_btn_IpdSetRptOffPressHdlr()
{
   MFExt.command(BID_IPDSET_REPEATOFF);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.iPod_Setting_Mc.btn_repeatOff_mc.tdn == ON)
   {
      return undefined;
   }
   _root.iPod_Setting_Mc.btn_repeatOff_mc.gotoAndStop(_global.nBtnPress);
   _root.iPod_Setting_Mc.btn_repeatOff_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_IpdSetRptOffReleaseHdlr",null);
   _root.tsw_inp = _root.iPod_Setting_Mc.btn_repeatOff_mc;
}
function fc_btn_IpdSetRptOffReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.iPod_Setting_Mc.btn_repeatOff_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_IpdSetUpdSts();
}
function fc_btn_IpdSetShlAbmPressHdlr()
{
   MFExt.command(BID_IPDSET_SHULLFEALBUM);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.iPod_Setting_Mc.btn_shufAlbum_mc.tdn == ON)
   {
      return undefined;
   }
   _root.iPod_Setting_Mc.btn_shufAlbum_mc.gotoAndStop(_global.nBtnPress);
   _root.iPod_Setting_Mc.btn_shufAlbum_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_IpdSetShlAbmReleaseHdlr",null);
   _root.tsw_inp = _root.iPod_Setting_Mc.btn_shufAlbum_mc;
}
function fc_btn_IpdSetShlAbmReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.iPod_Setting_Mc.btn_shufAlbum_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_IpdSetUpdSts();
}
function fc_btn_IpdSetShlSngPressHdlr()
{
   MFExt.command(BID_IPDSET_SHULLFESONG);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.iPod_Setting_Mc.btn_shufSong_mc.tdn == ON)
   {
      return undefined;
   }
   _root.iPod_Setting_Mc.btn_shufSong_mc.gotoAndStop(_global.nBtnPress);
   _root.iPod_Setting_Mc.btn_shufSong_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_IpdSetShlSngReleaseHdlr",null);
   _root.tsw_inp = _root.iPod_Setting_Mc.btn_shufSong_mc;
}
function fc_btn_IpdSetShlSngReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.iPod_Setting_Mc.btn_shufSong_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_IpdSetUpdSts();
}
function fc_btn_IpdSetShlOffPressHdlr()
{
   MFExt.command(BID_IPDSET_SHULLFEOFF);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.iPod_Setting_Mc.btn_shufOff_mc.tdn == ON)
   {
      return undefined;
   }
   _root.iPod_Setting_Mc.btn_shufOff_mc.gotoAndStop(_global.nBtnPress);
   _root.iPod_Setting_Mc.btn_shufOff_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_IpdSetShlOffReleaseHdlr",null);
   _root.tsw_inp = _root.iPod_Setting_Mc.btn_shufOff_mc;
}
function fc_btn_IpdSetShlOffReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.iPod_Setting_Mc.btn_shufOff_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_IpdSetUpdSts();
}
function fc_btn_IpdSetSpdSlwPressHdlr()
{
   MFExt.command(BID_IPDSET_AUBOOKSLOW);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.iPod_Setting_Mc.btn_slow_mc.tdn == ON)
   {
      return undefined;
   }
   _root.iPod_Setting_Mc.btn_slow_mc.gotoAndStop(_global.nBtnPress);
   _root.iPod_Setting_Mc.btn_slow_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_IpdSetSpdSlwReleaseHdlr",null);
   _root.tsw_inp = _root.iPod_Setting_Mc.btn_slow_mc;
}
function fc_btn_IpdSetSpdSlwReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.iPod_Setting_Mc.btn_slow_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_IpdSetUpdSts();
}
function fc_btn_IpdSetSpdNmlPressHdlr()
{
   MFExt.command(BID_IPDSET_AUBOOKNOR);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.iPod_Setting_Mc.btn_normal_mc.tdn == ON)
   {
      return undefined;
   }
   _root.iPod_Setting_Mc.btn_normal_mc.gotoAndStop(_global.nBtnPress);
   _root.iPod_Setting_Mc.btn_normal_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_IpdSetSpdNmlReleaseHdlr",null);
   _root.tsw_inp = _root.iPod_Setting_Mc.btn_normal_mc;
}
function fc_btn_IpdSetSpdNmlReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.iPod_Setting_Mc.btn_normal_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_IpdSetUpdSts();
}
function fc_btn_IpdSetSpdFstPressHdlr()
{
   MFExt.command(BID_IPDSET_AUBOOKFAST);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.iPod_Setting_Mc.btn_fast_mc.tdn == ON)
   {
      return undefined;
   }
   _root.iPod_Setting_Mc.btn_fast_mc.gotoAndStop(_global.nBtnPress);
   _root.iPod_Setting_Mc.btn_fast_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_IpdSetSpdFstReleaseHdlr",null);
   _root.tsw_inp = _root.iPod_Setting_Mc.btn_fast_mc;
}
function fc_btn_IpdSetSpdFstReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.iPod_Setting_Mc.btn_fast_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_IpdSetUpdSts();
}
function fc_btn_IpdSetBckPressHdlr()
{
   MFExt.command(BID_IPDSET_BACK);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.iPod_Setting_Mc.btn_back_mc.tdn == ON)
   {
      return undefined;
   }
   _root.iPod_Setting_Mc.btn_back_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_IpdSetBckReleaseHdlr",null);
   _root.tsw_inp = _root.iPod_Setting_Mc.btn_back_mc;
}
function fc_btn_IpdSetBckReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.iPod_Setting_Mc.btn_back_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_IpdSetUpdSts();
}
