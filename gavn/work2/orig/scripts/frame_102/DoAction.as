function fc_com_Sud1Init()
{
   _root.Sound_Setting_Mc.btn_svcPlus_mc.btn_text.text = "+";
   _root.Sound_Setting_Mc.btn_svcMinus_mc.btn_text.text = "-";
}
function fc_com_Sud2Init()
{
}
function fc_com_Sud3Init()
{
}
function fc_com_Sud4Init()
{
}
function fc_com_Sud5Init()
{
}
function fc_com_Sud6Init()
{
}
function fc_com_Sud1SetHdlr()
{
   _root.Sound_Setting_Mc.btn_eqSet_mc.onPress = fc_btn_SoundSet1EqSetPressHdlr;
   _root.Sound_Setting_Mc.btn_eqSet_mc.onRelease = fc_btn_SoundSet1EqSetReleaseHdlr;
   _root.Sound_Setting_Mc.btn_eqSet_mc.onReleaseOutside = fc_btn_SoundSet1EqSetReleaseHdlr;
   _root.Sound_Setting_Mc.btn_eqSet_mc.tdn = OFF;
   _root.Sound_Setting_Mc.btn_positionSet_mc.onPress = fc_btn_SoundSet1PosSetPressHdlr;
   _root.Sound_Setting_Mc.btn_positionSet_mc.onRelease = fc_btn_SoundSet1PosSetReleaseHdlr;
   _root.Sound_Setting_Mc.btn_positionSet_mc.onReleaseOutside = fc_btn_SoundSet1PosSetReleaseHdlr;
   _root.Sound_Setting_Mc.btn_positionSet_mc.tdn = OFF;
   _root.Sound_Setting_Mc.btn_loudnessOn_mc.onPress = fc_btn_SoundSet1LoudnessOnPressHdlr;
   _root.Sound_Setting_Mc.btn_loudnessOn_mc.onRelease = fc_btn_SoundSet1LoudnessOnReleaseHdlr;
   _root.Sound_Setting_Mc.btn_loudnessOn_mc.onRelsaseOutside = fc_btn_SoundSet1LoudnessOnReleaseHdlr;
   _root.Sound_Setting_Mc.btn_loudnessOn_mc.tdn = OFF;
   _root.Sound_Setting_Mc.btn_loudnessOff_mc.onPress = fc_btn_SoundSet1LoudnessOffPressHdlr;
   _root.Sound_Setting_Mc.btn_loudnessOff_mc.onRelease = fc_btn_SoundSet1LoudnessOffReleaseHdlr;
   _root.Sound_Setting_Mc.btn_loudnessOff_mc.onReleaseOutside = fc_btn_SoundSet1LoudnessOffReleaseHdlr;
   _root.Sound_Setting_Mc.btn_loudnessOff_mc.tdn = OFF;
   _root.Sound_Setting_Mc.btn_aslHi_mc.onPress = fc_btn_SoundSet1AslHiPressHdlr;
   _root.Sound_Setting_Mc.btn_aslHi_mc.onRelease = fc_btn_SoundSet1AslHiReleaseHdlr;
   _root.Sound_Setting_Mc.btn_aslHi_mc.onReleaseOutside = fc_btn_SoundSet1AslHiReleaseHdlr;
   _root.Sound_Setting_Mc.btn_aslHi_mc.tdn = OFF;
   _root.Sound_Setting_Mc.btn_aslMid_mc.onPress = fc_btn_SoundSet1AslMidPressHdlr;
   _root.Sound_Setting_Mc.btn_aslMid_mc.onRelease = fc_btn_SoundSet1AslMidReleaseHdlr;
   _root.Sound_Setting_Mc.btn_aslMid_mc.onReleaseOutside = fc_btn_SoundSet1AslMidReleaseHdlr;
   _root.Sound_Setting_Mc.btn_aslMid_mc.tdn = OFF;
   _root.Sound_Setting_Mc.btn_aslLow_mc.onPress = fc_btn_SoundSet1AslLowPressHdlr;
   _root.Sound_Setting_Mc.btn_aslLow_mc.onRelease = fc_btn_SoundSet1AslLowReleaseHdlr;
   _root.Sound_Setting_Mc.btn_aslLow_mc.onReleaseOutside = fc_btn_SoundSet1AslLowReleaseHdlr;
   _root.Sound_Setting_Mc.btn_aslLow_mc.tdn = OFF;
   _root.Sound_Setting_Mc.btn_aslOff_mc.onPress = fc_btn_SoundSet1AslOffPressHdlr;
   _root.Sound_Setting_Mc.btn_aslOff_mc.onRelease = fc_btn_SoundSet1AslOffReleaseHdlr;
   _root.Sound_Setting_Mc.btn_aslOff_mc.onReleaseOutside = fc_btn_SoundSet1AslOffReleaseHdlr;
   _root.Sound_Setting_Mc.btn_aslOff_mc.tdn = OFF;
   _root.Sound_Setting_Mc.btn_svcPlus_mc.onPress = fc_btn_SoundSet1SvcPlusPressHdlr;
   _root.Sound_Setting_Mc.btn_svcPlus_mc.onRelease = fc_btn_SoundSet1SvcPlusReleaseHdlr;
   _root.Sound_Setting_Mc.btn_svcPlus_mc.onReleaseOutside = fc_btn_SoundSet1SvcPlusReleaseHdlr;
   _root.Sound_Setting_Mc.btn_svcMinus_mc.onPress = fc_btn_SoundSet1SvcMinusPressHdlr;
   _root.Sound_Setting_Mc.btn_svcMinus_mc.onRelease = fc_btn_SoundSet1SvcMinusReleaseHdlr;
   _root.Sound_Setting_Mc.btn_svcMinus_mc.onReleaseOutside = fc_btn_SoundSet1SvcMinusReleaseHdlr;
   _root.Sound_Setting_Mc.btn_back_mc.onPress = fc_btn_SoundSetBckPressHdlr;
   _root.Sound_Setting_Mc.btn_back_mc.onRelease = fc_btn_SoundSetBckReleaseHdlr;
   _root.Sound_Setting_Mc.btn_back_mc.onReleaseOutside = fc_btn_SoundSetBckReleaseHdlr;
   _root.Sound_Setting_Mc.non_mc.onPress = fc_btn_SudNonPressHdlr;
}
function fc_com_Sud1DelHdlr()
{
   delete _root.Sound_Setting_Mc.btn_eqSet_mc.onPress;
   delete _root.Sound_Setting_Mc.btn_eqSet_mc.onRelease;
   delete _root.Sound_Setting_Mc.btn_eqSet_mc.onReleaseOutside;
   delete _root.Sound_Setting_Mc.btn_positionSet_mc.onPress;
   delete _root.Sound_Setting_Mc.btn_positionSet_mc.onRelease;
   delete _root.Sound_Setting_Mc.btn_positionSet_mc.onReleaseOutside;
   delete _root.Sound_Setting_Mc.btn_loudnessOn_mc.onPress;
   delete _root.Sound_Setting_Mc.btn_loudnessOn_mc.onRelease;
   delete _root.Sound_Setting_Mc.btn_loudnessOn_mc.onRelsaseOutside;
   delete _root.Sound_Setting_Mc.btn_loudnessOff_mc.onPress;
   delete _root.Sound_Setting_Mc.btn_loudnessOff_mc.onRelease;
   delete _root.Sound_Setting_Mc.btn_loudnessOff_mc.onReleaseOutside;
   delete _root.Sound_Setting_Mc.btn_aslHi_mc.onPress;
   delete _root.Sound_Setting_Mc.btn_aslHi_mc.onRelease;
   delete _root.Sound_Setting_Mc.btn_aslHi_mc.onReleaseOutside;
   delete _root.Sound_Setting_Mc.btn_aslMid_mc.onPress;
   delete _root.Sound_Setting_Mc.btn_aslMid_mc.onRelease;
   delete _root.Sound_Setting_Mc.btn_aslMid_mc.onReleaseOutside;
   delete _root.Sound_Setting_Mc.btn_aslLow_mc.onPress;
   delete _root.Sound_Setting_Mc.btn_aslLow_mc.onRelease;
   delete _root.Sound_Setting_Mc.btn_aslLow_mc.onReleaseOutside;
   delete _root.Sound_Setting_Mc.btn_aslOff_mc.onPress;
   delete _root.Sound_Setting_Mc.btn_aslOff_mc.onRelease;
   delete _root.Sound_Setting_Mc.btn_aslOff_mc.onReleaseOutside;
   delete _root.Sound_Setting_Mc.btn_svcPlus_mc.onPress;
   delete _root.Sound_Setting_Mc.btn_svcPlus_mc.onRelease;
   delete _root.Sound_Setting_Mc.btn_svcPlus_mc.onReleaseOutside;
   delete _root.Sound_Setting_Mc.btn_svcMinus_mc.onPress;
   delete _root.Sound_Setting_Mc.btn_svcMinus_mc.onRelease;
   delete _root.Sound_Setting_Mc.btn_svcMinus_mc.onReleaseOutside;
   delete _root.Sound_Setting_Mc.btn_back_mc.onPress;
   delete _root.Sound_Setting_Mc.btn_back_mc.onRelease;
   delete _root.Sound_Setting_Mc.btn_back_mc.onReleaseOutside;
   delete _root.Sound_Setting_Mc.non_mc.onPress;
}
function fc_com_Sud2SetHdlr()
{
   _root.Sound_Setting_Mc.btn_ss63_mc.onPress = fc_btn_SoundSet2Ss63PressHdlr;
   _root.Sound_Setting_Mc.btn_ss63_mc.onRelease = fc_btn_SoundSet2Ss63ReleaseHdlr;
   _root.Sound_Setting_Mc.btn_ss63_mc.onReleaseOutside = fc_btn_SoundSet2Ss63ReleaseHdlr;
   _root.Sound_Setting_Mc.btn_ss125_mc.onPress = fc_btn_SoundSet2Ss125PressHdlr;
   _root.Sound_Setting_Mc.btn_ss125_mc.onRelease = fc_btn_SoundSet2Ss125ReleaseHdlr;
   _root.Sound_Setting_Mc.btn_ss125_mc.onReleaseOutside = fc_btn_SoundSet2Ss125ReleaseHdlr;
   _root.Sound_Setting_Mc.btn_ss250_mc.onPress = fc_btn_SoundSet2Ss250PressHdlr;
   _root.Sound_Setting_Mc.btn_ss250_mc.onRelease = fc_btn_SoundSet2Ss250ReleaseHdlr;
   _root.Sound_Setting_Mc.btn_ss250_mc.onReleaseOutside = fc_btn_SoundSet2Ss250ReleaseHdlr;
   _root.Sound_Setting_Mc.btn_ss500_mc.onPress = fc_btn_SoundSet2Ss500PressHdlr;
   _root.Sound_Setting_Mc.btn_ss500_mc.onRelease = fc_btn_SoundSet2Ss500ReleaseHdlr;
   _root.Sound_Setting_Mc.btn_ss500_mc.onReleaseOutside = fc_btn_SoundSet2Ss500ReleaseHdlr;
   _root.Sound_Setting_Mc.btn_ss1k_mc.onPress = fc_btn_SoundSet2Ss1kPressHdlr;
   _root.Sound_Setting_Mc.btn_ss1k_mc.onRelease = fc_btn_SoundSet2Ss1kReleaseHdlr;
   _root.Sound_Setting_Mc.btn_ss1k_mc.onReleaseOutside = fc_btn_SoundSet2Ss1kReleaseHdlr;
   _root.Sound_Setting_Mc.btn_ss4k_mc.onPress = fc_btn_SoundSet2Ss4kPressHdlr;
   _root.Sound_Setting_Mc.btn_ss4k_mc.onRelease = fc_btn_SoundSet2Ss4kReleaseHdlr;
   _root.Sound_Setting_Mc.btn_ss4k_mc.onReleaseOutside = fc_btn_SoundSet2Ss4kReleaseHdlr;
   _root.Sound_Setting_Mc.btn_ss12k_mc.onPress = fc_btn_SoundSet2Ss12kPressHdlr;
   _root.Sound_Setting_Mc.btn_ss12k_mc.onRelease = fc_btn_SoundSet2Ss12kReleaseHdlr;
   _root.Sound_Setting_Mc.btn_ss12k_mc.onReleaseOutside = fc_btn_SoundSet2Ss12kReleaseHdlr;
   _root.Sound_Setting_Mc.bnt_EQ1_mc.onPress = fc_btn_SoundSet2Eq1PressHdlr;
   _root.Sound_Setting_Mc.bnt_EQ1_mc.onRelease = fc_btn_SoundSet2Eq1ReleaseHdlr;
   _root.Sound_Setting_Mc.bnt_EQ1_mc.onReleaseOutside = fc_btn_SoundSet2Eq1ReleaseHdlr;
   _root.Sound_Setting_Mc.bnt_EQ2_mc.onPress = fc_btn_SoundSet2Eq2PressHdlr;
   _root.Sound_Setting_Mc.bnt_EQ2_mc.onRelease = fc_btn_SoundSet2Eq2ReleaseHdlr;
   _root.Sound_Setting_Mc.bnt_EQ2_mc.onReleaseOutside = fc_btn_SoundSet2Eq2ReleaseHdlr;
   _root.Sound_Setting_Mc.bnt_EQ3_mc.onPress = fc_btn_SoundSet2Eq3PressHdlr;
   _root.Sound_Setting_Mc.bnt_EQ3_mc.onRelease = fc_btn_SoundSet2Eq3ReleaseHdlr;
   _root.Sound_Setting_Mc.bnt_EQ3_mc.onReleaseOutside = fc_btn_SoundSet2Eq3ReleaseHdlr;
   _root.Sound_Setting_Mc.bnt_EQ4_mc.onPress = fc_btn_SoundSet2Eq4PressHdlr;
   _root.Sound_Setting_Mc.bnt_EQ4_mc.onRelease = fc_btn_SoundSet2Eq4ReleaseHdlr;
   _root.Sound_Setting_Mc.bnt_EQ4_mc.onReleaseOutside = fc_btn_SoundSet2Eq4ReleaseHdlr;
   _root.Sound_Setting_Mc.bnt_EQ5_mc.onPress = fc_btn_SoundSet2Eq5PressHdlr;
   _root.Sound_Setting_Mc.bnt_EQ5_mc.onRelease = fc_btn_SoundSet2Eq5ReleaseHdlr;
   _root.Sound_Setting_Mc.bnt_EQ5_mc.onReleaseOutside = fc_btn_SoundSet2Eq5ReleaseHdlr;
   _root.Sound_Setting_Mc.bnt_flat_mc.onPress = fc_btn_SoundSet2FlatPressHdlr;
   _root.Sound_Setting_Mc.bnt_flat_mc.onRelease = fc_btn_SoundSet2FlatReleaseHdlr;
   _root.Sound_Setting_Mc.bnt_flat_mc.onReleaseOutside = fc_btn_SoundSet2FlatReleaseHdlr;
   _root.Sound_Setting_Mc.bnt_levelU_mc.onPress = fc_btn_SoundSet2LevelUPressHdlr;
   _root.Sound_Setting_Mc.bnt_levelU_mc.onRelease = fc_btn_SoundSet2LevelUReleaseHdlr;
   _root.Sound_Setting_Mc.bnt_levelU_mc.onReleaseOutside = fc_btn_SoundSet2LevelUReleaseHdlr;
   _root.Sound_Setting_Mc.bnt_levelD_mc.onPress = fc_btn_SoundSet2LevelDPressHdlr;
   _root.Sound_Setting_Mc.bnt_levelD_mc.onRelease = fc_btn_SoundSet2LevelDReleaseHdlr;
   _root.Sound_Setting_Mc.bnt_levelD_mc.onReleaseOutside = fc_btn_SoundSet2LevelDReleaseHdlr;
   _root.Sound_Setting_Mc.bnt_EQdir_mc.onPress = fc_btn_SoundSet2EQdirPressHdlr;
   _root.Sound_Setting_Mc.bnt_EQdir_mc.onRelease = fc_btn_SoundSet2EQdirReleaseHdlr;
   _root.Sound_Setting_Mc.bnt_EQdir_mc.onMouseMove = fc_btn_SoundSet2EQDirMoveHdlr;
   _root.Sound_Setting_Mc.btn_back_mc.onPress = fc_btn_SoundSetBckPressHdlr;
   _root.Sound_Setting_Mc.btn_back_mc.onRelease = fc_btn_SoundSetBckReleaseHdlr;
   _root.Sound_Setting_Mc.btn_back_mc.onReleaseOutside = fc_btn_SoundSetBckReleaseHdlr;
   _root.Sound_Setting_Mc.non_mc.onPress = fc_btn_SudNonPressHdlr;
}
function fc_com_Sud2DelHdlr()
{
   delete _root.Sound_Setting_Mc.btn_ss63_mc.onPress;
   delete _root.Sound_Setting_Mc.btn_ss63_mc.onRelease;
   delete _root.Sound_Setting_Mc.btn_ss63_mc.onReleaseOutside;
   delete _root.Sound_Setting_Mc.btn_ss125_mc.onPress;
   delete _root.Sound_Setting_Mc.btn_ss125_mc.onRelease;
   delete _root.Sound_Setting_Mc.btn_ss125_mc.onReleaseOutside;
   delete _root.Sound_Setting_Mc.btn_ss250_mc.onPress;
   delete _root.Sound_Setting_Mc.btn_ss250_mc.onRelease;
   delete _root.Sound_Setting_Mc.btn_ss250_mc.onReleaseOutside;
   delete _root.Sound_Setting_Mc.btn_ss500_mc.onPress;
   delete _root.Sound_Setting_Mc.btn_ss500_mc.onRelease;
   delete _root.Sound_Setting_Mc.btn_ss500_mc.onReleaseOutside;
   delete _root.Sound_Setting_Mc.btn_ss1k_mc.onPress;
   delete _root.Sound_Setting_Mc.btn_ss1k_mc.onRelease;
   delete _root.Sound_Setting_Mc.btn_ss1k_mc.onReleaseOutside;
   delete _root.Sound_Setting_Mc.btn_ss4k_mc.onPress;
   delete _root.Sound_Setting_Mc.btn_ss4k_mc.onRelease;
   delete _root.Sound_Setting_Mc.btn_ss4k_mc.onReleaseOutside;
   delete _root.Sound_Setting_Mc.btn_ss12k_mc.onPress;
   delete _root.Sound_Setting_Mc.btn_ss12k_mc.onRelease;
   delete _root.Sound_Setting_Mc.btn_ss12k_mc.onReleaseOutside;
   delete _root.Sound_Setting_Mc.bnt_EQ1_mc.onPress;
   delete _root.Sound_Setting_Mc.bnt_EQ1_mc.onRelease;
   delete _root.Sound_Setting_Mc.bnt_EQ1_mc.onReleaseOutside;
   delete _root.Sound_Setting_Mc.bnt_EQ2_mc.onPress;
   delete _root.Sound_Setting_Mc.bnt_EQ2_mc.onRelease;
   delete _root.Sound_Setting_Mc.bnt_EQ2_mc.onReleaseOutside;
   delete _root.Sound_Setting_Mc.bnt_EQ3_mc.onPress;
   delete _root.Sound_Setting_Mc.bnt_EQ3_mc.onRelease;
   delete _root.Sound_Setting_Mc.bnt_EQ3_mc.onReleaseOutside;
   delete _root.Sound_Setting_Mc.bnt_EQ4_mc.onPress;
   delete _root.Sound_Setting_Mc.bnt_EQ4_mc.onRelease;
   delete _root.Sound_Setting_Mc.bnt_EQ4_mc.onReleaseOutside;
   delete _root.Sound_Setting_Mc.bnt_EQ5_mc.onPress;
   delete _root.Sound_Setting_Mc.bnt_EQ5_mc.onRelease;
   delete _root.Sound_Setting_Mc.bnt_EQ5_mc.onReleaseOutside;
   delete _root.Sound_Setting_Mc.bnt_flat_mc.onPress;
   delete _root.Sound_Setting_Mc.bnt_flat_mc.onRelease;
   delete _root.Sound_Setting_Mc.bnt_flat_mc.onReleaseOutside;
   delete _root.Sound_Setting_Mc.bnt_levelU_mc.onPress;
   delete _root.Sound_Setting_Mc.bnt_levelU_mc.onRelease;
   delete _root.Sound_Setting_Mc.bnt_levelU_mc.onReleaseOutside;
   delete _root.Sound_Setting_Mc.bnt_levelD_mc.onPress;
   delete _root.Sound_Setting_Mc.bnt_levelD_mc.onRelease;
   delete _root.Sound_Setting_Mc.bnt_levelD_mc.onReleaseOutside;
   delete _root.Sound_Setting_Mc.bnt_EQdir_mc.onPress;
   delete _root.Sound_Setting_Mc.bnt_EQdir_mc.onRelease;
   delete _root.Sound_Setting_Mc.bnt_EQdir_mc.onMouseMove;
   delete _root.Sound_Setting_Mc.btn_back_mc.onPress;
   delete _root.Sound_Setting_Mc.btn_back_mc.onRelease;
   delete _root.Sound_Setting_Mc.btn_back_mc.onReleaseOutside;
   delete _root.Sound_Setting_Mc.non_mc.onPress;
}
function fc_com_Sud3SetHdlr()
{
}
function fc_com_Sud3DelHdlr()
{
}
function fc_com_Sud4SetHdlr()
{
   _root.Sound_Setting_Mc.btn_posL_mc.onPress = fc_btn_SoundSet4PosLPressHdlr;
   _root.Sound_Setting_Mc.btn_posL_mc.onRelease = fc_btn_SoundSet4PosLReleaseHdlr;
   _root.Sound_Setting_Mc.btn_posL_mc.onReleaseOutside = fc_btn_SoundSet4PosLReleaseHdlr;
   _root.Sound_Setting_Mc.btn_posR_mc.onPress = fc_btn_SoundSet4PosRPressHdlr;
   _root.Sound_Setting_Mc.btn_posR_mc.onRelease = fc_btn_SoundSet4PosRReleaseHdlr;
   _root.Sound_Setting_Mc.btn_posR_mc.onReleaseOutside = fc_btn_SoundSet4PosRReleaseHdlr;
   _root.Sound_Setting_Mc.btn_posB_mc.onPress = fc_btn_SoundSet4PosBPressHdlr;
   _root.Sound_Setting_Mc.btn_posB_mc.onRelease = fc_btn_SoundSet4PosBReleaseHdlr;
   _root.Sound_Setting_Mc.btn_posB_mc.onReleaseOutside = fc_btn_SoundSet4PosBReleaseHdlr;
   _root.Sound_Setting_Mc.btn_off_mc.onPress = fc_btn_SoundSet4OffPressHdlr;
   _root.Sound_Setting_Mc.btn_off_mc.onRelease = fc_btn_SoundSet4OffReleaseHdlr;
   _root.Sound_Setting_Mc.btn_off_mc.onReleaseOutside = fc_btn_SoundSet4OffReleaseHdlr;
   _root.Sound_Setting_Mc.btn_faderBal_mc.onPress = fc_btn_SoundSet4FadBalPressHdlr;
   _root.Sound_Setting_Mc.btn_faderBal_mc.onRelease = fc_btn_SoundSet4FadBalReleaseHdlr;
   _root.Sound_Setting_Mc.btn_faderBal_mc.onReleaseOutside = fc_btn_SoundSet4FadBalReleaseHdlr;
   _root.Sound_Setting_Mc.btn_back_mc.onPress = fc_btn_SoundSetBckPressHdlr;
   _root.Sound_Setting_Mc.btn_back_mc.onRelease = fc_btn_SoundSetBckReleaseHdlr;
   _root.Sound_Setting_Mc.btn_back_mc.onReleaseOutside = fc_btn_SoundSetBckReleaseHdlr;
   _root.Sound_Setting_Mc.non_mc.onPress = fc_btn_SudNonPressHdlr;
}
function fc_com_Sud4DelHdlr()
{
   delete _root.Sound_Setting_Mc.btn_posL_mc.onPress;
   delete _root.Sound_Setting_Mc.btn_posL_mc.onRelease;
   delete _root.Sound_Setting_Mc.btn_posL_mc.onReleaseOutside;
   delete _root.Sound_Setting_Mc.btn_posR_mc.onPress;
   delete _root.Sound_Setting_Mc.btn_posR_mc.onRelease;
   delete _root.Sound_Setting_Mc.btn_posR_mc.onReleaseOutside;
   delete _root.Sound_Setting_Mc.btn_posB_mc.onPress;
   delete _root.Sound_Setting_Mc.btn_posB_mc.onRelease;
   delete _root.Sound_Setting_Mc.btn_posB_mc.onReleaseOutside;
   delete _root.Sound_Setting_Mc.btn_off_mc.onPress;
   delete _root.Sound_Setting_Mc.btn_off_mc.onRelease;
   delete _root.Sound_Setting_Mc.btn_off_mc.onReleaseOutside;
   delete _root.Sound_Setting_Mc.btn_faderBal_mc.onPress;
   delete _root.Sound_Setting_Mc.btn_faderBal_mc.onRelease;
   delete _root.Sound_Setting_Mc.btn_faderBal_mc.onReleaseOutside;
   delete _root.Sound_Setting_Mc.btn_back_mc.onPress;
   delete _root.Sound_Setting_Mc.btn_back_mc.onRelease;
   delete _root.Sound_Setting_Mc.btn_back_mc.onReleaseOutside;
   delete _root.Sound_Setting_Mc.non_mc.onPress;
}
function fc_com_Sud5SetHdlr()
{
   _root.Sound_Setting_Mc.btn_fadU_mc.onPress = fc_btn_SoundSet5FadUPressHdlr;
   _root.Sound_Setting_Mc.btn_fadU_mc.onRelease = fc_btn_SoundSet5FadUReleaseHdlr;
   _root.Sound_Setting_Mc.btn_fadU_mc.onReleaseOutside = fc_btn_SoundSet5FadUReleaseHdlr;
   _root.Sound_Setting_Mc.btn_fadD_mc.onPress = fc_btn_SoundSet5FadDPressHdlr;
   _root.Sound_Setting_Mc.btn_fadD_mc.onRelease = fc_btn_SoundSet5FadDReleaseHdlr;
   _root.Sound_Setting_Mc.btn_fadD_mc.onReleaseOutside = fc_btn_SoundSet5FadDReleaseHdlr;
   _root.Sound_Setting_Mc.btn_balR_mc.onPress = fc_btn_SoundSet5BalRPressHdlr;
   _root.Sound_Setting_Mc.btn_balR_mc.onRelease = fc_btn_SoundSet5BalRReleaseHdlr;
   _root.Sound_Setting_Mc.btn_balR_mc.onReleaseOutside = fc_btn_SoundSet5BalRReleaseHdlr;
   _root.Sound_Setting_Mc.btn_balL_mc.onPress = fc_btn_SoundSet5BalLPressHdlr;
   _root.Sound_Setting_Mc.btn_balL_mc.onRelease = fc_btn_SoundSet5BalLReleaseHdlr;
   _root.Sound_Setting_Mc.btn_balL_mc.onReleaseOutside = fc_btn_SoundSet5BalLReleaseHdlr;
   _root.Sound_Setting_Mc.btn_center_mc.onPress = fc_btn_SoundSet5CenPressHdlr;
   _root.Sound_Setting_Mc.btn_center_mc.onRelease = fc_btn_SoundSet5CenReleaseHdlr;
   _root.Sound_Setting_Mc.btn_center_mc.onReleaseOutside = fc_btn_SoundSet5CenReleaseHdlr;
   _root.Sound_Setting_Mc.btn_position_mc.onPress = fc_btn_SoundSet5PosPressHdlr;
   _root.Sound_Setting_Mc.btn_position_mc.onRelease = fc_btn_SoundSet5PosReleaseHdlr;
   _root.Sound_Setting_Mc.btn_position_mc.onReleaseOutside = fc_btn_SoundSet5PosReleaseHdlr;
   _root.Sound_Setting_Mc.btn_scale_mc.onPress = fc_btn_SoundSet5ScaPressHdlr;
   _root.Sound_Setting_Mc.btn_scale_mc.onMouseMove = fc_btn_SoundSet5ScaMoveHdlr;
   _root.Sound_Setting_Mc.btn_back_mc.onPress = fc_btn_SoundSetBckPressHdlr;
   _root.Sound_Setting_Mc.btn_back_mc.onRelease = fc_btn_SoundSetBckReleaseHdlr;
   _root.Sound_Setting_Mc.btn_back_mc.onReleaseOutside = fc_btn_SoundSetBckReleaseHdlr;
   _root.Sound_Setting_Mc.non_mc.onPress = fc_btn_SudNonPressHdlr;
}
function fc_com_Sud5DelHdlr()
{
   delete _root.Sound_Setting_Mc.btn_fadU_mc.onPress;
   delete _root.Sound_Setting_Mc.btn_fadU_mc.onRelease;
   delete _root.Sound_Setting_Mc.btn_fadU_mc.onReleaseOutside;
   delete _root.Sound_Setting_Mc.btn_fadD_mc.onPress;
   delete _root.Sound_Setting_Mc.btn_fadD_mc.onRelease;
   delete _root.Sound_Setting_Mc.btn_fadD_mc.onReleaseOutside;
   delete _root.Sound_Setting_Mc.btn_balR_mc.onPress;
   delete _root.Sound_Setting_Mc.btn_balR_mc.onRelease;
   delete _root.Sound_Setting_Mc.btn_balR_mc.onReleaseOutside;
   delete _root.Sound_Setting_Mc.btn_balL_mc.onPress;
   delete _root.Sound_Setting_Mc.btn_balL_mc.onRelease;
   delete _root.Sound_Setting_Mc.btn_balL_mc.onReleaseOutside;
   delete _root.Sound_Setting_Mc.btn_center_mc.onPress;
   delete _root.Sound_Setting_Mc.btn_center_mc.onRelease;
   delete _root.Sound_Setting_Mc.btn_center_mc.onReleaseOutside;
   delete _root.Sound_Setting_Mc.btn_position_mc.onPress;
   delete _root.Sound_Setting_Mc.btn_position_mc.onRelease;
   delete _root.Sound_Setting_Mc.btn_position_mc.onReleaseOutside;
   delete _root.Sound_Setting_Mc.btn_scale_mc.onPress;
   delete _root.Sound_Setting_Mc.btn_scale_mc.onMouseMove;
   delete _root.Sound_Setting_Mc.btn_back_mc.onPress;
   delete _root.Sound_Setting_Mc.btn_back_mc.onRelease;
   delete _root.Sound_Setting_Mc.btn_back_mc.onReleaseOutside;
   delete _root.Sound_Setting_Mc.non_mc.onPress;
}
function fc_com_Sud6SetHdlr()
{
   _root.Sound_Setting_Mc.btn_compact_mc.onPress = fc_btn_SoundSet6CompactPressHdlr;
   _root.Sound_Setting_Mc.btn_compact_mc.onRelease = fc_btn_SoundSet6CompactReleaseHdlr;
   _root.Sound_Setting_Mc.btn_compact_mc.onReleaseOutside = fc_btn_SoundSet6CompactReleaseHdlr;
   _root.Sound_Setting_Mc.btn_sedan_mc.onPress = fc_btn_SoundSet6SedanPressHdlr;
   _root.Sound_Setting_Mc.btn_sedan_mc.onRelease = fc_btn_SoundSet6SedanReleaseHdlr;
   _root.Sound_Setting_Mc.btn_sedan_mc.onReleaseOutside = fc_btn_SoundSet6SedanReleaseHdlr;
   _root.Sound_Setting_Mc.btn_wagon_mc.onPress = fc_btn_SoundSet6WagonPressHdlr;
   _root.Sound_Setting_Mc.btn_wagon_mc.onRelease = fc_btn_SoundSet6WagonReleaseHdlr;
   _root.Sound_Setting_Mc.btn_wagon_mc.onReleaseOutside = fc_btn_SoundSet6WagonReleaseHdlr;
   _root.Sound_Setting_Mc.btn_miniVan_mc.onPress = fc_btn_SoundSet6MiniVanPressHdlr;
   _root.Sound_Setting_Mc.btn_miniVan_mc.onRelease = fc_btn_SoundSet6MiniVanReleaseHdlr;
   _root.Sound_Setting_Mc.btn_miniVan_mc.onReleaseOutside = fc_btn_SoundSet6MiniVanReleaseHdlr;
   _root.Sound_Setting_Mc.btn_suv_mc.onPress = fc_btn_SoundSet6SuvPressHdlr;
   _root.Sound_Setting_Mc.btn_suv_mc.onRelease = fc_btn_SoundSet6SuvReleaseHdlr;
   _root.Sound_Setting_Mc.btn_suv_mc.onReleaseOutside = fc_btn_SoundSet6SuvReleaseHdlr;
   _root.Sound_Setting_Mc.btn_small_mc.onPress = fc_btn_SoundSet6SmallPressHdlr;
   _root.Sound_Setting_Mc.btn_small_mc.onRelease = fc_btn_SoundSet6SmallReleaseHdlr;
   _root.Sound_Setting_Mc.btn_small_mc.onReleaseOutside = fc_btn_SoundSet6SmallReleaseHdlr;
   _root.Sound_Setting_Mc.btn_truck_mc.onPress = fc_btn_SoundSet6TruckPressHdlr;
   _root.Sound_Setting_Mc.btn_truck_mc.onRelease = fc_btn_SoundSet6TruckReleaseHdlr;
   _root.Sound_Setting_Mc.btn_truck_mc.onReleaseOutside = fc_btn_SoundSet6TruckReleaseHdlr;
   _root.Sound_Setting_Mc.btn_other_mc.onPress = fc_btn_SoundSet6OtherPressHdlr;
   _root.Sound_Setting_Mc.btn_other_mc.onRelease = fc_btn_SoundSet6OtherReleaseHdlr;
   _root.Sound_Setting_Mc.btn_other_mc.onReleaseOutside = fc_btn_SoundSet6OtherReleaseHdlr;
   _root.Sound_Setting_Mc.btn_back_mc.onPress = fc_btn_SoundSetBckPressHdlr;
   _root.Sound_Setting_Mc.btn_back_mc.onRelease = fc_btn_SoundSetBckReleaseHdlr;
   _root.Sound_Setting_Mc.btn_back_mc.onReleaseOutside = fc_btn_SoundSetBckReleaseHdlr;
   _root.Sound_Setting_Mc.non_mc.onPress = fc_btn_SudNonPressHdlr;
}
function fc_com_Sud6DelHdlr()
{
   delete _root.Sound_Setting_Mc.btn_compact_mc.onPress;
   delete _root.Sound_Setting_Mc.btn_compact_mc.onRelease;
   delete _root.Sound_Setting_Mc.btn_compact_mc.onReleaseOutside;
   delete _root.Sound_Setting_Mc.btn_sedan_mc.onPress;
   delete _root.Sound_Setting_Mc.btn_sedan_mc.onRelease;
   delete _root.Sound_Setting_Mc.btn_sedan_mc.onReleaseOutside;
   delete _root.Sound_Setting_Mc.btn_wagon_mc.onPress;
   delete _root.Sound_Setting_Mc.btn_wagon_mc.onRelease;
   delete _root.Sound_Setting_Mc.btn_wagon_mc.onReleaseOutside;
   delete _root.Sound_Setting_Mc.btn_miniVan_mc.onPress;
   delete _root.Sound_Setting_Mc.btn_miniVan_mc.onRelease;
   delete _root.Sound_Setting_Mc.btn_miniVan_mc.onReleaseOutside;
   delete _root.Sound_Setting_Mc.btn_suv_mc.onPress;
   delete _root.Sound_Setting_Mc.btn_suv_mc.onRelease;
   delete _root.Sound_Setting_Mc.btn_suv_mc.onReleaseOutside;
   delete _root.Sound_Setting_Mc.btn_small_mc.onPress;
   delete _root.Sound_Setting_Mc.btn_small_mc.onRelease;
   delete _root.Sound_Setting_Mc.btn_small_mc.onReleaseOutside;
   delete _root.Sound_Setting_Mc.btn_truck_mc.onPress;
   delete _root.Sound_Setting_Mc.btn_truck_mc.onRelease;
   delete _root.Sound_Setting_Mc.btn_truck_mc.onReleaseOutside;
   delete _root.Sound_Setting_Mc.btn_other_mc.onPress;
   delete _root.Sound_Setting_Mc.btn_other_mc.onRelease;
   delete _root.Sound_Setting_Mc.btn_other_mc.onReleaseOutside;
   delete _root.Sound_Setting_Mc.btn_back_mc.onPress;
   delete _root.Sound_Setting_Mc.btn_back_mc.onRelease;
   delete _root.Sound_Setting_Mc.btn_back_mc.onReleaseOutside;
   delete _root.Sound_Setting_Mc.non_mc.onPress;
}
function fc_com_SudUpdSts()
{
   switch(Number(bf_sts_Sud.STUP_COM_SUDMOD))
   {
      case M_VAJ_MOD_SOUND:
         fc_com_SudUpdSts1();
         fc_com_SudUpdStsStr1();
         return;
      case M_VAJ_MOD_SOUND2:
         fc_com_SudUpdSts2();
         fc_com_SudUpdStsStr2();
         return;
      case M_VAJ_MOD_SOUND3:
         fc_com_SudUpdSts3();
         fc_com_SudUpdStsStr3();
         return;
      case M_VAJ_MOD_SOUND4:
         fc_com_SudUpdSts4();
         fc_com_SudUpdStsStr4();
         return;
      case M_VAJ_MOD_SOUND5:
         fc_com_SudUpdSts5();
         fc_com_SudUpdStsStr5();
         return;
      case M_VAJ_MOD_SOUND6:
         fc_com_SudUpdSts6();
         fc_com_SudUpdStsStr6();
         return;
      case M_VAJ_MOD_DSP1:
      case M_VAJ_MOD_OFF:
      default:
         return;
   }
}
function fc_com_SudUpdSts1()
{
   _root.Sound_Setting_Mc.svcValue_text.text = bf_sts_Sud.STUP_SUD1_STS_SVC;
   fc_com_SetBtn(_root.Sound_Setting_Mc.btn_eqSet_mc,Number(bf_sts_Sud.STUP_SUD1_BTN_EQSET));
   fc_com_SetBtn(_root.Sound_Setting_Mc.btn_positionSet_mc,Number(bf_sts_Sud.STUP_SUD1_BTN_POSSET));
   fc_com_SetBtn(_root.Sound_Setting_Mc.btn_loudnessOn_mc,Number(bf_sts_Sud.STUP_SUD1_BTN_LOUON));
   fc_com_SetBtn(_root.Sound_Setting_Mc.btn_loudnessOff_mc,Number(bf_sts_Sud.STUP_SUD1_BTN_LOUOFF));
   fc_com_SetBtn(_root.Sound_Setting_Mc.btn_aslHi_mc,Number(bf_sts_Sud.STUP_SUD1_BTN_ASLHIGH));
   fc_com_SetBtn(_root.Sound_Setting_Mc.btn_aslMid_mc,Number(bf_sts_Sud.STUP_SUD1_BTN_ASLMID));
   fc_com_SetBtn(_root.Sound_Setting_Mc.btn_aslLow_mc,Number(bf_sts_Sud.STUP_SUD1_BTN_ASLLOW));
   fc_com_SetBtn(_root.Sound_Setting_Mc.btn_aslOff_mc,Number(bf_sts_Sud.STUP_SUD1_BTN_ASLOFF));
   fc_com_SetBtn(_root.Sound_Setting_Mc.btn_svcPlus_mc,Number(bf_sts_Sud.STUP_SUD1_BTN_SVCUP));
   fc_com_SetBtn(_root.Sound_Setting_Mc.btn_svcMinus_mc,Number(bf_sts_Sud.STUP_SUD1_BTN_SVCDN));
   fc_com_SetBtn(_root.Sound_Setting_Mc.btn_back_mc,Number(bf_sts_Sud.STUP_SUD1_BTN_BACK));
   if(_root.Sound_Setting_Mc.btn_VecType_mc != undefined)
   {
      _root.Sound_Setting_Mc.btn_VecType_mc.removeMovieClip();
      delete _root.Sound_Setting_Mc.btn_VecType_mc.onPress;
      delete _root.Sound_Setting_Mc.btn_VecType_mc.onRelease;
   }
}
function fc_com_SudUpdSts2()
{
   _root.Sound_Setting_Mc.EQ63_mc.gotoAndStop(Number(bf_sts_Sud.STUP_SUD2_STS_EQ63));
   _root.Sound_Setting_Mc.EQ125_mc.gotoAndStop(Number(bf_sts_Sud.STUP_SUD2_STS_EQ125));
   _root.Sound_Setting_Mc.EQ250_mc.gotoAndStop(Number(bf_sts_Sud.STUP_SUD2_STS_EQ250));
   _root.Sound_Setting_Mc.EQ500_mc.gotoAndStop(Number(bf_sts_Sud.STUP_SUD2_STS_EQ500));
   _root.Sound_Setting_Mc.EQ1k_mc.gotoAndStop(Number(bf_sts_Sud.STUP_SUD2_STS_EQ1K));
   _root.Sound_Setting_Mc.EQ4k_mc.gotoAndStop(Number(bf_sts_Sud.STUP_SUD2_STS_EQ4K));
   _root.Sound_Setting_Mc.EQ12k_mc.gotoAndStop(Number(bf_sts_Sud.STUP_SUD2_STS_EQ12K));
   fc_com_SetBtn(_root.Sound_Setting_Mc.btn_ss63_mc,Number(bf_sts_Sud.STUP_SUD2_BTN_FRQ63));
   fc_com_SetBtn(_root.Sound_Setting_Mc.btn_ss125_mc,Number(bf_sts_Sud.STUP_SUD2_BTN_FRQ125));
   fc_com_SetBtn(_root.Sound_Setting_Mc.btn_ss250_mc,Number(bf_sts_Sud.STUP_SUD2_BTN_FRQ250));
   fc_com_SetBtn(_root.Sound_Setting_Mc.btn_ss500_mc,Number(bf_sts_Sud.STUP_SUD2_BTN_FRQ500));
   fc_com_SetBtn(_root.Sound_Setting_Mc.btn_ss1k_mc,Number(bf_sts_Sud.STUP_SUD2_BTN_FRQ1K));
   fc_com_SetBtn(_root.Sound_Setting_Mc.btn_ss4k_mc,Number(bf_sts_Sud.STUP_SUD2_BTN_FRQ4K));
   fc_com_SetBtn(_root.Sound_Setting_Mc.btn_ss12k_mc,Number(bf_sts_Sud.STUP_SUD2_BTN_FRQ12K));
   fc_com_SetBtn(_root.Sound_Setting_Mc.bnt_EQ1_mc,Number(bf_sts_Sud.STUP_SUD2_BTN_EQ1));
   fc_com_SetBtn(_root.Sound_Setting_Mc.bnt_EQ2_mc,Number(bf_sts_Sud.STUP_SUD2_BTN_EQ2));
   fc_com_SetBtn(_root.Sound_Setting_Mc.bnt_EQ3_mc,Number(bf_sts_Sud.STUP_SUD2_BTN_EQ3));
   fc_com_SetBtn(_root.Sound_Setting_Mc.bnt_EQ4_mc,Number(bf_sts_Sud.STUP_SUD2_BTN_EQ4));
   fc_com_SetBtn(_root.Sound_Setting_Mc.bnt_EQ5_mc,Number(bf_sts_Sud.STUP_SUD2_BTN_EQ5));
   fc_com_SetBtn(_root.Sound_Setting_Mc.bnt_flat_mc,Number(bf_sts_Sud.STUP_SUD2_BTN_FLAT));
   fc_com_SetBtn(_root.Sound_Setting_Mc.bnt_levelU_mc,Number(bf_sts_Sud.STUP_SUD2_BTN_LVLUP));
   fc_com_SetBtn(_root.Sound_Setting_Mc.bnt_levelD_mc,Number(bf_sts_Sud.STUP_SUD2_BTN_LVLDN));
   fc_com_SetBtn(_root.Sound_Setting_Mc.btn_back_mc,Number(bf_sts_Sud.STUP_SUD2_BTN_BACK));
   if(_root.Sound_Setting_Mc.btn_VecType_mc != undefined)
   {
      _root.Sound_Setting_Mc.btn_VecType_mc.removeMovieClip();
      delete _root.Sound_Setting_Mc.btn_VecType_mc.onPress;
      delete _root.Sound_Setting_Mc.btn_VecType_mc.onRelease;
   }
}
function fc_com_SudUpdSts3()
{
   if(_root.Sound_Setting_Mc.btn_VecType_mc != undefined)
   {
      _root.Sound_Setting_Mc.btn_VecType_mc.removeMovieClip();
      delete _root.Sound_Setting_Mc.btn_VecType_mc.onPress;
      delete _root.Sound_Setting_Mc.btn_VecType_mc.onRelease;
   }
}
function fc_com_SudUpdSts4()
{
   if(Number(bf_sts_Sud.STUP_SUD4_STS_POSL) == SUD_POS_SEL)
   {
      _root.Sound_Setting_Mc.btn_posL_mc.gotoAndStop(_global.nBtnSelect);
   }
   else
   {
      _root.Sound_Setting_Mc.btn_posL_mc.gotoAndStop(_global.nBtnNormal);
   }
   if(Number(bf_sts_Sud.STUP_SUD4_STS_POSR) == SUD_POS_SEL)
   {
      _root.Sound_Setting_Mc.btn_posR_mc.gotoAndStop(_global.nBtnSelect);
   }
   else
   {
      _root.Sound_Setting_Mc.btn_posR_mc.gotoAndStop(_global.nBtnNormal);
   }
   if(Number(bf_sts_Sud.STUP_SUD4_STS_POSB) == SUD_POS_SEL)
   {
      _root.Sound_Setting_Mc.btn_posB_mc.gotoAndStop(_global.nBtnSelect);
   }
   else
   {
      _root.Sound_Setting_Mc.btn_posB_mc.gotoAndStop(_global.nBtnNormal);
   }
   var _loc3_;
   if(Number(bf_sts_Sud.STUP_SUD4_BTN_TYPE) != DRW_BTNATR_NONE)
   {
      if(_root.Sound_Setting_Mc.btn_VecType_mc == undefined)
      {
         _root.Sound_Setting_Mc.attachMovie("btn_VecType_mc","btn_VecType_mc",1);
         _root.Sound_Setting_Mc.btn_VecType_mc._x = 250;
         _root.Sound_Setting_Mc.btn_VecType_mc._y = 201;
         _root.Sound_Setting_Mc.btn_VecType_mc.onPress = fc_btn_SoundSet4VecTypePressHdlr;
         _root.Sound_Setting_Mc.btn_VecType_mc.onRelease = fc_btn_SoundSet4VecTypeReleaseHdlr;
         _root.Sound_Setting_Mc.btn_VecType_mc.btn_text.text = bf_sts_Sud.STUP_SUD4_STR_TYPE;
      }
      fc_com_SetBtn(_root.Sound_Setting_Mc.btn_VecType_mc,Number(bf_sts_Sud.STUP_SUD4_BTN_TYPE));
      _loc3_ = [_root.Sound_Setting_Mc.btn_VecType_mc.Skin_BtnBg_Mc];
      fc_CautionBtn_SkinChgHdlr(_loc3_);
      _global.MFExt.doGC();
   }
   else if(_root.Sound_Setting_Mc.btn_VecType_mc != undefined)
   {
      _root.Sound_Setting_Mc.btn_VecType_mc.removeMovieClip();
      delete _root.Sound_Setting_Mc.btn_VecType_mc.onPress;
      delete _root.Sound_Setting_Mc.btn_VecType_mc.onRelease;
   }
   fc_com_SetBtn(_root.Sound_Setting_Mc.btn_off_mc,Number(bf_sts_Sud.STUP_SUD4_BTN_OFF));
   fc_com_SetBtn(_root.Sound_Setting_Mc.btn_faderBal_mc,Number(bf_sts_Sud.STUP_SUD4_BTN_FAD));
   fc_com_SetBtn(_root.Sound_Setting_Mc.btn_back_mc,Number(bf_sts_Sud.STUP_SUD4_BTN_BACK));
}
function fc_com_SudUpdSts5()
{
   _root.Sound_Setting_Mc.fader_mc.gotoAndStop(Number(bf_sts_Sud.STUP_SUD5_STS_FAD));
   _root.Sound_Setting_Mc.balance_mc.gotoAndStop(Number(bf_sts_Sud.STUP_SUD5_STS_BAL));
   _root.Sound_Setting_Mc.cnt_mc._x = 7 + tb_sud_BalPos[Number(bf_sts_Sud.STUP_SUD5_STS_BAL) - 1];
   _root.Sound_Setting_Mc.cnt_mc._y = 53 + tb_sud_FadPos[Number(bf_sts_Sud.STUP_SUD5_STS_FAD) - 1];
   if(Number(bf_sts_Sud.STUP_SUD5_STS_FAD) == 16)
   {
      _root.Sound_Setting_Mc.fader_num.text = "0";
   }
   else if(Number(bf_sts_Sud.STUP_SUD5_STS_FAD) < 16)
   {
      _root.Sound_Setting_Mc.fader_num.text = "F" + ((16 - Number(bf_sts_Sud.STUP_SUD5_STS_FAD)) / 2).toString();
   }
   else
   {
      _root.Sound_Setting_Mc.fader_num.text = "R" + ((Number(bf_sts_Sud.STUP_SUD5_STS_FAD) - 16) / 2).toString();
   }
   if(Number(bf_sts_Sud.STUP_SUD5_STS_BAL) == 16)
   {
      _root.Sound_Setting_Mc.balance_num.text = "0";
   }
   else if(Number(bf_sts_Sud.STUP_SUD5_STS_BAL) < 16)
   {
      _root.Sound_Setting_Mc.balance_num.text = "L" + ((16 - Number(bf_sts_Sud.STUP_SUD5_STS_BAL)) / 2).toString();
   }
   else
   {
      _root.Sound_Setting_Mc.balance_num.text = "R" + ((Number(bf_sts_Sud.STUP_SUD5_STS_BAL) - 16) / 2).toString();
   }
   fc_com_SetBtn(_root.Sound_Setting_Mc.btn_fadU_mc,Number(bf_sts_Sud.STUP_SUD5_BTN_FADF));
   fc_com_SetBtn(_root.Sound_Setting_Mc.btn_fadD_mc,Number(bf_sts_Sud.STUP_SUD5_BTN_FADR));
   fc_com_SetBtn(_root.Sound_Setting_Mc.btn_balR_mc,Number(bf_sts_Sud.STUP_SUD5_BTN_BALR));
   fc_com_SetBtn(_root.Sound_Setting_Mc.btn_balL_mc,Number(bf_sts_Sud.STUP_SUD5_BTN_BALL));
   fc_com_SetBtn(_root.Sound_Setting_Mc.btn_center_mc,Number(bf_sts_Sud.STUP_SUD5_BTN_CEN));
   fc_com_SetBtn(_root.Sound_Setting_Mc.btn_position_mc,Number(bf_sts_Sud.STUP_SUD5_BTN_POS));
   fc_com_SetBtn(_root.Sound_Setting_Mc.btn_back_mc,Number(bf_sts_Sud.STUP_SUD5_BTN_BACK));
   if(_root.Sound_Setting_Mc.btn_VecType_mc != undefined)
   {
      _root.Sound_Setting_Mc.btn_VecType_mc.removeMovieClip();
      delete _root.Sound_Setting_Mc.btn_VecType_mc.onPress;
      delete _root.Sound_Setting_Mc.btn_VecType_mc.onRelease;
   }
}
function fc_com_SudUpdSts6()
{
   fc_com_SetBtn(_root.Sound_Setting_Mc.btn_compact_mc,Number(bf_sts_Sud.STUP_SUD6_BTN_CON));
   fc_com_SetBtn(_root.Sound_Setting_Mc.btn_sedan_mc,Number(bf_sts_Sud.STUP_SUD6_BTN_SED));
   fc_com_SetBtn(_root.Sound_Setting_Mc.btn_wagon_mc,Number(bf_sts_Sud.STUP_SUD6_BTN_WAG));
   fc_com_SetBtn(_root.Sound_Setting_Mc.btn_miniVan_mc,Number(bf_sts_Sud.STUP_SUD6_BTN_MIN));
   fc_com_SetBtn(_root.Sound_Setting_Mc.btn_suv_mc,Number(bf_sts_Sud.STUP_SUD6_BTN_SUV));
   fc_com_SetBtn(_root.Sound_Setting_Mc.btn_small_mc,Number(bf_sts_Sud.STUP_SUD6_BTN_SMA));
   fc_com_SetBtn(_root.Sound_Setting_Mc.btn_truck_mc,Number(bf_sts_Sud.STUP_SUD6_BTN_TRA));
   fc_com_SetBtn(_root.Sound_Setting_Mc.btn_other_mc,Number(bf_sts_Sud.STUP_SUD6_BTN_OTH));
   fc_com_SetBtn(_root.Sound_Setting_Mc.btn_back_mc,Number(bf_sts_Sud.STUP_SUD6_BTN_BACK));
   if(_root.Sound_Setting_Mc.btn_VecType_mc != undefined)
   {
      _root.Sound_Setting_Mc.btn_VecType_mc.removeMovieClip();
      delete _root.Sound_Setting_Mc.btn_VecType_mc.onPress;
      delete _root.Sound_Setting_Mc.btn_VecType_mc.onRelease;
   }
}
function fc_com_SudUpdStsStr1()
{
   _root.Sound_Setting_Mc.btn_eqSet_mc.btn_text.text = bf_sts_Sud.STUP_SUD1_STR_EQSET;
   _root.Sound_Setting_Mc.btn_positionSet_mc.btn_text.text = bf_sts_Sud.STUP_SUD1_STR_POSSET;
   _root.Sound_Setting_Mc.btn_loudnessOn_mc.btn_text.text = bf_sts_Sud.STUP_SUD1_STR_LOUON;
   _root.Sound_Setting_Mc.btn_loudnessOff_mc.btn_text.text = bf_sts_Sud.STUP_SUD1_STR_LOUOFF;
   _root.Sound_Setting_Mc.btn_aslHi_mc.btn_text.text = bf_sts_Sud.STUP_SUD1_STR_ASLHIGH;
   _root.Sound_Setting_Mc.btn_aslMid_mc.btn_text.text = bf_sts_Sud.STUP_SUD1_STR_ASLMID;
   _root.Sound_Setting_Mc.btn_aslLow_mc.btn_text.text = bf_sts_Sud.STUP_SUD1_STR_ASLLOW;
   _root.Sound_Setting_Mc.btn_aslOff_mc.btn_text.text = bf_sts_Sud.STUP_SUD1_STR_ASLOFF;
   _root.Sound_Setting_Mc.soundSet_text.text = bf_sts_Sud.STUP_SUD1_STR_TLT;
   _root.Sound_Setting_Mc.svc_text.text = bf_sts_Sud.STUP_SUD1_STR_SVC1;
   _root.Sound_Setting_Mc.asl_text.text = bf_sts_Sud.STUP_SUD1_STR_ASL;
   _root.Sound_Setting_Mc.eqSet_text.text = bf_sts_Sud.STUP_SUD1_STR_EQS;
   _root.Sound_Setting_Mc.positionSet_text.text = bf_sts_Sud.STUP_SUD1_STR_SP;
   _root.Sound_Setting_Mc.loudness_text.text = bf_sts_Sud.STUP_SUD1_STR_LDS;
}
function fc_com_SudUpdStsStr2()
{
   _root.Sound_Setting_Mc.btn_ss63_mc.btn_text.text = "80";
   _root.Sound_Setting_Mc.btn_ss125_mc.btn_text.text = "160";
   _root.Sound_Setting_Mc.btn_ss250_mc.btn_text.text = "400";
   _root.Sound_Setting_Mc.btn_ss500_mc.btn_text.text = "1k";
   _root.Sound_Setting_Mc.btn_ss1k_mc.btn_text.text = "2.5k";
   _root.Sound_Setting_Mc.btn_ss4k_mc.btn_text.text = "6.3k";
   _root.Sound_Setting_Mc.btn_ss12k_mc.btn_text.text = "12.5k";
   _root.Sound_Setting_Mc.bnt_EQ1_mc.btn_text.text = bf_sts_Sud.STUP_SUD2_STR_EQ1;
   _root.Sound_Setting_Mc.bnt_EQ2_mc.btn_text.text = bf_sts_Sud.STUP_SUD2_STR_EQ2;
   _root.Sound_Setting_Mc.bnt_EQ3_mc.btn_text.text = bf_sts_Sud.STUP_SUD2_STR_EQ3;
   _root.Sound_Setting_Mc.bnt_EQ4_mc.btn_text.text = bf_sts_Sud.STUP_SUD2_STR_EQ4;
   _root.Sound_Setting_Mc.bnt_EQ5_mc.btn_text.text = bf_sts_Sud.STUP_SUD2_STR_EQ5;
   _root.Sound_Setting_Mc.bnt_flat_mc.btn_text.text = bf_sts_Sud.STUP_SUD2_STR_FLAT;
   _root.Sound_Setting_Mc.level_text.text = bf_sts_Sud.STUP_SUD2_STR_LEVEL;
   _root.Sound_Setting_Mc.EQSet_text.text = bf_sts_Sud.STUP_SUD2_STR_EQS;
}
function fc_com_SudUpdStsStr3()
{
}
function fc_com_SudUpdStsStr4()
{
   _root.Sound_Setting_Mc.btn_off_mc.btn_text.text = bf_sts_Sud.STUP_SUD4_STR_OFF;
   _root.Sound_Setting_Mc.btn_faderBal_mc.btn_text.text = bf_sts_Sud.STUP_SUD4_STR_FAD;
   _root.Sound_Setting_Mc.PosSet_text.text = bf_sts_Sud.STUP_SUD4_STR_SPS;
}
function fc_com_SudUpdStsStr5()
{
   _root.Sound_Setting_Mc.btn_center_mc.btn_text.text = bf_sts_Sud.STUP_SUD5_STR_CEN;
   _root.Sound_Setting_Mc.btn_position_mc.btn_text.text = bf_sts_Sud.STUP_SUD5_STR_POS;
   _root.Sound_Setting_Mc.PosSet_text.text = bf_sts_Sud.STUP_SUD5_STR_TLT;
   _root.Sound_Setting_Mc.fader_text.text = bf_sts_Sud.STUP_SUD5_STR_FADS;
   _root.Sound_Setting_Mc.balance_text.text = bf_sts_Sud.STUP_SUD5_STR_BALS;
}
function fc_com_SudUpdStsStr6()
{
   _root.Sound_Setting_Mc.btn_compact_mc.btn_text.text = bf_sts_Sud.STUP_SUD6_STR_CON;
   _root.Sound_Setting_Mc.btn_sedan_mc.btn_text.text = bf_sts_Sud.STUP_SUD6_STR_SED;
   _root.Sound_Setting_Mc.btn_wagon_mc.btn_text.text = bf_sts_Sud.STUP_SUD6_STR_WAG;
   _root.Sound_Setting_Mc.btn_miniVan_mc.btn_text.text = bf_sts_Sud.STUP_SUD6_STR_MIN;
   _root.Sound_Setting_Mc.btn_suv_mc.btn_text.text = bf_sts_Sud.STUP_SUD6_STR_SUV;
   _root.Sound_Setting_Mc.btn_small_mc.btn_text.text = bf_sts_Sud.STUP_SUD6_STR_SMA;
   _root.Sound_Setting_Mc.btn_truck_mc.btn_text.text = bf_sts_Sud.STUP_SUD6_STR_TRA;
   _root.Sound_Setting_Mc.btn_other_mc.btn_text.text = bf_sts_Sud.STUP_SUD6_STR_OTH;
   _root.Sound_Setting_Mc.carTypeSet_text.text = bf_sts_Sud.STUP_SUD6_STR_VTP;
}
this.Av_Mult_Mc._x = this.N_MULTX_NV;
var tb_sud_FadPos = [0,0,0,10,10,22,22,36,36,49,49,62,62,75,75,88,102,102,113,113,125,125,142,142,154,154,168,168,178,178,178];
var tb_sud_BalPos = [0,0,0,13,13,29,29,46,46,62,62,78,78,94,94,110,126,126,142,142,158,158,176,176,190,190,206,206,220,220,220];
