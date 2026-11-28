function fc_btn_Mp3SetRptFldPressHdlr()
{
   MFExt.command(BID_MP3SET_RPTFON);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Mp3_Setting_Mc.btn_rpt_folder.tdn == ON)
   {
      return undefined;
   }
   _root.Mp3_Setting_Mc.btn_rpt_folder.gotoAndStop(_global.nBtnPress);
   _root.Mp3_Setting_Mc.btn_rpt_folder.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_Mp3SetRptFldReleaseHdlr",null);
   _root.tsw_inp = _root.Mp3_Setting_Mc.btn_rpt_folder;
}
function fc_btn_Mp3SetRptFldReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Mp3_Setting_Mc.btn_rpt_folder.tdn == ON)
   {
      return undefined;
   }
   fc_com_Mp3SetUpdSts();
}
function fc_btn_Mp3SetRptFilPressHdlr()
{
   MFExt.command(BID_MP3SET_RPTSON);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Mp3_Setting_Mc.btn_rpt_song.tdn == ON)
   {
      return undefined;
   }
   _root.Mp3_Setting_Mc.btn_rpt_song.gotoAndStop(_global.nBtnPress);
   _root.Mp3_Setting_Mc.btn_rpt_song.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_Mp3SetRptFilReleaseHdlr",null);
   _root.tsw_inp = _root.Mp3_Setting_Mc.btn_rpt_song;
}
function fc_btn_Mp3SetRptFilReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Mp3_Setting_Mc.btn_rpt_song.tdn == ON)
   {
      return undefined;
   }
   fc_com_Mp3SetUpdSts();
}
function fc_btn_Mp3SetRptOffPressHdlr()
{
   MFExt.command(BID_MP3SET_RPTOFF);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Mp3_Setting_Mc.btn_rpt_off.tdn == ON)
   {
      return undefined;
   }
   _root.Mp3_Setting_Mc.btn_rpt_off.gotoAndStop(_global.nBtnPress);
   _root.Mp3_Setting_Mc.btn_rpt_off.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_Mp3SetRptOffReleaseHdlr",null);
   _root.tsw_inp = _root.Mp3_Setting_Mc.btn_rpt_off;
}
function fc_btn_Mp3SetRptOffReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Mp3_Setting_Mc.btn_rpt_off.tdn == ON)
   {
      return undefined;
   }
   fc_com_Mp3SetUpdSts();
}
function fc_btn_Mp3SetRandAllPressHdlr()
{
   MFExt.command(BID_MP3SET_RADMON);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Mp3_Setting_Mc.btn_rand_media.tdn == ON)
   {
      return undefined;
   }
   _root.Mp3_Setting_Mc.btn_rand_media.gotoAndStop(_global.nBtnPress);
   _root.Mp3_Setting_Mc.btn_rand_media.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_Mp3SetRandAllReleaseHdlr",null);
   _root.tsw_inp = _root.Mp3_Setting_Mc.btn_rand_media;
}
function fc_btn_Mp3SetRandAllReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Mp3_Setting_Mc.btn_rand_media.tdn == ON)
   {
      return undefined;
   }
   fc_com_Mp3SetUpdSts();
}
function fc_btn_Mp3SetRandFldPressHdlr()
{
   MFExt.command(BID_MP3SET_RADFON);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Mp3_Setting_Mc.btn_rand_folder.tdn == ON)
   {
      return undefined;
   }
   _root.Mp3_Setting_Mc.btn_rand_folder.gotoAndStop(_global.nBtnPress);
   _root.Mp3_Setting_Mc.btn_rand_folder.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_Mp3SetRandFldReleaseHdlr",null);
   _root.tsw_inp = _root.Mp3_Setting_Mc.btn_rand_folder;
}
function fc_btn_Mp3SetRandFldReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Mp3_Setting_Mc.btn_rand_folder.tdn == ON)
   {
      return undefined;
   }
   fc_com_Mp3SetUpdSts();
}
function fc_btn_Mp3SetRandOffPressHdlr()
{
   MFExt.command(BID_MP3SET_RADOFF);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Mp3_Setting_Mc.btn_rand_off.tdn == ON)
   {
      return undefined;
   }
   _root.Mp3_Setting_Mc.btn_rand_off.gotoAndStop(_global.nBtnPress);
   _root.Mp3_Setting_Mc.btn_rand_off.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_Mp3SetRandOffReleaseHdlr",null);
   _root.tsw_inp = _root.Mp3_Setting_Mc.btn_rand_off;
}
function fc_btn_Mp3SetRandOffReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Mp3_Setting_Mc.btn_rand_off.tdn == ON)
   {
      return undefined;
   }
   fc_com_Mp3SetUpdSts();
}
function fc_btn_Mp3SetBckPressHdlr()
{
   MFExt.command(BID_MP3SET_BAK);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Mp3_Setting_Mc.btn_close_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Mp3_Setting_Mc.btn_close_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_Mp3SetBckReleaseHdlr",null);
   _root.tsw_inp = _root.Mp3_Setting_Mc.btn_close_mc;
}
function fc_btn_Mp3SetBckReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Mp3_Setting_Mc.btn_close_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_Mp3SetUpdSts();
}
