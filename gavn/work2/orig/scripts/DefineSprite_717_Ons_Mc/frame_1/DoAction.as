function fc_mcp_RdsBtnChgCol(col)
{
   _root.Ons_Mc.btn_rds_mc.gotoAndStop(col);
   if(_root.Ons_Mc.btn_rds_mc._currentframe == _global.nBtnSelect)
   {
      _root.Ons_Mc.btn_rds_mc.btn_text1.textColor = N_TXTCOLOR_BLACK;
      _root.Ons_Mc.btn_rds_mc.btn_text2.textColor = N_TXTCOLOR_BLACK;
   }
   else if(_root.Ons_Mc.btn_rds_mc._currentframe == _global.nBtnTdown)
   {
      _root.Ons_Mc.btn_rds_mc.btn_text1.textColor = N_TXTCOLOR_GRAY;
      _root.Ons_Mc.btn_rds_mc.btn_text2.textColor = N_TXTCOLOR_GRAY;
   }
   else
   {
      _root.Ons_Mc.btn_rds_mc.btn_text1.textColor = N_TXTCOLOR_WHITE;
      _root.Ons_Mc.btn_rds_mc.btn_text2.textColor = N_TXTCOLOR_WHITE;
   }
}
function fc_mcp_CloseBtnChgCol(col)
{
   _root.Ons_Mc.btn_close_mc.gotoAndStop(col);
}
function fc_mcp_BtnSplitChgCol(col)
{
   _root.Ons_Mc.btn_split_mc.gotoAndStop(col);
   if(_root.Ons_Mc.btn_split_mc._currentframe == _global.nBtnSelect)
   {
      _root.Ons_Mc.btn_split_mc.btn_text.textColor = N_TXTCOLOR_BLACK;
   }
   else if(_root.Ons_Mc.btn_split_mc._currentframe == _global.nBtnTdown)
   {
      _root.Ons_Mc.btn_split_mc.btn_text.textColor = N_TXTCOLOR_GRAY;
   }
   else
   {
      _root.Ons_Mc.btn_split_mc.btn_text.textColor = N_TXTCOLOR_WHITE;
   }
}
