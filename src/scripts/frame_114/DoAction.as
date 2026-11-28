function fc_com_BkmErrSetHdlr()
{
   _root.Bkm_All_Mc.non_mc.onPress = fc_btn_NonPressHdlr;
}
function fc_com_BkmErrDelHdlr()
{
   _root.tsw_inp = null;
   delete _root.Bkm_All_Mc.non_mc.onPress;
}
function fc_com_BkmErrUpdSts()
{
   _root.Bkm_All_Mc.txt1.text = bf_sts_bkm.STUP_BKM_STR_MSG1;
   _root.Bkm_All_Mc.txt2.text = bf_sts_bkm.STUP_BKM_STR_MSG2;
   _root.Bkm_All_Mc.txt3.text = bf_sts_bkm.STUP_BKM_STR_MSG3;
}
_root.Av_Mult_Mc._x = -190;
