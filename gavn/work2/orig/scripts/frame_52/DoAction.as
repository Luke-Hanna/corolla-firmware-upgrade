function fc_com_HfDmnSetHdlr()
{
   _root.All_HfDmn_Mc.non_mc.onPress = fc_btn_NonPressHdlr;
   switch(Number(bf_sts_HfDmn.STUP_HFDMN_STS_MODE))
   {
      case DRW_BLDMN_TYP_LST:
         fc_com_HfDmnLstSetHdlr();
         return;
      case DRW_BLDMN_TYP_HFSEL:
      case DRW_BLDMN_TYP_AUSEL:
         fc_com_HfDmnSelSetHdlr();
         return;
      case DRW_BLDMN_TYP_DTL:
         fc_com_HfDmnDtlSetHdlr();
         return;
      default:
         return;
   }
}
function fc_com_HfDmnLstSetHdlr()
{
   _root.All_HfDmn_Mc.btn_lstback_mc.onPress = fc_btn_HfpDmnLstBackPressHdlr;
   _root.All_HfDmn_Mc.btn_lstback_mc.onRelease = _root.All_HfDmn_Mc.btn_lstback_mc.onReleaseOutside = fc_btn_HfpDmnLstBackReleaseHdlr;
   _root.All_HfDmn_Mc.non_mc.onPress = fc_btn_NonPressHdlr;
   _root.All_HfDmn_Mc.btn_lst_addnew_mc.onPress = fc_btn_HfpDmnLstAddnewPressHdlr;
   _root.All_HfDmn_Mc.btn_lst_addnew_mc.onRelease = _root.All_HfDmn_Mc.btn_lst_addnew_mc.onReleaseOutside = fc_btn_HfpDmnLstAddnewReleaseHdlr;
   _root.All_HfDmn_Mc.btn_lst_del_mc.onPress = fc_btn_HfpDmnLstDelPressHdlr;
   _root.All_HfDmn_Mc.btn_lst_del_mc.onRelease = _root.All_HfDmn_Mc.btn_lst_del_mc.onReleaseOutside = fc_btn_HfpDmnLstDelReleaseHdlr;
   _root.All_HfDmn_Mc.btn_lst_dtl_mc.onPress = fc_btn_HfpDmnLstDtlPressHdlr;
   _root.All_HfDmn_Mc.btn_lst_dtl_mc.onRelease = _root.All_HfDmn_Mc.btn_lst_dtl_mc.onReleaseOutside = fc_btn_HfpDmnLstDtlReleaseHdlr;
   _root.All_HfDmn_Mc.btn_lst_lst1_mc.onPress = fc_btn_HfpDmnLstLst1PressHdlr;
   _root.All_HfDmn_Mc.btn_lst_lst1_mc.onRelease = _root.All_HfDmn_Mc.btn_lst_lst1_mc.onReleaseOutside = fc_btn_HfpDmnLstLst1ReleaseHdlr;
   _root.All_HfDmn_Mc.btn_lst_lst2_mc.onPress = fc_btn_HfpDmnLstLst2PressHdlr;
   _root.All_HfDmn_Mc.btn_lst_lst2_mc.onRelease = _root.All_HfDmn_Mc.btn_lst_lst2_mc.onReleaseOutside = fc_btn_HfpDmnLstLst2ReleaseHdlr;
   _root.All_HfDmn_Mc.btn_lst_lst3_mc.onPress = fc_btn_HfpDmnLstLst3PressHdlr;
   _root.All_HfDmn_Mc.btn_lst_lst3_mc.onRelease = _root.All_HfDmn_Mc.btn_lst_lst3_mc.onReleaseOutside = fc_btn_HfpDmnLstLst3ReleaseHdlr;
   _root.All_HfDmn_Mc.btn_lst_lst4_mc.onPress = fc_btn_HfpDmnLstLst4PressHdlr;
   _root.All_HfDmn_Mc.btn_lst_lst4_mc.onRelease = _root.All_HfDmn_Mc.btn_lst_lst4_mc.onReleaseOutside = fc_btn_HfpDmnLstLst4ReleaseHdlr;
   _root.All_HfDmn_Mc.btn_lst_lst5_mc.onPress = fc_btn_HfpDmnLstLst5PressHdlr;
   _root.All_HfDmn_Mc.btn_lst_lst5_mc.onRelease = _root.All_HfDmn_Mc.btn_lst_lst5_mc.onReleaseOutside = fc_btn_HfpDmnLstLst5ReleaseHdlr;
}
function fc_com_HfDmnSelSetHdlr()
{
   _root.All_HfDmn_Mc.btn_selback_mc.onPress = fc_btn_HfpDmnSelBackPressHdlr;
   _root.All_HfDmn_Mc.btn_selback_mc.onRelease = _root.All_HfDmn_Mc.btn_selback_mc.onReleaseOutside = fc_btn_HfpDmnSelBackReleaseHdlr;
   _root.All_HfDmn_Mc.btn_sel_addnew_mc.onPress = fc_btn_HfpDmnSelAddnewPressHdlr;
   _root.All_HfDmn_Mc.btn_sel_addnew_mc.onRelease = _root.All_HfDmn_Mc.btn_sel_addnew_mc.onReleaseOutside = fc_btn_HfpDmnSelAddnewReleaseHdlr;
   _root.All_HfDmn_Mc.btn_sel_con_mc.onPress = fc_btn_HfpDmnSelConPressHdlr;
   _root.All_HfDmn_Mc.btn_sel_con_mc.onRelease = _root.All_HfDmn_Mc.btn_sel_con_mc.onReleaseOutside = fc_btn_HfpDmnSelConReleaseHdlr;
   _root.All_HfDmn_Mc.btn_sel_discon_mc.onPress = fc_btn_HfpDmnSelDisconPressHdlr;
   _root.All_HfDmn_Mc.btn_sel_discon_mc.onRelease = _root.All_HfDmn_Mc.btn_sel_discon_mc.onReleaseOutside = fc_btn_HfpDmnSelDisconReleaseHdlr;
   _root.All_HfDmn_Mc.btn_sel_lst1_mc.onPress = fc_btn_HfpDmnSelLst1PressHdlr;
   _root.All_HfDmn_Mc.btn_sel_lst1_mc.onRelease = _root.All_HfDmn_Mc.btn_sel_lst1_mc.onReleaseOutside = fc_btn_HfpDmnSelLst1ReleaseHdlr;
   _root.All_HfDmn_Mc.btn_sel_lst2_mc.onPress = fc_btn_HfpDmnSelLst2PressHdlr;
   _root.All_HfDmn_Mc.btn_sel_lst2_mc.onRelease = _root.All_HfDmn_Mc.btn_sel_lst2_mc.onReleaseOutside = fc_btn_HfpDmnSelLst2ReleaseHdlr;
   _root.All_HfDmn_Mc.btn_sel_lst3_mc.onPress = fc_btn_HfpDmnSelLst3PressHdlr;
   _root.All_HfDmn_Mc.btn_sel_lst3_mc.onRelease = _root.All_HfDmn_Mc.btn_sel_lst3_mc.onReleaseOutside = fc_btn_HfpDmnSelLst3ReleaseHdlr;
   _root.All_HfDmn_Mc.btn_sel_lst4_mc.onPress = fc_btn_HfpDmnSelLst4PressHdlr;
   _root.All_HfDmn_Mc.btn_sel_lst4_mc.onRelease = _root.All_HfDmn_Mc.btn_sel_lst4_mc.onReleaseOutside = fc_btn_HfpDmnSelLst4ReleaseHdlr;
   _root.All_HfDmn_Mc.btn_sel_lst5_mc.onPress = fc_btn_HfpDmnSelLst5PressHdlr;
   _root.All_HfDmn_Mc.btn_sel_lst5_mc.onRelease = _root.All_HfDmn_Mc.btn_sel_lst5_mc.onReleaseOutside = fc_btn_HfpDmnSelLst5ReleaseHdlr;
}
function fc_com_HfDmnDtlSetHdlr()
{
}
function fc_com_HfDmnDelHdlr()
{
   switch(Number(bf_sts_HfDmn.STUP_HFDMN_STS_MODE))
   {
      case DRW_BLDMN_TYP_LST:
         fc_com_HfDmnLstDelHdlr();
         return;
      case DRW_BLDMN_TYP_HFSEL:
      case DRW_BLDMN_TYP_AUSEL:
         fc_com_HfDmnSelDelHdlr();
         return;
      case DRW_BLDMN_TYP_DTL:
         fc_com_HfDmnDtlDelHdlr();
         return;
      default:
         return;
   }
}
function fc_com_HfDmnLstDelHdlr()
{
   delete _root.All_HfDmn_Mc.btn_lstback_mc.onPress;
   delete _root.All_HfDmn_Mc.btn_lstback_mc.onRelease;
   delete _root.All_HfDmn_Mc.btn_lstback_mc.onReleaseOutside;
   delete _root.All_HfDmn_Mc.non_mc.onPress;
   delete _root.All_HfDmn_Mc.btn_lst_addnew_mc.onPress;
   delete _root.All_HfDmn_Mc.btn_lst_addnew_mc.onRelease;
   delete _root.All_HfDmn_Mc.btn_lst_addnew_mc.onReleaseOutside;
   delete _root.All_HfDmn_Mc.btn_lst_del_mc.onPress;
   delete _root.All_HfDmn_Mc.btn_lst_del_mc.onRelease;
   delete _root.All_HfDmn_Mc.btn_lst_del_mc.onReleaseOutside;
   delete _root.All_HfDmn_Mc.btn_lst_dtl_mc.onPress;
   delete _root.All_HfDmn_Mc.btn_lst_dtl_mc.onRelease;
   delete _root.All_HfDmn_Mc.btn_lst_dtl_mc.onReleaseOutside;
   delete _root.All_HfDmn_Mc.btn_lst_lst1_mc.onPress;
   delete _root.All_HfDmn_Mc.btn_lst_lst1_mc.onRelease;
   delete _root.All_HfDmn_Mc.btn_lst_lst1_mc.onReleaseOutside;
   delete _root.All_HfDmn_Mc.btn_lst_lst2_mc.onPress;
   delete _root.All_HfDmn_Mc.btn_lst_lst2_mc.onRelease;
   delete _root.All_HfDmn_Mc.btn_lst_lst2_mc.onReleaseOutside;
   delete _root.All_HfDmn_Mc.btn_lst_lst3_mc.onPress;
   delete _root.All_HfDmn_Mc.btn_lst_lst3_mc.onRelease;
   delete _root.All_HfDmn_Mc.btn_lst_lst3_mc.onReleaseOutside;
   delete _root.All_HfDmn_Mc.btn_lst_lst4_mc.onPress;
   delete _root.All_HfDmn_Mc.btn_lst_lst4_mc.onRelease;
   delete _root.All_HfDmn_Mc.btn_lst_lst4_mc.onReleaseOutside;
   delete _root.All_HfDmn_Mc.btn_lst_lst5_mc.onPress;
   delete _root.All_HfDmn_Mc.btn_lst_lst5_mc.onRelease;
   delete _root.All_HfDmn_Mc.btn_lst_lst5_mc.onReleaseOutside;
}
function fc_com_HfDmnSelDelHdlr()
{
   delete _root.All_HfDmn_Mc.btn_selback_mc.onPress;
   delete _root.All_HfDmn_Mc.btn_selback_mc.onRelease;
   delete _root.All_HfDmn_Mc.btn_selback_mc.onReleaseOutside;
   delete _root.All_HfDmn_Mc.btn_sel_addnew_mc.onPress;
   delete _root.All_HfDmn_Mc.btn_sel_addnew_mc.onRelease;
   delete _root.All_HfDmn_Mc.btn_sel_addnew_mc.onReleaseOutside;
   delete _root.All_HfDmn_Mc.btn_sel_con_mc.onPress;
   delete _root.All_HfDmn_Mc.btn_sel_con_mc.onRelease;
   delete _root.All_HfDmn_Mc.btn_sel_con_mc.onReleaseOutside;
   delete _root.All_HfDmn_Mc.btn_sel_discon_mc.onPress;
   delete _root.All_HfDmn_Mc.btn_sel_discon_mc.onRelease;
   delete _root.All_HfDmn_Mc.btn_sel_discon_mc.onReleaseOutside;
   delete _root.All_HfDmn_Mc.btn_sel_lst1_mc.onPress;
   delete _root.All_HfDmn_Mc.btn_sel_lst1_mc.onRelease;
   delete _root.All_HfDmn_Mc.btn_sel_lst1_mc.onReleaseOutside;
   delete _root.All_HfDmn_Mc.btn_sel_lst2_mc.onPress;
   delete _root.All_HfDmn_Mc.btn_sel_lst2_mc.onRelease;
   delete _root.All_HfDmn_Mc.btn_sel_lst2_mc.onReleaseOutside;
   delete _root.All_HfDmn_Mc.btn_sel_lst3_mc.onPress;
   delete _root.All_HfDmn_Mc.btn_sel_lst3_mc.onRelease;
   delete _root.All_HfDmn_Mc.btn_sel_lst3_mc.onReleaseOutside;
   delete _root.All_HfDmn_Mc.btn_sel_lst4_mc.onPress;
   delete _root.All_HfDmn_Mc.btn_sel_lst4_mc.onRelease;
   delete _root.All_HfDmn_Mc.btn_sel_lst4_mc.onReleaseOutside;
   delete _root.All_HfDmn_Mc.btn_sel_lst5_mc.onPress;
   delete _root.All_HfDmn_Mc.btn_sel_lst5_mc.onRelease;
   delete _root.All_HfDmn_Mc.btn_sel_lst5_mc.onReleaseOutside;
}
function fc_com_HfDmnDtlDelHdlr()
{
}
function fc_com_HfDmnUpdBtn()
{
   switch(Number(bf_sts_HfDmn.STUP_HFDMN_STS_MODE))
   {
      case DRW_BLDMN_TYP_LST:
         fc_com_HfDmnLstUpdBtn();
         return;
      case DRW_BLDMN_TYP_HFSEL:
      case DRW_BLDMN_TYP_AUSEL:
         fc_com_HfDmnSelUpdBtn();
         return;
      case DRW_BLDMN_TYP_DTL:
         fc_com_HfDmnDtlUpdBtn();
         return;
      default:
         return;
   }
}
function fc_com_HfDmnLstUpdBtn()
{
   fc_com_SetBtn(_root.All_HfDmn_Mc.btn_lstback_mc,Number(bf_sts_HfDmn.STUP_HFDMN_BTN_LSTBACK));
   fc_com_SetBtn(_root.All_HfDmn_Mc.btn_lst_addnew_mc,Number(bf_sts_HfDmn.STUP_HFDMN_BTN_LSTADDNEW));
   fc_com_SetBtn(_root.All_HfDmn_Mc.btn_lst_del_mc,Number(bf_sts_HfDmn.STUP_HFDMN_BTN_LSTDEL));
   fc_com_SetBtn(_root.All_HfDmn_Mc.btn_lst_dtl_mc,Number(bf_sts_HfDmn.STUP_HFDMN_BTN_LSTDTL));
   fc_com_SetBtn(_root.All_HfDmn_Mc.btn_lst_lst1_mc,Number(bf_sts_HfDmn.STUP_HFDMN_BTN_LSTLST1));
   fc_com_SetBtn(_root.All_HfDmn_Mc.btn_lst_lst2_mc,Number(bf_sts_HfDmn.STUP_HFDMN_BTN_LSTLST2));
   fc_com_SetBtn(_root.All_HfDmn_Mc.btn_lst_lst3_mc,Number(bf_sts_HfDmn.STUP_HFDMN_BTN_LSTLST3));
   fc_com_SetBtn(_root.All_HfDmn_Mc.btn_lst_lst4_mc,Number(bf_sts_HfDmn.STUP_HFDMN_BTN_LSTLST4));
   fc_com_SetBtn(_root.All_HfDmn_Mc.btn_lst_lst5_mc,Number(bf_sts_HfDmn.STUP_HFDMN_BTN_LSTLST5));
}
function fc_com_HfDmnSelUpdBtn()
{
   fc_com_SetBtn(_root.All_HfDmn_Mc.btn_selback_mc,Number(bf_sts_HfDmn.STUP_HFDMN_BTN_SELBACK));
   fc_com_SetBtn(_root.All_HfDmn_Mc.btn_sel_addnew_mc,Number(bf_sts_HfDmn.STUP_HFDMN_BTN_SELADDNEW));
   fc_com_SetBtn(_root.All_HfDmn_Mc.btn_sel_con_mc,Number(bf_sts_HfDmn.STUP_HFDMN_BTN_SELCON));
   fc_com_SetBtn(_root.All_HfDmn_Mc.btn_sel_discon_mc,Number(bf_sts_HfDmn.STUP_HFDMN_BTN_SELDISCON));
   fc_com_SetBtn(_root.All_HfDmn_Mc.btn_sel_lst1_mc,Number(bf_sts_HfDmn.STUP_HFDMN_BTN_SELLST1));
   fc_com_SetBtn(_root.All_HfDmn_Mc.btn_sel_lst2_mc,Number(bf_sts_HfDmn.STUP_HFDMN_BTN_SELLST2));
   fc_com_SetBtn(_root.All_HfDmn_Mc.btn_sel_lst3_mc,Number(bf_sts_HfDmn.STUP_HFDMN_BTN_SELLST3));
   fc_com_SetBtn(_root.All_HfDmn_Mc.btn_sel_lst4_mc,Number(bf_sts_HfDmn.STUP_HFDMN_BTN_SELLST4));
   fc_com_SetBtn(_root.All_HfDmn_Mc.btn_sel_lst5_mc,Number(bf_sts_HfDmn.STUP_HFDMN_BTN_SELLST5));
}
function fc_com_HfDmnDtlUpdBtn()
{
}
function fc_com_HfDmnUpdSts()
{
   switch(Number(bf_sts_HfDmn.STUP_HFDMN_STS_MODE))
   {
      case DRW_BLDMN_TYP_LST:
         fc_com_HfDmnLstUpdSts();
         return;
      case DRW_BLDMN_TYP_HFSEL:
      case DRW_BLDMN_TYP_AUSEL:
         fc_com_HfDmnSelUpdSts();
         return;
      case DRW_BLDMN_TYP_DTL:
         fc_com_HfDmnDtlUpdSts();
         return;
      default:
         return;
   }
}
function fc_com_HfDmnLstUpdSts()
{
   _root.All_HfDmn_Mc.btn_lst_addnew_mc.btn_text.text = bf_sts_HfDmn.STUP_HFDMN_STR_LSTADDNEW;
   _root.All_HfDmn_Mc.btn_lst_del_mc.btn_text.text = bf_sts_HfDmn.STUP_HFDMN_STR_LSTDEL;
   _root.All_HfDmn_Mc.btn_lst_dtl_mc.btn_text.text = bf_sts_HfDmn.STUP_HFDMN_STR_LSTDTL;
   _root.All_HfDmn_Mc.Preference_text.text = bf_sts_HfDmn.STUP_HFDMN_STR_LSTTTL;
   _root.All_HfDmn_Mc.Phone_text.text = bf_sts_HfDmn.STUP_HFDMN_STS_LSTTELNAME;
   _root.All_HfDmn_Mc.btn_lst_lst1_mc.btn_text.text = bf_sts_HfDmn.STUP_HFDMN_STS_LSTLTTL1;
   _root.All_HfDmn_Mc.btn_lst_lst2_mc.btn_text.text = bf_sts_HfDmn.STUP_HFDMN_STS_LSTLTTL2;
   _root.All_HfDmn_Mc.btn_lst_lst3_mc.btn_text.text = bf_sts_HfDmn.STUP_HFDMN_STS_LSTLTTL3;
   _root.All_HfDmn_Mc.btn_lst_lst4_mc.btn_text.text = bf_sts_HfDmn.STUP_HFDMN_STS_LSTLTTL4;
   _root.All_HfDmn_Mc.btn_lst_lst5_mc.btn_text.text = bf_sts_HfDmn.STUP_HFDMN_STS_LSTLTTL5;
   var _loc3_ = new Array(_root.All_HfDmn_Mc.hf1_mc,_root.All_HfDmn_Mc.hf2_mc,_root.All_HfDmn_Mc.hf3_mc,_root.All_HfDmn_Mc.hf4_mc,_root.All_HfDmn_Mc.hf5_mc);
   var _loc4_ = new Array(_root.All_HfDmn_Mc.Au1_mc,_root.All_HfDmn_Mc.Au2_mc,_root.All_HfDmn_Mc.Au3_mc,_root.All_HfDmn_Mc.Au4_mc,_root.All_HfDmn_Mc.Au5_mc);
   var _loc5_ = new Array(bf_sts_HfDmn.STUP_HFDMN_STS_LSTPRO1,bf_sts_HfDmn.STUP_HFDMN_STS_LSTPRO2,bf_sts_HfDmn.STUP_HFDMN_STS_LSTPRO3,bf_sts_HfDmn.STUP_HFDMN_STS_LSTPRO4,bf_sts_HfDmn.STUP_HFDMN_STS_LSTPRO5);
   var _loc2_ = 0;
   while(_loc2_ < 5)
   {
      switch(Number(_loc5_[_loc2_]))
      {
         case DRW_BLDMN_TYP_H2A:
            _loc3_[_loc2_].gotoAndStop(2);
            _loc4_[_loc2_].gotoAndStop(2);
            break;
         case DRW_BLDMN_TYP_HFR:
            _loc3_[_loc2_].gotoAndStop(2);
            _loc4_[_loc2_].gotoAndStop(1);
            break;
         case DRW_BLDMN_TYP_BTA:
            _loc3_[_loc2_].gotoAndStop(1);
            _loc4_[_loc2_].gotoAndStop(2);
            break;
         case DRW_BLDMN_TYP_NON:
         default:
            _loc3_[_loc2_].gotoAndStop(1);
            _loc4_[_loc2_].gotoAndStop(1);
      }
      _loc2_ = _loc2_ + 1;
   }
   if(Number(bf_sts_HfDmn.STUP_HFDMN_STS_LSTBT1) == DRW_STSATR_OFF)
   {
      _root.All_HfDmn_Mc.bt1_mc.gotoAndStop(2);
   }
   else
   {
      _root.All_HfDmn_Mc.bt1_mc.gotoAndStop(1);
   }
   if(Number(bf_sts_HfDmn.STUP_HFDMN_STS_LSTBT2) == DRW_STSATR_OFF)
   {
      _root.All_HfDmn_Mc.bt2_mc.gotoAndStop(2);
   }
   else
   {
      _root.All_HfDmn_Mc.bt2_mc.gotoAndStop(1);
   }
   if(Number(bf_sts_HfDmn.STUP_HFDMN_STS_LSTBT3) == DRW_STSATR_OFF)
   {
      _root.All_HfDmn_Mc.bt3_mc.gotoAndStop(2);
   }
   else
   {
      _root.All_HfDmn_Mc.bt3_mc.gotoAndStop(1);
   }
   if(Number(bf_sts_HfDmn.STUP_HFDMN_STS_LSTBT4) == DRW_STSATR_OFF)
   {
      _root.All_HfDmn_Mc.bt4_mc.gotoAndStop(2);
   }
   else
   {
      _root.All_HfDmn_Mc.bt4_mc.gotoAndStop(1);
   }
   if(Number(bf_sts_HfDmn.STUP_HFDMN_STS_LSTBT5) == DRW_STSATR_OFF)
   {
      _root.All_HfDmn_Mc.bt5_mc.gotoAndStop(2);
   }
   else
   {
      _root.All_HfDmn_Mc.bt5_mc.gotoAndStop(1);
   }
}
function fc_com_HfDmnSelUpdSts()
{
   _root.All_HfDmn_Mc.btn_sel_addnew_mc.btn_text.text = bf_sts_HfDmn.STUP_HFDMN_STR_SELADDNEW;
   _root.All_HfDmn_Mc.btn_sel_con_mc.btn_text.text = bf_sts_HfDmn.STUP_HFDMN_STR_SELCON;
   _root.All_HfDmn_Mc.btn_sel_discon_mc.btn_text.text = bf_sts_HfDmn.STUP_HFDMN_STR_SELDISCON;
   _root.All_HfDmn_Mc.ConTitle_text.text = bf_sts_HfDmn.STUP_HFDMN_STR_SELTTL;
   _root.All_HfDmn_Mc.SelPhone_text.text = bf_sts_HfDmn.STUP_HFDMN_STS_SELTELNAME;
   _root.All_HfDmn_Mc.btn_sel_lst1_mc.btn_text.text = bf_sts_HfDmn.STUP_HFDMN_STS_SELLTTL1;
   _root.All_HfDmn_Mc.btn_sel_lst2_mc.btn_text.text = bf_sts_HfDmn.STUP_HFDMN_STS_SELLTTL2;
   _root.All_HfDmn_Mc.btn_sel_lst3_mc.btn_text.text = bf_sts_HfDmn.STUP_HFDMN_STS_SELLTTL3;
   _root.All_HfDmn_Mc.btn_sel_lst4_mc.btn_text.text = bf_sts_HfDmn.STUP_HFDMN_STS_SELLTTL4;
   _root.All_HfDmn_Mc.btn_sel_lst5_mc.btn_text.text = bf_sts_HfDmn.STUP_HFDMN_STS_SELLTTL5;
   var _loc3_ = new Array(_root.All_HfDmn_Mc.hfselhf1_mc,_root.All_HfDmn_Mc.hfselhf2_mc,_root.All_HfDmn_Mc.hfselhf3_mc,_root.All_HfDmn_Mc.hfselhf4_mc,_root.All_HfDmn_Mc.hfselhf5_mc);
   var _loc4_ = new Array(_root.All_HfDmn_Mc.hfselAu1_mc,_root.All_HfDmn_Mc.hfselAu2_mc,_root.All_HfDmn_Mc.hfselAu3_mc,_root.All_HfDmn_Mc.hfselAu4_mc,_root.All_HfDmn_Mc.hfselAu5_mc);
   var _loc5_ = new Array(bf_sts_HfDmn.STUP_HFDMN_STS_SELPRO1,bf_sts_HfDmn.STUP_HFDMN_STS_SELPRO2,bf_sts_HfDmn.STUP_HFDMN_STS_SELPRO3,bf_sts_HfDmn.STUP_HFDMN_STS_SELPRO4,bf_sts_HfDmn.STUP_HFDMN_STS_SELPRO5);
   var _loc2_ = 0;
   while(_loc2_ < 5)
   {
      switch(Number(_loc5_[_loc2_]))
      {
         case DRW_BLDMN_TYP_H2A:
            _loc3_[_loc2_].gotoAndStop(2);
            _loc4_[_loc2_].gotoAndStop(2);
            break;
         case DRW_BLDMN_TYP_HFR:
            _loc3_[_loc2_].gotoAndStop(2);
            _loc4_[_loc2_].gotoAndStop(1);
            break;
         case DRW_BLDMN_TYP_BTA:
            _loc3_[_loc2_].gotoAndStop(1);
            _loc4_[_loc2_].gotoAndStop(2);
            break;
         case DRW_BLDMN_TYP_NON:
         default:
            _loc3_[_loc2_].gotoAndStop(1);
            _loc4_[_loc2_].gotoAndStop(1);
      }
      _loc2_ = _loc2_ + 1;
   }
   if(Number(bf_sts_HfDmn.STUP_HFDMN_STS_SELBT1) == DRW_STSATR_OFF)
   {
      _root.All_HfDmn_Mc.hfselbt1_mc.gotoAndStop(2);
   }
   else
   {
      _root.All_HfDmn_Mc.hfselbt1_mc.gotoAndStop(1);
   }
   if(Number(bf_sts_HfDmn.STUP_HFDMN_STS_SELBT2) == DRW_STSATR_OFF)
   {
      _root.All_HfDmn_Mc.hfselbt2_mc.gotoAndStop(2);
   }
   else
   {
      _root.All_HfDmn_Mc.hfselbt2_mc.gotoAndStop(1);
   }
   if(Number(bf_sts_HfDmn.STUP_HFDMN_STS_SELBT3) == DRW_STSATR_OFF)
   {
      _root.All_HfDmn_Mc.hfselbt3_mc.gotoAndStop(2);
   }
   else
   {
      _root.All_HfDmn_Mc.hfselbt3_mc.gotoAndStop(1);
   }
   if(Number(bf_sts_HfDmn.STUP_HFDMN_STS_SELBT4) == DRW_STSATR_OFF)
   {
      _root.All_HfDmn_Mc.hfselbt4_mc.gotoAndStop(2);
   }
   else
   {
      _root.All_HfDmn_Mc.hfselbt4_mc.gotoAndStop(1);
   }
   if(Number(bf_sts_HfDmn.STUP_HFDMN_STS_SELBT5) == DRW_STSATR_OFF)
   {
      _root.All_HfDmn_Mc.hfselbt5_mc.gotoAndStop(2);
   }
   else
   {
      _root.All_HfDmn_Mc.hfselbt5_mc.gotoAndStop(1);
   }
}
function fc_com_HfDmnDtlUpdSts()
{
}
var text16BLFnt = new TextFormat();
text16BLFnt.bold = true;
text16BLFnt.font = "Tahoma";
text16BLFnt.size = 16;
text16BLFnt.align = "left";
text16BLFnt.color = 16777215;
_root.Av_Mult_Mc.time_mc._y = N_TIME_POS_Y;
