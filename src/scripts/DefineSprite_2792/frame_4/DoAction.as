function fc_mcp_ScreenSizSetNormalChgCol(col)
{
   this.btn_normal_mc.gotoAndStop(col);
   if(_root.Usb_Setting_Mc.btn_normal_mc._currentframe == _global.nBtnSelect)
   {
      _root.Usb_Setting_Mc.btn_normal_mc.btn_text.textColor = 0;
   }
   else if(_root.Usb_Setting_Mc.btn_normal_mc._currentframe == _global.nBtnTdown)
   {
      _root.Usb_Setting_Mc.btn_normal_mc.btn_text.textColor = 16777215;
   }
   else
   {
      _root.Usb_Setting_Mc.btn_normal_mc.btn_text.textColor = 16777215;
   }
}
function fc_mcp_ScreenSizSetWide1ChgCol(col)
{
   this.btn_wide1_mc.gotoAndStop(col);
   if(_root.Usb_Setting_Mc.btn_wide1_mc._currentframe == _global.nBtnSelect)
   {
      _root.Usb_Setting_Mc.btn_wide1_mc.btn_text.textColor = 0;
   }
   else if(_root.Usb_Setting_Mc.btn_wide1_mc._currentframe == _global.nBtnTdown)
   {
      _root.Usb_Setting_Mc.btn_wide1_mc.btn_text.textColor = 16777215;
   }
   else
   {
      _root.Usb_Setting_Mc.btn_wide1_mc.btn_text.textColor = 16777215;
   }
}
function fc_mcp_ScreenSizSetWide2ChgCol(col)
{
   this.btn_wide2_mc.gotoAndStop(col);
   if(_root.Usb_Setting_Mc.btn_wide2_mc._currentframe == _global.nBtnSelect)
   {
      _root.Usb_Setting_Mc.btn_wide2_mc.btn_text.textColor = 0;
   }
   else if(_root.Usb_Setting_Mc.btn_wide2_mc._currentframe == _global.nBtnTdown)
   {
      _root.Usb_Setting_Mc.btn_wide2_mc.btn_text.textColor = 16777215;
   }
   else
   {
      _root.Usb_Setting_Mc.btn_wide2_mc.btn_text.textColor = 16777215;
   }
}
function fc_mcp_ScreenSizSetClrCol()
{
   this.btn_normal_mc.gotoAndStop(_global.nBtnNormal);
   if(_root.Usb_Setting_Mc.btn_normal_mc._currentframe == _global.nBtnSelect)
   {
      _root.Usb_Setting_Mc.btn_normal_mc.btn_text.textColor = 0;
   }
   else if(_root.Usb_Setting_Mc.btn_normal_mc._currentframe == _global.nBtnTdown)
   {
      _root.Usb_Setting_Mc.btn_normal_mc.btn_text.textColor = 16777215;
   }
   else
   {
      _root.Usb_Setting_Mc.btn_normal_mc.btn_text.textColor = 16777215;
   }
   this.btn_wide1_mc.gotoAndStop(_global.nBtnNormal);
   if(_root.Usb_Setting_Mc.btn_wide1_mc._currentframe == _global.nBtnSelect)
   {
      _root.Usb_Setting_Mc.btn_wide1_mc.btn_text.textColor = 0;
   }
   else if(_root.Usb_Setting_Mc.btn_wide1_mc._currentframe == _global.nBtnTdown)
   {
      _root.Usb_Setting_Mc.btn_wide1_mc.btn_text.textColor = 16777215;
   }
   else
   {
      _root.Usb_Setting_Mc.btn_wide1_mc.btn_text.textColor = 16777215;
   }
   this.btn_wide2_mc.gotoAndStop(_global.nBtnNormal);
   if(_root.Usb_Setting_Mc.btn_normal_mc._currentframe == _global.nBtnSelect)
   {
      _root.Usb_Setting_Mc.btn_normal_mc.btn_text.textColor = 0;
   }
   else if(_root.Usb_Setting_Mc.btn_normal_mc._currentframe == _global.nBtnTdown)
   {
      _root.Usb_Setting_Mc.btn_normal_mc.btn_text.textColor = 16777215;
   }
   else
   {
      _root.Usb_Setting_Mc.btn_normal_mc.btn_text.textColor = 16777215;
   }
}
stop();
