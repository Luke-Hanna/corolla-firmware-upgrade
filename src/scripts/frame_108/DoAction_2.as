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
