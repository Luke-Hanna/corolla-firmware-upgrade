function fc_btn_Mp3TrkUpPressHdlr()
{
   MFExt.command(BID_MP3_TRKU);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Av_Mult_Mc.btn_mp3_trkup_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Av_Mult_Mc.btn_mp3_trkup_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_Mp3TrkUpReleaseHdlr",null);
   _root.tsw_inp = _root.Av_Mult_Mc.btn_mp3_trkup_mc;
}
function fc_btn_Mp3TrkUpReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Av_Mult_Mc.btn_mp3_trkup_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_Mp3UpdSts();
}
function fc_btn_Mp3TrkDnPressHdlr()
{
   MFExt.command(BID_MP3_TRKD);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Av_Mult_Mc.btn_mp3_trkdn_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Av_Mult_Mc.btn_mp3_trkdn_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_Mp3TrkDnReleaseHdlr",null);
   _root.tsw_inp = _root.Av_Mult_Mc.btn_mp3_trkdn_mc;
}
function fc_btn_Mp3TrkDnReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Av_Mult_Mc.btn_mp3_trkdn_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_Mp3UpdSts();
}
function fc_btn_Mp3FldUpPressHdlr()
{
   MFExt.command(BID_MP3_FLDU);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Av_Mult_Mc.btn_mp3_fldup_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Av_Mult_Mc.btn_mp3_fldup_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_Mp3FldUpReleaseHdlr",null);
   _root.tsw_inp = _root.Av_Mult_Mc.btn_mp3_fldup_mc;
}
function fc_btn_Mp3FldUpReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Av_Mult_Mc.btn_mp3_fldup_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_Mp3UpdSts();
}
function fc_btn_Mp3FldDnPressHdlr()
{
   MFExt.command(BID_MP3_FLDD);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Av_Mult_Mc.btn_mp3_flddn_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Av_Mult_Mc.btn_mp3_flddn_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_Mp3FldDnReleaseHdlr",null);
   _root.tsw_inp = _root.Av_Mult_Mc.btn_mp3_flddn_mc;
}
function fc_btn_Mp3FldDnReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Av_Mult_Mc.btn_mp3_flddn_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_Mp3UpdSts();
}
function fc_btn_Mp3LstUpPressHdlr()
{
   MFExt.command(BID_MP3_LSTU);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Mp3_All_Mc.btn_lstup_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Mp3_All_Mc.btn_lstup_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_Mp3LstUpReleaseHdlr",null);
   _root.tsw_inp = _root.Mp3_All_Mc.btn_lstup_mc;
}
function fc_btn_Mp3LstUpReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Mp3_All_Mc.btn_lstup_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_Mp3UpdSts();
}
function fc_btn_Mp3LstDnPressHdlr()
{
   MFExt.command(BID_MP3_LSTD);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Mp3_All_Mc.btn_lstdn_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Mp3_All_Mc.btn_lstdn_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_Mp3LstDnReleaseHdlr",null);
   _root.tsw_inp = _root.Mp3_All_Mc.btn_lstdn_mc;
}
function fc_btn_Mp3LstDnReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Mp3_All_Mc.btn_lstdn_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_Mp3UpdSts();
}
function fc_btn_Mp3Lst1PressHdlr()
{
   MFExt.command(BID_MP3_LST1);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Mp3_All_Mc.btn_lst0_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Mp3_All_Mc.btn_lst0_mc.gotoAndStop(_global.nBtnPress);
   _root.Mp3_All_Mc.btn_lst0_mc.num_txt.textColor = N_TXTCOLOR_BLACK;
   _root.Mp3_All_Mc.btn_lst0_mc.list_txt.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_Mp3Lst1ReleaseHdlr",null);
   _root.tsw_inp = _root.Mp3_All_Mc.btn_lst0_mc;
}
function fc_btn_Mp3Lst1ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Mp3_All_Mc.btn_lst0_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_Mp3UpdSts();
}
function fc_btn_Mp3Lst2PressHdlr()
{
   MFExt.command(BID_MP3_LST2);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Mp3_All_Mc.btn_lst1_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Mp3_All_Mc.btn_lst1_mc.gotoAndStop(_global.nBtnPress);
   _root.Mp3_All_Mc.btn_lst1_mc.num_txt.textColor = N_TXTCOLOR_BLACK;
   _root.Mp3_All_Mc.btn_lst1_mc.list_txt.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_Mp3Lst2ReleaseHdlr",null);
   _root.tsw_inp = _root.Mp3_All_Mc.btn_lst1_mc;
}
function fc_btn_Mp3Lst2ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Mp3_All_Mc.btn_lst1_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_Mp3UpdSts();
}
function fc_btn_Mp3Lst3PressHdlr()
{
   MFExt.command(BID_MP3_LST3);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Mp3_All_Mc.btn_lst2_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Mp3_All_Mc.btn_lst2_mc.gotoAndStop(_global.nBtnPress);
   _root.Mp3_All_Mc.btn_lst2_mc.num_txt.textColor = N_TXTCOLOR_BLACK;
   _root.Mp3_All_Mc.btn_lst2_mc.list_txt.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_Mp3Lst3ReleaseHdlr",null);
   _root.tsw_inp = _root.Mp3_All_Mc.btn_lst2_mc;
}
function fc_btn_Mp3Lst3ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Mp3_All_Mc.btn_lst2_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_Mp3UpdSts();
}
function fc_btn_Mp3Lst4PressHdlr()
{
   MFExt.command(BID_MP3_LST4);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Mp3_All_Mc.btn_lst3_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Mp3_All_Mc.btn_lst3_mc.gotoAndStop(_global.nBtnPress);
   _root.Mp3_All_Mc.btn_lst3_mc.num_txt.textColor = N_TXTCOLOR_BLACK;
   _root.Mp3_All_Mc.btn_lst3_mc.list_txt.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_Mp3Lst4ReleaseHdlr",null);
   _root.tsw_inp = _root.Mp3_All_Mc.btn_lst3_mc;
}
function fc_btn_Mp3Lst4ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Mp3_All_Mc.btn_lst3_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_Mp3UpdSts();
}
function fc_btn_Mp3Lst5PressHdlr()
{
   MFExt.command(BID_MP3_LST5);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Mp3_All_Mc.btn_lst4_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Mp3_All_Mc.btn_lst4_mc.gotoAndStop(_global.nBtnPress);
   _root.Mp3_All_Mc.btn_lst4_mc.num_txt.textColor = N_TXTCOLOR_BLACK;
   _root.Mp3_All_Mc.btn_lst4_mc.list_txt.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_Mp3Lst5ReleaseHdlr",null);
   _root.tsw_inp = _root.Mp3_All_Mc.btn_lst4_mc;
}
function fc_btn_Mp3Lst5ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Mp3_All_Mc.btn_lst4_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_Mp3UpdSts();
}
function fc_btn_Mp3Lst6PressHdlr()
{
   MFExt.command(BID_MP3_LST6);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Mp3_All_Mc.btn_lst5_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Mp3_All_Mc.btn_lst5_mc.gotoAndStop(_global.nBtnPress);
   _root.Mp3_All_Mc.btn_lst5_mc.num_txt.textColor = N_TXTCOLOR_BLACK;
   _root.Mp3_All_Mc.btn_lst5_mc.list_txt.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_Mp3Lst6ReleaseHdlr",null);
   _root.tsw_inp = _root.Mp3_All_Mc.btn_lst5_mc;
}
function fc_btn_Mp3Lst6ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Mp3_All_Mc.btn_lst5_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_Mp3UpdSts();
}
function fc_btn_Mp3SrhPressHdlr()
{
   MFExt.command(BID_MP3_SEL);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Mp3_All_Mc.btn_sel_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Mp3_All_Mc.btn_sel_mc.gotoAndStop(_global.nBtnPress);
   _root.Mp3_All_Mc.btn_sel_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   if(Number(bf_sts_com.STUP_COM_DSPLNG) == M_SET_LNG_POL)
   {
      _root.Mp3_All_Mc.btn_sel_mc.mullan_mc.gotoAndStop(2);
   }
   else
   {
      _root.Mp3_All_Mc.btn_sel_mc.mullan_mc.gotoAndStop(1);
   }
   _root.startBtnInterval(this,"fc_btn_Mp3SrhReleaseHdlr",null);
   _root.tsw_inp = _root.Mp3_All_Mc.btn_sel_mc;
}
function fc_btn_Mp3SrhReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Mp3_All_Mc.btn_sel_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_Mp3UpdSts();
}
function fc_btn_Mp3SetPressHdlr()
{
   MFExt.command(BID_MP3_PFE);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Mp3_All_Mc.btn_setting_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Mp3_All_Mc.btn_setting_mc.gotoAndStop(_global.nBtnPress);
   _root.Mp3_All_Mc.btn_setting_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_Mp3SetReleaseHdlr",null);
   _root.tsw_inp = _root.Mp3_All_Mc.btn_setting_mc;
}
function fc_btn_Mp3SetReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Mp3_All_Mc.btn_setting_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_Mp3UpdSts();
}
function fc_btn_Mp3DscScrPressHdlr()
{
   if(Number(bf_sts_Mp3.STUP_MP3_BTN_DSCSCR) < DRW_STRATR_LNML)
   {
      MFExt.command(BID_MP3_DICSR,0);
   }
   else
   {
      MFExt.command(BID_MP3_DICSL,0);
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Mp3_All_Mc.btn_dttlscr_mc.tdn == ON)
   {
      return undefined;
   }
   if(Number(bf_sts_Mp3.STUP_MP3_BTN_DSCSCR) < DRW_STRATR_LNML)
   {
      _root.Mp3_All_Mc.btn_dttlscr_mc.gotoAndStop(3);
   }
   else
   {
      _root.Mp3_All_Mc.btn_dttlscr_mc.gotoAndStop(7);
   }
   _root.startBtnInterval(this,"fc_btn_Mp3DscScrReleaseHdlr",null);
   _root.tsw_inp = _root.Mp3_All_Mc.btn_dttlscr_mc;
}
function fc_btn_Mp3DscScrReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Mp3_All_Mc.btn_dttlscr_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_Mp3UpdSts();
}
function fc_btn_Mp3TrkScrPressHdlr()
{
   if(Number(bf_sts_Mp3.STUP_MP3_BTN_TTLSCR) < DRW_STRATR_LNML)
   {
      MFExt.command(BID_MP3_TRKSR,0);
   }
   else
   {
      MFExt.command(BID_MP3_TRKSL,0);
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Mp3_All_Mc.btn_tttlscr_mc.tdn == ON)
   {
      return undefined;
   }
   if(Number(bf_sts_Mp3.STUP_MP3_BTN_TTLSCR) < DRW_STRATR_LNML)
   {
      _root.Mp3_All_Mc.btn_tttlscr_mc.gotoAndStop(3);
   }
   else
   {
      _root.Mp3_All_Mc.btn_tttlscr_mc.gotoAndStop(7);
   }
   _root.startBtnInterval(this,"fc_btn_Mp3TrkScrReleaseHdlr",null);
   _root.tsw_inp = _root.Mp3_All_Mc.btn_tttlscr_mc;
}
function fc_btn_Mp3TrkScrReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Mp3_All_Mc.btn_tttlscr_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_Mp3UpdSts();
}
function fc_btn_Mp3ArtScrPressHdlr()
{
   if(Number(bf_sts_Mp3.STUP_MP3_BTN_ARTSCR) < DRW_STRATR_LNML)
   {
      MFExt.command(BID_MP3_ARTSR,0);
   }
   else
   {
      MFExt.command(BID_MP3_ARTSL,0);
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Mp3_All_Mc.btn_artscr_mc.tdn == ON)
   {
      return undefined;
   }
   if(Number(bf_sts_Mp3.STUP_MP3_BTN_ARTSCR) < DRW_STRATR_LNML)
   {
      _root.Mp3_All_Mc.btn_artscr_mc.gotoAndStop(3);
   }
   else
   {
      _root.Mp3_All_Mc.btn_artscr_mc.gotoAndStop(7);
   }
   _root.startBtnInterval(this,"fc_btn_Mp3ArtScrReleaseHdlr",null);
   _root.tsw_inp = _root.Mp3_All_Mc.btn_artscr_mc;
}
function fc_btn_Mp3ArtScrReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Mp3_All_Mc.btn_artscr_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_Mp3UpdSts();
}
function fc_btn_Mp3BckPressHdlr()
{
   MFExt.command(BID_MP3_BAK);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Mp3_All_Mc.btn_back_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Mp3_All_Mc.btn_back_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_Mp3BckReleaseHdlr",null);
   _root.tsw_inp = _root.Mp3_All_Mc.btn_back_mc;
}
function fc_btn_Mp3BckReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Mp3_All_Mc.btn_back_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_Mp3UpdSts();
}
function fc_btn_Mp3SbrPressHdlr()
{
   MFExt.command(BID_MP3_LSTSC);
}
