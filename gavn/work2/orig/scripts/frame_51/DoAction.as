function fc_BtaSet_SkinClrBtnUpd()
{
   fc_comFirst_SkinClrBtnUpd(_root.Bta_Setting_Mc.SkinChg_RptOn_mc,Number(bf_sts_BtaSet.STUP_BTASET_BTN_RPTON));
   fc_comFirst_SkinClrBtnUpd(_root.Bta_Setting_Mc.SkinChg_RptOff_mc,Number(bf_sts_BtaSet.STUP_BTASET_BTN_RPTOFF));
   fc_comFirst_SkinClrBtnUpd(_root.Bta_Setting_Mc.SkinChg_RadOn_mc,Number(bf_sts_BtaSet.STUP_BTASET_BTN_RANDON));
   fc_comFirst_SkinClrBtnUpd(_root.Bta_Setting_Mc.SkinChg_RadOff_mc,Number(bf_sts_BtaSet.STUP_BTASET_BTN_RANDOFF));
}
stop();
this.mcAvFull = this.Bta_All_Mc;
this.mcAvFull._x = 0;
_root.Bta_Setting_Mc.gotoAndStop("AU_TOP");
_root.mcAvSet = _root.Bta_Setting_Mc;
fc_BtaSet_SkinClrBtnUpd();
ColorCh_mc1 = [_root.Bta_Setting_Mc.SkinChg_RptOn_mc,_root.Bta_Setting_Mc.SkinChg_RptOff_mc,_root.Bta_Setting_Mc.SkinChg_RadOn_mc,_root.Bta_Setting_Mc.SkinChg_RadOff_mc,_root.Bta_Setting_Mc.SkinChg_AtOn_mc,_root.Bta_Setting_Mc.SkinChg_AtOff_mc,_root.Bta_Setting_Mc.SkinChg_BtOn_mc,_root.Bta_Setting_Mc.SkinChg_BtOff_mc,_root.Bta_Setting_Mc.SkinChg_connection_mc];
ColorCh_mc7 = [_root.Bta_Setting_Mc.PAT_OnSbase_420x264_Mc];
ColorCh_mc8 = [_root.Bta_Setting_Mc.PAT_Base_152x26_Mc0,_root.Bta_Setting_Mc.PAT_Base_152x26_Mc1,_root.Bta_Setting_Mc.PAT_Base_152x26_Mc2,_root.Bta_Setting_Mc.PAT_Base_152x26_Mc3];
ColorCh_mc9 = [_root.Bta_Setting_Mc.Pat_AvDisp_372x50_Mc];
SrcBgColorCh_mc = [_root.Av_Mult_Mc.btn_AvSource_mc.Pat_SrcSwBg_Mc];
if(nCurrentSkin == N_SKIN_BLUE)
{
   ColorCh_Cmd(ColorCh_mc1,ColorSet_Blue1);
   ColorCh_Cmd(ColorCh_mc7,ColorSet_Blue7);
   ColorCh_Cmd(ColorCh_mc8,ColorSet_Blue8);
   ColorCh_Cmd(ColorCh_mc9,ColorSet_Blue9);
   ColorCh_Cmd(SrcBgColorCh_mc,ColorSet_Blue4);
}
else if(nCurrentSkin == N_SKIN_GREEN)
{
   ColorCh_Cmd(ColorCh_mc1,ColorSet_Green1);
   ColorCh_Cmd(ColorCh_mc7,ColorSet_Green7);
   ColorCh_Cmd(ColorCh_mc8,ColorSet_Green8);
   ColorCh_Cmd(ColorCh_mc9,ColorSet_Green9);
   ColorCh_Cmd(SrcBgColorCh_mc,ColorSet_Green4);
}
else if(nCurrentSkin == N_SKIN_AMBER)
{
   ColorCh_Cmd(ColorCh_mc1,ColorSet_Amber1);
   ColorCh_Cmd(ColorCh_mc7,ColorSet_Amber7);
   ColorCh_Cmd(ColorCh_mc8,ColorSet_Amber8);
   ColorCh_Cmd(ColorCh_mc9,ColorSet_Amber9);
   ColorCh_Cmd(SrcBgColorCh_mc,ColorSet_Amber4);
}
else
{
   ColorCh_Cmd(ColorCh_mc1,ColorSet_Black);
   ColorCh_Cmd(ColorCh_mc7,ColorSet_Black);
   ColorCh_Cmd(ColorCh_mc8,ColorSet_Black);
   ColorCh_Cmd(ColorCh_mc9,ColorSet_Black);
   ColorCh_Cmd(SrcBgColorCh_mc,ColorSet_Black);
}
this.fc_com_BtaSetSetHdlr();
this.fc_com_BtaSetUpdBtn();
this.fc_com_BtaSetUpdSts();
fc_com_AudUpdSts();
