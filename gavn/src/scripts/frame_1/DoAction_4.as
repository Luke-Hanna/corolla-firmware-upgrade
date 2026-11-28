function fc_btn_SourceAm_PressHdlr()
{
   MFExt.command(BID_VOI_AM);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Av_Mult_Mc.btn_AvSource_mc.btn_am_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Av_Mult_Mc.btn_AvSource_mc.btn_am_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_SourceAm_ReleaseHdlr",null);
   _root.tsw_inp = _root.Av_Mult_Mc.btn_AvSource_mc.btn_am_mc;
}
function fc_btn_SourceAm_ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Av_Mult_Mc.btn_AvSource_mc.btn_am_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_AudUpdSts();
}
function fc_btn_SourceFm_PressHdlr()
{
   MFExt.command(BID_VOI_FM);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Av_Mult_Mc.btn_AvSource_mc.btn_fm_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Av_Mult_Mc.btn_AvSource_mc.btn_fm_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_SourceFm_ReleaseHdlr",null);
   _root.tsw_inp = _root.Av_Mult_Mc.btn_AvSource_mc.btn_fm_mc;
}
function fc_btn_SourceFm_ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Av_Mult_Mc.btn_AvSource_mc.btn_fm_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_AudUpdSts();
}
function fc_btn_SourceSat_PressHdlr()
{
   MFExt.command(BID_VOI_SAT,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Av_Mult_Mc.btn_AvSource_mc.btnSAT_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Av_Mult_Mc.btn_AvSource_mc.btnSAT_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_SourceSat_ReleaseHdlr",null);
   _root.tsw_inp = _root.Av_Mult_Mc.btn_AvSource_mc.btnSAT_mc;
}
function fc_btn_SourceSat_ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Av_Mult_Mc.btn_AvSource_mc.btnSAT_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_AudUpdSts();
}
function fc_btn_SourceCd_PressHdlr()
{
   MFExt.command(BID_VOI_CD,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Av_Mult_Mc.btn_AvSource_mc.btnCD_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Av_Mult_Mc.btn_AvSource_mc.btnCD_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_SourceCd_ReleaseHdlr",null);
   _root.tsw_inp = _root.Av_Mult_Mc.btn_AvSource_mc.btnCD_mc;
}
function fc_btn_SourceCd_ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Av_Mult_Mc.btn_AvSource_mc.btnCD_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_AudUpdSts();
}
function fc_btn_SourceMp3_PressHdlr()
{
   MFExt.command(BID_VOI_MP3,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Av_Mult_Mc.btn_AvSource_mc.btnMP3WMA_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Av_Mult_Mc.btn_AvSource_mc.btnMP3WMA_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_SourceMp3_ReleaseHdlr",null);
   _root.tsw_inp = _root.Av_Mult_Mc.btn_AvSource_mc.btnMP3WMA_mc;
}
function fc_btn_SourceMp3_ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Av_Mult_Mc.btn_AvSource_mc.btnMP3WMA_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_AudUpdSts();
}
function fc_btn_SourceIpod_PressHdlr()
{
   MFExt.command(BID_VOI_IPD,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Av_Mult_Mc.btn_AvSource_mc.btnIPod_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Av_Mult_Mc.btn_AvSource_mc.btnIPod_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_SourceIpod_ReleaseHdlr",null);
   _root.tsw_inp = _root.Av_Mult_Mc.btn_AvSource_mc.btnIPod_mc;
}
function fc_btn_SourceIpod_ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Av_Mult_Mc.btn_AvSource_mc.btnIPod_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_AudUpdSts();
}
function fc_btn_SourceUsb_PressHdlr()
{
   MFExt.command(BID_VOI_USB,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Av_Mult_Mc.btn_AvSource_mc.btnUSB_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Av_Mult_Mc.btn_AvSource_mc.btnUSB_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_SourceUsb_ReleaseHdlr",null);
   _root.tsw_inp = _root.Av_Mult_Mc.btn_AvSource_mc.btnUSB_mc;
}
function fc_btn_SourceUsb_ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Av_Mult_Mc.btn_AvSource_mc.btnUSB_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_AudUpdSts();
}
function fc_btn_SourceAux_PressHdlr()
{
   MFExt.command(BID_VOI_AUX,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Av_Mult_Mc.btn_AvSource_mc.btnAUX_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Av_Mult_Mc.btn_AvSource_mc.btnAUX_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_SourceAux_ReleaseHdlr",null);
   _root.tsw_inp = _root.Av_Mult_Mc.btn_AvSource_mc.btnAUX_mc;
}
function fc_btn_SourceAux_ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Av_Mult_Mc.btn_AvSource_mc.btnAUX_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_AudUpdSts();
}
function fc_btn_SourceAvin_PressHdlr()
{
   MFExt.command(BID_VOI_AVIN,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Av_Mult_Mc.btn_AvSource_mc.btnAVIN_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Av_Mult_Mc.btn_AvSource_mc.btnAVIN_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_SourceAvin_ReleaseHdlr",null);
   _root.tsw_inp = _root.Av_Mult_Mc.btn_AvSource_mc.btnAVIN_mc;
}
function fc_btn_SourceAvin_ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Av_Mult_Mc.btn_AvSource_mc.btnAVIN_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_AudUpdSts();
}
function fc_btn_SourceInfo_PressHdlr()
{
   MFExt.command(BID_VOI_INFO,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Av_Mult_Mc.btn_AvSource_mc.btnInfo_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Av_Mult_Mc.btn_AvSource_mc.btnInfo_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_SourceInfo_ReleaseHdlr",null);
   _root.tsw_inp = _root.Av_Mult_Mc.btn_AvSource_mc.btnInfo_mc;
}
function fc_btn_SourceInfo_ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Av_Mult_Mc.btn_AvSource_mc.btnInfo_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_AudUpdSts();
}
function fc_btn_SourceBta_PressHdlr()
{
   MFExt.command(BID_VOI_BT,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Av_Mult_Mc.btn_AvSource_mc.btnBT_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Av_Mult_Mc.btn_AvSource_mc.btnBT_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_SourceBta_ReleaseHdlr",null);
   _root.tsw_inp = _root.Av_Mult_Mc.btn_AvSource_mc.btnBT_mc;
}
function fc_btn_SourceBta_ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Av_Mult_Mc.btn_AvSource_mc.btnBT_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_AudUpdSts();
}
function fc_btn_SourceHF_PressHdlr()
{
   MFExt.command(BID_VOI_PHONE,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Av_Mult_Mc.btn_AvSource_mc.btn_phone_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Av_Mult_Mc.btn_AvSource_mc.btn_phone_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_SourceHF_ReleaseHdlr",null);
   _root.tsw_inp = _root.Av_Mult_Mc.btn_AvSource_mc.btn_phone_mc;
}
function fc_btn_SourceHF_ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Av_Mult_Mc.btn_AvSource_mc.btn_phone_mc.tdn == ON)
   {
   }
   fc_com_AudUpdSts();
}
function fc_btn_SourceNext_PressHdlr()
{
   MFExt.command(BID_VOI_PAGDN);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Av_Mult_Mc.btn_AvSource_mc.btn_next_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Av_Mult_Mc.btn_AvSource_mc.btn_next_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_SourceNext_ReleaseHdlr",null);
   _root.tsw_inp = _root.Av_Mult_Mc.btn_AvSource_mc.btn_next_mc;
}
function fc_btn_SourceNext_ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Av_Mult_Mc.btn_AvSource_mc.btn_next_mc.tdn == ON)
   {
   }
   fc_com_AudUpdSts();
}
function fc_btn_SourcePrev_PressHdlr()
{
   MFExt.command(BID_VOI_PAGUP);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Av_Mult_Mc.btn_AvSource_mc.btn_prev_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Av_Mult_Mc.btn_AvSource_mc.btn_prev_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_SourcePrev_ReleaseHdlr",null);
   _root.tsw_inp = _root.Av_Mult_Mc.btn_AvSource_mc.btn_prev_mc;
}
function fc_btn_SourcePrev_ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Av_Mult_Mc.btn_AvSource_mc.btn_prev_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_AudUpdSts();
}
function fc_btn_Sound_PressHdlr()
{
   MFExt.command(BID_COM_SOUND,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Av_Mult_Mc.btn_sound_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Av_Mult_Mc.btn_sound_mc.gotoAndStop(2);
   _root.Av_Mult_Mc.btn_sound_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_Sound_ReleaseHdlr",null);
   _root.tsw_inp = _root.Av_Mult_Mc.btn_sound_mc;
}
function fc_btn_Sound_ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Av_Mult_Mc.btn_sound_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_AudUpdSts();
}
function fc_btn_AmSound_PressHdlr()
{
   MFExt.command(BID_COM_SOUND,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Av_Mult_Mc.btn_amsound_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Av_Mult_Mc.btn_amsound_mc.gotoAndStop(2);
   _root.Av_Mult_Mc.btn_amsound_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_AmSound_ReleaseHdlr",null);
   _root.tsw_inp = _root.Av_Mult_Mc.btn_amsound_mc;
}
function fc_btn_AmSound_ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Av_Mult_Mc.btn_amsound_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_AudUpdSts();
}
function fc_btn_FmSound_PressHdlr()
{
   MFExt.command(BID_COM_SOUND,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Av_Mult_Mc.btn_fmsound_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Av_Mult_Mc.btn_fmsound_mc.gotoAndStop(2);
   _root.Av_Mult_Mc.btn_fmsound_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_FmSound_ReleaseHdlr",null);
   _root.tsw_inp = _root.Av_Mult_Mc.btn_fmsound_mc;
}
function fc_btn_FmSound_ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Av_Mult_Mc.btn_fmsound_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_AudUpdSts();
}
function fc_btn_CdSound_PressHdlr()
{
   MFExt.command(BID_COM_SOUND,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Av_Mult_Mc.btn_cdsound_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Av_Mult_Mc.btn_cdsound_mc.gotoAndStop(2);
   _root.Av_Mult_Mc.btn_cdsound_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_CdSound_ReleaseHdlr",null);
   _root.tsw_inp = _root.Av_Mult_Mc.btn_cdsound_mc;
}
function fc_btn_CdSound_ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Av_Mult_Mc.btn_cdsound_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_AudUpdSts();
}
function fc_btn_Bta_Sound_PressHdlr()
{
   MFExt.command(BID_COM_SOUND,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Av_Mult_Mc.btn_btasound_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Av_Mult_Mc.btn_btasound_mc.gotoAndStop(2);
   _root.Av_Mult_Mc.btn_btasound_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_Bta_Sound_ReleaseHdlr",null);
   _root.tsw_inp = _root.Av_Mult_Mc.btn_btasound_mc;
}
function fc_btn_Bta_Sound_ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Av_Mult_Mc.btn_btasound_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_AudUpdSts();
}
function fc_btn_Xm_Sound_PressHdlr()
{
   MFExt.command(BID_COM_SOUND,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Av_Mult_Mc.btn_xmsound_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Av_Mult_Mc.btn_xmsound_mc.gotoAndStop(2);
   _root.Av_Mult_Mc.btn_xmsound_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_Xm_Sound_ReleaseHdlr",null);
   _root.tsw_inp = _root.Av_Mult_Mc.btn_xmsound_mc;
}
function fc_btn_Xm_Sound_ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Av_Mult_Mc.btn_xmsound_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_AudUpdSts();
}
function fc_btn_AltYesPressHdlr()
{
   MFExt.command(BID_HFALT_YES,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.alt_mc.btn_yes_mc.tdn == ON)
   {
      return undefined;
   }
   _root.alt_mc.btn_yes_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_AltYesReleaseHdlr",null);
   _root.tsw_inp = _root.alt_mc.btn_yes_mc;
}
function fc_btn_AltYesReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.alt_mc.btn_yes_mc.tdn == ON)
   {
      return undefined;
   }
}
function fc_btn_FullPressHdlr()
{
   MFExt.command(BID_PICTURE_FULL,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   _root.SpltBack_Mc.btn_Full_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_FullReleaseHdlr",null);
   _root.tsw_inp = _root.SpltBack_Mc.btn_Full_mc;
}
function fc_btn_FullReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   _root.SpltBack_Mc.btn_Full_mc.gotoAndStop(_global.nBtnNormal);
}
function fc_btn_DbgSw1PressHdlr()
{
   MFExt.command(BID_DBG_SW1,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   _root.dbg_mc.fc_mcp_DbgSw1ChgCol(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_DbgSw1ReleaseHdlr",null);
   if(_root.dbg_irda != ON)
   {
      _root.attachMovie("map_cod_mc","map_cod_mc",700);
      map_cod_mc._x = 220;
      map_cod_mc._y = 20;
      _root.dbg_irda = ON;
   }
}
function fc_btn_DbgSw1ReleaseHdlr()
{
   _root.RlsFlg = ON;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   _root.dbg_mc.fc_mcp_DbgSw1ChgCol(_global.nBtnNormal);
}
function fc_btn_DbgSw2PressHdlr()
{
   MFExt.command(BID_DBG_SW2,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   _root.dbg_mc.fc_mcp_DbgSw2ChgCol(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_DbgSw2ReleaseHdlr",null);
   if(_root.dbg_irda != ON)
   {
      _root.attachMovie("map_cod_mc","map_cod_mc",700);
      map_cod_mc._x = 220;
      map_cod_mc._y = 20;
      _root.dbg_irda = ON;
   }
}
function fc_btn_DbgSw2ReleaseHdlr()
{
   _root.RlsFlg = ON;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   _root.dbg_mc.fc_mcp_DbgSw2ChgCol(_global.nBtnNormal);
}
function fc_btn_DbgSw3PressHdlr()
{
   MFExt.command(BID_DBG_SW3,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   _root.dbg_mc.fc_mcp_DbgSw3ChgCol(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_DbgSw3ReleaseHdlr",null);
   if(_root.dbg_irda == ON)
   {
      _root.map_cod_mc.removeMovieClip();
      _root.dbg_irda = OFF;
   }
}
function fc_btn_DbgSw3ReleaseHdlr()
{
   _root.RlsFlg = ON;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   _root.dbg_mc.fc_mcp_DbgSw3ChgCol(_global.nBtnNormal);
}
function fc_btn_DbgSw4PressHdlr()
{
   MFExt.command(BID_DBG_SW4,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   _root.dbg_mc.fc_mcp_DbgSw4ChgCol(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_DbgSw4ReleaseHdlr",null);
   if(_root.dbg_irda == ON)
   {
      _root.map_cod_mc.removeMovieClip();
      _root.dbg_irda = OFF;
   }
}
function fc_btn_DbgSw4ReleaseHdlr()
{
   _root.RlsFlg = ON;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   _root.dbg_mc.fc_mcp_DbgSw4ChgCol(_global.nBtnNormal);
}
function fc_btn_DbgSw5PressHdlr()
{
   MFExt.command(BID_DBG_SW5,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   _root.dbg_mc.fc_mcp_DbgSw5ChgCol(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_DbgSw5ReleaseHdlr",null);
   if(_root.dbg_irda == ON)
   {
      _root.map_cod_mc.removeMovieClip();
      _root.dbg_irda = OFF;
   }
}
function fc_btn_DbgSw5ReleaseHdlr()
{
   _root.RlsFlg = ON;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   _root.dbg_mc.fc_mcp_DbgSw5ChgCol(_global.nBtnNormal);
}
function fc_btn_DbgSw6PressHdlr()
{
   MFExt.command(BID_DBG_SW6,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   _root.dbg_mc.fc_mcp_DbgSw6ChgCol(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_DbgSw6ReleaseHdlr",null);
   if(_root.dbg_irda == ON)
   {
      _root.map_cod_mc.removeMovieClip();
      _root.dbg_irda = OFF;
   }
}
function fc_btn_DbgSw6ReleaseHdlr()
{
   _root.RlsFlg = ON;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   _root.dbg_mc.fc_mcp_DbgSw6ChgCol(_global.nBtnNormal);
}
function fc_btn_DbgSw7PressHdlr()
{
   MFExt.command(BID_DBG_SW7,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   _root.dbg_mc.fc_mcp_DbgSw7ChgCol(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_DbgSw7ReleaseHdlr",null);
   if(_root.dbg_irda == ON)
   {
      _root.map_cod_mc.removeMovieClip();
      _root.dbg_irda = OFF;
   }
}
function fc_btn_DbgSw7ReleaseHdlr()
{
   _root.RlsFlg = ON;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   _root.dbg_mc.fc_mcp_DbgSw7ChgCol(_global.nBtnNormal);
}
function fc_btn_DbgSw8PressHdlr()
{
   MFExt.command(BID_DBG_SW8,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   _root.dbg_mc.fc_mcp_DbgSw8ChgCol(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_DbgSw8ReleaseHdlr",null);
   if(_root.dbg_irda == ON)
   {
      _root.map_cod_mc.removeMovieClip();
      _root.dbg_irda = OFF;
   }
}
function fc_btn_DbgSw8ReleaseHdlr()
{
   _root.RlsFlg = ON;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   _root.dbg_mc.fc_mcp_DbgSw8ChgCol(_global.nBtnNormal);
}
function fc_btn_DbgSw9PressHdlr()
{
   MFExt.command(BID_DBG_SW9,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   _root.dbg_mc.fc_mcp_DbgSw9ChgCol(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_DbgSw9ReleaseHdlr",null);
   if(_root.dbg_irda == ON)
   {
      _root.map_cod_mc.removeMovieClip();
      _root.dbg_irda = OFF;
   }
}
function fc_btn_DbgSw9ReleaseHdlr()
{
   _root.RlsFlg = ON;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   _root.dbg_mc.fc_mcp_DbgSw9ChgCol(_global.nBtnNormal);
}
function fc_btn_DbgSw10PressHdlr()
{
   MFExt.command(BID_DBG_SW10,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   _root.dbg_mc.fc_mcp_DbgSw10ChgCol(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_DbgSw10ReleaseHdlr",null);
   if(_root.dbg_irda == ON)
   {
      _root.map_cod_mc.removeMovieClip();
      _root.dbg_irda = OFF;
   }
}
function fc_btn_DbgSw10ReleaseHdlr()
{
   _root.RlsFlg = ON;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   _root.dbg_mc.fc_mcp_DbgSw10ChgCol(_global.nBtnNormal);
}
function fc_btn_DbgSw11PressHdlr()
{
   MFExt.command(BID_DBG_SW11,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   _root.dbg_mc.fc_mcp_DbgSw11ChgCol(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_DbgSw11ReleaseHdlr",null);
   if(_root.dbg_irda == ON)
   {
      _root.map_cod_mc.removeMovieClip();
      _root.dbg_irda = OFF;
   }
}
function fc_btn_DbgSw11ReleaseHdlr()
{
   _root.RlsFlg = ON;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   _root.dbg_mc.fc_mcp_DbgSw11ChgCol(_global.nBtnNormal);
}
function fc_btn_DbgSw12PressHdlr()
{
   MFExt.command(BID_DBG_SW12,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   _root.dbg_mc.fc_mcp_DbgSw12ChgCol(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_DbgSw12ReleaseHdlr",null);
   if(_root.dbg_irda == ON)
   {
      _root.map_cod_mc.removeMovieClip();
      _root.dbg_irda = OFF;
   }
}
function fc_btn_DbgSw12ReleaseHdlr()
{
   _root.RlsFlg = ON;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   _root.dbg_mc.fc_mcp_DbgSw12ChgCol(_global.nBtnNormal);
}
function fc_btn_DbgSw13PressHdlr()
{
   MFExt.command(BID_DBG_SW13,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   _root.dbg_mc.fc_mcp_DbgSw13ChgCol(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_DbgSw13ReleaseHdlr",null);
   if(_root.dbg_irda == ON)
   {
      _root.map_cod_mc.removeMovieClip();
      _root.dbg_irda = OFF;
   }
}
function fc_btn_DbgSw13ReleaseHdlr()
{
   _root.RlsFlg = ON;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   _root.dbg_mc.fc_mcp_DbgSw13ChgCol(_global.nBtnNormal);
}
function fc_btn_DbgSw14PressHdlr()
{
   MFExt.command(BID_DBG_SW14,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   _root.dbg_mc.fc_mcp_DbgSw14ChgCol(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_DbgSw14ReleaseHdlr",null);
   if(_root.dbg_irda == ON)
   {
      _root.map_cod_mc.removeMovieClip();
      _root.dbg_irda = OFF;
   }
}
function fc_btn_DbgSw14ReleaseHdlr()
{
   _root.RlsFlg = ON;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   _root.dbg_mc.fc_mcp_DbgSw14ChgCol(_global.nBtnNormal);
}
function fc_btn_DbgSw15PressHdlr()
{
   MFExt.command(BID_DBG_SW15,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   _root.dbg_mc.fc_mcp_DbgSw15ChgCol(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_DbgSw15ReleaseHdlr",null);
   if(_root.dbg_irda == ON)
   {
      _root.map_cod_mc.removeMovieClip();
      _root.dbg_irda = OFF;
   }
}
function fc_btn_DbgSw15ReleaseHdlr()
{
   _root.RlsFlg = ON;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   _root.dbg_mc.fc_mcp_DbgSw15ChgCol(_global.nBtnNormal);
}
function fc_btn_DbgSw16PressHdlr()
{
   MFExt.command(BID_DBG_SW16,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   _root.dbg_mc.fc_mcp_DbgSw16ChgCol(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_DbgSw16ReleaseHdlr",null);
   if(_root.dbg_irda == ON)
   {
      _root.map_cod_mc.removeMovieClip();
      _root.dbg_irda = OFF;
   }
}
function fc_btn_DbgSw16ReleaseHdlr()
{
   _root.RlsFlg = ON;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   _root.dbg_mc.fc_mcp_DbgSw16ChgCol(_global.nBtnNormal);
}
function fc_btn_DbgSw17PressHdlr()
{
   MFExt.command(BID_DBG_SW17,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   _root.dbg_mc.fc_mcp_DbgSw17ChgCol(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_DbgSw17ReleaseHdlr",null);
   if(_root.dbg_irda == ON)
   {
      _root.map_cod_mc.removeMovieClip();
      _root.dbg_irda = OFF;
   }
}
function fc_btn_DbgSw17ReleaseHdlr()
{
   _root.RlsFlg = ON;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   _root.dbg_mc.fc_mcp_DbgSw17ChgCol(_global.nBtnNormal);
}
function fc_btn_DbgSw18PressHdlr()
{
   MFExt.command(BID_DBG_SW18,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   _root.dbg_mc.fc_mcp_DbgSw18ChgCol(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_DbgSw18ReleaseHdlr",null);
   if(_root.dbg_irda == ON)
   {
      _root.map_cod_mc.removeMovieClip();
      _root.dbg_irda = OFF;
   }
}
function fc_btn_DbgSw18ReleaseHdlr()
{
   _root.RlsFlg = ON;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   _root.dbg_mc.fc_mcp_DbgSw18ChgCol(_global.nBtnNormal);
}
function fc_btn_DbgSw19PressHdlr()
{
   MFExt.command(BID_DBG_SW19,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   _root.dbg_mc.fc_mcp_DbgSw19ChgCol(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_DbgSw19ReleaseHdlr",null);
   if(_root.dbg_irda == ON)
   {
      _root.map_cod_mc.removeMovieClip();
      _root.dbg_irda = OFF;
   }
}
function fc_btn_DbgSw19ReleaseHdlr()
{
   _root.RlsFlg = ON;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   _root.dbg_mc.fc_mcp_DbgSw19ChgCol(_global.nBtnNormal);
}
function fc_btn_DbgSw20PressHdlr()
{
   MFExt.command(BID_DBG_SW20,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   _root.dbg_mc.fc_mcp_DbgSw20ChgCol(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_DbgSw20ReleaseHdlr",null);
   if(_root.dbg_irda == ON)
   {
      _root.map_cod_mc.removeMovieClip();
      _root.dbg_irda = OFF;
   }
}
function fc_btn_DbgSw20ReleaseHdlr()
{
   _root.RlsFlg = ON;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   _root.dbg_mc.fc_mcp_DbgSw20ChgCol(_global.nBtnNormal);
}
function fc_btn_DbgSw21PressHdlr()
{
   MFExt.command(BID_DBG_SW21,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   _root.dbg_mc.fc_mcp_DbgSw21ChgCol(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_DbgSw21ReleaseHdlr",null);
   if(_root.dbg_irda == ON)
   {
      _root.map_cod_mc.removeMovieClip();
      _root.dbg_irda = OFF;
   }
}
function fc_btn_DbgSw21ReleaseHdlr()
{
   _root.RlsFlg = ON;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   _root.dbg_mc.fc_mcp_DbgSw21ChgCol(_global.nBtnNormal);
}
function fc_btn_DbgSw22PressHdlr()
{
   MFExt.command(BID_DBG_SW22,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   _root.dbg_mc.fc_mcp_DbgSw22ChgCol(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_DbgSw22ReleaseHdlr",null);
   if(_root.dbg_irda == ON)
   {
      _root.map_cod_mc.removeMovieClip();
      _root.dbg_irda = OFF;
   }
}
function fc_btn_DbgSw22ReleaseHdlr()
{
   _root.RlsFlg = ON;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   _root.dbg_mc.fc_mcp_DbgSw22ChgCol(_global.nBtnNormal);
}
function fc_btn_DbgSw23PressHdlr()
{
   MFExt.command(BID_DBG_SW23,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   _root.dbg_mc.fc_mcp_DbgSw23ChgCol(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_DbgSw23ReleaseHdlr",null);
   if(_root.dbg_irda == ON)
   {
      _root.map_cod_mc.removeMovieClip();
      _root.dbg_irda = OFF;
   }
}
function fc_btn_DbgSw23ReleaseHdlr()
{
   _root.RlsFlg = ON;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   _root.dbg_mc.fc_mcp_DbgSw23ChgCol(_global.nBtnNormal);
}
function fc_btn_DbgSw24PressHdlr()
{
   MFExt.command(BID_DBG_SW24,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   _root.dbg_mc.fc_mcp_DbgSw24ChgCol(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_DbgSw24ReleaseHdlr",null);
   if(_root.dbg_irda == ON)
   {
      _root.map_cod_mc.removeMovieClip();
      _root.dbg_irda = OFF;
   }
}
function fc_btn_DbgSw24ReleaseHdlr()
{
   _root.RlsFlg = ON;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   _root.dbg_mc.fc_mcp_DbgSw24ChgCol(_global.nBtnNormal);
}
function fc_btn_DbgSw25PressHdlr()
{
   MFExt.command(BID_DBG_SW25,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   _root.dbg_mc.fc_mcp_DbgSw25ChgCol(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_DbgSw25ReleaseHdlr",null);
   if(_root.dbg_irda == ON)
   {
      _root.map_cod_mc.removeMovieClip();
      _root.dbg_irda = OFF;
   }
}
function fc_btn_DbgSw25ReleaseHdlr()
{
   _root.RlsFlg = ON;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   _root.dbg_mc.fc_mcp_DbgSw25ChgCol(_global.nBtnNormal);
}
function fc_btn_DbgSw26PressHdlr()
{
   MFExt.command(BID_DBG_SW26,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   _root.dbg_mc.fc_mcp_DbgSw26ChgCol(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_DbgSw26ReleaseHdlr",null);
   if(_root.dbg_irda == ON)
   {
      _root.map_cod_mc.removeMovieClip();
      _root.dbg_irda = OFF;
   }
}
function fc_btn_DbgSw26ReleaseHdlr()
{
   _root.RlsFlg = ON;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   _root.dbg_mc.fc_mcp_DbgSw26ChgCol(_global.nBtnNormal);
}
function fc_btn_DbgSw27PressHdlr()
{
   MFExt.command(BID_DBG_SW27,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   _root.dbg_mc.fc_mcp_DbgSw27ChgCol(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_DbgSw27ReleaseHdlr",null);
   if(_root.dbg_irda == ON)
   {
      _root.map_cod_mc.removeMovieClip();
      _root.dbg_irda = OFF;
   }
}
function fc_btn_DbgSw27ReleaseHdlr()
{
   _root.RlsFlg = ON;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   _root.dbg_mc.fc_mcp_DbgSw27ChgCol(_global.nBtnNormal);
}
function fc_btn_DbgSw28PressHdlr()
{
   MFExt.command(BID_DBG_SW28,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   _root.dbg_mc.fc_mcp_DbgSw28ChgCol(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_DbgSw28ReleaseHdlr",null);
   if(_root.dbg_irda == ON)
   {
      _root.map_cod_mc.removeMovieClip();
      _root.dbg_irda = OFF;
   }
}
function fc_btn_DbgSw28ReleaseHdlr()
{
   _root.RlsFlg = ON;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   _root.dbg_mc.fc_mcp_DbgSw28ChgCol(_global.nBtnNormal);
}
function fc_btn_DbgSw29PressHdlr()
{
   MFExt.command(BID_DBG_SW29,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   _root.dbg_mc.fc_mcp_DbgSw29ChgCol(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_DbgSw29ReleaseHdlr",null);
   if(_root.dbg_irda == ON)
   {
      _root.map_cod_mc.removeMovieClip();
      _root.dbg_irda = OFF;
   }
}
function fc_btn_DbgSw29ReleaseHdlr()
{
   _root.RlsFlg = ON;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   _root.dbg_mc.fc_mcp_DbgSw29ChgCol(_global.nBtnNormal);
}
function fc_btn_DbgSw30PressHdlr()
{
   MFExt.command(BID_DBG_SW30,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   _root.dbg_mc.fc_mcp_DbgSw30ChgCol(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_DbgSw30ReleaseHdlr",null);
   if(_root.dbg_irda == ON)
   {
      _root.map_cod_mc.removeMovieClip();
      _root.dbg_irda = OFF;
   }
}
function fc_btn_DbgSw30ReleaseHdlr()
{
   _root.RlsFlg = ON;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   _root.dbg_mc.fc_mcp_DbgSw30ChgCol(_global.nBtnNormal);
}
function fc_btn_DbgSw31PressHdlr()
{
   MFExt.command(BID_DBG_SW31,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   _root.dbg_mc.fc_mcp_DbgSw31ChgCol(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_DbgSw31ReleaseHdlr",null);
   if(_root.dbg_irda == ON)
   {
      _root.map_cod_mc.removeMovieClip();
      _root.dbg_irda = OFF;
   }
}
function fc_btn_DbgSw31ReleaseHdlr()
{
   _root.RlsFlg = ON;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   _root.dbg_mc.fc_mcp_DbgSw31ChgCol(_global.nBtnNormal);
}
function fc_btn_DbgSw32PressHdlr()
{
   MFExt.command(BID_DBG_SW32,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   _root.dbg_mc.fc_mcp_DbgSw32ChgCol(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_DbgSw32ReleaseHdlr",null);
   if(_root.dbg_irda == ON)
   {
      _root.map_cod_mc.removeMovieClip();
      _root.dbg_irda = OFF;
   }
}
function fc_btn_DbgSw32ReleaseHdlr()
{
   _root.RlsFlg = ON;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   _root.dbg_mc.fc_mcp_DbgSw32ChgCol(_global.nBtnNormal);
}
function fc_btn_DbgNxtPressHdlr()
{
   MFExt.command(BID_DBG_NEXT,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   _root.dbg_mc.fc_mcp_DbgNxtChgCol(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_DbgNxtReleaseHdlr",null);
   if(_root.dbg_irda == ON)
   {
      _root.map_cod_mc.removeMovieClip();
      _root.dbg_irda = OFF;
   }
}
function fc_btn_DbgNxtReleaseHdlr()
{
   _root.RlsFlg = ON;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   _root.dbg_mc.fc_mcp_DbgNxtChgCol(_global.nBtnNormal);
}
function fc_btn_DbgBakPressHdlr()
{
   MFExt.command(BID_DBG_BACK,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   _root.dbg_mc.fc_mcp_DbgBakChgCol(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_DbgBakReleaseHdlr",null);
}
function fc_btn_DbgBakReleaseHdlr()
{
   _root.RlsFlg = ON;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   _root.dbg_mc.fc_mcp_DbgBakChgCol(_global.nBtnNormal);
}
function fc_btn_DbgNonPressHdlr()
{
   MFExt.command("00000",0);
}
function fc_btn_PicRDayPressHdlr()
{
   MFExt.command(BID_DISRGB_DAY,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.pic_mc.btn_day_mc.tdn == ON)
   {
      return undefined;
   }
   _root.pic_mc.btn_day_mc.gotoAndStop(_global.nBtnPress);
   _root.pic_mc.btn_day_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_PicRDayReleaseHdlr",null);
   _root.tsw_inp = _root.pic_mc.btn_day_mc;
}
function fc_btn_PicRDayReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.pic_mc.btn_day_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_PicRUpdSts();
}
function fc_btn_PicRNgtPressHdlr()
{
   MFExt.command(BID_DISRGB_NIGHT);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.pic_mc.btn_ngt_mc.tdn == ON)
   {
      return undefined;
   }
   _root.pic_mc.btn_ngt_mc.gotoAndStop(_global.nBtnPress);
   _root.pic_mc.btn_ngt_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_PicRNgtReleaseHdlr",null);
   _root.tsw_inp = _root.pic_mc.btn_ngt_mc;
}
function fc_btn_PicRNgtReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.pic_mc.btn_ngt_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_PicRUpdSts();
}
function fc_btn_PicROffPressHdlr()
{
   MFExt.command(BID_DISRGB_OFF);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.pic_mc.btn_off_mc.tdn == ON)
   {
      return undefined;
   }
   _root.pic_mc.btn_off_mc.gotoAndStop(_global.nBtnPress);
   _root.pic_mc.btn_off_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_PicROffReleaseHdlr",null);
   _root.tsw_inp = _root.pic_mc.btn_off_mc;
}
function fc_btn_PicROffReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.pic_mc.btn_off_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_PicRUpdSts();
}
function fc_btn_PicREndPressHdlr()
{
   MFExt.command(BID_DISRGB_DONE);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.pic_mc.btn_end_mc.tdn == ON)
   {
      return undefined;
   }
   _root.pic_mc.btn_end_mc.gotoAndStop(_global.nBtnPress);
   _root.pic_mc.btn_end_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_PicREndReleaseHdlr",null);
   _root.tsw_inp = _root.pic_mc.btn_end_mc;
}
function fc_btn_PicREndReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.pic_mc.btn_end_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_PicRUpdSts();
}
function fc_btn_PicRCntDPressHdlr()
{
   MFExt.command(BID_DISRGB_CONTRASTDOWN);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.pic_mc.btn_cntd_mc.tdn == ON)
   {
      return undefined;
   }
   _root.pic_mc.btn_cntd_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_PicRCntDReleaseHdlr",null);
   _root.tsw_inp = _root.pic_mc.btn_cntd_mc;
}
function fc_btn_PicRCntDReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.pic_mc.btn_cntd_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_PicRUpdSts();
}
function fc_btn_PicRCntUPressHdlr()
{
   MFExt.command(BID_DISRGB_CONTRASTUP);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.pic_mc.btn_cntu_mc.tdn == ON)
   {
      return undefined;
   }
   _root.pic_mc.btn_cntu_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_PicRCntUReleaseHdlr",null);
   _root.tsw_inp = _root.pic_mc.btn_cntu_mc;
}
function fc_btn_PicRCntUReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.pic_mc.btn_cntu_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_PicRUpdSts();
}
function fc_btn_PicRBrtDPressHdlr()
{
   MFExt.command(BID_DISRGB_BRIGHTNESSDOWN);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.pic_mc.btn_brtd_mc.tdn == ON)
   {
      return undefined;
   }
   _root.pic_mc.btn_brtd_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_PicRBrtDReleaseHdlr",null);
   _root.tsw_inp = _root.pic_mc.btn_brtd_mc;
}
function fc_btn_PicRBrtDReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.pic_mc.btn_brtd_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_PicRUpdSts();
}
function fc_btn_PicRBrtUPressHdlr()
{
   MFExt.command(BID_DISRGB_BRIGHTNESSUP);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.pic_mc.btn_brtu_mc.tdn == ON)
   {
      return undefined;
   }
   _root.pic_mc.btn_brtu_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_PicRBrtUReleaseHdlr",null);
   _root.tsw_inp = _root.pic_mc.btn_brtu_mc;
}
function fc_btn_PicRBrtUReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.pic_mc.btn_brtu_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_PicRUpdSts();
}
function fc_btn_PicRLUPressHdlr()
{
   MFExt.command(BID_DISRGB_LU);
}
function fc_btn_PicRLDPressHdlr()
{
   MFExt.command(BID_DISRGB_LD);
}
function fc_btn_PicRRUPressHdlr()
{
   MFExt.command(BID_DISRGB_RU);
}
function fc_btn_PicRRDPressHdlr()
{
   MFExt.command(BID_DISRGB_RD);
}
function fc_btn_PicNDayPressHdlr()
{
   MFExt.command(BID_DISNTSC_DAY,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.pic_mc.btn_day_mc.tdn == ON)
   {
      return undefined;
   }
   _root.pic_mc.btn_day_mc.gotoAndStop(_global.nBtnPress);
   _root.pic_mc.btn_day_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_PicNDayReleaseHdlr",null);
   _root.tsw_inp = _root.pic_mc.btn_day_mc;
}
function fc_btn_PicNDayReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.pic_mc.btn_day_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_PicNUpdSts();
}
function fc_btn_PicNNgtPressHdlr()
{
   MFExt.command(BID_DISNTSC_NIGHT);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.pic_mc.btn_ngt_mc.tdn == ON)
   {
      return undefined;
   }
   _root.pic_mc.btn_ngt_mc.gotoAndStop(_global.nBtnPress);
   _root.pic_mc.btn_ngt_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_PicNNgtReleaseHdlr",null);
   _root.tsw_inp = _root.pic_mc.btn_ngt_mc;
}
function fc_btn_PicNNgtReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.pic_mc.btn_ngt_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_PicNUpdSts();
}
function fc_btn_PicNOffPressHdlr()
{
   MFExt.command(BID_DISNTSC_OFF);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.pic_mc.btn_off_mc.tdn == ON)
   {
      return undefined;
   }
   _root.pic_mc.btn_off_mc.gotoAndStop(_global.nBtnPress);
   _root.pic_mc.btn_off_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_PicNOffReleaseHdlr",null);
   _root.tsw_inp = _root.pic_mc.btn_off_mc;
}
function fc_btn_PicNOffReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.pic_mc.btn_off_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_PicNUpdSts();
}
function fc_btn_PicNEndPressHdlr()
{
   MFExt.command(BID_DISNTSC_DONE);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.pic_mc.btn_end_mc.tdn == ON)
   {
      return undefined;
   }
   _root.pic_mc.btn_end_mc.gotoAndStop(_global.nBtnPress);
   _root.pic_mc.btn_end_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_PicNEndReleaseHdlr",null);
   _root.tsw_inp = _root.pic_mc.btn_end_mc;
}
function fc_btn_PicNEndReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.pic_mc.btn_end_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_PicNUpdSts();
}
function fc_btn_PicNCntDPressHdlr()
{
   MFExt.command(BID_DISNTSC_CONTRASTDOWN);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.pic_mc.btn_cntd_mc.tdn == ON)
   {
      return undefined;
   }
   _root.pic_mc.btn_cntd_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_PicNCntDReleaseHdlr",null);
   _root.tsw_inp = _root.pic_mc.btn_cntd_mc;
}
function fc_btn_PicNCntDReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.pic_mc.btn_cntd_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_PicNUpdSts();
}
function fc_btn_PicNCntUPressHdlr()
{
   MFExt.command(BID_DISNTSC_CONTRASTUP);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.pic_mc.btn_cntu_mc.tdn == ON)
   {
      return undefined;
   }
   _root.pic_mc.btn_cntu_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_PicNCntUReleaseHdlr",null);
   _root.tsw_inp = _root.pic_mc.btn_cntu_mc;
}
function fc_btn_PicNCntUReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.pic_mc.btn_cntu_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_PicNUpdSts();
}
function fc_btn_PicNBrtDPressHdlr()
{
   MFExt.command(BID_DISNTSC_BRIGHTNESSDOWN);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.pic_mc.btn_brtd_mc.tdn == ON)
   {
      return undefined;
   }
   _root.pic_mc.btn_brtd_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_PicNBrtDReleaseHdlr",null);
   _root.tsw_inp = _root.pic_mc.btn_brtd_mc;
}
function fc_btn_PicNBrtDReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.pic_mc.btn_brtd_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_PicNUpdSts();
}
function fc_btn_PicNBrtUPressHdlr()
{
   MFExt.command(BID_DISNTSC_BRIGHTNESSUP);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.pic_mc.btn_brtu_mc.tdn == ON)
   {
      return undefined;
   }
   _root.pic_mc.btn_brtu_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_PicNBrtUReleaseHdlr",null);
   _root.tsw_inp = _root.pic_mc.btn_brtu_mc;
}
function fc_btn_PicNBrtUReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.pic_mc.btn_brtu_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_PicNUpdSts();
}
function fc_btn_PicNColRPressHdlr()
{
   MFExt.command(BID_DISNTSC_TONERED);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.pic_mc.btn_colr_mc.tdn == ON)
   {
      return undefined;
   }
   _root.pic_mc.btn_colr_mc.gotoAndStop(_global.nBtnPress);
   _root.pic_mc.btn_colr_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_PicNColRReleaseHdlr",null);
   _root.tsw_inp = _root.pic_mc.btn_colr_mc;
}
function fc_btn_PicNColRReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.pic_mc.btn_colr_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_PicNUpdSts();
}
function fc_btn_PicNColGPressHdlr()
{
   MFExt.command(BID_DISNTSC_TONEGREEND);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.pic_mc.btn_colg_mc.tdn == ON)
   {
      return undefined;
   }
   _root.pic_mc.btn_colg_mc.gotoAndStop(_global.nBtnPress);
   _root.pic_mc.btn_colg_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_PicNColGReleaseHdlr",null);
   _root.tsw_inp = _root.pic_mc.btn_colg_mc;
}
function fc_btn_PicNColGReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.pic_mc.btn_colg_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_PicNUpdSts();
}
function fc_btn_PicNTonDPressHdlr()
{
   MFExt.command(BID_DISNTSC_COLORDOWN);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.pic_mc.btn_tond_mc.tdn == ON)
   {
      return undefined;
   }
   _root.pic_mc.btn_tond_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_PicNTonDReleaseHdlr",null);
   _root.tsw_inp = _root.pic_mc.btn_tond_mc;
}
function fc_btn_PicNTonDReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.pic_mc.btn_tond_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_PicNUpdSts();
}
function fc_btn_PicNTonUPressHdlr()
{
   MFExt.command(BID_DISNTSC_COLORUP);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.pic_mc.btn_tonu_mc.tdn == ON)
   {
      return undefined;
   }
   _root.pic_mc.btn_tonu_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_PicNTonUReleaseHdlr",null);
   _root.tsw_inp = _root.pic_mc.btn_tonu_mc;
}
function fc_btn_PicNTonUReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.pic_mc.btn_tonu_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_PicNUpdSts();
}
function fc_btn_VoiRecRptPressHdlr()
{
   MFExt.command(BID_VOICE_REPEAT,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Voi_All_Mc.btn_rpt_mc.tdn == ON)
   {
      return undefined;
   }
   Voi_All_Mc.fc_mcp_RptBtnChgCol(_global.nBtnPress);
   _root.Voi_All_Mc.btn_rpt_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_VoiRecRptReleaseHdlr",null);
   _root.tsw_inp = _root.Voi_All_Mc.btn_rpt_mc;
}
function fc_btn_VoiRecRptReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Voi_All_Mc.btn_rpt_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_VoiUpdBtn();
   fc_com_VoiUpdSts(bf_sts_Voi.STUP_VOIREC_STS_MOD);
}
function fc_btn_VoiRecCanclPressHdlr()
{
   MFExt.command(BID_VOICE_CANCEL,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Voi_All_Mc.btn_cancl_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Voi_All_Mc.fc_mcp_CanclBtnChgCol(_global.nBtnPress);
   _root.Voi_All_Mc.btn_cancl_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_VoiRecCanclReleaseHdlr",null);
   _root.tsw_inp = _root.Voi_All_Mc.btn_cancl_mc;
}
function fc_btn_VoiRecCanclReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Voi_All_Mc.btn_cancl_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_VoiUpdBtn();
   fc_com_VoiUpdSts(bf_sts_Voi.STUP_VOIREC_STS_MOD);
}
function fc_btn_VoiRecChgPressHdlr()
{
   MFExt.command(BID_VOICE_CHANGE,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Voi_All_Mc.btn_chang_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Voi_All_Mc.fc_mcp_ChgBtnChgCol(_global.nBtnPress);
   _root.Voi_All_Mc.btn_chang_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_VoiRecChgReleaseHdlr",null);
   _root.tsw_inp = _root.Voi_All_Mc.btn_chang_mc;
}
function fc_btn_VoiRecChgReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Voi_All_Mc.btn_chang_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_VoiUpdBtn();
   fc_com_VoiUpdSts(bf_sts_Voi.STUP_VOIREC_STS_MOD);
}
function fc_btn_VoiRecBckPressHdlr()
{
   MFExt.command(BID_VOICE_BACK,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Voi_All_Mc.btn_bck_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Voi_All_Mc.fc_mcp_BckBtnChgCol(_global.nBtnPress);
   _root.Voi_All_Mc.btn_bck_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_VoiRecBckReleaseHdlr",null);
   _root.tsw_inp = _root.Voi_All_Mc.btn_bck_mc;
}
function fc_btn_VoiRecBckReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Voi_All_Mc.btn_bck_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_VoiUpdBtn();
   fc_com_VoiUpdSts(bf_sts_Voi.STUP_VOIREC_STS_MOD);
}
function fc_btn_VoiRecTimPressHdlr()
{
   MFExt.command(BID_VOICE_TIME,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Voi_All_Mc.btn_tim_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Voi_All_Mc.fc_mcp_TimBtnChgCol(_global.nBtnPress);
   _root.Voi_All_Mc.btn_tim_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_VoiRecTimReleaseHdlr",null);
   _root.tsw_inp = _root.Voi_All_Mc.btn_tim_mc;
}
function fc_btn_VoiRecTimReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Voi_All_Mc.btn_tim_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_VoiUpdBtn();
   fc_com_VoiUpdSts(bf_sts_Voi.STUP_VOIREC_STS_MOD);
}
function fc_btn_VoiRecHelpLstUpPressHdlr()
{
   MFExt.command(BID_VOICE_LSTUP,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Voi_All_Mc.lst_ctrl_mc.lst_up_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Voi_All_Mc.fc_mcp_HelpLstUpBtnChgCol(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_VoiRecHelpLstUpReleaseHdlr",null);
   _root.tsw_inp = _root.Voi_All_Mc.lst_ctrl_mc.lst_up_mc;
}
function fc_btn_VoiRecHelpLstUpReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Voi_All_Mc.lst_ctrl_mc.lst_up_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_VoiUpdBtn();
   fc_com_VoiUpdSts(bf_sts_Voi.STUP_VOIREC_STS_MOD);
}
function fc_btn_VoiRecHelpLstDnPressHdlr()
{
   MFExt.command(BID_VOICE_LSTDWN,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Voi_All_Mc.lst_ctrl_mc.lst_dwn_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Voi_All_Mc.fc_mcp_HelpLstDnBtnChgCol(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_VoiRecHelpLstDnReleaseHdlr",null);
   _root.tsw_inp = _root.Voi_All_Mc.lst_ctrl_mc.lst_dwn_mc;
}
function fc_btn_VoiRecHelpLstDnReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Voi_All_Mc.lst_ctrl_mc.lst_dwn_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_VoiUpdBtn();
   fc_com_VoiUpdSts(bf_sts_Voi.STUP_VOIREC_STS_MOD);
}
function fc_btn_VoiRecLstUpPressHdlr()
{
   MFExt.command(BID_VOICE_LSTUP,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Voi_All_Mc.lst_up_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Voi_All_Mc.fc_mcp_LstUpBtnChgCol(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_VoiRecLstUpReleaseHdlr",null);
   _root.tsw_inp = _root.Voi_All_Mc.lst_up_mc;
}
function fc_btn_VoiRecLstUpReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Voi_All_Mc.lst_up_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_VoiUpdBtn();
   fc_com_VoiUpdSts(bf_sts_Voi.STUP_VOIREC_STS_MOD);
}
function fc_btn_VoiRecLstDnPressHdlr()
{
   MFExt.command(BID_VOICE_LSTDWN,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Voi_All_Mc.lst_dwn_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Voi_All_Mc.fc_mcp_LstDnBtnChgCol(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_VoiRecLstDnReleaseHdlr",null);
   _root.tsw_inp = _root.Voi_All_Mc.lst_dwn_mc;
}
function fc_btn_VoiRecLstDnReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Voi_All_Mc.lst_dwn_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_VoiUpdBtn();
   fc_com_VoiUpdSts(bf_sts_Voi.STUP_VOIREC_STS_MOD);
}
function fc_btn_VoiRevHelpSbrPressHdlr()
{
   MFExt.command(BID_VOICE_LSTSCL);
}
function fc_btn_VoiRecAvOpePressHdlr()
{
   MFExt.command(BID_VOICE_AVOPERATION,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Voi_All_Mc.btn_ope_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Voi_All_Mc.fc_mcp_AVOpeBtnChgCol(_global.nBtnPress);
   _root.Voi_All_Mc.btn_ope_mc.btn_text1.textColor = N_TXTCOLOR_BLACK;
   _root.Voi_All_Mc.btn_ope_mc.btn_text2.textColor = N_TXTCOLOR_BLACK;
   _root.Voi_All_Mc.btn_ope_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_VoiRecAvOpeReleaseHdlr",null);
   _root.tsw_inp = _root.Voi_All_Mc.btn_ope_mc;
}
function fc_btn_VoiRecAvOpeReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Voi_All_Mc.btn_ope_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_VoiUpdBtn();
   fc_com_VoiUpdSts(bf_sts_Voi.STUP_VOIREC_STS_MOD);
}
function fc_btn_VoiRecAvSrcPressHdlr()
{
   MFExt.command(BID_VOICE_AVSOURCE,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Voi_All_Mc.btn_src_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Voi_All_Mc.fc_mcp_AVSrcBtnChgCol(_global.nBtnPress);
   _root.Voi_All_Mc.btn_src_mc.btn_text1.textColor = N_TXTCOLOR_BLACK;
   _root.Voi_All_Mc.btn_src_mc.btn_text2.textColor = N_TXTCOLOR_BLACK;
   _root.Voi_All_Mc.btn_src_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_VoiRecAvSrcReleaseHdlr",null);
   _root.tsw_inp = _root.Voi_All_Mc.btn_src_mc;
}
function fc_btn_VoiRecAvSrcReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Voi_All_Mc.btn_src_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_VoiUpdBtn();
   fc_com_VoiUpdSts(bf_sts_Voi.STUP_VOIREC_STS_MOD);
}
function fc_btn_VoiRecPhonePressHdlr()
{
   MFExt.command(BID_VOICE_PHONE,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Voi_All_Mc.btn_phone_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Voi_All_Mc.fc_mcp_PhoneBtnChgCol(_global.nBtnPress);
   _root.Voi_All_Mc.btn_phone_mc.btn_text1.textColor = N_TXTCOLOR_BLACK;
   _root.Voi_All_Mc.btn_phone_mc.btn_text2.textColor = N_TXTCOLOR_BLACK;
   _root.Voi_All_Mc.btn_phone_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_VoiRecPhoneReleaseHdlr",null);
   _root.tsw_inp = _root.Voi_All_Mc.btn_phone_mc;
}
function fc_btn_VoiRecPhoneReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Voi_All_Mc.btn_phone_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_VoiUpdBtn();
   fc_com_VoiUpdSts(bf_sts_Voi.STUP_VOIREC_STS_MOD);
}
function fc_btn_VoiRecNaviPressHdlr()
{
   MFExt.command(BID_VOICE_NAVIGATION,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Voi_All_Mc.btn_nav_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Voi_All_Mc.fc_mcp_NaviBtnChgCol(_global.nBtnPress);
   _root.Voi_All_Mc.btn_nav_mc.btn_text1.textColor = N_TXTCOLOR_BLACK;
   _root.Voi_All_Mc.btn_nav_mc.btn_text2.textColor = N_TXTCOLOR_BLACK;
   _root.Voi_All_Mc.btn_nav_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_VoiRecNaviReleaseHdlr",null);
   _root.tsw_inp = _root.Voi_All_Mc.btn_nav_mc;
}
function fc_btn_VoiRecNaviReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Voi_All_Mc.btn_nav_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_VoiUpdBtn();
   fc_com_VoiUpdSts(bf_sts_Voi.STUP_VOIREC_STS_MOD);
}
function fc_btn_VoiNonPressHdlr()
{
   MFExt.command("00000");
}
function fc_btn_SoundSetBckPressHdlr()
{
   MFExt.command(BID_SOUND_BACK,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Sound_Setting_Mc.btn_back_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Sound_Setting_Mc.fc_mcp_SoundBackChgCol(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_SoundSetBckReleaseHdlr",null);
   _root.tsw_inp = _root.Sound_Setting_Mc.btn_back_mc;
}
function fc_btn_SoundSetBckReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.Sound_Setting_Mc.btn_back_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_SudUpdSts();
}
function fc_btn_SoundSet1EqSetPressHdlr()
{
   MFExt.command(BID_SOUND_EQSET,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Sound_Setting_Mc.btn_eqSet_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Sound_Setting_Mc.fc_mcp_SoundEqSetChgCol(_global.nBtnPress);
   _root.Sound_Setting_Mc.btn_eqSet_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_SoundSet1EqSetReleaseHdlr",null);
   _root.tsw_inp = _root.Sound_Setting_Mc.btn_eqSet_mc;
}
function fc_btn_SoundSet1EqSetReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.Sound_Setting_Mc.btn_eqSet_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_SudUpdSts();
}
function fc_btn_SoundSet1PosSetPressHdlr()
{
   MFExt.command(BID_SOUND_POSSET,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Sound_Setting_Mc.btn_positionSet_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Sound_Setting_Mc.fc_mcp_SoundPosSetChgCol(_global.nBtnPress);
   _root.Sound_Setting_Mc.btn_positionSet_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_SoundSet1PosSetReleaseHdlr",null);
   _root.tsw_inp = _root.Sound_Setting_Mc.btn_positionSet_mc;
}
function fc_btn_SoundSet1PosSetReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.Sound_Setting_Mc.btn_positionSet_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_SudUpdSts();
}
function fc_btn_SoundSet1LoudnessOnPressHdlr()
{
   MFExt.command(BID_SOUND_LODON,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Sound_Setting_Mc.btn_loudnessOn_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Sound_Setting_Mc.fc_mcp_SoundLoudnessOnChgCol(_global.nBtnPress);
   _root.Sound_Setting_Mc.btn_loudnessOn_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_SoundSet1LoudnessOnReleaseHdlr",null);
   _root.tsw_inp = _root.Sound_Setting_Mc.btn_loudnessOn_mc;
}
function fc_btn_SoundSet1LoudnessOnReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.Sound_Setting_Mc.btn_loudnessOn_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_SudUpdSts();
}
function fc_btn_SoundSet1LoudnessOffPressHdlr()
{
   MFExt.command(BID_SOUND_LODOFF,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Sound_Setting_Mc.btn_loudnessOff_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Sound_Setting_Mc.fc_mcp_SoundLoudnessOffChgCol(_global.nBtnPress);
   _root.Sound_Setting_Mc.btn_loudnessOff_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_SoundSet1LoudnessOffReleaseHdlr",null);
   _root.tsw_inp = _root.Sound_Setting_Mc.btn_loudnessOff_mc;
}
function fc_btn_SoundSet1LoudnessOffReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.Sound_Setting_Mc.btn_loudnessOff_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_SudUpdSts();
}
function fc_btn_SoundSet1AslHiPressHdlr()
{
   MFExt.command(BID_SOUND_ASLHI,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Sound_Setting_Mc.btn_aslHi_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Sound_Setting_Mc.fc_mcp_SoundAslHiChgCol(_global.nBtnPress);
   _root.Sound_Setting_Mc.btn_aslHi_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_SoundSet1AslHiReleaseHdlr",null);
   _root.tsw_inp = _root.Sound_Setting_Mc.btn_aslHi_mc;
}
function fc_btn_SoundSet1AslHiReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.Sound_Setting_Mc.btn_aslHi_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_SudUpdSts();
}
function fc_btn_SoundSet1AslMidPressHdlr()
{
   MFExt.command(BID_SOUND_ASLMID,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Sound_Setting_Mc.btn_aslMid_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Sound_Setting_Mc.fc_mcp_SoundAslMidChgCol(_global.nBtnPress);
   _root.Sound_Setting_Mc.btn_aslMid_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_SoundSet1AslMidReleaseHdlr",null);
   _root.tsw_inp = _root.Sound_Setting_Mc.btn_aslMid_mc;
}
function fc_btn_SoundSet1AslMidReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.Sound_Setting_Mc.btn_aslMid_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_SudUpdSts();
}
function fc_btn_SoundSet1AslLowPressHdlr()
{
   MFExt.command(BID_SOUND_ASLLOW,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Sound_Setting_Mc.btn_aslLow_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Sound_Setting_Mc.fc_mcp_SoundAslLowChgCol(_global.nBtnPress);
   _root.Sound_Setting_Mc.btn_aslLow_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_SoundSet1AslLowReleaseHdlr",null);
   _root.tsw_inp = _root.Sound_Setting_Mc.btn_aslLow_mc;
}
function fc_btn_SoundSet1AslLowReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.Sound_Setting_Mc.btn_aslLow_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_SudUpdSts();
}
function fc_btn_SoundSet1AslOffPressHdlr()
{
   MFExt.command(BID_SOUND_ASLOFF,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Sound_Setting_Mc.btn_aslOff_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Sound_Setting_Mc.fc_mcp_SoundAslOffChgCol(_global.nBtnPress);
   _root.Sound_Setting_Mc.btn_aslOff_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_SoundSet1AslOffReleaseHdlr",null);
   _root.tsw_inp = _root.Sound_Setting_Mc.btn_aslOff_mc;
}
function fc_btn_SoundSet1AslOffReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.Sound_Setting_Mc.btn_aslOff_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_SudUpdSts();
}
function fc_btn_SoundSet1SvcMinusPressHdlr()
{
   MFExt.command(BID_SOUND_SVCSMIN,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Sound_Setting_Mc.btn_svcMinus_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Sound_Setting_Mc.fc_mcp_SoundSvcMinusChgCol(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_SoundSet1SvcMinusReleaseHdlr",null);
   _root.tsw_inp = _root.Sound_Setting_Mc.btn_svcMinus_mc;
}
function fc_btn_SoundSet1SvcMinusReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.Sound_Setting_Mc.btn_svcMinus_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_SudUpdSts();
}
function fc_btn_SoundSet1SvcPlusPressHdlr()
{
   MFExt.command(BID_SOUND_SVCADD,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Sound_Setting_Mc.btn_svcPlus_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Sound_Setting_Mc.fc_mcp_SoundSvcPlusChgCol(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_SoundSet1SvcPlusReleaseHdlr",null);
   _root.tsw_inp = _root.Sound_Setting_Mc.btn_svcPlus_mc;
}
function fc_btn_SoundSet1SvcPlusReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.Sound_Setting_Mc.btn_svcPlus_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_SudUpdSts();
}
function fc_btn_SoundSet6CompactPressHdlr()
{
   MFExt.command(BID_SOUND_COMPACT,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Sound_Setting_Mc.btn_compact_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Sound_Setting_Mc.fc_mcp_SoundCoｍpactChgCol(_global.nBtnPress);
   _root.Sound_Setting_Mc.btn_compact_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_SoundSet6CompactReleaseHdlr",null);
   _root.tsw_inp = _root.Sound_Setting_Mc.btn_compact_mc;
}
function fc_btn_SoundSet6CompactReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.Sound_Setting_Mc.btn_compact_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_SudUpdSts();
}
function fc_btn_SoundSet6SedanPressHdlr()
{
   MFExt.command(BID_SOUND_SEDAN,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Sound_Setting_Mc.btn_sedan_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Sound_Setting_Mc.fc_mcp_SoundSedanChgCol(_global.nBtnPress);
   _root.Sound_Setting_Mc.btn_sedan_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_SoundSet6SedanReleaseHdlr",null);
   _root.tsw_inp = _root.Sound_Setting_Mc.btn_sedan_mc;
}
function fc_btn_SoundSet6SedanReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.Sound_Setting_Mc.btn_sedan_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_SudUpdSts();
}
function fc_btn_SoundSet6WagonPressHdlr()
{
   MFExt.command(BID_SOUND_WAGON,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Sound_Setting_Mc.btn_wagon_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Sound_Setting_Mc.fc_mcp_SoundWagonChgCol(_global.nBtnPress);
   _root.Sound_Setting_Mc.btn_wagon_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_SoundSet6WagonReleaseHdlr",null);
   _root.tsw_inp = _root.Sound_Setting_Mc.btn_wagon_mc;
}
function fc_btn_SoundSet6WagonReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.Sound_Setting_Mc.btn_wagon_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_SudUpdSts();
}
function fc_btn_SoundSet6MiniVanPressHdlr()
{
   MFExt.command(BID_SOUND_MINIVAN,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Sound_Setting_Mc.btn_miniVan_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Sound_Setting_Mc.fc_mcp_SoundMiniVanChgCol(_global.nBtnPress);
   _root.Sound_Setting_Mc.btn_miniVan_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_SoundSet6MiniVanReleaseHdlr",null);
   _root.tsw_inp = _root.Sound_Setting_Mc.btn_miniVan_mc;
}
function fc_btn_SoundSet6MiniVanReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.Sound_Setting_Mc.btn_miniVan_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_SudUpdSts();
}
function fc_btn_SoundSet6SuvPressHdlr()
{
   MFExt.command(BID_SOUND_SUV,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Sound_Setting_Mc.btn_suv_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Sound_Setting_Mc.fc_mcp_SoundSuvChgCol(_global.nBtnPress);
   _root.Sound_Setting_Mc.btn_suv_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_SoundSet6SuvReleaseHdlr",null);
   _root.tsw_inp = _root.Sound_Setting_Mc.btn_suv_mc;
}
function fc_btn_SoundSet6SuvReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.Sound_Setting_Mc.btn_miniVan_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_SudUpdSts();
}
function fc_btn_SoundSet6SmallPressHdlr()
{
   MFExt.command(BID_SOUND_SMALL,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Sound_Setting_Mc.btn_small_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Sound_Setting_Mc.fc_mcp_SoundSmallChgCol(_global.nBtnPress);
   _root.Sound_Setting_Mc.btn_small_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_SoundSet6SmallReleaseHdlr",null);
   _root.tsw_inp = _root.Sound_Setting_Mc.btn_small_mc;
}
function fc_btn_SoundSet6SmallReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.Sound_Setting_Mc.btn_small_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_SudUpdSts();
}
function fc_btn_SoundSet6TruckPressHdlr()
{
   MFExt.command(BID_SOUND_TRUCK,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Sound_Setting_Mc.btn_truck_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Sound_Setting_Mc.fc_mcp_SoundTruckChgCol(_global.nBtnPress);
   _root.Sound_Setting_Mc.btn_truck_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_SoundSet6TruckReleaseHdlr",null);
   _root.tsw_inp = _root.Sound_Setting_Mc.btn_truck_mc;
}
function fc_btn_SoundSet6TruckReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.Sound_Setting_Mc.btn_truck_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_SudUpdSts();
}
function fc_btn_SoundSet6OtherPressHdlr()
{
   MFExt.command(BID_SOUND_OTHER,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Sound_Setting_Mc.btn_other_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Sound_Setting_Mc.fc_mcp_SoundOtherChgCol(_global.nBtnPress);
   _root.Sound_Setting_Mc.btn_other_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_SoundSet6OtherReleaseHdlr",null);
   _root.tsw_inp = _root.Sound_Setting_Mc.btn_other_mc;
}
function fc_btn_SoundSet6OtherReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.Sound_Setting_Mc.btn_other_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_SudUpdSts();
}
function fc_btn_SoundSet2Eq1PressHdlr()
{
   MFExt.command(BID_SOUND_EQ1,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Sound_Setting_Mc.bnt_EQ1_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Sound_Setting_Mc.fc_mcp_SoundEQ1ChgCol(_global.nBtnPress);
   _root.Sound_Setting_Mc.bnt_EQ1_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_SoundSet2Eq1ReleaseHdlr",null);
   _root.tsw_inp = _root.Sound_Setting_Mc.bnt_EQ1_mc;
}
function fc_btn_SoundSet2Eq1ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.Sound_Setting_Mc.bnt_EQ1_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_SudUpdSts();
}
function fc_btn_SoundSet2Eq2PressHdlr()
{
   MFExt.command(BID_SOUND_EQ2,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Sound_Setting_Mc.bnt_EQ2_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Sound_Setting_Mc.fc_mcp_SoundEQ2ChgCol(_global.nBtnPress);
   _root.Sound_Setting_Mc.bnt_EQ2_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_SoundSet2Eq2ReleaseHdlr",null);
   _root.tsw_inp = _root.Sound_Setting_Mc.bnt_EQ2_mc;
}
function fc_btn_SoundSet2Eq2ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.Sound_Setting_Mc.bnt_EQ2_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_SudUpdSts();
}
function fc_btn_SoundSet2Eq3PressHdlr()
{
   MFExt.command(BID_SOUND_EQ3,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Sound_Setting_Mc.bnt_EQ3_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Sound_Setting_Mc.fc_mcp_SoundEQ3ChgCol(_global.nBtnPress);
   _root.Sound_Setting_Mc.bnt_EQ3_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_SoundSet2Eq3ReleaseHdlr",null);
   _root.tsw_inp = _root.Sound_Setting_Mc.bnt_EQ3_mc;
}
function fc_btn_SoundSet2Eq3ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.Sound_Setting_Mc.bnt_EQ3_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_SudUpdSts();
}
function fc_btn_SoundSet2Eq4PressHdlr()
{
   MFExt.command(BID_SOUND_EQ4,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Sound_Setting_Mc.bnt_EQ4_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Sound_Setting_Mc.fc_mcp_SoundEQ4ChgCol(_global.nBtnPress);
   _root.Sound_Setting_Mc.bnt_EQ4_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_SoundSet2Eq4ReleaseHdlr",null);
   _root.tsw_inp = _root.Sound_Setting_Mc.bnt_EQ4_mc;
}
function fc_btn_SoundSet2Eq4ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.Sound_Setting_Mc.bnt_EQ4_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_SudUpdSts();
}
function fc_btn_SoundSet2Eq5PressHdlr()
{
   MFExt.command(BID_SOUND_EQ5,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Sound_Setting_Mc.bnt_EQ5_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Sound_Setting_Mc.fc_mcp_SoundEQ5ChgCol(_global.nBtnPress);
   _root.Sound_Setting_Mc.bnt_EQ5_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_SoundSet2Eq5ReleaseHdlr",null);
   _root.tsw_inp = _root.Sound_Setting_Mc.bnt_EQ5_mc;
}
function fc_btn_SoundSet2Eq5ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.Sound_Setting_Mc.bnt_EQ5_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_SudUpdSts();
}
function fc_btn_SoundSet2FlatPressHdlr()
{
   MFExt.command(BID_SOUND_FLAT,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Sound_Setting_Mc.bnt_flat_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Sound_Setting_Mc.fc_mcp_SoundFlatChgCol(_global.nBtnPress);
   _root.Sound_Setting_Mc.bnt_flat_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_SoundSet2FlatReleaseHdlr",null);
   _root.tsw_inp = _root.Sound_Setting_Mc.bnt_flat_mc;
}
function fc_btn_SoundSet2FlatReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.Sound_Setting_Mc.bnt_flat_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_SudUpdSts();
}
function fc_btn_SoundSet2Ss63PressHdlr()
{
   MFExt.command(BID_SOUND_EQ63,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Sound_Setting_Mc.btn_ss63_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Sound_Setting_Mc.fc_mcp_SoundSs63ChgCol(_global.nBtnPress);
   _root.Sound_Setting_Mc.btn_ss63_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_SoundSet2Ss63ReleaseHdlr",null);
   _root.tsw_inp = _root.Sound_Setting_Mc.btn_ss63_mc;
}
function fc_btn_SoundSet2Ss63ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.Sound_Setting_Mc.btn_ss63_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_SudUpdSts();
}
function fc_btn_SoundSet2Ss125PressHdlr()
{
   MFExt.command(BID_SOUND_EQ125,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Sound_Setting_Mc.btn_ss125_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Sound_Setting_Mc.fc_mcp_SoundSs125ChgCol(_global.nBtnPress);
   _root.Sound_Setting_Mc.btn_ss125_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_SoundSet2Ss125ReleaseHdlr",null);
   _root.tsw_inp = _root.Sound_Setting_Mc.btn_ss125_mc;
}
function fc_btn_SoundSet2Ss125ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.Sound_Setting_Mc.btn_ss125_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_SudUpdSts();
}
function fc_btn_SoundSet2Ss250PressHdlr()
{
   MFExt.command(BID_SOUND_EQ250,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Sound_Setting_Mc.btn_ss250_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Sound_Setting_Mc.fc_mcp_SoundSs250ChgCol(_global.nBtnPress);
   _root.Sound_Setting_Mc.btn_ss250_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_SoundSet2Ss250ReleaseHdlr",null);
   _root.tsw_inp = _root.Sound_Setting_Mc.btn_ss250_mc;
}
function fc_btn_SoundSet2Ss250ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.Sound_Setting_Mc.btn_ss250_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_SudUpdSts();
}
function fc_btn_SoundSet2Ss500PressHdlr()
{
   MFExt.command(BID_SOUND_EQ500,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Sound_Setting_Mc.btn_ss500_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Sound_Setting_Mc.fc_mcp_SoundSs500ChgCol(_global.nBtnPress);
   _root.Sound_Setting_Mc.btn_ss500_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_SoundSet2Ss500ReleaseHdlr",null);
   _root.tsw_inp = _root.Sound_Setting_Mc.btn_ss500_mc;
}
function fc_btn_SoundSet2Ss500ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.Sound_Setting_Mc.btn_ss500_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_SudUpdSts();
}
function fc_btn_SoundSet2Ss1kPressHdlr()
{
   MFExt.command(BID_SOUND_EQ1K,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Sound_Setting_Mc.btn_ss1k_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Sound_Setting_Mc.fc_mcp_SoundSs1kChgCol(_global.nBtnPress);
   _root.Sound_Setting_Mc.btn_ss1k_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_SoundSet2Ss1kReleaseHdlr",null);
   _root.tsw_inp = _root.Sound_Setting_Mc.btn_ss1k_mc;
}
function fc_btn_SoundSet2Ss1kReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.Sound_Setting_Mc.btn_ss1k_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_SudUpdSts();
}
function fc_btn_SoundSet2Ss4kPressHdlr()
{
   MFExt.command(BID_SOUND_EQ4K,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Sound_Setting_Mc.btn_ss4k_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Sound_Setting_Mc.fc_mcp_SoundSs4kChgCol(_global.nBtnPress);
   _root.Sound_Setting_Mc.btn_ss4k_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_SoundSet2Ss4kReleaseHdlr",null);
   _root.tsw_inp = _root.Sound_Setting_Mc.btn_ss4k_mc;
}
function fc_btn_SoundSet2Ss4kReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.Sound_Setting_Mc.btn_ss4k_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_SudUpdSts();
}
function fc_btn_SoundSet2Ss12kPressHdlr()
{
   MFExt.command(BID_SOUND_EQ12K,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Sound_Setting_Mc.btn_ss12k_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Sound_Setting_Mc.fc_mcp_SoundSs12kChgCol(_global.nBtnPress);
   _root.Sound_Setting_Mc.btn_ss12k_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_SoundSet2Ss12kReleaseHdlr",null);
   _root.tsw_inp = _root.Sound_Setting_Mc.btn_ss12k_mc;
}
function fc_btn_SoundSet2Ss12kReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.Sound_Setting_Mc.btn_ss12k_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_SudUpdSts();
}
function fc_btn_SoundSet2LevelUPressHdlr()
{
   MFExt.command(BID_SOUND_EQ63LVUP,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Sound_Setting_Mc.bnt_levelU_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Sound_Setting_Mc.fc_mcp_SoundLevelUChgCol(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_SoundSet2LevelUReleaseHdlr",null);
   _root.tsw_inp = _root.Sound_Setting_Mc.bnt_levelU_mc;
}
function fc_btn_SoundSet2LevelUReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.Sound_Setting_Mc.bnt_levelU_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_SudUpdSts();
}
function fc_btn_SoundSet2LevelDPressHdlr()
{
   MFExt.command(BID_SOUND_EQ63LVDWN,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Sound_Setting_Mc.bnt_levelD_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Sound_Setting_Mc.fc_mcp_SoundLevelDChgCol(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_SoundSet2LevelDReleaseHdlr",null);
   _root.tsw_inp = _root.Sound_Setting_Mc.bnt_levelD_mc;
}
function fc_btn_SoundSet2LevelDReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.Sound_Setting_Mc.bnt_levelD_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_SudUpdSts();
}
function fc_btn_SoundSet2EQdirPressHdlr()
{
   var _loc2_ = new Array();
   var _loc5_;
   var _loc4_;
   var _loc6_;
   var _loc3_ = false;
   _loc3_ = _root.getDirectpos(_root.Sound_Setting_Mc.bnt_EQdir_mc._xmouse,_root.Sound_Setting_Mc.bnt_EQdir_mc._height - _root.Sound_Setting_Mc.bnt_EQdir_mc._ymouse,7,21,_root.Sound_Setting_Mc.bnt_EQdir_mc._height,_root.Sound_Setting_Mc.bnt_EQdir_mc._width,_loc2_);
   if(_loc3_ == false)
   {
      MFExt.command("00000",0);
      return undefined;
   }
   _loc5_ = _root.setFormZero(String(_loc2_[0]),3);
   _loc4_ = _root.setFormZero(String(_loc2_[1] + 1),3);
   str = "2" + N_DSP_SUD_EQP + _loc5_ + _loc4_;
   MFExt.command(str,0);
   MFExt.command("00002",0);
}
function fc_btn_SoundSet2EQDirMoveHdlr()
{
   var _loc2_ = new Array();
   var _loc5_;
   var _loc4_;
   var _loc6_;
   var _loc3_ = false;
   _loc3_ = _root.getDirectpos(_root.Sound_Setting_Mc.bnt_EQdir_mc._xmouse,_root.Sound_Setting_Mc.bnt_EQdir_mc._height - _root.Sound_Setting_Mc.bnt_EQdir_mc._ymouse,7,21,_root.Sound_Setting_Mc.bnt_EQdir_mc._height,_root.Sound_Setting_Mc.bnt_EQdir_mc._width,_loc2_);
   if(_loc3_ == false)
   {
      return undefined;
   }
   _loc5_ = _root.setFormZero(String(_loc2_[0]),3);
   _loc4_ = _root.setFormZero(String(_loc2_[1] + 1),3);
   str = "2" + N_DSP_SUD_EQM + _loc5_ + _loc4_;
   MFExt.command(str,0);
}
function fc_btn_SoundSet2EQdirReleaseHdlr()
{
   var _loc2_ = new Array();
   var _loc5_;
   var _loc4_;
   var _loc6_;
   var _loc3_ = false;
   _loc3_ = _root.getDirectpos(_root.Sound_Setting_Mc.bnt_EQdir_mc._xmouse,_root.Sound_Setting_Mc.bnt_EQdir_mc._height - _root.Sound_Setting_Mc.bnt_EQdir_mc._ymouse,7,21,_root.Sound_Setting_Mc.bnt_EQdir_mc._height,_root.Sound_Setting_Mc.bnt_EQdir_mc._width,_loc2_);
   if(_loc3_ == false)
   {
      return undefined;
   }
   _loc5_ = _root.setFormZero(String(_loc2_[0]),3);
   _loc4_ = _root.setFormZero(String(_loc2_[1] + 1),3);
   str = "2" + N_DSP_SUD_EQR + _loc5_ + _loc4_;
   MFExt.command(str,0);
}
function fc_btn_SudNonPressHdlr()
{
   MFExt.command("00000");
}
function fc_btn_SoundSet4PosLPressHdlr()
{
   MFExt.command(BID_SOUND_POSFL,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Sound_Setting_Mc.btn_posL_mc.tdn == ON)
   {
      return undefined;
   }
   _root.startBtnInterval(this,"fc_btn_SoundSet4PosLReleaseHdlr",null);
   _root.tsw_inp = _root.Sound_Setting_Mc.btn_posL_mc;
}
function fc_btn_SoundSet4PosLReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.Sound_Setting_Mc.btn_posL_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_SudUpdSts();
}
function fc_btn_SoundSet4PosRPressHdlr()
{
   MFExt.command(BID_SOUND_POSFR,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Sound_Setting_Mc.btn_posR_mc.tdn == ON)
   {
      return undefined;
   }
   _root.startBtnInterval(this,"fc_btn_SoundSet4PosRReleaseHdlr",null);
   _root.tsw_inp = _root.Sound_Setting_Mc.btn_posR_mc;
}
function fc_btn_SoundSet4PosRReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.Sound_Setting_Mc.btn_posR_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_SudUpdSts();
}
function fc_btn_SoundSet4PosBPressHdlr()
{
   MFExt.command(BID_SOUND_POSREAR,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Sound_Setting_Mc.btn_posB_mc.tdn == ON)
   {
      return undefined;
   }
   _root.startBtnInterval(this,"fc_btn_SoundSet4PosBReleaseHdlr",null);
   _root.tsw_inp = _root.Sound_Setting_Mc.btn_posB_mc;
}
function fc_btn_SoundSet4PosBReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.Sound_Setting_Mc.btn_posB_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_SudUpdSts();
}
function fc_btn_SoundSet4OffPressHdlr()
{
   MFExt.command(BID_SOUND_OFF,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Sound_Setting_Mc.btn_off_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Sound_Setting_Mc.btn_off_mc.gotoAndStop(_global.nBtnPress);
   _root.Sound_Setting_Mc.btn_off_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_SoundSet4OffReleaseHdlr",null);
   _root.tsw_inp = _root.Sound_Setting_Mc.btn_off_mc;
}
function fc_btn_SoundSet4OffReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.Sound_Setting_Mc.btn_off_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_SudUpdSts();
}
function fc_btn_SoundSet4VecTypePressHdlr()
{
   MFExt.command(BID_SOUND_CARTYPE,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Sound_Setting_Mc.btn_VecType_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Sound_Setting_Mc.btn_VecType_mc.gotoAndStop(_global.nBtnPress);
   _root.Sound_Setting_Mc.btn_VecType_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_SoundSet4VecTypeReleaseHdlr",null);
   _root.tsw_inp = _root.Sound_Setting_Mc.btn_VecType_mc;
}
function fc_btn_SoundSet4VecTypeReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.Sound_Setting_Mc.btn_VecType_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_SudUpdSts();
   var _loc3_ = [_root.Sound_Setting_Mc.btn_VecType_mc.Skin_BtnBg_Mc];
   fc_CautionBtn_SkinChgHdlr(_loc3_);
   _global.MFExt.doGC();
}
function fc_btn_SoundSet4FadBalPressHdlr()
{
   MFExt.command(BID_SOUND_FADERBALCE,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Sound_Setting_Mc.btn_faderBal_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Sound_Setting_Mc.btn_faderBal_mc.gotoAndStop(_global.nBtnPress);
   _root.Sound_Setting_Mc.btn_faderBal_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_SoundSet4FadBalReleaseHdlr",null);
   _root.tsw_inp = _root.Sound_Setting_Mc.btn_faderBal_mc;
}
function fc_btn_SoundSet4FadBalReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.Sound_Setting_Mc.btn_faderBal_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_SudUpdSts();
}
function fc_btn_SoundSet5BalLPressHdlr()
{
   MFExt.command(BID_SOUND_BALL,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Sound_Setting_Mc.btn_balL_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Sound_Setting_Mc.fc_mcp_SoundBalLChgCol(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_SoundSet5BalLReleaseHdlr",null);
   _root.tsw_inp = _root.Sound_Setting_Mc.btn_balL_mc;
}
function fc_btn_SoundSet5BalLReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.Sound_Setting_Mc.btn_balL_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_SudUpdSts();
}
function fc_btn_SoundSet5BalRPressHdlr()
{
   MFExt.command(BID_SOUND_BALR,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Sound_Setting_Mc.btn_balR_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Sound_Setting_Mc.fc_mcp_SoundBalRChgCol(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_SoundSet5BalRReleaseHdlr",null);
   _root.tsw_inp = _root.Sound_Setting_Mc.btn_balR_mc;
}
function fc_btn_SoundSet5BalRReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.Sound_Setting_Mc.btn_balR_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_SudUpdSts();
}
function fc_btn_SoundSet5FadUPressHdlr()
{
   MFExt.command(BID_SOUND_FADF,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Sound_Setting_Mc.btn_fadU_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Sound_Setting_Mc.fc_mcp_SoundFadUChgCol(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_SoundSet5FadUReleaseHdlr",null);
   _root.tsw_inp = _root.Sound_Setting_Mc.btn_fadU_mc;
}
function fc_btn_SoundSet5FadUReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.Sound_Setting_Mc.btn_fadU_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_SudUpdSts();
}
function fc_btn_SoundSet5FadDPressHdlr()
{
   MFExt.command(BID_SOUND_FADR,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Sound_Setting_Mc.btn_fadD_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Sound_Setting_Mc.fc_mcp_SoundFadDChgCol(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_SoundSet5FadDReleaseHdlr",null);
   _root.tsw_inp = _root.Sound_Setting_Mc.btn_fadD_mc;
}
function fc_btn_SoundSet5FadDReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.Sound_Setting_Mc.btn_fadD_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_SudUpdSts();
}
function fc_btn_SoundSet5CenPressHdlr()
{
   MFExt.command(BID_SOUND_CENTER,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Sound_Setting_Mc.btn_center_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Sound_Setting_Mc.fc_mcp_SoundCenterChgCol(_global.nBtnPress);
   _root.Sound_Setting_Mc.btn_center_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_SoundSet5CenReleaseHdlr",null);
   _root.tsw_inp = _root.Sound_Setting_Mc.btn_center_mc;
}
function fc_btn_SoundSet5CenReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.Sound_Setting_Mc.btn_center_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_SudUpdSts();
}
function fc_btn_SoundSet5VchTypePressHdlr()
{
   MFExt.command(BID_SOUND_CARTYPE,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Sound_Setting_Mc.btn_VecType_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Sound_Setting_Mc.btn_VecType_mc.gotoAndStop(_global.nBtnPress);
   _root.Sound_Setting_Mc.btn_VecType_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_SoundSet5VchTypeReleaseHdlr",null);
   _root.tsw_inp = _root.Sound_Setting_Mc.btn_VecType_mc;
}
function fc_btn_SoundSet5VchTypeReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.Sound_Setting_Mc.btn_VecType_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_SudUpdSts();
}
function fc_btn_SoundSet5PosPressHdlr()
{
   MFExt.command(BID_SOUND_POSITION,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Sound_Setting_Mc.btn_position_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Sound_Setting_Mc.btn_position_mc.gotoAndStop(_global.nBtnPress);
   _root.Sound_Setting_Mc.btn_position_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_SoundSet5PosReleaseHdlr",null);
   _root.tsw_inp = _root.Sound_Setting_Mc.btn_position_mc;
}
function fc_btn_SoundSet5PosReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.Sound_Setting_Mc.btn_position_mc.tdn == ON)
   {
      return undefined;
   }
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   fc_com_SudUpdSts();
}
function fc_btn_SoundSet5ScaPressHdlr()
{
   var _loc2_ = new Array();
   var _loc5_;
   var _loc4_;
   var _loc6_;
   var _loc3_ = false;
   _loc3_ = _root.getDirectpos(_root.Sound_Setting_Mc.btn_scale_mc._xmouse,_root.Sound_Setting_Mc.btn_scale_mc._ymouse,31,31,_root.Sound_Setting_Mc.btn_scale_mc._height,_root.Sound_Setting_Mc.btn_scale_mc._width,_loc2_);
   if(_loc3_ == false)
   {
      MFExt.command("00000",0);
      return undefined;
   }
   if(_root.nBalance == _loc2_[0] + 1 && _root.nFader == _loc2_[1] + 1)
   {
      MFExt.command("00002",0);
      return undefined;
   }
   _loc5_ = _root.setFormZero(String(_loc2_[0]),3);
   _loc4_ = _root.setFormZero(String(_loc2_[1] + 1),3);
   str = "2" + N_DSP_SUD_FADBALP + _loc5_ + _loc4_;
   MFExt.command(str,0);
   MFExt.command("00002",0);
}
function fc_btn_SoundSet5ScaMoveHdlr()
{
   var _loc2_ = new Array();
   var _loc5_;
   var _loc4_;
   var _loc6_;
   var _loc3_ = false;
   _loc3_ = _root.getDirectpos(_root.Sound_Setting_Mc.btn_scale_mc._xmouse,_root.Sound_Setting_Mc.btn_scale_mc._ymouse,31,31,_root.Sound_Setting_Mc.btn_scale_mc._height,_root.Sound_Setting_Mc.btn_scale_mc._width,_loc2_);
   if(_loc3_ == false)
   {
      return undefined;
   }
   if(_root.nBalance == _loc2_[0] + 1 && _root.nFader == _loc2_[1] + 1)
   {
      return undefined;
   }
   _loc5_ = _root.setFormZero(String(_loc2_[0]),3);
   _loc4_ = _root.setFormZero(String(_loc2_[1] + 1),3);
   str = "2" + N_DSP_SUD_FADBALM + _loc5_ + _loc4_;
   MFExt.command(str,0);
}
function fc_btn_AltBtn1PressHdlr()
{
   MFExt.command(tb_com_Alt[bf_com_AltMng.last][ALT_IDX_BTNID1]);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(alt_mc.btn1_mc.tdn == ON)
   {
      return undefined;
   }
   alt_mc.btn1_mc.gotoAndStop(_global.nBtnPress);
   alt_mc.btn1_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   alt_mc.btn1_mc.btn_text1.textColor = N_TXTCOLOR_BLACK;
   alt_mc.btn1_mc.btn_text2.textColor = N_TXTCOLOR_BLACK;
   alt_mc.btn1_mc.btn_text3.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_AltBtn1ReleaseHdlr",null);
   _root.tsw_inp = alt_mc.btn1_mc;
}
function fc_btn_AltBtn1ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(alt_mc.btn1_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_SetBtn(alt_mc.btn1_mc,Number(bf_sts_Alt.STUP_ALT_BTN_BTN1));
   fc_com_AltBtnSkinChgHdlr(alt_mc.btn1_mc);
}
function fc_btn_AltBtn2PressHdlr()
{
   MFExt.command(tb_com_Alt[bf_com_AltMng.last][ALT_IDX_BTNID2]);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(alt_mc.btn2_mc.tdn == ON)
   {
      return undefined;
   }
   alt_mc.btn2_mc.gotoAndStop(_global.nBtnPress);
   alt_mc.btn2_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   alt_mc.btn2_mc.btn_text1.textColor = N_TXTCOLOR_BLACK;
   alt_mc.btn2_mc.btn_text2.textColor = N_TXTCOLOR_BLACK;
   alt_mc.btn2_mc.btn_text3.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_AltBtn2ReleaseHdlr",null);
   _root.tsw_inp = alt_mc.btn2_mc;
}
function fc_btn_AltBtn2ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(alt_mc.btn2_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_SetBtn(alt_mc.btn2_mc,Number(bf_sts_Alt.STUP_ALT_BTN_BTN2));
   fc_com_AltBtnSkinChgHdlr(alt_mc.btn2_mc);
}
function fc_btn_AltBtn3PressHdlr()
{
   MFExt.command(tb_com_Alt[bf_com_AltMng.last][ALT_IDX_BTNID3]);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(alt_mc.btn3_mc.tdn == ON)
   {
      return undefined;
   }
   alt_mc.btn3_mc.gotoAndStop(_global.nBtnPress);
   alt_mc.btn3_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   alt_mc.btn3_mc.btn_text1.textColor = N_TXTCOLOR_BLACK;
   alt_mc.btn3_mc.btn_text2.textColor = N_TXTCOLOR_BLACK;
   alt_mc.btn3_mc.btn_text3.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_AltBtn3ReleaseHdlr",null);
   _root.tsw_inp = alt_mc.btn3_mc;
}
function fc_btn_AltBtn3ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(alt_mc.btn3_mc.tdn == ON)
   {
      return undefined;
   }
   fc_com_SetBtn(alt_mc.btn3_mc,Number(bf_sts_Alt.STUP_ALT_BTN_BTN3));
   fc_com_AltBtnSkinChgHdlr(alt_mc.btn3_mc);
}
function fc_com_AltBtnNonPressHdlr()
{
   MFExt.command("00000");
}
function fc_com_AltBtnSkinChgHdlr(mcSkinChgBtn)
{
   _root.ColorCh_mc1 = [mcSkinChgBtn];
   if(nCurrentSkin == N_SKIN_BLUE)
   {
      ColorCh_Cmd(_root.ColorCh_mc1,ColorSet_Blue1);
   }
   else if(nCurrentSkin == N_SKIN_GREEN)
   {
      ColorCh_Cmd(_root.ColorCh_mc1,ColorSet_Green1);
   }
   else if(nCurrentSkin == N_SKIN_AMBER)
   {
      ColorCh_Cmd(_root.ColorCh_mc1,ColorSet_Amber1);
   }
}
function fc_btn_HfConCanPressHdlr()
{
   MFExt.command(BID_BTHF_CANCEL,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfCon_Mc.btn_cancel_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfCon_Mc.fc_mcp_CancelChgCol(_global.nBtnPress);
   _root.All_HfCon_Mc.btn_cancel_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_HfConCanReleaseHdlr",null);
   _root.tsw_inp = _root.All_HfCon_Mc.btn_cancel_mc;
}
function fc_btn_HfConCanReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.All_HfCon_Mc.btn_cancel_mc.tdn == ON)
   {
      return undefined;
   }
   _root.All_HfCon_Mc.fc_mcp_CancelChgCol(_global.nBtnNormal);
   _root.All_HfCon_Mc.btn_cancel_mc.btn_text.textColor = N_TXTCOLOR_WHITE;
}
function fc_btn_AmSetClosePressHdlr()
{
   MFExt.command(BID_AMSET_BAK,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Am_Setting_Mc.btn_close_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Am_Setting_Mc.fc_mcp_AmSetCloseChgCol(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_AmSetCloseReleaseHdlr",null);
   _root.tsw_inp = _root.Am_Setting_Mc.btn_close_mc;
}
function fc_btn_AmSetCloseReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Am_Setting_Mc.btn_close_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Am_Setting_Mc.fc_mcp_AmSetCloseChgCol(_global.nBtnNormal);
}
function fc_btn_AmSetAuto1PressHdlr()
{
   MFExt.command(BID_AMSET_AUT1,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Am_Setting_Mc.btn_auto1_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Am_Setting_Mc.fc_mcp_AmSetAuto1ChgCol(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_AmSetAuto1ReleaseHdlr",null);
   _root.tsw_inp = _root.Am_Setting_Mc.btn_auto1_mc;
}
function fc_btn_AmSetAuto1ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Am_Setting_Mc.btn_auto1_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Am_Setting_Mc.fc_mcp_AmSetAuto1ChgCol(_global.nBtnNormal);
}
function fc_btn_AmSetAuto2PressHdlr()
{
   MFExt.command(BID_AMSET_AUT2,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Am_Setting_Mc.btn_auto2_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Am_Setting_Mc.fc_mcp_AmSetAuto2ChgCol(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_AmSetAuto2ReleaseHdlr",null);
   _root.tsw_inp = _root.Am_Setting_Mc.btn_auto2_mc;
}
function fc_btn_AmSetAuto2ReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Am_Setting_Mc.btn_auto2_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Am_Setting_Mc.fc_mcp_AmSetAuto2ChgCol(_global.nBtnNormal);
}
function fc_btn_AmSetOffPressHdlr()
{
   MFExt.command(BID_AMSET_OFF,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Am_Setting_Mc.btn_off_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Am_Setting_Mc.fc_mcp_AmSetOffChgCol(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_AmSetOffReleaseHdlr",null);
   _root.tsw_inp = _root.Am_Setting_Mc.btn_off_mc;
}
function fc_btn_AmSetOffReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Am_Setting_Mc.btn_off_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Am_Setting_Mc.fc_mcp_AmSetOffChgCol(_global.nBtnNormal);
}
function fc_btn_AmSetAutoPPressHdlr()
{
   MFExt.command(BID_AMSET_AUTP,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Am_Setting_Mc.btn_autoP_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Am_Setting_Mc.fc_mcp_AmSetAutoPChgCol(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_AmSetAutoPReleaseHdlr",null);
   _root.tsw_inp = _root.Am_Setting_Mc.btn_autoP_mc;
}
function fc_btn_AmSetAutoPReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Am_Setting_Mc.btn_autoP_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Am_Setting_Mc.fc_mcp_AmSetAutoPChgCol(_global.nBtnNormal);
}
function fc_btn_FmSetClosePressHdlr()
{
   MFExt.command(BID_FMSET_BAK,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Fm_Setting_Mc.btn_close_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Fm_Setting_Mc.fc_mcp_FmSetCloseChgCol(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_FmSetCloseReleaseHdlr",null);
   _root.tsw_inp = _root.Fm_Setting_Mc.btn_close_mc;
}
function fc_btn_FmSetCloseReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Fm_Setting_Mc.btn_close_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Fm_Setting_Mc.fc_mcp_FmSetCloseChgCol(_global.nBtnNormal);
}
function fc_btn_FmSetAuto1PressHdlr()
{
   MFExt.command(BID_FMSET_AUT1,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Fm_Setting_Mc.btn_auto1_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Fm_Setting_Mc.fc_mcp_FmSetAuto1ChgCol(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_FmSetAuto1ReleaseHdlr",null);
   _root.tsw_inp = _root.Fm_Setting_Mc.btn_auto1_mc;
}
function fc_btn_FmSetAuto1ReleaseHdlr()
{
   _root.RlsFlg = ON;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Fm_Setting_Mc.btn_auto1_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Fm_Setting_Mc.fc_mcp_FmSetAuto1ChgCol(_global.nBtnNormal);
}
function fc_btn_FmSetAuto2PressHdlr()
{
   MFExt.command(BID_FMSET_AUT2,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Fm_Setting_Mc.btn_auto2_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Fm_Setting_Mc.fc_mcp_FmSetAuto2ChgCol(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_FmSetAuto2ReleaseHdlr",null);
   _root.tsw_inp = _root.Fm_Setting_Mc.btn_auto2_mc;
}
function fc_btn_FmSetAuto2ReleaseHdlr()
{
   _root.RlsFlg = ON;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Fm_Setting_Mc.btn_auto2_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Fm_Setting_Mc.fc_mcp_FmSetAuto2ChgCol(_global.nBtnNormal);
}
function fc_btn_FmSetOffPressHdlr()
{
   MFExt.command(BID_FMSET_OFF,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Fm_Setting_Mc.btn_off_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Fm_Setting_Mc.fc_mcp_FmSetOffChgCol(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_FmSetOffReleaseHdlr",null);
   _root.tsw_inp = _root.Fm_Setting_Mc.btn_off_mc;
}
function fc_btn_FmSetOffReleaseHdlr()
{
   _root.RlsFlg = ON;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Fm_Setting_Mc.btn_off_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Fm_Setting_Mc.fc_mcp_FmSetOffChgCol(_global.nBtnNormal);
}
function fc_btn_FmSetAutoPPressHdlr()
{
   MFExt.command(BID_FMSET_AUTP,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Fm_Setting_Mc.btn_autoP_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Fm_Setting_Mc.fc_mcp_FmSetAutoPChgCol(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_FmSetAutoPReleaseHdlr",null);
   _root.tsw_inp = _root.Fm_Setting_Mc.btn_autoP_mc;
}
function fc_btn_FmSetAutoPReleaseHdlr()
{
   _root.RlsFlg = ON;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Fm_Setting_Mc.btn_autoP_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Fm_Setting_Mc.fc_mcp_FmSetAutoPChgCol(_global.nBtnNormal);
}
function fc_btn_FmSetRadioIdPressHdlr()
{
   MFExt.command(BID_FMSET_RDOID,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Fm_Setting_Mc.btn_radioId_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Fm_Setting_Mc.fc_mcp_FmSetRadioIdChgCol(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_FmSetRadioIdReleaseHdlr",null);
   _root.tsw_inp = _root.Fm_Setting_Mc.btn_radioId_mc;
}
function fc_btn_FmSetRadioIdReleaseHdlr()
{
   _root.RlsFlg = ON;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Fm_Setting_Mc.btn_radioId_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Fm_Setting_Mc.fc_mcp_FmSetRadioIdChgCol(_global.nBtnNormal);
}
function fc_btn_FmSetBackPressHdlr()
{
   MFExt.command(BID_FMSET_BAK,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Fm_Setting_Mc.btn_back_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Fm_Setting_Mc.fc_mcp_FmSetBackChgCol(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_FmSetBackReleaseHdlr",null);
   _root.tsw_inp = _root.Fm_Setting_Mc.btn_back_mc;
}
function fc_btn_FmSetBackReleaseHdlr()
{
   _root.RlsFlg = ON;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Fm_Setting_Mc.btn_back_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Fm_Setting_Mc.fc_mcp_FmSetBackChgCol(_global.nBtnNormal);
}
function fc_btn_CdSetClosePressHdlr()
{
   MFExt.command(BID_CDSET_BAK,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Cd_Setting_Mc.btn_close_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Cd_Setting_Mc.fc_mcp_CdSetCloseChgCol(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_CdSetCloseReleaseHdlr",null);
   _root.tsw_inp = _root.Cd_Setting_Mc.btn_close_mc;
}
function fc_btn_CdSetCloseReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Cd_Setting_Mc.btn_close_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Cd_Setting_Mc.fc_mcp_CdSetCloseChgCol(_global.nBtnNormal);
}
function fc_btn_CdSetRptOnPressHdlr()
{
   MFExt.command(BID_CDSET_RPTON,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Cd_Setting_Mc.btn_RptOn_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Cd_Setting_Mc.fc_mcp_CdSetRptOnChgCol(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_CdSetRptOnReleaseHdlr",null);
   _root.tsw_inp = _root.Cd_Setting_Mc.btn_RptOn_mc;
}
function fc_btn_CdSetRptOnReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Cd_Setting_Mc.btn_RptOn_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Cd_Setting_Mc.fc_mcp_CdSetRptOnChgCol(_global.nBtnNormal);
}
function fc_btn_CdSetRptOffPressHdlr()
{
   MFExt.command(BID_CDSET_RPTOFF,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Cd_Setting_Mc.btn_RptOff_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Cd_Setting_Mc.fc_mcp_CdSetRptOffChgCol(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_CdSetRptOffReleaseHdlr",null);
   _root.tsw_inp = _root.Cd_Setting_Mc.btn_RptOff_mc;
}
function fc_btn_CdSetRptOffReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Cd_Setting_Mc.btn_RptOff_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Cd_Setting_Mc.fc_mcp_CdSetRptOffChgCol(_global.nBtnNormal);
}
function fc_btn_CdSetRadOnPressHdlr()
{
   MFExt.command(BID_CDSET_RADON,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Cd_Setting_Mc.btn_RadOn_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Cd_Setting_Mc.fc_mcp_CdSetRadOnChgCol(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_CdSetRadOnReleaseHdlr",null);
   _root.tsw_inp = _root.Cd_Setting_Mc.btn_RadOn_mc;
}
function fc_btn_CdSetRadOnReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Cd_Setting_Mc.btn_RadOn_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Cd_Setting_Mc.fc_mcp_CdSetRadOnChgCol(_global.nBtnNormal);
}
function fc_btn_CdSetRadOffPressHdlr()
{
   MFExt.command(BID_CDSET_RADOFF,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Cd_Setting_Mc.btn_RadOff_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Cd_Setting_Mc.fc_mcp_CdSetRadOffChgCol(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_CdSetRadOffReleaseHdlr",null);
   _root.tsw_inp = _root.Cd_Setting_Mc.btn_RadOff_mc;
}
function fc_btn_CdSetRadOffReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Cd_Setting_Mc.btn_RadOff_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Cd_Setting_Mc.fc_mcp_CdSetRadOffChgCol(_global.nBtnNormal);
}
function fc_btn_Mp3SetClosePressHdlr()
{
   MFExt.command(BID_MP3SET_BAK,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Mp3_Setting_Mc.btn_close_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Mp3_Setting_Mc.fc_mcp_Mp3SetCloseChgCol(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_Mp3SetCloseReleaseHdlr",null);
   _root.tsw_inp = _root.Cd_Setting_Mc.btn_close_mc;
}
function fc_btn_Mp3SetCloseReleaseHdlr()
{
   _root.RlsFlg = ON;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Mp3_Setting_Mc.btn_close_mc.tdn == ON)
   {
      return undefined;
   }
   _root.Mp3_Setting_Mc.fc_mcp_Mp3SetCloseChgCol(_global.nBtnNormal);
}
function fc_btn_Mp3SetRptFldPressHdlr()
{
   MFExt.command(BID_MP3SET_RPTFON,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Mp3_Setting_Mc.btn_rpt_folder.tdn == ON)
   {
      return undefined;
   }
   _root.Mp3_Setting_Mc.fc_mcp_Mp3SetRptFldChgCol(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_Mp3SetRptFldReleaseHdlr",null);
   _root.tsw_inp = _root.Cd_Setting_Mc.btn_rpt_folder;
}
function fc_btn_Mp3SetRptFldReleaseHdlr()
{
   _root.RlsFlg = ON;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Mp3_Setting_Mc.btn_rpt_folder.tdn == ON)
   {
      return undefined;
   }
   _root.Mp3_Setting_Mc.fc_mcp_Mp3SetRptFldChgCol(_global.nBtnNormal);
}
function fc_btn_Mp3SetRptSngPressHdlr()
{
   MFExt.command(BID_MP3SET_RPTSON,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Mp3_Setting_Mc.btn_rpt_song.tdn == ON)
   {
      return undefined;
   }
   _root.Mp3_Setting_Mc.fc_mcp_Mp3SetRptSngChgCol(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_Mp3SetRptSngReleaseHdlr",null);
   _root.tsw_inp = _root.Cd_Setting_Mc.btn_rpt_song;
}
function fc_btn_Mp3SetRptSngReleaseHdlr()
{
   _root.RlsFlg = ON;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Mp3_Setting_Mc.btn_rpt_song.tdn == ON)
   {
      return undefined;
   }
   _root.Mp3_Setting_Mc.fc_mcp_Mp3SetRptSngChgCol(_global.nBtnNormal);
}
function fc_btn_Mp3SetRptOffPressHdlr()
{
   MFExt.command(BID_MP3SET_RPTOFF,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Mp3_Setting_Mc.btn_rpt_off.tdn == ON)
   {
      return undefined;
   }
   _root.Mp3_Setting_Mc.fc_mcp_Mp3SetRptOffChgCol(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_Mp3SetRptOffReleaseHdlr",null);
   _root.tsw_inp = _root.Cd_Setting_Mc.btn_rpt_off;
}
function fc_btn_Mp3SetRptOffReleaseHdlr()
{
   _root.RlsFlg = ON;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Mp3_Setting_Mc.btn_rpt_off.tdn == ON)
   {
      return undefined;
   }
   _root.Mp3_Setting_Mc.fc_mcp_Mp3SetRptOffChgCol(_global.nBtnNormal);
}
function fc_btn_Mp3SetRandMedPressHdlr()
{
   MFExt.command(BID_MP3SET_RADMON,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Mp3_Setting_Mc.btn_rand_media.tdn == ON)
   {
      return undefined;
   }
   _root.Mp3_Setting_Mc.fc_mcp_Mp3SetRandMedChgCol(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_Mp3SetRandMedReleaseHdlr",null);
   _root.tsw_inp = _root.Cd_Setting_Mc.btn_rand_media;
}
function fc_btn_Mp3SetRandMedReleaseHdlr()
{
   _root.RlsFlg = ON;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Mp3_Setting_Mc.btn_rand_media.tdn == ON)
   {
      return undefined;
   }
   _root.Mp3_Setting_Mc.fc_mcp_Mp3SetRandMedChgCol(_global.nBtnNormal);
}
function fc_btn_Mp3SetRandFldPressHdlr()
{
   MFExt.command(BID_MP3SET_RADFON,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Mp3_Setting_Mc.btn_rand_folder.tdn == ON)
   {
      return undefined;
   }
   _root.Mp3_Setting_Mc.fc_mcp_Mp3SetRandFldChgCol(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_Mp3SetRandFldReleaseHdlr",null);
   _root.tsw_inp = _root.Cd_Setting_Mc.btn_rand_folder;
}
function fc_btn_Mp3SetRandFldReleaseHdlr()
{
   _root.RlsFlg = ON;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Mp3_Setting_Mc.btn_rand_folder.tdn == ON)
   {
      return undefined;
   }
   _root.Mp3_Setting_Mc.fc_mcp_Mp3SetRandFldChgCol(_global.nBtnNormal);
}
function fc_btn_Mp3SetRandOffPressHdlr()
{
   MFExt.command(BID_MP3SET_RADOFF,0);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Mp3_Setting_Mc.btn_rand_off.tdn == ON)
   {
      return undefined;
   }
   _root.Mp3_Setting_Mc.fc_mcp_Mp3SetRandOffChgCol(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_Mp3SetRandOffReleaseHdlr",null);
   _root.tsw_inp = _root.Cd_Setting_Mc.btn_rand_off;
}
function fc_btn_Mp3SetRandOffReleaseHdlr()
{
   _root.RlsFlg = ON;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.Mp3_Setting_Mc.btn_rand_off.tdn == ON)
   {
      return undefined;
   }
   _root.Mp3_Setting_Mc.fc_mcp_Mp3SetRandOffChgCol(_global.nBtnNormal);
}
function fc_btn_OnsRdsTextPressHdlr()
{
   MFExt.command(BID_ONS_RDSTEXT,0);
   if(_root.ScnLock == ON)
   {
   }
   _root.Ons_Mc.btn_rds_mc.gotoAndStop(_global.nBtnPress);
   _root.Ons_Mc.btn_rds_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   _root.startBtnInterval(this,"fc_btn_OnsRdsTextReleaseHdlr",null);
   _root.tsw_inp = _root.Ons_Mc.btn_rds_mc;
}
function fc_btn_OnsRdsTextReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   _root.Ons_Mc.btn_rds_mc.gotoAndStop(_global.nBtnNormal);
   _root.Ons_Mc.btn_rds_mc.btn_text.textColor = N_TXTCOLOR_WHITE;
}
function fc_btn_OnsClosePressHdlr()
{
   MFExt.command(BID_ONS_CLOSE,0);
   if(_root.ScnLock == ON)
   {
   }
   _root.Ons_Mc.btn_close_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_OnsCloseReleaseHdlr",null);
   _root.tsw_inp = _root.Ons_Mc.btn_close_mc;
}
function fc_btn_OnsCloseReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   _root.Ons_Mc.btn_close_mc.gotoAndStop(_global.nBtnNormal);
}
function fc_btn_OnsSplitPressHdlr()
{
   MFExt.command(BID_ONS_SPLIT,0);
   if(_root.ScnLock == ON)
   {
   }
   _root.Ons_Mc.fc_mcp_BtnSplitChgCol(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_btn_OnsSplitReleaseHdlr",null);
   _root.tsw_inp = _root.Ons_Mc.btn_split_mc;
}
function fc_btn_OnsSplitReleaseHdlr()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   _root.Ons_Mc.fc_mcp_SplitBtnChgCol(_global.nBtnNormal);
}
