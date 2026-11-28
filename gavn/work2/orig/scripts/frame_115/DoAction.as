stop();
ColorCh_mc8 = [_root.Bkm_All_Mc.PAT_Frame_460x180];
if(nCurrentSkin == N_SKIN_BLUE)
{
   ColorCh_Cmd(ColorCh_mc8,ColorSet_Blue8);
}
else if(nCurrentSkin == N_SKIN_GREEN)
{
   ColorCh_Cmd(ColorCh_mc8,ColorSet_Green8);
}
else if(nCurrentSkin == N_SKIN_AMBER)
{
   ColorCh_Cmd(ColorCh_mc8,ColorSet_Amber8);
}
else
{
   ColorCh_Cmd(ColorCh_mc8,ColorSet_Black);
}
fc_com_BkmErrDelHdlr();
fc_com_BkmErrSetHdlr();
fc_com_BkmErrUpdSts();
