stop();
_root.All_HfConTrf_Mc._x = 0;
switch(Number(bf_sts_HfCon.STUP_HFCON_STS_MODE))
{
   case DRW_BLCON_PBR:
      _root.All_HfConTrf_Mc.gotoAndStop("TRANS");
      break;
   case DRW_BLCON_OPP:
      _root.All_HfConTrf_Mc.gotoAndStop("OPP");
      break;
   case DRW_BLCON_CMT:
      _root.All_HfConTrf_Mc.gotoAndStop("CMPLT");
}
ColorCh_mc2 = [_root.All_HfConTrf_Mc.background_mc];
if(nCurrentSkin == N_SKIN_BLUE)
{
   ColorCh_Cmd(ColorCh_mc2,ColorSet_Blue2);
}
else if(nCurrentSkin == N_SKIN_GREEN)
{
   ColorCh_Cmd(ColorCh_mc2,ColorSet_Green2);
}
else if(nCurrentSkin == N_SKIN_AMBER)
{
   ColorCh_Cmd(ColorCh_mc2,ColorSet_Amber2);
}
else
{
   ColorCh_Cmd(ColorCh_mc2,ColorSet_Black);
}
this.fc_com_HfConUpdSts();
this.fc_com_HfConUpdBtn();
