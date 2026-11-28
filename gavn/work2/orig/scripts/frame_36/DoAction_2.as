function fc_btn_UsvTrkUpPressHdlr()
{
   MFExt.command(BID_USB_TRACKUP);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Av_Mult_Mc.btn_UsvTrkUp_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Av_Mult_Mc.btn_UsvTrkUp_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_UsvTrkUpReleaseHdlr",null);
   _root.tsw_inp = _root.Av_Mult_Mc.btn_UsvTrkUp_mc;
}
function fc_btn_UsvTrkUpReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Av_Mult_Mc.btn_UsvTrkUp_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_UsvUpdSts();
}
function fc_btn_UsvTrkDnPressHdlr()
{
   MFExt.command(BID_USB_TRACKDOWN);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Av_Mult_Mc.btn_UsvTrkDn_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Av_Mult_Mc.btn_UsvTrkDn_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_UsvTrkDnReleaseHdlr",null);
   _root.tsw_inp = _root.Av_Mult_Mc.btn_UsvTrkDn_mc;
}
function fc_btn_UsvTrkDnReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Av_Mult_Mc.btn_UsvTrkDn_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_UsvUpdSts();
}
function fc_btn_UsvFldUpPressHdlr()
{
   MFExt.command(BID_USB_FOLDERUP);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Av_Mult_Mc.btn_UsvFwdUp_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Av_Mult_Mc.btn_UsvFwdUp_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_UsvFldUpReleaseHdlr",null);
   _root.tsw_inp = _root.Av_Mult_Mc.btn_UsvFwdUp_mc;
}
function fc_btn_UsvFldUpReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Av_Mult_Mc.btn_UsvFwdUp_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_UsvUpdSts();
}
function fc_btn_UsvFldDnPressHdlr()
{
   MFExt.command(BID_USB_FOLDERDOWN);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Av_Mult_Mc.btn_UsvRwdDn_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Av_Mult_Mc.btn_UsvRwdDn_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_UsvFldDnReleaseHdlr",null);
   _root.tsw_inp = _root.Av_Mult_Mc.btn_UsvRwdDn_mc;
}
function fc_btn_UsvFldDnReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Av_Mult_Mc.btn_UsvRwdDn_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_UsvUpdSts();
}
function fc_btn_UsvPlyPressHdlr()
{
   if(Number(bf_sts_Usv.STUP_USV_BTN_PLAY) < _root.DRW_BTNATR_NML1)
   {
      MFExt.command(BID_USB_PLAY);
   }
   else
   {
      MFExt.command(BID_USB_PAUSE);
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Av_Mult_Mc.btn_play_mc.tdn == ON)
   {
      return undefined;
   }
   if(Number(bf_sts_Usv.STUP_USV_BTN_PLAY) < _root.DRW_BTNATR_NML1)
   {
      _root.Av_Mult_Mc.btn_play_mc.gotoAndStop(_global.nBtnPress);
   }
   else
   {
      _root.Av_Mult_Mc.btn_play_mc.gotoAndStop(_global.nBtnPress + 4);
   }
   _root.startBtnInterval(this,"fc_btn_UsvPlyReleaseHdlr",null);
   _root.tsw_inp = _root.Av_Mult_Mc.btn_play_mc;
}
function fc_btn_UsvPlyReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Av_Mult_Mc.btn_play_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_UsvUpdSts();
}
function fc_btn_UsvStpPressHdlr()
{
   MFExt.command(BID_USB_STOP);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Av_Mult_Mc.btn_stop_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Av_Mult_Mc.btn_stop_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_UsvStpReleaseHdlr",null);
   _root.tsw_inp = _root.Av_Mult_Mc.btn_stop_mc;
}
function fc_btn_UsvStpReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Av_Mult_Mc.btn_stop_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_UsvUpdSts();
}
function fc_btn_UsvLstUpPressHdlr()
{
   MFExt.command(BID_USB_LSTUP);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Usv_All_Mc.btn_listup_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Usv_All_Mc.btn_listup_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_UsvLstUpReleaseHdlr",null);
   _root.tsw_inp = _root.Usv_All_Mc.btn_listup_mc;
}
function fc_btn_UsvLstUpReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Usv_All_Mc.btn_listup_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_UsvUpdSts();
}
function fc_btn_UsvLstDnPressHdlr()
{
   MFExt.command(BID_USB_LSTDOWN);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Usv_All_Mc.btn_listdwn_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Usv_All_Mc.btn_listdwn_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_UsvLstDnReleaseHdlr",null);
   _root.tsw_inp = _root.Usv_All_Mc.btn_listdwn_mc;
}
function fc_btn_UsvLstDnReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Usv_All_Mc.btn_listdwn_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_UsvUpdSts();
}
function fc_btn_UsvLst1PressHdlr()
{
   MFExt.command(BID_USB_LST1);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Usv_All_Mc.btn_lst1_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Usv_All_Mc.btn_lst1_mc.gotoAndStop(_global.nBtnPress);
   _root.Usv_All_Mc.btn_lst1_mc.num_txt.textColor = N_TXTCOLOR_BLACK;
   _root.Usv_All_Mc.btn_lst1_mc.list_txt.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_UsvLst1ReleaseHdlr",null);
   _root.tsw_inp = _root.Usv_All_Mc.btn_lst1_mc;
}
function fc_btn_UsvLst1ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Usv_All_Mc.btn_lst1_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_UsvUpdSts();
}
function fc_btn_UsvLst2PressHdlr()
{
   MFExt.command(BID_USB_LST2);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Usv_All_Mc.btn_lst2_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Usv_All_Mc.btn_lst2_mc.gotoAndStop(_global.nBtnPress);
   _root.Usv_All_Mc.btn_lst2_mc.num_txt.textColor = N_TXTCOLOR_BLACK;
   _root.Usv_All_Mc.btn_lst2_mc.list_txt.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_UsvLst2ReleaseHdlr",null);
   _root.tsw_inp = _root.Usv_All_Mc.btn_lst2_mc;
}
function fc_btn_UsvLst2ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Usv_All_Mc.btn_lst2_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_UsvUpdSts();
}
function fc_btn_UsvLst3PressHdlr()
{
   MFExt.command(BID_USB_LST3);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Usv_All_Mc.btn_lst3_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Usv_All_Mc.btn_lst3_mc.gotoAndStop(_global.nBtnPress);
   _root.Usv_All_Mc.btn_lst3_mc.num_txt.textColor = N_TXTCOLOR_BLACK;
   _root.Usv_All_Mc.btn_lst3_mc.list_txt.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_UsvLst3ReleaseHdlr",null);
   _root.tsw_inp = _root.Usv_All_Mc.btn_lst3_mc;
}
function fc_btn_UsvLst3ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Usv_All_Mc.btn_lst3_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_UsvUpdSts();
}
function fc_btn_UsvLst4PressHdlr()
{
   MFExt.command(BID_USB_LST4);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Usv_All_Mc.btn_lst4_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Usv_All_Mc.btn_lst4_mc.gotoAndStop(_global.nBtnPress);
   _root.Usv_All_Mc.btn_lst4_mc.num_txt.textColor = N_TXTCOLOR_BLACK;
   _root.Usv_All_Mc.btn_lst4_mc.list_txt.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_UsvLst4ReleaseHdlr",null);
   _root.tsw_inp = _root.Usv_All_Mc.btn_lst4_mc;
}
function fc_btn_UsvLst4ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Usv_All_Mc.btn_lst4_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_UsvUpdSts();
}
function fc_btn_UsvLst5PressHdlr()
{
   MFExt.command(BID_USB_LST5);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Usv_All_Mc.btn_lst5_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Usv_All_Mc.btn_lst5_mc.gotoAndStop(_global.nBtnPress);
   _root.Usv_All_Mc.btn_lst5_mc.num_txt.textColor = N_TXTCOLOR_BLACK;
   _root.Usv_All_Mc.btn_lst5_mc.list_txt.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_UsvLst5ReleaseHdlr",null);
   _root.tsw_inp = _root.Usv_All_Mc.btn_lst5_mc;
}
function fc_btn_UsvLst5ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Usv_All_Mc.btn_lst5_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_UsvUpdSts();
}
function fc_btn_UsvLst6PressHdlr()
{
   MFExt.command(BID_USB_LST6);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Usv_All_Mc.btn_lst6_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Usv_All_Mc.btn_lst6_mc.gotoAndStop(_global.nBtnPress);
   _root.Usv_All_Mc.btn_lst6_mc.num_txt.textColor = N_TXTCOLOR_BLACK;
   _root.Usv_All_Mc.btn_lst6_mc.list_txt.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_UsvLst6ReleaseHdlr",null);
   _root.tsw_inp = _root.Usv_All_Mc.btn_lst6_mc;
}
function fc_btn_UsvLst6ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Usv_All_Mc.btn_lst6_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_UsvUpdSts();
}
function fc_btn_UsvSbrPressHdlr()
{
   MFExt.command(BID_USB_SCROLLBAR);
}
function fc_btn_UsvSrhPressHdlr()
{
   if(Number(bf_sts_Usv.STUP_USV_STS_WIND) != USV_DSP_FRAME_RUN)
   {
      _root.Usv_All_Mc.btn_SmlWin_mc.gotoAndStop(USV_DSP_FRAME_BLK);
   }
   MFExt.command(BID_USB_SELECT);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Usv_All_Mc.btn_sel_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Usv_All_Mc.btn_sel_mc.gotoAndStop(_global.nBtnPress);
   _root.Usv_All_Mc.btn_sel_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   if(Number(bf_sts_com.STUP_COM_DSPLNG) == M_SET_LNG_POL)
   {
      _root.Usv_All_Mc.btn_sel_mc.mullan_mc.gotoAndStop(2);
   }
   else
   {
      _root.Usv_All_Mc.btn_sel_mc.mullan_mc.gotoAndStop(1);
   }
   _root.startBtnInterval(this,"fc_btn_UsvSrhReleaseHdlr",null);
   _root.tsw_inp = _root.Usv_All_Mc.btn_sel_mc;
}
function fc_btn_UsvSrhReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Usv_All_Mc.btn_sel_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_UsvUpdSts();
}
function fc_btn_UsvVdoPressHdlr()
{
   MFExt.command(BID_USB_VIDEO);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Usv_All_Mc.btn_video_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Usv_All_Mc.btn_video_mc.gotoAndStop(_global.nBtnPress);
   _root.Usv_All_Mc.btn_video_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_UsvVdoReleaseHdlr",null);
   _root.tsw_inp = _root.Usv_All_Mc.btn_video_mc;
}
function fc_btn_UsvVdoReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Usv_All_Mc.btn_video_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_UsvUpdSts();
}
function fc_btn_UsvMscPressHdlr()
{
   MFExt.command(BID_USB_MUSIC);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Usv_All_Mc.btn_music_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Usv_All_Mc.btn_music_mc.gotoAndStop(_global.nBtnPress);
   _root.Usv_All_Mc.btn_music_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_UsvMscReleaseHdlr",null);
   _root.tsw_inp = _root.Usv_All_Mc.btn_music_mc;
   if(Number(bf_sts_Usv.STUP_USV_STS_WIND) != USV_DSP_FRAME_RUN)
   {
      _root.Usv_All_Mc.btn_SmlWin_mc.gotoAndStop(USV_DSP_FRAME_BLK);
   }
}
function fc_btn_UsvMscReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Usv_All_Mc.btn_music_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_UsvUpdSts();
}
function fc_btn_UsvSetPressHdlr()
{
   MFExt.command(BID_USB_PREFRENCE);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Usv_All_Mc.btn_prefence_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Usv_All_Mc.btn_prefence_mc.gotoAndStop(_global.nBtnPress);
   _root.Usv_All_Mc.btn_prefence_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_UsvSetReleaseHdlr",null);
   _root.tsw_inp = _root.Usv_All_Mc.btn_prefence_mc;
}
function fc_btn_UsvSetReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Usv_All_Mc.btn_prefence_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_UsvUpdSts();
}
function fc_btn_UsvAbmScrPressHdlr()
{
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   _root.startBtnInterval(this,"fc_btn_UsvAbmScrReleaseHdlr",null);
}
function fc_btn_UsvAbmScrReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
}
function fc_btn_UsvTtlScrPressHdlr()
{
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   _root.startBtnInterval(this,"fc_btn_UsvTtlScrReleaseHdlr",null);
}
function fc_btn_UsvTtlScrReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
}
function fc_btn_UsvArtScrPressHdlr()
{
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   _root.startBtnInterval(this,"fc_btn_UsvArtScrReleaseHdlr",null);
}
function fc_btn_UsvArtScrReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
}
function fc_btn_UsvBckPressHdlr()
{
   MFExt.command(BID_USB_BACK);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Usv_All_Mc.btn_back_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Usv_All_Mc.btn_back_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_UsvBckReleaseHdlr",null);
   _root.tsw_inp = _root.Usv_All_Mc.btn_back_mc;
}
function fc_btn_UsvBckReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Usv_All_Mc.btn_back_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_UsvUpdSts();
}
function fc_btn_UsvSmlWinPressHdlr()
{
   if(Number(bf_sts_Usv.STUP_USV_STS_WIND) != USV_DSP_FRAME_RUN)
   {
      _root.Usv_All_Mc.btn_SmlWin_mc.gotoAndStop(USV_DSP_FRAME_BLK);
   }
   MFExt.command(BID_USB_SMALLWINDOW);
}
function fc_btn_UsvMdlWinPressHdlr()
{
   if(Number(bf_sts_Usv.STUP_USV_STS_MIDL) != USV_DSP_FRAME_RUN)
   {
      _root.Av_Mult_Mc.btn_MdlWin_mc.gotoAndStop(USV_DSP_FRAME_BLK);
   }
   MFExt.command(BID_USB_SMALLWINDOW);
}
