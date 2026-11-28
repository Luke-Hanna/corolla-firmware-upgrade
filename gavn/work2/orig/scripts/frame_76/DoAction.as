function fc_com_HfConSetHdlr()
{
   _root.All_HfCon_Mc.btn_cancel_mc.onPress = fc_btn_HfConCanPressHdlr;
   _root.All_HfCon_Mc.btn_cancel_mc.onRelease = fc_btn_HfConCanReleaseHdlr;
   _root.All_HfCon_Mc.btn_cancel_mc.onReleaseOutside = fc_btn_HfConCanReleaseHdlr;
}
function fc_com_HfConDelHdlr()
{
   delete _root.All_HfCon_Mc.btn_cancel_mc.onPress;
   delete _root.All_HfCon_Mc.btn_cancel_mc.onRelease;
   delete _root.All_HfCon_Mc.btn_cancel_mc.onReleaseOutside;
}
function fc_com_HfConUpdSts()
{
   _root.All_HfCon_Mc.btn_cancel_mc.btn_text.text = bf_sts_HfCon.STUP_HFCON_STR_CAN;
   switch(Number(bf_sts_HfCon.STUP_HFCON_STS_MODE))
   {
      case DRW_BLCON_ENT:
         fc_com_HfConEntUpdSts();
         return;
      case DRW_BLCON_CON:
         fc_com_HfConConUpdSts();
         return;
      case DRW_BLCON_PBR:
      case DRW_BLCON_OPP:
      case DRW_BLCON_CMT:
         fc_com_HfConTrsUpdSts();
         return;
      default:
         return;
   }
}
function fc_com_HfConEntUpdSts()
{
   _root.All_HfCon_Mc.title1_text.text = bf_sts_HfCon.STUP_HFCON_STS_CON1 + bf_sts_HfCon.STUP_HFCON_STS_CON2;
   _root.All_HfCon_Mc.fc_mcp_AllHfEntSts(bf_sts_HfCon.STUP_HFCON_STS_NAME,bf_sts_HfCon.STUP_HFCON_STS_ADDR,bf_sts_HfCon.STUP_HFCON_STS_PAS);
   _root.All_HfCon_Mc.title2_text.text = bf_sts_HfCon.STUP_HFCON_STS_SSP1;
   _root.All_HfCon_Mc.title3_text.text = bf_sts_HfCon.STUP_HFCON_STS_SSP2;
   _root.All_HfCon_Mc.item1_text.text = bf_sts_HfCon.STUP_HFCON_STR_ITEM1;
   _root.All_HfCon_Mc.item2_text.text = bf_sts_HfCon.STUP_HFCON_STR_ITEM2;
   _root.All_HfCon_Mc.item3_text.text = bf_sts_HfCon.STUP_HFCON_STR_ITEM3;
   _root.All_HfCon_Mc.colon1_text.text = ":";
   _root.All_HfCon_Mc.colon2_text.text = ":";
   _root.All_HfCon_Mc.colon3_text.text = ":";
}
function fc_com_HfConConUpdSts()
{
   _root.All_HfCon_Mc.title1_text.text = bf_sts_HfCon.STUP_HFCON_STS_CON1 + bf_sts_HfCon.STUP_HFCON_STS_CON2;
   _root.All_HfCon_Mc.deviceName_text.text = bf_sts_HfCon.STUP_HFCON_STS_HCON;
   _root.All_HfCon_Mc.deviceAddr_text.text = bf_sts_HfCon.STUP_HFCON_STS_BCON;
   _root.All_HfCon_Mc.passCode_text.text = "";
   _root.All_HfCon_Mc.title2_text.text = bf_sts_HfCon.STUP_HFCON_STS_SSP1;
   _root.All_HfCon_Mc.title3_text.text = bf_sts_HfCon.STUP_HFCON_STS_SSP2;
   _root.All_HfCon_Mc.item1_text.text = bf_sts_HfCon.STUP_HFCON_STR_ITEM1;
   _root.All_HfCon_Mc.item2_text.text = bf_sts_HfCon.STUP_HFCON_STR_ITEM2;
   _root.All_HfCon_Mc.item3_text.text = "";
   _root.All_HfCon_Mc.colon1_text.text = ":";
   _root.All_HfCon_Mc.colon2_text.text = ":";
   _root.All_HfCon_Mc.colon3_text.text = "";
}
function fc_com_HfConTrsUpdSts()
{
   if(Number(bf_sts_HfCon.STUP_HFCON_STS_PAB) == 255)
   {
      _root.All_HfConTrf_Mc.pbr_mc._width = 0;
      _root.All_HfConTrf_Mc.pbrbas_mc.gotoAndStop(1);
   }
   else
   {
      _root.All_HfConTrf_Mc.pbrbas_mc.gotoAndStop(2);
      _root.All_HfConTrf_Mc.pbr_mc._width = Number(bf_sts_HfCon.STUP_HFCON_STS_PAB) / 100 * 376;
   }
   if(Number(bf_sts_HfCon.STUP_HFCON_STS_MODE) == DRW_BLCON_PBR)
   {
      _root.All_HfConTrf_Mc.text1.text = bf_sts_HfCon.STUP_HFCON_STR_TXT1;
      _root.All_HfConTrf_Mc.text2.text = bf_sts_HfCon.STUP_HFCON_STR_TXT2;
   }
   else if(Number(bf_sts_HfCon.STUP_HFCON_STS_MODE) == DRW_BLCON_OPP)
   {
      if(Number(bf_sts_HfCon.STUP_HFCON_STS_PAB) == 255)
      {
         if(bf_sts_HfCon.STUP_HFCON_STR_TXT2 == "" && bf_sts_HfCon.STUP_HFCON_STR_TXT3 == "")
         {
            _root.All_HfConTrf_Mc.text4._y = 119;
            _root.All_HfConTrf_Mc.text5._y = -100;
            _root.All_HfConTrf_Mc.text6._y = -100;
         }
         else if(bf_sts_HfCon.STUP_HFCON_STR_TXT3 == "")
         {
            _root.All_HfConTrf_Mc.text4._y = 107;
            _root.All_HfConTrf_Mc.text5._y = 131;
            _root.All_HfConTrf_Mc.text6._y = -100;
         }
         else
         {
            _root.All_HfConTrf_Mc.text4._y = 95;
            _root.All_HfConTrf_Mc.text5._y = 119;
            _root.All_HfConTrf_Mc.text6._y = 143;
         }
      }
      else if(bf_sts_HfCon.STUP_HFCON_STR_TXT2 == "" && bf_sts_HfCon.STUP_HFCON_STR_TXT3 == "")
      {
         _root.All_HfConTrf_Mc.text4._y = 91;
         _root.All_HfConTrf_Mc.text5._y = -100;
         _root.All_HfConTrf_Mc.text6._y = -100;
      }
      else if(bf_sts_HfCon.STUP_HFCON_STR_TXT3 == "")
      {
         _root.All_HfConTrf_Mc.text4._y = 79;
         _root.All_HfConTrf_Mc.text5._y = 103;
         _root.All_HfConTrf_Mc.text6._y = -100;
      }
      else
      {
         _root.All_HfConTrf_Mc.text4._y = 67;
         _root.All_HfConTrf_Mc.text5._y = 91;
         _root.All_HfConTrf_Mc.text6._y = 115;
      }
      _root.All_HfConTrf_Mc.text4.text = bf_sts_HfCon.STUP_HFCON_STR_TXT1;
      _root.All_HfConTrf_Mc.text5.text = bf_sts_HfCon.STUP_HFCON_STR_TXT2;
      _root.All_HfConTrf_Mc.text6.text = bf_sts_HfCon.STUP_HFCON_STR_TXT3;
   }
   else if(Number(bf_sts_HfCon.STUP_HFCON_STS_MODE) == DRW_BLCON_CMT)
   {
      _root.All_HfConTrf_Mc.text3.text = bf_sts_HfCon.STUP_HFCON_STR_TXT3;
   }
}
function fc_com_HfConSkinChg()
{
   var _loc3_ = [_root.All_HfCon_Mc.SkinChg_cancel_mc];
   var _loc4_ = [_root.All_HfCon_Mc.background_mc];
   if(nCurrentSkin == N_SKIN_BLUE)
   {
      ColorCh_Cmd(_loc3_,ColorSet_Blue1);
      ColorCh_Cmd(_loc4_,ColorSet_Blue8);
   }
   else if(nCurrentSkin == N_SKIN_GREEN)
   {
      ColorCh_Cmd(_loc3_,ColorSet_Green1);
      ColorCh_Cmd(_loc4_,ColorSet_Green8);
   }
   else if(nCurrentSkin == N_SKIN_AMBER)
   {
      ColorCh_Cmd(_loc3_,ColorSet_Amber1);
      ColorCh_Cmd(_loc4_,ColorSet_Amber8);
   }
   else
   {
      ColorCh_Cmd(_loc3_,ColorSet_Black);
      ColorCh_Cmd(_loc4_,ColorSet_Black);
   }
   _global.MFExt.doGC();
}
_root.Av_Mult_Mc.time_mc._y = N_TIME_NON;
