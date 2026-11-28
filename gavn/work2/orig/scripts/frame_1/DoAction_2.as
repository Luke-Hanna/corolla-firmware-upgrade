function intervalGC()
{
   m_gcIntervalCounter += 1;
   if(m_gcIntervalCounter >= 60)
   {
      m_gcIntervalCounter = 0;
      _global.MFExt.doGC();
   }
}
function startBtnInterval(currentObj, strFunc, mcClearBtn)
{
   _root.RlsFlg = OFF;
   clearInterval(_root.Timer.intervalId);
   _root.Timer.intervalId = setInterval(btnIntervalHdlr,N_TIME_DISPLOCK,_root.Timer,strFunc,mcClearBtn);
   if(mcClearBtn != null)
   {
      mcClearBtn.gotoAndStop(1);
   }
   _root.ScnLock = ON;
}
function btnIntervalHdlr(currentObj, strFunc, mcClearBtn)
{
   _root.ScnLock = OFF;
   clearInterval(_root.Timer.intervalId);
   _root.Timer.intervalId = null;
   if(_root.RlsFlg == ON)
   {
      _root[strFunc]();
   }
}
function TextScroll_callback(str, TextNum)
{
   var _loc3_;
   this.scrStart[TextNum]++;
   if(scrTxtMc[TextNum].textWidth <= scrTxtMc[TextNum]._width)
   {
      clearInterval(this.IntervalID[TextNum]);
      this.IntervalID[TextNum] = 0;
      _loc3_ = SID_ANS_END + TextNum;
      MFExt.command(_loc3_);
   }
}
function setHdlrCom()
{
   _root.Av_Mult_Mc.avMultBack_mc.onPress = avOutsidePressHdlr;
   _root.nvBack_mc.onPress = nvOutsidePressHdlr;
}
function avOutsidePressHdlr()
{
   MFExt.command(BID_NON_AV);
}
function nvOutsidePressHdlr()
{
   if(_root.nCurrentDispMode == _root.N_MODE_AV)
   {
      MFExt.command(BID_NON_AV);
   }
   else
   {
      MFExt.command(BID_NON_NV);
   }
}
function fc_com_GetScrBarInf(kind, max, pos)
{
   var _loc1_;
   var _loc2_;
   var _loc7_;
   var _loc3_ = new Object();
   _loc3_.ofs = 0;
   _loc3_.siz = 0;
   if(kind > DRW_ESBR_KND_MAX)
   {
      return undefined;
   }
   switch(kind)
   {
      case DRW_ESBR_L4:
         _loc2_ = DRW_ESBR_MOV_L4;
         _loc1_ = 4;
         break;
      case DRW_ESBR_L5:
         _loc2_ = DRW_ESBR_MOV_L5;
         _loc1_ = 5;
         break;
      case DRW_ESBR_L5_69:
         _loc2_ = DRW_ESBR_MOV_L5_69;
         _loc1_ = 5;
         break;
      case DRW_ESBR_L5_94:
         _loc2_ = DRW_ESBR_MOV_L5_94;
         _loc1_ = 5;
         break;
      case DRW_ESBR_L5_41:
         _loc2_ = DRW_ESBR_MOV_L5_41;
         _loc1_ = 5;
         break;
      case DRW_ESBR_L6_41:
         _loc2_ = DRW_ESBR_MOV_L6_41;
         _loc1_ = 6;
         break;
      case DRW_ESBR_L6:
         _loc2_ = DRW_ESBR_MOV_L6;
         _loc1_ = 6;
         break;
      case DRW_ESBR_L9:
         _loc2_ = DRW_ESBR_MOV_L9;
         _loc1_ = 9;
   }
   if(max - _loc1_ >= pos && max - _loc1_ > 0)
   {
      _loc3_.siz = _loc2_ * (_loc1_ / max);
      if(_loc3_.siz < DRW_ESBR_IND_MIN)
      {
         _loc3_.siz = DRW_ESBR_IND_MIN;
      }
      _loc3_.ofs = (_loc2_ - _loc3_.siz) * pos / (max - _loc1_);
   }
   return _loc3_;
}
function fc_com_SetBtn(btn, atr)
{
   if(btn == null)
   {
      return undefined;
   }
   if(_root.tsw_inp == btn)
   {
      if(atr > _global.N_LIMIT_NML)
      {
         btn.gotoAndStop(_global.nBtnPress + 4);
      }
      else
      {
         btn.gotoAndStop(_global.nBtnPress);
      }
      btn.btn_text.textColor = N_TXTCOLOR_BLACK;
      btn.tdn = OFF;
   }
   else
   {
      switch(atr)
      {
         case _root.DRW_BTNATR_NML:
            btn.gotoAndStop(_global.nBtnNormal);
            btn.btn_text.textColor = N_TXTCOLOR_WHITE;
            btn.btn_text1.textColor = N_TXTCOLOR_WHITE;
            btn.btn_text2.textColor = N_TXTCOLOR_WHITE;
            btn.btn_text3.textColor = N_TXTCOLOR_WHITE;
            btn.num_txt.textColor = N_TXTCOLOR_WHITE;
            btn.list_txt.textColor = N_TXTCOLOR_WHITE;
            btn.listNo_txt.textColor = N_TXTCOLOR_WHITE;
            btn.date_txt.textColor = N_TXTCOLOR_WHITE;
            btn.time_txt.textColor = N_TXTCOLOR_WHITE;
            btn.ampm_mc.textColor = N_TXTCOLOR_WHITE;
            btn.Num_Text.textColor = N_TXTCOLOR_WHITE;
            btn.Word_Text.textColor = N_TXTCOLOR_WHITE;
            btn.btn_1_text.textColor = N_TXTCOLOR_WHITE;
            btn.btn_2_text.textColor = N_TXTCOLOR_WHITE;
            btn.tdn = OFF;
            return;
         case DRW_BTNATR_SEL:
            btn.gotoAndStop(_global.nBtnSelect);
            btn.btn_text.textColor = N_TXTCOLOR_BLACK;
            btn.btn_text1.textColor = N_TXTCOLOR_BLACK;
            btn.btn_text2.textColor = N_TXTCOLOR_BLACK;
            btn.btn_text3.textColor = N_TXTCOLOR_BLACK;
            btn.num_txt.textColor = N_TXTCOLOR_BLACK;
            btn.list_txt.textColor = N_TXTCOLOR_BLACK;
            btn.listNo_txt.textColor = N_TXTCOLOR_BLACK;
            btn.date_txt.textColor = N_TXTCOLOR_BLACK;
            btn.time_txt.textColor = N_TXTCOLOR_BLACK;
            btn.ampm_mc.textColor = N_TXTCOLOR_BLACK;
            btn.Num_Text.textColor = N_TXTCOLOR_BLACK;
            btn.Word_Text.textColor = N_TXTCOLOR_BLACK;
            btn.btn_1_text.textColor = N_TXTCOLOR_BLACK;
            btn.btn_2_text.textColor = N_TXTCOLOR_BLACK;
            btn.tdn = OFF;
            return;
         case DRW_BTNATR_TDN:
            btn.gotoAndStop(_global.nBtnTdown);
            btn.btn_text.textColor = N_TXTCOLOR_GRAY;
            btn.btn_text1.textColor = N_TXTCOLOR_GRAY;
            btn.btn_text2.textColor = N_TXTCOLOR_GRAY;
            btn.num_txt.textColor = N_TXTCOLOR_GRAY;
            btn.list_txt.textColor = N_TXTCOLOR_GRAY;
            btn.listNo_txt.textColor = N_TXTCOLOR_GRAY;
            btn.date_txt.textColor = N_TXTCOLOR_GRAY;
            btn.time_txt.textColor = N_TXTCOLOR_GRAY;
            btn.ampm_mc.textColor = N_TXTCOLOR_GRAY;
            btn.Num_Text.textColor = N_TXTCOLOR_GRAY;
            btn.Word_Text.textColor = N_TXTCOLOR_GRAY;
            btn.btn_1_text.textColor = N_TXTCOLOR_GRAY;
            btn.btn_2_text.textColor = N_TXTCOLOR_GRAY;
            btn.tdn = ON;
            return;
         case DRW_BTNATR_NONE:
            btn.gotoAndStop(_global.nBtnClear);
            btn.btn_text.textColor = N_TXTCOLOR_GRAY;
            btn.btn_text1.textColor = N_TXTCOLOR_GRAY;
            btn.btn_text2.textColor = N_TXTCOLOR_GRAY;
            btn.btn_text3.textColor = N_TXTCOLOR_GRAY;
            btn.num_txt.textColor = N_TXTCOLOR_GRAY;
            btn.list_txt.textColor = N_TXTCOLOR_GRAY;
            btn.listNo_txt.textColor = N_TXTCOLOR_GRAY;
            btn.date_txt.textColor = N_TXTCOLOR_GRAY;
            btn.time_txt.textColor = N_TXTCOLOR_GRAY;
            btn.ampm_mc.textColor = N_TXTCOLOR_GRAY;
            btn.Num_Text.textColor = N_TXTCOLOR_GRAY;
            btn.Word_Text.textColor = N_TXTCOLOR_GRAY;
            btn.btn_1_text.textColor = N_TXTCOLOR_GRAY;
            btn.btn_2_text.textColor = N_TXTCOLOR_GRAY;
            btn.tdn = ON;
            return;
         case DRW_BTNATR_NML1:
            btn.gotoAndStop(_global.nBtnNormal + 4);
            btn.btn_text.textColor = N_TXTCOLOR_WHITE;
            btn.tdn = OFF;
            return;
         case DRW_BTNATR_SEL1:
            btn.gotoAndStop(_global.nBtnSelect + 4);
            btn.btn_text.textColor = N_TXTCOLOR_BLACK;
            btn.tdn = OFF;
            return;
         case DRW_BTNATR_TDN1:
            btn.gotoAndStop(_global.nBtnTdown + 4);
            btn.btn_text.textColor = N_TXTCOLOR_GRAY;
            btn.tdn = ON;
            return;
         case DRW_BTNATR_NONE2:
         default:
            btn.gotoAndStop(_global.nBtnClear + 4);
            btn.btn_text.textColor = N_TXTCOLOR_GRAY;
            btn.tdn = ON;
            return;
      }
   }
}
function fc_com_GetTimeBarInf(fultime, playtime, width)
{
   var _loc3_;
   var _loc1_ = new Object();
   _loc1_.siz = 0;
   _loc1_.siz = width * playtime / fultime;
   return _loc1_;
}
function getDirectpos(nXsel, nYsel, nXNum, nYNum, nMcH, nMcW, aOutArr)
{
   var _loc1_ = true;
   var _loc8_;
   var _loc9_;
   var _loc3_;
   var _loc2_;
   if(0 > nXsel || 0 > nYsel)
   {
      _loc1_ = false;
   }
   if(nXsel > nMcW || nYsel > nMcH)
   {
      _loc1_ = false;
   }
   if(nXNum > nMcW || nYNum > nMcH)
   {
      _loc1_ = false;
   }
   if(nMcH == 0 || nMcW == 0)
   {
      _loc1_ = false;
   }
   if(_loc1_ == true)
   {
      _loc8_ = nMcH / nYNum;
      _loc9_ = nMcW / nXNum;
      if(nXsel != 0)
      {
         _loc3_ = nXsel / _loc9_;
      }
      else
      {
         _loc3_ = 0;
      }
      if(nYsel != 0)
      {
         _loc2_ = nYsel / _loc8_;
      }
      else
      {
         _loc2_ = 0;
      }
      if(nXsel % _loc9_ == 0)
      {
         if(_loc3_ != 0)
         {
            _loc3_ -= 1;
         }
      }
      if(nYsel % _loc8_ == 0)
      {
         if(_loc2_ != 0)
         {
            _loc2_ -= 1;
         }
      }
      aOutArr[0] = Math.floor(_loc3_);
      aOutArr[1] = Math.floor(_loc2_);
      return _loc1_;
   }
   return _loc1_;
}
function setFormZero(str, keta)
{
   while(keta > str.length)
   {
      str = "0" + str;
   }
   return str;
}
function fc_com_SetScrStr(scrMod, scrTxt, scrMc)
{
   var _loc3_ = 0;
   var _loc4_;
   _loc3_ = 0;
   while(_loc3_ < 6)
   {
      if(_root.clk[_loc3_] == ON)
      {
         scrMc[_loc3_].text = scrTxt[_loc3_].substr(this.scrStart[_loc3_]);
      }
      if(scrMod[_loc3_] != ScrModSav[_loc3_] && scrMc[_loc3_] != undefined)
      {
         if(scrMod[_loc3_] == N_STR_SCRANS_START)
         {
            if(_root.clk[_loc3_] == OFF)
            {
               _root.clk[_loc3_] = ON;
               this.scrStart[_loc3_] = 0;
               this.IntervalID[_loc3_] = setInterval(this,"TextScroll_callback",_root.IntervalTime,scrTxt[_loc3_],_loc3_);
               _loc4_ = SID_ANS_START + _loc3_;
               MFExt.command(_loc4_);
            }
         }
         else if(scrMod[_loc3_] == N_STR_SCRANS_STOP)
         {
            _root.clk[_loc3_] = OFF;
            scrMc[_loc3_].text = scrTxt[_loc3_];
            this.scrStart[_loc3_] = 0;
            clearInterval(this.IntervalID[_loc3_]);
            _loc4_ = SID_ANS_STOP + _loc3_;
            MFExt.command(_loc4_);
         }
         ScrModSav[_loc3_] = scrMod[_loc3_];
      }
      _loc3_ = _loc3_ + 1;
   }
}
function fc_com_getTxtLen()
{
   var _loc2_ = 0;
   _loc2_ = 0;
   while(_loc2_ < 6)
   {
      _root.txtlen = fc_com_SetCmdStr(scrTxtMc[0]._width - 2);
      _root.strlen = fc_com_SetCmdStr(scrTxtMc[_loc2_].textWidth);
      MFExt.command("6" + _loc2_ + _root.strlen);
      MFExt.command("7" + _root.txtlen);
      _loc2_ = _loc2_ + 1;
   }
}
function fc_com_SetScrBtn(btn, atr)
{
   if(btn == null)
   {
      return undefined;
   }
   if(_root.tsw_inp == btn)
   {
      if(atr == DRW_STRATR_RNML)
      {
         btn.gotoAndStop(_global.nScrBtnPress);
      }
      else
      {
         btn.gotoAndStop(_global.nScrBtnPress + 4);
      }
      btn.tdn = OFF;
   }
   else
   {
      switch(atr)
      {
         case DRW_STRATR_RNML:
            btn.gotoAndStop(_global.nScrBtnNormal);
            btn.tdn = OFF;
            return;
         case DRW_STRATR_RTDN:
            btn.gotoAndStop(_global.nScrBtnTdown);
            btn.tdn = ON;
            return;
         case DRW_STRATR_LNML:
            btn.gotoAndStop(_global.nScrBtnNormal + 4);
            btn.tdn = OFF;
            return;
         case DRW_STRATR_LTDN:
            btn.gotoAndStop(_global.nScrBtnTdown + 4);
            btn.tdn = ON;
            return;
         case DRW_STRATR_NONE:
         default:
            btn.gotoAndStop(_global.nScrBtnClear);
            btn.tdn = ON;
            return;
      }
   }
}
function fc_com_SetCmdStr(len)
{
   var _loc1_;
   _loc1_ = "" + len;
   if(_loc1_.length == 4)
   {
      _loc1_;
   }
   else if(_loc1_.length == 3)
   {
      _loc1_ = "0" + _loc1_;
   }
   else if(_loc1_.length == 2)
   {
      _loc1_ = "00" + _loc1_;
   }
   else if(_loc1_.length == 1)
   {
      _loc1_ = "000" + _loc1_;
   }
   else
   {
      _loc1_ = "0000";
   }
   return _loc1_;
}
function fc_com_SetPctEff(pct_mc1, pct_mc2, pattern, image)
{
   switch(pattern)
   {
      case PATTERN_STANDARD:
         pct_mc2.loadMovie(image);
         fc_com_SetPctStd(pct_mc1,pct_mc2);
         return;
      case PATTERN_EFFECT1:
         pct_mc2.loadMovie(image);
         fc_com_SetPctEff1(pct_mc1,pct_mc2);
         return;
      case PATTERN_EFFECT2:
         pct_mc2.loadMovie(image);
         fc_com_SetPctEff2(pct_mc1,pct_mc2);
         return;
      case PATTERN_EFFECT3:
         fc_com_SetPctEff3(pct_mc1,pct_mc2,image);
         return;
      case PATTERN_EFFECT4:
         pct_mc2.loadMovie(image);
         fc_com_SetPctEff4(pct_mc1,pct_mc2);
         return;
      default:
         return;
   }
}
function fc_com_SetPctStd(pct_mc1, pct_mc2)
{
   var _loc1_ = new mx.transitions.Tween(pct_mc1,"_alpha",mx.transitions.easing.Strong.easeIn,100,0,1,true);
   _loc1_.onMotionFinished = function()
   {
      pct_mc2._x = 0;
      pct_mc2._y = 0;
      var _loc1_ = new mx.transitions.Tween(pct_mc2,"_alpha",mx.transitions.easing.Strong.easeIn,0,100,1,true);
   };
}
function fc_com_SetPctEff1(pct_mc1, pct_mc2)
{
   pct_mc2._x = 0;
   pct_mc2._y = 0;
   pct_mc2._width = 0;
   pct_mc2._height = 272;
   var _loc4_ = new mx.transitions.Tween(pct_mc1,"_width",_root.F_MULTANUME_EASETYPE,480,0,1,true);
   var _loc6_ = new mx.transitions.Tween(pct_mc1,"_x",_root.F_MULTANUME_EASETYPE,0,480,1,true);
   var _loc5_ = new mx.transitions.Tween(pct_mc2,"_width",_root.F_MULTANUME_EASETYPE,0,480,1,true);
}
function fc_com_SetPctEff2(pct_mc1, pct_mc2)
{
   var _loc4_;
   var _loc3_;
   switch(slideFlag)
   {
      case 0:
         pct_mc2._x = -480;
         _loc4_ = new mx.transitions.Tween(pct_mc1,"_height",_root.F_MULTANUME_EASETYPE,272,0,1,true);
         _loc3_ = new mx.transitions.Tween(pct_mc1,"_y",_root.F_MULTANUME_EASETYPE,0,136,1,true);
         _loc3_.onMotionFinished = function()
         {
            pct_mc2._x = 0;
            pct_mc2._y = 136;
            pct_mc2._width = 480;
            pct_mc2._height = 0;
            var _loc2_ = new mx.transitions.Tween(pct_mc2,"_height",_root.F_MULTANUME_EASETYPE,0,272,1,true);
            var _loc3_ = new mx.transitions.Tween(pct_mc2,"_y",_root.F_MULTANUME_EASETYPE,136,0,1,true);
            slideFlag = 1;
         };
         return;
      case 1:
         pct_mc2._x = -480;
         _loc4_ = new mx.transitions.Tween(pct_mc1,"_width",_root.F_MULTANUME_EASETYPE,480,0,1,true);
         _loc3_ = new mx.transitions.Tween(pct_mc1,"_x",_root.F_MULTANUME_EASETYPE,0,240,1,true);
         _loc3_.onMotionFinished = function()
         {
            pct_mc2._x = 240;
            pct_mc2._y = 0;
            pct_mc2._width = 0;
            pct_mc2._height = 272;
            var _loc2_ = new mx.transitions.Tween(pct_mc2,"_width",_root.F_MULTANUME_EASETYPE,0,480,1,true);
            var _loc3_ = new mx.transitions.Tween(pct_mc2,"_x",_root.F_MULTANUME_EASETYPE,240,0,1,true);
            slideFlag = 0;
         };
         return;
      default:
         return;
   }
}
function fc_com_SetPctEff3(pct_mc1, pct_mc2, image)
{
   if(Effect3Flag >= 9)
   {
      Effect3Flag = 1;
   }
   var _loc1_ = new Object();
   _loc1_.onLoadInit = function(target_mc)
   {
      mx.transitions.TransitionManager.start(pct_mc2,{type:mx.transitions.Iris,direction:mx.transitions.Transition.IN,duration:0.8,easing:mx.transitions.easing.None.easeNone,startPoint:1,shape:mx.transitions.Iris.CIRCLE});
      pct_mc2._x = 0;
      pct_mc2._y = 0;
      pct_mc2._width = 480;
      pct_mc2._height = 272;
   };
   var _loc2_ = new MovieClipLoader();
   _loc2_.addListener(_loc1_);
   _loc2_.loadClip(image,pct_mc2);
   Effect3Flag += 2;
}
function fc_com_SetPctEff4(pct_mc1, pct_mc2)
{
   pct_mc2._rotation = 270;
   pct_mc2._x = 0;
   pct_mc2._y = 0;
   var _loc2_ = new mx.transitions.Tween(pct_mc1,"_rotation",_root.F_MULTANUME_EASETYPE,0,30,0.5,true);
   _loc2_.onMotionFinished = function()
   {
      var _loc2_ = new mx.transitions.Tween(pct_mc1,"_rotation",_root.F_MULTANUME_EASETYPE,30,90,1,true);
      _loc2_ = new mx.transitions.Tween(pct_mc2,"_rotation",_root.F_MULTANUME_EASETYPE,270,360,1.5,true);
   };
}
function ColorCh_Cmd(ColorCh_mc, ColorSetArr)
{
   var _loc4_ = 0;
   var _loc2_;
   while(_loc4_ < ColorCh_mc.length)
   {
      ColorCh_mc[_loc4_].transform.colorTransform = new flash.geom.ColorTransform();
      _loc2_ = new flash.geom.ColorTransform();
      _loc2_.redMultiplier = ColorSetArr[4] * 0.9;
      _loc2_.greenMultiplier = ColorSetArr[6] * 0.9;
      _loc2_.blueMultiplier = ColorSetArr[8] * 0.9;
      _loc2_.alphaMultiplier = 1;
      _loc2_.redOffset = ColorSetArr[5] - 1;
      _loc2_.greenOffset = ColorSetArr[7] - 1;
      _loc2_.blueOffset = ColorSetArr[9] - 1;
      _loc2_.alphaOffset = ColorSetArr[3];
      ColorCh_mc[_loc4_].transform.colorTransform = _loc2_;
      _loc4_ = _loc4_ + 1;
   }
   _global.MFExt.doGC();
}
function fc_CautionBg_SkinChgHdlr(SkinChgMc)
{
   if(nCurrentSkin == N_SKIN_BLUE)
   {
      ColorCh_Cmd(SkinChgMc,ColorSet_Blue8);
   }
   else if(nCurrentSkin == N_SKIN_GREEN)
   {
      ColorCh_Cmd(SkinChgMc,ColorSet_Green8);
   }
   else if(nCurrentSkin == N_SKIN_AMBER)
   {
      ColorCh_Cmd(SkinChgMc,ColorSet_Amber8);
   }
   else
   {
      ColorCh_Cmd(SkinChgMc,ColorSet_Black);
   }
   _global.MFExt.doGC();
}
function fc_CautionBtn_SkinChgHdlr(SkinChgMc)
{
   if(nCurrentSkin == N_SKIN_BLUE)
   {
      ColorCh_Cmd(SkinChgMc,ColorSet_Blue1);
   }
   else if(nCurrentSkin == N_SKIN_GREEN)
   {
      ColorCh_Cmd(SkinChgMc,ColorSet_Green1);
   }
   else if(nCurrentSkin == N_SKIN_AMBER)
   {
      ColorCh_Cmd(SkinChgMc,ColorSet_Amber1);
   }
   else
   {
      ColorCh_Cmd(SkinChgMc,ColorSet_Black);
   }
   _global.MFExt.doGC();
}
function fc_com_SkinClrBtnUpd(lastBtnSts, btn, atr)
{
   if(lastBtnSts != atr)
   {
      lastBtnSts = atr;
      if(lastBtnSts == DRW_BTNATR_NONE)
      {
         btn.gotoAndStop(_global.N_SKINBTN_NONE);
      }
      else
      {
         btn.gotoAndStop(_global.N_SKINBTN_FULL);
         ColorCh_mc1 = [btn];
         fc_CautionBtn_SkinChgHdlr(ColorCh_mc1);
      }
   }
   return lastBtnSts;
}
function fc_com_SkinClrScrBtnUpd(lastBtnSts, btn, atr)
{
   if(lastBtnSts != atr)
   {
      lastBtnSts = atr;
      if(lastBtnSts == DRW_STRATR_NONE)
      {
         btn.gotoAndStop(_global.N_SKINBTN_NONE);
      }
      else
      {
         btn.gotoAndStop(_global.N_SKINBTN_FULL);
         ColorCh_mc1 = [btn];
         fc_CautionBtn_SkinChgHdlr(ColorCh_mc1);
      }
   }
   return lastBtnSts;
}
function fc_comFirst_SkinClrBtnUpd(btn, atr)
{
   if(atr == DRW_BTNATR_NONE)
   {
      btn.gotoAndStop(_global.N_SKINBTN_NONE);
   }
   else
   {
      btn.gotoAndStop(_global.N_SKINBTN_FULL);
   }
}
function fc_comFirst_SkinClrScrBtnUpd(btn, atr)
{
   if(atr == DRW_STRATR_NONE)
   {
      btn.gotoAndStop(_global.N_SKINBTN_NONE);
   }
   else
   {
      btn.gotoAndStop(_global.N_SKINBTN_FULL);
   }
}
function fc_com_setHdlrAmSet()
{
   _root.Am_Setting_Mc.btn_close_mc.onPress = fc_btn_AmSetClosePressHdlr;
   _root.Am_Setting_Mc.btn_close_mc.onRelease = fc_btn_AmSetCloseReleaseHdlr;
   _root.Am_Setting_Mc.btn_close_mc.onReleaseOutside = fc_btn_AmSetCloseReleaseHdlr;
   _root.Am_Setting_Mc.btn_auto1_mc.onPress = fc_btn_AmSetAuto1PressHdlr;
   _root.Am_Setting_Mc.btn_auto1_mc.onRelease = fc_btn_AmSetAuto1ReleaseHdlr;
   _root.Am_Setting_Mc.btn_auto1_mc.onReleaseOutside = fc_btn_AmSetAuto1ReleaseHdlr;
   _root.Am_Setting_Mc.btn_auto2_mc.onPress = fc_btn_AmSetAuto2PressHdlr;
   _root.Am_Setting_Mc.btn_auto2_mc.onRelease = fc_btn_AmSetAuto2ReleaseHdlr;
   _root.Am_Setting_Mc.btn_auto2_mc.onReleaseOutside = fc_btn_AmSetAuto2ReleaseHdlr;
   _root.Am_Setting_Mc.btn_off_mc.onPress = fc_btn_AmSetOffPressHdlr;
   _root.Am_Setting_Mc.btn_off_mc.onRelease = fc_btn_AmSetOffReleaseHdlr;
   _root.Am_Setting_Mc.btn_off_mc.onReleaseOutside = fc_btn_AmSetOffReleaseHdlr;
   _root.Am_Setting_Mc.btn_autoP_mc.onPress = fc_btn_AmSetAutoPPressHdlr;
   _root.Am_Setting_Mc.btn_autoP_mc.onRelease = fc_btn_AmSetAutoPReleaseHdlr;
   _root.Am_Setting_Mc.btn_autoP_mc.onReleaseOutside = fc_btn_AmSetAutoPReleaseHdlr;
}
function fc_com_delHdlrAmSet()
{
   delete Am_Setting_Mc.btn_close_mc.onPress;
   delete Am_Setting_Mc.btn_close_mc.onRelease;
   delete Am_Setting_Mc.btn_close_mc.onReleaseOutside;
   delete _root.Am_Setting_Mc.btn_auto1_mc.onPress;
   delete _root.Am_Setting_Mc.btn_auto1_mc.onRelease;
   delete _root.Am_Setting_Mc.btn_auto1_mc.onReleaseOutside;
   delete _root.Am_Setting_Mc.btn_auto2_mc.onPress;
   delete _root.Am_Setting_Mc.btn_auto2_mc.onRelease;
   delete _root.Am_Setting_Mc.btn_auto2_mc.onReleaseOutside;
   delete _root.Am_Setting_Mc.btn_off_mc.onPress;
   delete _root.Am_Setting_Mc.btn_off_mc.onRelease;
   delete _root.Am_Setting_Mc.btn_off_mc.onReleaseOutside;
   delete _root.Am_Setting_Mc.btn_autoP_mc.onPress;
   delete _root.Am_Setting_Mc.btn_autoP_mc.onRelease;
   delete _root.Am_Setting_Mc.btn_autoP_mc.onReleaseOutside;
}
function fc_com_setHdlrFmSet1()
{
   _root.Fm_Setting_Mc.btn_close_mc.onPress = fc_btn_FmSetClosePressHdlr;
   _root.Fm_Setting_Mc.btn_close_mc.onRelease = fc_btn_FmSetCloseReleaseHdlr;
   _root.Fm_Setting_Mc.btn_close_mc.onReleaseOutside = fc_btn_FmSetCloseReleaseHdlr;
   _root.Fm_Setting_Mc.btn_auto1_mc.onPress = fc_btn_FmSetAuto1PressHdlr;
   _root.Fm_Setting_Mc.btn_auto1_mc.onRelease = fc_btn_FmSetAuto1ReleaseHdlr;
   _root.Fm_Setting_Mc.btn_auto1_mc.onReleaseOutside = fc_btn_FmSetAuto1ReleaseHdlr;
   _root.Fm_Setting_Mc.btn_auto2_mc.onPress = fc_btn_FmSetAuto2PressHdlr;
   _root.Fm_Setting_Mc.btn_auto2_mc.onRelease = fc_btn_FmSetAuto2ReleaseHdlr;
   _root.Fm_Setting_Mc.btn_auto2_mc.onReleaseOutside = fc_btn_FmSetAuto2ReleaseHdlr;
   _root.Fm_Setting_Mc.btn_off_mc.onPress = fc_btn_FmSetOffPressHdlr;
   _root.Fm_Setting_Mc.btn_off_mc.onRelease = fc_btn_FmSetOffReleaseHdlr;
   _root.Fm_Setting_Mc.btn_off_mc.onReleaseOutside = fc_btn_FmSetOffReleaseHdlr;
   _root.Fm_Setting_Mc.btn_autoP_mc.onPress = fc_btn_FmSetAutoPPressHdlr;
   _root.Fm_Setting_Mc.btn_autoP_mc.onRelease = fc_btn_FmSetAutoPReleaseHdlr;
   _root.Fm_Setting_Mc.btn_autoP_mc.onReleaseOutside = fc_btn_FmSetAutoPReleaseHdlr;
   _root.Fm_Setting_Mc.btn_radioId_mc.onPress = fc_btn_FmSetRadioIdPressHdlr;
   _root.Fm_Setting_Mc.btn_radioId_mc.onRelease = fc_btn_FmSetRadioIdReleaseHdlr;
   _root.Fm_Setting_Mc.btn_radioId_mc.onReleaseOutside = fc_btn_FmSetRadioIdReleaseHdlr;
}
function fc_com_delHdlrFmSet1()
{
   delete Fm_Setting_Mc.btn_close_mc.onPress;
   delete Fm_Setting_Mc.btn_close_mc.onRelease;
   delete Fm_Setting_Mc.btn_close_mc.onReleaseOutside;
   delete _root.Fm_Setting_Mc.btn_auto1_mc.onPress;
   delete _root.Fm_Setting_Mc.btn_auto1_mc.onRelease;
   delete _root.Fm_Setting_Mc.btn_auto1_mc.onReleaseOutside;
   delete _root.Fm_Setting_Mc.btn_auto2_mc.onPress;
   delete _root.Fm_Setting_Mc.btn_auto2_mc.onRelease;
   delete _root.Fm_Setting_Mc.btn_auto2_mc.onReleaseOutside;
   delete _root.Fm_Setting_Mc.btn_off_mc.onPress;
   delete _root.Fm_Setting_Mc.btn_off_mc.onRelease;
   delete _root.Fm_Setting_Mc.btn_off_mc.onReleaseOutside;
   delete _root.Fm_Setting_Mc.btn_autoP_mc.onPress;
   delete _root.Fm_Setting_Mc.btn_autoP_mc.onRelease;
   delete _root.Fm_Setting_Mc.btn_autoP_mc.onReleaseOutside;
   delete _root.Fm_Setting_Mc.btn_radioId_mc.onPress;
   delete _root.Fm_Setting_Mc.btn_radioId_mc.onRelease;
   delete _root.Fm_Setting_Mc.btn_radioId_mc.onReleaseOutside;
}
function fc_com_setHdlrFmSet2()
{
   _root.Fm_Setting_Mc.btn_back_mc.onPress = fc_btn_FmSetBackPressHdlr;
   _root.Fm_Setting_Mc.btn_back_mc.onRelease = fc_btn_FmSetBackReleaseHdlr;
   _root.Fm_Setting_Mc.btn_back_mc.onReleaseOutside = fc_btn_FmSetBackReleaseHdlr;
}
function fc_com_delHdlrFmSet2()
{
   delete _root.Fm_Setting_Mc.btn_back_mc.onPress;
   delete _root.Fm_Setting_Mc.btn_back_mc.onRelease;
   delete _root.Fm_Setting_Mc.btn_back_mc.onReleaseOutside;
}
function fc_com_setHdlrCdSet()
{
   _root.Cd_Setting_Mc.btn_close_mc.onPress = fc_btn_CdSetClosePressHdlr;
   _root.Cd_Setting_Mc.btn_close_mc.onRelease = fc_btn_CdSetCloseReleaseHdlr;
   _root.Cd_Setting_Mc.btn_close_mc.onReleaseOutside = fc_btn_CdSetCloseReleaseHdlr;
   _root.Cd_Setting_Mc.btn_RptOn_mc.onPress = fc_btn_CdSetRptOnPressHdlr;
   _root.Cd_Setting_Mc.btn_RptOn_mc.onRelease = fc_btn_CdSetRptOnReleaseHdlr;
   _root.Cd_Setting_Mc.btn_RptOn_mc.onReleaseOutside = fc_btn_CdSetRptOnReleaseHdlr;
   _root.Cd_Setting_Mc.btn_RptOff_mc.onPress = fc_btn_CdSetRptOffPressHdlr;
   _root.Cd_Setting_Mc.btn_RptOff_mc.onRelease = fc_btn_CdSetRptOffReleaseHdlr;
   _root.Cd_Setting_Mc.btn_RptOff_mc.onReleaseOutside = fc_btn_CdSetRptOffReleaseHdlr;
   _root.Cd_Setting_Mc.btn_RadOn_mc.onPress = fc_btn_CdSetRadOnPressHdlr;
   _root.Cd_Setting_Mc.btn_RadOn_mc.onRelease = fc_btn_CdSetRadOnReleaseHdlr;
   _root.Cd_Setting_Mc.btn_RadOn_mc.onReleaseOutside = fc_btn_CdSetRadOnReleaseHdlr;
   _root.Cd_Setting_Mc.btn_RadOff_mc.onPress = fc_btn_CdSetRadOffPressHdlr;
   _root.Cd_Setting_Mc.btn_RadOff_mc.onRelease = fc_btn_CdSetRadOffReleaseHdlr;
   _root.Cd_Setting_Mc.btn_RadOff_mc.onReleaseOutside = fc_btn_CdSetRadOffReleaseHdlr;
}
function fc_com_delHdlrCdSet()
{
   delete _root.Cd_Setting_Mc.btn_close_mc.onPress;
   delete _root.Cd_Setting_Mc.btn_close_mc.onRelease;
   delete _root.Cd_Setting_Mc.btn_close_mc.onReleaseOutside;
   delete _root.Cd_Setting_Mc.btn_RptOn_mc.onPress;
   delete _root.Cd_Setting_Mc.btn_RptOn_mc.onRelease;
   delete _root.Cd_Setting_Mc.btn_RptOn_mc.onReleaseOutside;
   delete _root.Cd_Setting_Mc.btn_RptOff_mc.onPress;
   delete _root.Cd_Setting_Mc.btn_RptOff_mc.onRelease;
   delete _root.Cd_Setting_Mc.btn_RptOff_mc.onReleaseOutside;
   delete _root.Cd_Setting_Mc.btn_RadOn_mc.onPress;
   delete _root.Cd_Setting_Mc.btn_RadOn_mc.onRelease;
   delete _root.Cd_Setting_Mc.btn_RadOn_mc.onReleaseOutside;
   delete _root.Cd_Setting_Mc.btn_RadOff_mc.onPress;
   delete _root.Cd_Setting_Mc.btn_RadOff_mc.onRelease;
   delete _root.Cd_Setting_Mc.btn_RadOff_mc.onReleaseOutside;
}
function fc_com_setHdlrMp3Set()
{
   _root.Mp3_Setting_Mc.btn_close_mc.onPress = fc_btn_Mp3SetClosePressHdlr;
   _root.Mp3_Setting_Mc.btn_close_mc.onRelease = fc_btn_Mp3SetCloseReleaseHdlr;
   _root.Mp3_Setting_Mc.btn_close_mc.onReleaseOutside = fc_btn_Mp3SetCloseReleaseHdlr;
   _root.Mp3_Setting_Mc.btn_rpt_folder.onPress = fc_btn_Mp3SetRptFldPressHdlr;
   _root.Mp3_Setting_Mc.btn_rpt_folder.onRelease = fc_btn_Mp3SetRptFldReleaseHdlr;
   _root.Mp3_Setting_Mc.btn_rpt_folder.onReleaseOutside = fc_btn_Mp3SetRptFldReleaseHdlr;
   _root.Mp3_Setting_Mc.btn_rpt_song.onPress = fc_btn_Mp3SetRptSngPressHdlr;
   _root.Mp3_Setting_Mc.btn_rpt_song.onRelease = fc_btn_Mp3SetRptSngReleaseHdlr;
   _root.Mp3_Setting_Mc.btn_rpt_song.onReleaseOutside = fc_btn_Mp3SetRptSngReleaseHdlr;
   _root.Mp3_Setting_Mc.btn_rpt_off.onPress = fc_btn_Mp3SetRptOffPressHdlr;
   _root.Mp3_Setting_Mc.btn_rpt_off.onRelease = fc_btn_Mp3SetRptOffReleaseHdlr;
   _root.Mp3_Setting_Mc.btn_rpt_off.onReleaseOutside = fc_btn_Mp3SetRptOffReleaseHdlr;
   _root.Mp3_Setting_Mc.btn_rand_media.onPress = fc_btn_Mp3SetRandMedPressHdlr;
   _root.Mp3_Setting_Mc.btn_rand_media.onRelease = fc_btn_Mp3SetRandMedReleaseHdlr;
   _root.Mp3_Setting_Mc.btn_rand_media.onReleaseOutside = fc_btn_Mp3SetRandMedReleaseHdlr;
   _root.Mp3_Setting_Mc.btn_rand_folder.onPress = fc_btn_Mp3SetRandFldPressHdlr;
   _root.Mp3_Setting_Mc.btn_rand_folder.onRelease = fc_btn_Mp3SetRandFldReleaseHdlr;
   _root.Mp3_Setting_Mc.btn_rand_folder.onReleaseOutside = fc_btn_Mp3SetRandFldReleaseHdlr;
   _root.Mp3_Setting_Mc.btn_rand_off.onPress = fc_btn_Mp3SetRandOffPressHdlr;
   _root.Mp3_Setting_Mc.btn_rand_off.onRelease = fc_btn_Mp3SetRandOffReleaseHdlr;
   _root.Mp3_Setting_Mc.btn_rand_off.onReleaseOutside = fc_btn_Mp3SetRandOffReleaseHdlr;
}
function fc_com_delHdlrMp3Set()
{
   delete _root.Mp3_Setting_Mc.btn_close_mc.onPress;
   delete _root.Mp3_Setting_Mc.btn_close_mc.onRelease;
   delete _root.Mp3_Setting_Mc.btn_close_mc.onReleaseOutside;
   delete _root.Mp3_Setting_Mc.btn_rpt_folder.onPress;
   delete _root.Mp3_Setting_Mc.btn_rpt_folder.onRelease;
   delete _root.Mp3_Setting_Mc.btn_rpt_folder.onReleaseOutside;
   delete _root.Mp3_Setting_Mc.btn_rpt_song.onPress;
   delete _root.Mp3_Setting_Mc.btn_rpt_song.onRelease;
   delete _root.Mp3_Setting_Mc.btn_rpt_song.onReleaseOutside;
   delete _root.Mp3_Setting_Mc.btn_rpt_off.onPress;
   delete _root.Mp3_Setting_Mc.btn_rpt_off.onRelease;
   delete _root.Mp3_Setting_Mc.btn_rpt_off.onReleaseOutside;
   delete _root.Mp3_Setting_Mc.btn_rand_media.onPress;
   delete _root.Mp3_Setting_Mc.btn_rand_media.onRelease;
   delete _root.Mp3_Setting_Mc.btn_rand_media.onReleaseOutside;
   delete _root.Mp3_Setting_Mc.btn_rand_folder.onPress;
   delete _root.Mp3_Setting_Mc.btn_rand_folder.onRelease;
   delete _root.Mp3_Setting_Mc.btn_rand_folder.onReleaseOutside;
   delete _root.Mp3_Setting_Mc.btn_rand_off.onPress;
   delete _root.Mp3_Setting_Mc.btn_rand_off.onRelease;
   delete _root.Mp3_Setting_Mc.btn_rand_off.onReleaseOutside;
}
function setHdlrAvSource()
{
}
function DelMultHdlr(MultMode)
{
}
function fc_com_DbgInit()
{
}
function fc_com_DbgSetComHdlr()
{
   _root.dbg_mc.nxt_mc.onPress = fc_btn_DbgNxtPressHdlr;
   _root.dbg_mc.nxt_mc.onRelease = fc_btn_DbgNxtReleaseHdlr;
   _root.dbg_mc.nxt_mc.onReleaseOutside = fc_btn_DbgNxtReleaseHdlr;
   _root.dbg_mc.bak_mc.onPress = fc_btn_DbgBakPressHdlr;
   _root.dbg_mc.bak_mc.onRelease = fc_btn_DbgBakReleaseHdlr;
   _root.dbg_mc.bak_mc.onReleaseOutside = fc_btn_DbgBakReleaseHdlr;
   _root.dbg_mc.non_mc.onPress = fc_btn_DbgNonPressHdlr;
}
function fc_com_DbgDelHdlr()
{
   _root.tsw_inp = null;
   delete _root.dbg_mc.nxt_mc.onPress;
   delete _root.dbg_mc.nxt_mc.onRelease;
   delete _root.dbg_mc.nxt_mc.onReleaseOutside;
   delete _root.dbg_mc.bak_mc.onPress;
   delete _root.dbg_mc.bak_mc.onRelease;
   delete _root.dbg_mc.bak_mc.onReleaseOutside;
   delete _root.dbg_mc.non_mc.onPress;
}
function fc_com_DbgSetPag1Hdlr()
{
   _root.dbg_mc.sw1_mc.onPress = fc_btn_DbgSw1PressHdlr;
   _root.dbg_mc.sw1_mc.onRelease = fc_btn_DbgSw1ReleaseHdlr;
   _root.dbg_mc.sw1_mc.onReleaseOutside = fc_btn_DbgSw1ReleaseHdlr;
   _root.dbg_mc.sw2_mc.onPress = fc_btn_DbgSw2PressHdlr;
   _root.dbg_mc.sw2_mc.onRelease = fc_btn_DbgSw2ReleaseHdlr;
   _root.dbg_mc.sw2_mc.onReleaseOutside = fc_btn_DbgSw2ReleaseHdlr;
   _root.dbg_mc.sw3_mc.onPress = fc_btn_DbgSw3PressHdlr;
   _root.dbg_mc.sw3_mc.onRelease = fc_btn_DbgSw3ReleaseHdlr;
   _root.dbg_mc.sw3_mc.onReleaseOutside = fc_btn_DbgSw3ReleaseHdlr;
   _root.dbg_mc.sw4_mc.onPress = fc_btn_DbgSw4PressHdlr;
   _root.dbg_mc.sw4_mc.onRelease = fc_btn_DbgSw4ReleaseHdlr;
   _root.dbg_mc.sw4_mc.onReleaseOutside = fc_btn_DbgSw4ReleaseHdlr;
   _root.dbg_mc.sw5_mc.onPress = fc_btn_DbgSw5PressHdlr;
   _root.dbg_mc.sw5_mc.onRelease = fc_btn_DbgSw5ReleaseHdlr;
   _root.dbg_mc.sw5_mc.onReleaseOutside = fc_btn_DbgSw5ReleaseHdlr;
   _root.dbg_mc.sw6_mc.onPress = fc_btn_DbgSw6PressHdlr;
   _root.dbg_mc.sw6_mc.onRelease = fc_btn_DbgSw6ReleaseHdlr;
   _root.dbg_mc.sw6_mc.onReleaseOutside = fc_btn_DbgSw6ReleaseHdlr;
   _root.dbg_mc.sw7_mc.onPress = fc_btn_DbgSw7PressHdlr;
   _root.dbg_mc.sw7_mc.onRelease = fc_btn_DbgSw7ReleaseHdlr;
   _root.dbg_mc.sw7_mc.onReleaseOutside = fc_btn_DbgSw7ReleaseHdlr;
   _root.dbg_mc.sw8_mc.onPress = fc_btn_DbgSw8PressHdlr;
   _root.dbg_mc.sw8_mc.onRelease = fc_btn_DbgSw8ReleaseHdlr;
   _root.dbg_mc.sw8_mc.onReleaseOutside = fc_btn_DbgSw8ReleaseHdlr;
}
function fc_com_DbgDelPag1Hdlr()
{
   _root.tsw_inp = null;
   delete _root.dbg_mc.sw1_mc.onPress;
   delete _root.dbg_mc.sw1_mc.onRelease;
   delete _root.dbg_mc.sw1_mc.onReleaseOutside;
   delete _root.dbg_mc.sw2_mc.onPress;
   delete _root.dbg_mc.sw2_mc.onRelease;
   delete _root.dbg_mc.sw2_mc.onReleaseOutside;
   delete _root.dbg_mc.sw3_mc.onPress;
   delete _root.dbg_mc.sw3_mc.onRelease;
   delete _root.dbg_mc.sw3_mc.onReleaseOutside;
   delete _root.dbg_mc.sw4_mc.onPress;
   delete _root.dbg_mc.sw4_mc.onRelease;
   delete _root.dbg_mc.sw4_mc.onReleaseOutside;
   delete _root.dbg_mc.sw5_mc.onPress;
   delete _root.dbg_mc.sw5_mc.onRelease;
   delete _root.dbg_mc.sw5_mc.onReleaseOutside;
   delete _root.dbg_mc.sw6_mc.onPress;
   delete _root.dbg_mc.sw6_mc.onRelease;
   delete _root.dbg_mc.sw6_mc.onReleaseOutside;
   delete _root.dbg_mc.sw7_mc.onPress;
   delete _root.dbg_mc.sw7_mc.onRelease;
   delete _root.dbg_mc.sw7_mc.onReleaseOutside;
   delete _root.dbg_mc.sw8_mc.onPress;
   delete _root.dbg_mc.sw8_mc.onRelease;
   delete _root.dbg_mc.sw8_mc.onReleaseOutside;
}
function fc_com_DbgSetPag2Hdlr()
{
   _root.dbg_mc.sw9_mc.onPress = fc_btn_DbgSw9PressHdlr;
   _root.dbg_mc.sw9_mc.onRelease = fc_btn_DbgSw9ReleaseHdlr;
   _root.dbg_mc.sw9_mc.onReleaseOutside = fc_btn_DbgSw9ReleaseHdlr;
   _root.dbg_mc.sw10_mc.onPress = fc_btn_DbgSw10PressHdlr;
   _root.dbg_mc.sw10_mc.onRelease = fc_btn_DbgSw10ReleaseHdlr;
   _root.dbg_mc.sw10_mc.onReleaseOutside = fc_btn_DbgSw10ReleaseHdlr;
   _root.dbg_mc.sw11_mc.onPress = fc_btn_DbgSw11PressHdlr;
   _root.dbg_mc.sw11_mc.onRelease = fc_btn_DbgSw11ReleaseHdlr;
   _root.dbg_mc.sw11_mc.onReleaseOutside = fc_btn_DbgSw11ReleaseHdlr;
   _root.dbg_mc.sw12_mc.onPress = fc_btn_DbgSw12PressHdlr;
   _root.dbg_mc.sw12_mc.onRelease = fc_btn_DbgSw12ReleaseHdlr;
   _root.dbg_mc.sw12_mc.onReleaseOutside = fc_btn_DbgSw12ReleaseHdlr;
   _root.dbg_mc.sw13_mc.onPress = fc_btn_DbgSw13PressHdlr;
   _root.dbg_mc.sw13_mc.onRelease = fc_btn_DbgSw13ReleaseHdlr;
   _root.dbg_mc.sw13_mc.onReleaseOutside = fc_btn_DbgSw13ReleaseHdlr;
   _root.dbg_mc.sw14_mc.onPress = fc_btn_DbgSw14PressHdlr;
   _root.dbg_mc.sw14_mc.onRelease = fc_btn_DbgSw14ReleaseHdlr;
   _root.dbg_mc.sw14_mc.onReleaseOutside = fc_btn_DbgSw14ReleaseHdlr;
   _root.dbg_mc.sw15_mc.onPress = fc_btn_DbgSw15PressHdlr;
   _root.dbg_mc.sw15_mc.onRelease = fc_btn_DbgSw15ReleaseHdlr;
   _root.dbg_mc.sw15_mc.onReleaseOutside = fc_btn_DbgSw15ReleaseHdlr;
   _root.dbg_mc.sw16_mc.onPress = fc_btn_DbgSw16PressHdlr;
   _root.dbg_mc.sw16_mc.onRelease = fc_btn_DbgSw16ReleaseHdlr;
   _root.dbg_mc.sw16_mc.onReleaseOutside = fc_btn_DbgSw16ReleaseHdlr;
}
function fc_com_DbgDelPag2Hdlr()
{
   _root.tsw_inp = null;
   delete _root.dbg_mc.sw9_mc.onPress;
   delete _root.dbg_mc.sw9_mc.onRelease;
   delete _root.dbg_mc.sw9_mc.onReleaseOutside;
   delete _root.dbg_mc.sw10_mc.onPress;
   delete _root.dbg_mc.sw10_mc.onRelease;
   delete _root.dbg_mc.sw10_mc.onReleaseOutside;
   delete _root.dbg_mc.sw11_mc.onPress;
   delete _root.dbg_mc.sw11_mc.onRelease;
   delete _root.dbg_mc.sw11_mc.onReleaseOutside;
   delete _root.dbg_mc.sw12_mc.onPress;
   delete _root.dbg_mc.sw12_mc.onRelease;
   delete _root.dbg_mc.sw12_mc.onReleaseOutside;
   delete _root.dbg_mc.sw13_mc.onPress;
   delete _root.dbg_mc.sw13_mc.onRelease;
   delete _root.dbg_mc.sw13_mc.onReleaseOutside;
   delete _root.dbg_mc.sw14_mc.onPress;
   delete _root.dbg_mc.sw14_mc.onRelease;
   delete _root.dbg_mc.sw14_mc.onReleaseOutside;
   delete _root.dbg_mc.sw15_mc.onPress;
   delete _root.dbg_mc.sw15_mc.onRelease;
   delete _root.dbg_mc.sw15_mc.onReleaseOutside;
   delete _root.dbg_mc.sw16_mc.onPress;
   delete _root.dbg_mc.sw16_mc.onRelease;
   delete _root.dbg_mc.sw16_mc.onReleaseOutside;
}
function fc_com_DbgSetPag3Hdlr()
{
   _root.dbg_mc.sw17_mc.onPress = fc_btn_DbgSw17PressHdlr;
   _root.dbg_mc.sw17_mc.onRelease = fc_btn_DbgSw17ReleaseHdlr;
   _root.dbg_mc.sw17_mc.onReleaseOutside = fc_btn_DbgSw17ReleaseHdlr;
   _root.dbg_mc.sw18_mc.onPress = fc_btn_DbgSw18PressHdlr;
   _root.dbg_mc.sw18_mc.onRelease = fc_btn_DbgSw18ReleaseHdlr;
   _root.dbg_mc.sw18_mc.onReleaseOutside = fc_btn_DbgSw18ReleaseHdlr;
   _root.dbg_mc.sw19_mc.onPress = fc_btn_DbgSw19PressHdlr;
   _root.dbg_mc.sw19_mc.onRelease = fc_btn_DbgSw19ReleaseHdlr;
   _root.dbg_mc.sw19_mc.onReleaseOutside = fc_btn_DbgSw19ReleaseHdlr;
   _root.dbg_mc.sw20_mc.onPress = fc_btn_DbgSw20PressHdlr;
   _root.dbg_mc.sw20_mc.onRelease = fc_btn_DbgSw20ReleaseHdlr;
   _root.dbg_mc.sw20_mc.onReleaseOutside = fc_btn_DbgSw20ReleaseHdlr;
   _root.dbg_mc.sw21_mc.onPress = fc_btn_DbgSw21PressHdlr;
   _root.dbg_mc.sw21_mc.onRelease = fc_btn_DbgSw21ReleaseHdlr;
   _root.dbg_mc.sw21_mc.onReleaseOutside = fc_btn_DbgSw21ReleaseHdlr;
   _root.dbg_mc.sw22_mc.onPress = fc_btn_DbgSw22PressHdlr;
   _root.dbg_mc.sw22_mc.onRelease = fc_btn_DbgSw22ReleaseHdlr;
   _root.dbg_mc.sw22_mc.onReleaseOutside = fc_btn_DbgSw22ReleaseHdlr;
   _root.dbg_mc.sw23_mc.onPress = fc_btn_DbgSw23PressHdlr;
   _root.dbg_mc.sw23_mc.onRelease = fc_btn_DbgSw23ReleaseHdlr;
   _root.dbg_mc.sw23_mc.onReleaseOutside = fc_btn_DbgSw23ReleaseHdlr;
   _root.dbg_mc.sw24_mc.onPress = fc_btn_DbgSw24PressHdlr;
   _root.dbg_mc.sw24_mc.onRelease = fc_btn_DbgSw24ReleaseHdlr;
   _root.dbg_mc.sw24_mc.onReleaseOutside = fc_btn_DbgSw24ReleaseHdlr;
}
function fc_com_DbgDelPag3Hdlr()
{
   _root.tsw_inp = null;
   delete _root.dbg_mc.sw17_mc.onPress;
   delete _root.dbg_mc.sw17_mc.onRelease;
   delete _root.dbg_mc.sw17_mc.onReleaseOutside;
   delete _root.dbg_mc.sw18_mc.onPres;
   delete _root.dbg_mc.sw18_mc.onRelease;
   delete _root.dbg_mc.sw18_mc.onReleaseOutside;
   delete _root.dbg_mc.sw19_mc.onPress;
   delete _root.dbg_mc.sw19_mc.onRelease;
   delete _root.dbg_mc.sw19_mc.onReleaseOutside;
   delete _root.dbg_mc.sw20_mc.onPress;
   delete _root.dbg_mc.sw20_mc.onRelease;
   delete _root.dbg_mc.sw20_mc.onReleaseOutside;
   delete _root.dbg_mc.sw21_mc.onPress;
   delete _root.dbg_mc.sw21_mc.onRelease;
   delete _root.dbg_mc.sw21_mc.onReleaseOutside;
   delete _root.dbg_mc.sw22_mc.onPress;
   delete _root.dbg_mc.sw22_mc.onRelease;
   delete _root.dbg_mc.sw22_mc.onReleaseOutside;
   delete _root.dbg_mc.sw23_mc.onPress;
   delete _root.dbg_mc.sw23_mc.onRelease;
   delete _root.dbg_mc.sw23_mc.onReleaseOutside;
   delete _root.dbg_mc.sw24_mc.onPress;
   delete _root.dbg_mc.sw24_mc.onRelease;
   _root.dbg_mc.sw24_mc.onReleaseOutside;
}
function fc_com_DbgSetPag4Hdlr()
{
   _root.dbg_mc.sw25_mc.onPress = fc_btn_DbgSw25PressHdlr;
   _root.dbg_mc.sw25_mc.onRelease = fc_btn_DbgSw25ReleaseHdlr;
   _root.dbg_mc.sw25_mc.onReleaseOutside = fc_btn_DbgSw25ReleaseHdlr;
   _root.dbg_mc.sw26_mc.onPress = fc_btn_DbgSw26PressHdlr;
   _root.dbg_mc.sw26_mc.onRelease = fc_btn_DbgSw26ReleaseHdlr;
   _root.dbg_mc.sw26_mc.onReleaseOutside = fc_btn_DbgSw26ReleaseHdlr;
   _root.dbg_mc.sw27_mc.onPress = fc_btn_DbgSw27PressHdlr;
   _root.dbg_mc.sw27_mc.onRelease = fc_btn_DbgSw27ReleaseHdlr;
   _root.dbg_mc.sw27_mc.onReleaseOutside = fc_btn_DbgSw27ReleaseHdlr;
   _root.dbg_mc.sw28_mc.onPress = fc_btn_DbgSw28PressHdlr;
   _root.dbg_mc.sw28_mc.onRelease = fc_btn_DbgSw28ReleaseHdlr;
   _root.dbg_mc.sw28_mc.onReleaseOutside = fc_btn_DbgSw28ReleaseHdlr;
   _root.dbg_mc.sw29_mc.onPress = fc_btn_DbgSw29PressHdlr;
   _root.dbg_mc.sw29_mc.onRelease = fc_btn_DbgSw29ReleaseHdlr;
   _root.dbg_mc.sw29_mc.onReleaseOutside = fc_btn_DbgSw29ReleaseHdlr;
   _root.dbg_mc.sw30_mc.onPress = fc_btn_DbgSw30PressHdlr;
   _root.dbg_mc.sw30_mc.onRelease = fc_btn_DbgSw30ReleaseHdlr;
   _root.dbg_mc.sw30_mc.onReleaseOutside = fc_btn_DbgSw30ReleaseHdlr;
   _root.dbg_mc.sw31_mc.onPress = fc_btn_DbgSw31PressHdlr;
   _root.dbg_mc.sw31_mc.onRelease = fc_btn_DbgSw31ReleaseHdlr;
   _root.dbg_mc.sw31_mc.onReleaseOutside = fc_btn_DbgSw31ReleaseHdlr;
   _root.dbg_mc.sw32_mc.onPress = fc_btn_DbgSw32PressHdlr;
   _root.dbg_mc.sw32_mc.onRelease = fc_btn_DbgSw32ReleaseHdlr;
   _root.dbg_mc.sw32_mc.onReleaseOutside = fc_btn_DbgSw32ReleaseHdlr;
}
function fc_com_DbgDelPag4Hdlr()
{
   _root.tsw_inp = null;
   delete _root.dbg_mc.sw25_mc.onPress;
   delete _root.dbg_mc.sw25_mc.onRelease;
   delete _root.dbg_mc.sw25_mc.onReleaseOutside;
   delete _root.dbg_mc.sw26_mc.onPress;
   delete _root.dbg_mc.sw26_mc.onRelease;
   delete _root.dbg_mc.sw26_mc.onReleaseOutside;
   delete _root.dbg_mc.sw27_mc.onPress;
   delete _root.dbg_mc.sw27_mc.onRelease;
   delete _root.dbg_mc.sw27_mc.onReleaseOutside;
   delete _root.dbg_mc.sw28_mc.onPress;
   delete _root.dbg_mc.sw28_mc.onRelease;
   delete _root.dbg_mc.sw28_mc.onReleaseOutside;
   delete _root.dbg_mc.sw29_mc.onPress;
   delete _root.dbg_mc.sw29_mc.onRelease;
   delete _root.dbg_mc.sw29_mc.onReleaseOutside;
   delete _root.dbg_mc.sw30_mc.onPress;
   delete _root.dbg_mc.sw30_mc.onRelease;
   delete _root.dbg_mc.sw30_mc.onReleaseOutside;
   delete _root.dbg_mc.sw31_mc.onPress;
   delete _root.dbg_mc.sw31_mc.onRelease;
   delete _root.dbg_mc.sw31_mc.onReleaseOutside;
   delete _root.dbg_mc.sw32_mc.onPress;
   delete _root.dbg_mc.sw32_mc.onRelease;
   delete _root.dbg_mc.sw32_mc.onReleaseOutside;
}
function fc_com_PicRSetHdlr()
{
   _root.pic_mc.btn_day_mc.onPress = fc_btn_PicRDayPressHdlr;
   _root.pic_mc.btn_day_mc.onRelease = fc_btn_PicRDayReleaseHdlr;
   _root.pic_mc.btn_day_mc.onReleaseOutside = fc_btn_PicRDayReleaseHdlr;
   _root.pic_mc.btn_day_mc.tdn = OFF;
   _root.pic_mc.btn_ngt_mc.onPress = fc_btn_PicRNgtPressHdlr;
   _root.pic_mc.btn_ngt_mc.onRelease = fc_btn_PicRNgtReleaseHdlr;
   _root.pic_mc.btn_ngt_mc.onReleaseOutside = fc_btn_PicRNgtReleaseHdlr;
   _root.pic_mc.btn_ngt_mc.tdn = OFF;
   _root.pic_mc.btn_off_mc.onPress = fc_btn_PicROffPressHdlr;
   _root.pic_mc.btn_off_mc.onRelease = fc_btn_PicROffReleaseHdlr;
   _root.pic_mc.btn_off_mc.onReleaseOutside = fc_btn_PicROffReleaseHdlr;
   _root.pic_mc.btn_off_mc.tdn = OFF;
   _root.pic_mc.btn_end_mc.onPress = fc_btn_PicREndPressHdlr;
   _root.pic_mc.btn_end_mc.onRelease = fc_btn_PicREndReleaseHdlr;
   _root.pic_mc.btn_end_mc.onReleaseOutside = fc_btn_PicREndReleaseHdlr;
   _root.pic_mc.btn_end_mc.tdn = OFF;
   _root.pic_mc.btn_cntd_mc.onPress = fc_btn_PicRCntDPressHdlr;
   _root.pic_mc.btn_cntd_mc.onRelease = fc_btn_PicRCntDReleaseHdlr;
   _root.pic_mc.btn_cntd_mc.onReleaseOutside = fc_btn_PicRCntDReleaseHdlr;
   _root.pic_mc.btn_cntd_mc.tdn = OFF;
   _root.pic_mc.btn_cntu_mc.onPress = fc_btn_PicRCntUPressHdlr;
   _root.pic_mc.btn_cntu_mc.onRelease = fc_btn_PicRCntUReleaseHdlr;
   _root.pic_mc.btn_cntu_mc.onReleaseOutside = fc_btn_PicRCntUReleaseHdlr;
   _root.pic_mc.btn_cntu_mc.tdn = OFF;
   _root.pic_mc.btn_brtd_mc.onPress = fc_btn_PicRBrtDPressHdlr;
   _root.pic_mc.btn_brtd_mc.onRelease = fc_btn_PicRBrtDReleaseHdlr;
   _root.pic_mc.btn_brtd_mc.onReleaseOutside = fc_btn_PicRBrtDReleaseHdlr;
   _root.pic_mc.btn_brtd_mc.tdn = OFF;
   _root.pic_mc.btn_brtu_mc.onPress = fc_btn_PicRBrtUPressHdlr;
   _root.pic_mc.btn_brtu_mc.onRelease = fc_btn_PicRBrtUReleaseHdlr;
   _root.pic_mc.btn_brtu_mc.onReleaseOutside = fc_btn_PicRBrtUReleaseHdlr;
   _root.pic_mc.btn_brtu_mc.tdn = OFF;
   _root.pic_mc.btn_non_mc.onPress = fc_btn_NonPressHdlr;
   _root.pic_mc.lu_mc.onPress = fc_btn_PicRLUPressHdlr;
   _root.pic_mc.ld_mc.onPress = fc_btn_PicRLDPressHdlr;
   _root.pic_mc.ru_mc.onPress = fc_btn_PicRRUPressHdlr;
   _root.pic_mc.rd_mc.onPress = fc_btn_PicRRDPressHdlr;
}
function fc_com_PicRDelHdlr()
{
   _root.tsw_inp = null;
   delete _root.pic_mc.btn_day_mc.onPress;
   delete _root.pic_mc.btn_day_mc.onRelease;
   delete _root.pic_mc.btn_day_mc.onReleaseOutside;
   delete _root.pic_mc.btn_ngt_mc.onPress;
   delete _root.pic_mc.btn_ngt_mc.onRelease;
   delete _root.pic_mc.btn_ngt_mc.onReleaseOutside;
   delete _root.pic_mc.btn_off_mc.onPress;
   delete _root.pic_mc.btn_off_mc.onRelease;
   delete _root.pic_mc.btn_off_mc.onReleaseOutside;
   delete _root.pic_mc.btn_end_mc.onPress;
   delete _root.pic_mc.btn_end_mc.onRelease;
   delete _root.pic_mc.btn_end_mc.onReleaseOutside;
   delete _root.pic_mc.btn_cntd_mc.onPress;
   delete _root.pic_mc.btn_cntd_mc.onRelease;
   delete _root.pic_mc.btn_cntd_mc.onReleaseOutside;
   delete _root.pic_mc.btn_cntu_mc.onPress;
   delete _root.pic_mc.btn_cntu_mc.onRelease;
   delete _root.pic_mc.btn_cntu_mc.onReleaseOutside;
   delete _root.pic_mc.btn_brtd_mc.onPress;
   delete _root.pic_mc.btn_brtd_mc.onRelease;
   delete _root.pic_mc.btn_brtd_mc.onReleaseOutside;
   delete _root.pic_mc.btn_brtu_mc.onPress;
   delete _root.pic_mc.btn_brtu_mc.onRelease;
   delete _root.pic_mc.btn_brtu_mc.onReleaseOutside;
   delete _root.pid_mc.btn_non_mc.onPress;
   delete _root.pic_mc.lu_mc.onPress;
   delete _root.pic_mc.ld_mc.onPress;
   delete _root.pic_mc.ru_mc.onPress;
   delete _root.pic_mc.rd_mc.onPress;
}
function fc_com_PicRUpdSts()
{
   fc_com_SetBtn(_root.pic_mc.btn_day_mc,Number(bf_sts_AjPic.STUP_PIC_BTN_DAY));
   if(Number(bf_sts_AjPic.STUP_PIC_BTN_DAY) == DRW_BTNATR_NONE)
   {
      _root.pic_mc.SkinChg_dn_mc.gotoAndStop(1);
   }
   else
   {
      _root.pic_mc.SkinChg_dn_mc.gotoAndStop(2);
   }
   fc_com_SetBtn(_root.pic_mc.btn_ngt_mc,Number(bf_sts_AjPic.STUP_PIC_BTN_NIGHT));
   if(Number(bf_sts_AjPic.STUP_PIC_BTN_DAY) == DRW_BTNATR_NONE)
   {
      if(Number(bf_sts_AjPic.STUP_PIC_BTN_NIGHT) == DRW_BTNATR_NONE)
      {
         _root.pic_mc.SkinChg_dn_mc.gotoAndStop(1);
      }
      else
      {
         _root.pic_mc.SkinChg_dn_mc.gotoAndStop(2);
      }
   }
   fc_com_SetBtn(_root.pic_mc.btn_off_mc,Number(bf_sts_AjPic.STUP_PIC_BTN_OFF));
   fc_com_SetBtn(_root.pic_mc.btn_end_mc,Number(bf_sts_AjPic.STUP_PIC_BTN_END));
   fc_com_SetBtn(_root.pic_mc.btn_cntd_mc,Number(bf_sts_AjPic.STUP_PIC_BTN_CNTDN));
   fc_com_SetBtn(_root.pic_mc.btn_cntu_mc,Number(bf_sts_AjPic.STUP_PIC_BTN_CNTUP));
   fc_com_SetBtn(_root.pic_mc.btn_brtd_mc,Number(bf_sts_AjPic.STUP_PIC_BTN_BRTDN));
   fc_com_SetBtn(_root.pic_mc.btn_brtu_mc,Number(bf_sts_AjPic.STUP_PIC_BTN_BRTUP));
   _root.pic_mc.btn_CntLvl_mc._x = 43 + Number(bf_sts_AjPic.STUP_PIC_STS_CNT) * 8;
   _root.pic_mc.btn_BrtLvl_mc._x = 238 + Number(bf_sts_AjPic.STUP_PIC_STS_BRT) * 8;
   _root.pic_mc.btn_day_mc.btn_text.text = bf_sts_AjPic.STUP_PIC_STR_BTNDAY;
   _root.pic_mc.btn_ngt_mc.btn_text.text = bf_sts_AjPic.STUP_PIC_STR_BTNNIGHT;
   _root.pic_mc.btn_off_mc.btn_text.text = bf_sts_AjPic.STUP_PIC_STR_BTNOFF;
   _root.pic_mc.btn_end_mc.btn_text.text = bf_sts_AjPic.STUP_PIC_STR_BTNEND;
   _root.pic_mc.display_text.text = bf_sts_AjPic.STUP_PIC_STR_TTLBAS;
   _root.pic_mc.contrast_text.text = bf_sts_AjPic.STUP_PIC_STR_DSPCNT;
   _root.pic_mc.brightness_text.text = bf_sts_AjPic.STUP_PIC_STR_DSPBRT;
}
function fc_com_PicRgbSkinChg()
{
   ColorCh_mc1 = [_root.pic_mc.SkinChg_off_mc,_root.pic_mc.SkinChg_cntd_mc,_root.pic_mc.SkinChg_cntu_mc,_root.pic_mc.SkinChg_brtd_mc,_root.pic_mc.SkinChg_brtu_mc,_root.pic_mc.SkinChg_end_mc,_root.pic_mc.SkinChg_ngt_mc];
   ColorCh_mc5 = [_root.pic_mc.Pat_AvDisp_480x50_Mc];
   ColorCh_mc6 = [_root.pic_mc.Pat_ons_btm_480x54_Mc];
   ColorCh_mc11 = [_root.pic_mc.Pat_indi87x24_Mc1,_root.pic_mc.Pat_indi87x24_Mc2];
   if(nCurrentSkin == N_SKIN_BLUE)
   {
      ColorCh_Cmd(ColorCh_mc1,ColorSet_Blue1);
      ColorCh_Cmd(ColorCh_mc5,ColorSet_Blue5);
      ColorCh_Cmd(ColorCh_mc6,ColorSet_Blue6);
      ColorCh_Cmd(ColorCh_mc11,ColorSet_Blue11);
   }
   else if(nCurrentSkin == N_SKIN_GREEN)
   {
      ColorCh_Cmd(ColorCh_mc1,ColorSet_Green1);
      ColorCh_Cmd(ColorCh_mc5,ColorSet_Green5);
      ColorCh_Cmd(ColorCh_mc6,ColorSet_Green6);
      ColorCh_Cmd(ColorCh_mc11,ColorSet_Green11);
   }
   else if(nCurrentSkin == N_SKIN_AMBER)
   {
      ColorCh_Cmd(ColorCh_mc1,ColorSet_Amber1);
      ColorCh_Cmd(ColorCh_mc5,ColorSet_Amber5);
      ColorCh_Cmd(ColorCh_mc6,ColorSet_Amber6);
      ColorCh_Cmd(ColorCh_mc11,ColorSet_Amber11);
   }
   else
   {
      ColorCh_Cmd(ColorCh_mc1,ColorSet_Black);
      ColorCh_Cmd(ColorCh_mc5,ColorSet_Black);
      ColorCh_Cmd(ColorCh_mc6,ColorSet_Black);
      ColorCh_Cmd(ColorCh_mc11,ColorSet_Black);
   }
}
function fc_com_PicRgbSkinChgBtnDayNight()
{
   _root.pic_mc.attachMovie("SkinChg_dn_mc","SkinChg_dn_mc",180);
   _root.pic_mc.SkinChg_dn_mc._x = 242;
   _root.pic_mc.SkinChg_dn_mc._y = 14;
   ColorCh_mc1 = [_root.pic_mc.SkinChg_dn_mc];
   if(nCurrentSkin == N_SKIN_BLUE)
   {
      ColorCh_Cmd(ColorCh_mc1,ColorSet_Blue1);
   }
   else if(nCurrentSkin == N_SKIN_GREEN)
   {
      ColorCh_Cmd(ColorCh_mc1,ColorSet_Green1);
   }
   else if(nCurrentSkin == N_SKIN_AMBER)
   {
      ColorCh_Cmd(ColorCh_mc1,ColorSet_Amber1);
   }
   else
   {
      ColorCh_Cmd(ColorCh_mc1,ColorSet_Black);
   }
}
function fc_com_PicNSetHdlr()
{
   _root.pic_mc.btn_day_mc.onPress = fc_btn_PicNDayPressHdlr;
   _root.pic_mc.btn_day_mc.onRelease = fc_btn_PicNDayReleaseHdlr;
   _root.pic_mc.btn_day_mc.onReleaseOutside = fc_btn_PicNDayReleaseHdlr;
   _root.pic_mc.btn_day_mc.tdn = OFF;
   _root.pic_mc.btn_ngt_mc.onPress = fc_btn_PicNNgtPressHdlr;
   _root.pic_mc.btn_ngt_mc.onRelease = fc_btn_PicNNgtReleaseHdlr;
   _root.pic_mc.btn_ngt_mc.onReleaseOutside = fc_btn_PicNNgtReleaseHdlr;
   _root.pic_mc.btn_ngt_mc.tdn = OFF;
   _root.pic_mc.btn_off_mc.onPress = fc_btn_PicNOffPressHdlr;
   _root.pic_mc.btn_off_mc.onRelease = fc_btn_PicNOffReleaseHdlr;
   _root.pic_mc.btn_off_mc.onReleaseOutside = fc_btn_PicNOffReleaseHdlr;
   _root.pic_mc.btn_off_mc.tdn = OFF;
   _root.pic_mc.btn_end_mc.onPress = fc_btn_PicNEndPressHdlr;
   _root.pic_mc.btn_end_mc.onRelease = fc_btn_PicNEndReleaseHdlr;
   _root.pic_mc.btn_end_mc.onReleaseOutside = fc_btn_PicNEndReleaseHdlr;
   _root.pic_mc.btn_end_mc.tdn = OFF;
   _root.pic_mc.btn_cntd_mc.onPress = fc_btn_PicNCntDPressHdlr;
   _root.pic_mc.btn_cntd_mc.onRelease = fc_btn_PicNCntDReleaseHdlr;
   _root.pic_mc.btn_cntd_mc.onReleaseOutside = fc_btn_PicNCntDReleaseHdlr;
   _root.pic_mc.btn_cntd_mc.tdn = OFF;
   _root.pic_mc.btn_cntu_mc.onPress = fc_btn_PicNCntUPressHdlr;
   _root.pic_mc.btn_cntu_mc.onRelease = fc_btn_PicNCntUReleaseHdlr;
   _root.pic_mc.btn_cntu_mc.onReleaseOutside = fc_btn_PicNCntUReleaseHdlr;
   _root.pic_mc.btn_cntu_mc.tdn = OFF;
   _root.pic_mc.btn_brtd_mc.onPress = fc_btn_PicNBrtDPressHdlr;
   _root.pic_mc.btn_brtd_mc.onRelease = fc_btn_PicNBrtDReleaseHdlr;
   _root.pic_mc.btn_brtd_mc.onReleaseOutside = fc_btn_PicNBrtDReleaseHdlr;
   _root.pic_mc.btn_brtd_mc.tdn = OFF;
   _root.pic_mc.btn_brtu_mc.onPress = fc_btn_PicNBrtUPressHdlr;
   _root.pic_mc.btn_brtu_mc.onRelease = fc_btn_PicNBrtUReleaseHdlr;
   _root.pic_mc.btn_brtu_mc.onReleaseOutside = fc_btn_PicNBrtUReleaseHdlr;
   _root.pic_mc.btn_brtu_mc.tdn = OFF;
   _root.pic_mc.btn_colr_mc.onPress = fc_btn_PicNColRPressHdlr;
   _root.pic_mc.btn_colr_mc.onRelease = fc_btn_PicNColRReleaseHdlr;
   _root.pic_mc.btn_colr_mc.onReleaseOutside = fc_btn_PicNColRReleaseHdlr;
   _root.pic_mc.btn_colr_mc.tdn = OFF;
   _root.pic_mc.btn_colg_mc.onPress = fc_btn_PicNColGPressHdlr;
   _root.pic_mc.btn_colg_mc.onRelease = fc_btn_PicNColGReleaseHdlr;
   _root.pic_mc.btn_colg_mc.onReleaseOutside = fc_btn_PicNColGReleaseHdlr;
   _root.pic_mc.btn_colg_mc.tdn = OFF;
   _root.pic_mc.btn_tond_mc.onPress = fc_btn_PicNTonDPressHdlr;
   _root.pic_mc.btn_tond_mc.onRelease = fc_btn_PicNTonDReleaseHdlr;
   _root.pic_mc.btn_tond_mc.onReleaseOutside = fc_btn_PicNTonDReleaseHdlr;
   _root.pic_mc.btn_tond_mc.tdn = OFF;
   _root.pic_mc.btn_tonu_mc.onPress = fc_btn_PicNTonUPressHdlr;
   _root.pic_mc.btn_tonu_mc.onRelease = fc_btn_PicNTonUReleaseHdlr;
   _root.pic_mc.btn_tonu_mc.onReleaseOutside = fc_btn_PicNTonUReleaseHdlr;
   _root.pic_mc.btn_tonu_mc.tdn = OFF;
   _root.pic_mc.btn_non_mc.onPress = fc_btn_NonPressHdlr;
}
function fc_com_PicNDelHdlr()
{
   _root.tsw_inp = null;
   delete _root.pic_mc.btn_day_mc.onPress;
   delete _root.pic_mc.btn_day_mc.onRelease;
   delete _root.pic_mc.btn_day_mc.onReleaseOutside;
   delete _root.pic_mc.btn_ngt_mc.onPress;
   delete _root.pic_mc.btn_ngt_mc.onRelease;
   delete _root.pic_mc.btn_ngt_mc.onReleaseOutside;
   delete _root.pic_mc.btn_off_mc.onPress;
   delete _root.pic_mc.btn_off_mc.onRelease;
   delete _root.pic_mc.btn_off_mc.onReleaseOutside;
   delete _root.pic_mc.btn_end_mc.onPress;
   delete _root.pic_mc.btn_end_mc.onRelease;
   delete _root.pic_mc.btn_end_mc.onReleaseOutside;
   delete _root.pic_mc.btn_cntd_mc.onPress;
   delete _root.pic_mc.btn_cntd_mc.onRelease;
   delete _root.pic_mc.btn_cntd_mc.onReleaseOutside;
   delete _root.pic_mc.btn_cntu_mc.onPress;
   delete _root.pic_mc.btn_cntu_mc.onRelease;
   delete _root.pic_mc.btn_cntu_mc.onReleaseOutside;
   delete _root.pic_mc.btn_brtd_mc.onPress;
   delete _root.pic_mc.btn_brtd_mc.onRelease;
   delete _root.pic_mc.btn_brtd_mc.onReleaseOutside;
   delete _root.pic_mc.btn_brtu_mc.onPress;
   delete _root.pic_mc.btn_brtu_mc.onRelease;
   delete _root.pic_mc.btn_brtu_mc.onReleaseOutside;
   delete _root.pic_mc.btn_colr_mc.onPress;
   delete _root.pic_mc.btn_colr_mc.onRelease;
   delete _root.pic_mc.btn_colr_mc.onReleaseOutside;
   delete _root.pic_mc.btn_colg_mc.onPress;
   delete _root.pic_mc.btn_colg_mc.onRelease;
   delete _root.pic_mc.btn_colg_mc.onReleaseOutside;
   delete _root.pic_mc.btn_tond_mc.onPress;
   delete _root.pic_mc.btn_tond_mc.onRelease;
   delete _root.pic_mc.btn_tond_mc.onReleaseOutside;
   delete _root.pic_mc.btn_tonu_mc.onPress;
   delete _root.pic_mc.btn_tonu_mc.onRelease;
   delete _root.pic_mc.btn_tonu_mc.onReleaseOutside;
   delete _root.pid_mc.btn_non_mc.onPress;
}
function fc_com_PicNUpdSts()
{
   fc_com_SetBtn(_root.pic_mc.btn_day_mc,Number(bf_sts_AjPic.STUP_PIC_BTN_DAY));
   if(Number(bf_sts_AjPic.STUP_PIC_BTN_DAY) == DRW_BTNATR_NONE)
   {
      _root.pic_mc.SkinChg_dn_mc.gotoAndStop(1);
   }
   else
   {
      _root.pic_mc.SkinChg_dn_mc.gotoAndStop(2);
   }
   fc_com_SetBtn(_root.pic_mc.btn_ngt_mc,Number(bf_sts_AjPic.STUP_PIC_BTN_NIGHT));
   if(Number(bf_sts_AjPic.STUP_PIC_BTN_DAY) == DRW_BTNATR_NONE)
   {
      if(Number(bf_sts_AjPic.STUP_PIC_BTN_NIGHT) == DRW_BTNATR_NONE)
      {
         _root.pic_mc.SkinChg_dn_mc.gotoAndStop(1);
      }
      else
      {
         _root.pic_mc.SkinChg_dn_mc.gotoAndStop(2);
      }
   }
   fc_com_SetBtn(_root.pic_mc.btn_off_mc,Number(bf_sts_AjPic.STUP_PIC_BTN_OFF));
   fc_com_SetBtn(_root.pic_mc.btn_end_mc,Number(bf_sts_AjPic.STUP_PIC_BTN_END));
   fc_com_SetBtn(_root.pic_mc.btn_cntd_mc,Number(bf_sts_AjPic.STUP_PIC_BTN_CNTDN));
   fc_com_SetBtn(_root.pic_mc.btn_cntu_mc,Number(bf_sts_AjPic.STUP_PIC_BTN_CNTUP));
   fc_com_SetBtn(_root.pic_mc.btn_brtd_mc,Number(bf_sts_AjPic.STUP_PIC_BTN_BRTDN));
   fc_com_SetBtn(_root.pic_mc.btn_brtu_mc,Number(bf_sts_AjPic.STUP_PIC_BTN_BRTUP));
   fc_com_SetBtn(_root.pic_mc.btn_colr_mc,Number(bf_sts_AjPic.STUP_PIC_BTN_COLR));
   fc_com_SetBtn(_root.pic_mc.btn_colg_mc,Number(bf_sts_AjPic.STUP_PIC_BTN_COLG));
   fc_com_SetBtn(_root.pic_mc.btn_tond_mc,Number(bf_sts_AjPic.STUP_PIC_BTN_TONDN));
   fc_com_SetBtn(_root.pic_mc.btn_tonu_mc,Number(bf_sts_AjPic.STUP_PIC_BTN_TONUP));
   _root.pic_mc.btn_CntLvl_mc._x = 43 + Number(bf_sts_AjPic.STUP_PIC_STS_CNT) * 8;
   _root.pic_mc.btn_BrtLvl_mc._x = 238 + Number(bf_sts_AjPic.STUP_PIC_STS_BRT) * 8;
   _root.pic_mc.btn_ColLvl_mc._x = 43 + Number(bf_sts_AjPic.STUP_PIC_STS_COL) * 8;
   _root.pic_mc.btn_TonLvl_mc._x = 238 + Number(bf_sts_AjPic.STUP_PIC_STS_TON) * 8;
   _root.pic_mc.btn_day_mc.btn_text.text = bf_sts_AjPic.STUP_PIC_STR_BTNDAY;
   _root.pic_mc.btn_ngt_mc.btn_text.text = bf_sts_AjPic.STUP_PIC_STR_BTNNIGHT;
   _root.pic_mc.btn_off_mc.btn_text.text = bf_sts_AjPic.STUP_PIC_STR_BTNOFF;
   _root.pic_mc.btn_end_mc.btn_text.text = bf_sts_AjPic.STUP_PIC_STR_BTNEND;
   _root.pic_mc.btn_colr_mc.btn_text.text = bf_sts_AjPic.STUP_PIC_STR_BTNCOLR;
   _root.pic_mc.btn_colg_mc.btn_text.text = bf_sts_AjPic.STUP_PIC_STR_BTNCOLG;
   _root.pic_mc.display_text.text = bf_sts_AjPic.STUP_PIC_STR_TTLBAS;
   _root.pic_mc.contrast_text.text = bf_sts_AjPic.STUP_PIC_STR_DSPCNT;
   _root.pic_mc.brightness_text.text = bf_sts_AjPic.STUP_PIC_STR_DSPBRT;
   _root.pic_mc.color_text.text = bf_sts_AjPic.STUP_PIC_STR_DSPCOL;
   _root.pic_mc.tone_text.text = bf_sts_AjPic.STUP_PIC_STR_DSPTON;
}
function fc_com_PicNtsSkinChg()
{
   ColorCh_mc1 = [_root.pic_mc.SkinChg_off_mc,_root.pic_mc.SkinChg_cntd_mc,_root.pic_mc.SkinChg_cntu_mc,_root.pic_mc.SkinChg_brtd_mc,_root.pic_mc.SkinChg_brtu_mc,_root.pic_mc.SkinChg_end_mc,_root.pic_mc.SkinChg_ngt_mc,_root.pic_mc.SkinChg_colr_mc,_root.pic_mc.SkinChg_colg_mc,_root.pic_mc.SkinChg_tond_mc,_root.pic_mc.SkinChg_tonu_mc];
   ColorCh_mc5 = [_root.pic_mc.Pat_AvDisp_480x50_Mc];
   ColorCh_mc6 = [_root.pic_mc.Pat_ons_btm_480x108_Mc];
   ColorCh_mc11 = [_root.pic_mc.Pat_indi87x24_Mc1,_root.pic_mc.Pat_indi87x24_Mc2,_root.pic_mc.Pat_indi87x24_Mc3,_root.pic_mc.Pat_indi87x24_Mc4];
   if(nCurrentSkin == N_SKIN_BLUE)
   {
      ColorCh_Cmd(ColorCh_mc1,ColorSet_Blue1);
      ColorCh_Cmd(ColorCh_mc5,ColorSet_Blue5);
      ColorCh_Cmd(ColorCh_mc6,ColorSet_Blue6);
      ColorCh_Cmd(ColorCh_mc11,ColorSet_Blue11);
   }
   else if(nCurrentSkin == N_SKIN_GREEN)
   {
      ColorCh_Cmd(ColorCh_mc1,ColorSet_Green1);
      ColorCh_Cmd(ColorCh_mc5,ColorSet_Green5);
      ColorCh_Cmd(ColorCh_mc6,ColorSet_Green6);
      ColorCh_Cmd(ColorCh_mc11,ColorSet_Green11);
   }
   else if(nCurrentSkin == N_SKIN_AMBER)
   {
      ColorCh_Cmd(ColorCh_mc1,ColorSet_Amber1);
      ColorCh_Cmd(ColorCh_mc5,ColorSet_Amber5);
      ColorCh_Cmd(ColorCh_mc6,ColorSet_Amber6);
      ColorCh_Cmd(ColorCh_mc11,ColorSet_Amber11);
   }
   else
   {
      ColorCh_Cmd(ColorCh_mc1,ColorSet_Black);
      ColorCh_Cmd(ColorCh_mc5,ColorSet_Black);
      ColorCh_Cmd(ColorCh_mc6,ColorSet_Black);
      ColorCh_Cmd(ColorCh_mc11,ColorSet_Black);
   }
}
function fc_com_PicNtsSkinChgBtnDayNight()
{
   _root.pic_mc.attachMovie("SkinChg_dn_mc","SkinChg_dn_mc",180);
   _root.pic_mc.SkinChg_dn_mc._x = 242;
   _root.pic_mc.SkinChg_dn_mc._y = 14;
   ColorCh_mc1 = [_root.pic_mc.SkinChg_dn_mc];
   if(nCurrentSkin == N_SKIN_BLUE)
   {
      ColorCh_Cmd(ColorCh_mc1,ColorSet_Blue1);
   }
   else if(nCurrentSkin == N_SKIN_GREEN)
   {
      ColorCh_Cmd(ColorCh_mc1,ColorSet_Green1);
   }
   else if(nCurrentSkin == N_SKIN_AMBER)
   {
      ColorCh_Cmd(ColorCh_mc1,ColorSet_Amber1);
   }
   else
   {
      ColorCh_Cmd(ColorCh_mc1,ColorSet_Black);
   }
}
function fc_com_MsgCtlMain(msg, inf1, inf2)
{
   var _loc2_ = OFF;
   if(_root.ScnLck == ON)
   {
      return undefined;
   }
   if(msg != M_DSP_MSG_OFF)
   {
      _loc2_ = fc_com_MsgCtlOn(msg,inf1,inf2);
   }
   else
   {
      _loc2_ = fc_com_MsgCtlOff();
   }
   bf_com_MsgMng.last = msg;
   return _loc2_;
}
function fc_com_MsgCtlOn(msg, inf1, inf2)
{
   var _loc3_;
   if(msg != bf_com_MsgMng.last)
   {
      if(bf_com_MsgMng.last != M_DSP_MSG_OFF)
      {
         _root.msg_mc.removeMovieClip();
      }
      _root.attachMovie(tb_com_Msg[msg],"msg_mc",110);
      _root.msg_mc.txt1.text = bf_sts_Msg.STUP_MSG_STR_STR1;
      _root.msg_mc.txt2.text = bf_sts_Msg.STUP_MSG_STR_STR2;
      _root.msg_mc.txt3.text = bf_sts_Msg.STUP_MSG_STR_STR3;
      _root.msg_mc.txt4.text = bf_sts_Msg.STUP_MSG_STR_STR4;
      _root.msg_mc.txt5.text = bf_sts_Msg.STUP_MSG_STR_STR5;
      if(tb_com_Msg[msg] == MSG_MCTYP_NML)
      {
         switch(Number(bf_sts_Msg.STUP_MSG_STS_STRCNT))
         {
            case 1:
               _root.msg_mc.txt1._y = 119;
               _root.msg_mc.txt2._y = -100;
               _root.msg_mc.txt3._y = -100;
               _root.msg_mc.txt4._y = -100;
               _root.msg_mc.txt5._y = -100;
               break;
            case 2:
               _root.msg_mc.txt1._y = 107;
               _root.msg_mc.txt2._y = 131;
               _root.msg_mc.txt3._y = -100;
               _root.msg_mc.txt4._y = -100;
               _root.msg_mc.txt5._y = -100;
               break;
            case 3:
               _root.msg_mc.txt1._y = 95;
               _root.msg_mc.txt2._y = 119;
               _root.msg_mc.txt3._y = 143;
               _root.msg_mc.txt4._y = -100;
               _root.msg_mc.txt5._y = -100;
               break;
            case 4:
               _root.msg_mc.txt1._y = 83;
               _root.msg_mc.txt2._y = 107;
               _root.msg_mc.txt3._y = 131;
               _root.msg_mc.txt4._y = 155;
               _root.msg_mc.txt5._y = -100;
               break;
            case 5:
               _root.msg_mc.txt1._y = 71;
               _root.msg_mc.txt2._y = 95;
               _root.msg_mc.txt3._y = 119;
               _root.msg_mc.txt4._y = 143;
               _root.msg_mc.txt5._y = 167;
               break;
            default:
               _root.msg_mc.txt1._y = 71;
               _root.msg_mc.txt2._y = 95;
               _root.msg_mc.txt3._y = 119;
               _root.msg_mc.txt4._y = 143;
               _root.msg_mc.txt5._y = 167;
         }
      }
      else if(tb_com_Msg[msg] == MSG_MCTYP_VOI)
      {
         switch(Number(bf_sts_Msg.STUP_MSG_STS_STRCNT))
         {
            case 1:
               _root.msg_mc.txt1._y = 74;
               _root.msg_mc.txt2._y = -100;
               break;
            case 2:
               _root.msg_mc.txt1._y = 62;
               _root.msg_mc.txt2._y = 86;
               break;
            default:
               _root.msg_mc.txt1._y = 62;
               _root.msg_mc.txt2._y = 86;
         }
      }
      ColorCh_mc8 = [_root.msg_mc.Pat_Frame420x180_Mc,_root.msg_mc.Pat_Frame371x60_Mc];
      fc_CautionBg_SkinChgHdlr(ColorCh_mc8);
      _root.msg_mc._x = 0;
      _root.msg_mc._y = 0;
      _loc3_ = ON;
   }
   else if(msg == 18)
   {
      _root.msg_mc.txt1.text = bf_sts_Msg.STUP_MSG_STR_STR1;
      _root.msg_mc.txt2.text = bf_sts_Msg.STUP_MSG_STR_STR2;
      _root.msg_mc.txt3.text = bf_sts_Msg.STUP_MSG_STR_STR3;
      _root.msg_mc.txt4.text = bf_sts_Msg.STUP_MSG_STR_STR4;
      _root.msg_mc.txt5.text = bf_sts_Msg.STUP_MSG_STR_STR5;
   }
   else
   {
      if(tb_com_Msg[msg][MSG_IDX_TYPE] == MSG_MCTYP_NV)
      {
         _root.msg_mc.txt1.text = bf_sts_Alt.STUP_ALT_TXT1;
         _root.msg_mc.txt2.text = bf_sts_Alt.STUP_ALT_TXT2;
         _root.msg_mc.txt3.text = bf_sts_Alt.STUP_ALT_TXT3;
         _root.msg_mc.txt4.text = bf_sts_Alt.STUP_ALT_TXT4;
         _root.msg_mc.txt5.text = bf_sts_Alt.STUP_ALT_TXT5;
         _root.msg_mc.txt6.text = bf_sts_Alt.STUP_ALT_TXT6;
         _root.msg_mc.txt7.text = bf_sts_Alt.STUP_ALT_TXT7;
      }
      _loc3_ = OFF;
   }
   if(_root.wait == ON)
   {
      if(_root.wait_mode == 0)
      {
         _root.wait_mc.removeMovieClip();
         _root.wait = OFF;
      }
   }
   else if(_root.wait_mode != 0)
   {
      _root.attachMovie("wait_mc","wait_mc",200);
      _root.wait_mc.onPress = fc_com_WaitPressHdlr;
      _root.wait = ON;
   }
   return _loc3_;
}
function fc_com_MsgCtlOff()
{
   var _loc2_ = OFF;
   if(bf_com_MsgMng.last != M_DSP_MSG_OFF)
   {
      _root.msg_mc.removeMovieClip();
      _root.wait_mc.removeMovieClip();
      _root.wait = OFF;
      _loc2_ = ON;
      fc_com_AudUpdSts();
   }
   return _loc2_;
}
function fc_com_WaitPressHdlr()
{
   MFExt.command("05400");
}
function fc_com_VoiRecComSetHdlr()
{
   _root.Voi_All_Mc.btn_rpt_mc.onPress = fc_btn_VoiRecRptPressHdlr;
   _root.Voi_All_Mc.btn_rpt_mc.onRelease = _root.Voi_All_Mc.btn_rpt_mc.onReleaseOutside = fc_btn_VoiRecRptReleaseHdlr;
   _root.Voi_All_Mc.btn_cancl_mc.onPress = fc_btn_VoiRecCanclPressHdlr;
   _root.Voi_All_Mc.btn_cancl_mc.onRelease = _root.Voi_All_Mc.btn_cancl_mc.onReleaseOutside = fc_btn_VoiRecCanclReleaseHdlr;
   _root.Voi_All_Mc.btn_bck_mc.onPress = fc_btn_VoiRecBckPressHdlr;
   _root.Voi_All_Mc.btn_bck_mc.onRelease = _root.Voi_All_Mc.btn_bck_mc.onReleaseOutside = fc_btn_VoiRecBckReleaseHdlr;
   fc_com_VoiRecTimSetHdlr();
   _root.Voi_All_Mc.non_mc.onPress = fc_btn_VoiNonPressHdlr;
}
function fc_com_VoiRecComDelHdlr()
{
   delete _root.Voi_All_Mc.btn_rpt_mc.onPress;
   delete _root.Voi_All_Mc.btn_rpt_mc.onRelease;
   delete _root.Voi_All_Mc.btn_rpt_mc.onReleaseOutside;
   delete _root.Voi_All_Mc.btn_cancl_mc.onPress;
   delete _root.Voi_All_Mc.btn_cancl_mc.onRelease;
   delete _root.Voi_All_Mc.btn_cancl_mc.onReleaseOutside;
   delete _root.Voi_All_Mc.btn_bck_mc.onPress;
   delete _root.Voi_All_Mc.btn_bck_mc.onRelease;
   delete _root.Voi_All_Mc.btn_bck_mc.onReleaseOutside;
}
function fc_com_VoiRecChgSetHdlr()
{
   _root.Voi_All_Mc.btn_chang_mc.onPress = fc_btn_VoiRecChgPressHdlr;
   _root.Voi_All_Mc.btn_chang_mc.onRelease = _root.Voi_All_Mc.btn_chang_mc.onReleaseOutside = fc_btn_VoiRecChgReleaseHdlr;
}
function fc_com_VoiRecChgDelHdlr()
{
   delete _root.Voi_All_Mc.btn_chang_mc.onPress;
   delete _root.Voi_All_Mc.btn_chang_mc.onRelease;
   delete _root.Voi_All_Mc.btn_chang_mc.onReleaseOutside;
}
function fc_com_VoiRecTimSetHdlr()
{
   _root.Voi_All_Mc.btn_tim_mc.onPress = fc_btn_VoiRecTimPressHdlr;
   _root.Voi_All_Mc.btn_tim_mc.onRelease = _root.Voi_All_Mc.btn_tim_mc.onReleaseOutside = fc_btn_VoiRecTimReleaseHdlr;
}
function fc_com_VoiRecTimDelHdlr()
{
   delete _root.Voi_All_Mc.btn_tim_mc.onPress;
   delete _root.Voi_All_Mc.btn_tim_mc.onRelease;
   delete _root.Voi_All_Mc.btn_tim_mc.onReleaseOutside;
}
function fc_com_VoiRecHelpSetHdlr()
{
   _root.Voi_All_Mc.lst_ctrl_mc.lst_up_mc.onPress = fc_btn_VoiRecHelpLstUpPressHdlr;
   _root.Voi_All_Mc.lst_ctrl_mc.lst_up_mc.onRelease = _root.Voi_All_Mc.lst_ctrl_mc.lst_up_mc.onReleaseOutside = fc_btn_VoiRecHelpLstUpReleaseHdlr;
   _root.Voi_All_Mc.lst_ctrl_mc.lst_dwn_mc.onPress = fc_btn_VoiRecHelpLstDnPressHdlr;
   _root.Voi_All_Mc.lst_ctrl_mc.lst_dwn_mc.onRelease = _root.Voi_All_Mc.lst_ctrl_mc.lst_dwn_mc.onReleaseOutside = fc_btn_VoiRecHelpLstDnReleaseHdlr;
   _root.Voi_All_Mc.btn_ope_mc.onPress = fc_btn_VoiRecAvOpePressHdlr;
   _root.Voi_All_Mc.btn_ope_mc.onRelease = _root.Voi_All_Mc.btn_ope_mc.onReleaseOutside = fc_btn_VoiRecAvOpeReleaseHdlr;
   _root.Voi_All_Mc.btn_src_mc.onPress = fc_btn_VoiRecAvSrcPressHdlr;
   _root.Voi_All_Mc.btn_src_mc.onRelease = _root.Voi_All_Mc.btn_src_mc.onReleaseOutside = fc_btn_VoiRecAvSrcReleaseHdlr;
   _root.Voi_All_Mc.btn_phone_mc.onPress = fc_btn_VoiRecPhonePressHdlr;
   _root.Voi_All_Mc.btn_phone_mc.onRelease = _root.Voi_All_Mc.btn_phone_mc.onReleaseOutside = fc_btn_VoiRecPhoneReleaseHdlr;
   _root.Voi_All_Mc.btn_nav_mc.onPress = fc_btn_VoiRecNaviPressHdlr;
   _root.Voi_All_Mc.btn_nav_mc.onRelease = _root.Voi_All_Mc.btn_nav_mc.onReleaseOutside = fc_btn_VoiRecNaviReleaseHdlr;
   _root.Voi_All_Mc.lst_ctrl_mc.Pat_SclBase_Mc.onPress = fc_btn_VoiRevHelpSbrPressHdlr;
   _root.Voi_All_Mc.lst_ctrl_mc.ScrollBar_Mc.onPress = fc_btn_NonPressHdlr;
}
function fc_com_VoiRecHelpDelHdlr()
{
   delete _root.Voi_All_Mc.lst_ctrl_mc.lst_up_mc.onPress;
   delete _root.Voi_All_Mc.lst_ctrl_mc.lst_up_mc.onRelease;
   delete _root.Voi_All_Mc.lst_ctrl_mc.lst_up_mc.onReleaseOutside;
   delete _root.Voi_All_Mc.lst_ctrl_mc.lst_dwn_mc.onPress;
   delete _root.Voi_All_Mc.lst_ctrl_mc.lst_dwn_mc.onRelease;
   delete _root.Voi_All_Mc.lst_ctrl_mc.lst_dwn_mc.onReleaseOutside;
   delete _root.Voi_All_Mc.lst_ctrl_mc.Pat_SclBase_Mc.onPress;
   delete _root.Voi_All_Mc.lst_ctrl_mc.ScrollBar_Mc.onPress;
   delete _root.Voi_All_Mc.btn_ope_mc.onPress;
   delete _root.Voi_All_Mc.btn_ope_mc.onRelease;
   delete _root.Voi_All_Mc.btn_ope_mc.onReleaseOutside;
   delete _root.Voi_All_Mc.btn_src_mc.onPress;
   delete _root.Voi_All_Mc.btn_src_mc.onRelease;
   delete _root.Voi_All_Mc.btn_src_mc.onReleaseOutside;
   delete _root.Voi_All_Mc.btn_phone_mc.onPress;
   delete _root.Voi_All_Mc.btn_phone_mc.onRelease;
   delete _root.Voi_All_Mc.btn_phone_mc.onReleaseOutside;
   delete _root.Voi_All_Mc.btn_nav_mc.onPress;
   delete _root.Voi_All_Mc.btn_nav_mc.onRelease;
   delete _root.Voi_All_Mc.btn_nav_mc.onReleaseOutside;
}
function fc_com_VoiRecLstCtrlSetHdlr()
{
   _root.Voi_All_Mc.lst_up_mc.onPress = fc_btn_VoiRecLstUpPressHdlr;
   _root.Voi_All_Mc.lst_up_mc.onRelease = _root.Voi_All_Mc.lst_up_mc.onReleaseOutside = fc_btn_VoiRecLstUpReleaseHdlr;
   _root.Voi_All_Mc.lst_dwn_mc.onPress = fc_btn_VoiRecLstDnPressHdlr;
   _root.Voi_All_Mc.lst_dwn_mc.onRelease = _root.Voi_All_Mc.lst_dwn_mc.onReleaseOutside = fc_btn_VoiRecLstDnReleaseHdlr;
   _root.Voi_All_Mc.Pat_SclBase_Mc.onPress = fc_btn_VoiRevHelpSbrPressHdlr;
   _root.Voi_All_Mc.ScrollBar_Mc.onPress = fc_btn_NonPressHdlr;
}
function fc_com_VoiRecLstCtrlDelHdlr()
{
   delete _root.Voi_All_Mc.lst_up_mc.onPress;
   delete _root.Voi_All_Mc.lst_up_mc.onRelease;
   delete _root.Voi_All_Mc.lst_up_mc.onReleaseOutside;
   delete _root.Voi_All_Mc.lst_dwn_mc.onPress;
   delete _root.Voi_All_Mc.lst_dwn_mc.onRelease;
   delete _root.Voi_All_Mc.lst_dwn_mc.onReleaseOutside;
   delete _root.Voi_All_Mc.ScrollBar_Mc.onPress;
   delete _root.Voi_All_Mc.Pat_SclBase_Mc.onPress;
}
function fc_com_VoiBtnSetHdl(VdtMode)
{
   switch(VdtMode)
   {
      case M_VDT_MOD_OFF:
         fc_com_VoiRecComSetHdlr();
         fc_com_VoiRecTimSetHdlr();
         return;
      case M_VDT_MOD_HELP:
         fc_com_VoiRecComSetHdlr();
         fc_com_VoiRecTimSetHdlr();
         fc_com_VoiRecChgSetHdlr();
         fc_com_VoiRecHelpSetHdlr();
         return;
      case M_VDT_MOD_SART:
         fc_com_VoiRecComSetHdlr();
         return;
      case M_VDT_MOD_SALB:
         fc_com_VoiRecComSetHdlr();
         return;
      case M_VDT_MOD_SGNR:
         fc_com_VoiRecComSetHdlr();
         return;
      case M_VDT_MOD_SPLY:
         fc_com_VoiRecComSetHdlr();
         return;
      case M_VDT_MOD_SFLD:
         fc_com_VoiRecComSetHdlr();
         return;
      case M_VDT_MOD_PHONE:
         fc_com_VoiRecComSetHdlr();
         return;
      case M_VDT_MOD_NSEL:
         fc_com_VoiRecComSetHdlr();
         return;
      case M_VDT_MOD_CALL:
         fc_com_VoiRecComSetHdlr();
         return;
      case M_VDT_MOD_HSEL:
         fc_com_VoiRecComSetHdlr();
         return;
      case M_VDT_MOD_DIAL:
         fc_com_VoiRecComSetHdlr();
         return;
      case M_VDT_MOD_SDIAL:
         fc_com_VoiRecComSetHdlr();
         fc_com_VoiRecChgSetHdlr();
         fc_com_VoiRecLstCtrlSetHdlr();
         return;
      case M_VDT_MOD_HSTINC:
         fc_com_VoiRecComSetHdlr();
         fc_com_VoiRecChgSetHdlr();
         fc_com_VoiRecLstCtrlSetHdlr();
         return;
      case M_VDT_MOD_HSTOUT:
         fc_com_VoiRecComSetHdlr();
         fc_com_VoiRecChgSetHdlr();
         fc_com_VoiRecLstCtrlSetHdlr();
         return;
      default:
         return;
   }
}
function fc_com_VoiBtnDelHdl(VdtMode)
{
   switch(VdtMode)
   {
      case M_VDT_MOD_OFF:
         fc_com_VoiRecComDelHdlr();
         fc_com_VoiRecTimDelHdlr();
         return;
      case M_VDT_MOD_HELP:
         fc_com_VoiRecComDelHdlr();
         fc_com_VoiRecTimDelHdlr();
         fc_com_VoiRecChgDelHdlr();
         fc_com_VoiRecHelpDelHdlr();
         return;
      case M_VDT_MOD_SART:
         fc_com_VoiRecComDelHdlr();
         return;
      case M_VDT_MOD_SALB:
         fc_com_VoiRecComDelHdlr();
         return;
      case M_VDT_MOD_SGNR:
         fc_com_VoiRecComDelHdlr();
         return;
      case M_VDT_MOD_SPLY:
         fc_com_VoiRecComDelHdlr();
         return;
      case M_VDT_MOD_SFLD:
         fc_com_VoiRecComDelHdlr();
         return;
      case M_VDT_MOD_PHONE:
         fc_com_VoiRecComDelHdlr();
         return;
      case M_VDT_MOD_NSEL:
         fc_com_VoiRecComDelHdlr();
         return;
      case M_VDT_MOD_CALL:
         fc_com_VoiRecComDelHdlr();
         return;
      case M_VDT_MOD_HSEL:
         fc_com_VoiRecComDelHdlr();
         return;
      case M_VDT_MOD_DIAL:
         fc_com_VoiRecComDelHdlr();
         return;
      case M_VDT_MOD_SDIAL:
         fc_com_VoiRecComDelHdlr();
         fc_com_VoiRecChgDelHdlr();
         fc_com_VoiRecLstCtrlDelHdlr();
         return;
      case M_VDT_MOD_HSTINC:
         fc_com_VoiRecComDelHdlr();
         fc_com_VoiRecChgDelHdlr();
         fc_com_VoiRecLstCtrlDelHdlr();
         return;
      case M_VDT_MOD_HSTOUT:
         fc_com_VoiRecComDelHdlr();
         fc_com_VoiRecChgDelHdlr();
         fc_com_VoiRecLstCtrlDelHdlr();
         return;
      default:
         return;
   }
}
function fc_com_VoiUpdSts(VdtMode)
{
   switch(VdtMode)
   {
      case M_VDT_MOD_OFF:
         fc_mcp_VoiRecMainmenuUpdate();
         break;
      case M_VDT_MOD_HELP:
         fc_mcp_VoiRecHelpUpdate();
         break;
      case M_VDT_MOD_SART:
         fc_mcp_VoiRecSchArtistUpdate();
         break;
      case M_VDT_MOD_SALB:
         fc_mcp_VoiRecSchAlbumUpdate();
         break;
      case M_VDT_MOD_SGNR:
         fc_mcp_VoiRecSchGenreUpdate();
         break;
      case M_VDT_MOD_SPLY:
         fc_mcp_VoiRecSchPlyLstUpdate();
         break;
      case M_VDT_MOD_SFLD:
         fc_mcp_VoiRecSchFolderUpdate();
         break;
      case M_VDT_MOD_PHONE:
         fc_mcp_VoiRecPhoneMenuUpdate();
         break;
      case M_VDT_MOD_NSEL:
         fc_mcp_VoiRecLocChoiceUpdate();
         break;
      case M_VDT_MOD_CALL:
         fc_mcp_VoiRecCallingUpdate();
         break;
      case M_VDT_MOD_HSEL:
         fc_mcp_VoiRecLstChoiceUpdate();
         break;
      case M_VDT_MOD_SDIAL:
         fc_mcp_VoiRecSpeedDialUpdate();
         break;
      case M_VDT_MOD_HSTINC:
         fc_mcp_VoiRecHisInCallUpdate();
         break;
      case M_VDT_MOD_HSTOUT:
         fc_mcp_VoiRecHisOutCallUpdate();
         break;
      case M_VDT_MOD_DIAL:
         fc_mcp_VoiRecDialUpdate();
   }
   if(_root.tb_com_Msg[N_MSGMOD_SAV] == MSG_MCTYP_VOI)
   {
      _root.Voi_All_Mc.Pat_Voi_Icon_mc.gotoAndStop(2);
   }
   else
   {
      _root.Voi_All_Mc.Pat_Voi_Icon_mc.gotoAndStop(1);
   }
}
function fc_mcp_VoiRecMainmenuUpdate()
{
   fc_mcp_VoiRecBtnTextUpdate();
   fc_mcp_VoiRecMainmenuUpdStsStr();
}
function fc_mcp_VoiRecHelpUpdate()
{
   fc_mcp_VoiRecBtnTextUpdate();
   if(Number(bf_sts_Voi.STUP_VOIREC_STS_HELPLST1STS) == DRW_STSATR_CLR)
   {
      _root.Voi_All_Mc.lst_ctrl_mc.lst1_mc.gotoAndStop(N_OBFRAME);
   }
   else
   {
      _root.Voi_All_Mc.lst_ctrl_mc.lst1_mc.gotoAndStop(N_NDFRAME);
   }
   if(Number(bf_sts_Voi.STUP_VOIREC_STS_HELPLST2STS) == DRW_STSATR_CLR)
   {
      _root.Voi_All_Mc.lst_ctrl_mc.lst2_mc.gotoAndStop(N_OBFRAME);
   }
   else
   {
      _root.Voi_All_Mc.lst_ctrl_mc.lst2_mc.gotoAndStop(N_NDFRAME);
   }
   if(Number(bf_sts_Voi.STUP_VOIREC_STS_HELPLST3STS) == DRW_STSATR_CLR)
   {
      _root.Voi_All_Mc.lst_ctrl_mc.lst3_mc.gotoAndStop(N_OBFRAME);
   }
   else
   {
      _root.Voi_All_Mc.lst_ctrl_mc.lst3_mc.gotoAndStop(N_NDFRAME);
   }
   if(Number(bf_sts_Voi.STUP_VOIREC_STS_HELPLST4STS) == DRW_STSATR_CLR)
   {
      _root.Voi_All_Mc.lst_ctrl_mc.lst4_mc.gotoAndStop(N_OBFRAME);
   }
   else
   {
      _root.Voi_All_Mc.lst_ctrl_mc.lst4_mc.gotoAndStop(N_NDFRAME);
   }
   if(Number(bf_sts_Voi.STUP_VOIREC_STS_HELPLST5STS) == DRW_STSATR_CLR)
   {
      _root.Voi_All_Mc.lst_ctrl_mc.lst5_mc.gotoAndStop(N_OBFRAME);
   }
   else
   {
      _root.Voi_All_Mc.lst_ctrl_mc.lst5_mc.gotoAndStop(N_NDFRAME);
   }
   if(Number(bf_sts_Voi.STUP_VOIREC_STS_HELPLST6STS) == DRW_STSATR_CLR)
   {
      _root.Voi_All_Mc.lst_ctrl_mc.lst6_mc.gotoAndStop(N_OBFRAME);
   }
   else
   {
      _root.Voi_All_Mc.lst_ctrl_mc.lst6_mc.gotoAndStop(N_NDFRAME);
   }
   if(bf_sts_Voi.STUP_VOIREC_STS_HELPLST1STR == "******")
   {
      _root.Voi_All_Mc.lst_ctrl_mc.lst1_mc.lst_text.text = "";
      _root.Voi_All_Mc.lst_ctrl_mc.lst1_mc.Preset_Number_Mc.gotoAndStop(2);
   }
   else
   {
      _root.Voi_All_Mc.lst_ctrl_mc.lst1_mc.lst_text.text = bf_sts_Voi.STUP_VOIREC_STS_HELPLST1STR;
      _root.Voi_All_Mc.lst_ctrl_mc.lst1_mc.Preset_Number_Mc.gotoAndStop(1);
   }
   if(bf_sts_Voi.STUP_VOIREC_STS_HELPLST2STR == "******")
   {
      _root.Voi_All_Mc.lst_ctrl_mc.lst2_mc.lst_text.text = "";
      _root.Voi_All_Mc.lst_ctrl_mc.lst2_mc.Preset_Number_Mc.gotoAndStop(2);
   }
   else
   {
      _root.Voi_All_Mc.lst_ctrl_mc.lst2_mc.lst_text.text = bf_sts_Voi.STUP_VOIREC_STS_HELPLST2STR;
      _root.Voi_All_Mc.lst_ctrl_mc.lst2_mc.Preset_Number_Mc.gotoAndStop(1);
   }
   if(bf_sts_Voi.STUP_VOIREC_STS_HELPLST3STR == "******")
   {
      _root.Voi_All_Mc.lst_ctrl_mc.lst3_mc.lst_text.text = "";
      _root.Voi_All_Mc.lst_ctrl_mc.lst3_mc.Preset_Number_Mc.gotoAndStop(2);
   }
   else
   {
      _root.Voi_All_Mc.lst_ctrl_mc.lst3_mc.lst_text.text = bf_sts_Voi.STUP_VOIREC_STS_HELPLST3STR;
      _root.Voi_All_Mc.lst_ctrl_mc.lst3_mc.Preset_Number_Mc.gotoAndStop(1);
   }
   if(bf_sts_Voi.STUP_VOIREC_STS_HELPLST4STR == "******")
   {
      _root.Voi_All_Mc.lst_ctrl_mc.lst4_mc.lst_text.text = "";
      _root.Voi_All_Mc.lst_ctrl_mc.lst4_mc.Preset_Number_Mc.gotoAndStop(2);
   }
   else
   {
      _root.Voi_All_Mc.lst_ctrl_mc.lst4_mc.lst_text.text = bf_sts_Voi.STUP_VOIREC_STS_HELPLST4STR;
      _root.Voi_All_Mc.lst_ctrl_mc.lst4_mc.Preset_Number_Mc.gotoAndStop(1);
   }
   if(bf_sts_Voi.STUP_VOIREC_STS_HELPLST5STR == "******")
   {
      _root.Voi_All_Mc.lst_ctrl_mc.lst5_mc.lst_text.text = "";
      _root.Voi_All_Mc.lst_ctrl_mc.lst5_mc.Preset_Number_Mc.gotoAndStop(2);
   }
   else
   {
      _root.Voi_All_Mc.lst_ctrl_mc.lst5_mc.lst_text.text = bf_sts_Voi.STUP_VOIREC_STS_HELPLST5STR;
      _root.Voi_All_Mc.lst_ctrl_mc.lst5_mc.Preset_Number_Mc.gotoAndStop(1);
   }
   if(bf_sts_Voi.STUP_VOIREC_STS_HELPLST6STR == "******")
   {
      _root.Voi_All_Mc.lst_ctrl_mc.lst6_mc.lst_text.text = "";
      _root.Voi_All_Mc.lst_ctrl_mc.lst6_mc.Preset_Number_Mc.gotoAndStop(2);
   }
   else
   {
      _root.Voi_All_Mc.lst_ctrl_mc.lst6_mc.lst_text.text = bf_sts_Voi.STUP_VOIREC_STS_HELPLST6STR;
      _root.Voi_All_Mc.lst_ctrl_mc.lst6_mc.Preset_Number_Mc.gotoAndStop(1);
   }
   _root.Voi_All_Mc.Pat_SclBase_Mc.gotoAndStop(1);
   if(Number(bf_sts_Voi.STUP_VOIREC_STS_LSTSIZ) == 0)
   {
      _root.Voi_All_Mc.lst_ctrl_mc.ScrollBar_Mc._height = 0;
   }
   else
   {
      _root.Voi_All_Mc.lst_ctrl_mc.ScrollBar_Mc._y = 42 + Number(bf_sts_Voi.STUP_VOIREC_STS_LSTOFS);
      _root.Voi_All_Mc.lst_ctrl_mc.ScrollBar_Mc._height = Number(bf_sts_Voi.STUP_VOIREC_STS_LSTSIZ);
   }
   fc_mcp_VoiRecHelpUpdStsStr();
}
function fc_mcp_VoiRecSchArtistUpdate()
{
   fc_mcp_VoiRecBtnTextUpdate();
   _root.Voi_All_Mc.lst_name_mc.gotoAndStop(N_OBFRAME);
   fc_mcp_VoiRecSchArtistUpdStsStr();
}
function fc_mcp_VoiRecSchAlbumUpdate()
{
   fc_mcp_VoiRecBtnTextUpdate();
   _root.Voi_All_Mc.lst_name_mc.gotoAndStop(N_OBFRAME);
   fc_mcp_VoiRecSchFolderUpdStsStr();
}
function fc_mcp_VoiRecSchGenreUpdate()
{
   fc_mcp_VoiRecBtnTextUpdate();
   _root.Voi_All_Mc.lst_name_mc.gotoAndStop(N_OBFRAME);
   fc_mcp_VoiRecSchGenreUpdStsStr();
}
function fc_mcp_VoiRecSchPlyLstUpdate()
{
   fc_mcp_VoiRecBtnTextUpdate();
   _root.Voi_All_Mc.lst_name_mc.gotoAndStop(N_OBFRAME);
   fc_mcp_VoiRecSchPlyLstUpdStsStr();
}
function fc_mcp_VoiRecSchFolderUpdate()
{
   fc_mcp_VoiRecBtnTextUpdate();
   _root.Voi_All_Mc.lst_name_mc.gotoAndStop(N_OBFRAME);
   fc_mcp_VoiRecSchFolderUpdStsStr();
}
function fc_mcp_VoiRecPhoneMenuUpdate()
{
   fc_mcp_VoiRecBtnTextUpdate();
   _root.Voi_All_Mc.title_txt.text = bf_sts_Voi.STUP_VOIREC_STR_PHMNTITLE;
   arr_handsfree_sts[0] = Number(_root.bf_sts_Voi.STUP_VOIREC_STS_PHOMENULST1STS);
   arr_handsfree_sts[1] = Number(_root.bf_sts_Voi.STUP_VOIREC_STS_PHOMENULST2STS);
   arr_handsfree_sts[2] = Number(_root.bf_sts_Voi.STUP_VOIREC_STS_PHOMENULST3STS);
   arr_handsfree_sts[3] = Number(_root.bf_sts_Voi.STUP_VOIREC_STS_PHOMENULST4STS);
   arr_handsfree_sts[4] = Number(_root.bf_sts_Voi.STUP_VOIREC_STS_PHOMENULST5STS);
   arr_handsfree_sts[5] = Number(_root.bf_sts_Voi.STUP_VOIREC_STS_PHOMENULST6STS);
   arr_handsfree_lstmc[0] = _root.Voi_All_Mc.lst1_mc;
   arr_handsfree_lstmc[1] = _root.Voi_All_Mc.lst2_mc;
   arr_handsfree_lstmc[2] = _root.Voi_All_Mc.lst3_mc;
   arr_handsfree_lstmc[3] = _root.Voi_All_Mc.lst4_mc;
   arr_handsfree_lstmc[4] = _root.Voi_All_Mc.lst5_mc;
   arr_handsfree_lstmc[5] = _root.Voi_All_Mc.lst6_mc;
   var _loc5_ = new Array(bf_sts_Voi.STUP_VOIREC_STR_PHOMENULST1,bf_sts_Voi.STUP_VOIREC_STR_PHOMENULST2,bf_sts_Voi.STUP_VOIREC_STR_PHOMENULST3,bf_sts_Voi.STUP_VOIREC_STR_PHOMENULST4,bf_sts_Voi.STUP_VOIREC_STR_PHOMENULST5,bf_sts_Voi.STUP_VOIREC_STR_PHOMENULST6);
   var _loc2_;
   var _loc3_ = 0;
   _loc2_ = 0;
   while(_loc2_ < 6)
   {
      if(arr_handsfree_sts[_loc2_] == DRW_STSATR_OFF)
      {
         arr_handsfree_lstmc[_loc3_].gotoAndStop(N_OBFRAME);
         arr_handsfree_lstmc[_loc3_].lst_text.text = _loc5_[_loc2_];
         _loc3_ = _loc3_ + 1;
      }
      _loc2_ = _loc2_ + 1;
   }
   var _loc4_;
   _loc4_ = 6 - _loc3_;
   while(_loc4_ > 0)
   {
      arr_handsfree_lstmc[6 - _loc4_].gotoAndStop(1);
      _loc4_ = _loc4_ - 1;
   }
}
function fc_mcp_VoiRecLocChoiceUpdate()
{
   fc_mcp_VoiRecBtnTextUpdate();
   _root.Voi_All_Mc.name_text.text = bf_sts_Voi.STUP_VOIREC_STR_LCTCHCNAME + " " + bf_sts_Voi.STUP_VOIREC_STS_LCTCHCNAME;
   arr_locachoice_sts[0] = bf_sts_Voi.STUP_VOIREC_STS_LCTCHCLST1STS;
   arr_locachoice_sts[1] = bf_sts_Voi.STUP_VOIREC_STS_LCTCHCLST2STS;
   arr_locachoice_sts[2] = bf_sts_Voi.STUP_VOIREC_STS_LCTCHCLST3STS;
   arr_locachoice_sts[3] = bf_sts_Voi.STUP_VOIREC_STS_LCTCHCLST4STS;
   arr_locachoice_lstmc[0] = _root.Voi_All_Mc.LClst1_mc;
   arr_locachoice_lstmc[1] = _root.Voi_All_Mc.LClst2_mc;
   arr_locachoice_lstmc[2] = _root.Voi_All_Mc.LClst3_mc;
   arr_locachoice_lstmc[3] = _root.Voi_All_Mc.LClst4_mc;
   arr_locachoice_basemc[0] = _root.Voi_All_Mc.locationlst1_mc;
   arr_locachoice_basemc[1] = _root.Voi_All_Mc.locationlst2_mc;
   arr_locachoice_basemc[2] = _root.Voi_All_Mc.locationlst3_mc;
   arr_locachoice_basemc[3] = _root.Voi_All_Mc.locationlst4_mc;
   arr_locachoice_basetext[0] = bf_sts_Voi.STUP_VOIREC_STS_LCTCHCLST1VAL;
   arr_locachoice_basetext[1] = bf_sts_Voi.STUP_VOIREC_STS_LCTCHCLST2VAL;
   arr_locachoice_basetext[2] = bf_sts_Voi.STUP_VOIREC_STS_LCTCHCLST3VAL;
   arr_locachoice_basetext[3] = bf_sts_Voi.STUP_VOIREC_STS_LCTCHCLST4VAL;
   var _loc3_;
   var _loc2_ = 0;
   _loc3_ = 0;
   while(_loc3_ < 4)
   {
      if(Number(arr_locachoice_sts[_loc3_]) == DRW_STSATR_OFF)
      {
         arr_locachoice_lstmc[_loc2_].gotoAndStop(N_OBFRAME);
         arr_locachoice_basemc[_loc2_].gotoAndStop(N_OBFRAME);
         arr_locachoice_basemc[_loc2_].lst_text.text = arr_locachoice_basetext[_loc3_];
         _loc2_ = _loc2_ + 1;
      }
      else
      {
         arr_locachoice_lstmc[_loc2_].gotoAndStop(1);
         arr_locachoice_basemc[_loc2_].gotoAndStop(1);
      }
      _loc3_ = _loc3_ + 1;
   }
   fc_mcp_VoiRecLocChoiceUpdStsStr();
}
function fc_mcp_VoiRecCallingUpdate()
{
   fc_mcp_VoiRecBtnTextUpdate();
   _root.Voi_All_Mc.callname_text.text = bf_sts_Voi.STUP_VOIREC_STR_CALLNAMETXT + " " + bf_sts_Voi.STUP_VOIREC_STS_CALLNAME;
   _root.Voi_All_Mc.callhome_text.text = bf_sts_Voi.STUP_VOIREC_STS_LOCATION + " " + bf_sts_Voi.STUP_VOIREC_STS_LOCATIONNUM;
   _root.Voi_All_Mc.callComand1_mc.gotoAndStop(N_OBFRAME);
   _root.Voi_All_Mc.callComand2_mc.gotoAndStop(N_OBFRAME);
   fc_mcp_VoiRecCallingUpdStsStr();
}
function fc_mcp_VoiRecLstChoiceUpdate()
{
   fc_mcp_VoiRecBtnTextUpdate();
   if(Number(bf_sts_Voi.STUP_VOIREC_STS_LSTCHCLST1STS) == DRW_STSATR_OFF)
   {
      _root.Voi_All_Mc.numlst1_mc.gotoAndStop(N_OBFRAME);
      _root.Voi_All_Mc.lstchoicebase1_mc.gotoAndStop(N_OBFRAME);
   }
   else
   {
      _root.Voi_All_Mc.numlst1_mc.gotoAndStop(1);
      _root.Voi_All_Mc.lstchoicebase1_mc.gotoAndStop(1);
   }
   if(Number(bf_sts_Voi.STUP_VOIREC_STS_LSTCHCLST2STS) == DRW_STSATR_OFF)
   {
      _root.Voi_All_Mc.numlst2_mc.gotoAndStop(N_OBFRAME);
      _root.Voi_All_Mc.lstchoicebase2_mc.gotoAndStop(N_OBFRAME);
   }
   else
   {
      _root.Voi_All_Mc.numlst2_mc.gotoAndStop(1);
      _root.Voi_All_Mc.lstchoicebase2_mc.gotoAndStop(1);
   }
   if(Number(bf_sts_Voi.STUP_VOIREC_STS_LSTCHCLST3STS) == DRW_STSATR_OFF)
   {
      _root.Voi_All_Mc.numlst3_mc.gotoAndStop(N_OBFRAME);
      _root.Voi_All_Mc.lstchoicebase3_mc.gotoAndStop(N_OBFRAME);
   }
   else
   {
      _root.Voi_All_Mc.numlst3_mc.gotoAndStop(1);
      _root.Voi_All_Mc.lstchoicebase3_mc.gotoAndStop(1);
   }
   _root.Voi_All_Mc.lstchoicebase1_mc.name_text.text = bf_sts_Voi.STUP_VOIREC_STS_LSTCHCLST1NAME;
   _root.Voi_All_Mc.lstchoicebase2_mc.name_text.text = bf_sts_Voi.STUP_VOIREC_STS_LSTCHCLST2NAME;
   _root.Voi_All_Mc.lstchoicebase3_mc.name_text.text = bf_sts_Voi.STUP_VOIREC_STS_LSTCHCLST3NAME;
   _root.Voi_All_Mc.lstchoicebase1_mc.num_text.text = bf_sts_Voi.STUP_VOIREC_STS_LSTCHCLST1L + " : " + bf_sts_Voi.STUP_VOIREC_STS_LSTCHCLST1R;
   _root.Voi_All_Mc.lstchoicebase2_mc.num_text.text = bf_sts_Voi.STUP_VOIREC_STS_LSTCHCLST2L + " : " + bf_sts_Voi.STUP_VOIREC_STS_LSTCHCLST2R;
   _root.Voi_All_Mc.lstchoicebase3_mc.num_text.text = bf_sts_Voi.STUP_VOIREC_STS_LSTCHCLST3L + " : " + bf_sts_Voi.STUP_VOIREC_STS_LSTCHCLST3R;
   _root.Voi_All_Mc.numlst1_mc.lst_text.text = "1";
   _root.Voi_All_Mc.numlst2_mc.lst_text.text = "2";
   _root.Voi_All_Mc.numlst3_mc.lst_text.text = "3";
   fc_mcp_VoiRecLstChoiceUpdStsStr();
}
function fc_mcp_VoiRecSpeedDialUpdate()
{
   fc_mcp_VoiRecBtnTextUpdate();
   if(Number(bf_sts_Voi.STUP_VOIREC_STS_SPDDIALLST1STS) == DRW_STSATR_OFF)
   {
      _root.Voi_All_Mc.SDlst1_mc.gotoAndStop(N_OBFRAME);
      _root.Voi_All_Mc.base1_mc.gotoAndStop(N_OBFRAME);
      _root.Voi_All_Mc.base1_mc.ttext._width = 223;
   }
   else
   {
      _root.Voi_All_Mc.SDlst1_mc.gotoAndStop(N_NDFRAME);
      _root.Voi_All_Mc.base1_mc.gotoAndStop(N_NDFRAME);
   }
   if(Number(bf_sts_Voi.STUP_VOIREC_STS_SPDDIALLST2STS) == DRW_STSATR_OFF)
   {
      _root.Voi_All_Mc.SDlst2_mc.gotoAndStop(N_OBFRAME);
      _root.Voi_All_Mc.base2_mc.gotoAndStop(N_OBFRAME);
      _root.Voi_All_Mc.base2_mc.ttext._width = 223;
   }
   else
   {
      _root.Voi_All_Mc.SDlst2_mc.gotoAndStop(N_NDFRAME);
      _root.Voi_All_Mc.base2_mc.gotoAndStop(N_NDFRAME);
   }
   if(Number(bf_sts_Voi.STUP_VOIREC_STS_SPDDIALLST3STS) == DRW_STSATR_OFF)
   {
      _root.Voi_All_Mc.SDlst3_mc.gotoAndStop(N_OBFRAME);
      _root.Voi_All_Mc.base3_mc.gotoAndStop(N_OBFRAME);
      _root.Voi_All_Mc.base3_mc.ttext._width = 223;
   }
   else
   {
      _root.Voi_All_Mc.SDlst3_mc.gotoAndStop(N_NDFRAME);
      _root.Voi_All_Mc.base3_mc.gotoAndStop(N_NDFRAME);
   }
   if(Number(bf_sts_Voi.STUP_VOIREC_STS_SPDDIALLST4STS) == DRW_STSATR_OFF)
   {
      _root.Voi_All_Mc.SDlst4_mc.gotoAndStop(N_OBFRAME);
      _root.Voi_All_Mc.base4_mc.gotoAndStop(N_OBFRAME);
      _root.Voi_All_Mc.base4_mc.ttext._width = 223;
   }
   else
   {
      _root.Voi_All_Mc.SDlst4_mc.gotoAndStop(N_NDFRAME);
      _root.Voi_All_Mc.base4_mc.gotoAndStop(N_NDFRAME);
   }
   if(Number(bf_sts_Voi.STUP_VOIREC_STS_SPDDIALLST5STS) == DRW_STSATR_OFF)
   {
      _root.Voi_All_Mc.SDlst5_mc.gotoAndStop(N_OBFRAME);
      _root.Voi_All_Mc.base5_mc.gotoAndStop(N_OBFRAME);
      _root.Voi_All_Mc.base5_mc.ttext._width = 223;
   }
   else
   {
      _root.Voi_All_Mc.SDlst5_mc.gotoAndStop(N_NDFRAME);
      _root.Voi_All_Mc.base5_mc.gotoAndStop(N_NDFRAME);
   }
   _root.Voi_All_Mc.SDlst1_mc.lst_text.text = bf_sts_Voi.STUP_VOIREC_STS_SPDDIALLSTNO1;
   _root.Voi_All_Mc.SDlst2_mc.lst_text.text = bf_sts_Voi.STUP_VOIREC_STS_SPDDIALLSTNO2;
   _root.Voi_All_Mc.SDlst3_mc.lst_text.text = bf_sts_Voi.STUP_VOIREC_STS_SPDDIALLSTNO3;
   _root.Voi_All_Mc.SDlst4_mc.lst_text.text = bf_sts_Voi.STUP_VOIREC_STS_SPDDIALLSTNO4;
   _root.Voi_All_Mc.SDlst5_mc.lst_text.text = bf_sts_Voi.STUP_VOIREC_STS_SPDDIALLSTNO5;
   _root.Voi_All_Mc.base1_mc.ttext.text = bf_sts_Voi.STUP_VOIREC_STS_SPDDIALLST1;
   _root.Voi_All_Mc.base2_mc.ttext.text = bf_sts_Voi.STUP_VOIREC_STS_SPDDIALLST2;
   _root.Voi_All_Mc.base3_mc.ttext.text = bf_sts_Voi.STUP_VOIREC_STS_SPDDIALLST3;
   _root.Voi_All_Mc.base4_mc.ttext.text = bf_sts_Voi.STUP_VOIREC_STS_SPDDIALLST4;
   _root.Voi_All_Mc.base5_mc.ttext.text = bf_sts_Voi.STUP_VOIREC_STS_SPDDIALLST5;
   _root.Voi_All_Mc.Pat_SclBase_Mc.gotoAndStop(1);
   if(Number(bf_sts_Voi.STUP_VOIREC_STS_LSTSIZ) == 0)
   {
      _root.Voi_All_Mc.ScrollBar_Mc._height = 0;
   }
   else
   {
      _root.Voi_All_Mc.ScrollBar_Mc._y = 95 + Number(bf_sts_Voi.STUP_VOIREC_STS_LSTOFS);
      _root.Voi_All_Mc.ScrollBar_Mc._height = Number(bf_sts_Voi.STUP_VOIREC_STS_LSTSIZ);
   }
   fc_mcp_VoiRecSpeedDialUpdStsStr();
}
function fc_mcp_VoiRecHisInCallUpdate()
{
   fc_mcp_VoiRecBtnTextUpdate();
   if(DRW_STSATR_OFF == Number(bf_sts_Voi.STUP_VOIREC_STS_HISGOINGSTS))
   {
      _root.Voi_All_Mc.InOutChange_mc.gotoAndStop(N_OBFRAME);
   }
   else
   {
      _root.Voi_All_Mc.InOutChange_mc.gotoAndStop(N_NDFRAME);
   }
   if(Number(bf_sts_Voi.STUP_VOIREC_STS_HISLST1STS) == DRW_STSATR_OFF)
   {
      _root.Voi_All_Mc.historyLst1_mc.gotoAndStop(N_OBFRAME);
      _root.Voi_All_Mc.base1_mc.gotoAndStop(N_OBFRAME);
   }
   else
   {
      _root.Voi_All_Mc.historyLst1_mc.gotoAndStop(N_NDFRAME);
      _root.Voi_All_Mc.base1_mc.gotoAndStop(N_NDFRAME);
   }
   if(Number(bf_sts_Voi.STUP_VOIREC_STS_HISLST2STS) == DRW_STSATR_OFF)
   {
      _root.Voi_All_Mc.historyLst2_mc.gotoAndStop(N_OBFRAME);
      _root.Voi_All_Mc.base2_mc.gotoAndStop(N_OBFRAME);
   }
   else
   {
      _root.Voi_All_Mc.historyLst2_mc.gotoAndStop(N_NDFRAME);
      _root.Voi_All_Mc.base2_mc.gotoAndStop(N_NDFRAME);
   }
   if(Number(bf_sts_Voi.STUP_VOIREC_STS_HISLST3STS) == DRW_STSATR_OFF)
   {
      _root.Voi_All_Mc.historyLst3_mc.gotoAndStop(N_OBFRAME);
      _root.Voi_All_Mc.base3_mc.gotoAndStop(N_OBFRAME);
   }
   else
   {
      _root.Voi_All_Mc.historyLst3_mc.gotoAndStop(N_NDFRAME);
      _root.Voi_All_Mc.base3_mc.gotoAndStop(N_NDFRAME);
   }
   if(Number(bf_sts_Voi.STUP_VOIREC_STS_HISLST4STS) == DRW_STSATR_OFF)
   {
      _root.Voi_All_Mc.historyLst4_mc.gotoAndStop(N_OBFRAME);
      _root.Voi_All_Mc.base4_mc.gotoAndStop(N_OBFRAME);
   }
   else
   {
      _root.Voi_All_Mc.historyLst4_mc.gotoAndStop(N_NDFRAME);
      _root.Voi_All_Mc.base4_mc.gotoAndStop(N_NDFRAME);
   }
   if(Number(bf_sts_Voi.STUP_VOIREC_STS_HISLST5STS) == DRW_STSATR_OFF)
   {
      _root.Voi_All_Mc.historyLst5_mc.gotoAndStop(N_OBFRAME);
      _root.Voi_All_Mc.base5_mc.gotoAndStop(N_OBFRAME);
   }
   else
   {
      _root.Voi_All_Mc.historyLst5_mc.gotoAndStop(N_NDFRAME);
      _root.Voi_All_Mc.base5_mc.gotoAndStop(N_NDFRAME);
   }
   if(Number(bf_sts_Voi.STUP_VOIREC_STS_HISLST1ICON) == DRW_STSATR_OFF)
   {
      _root.Voi_All_Mc.MissedCall1_mc.gotoAndStop(N_OBFRAME);
      _root.Voi_All_Mc.base1_mc.ttext._width = 185;
   }
   else
   {
      _root.Voi_All_Mc.MissedCall1_mc.gotoAndStop(N_NDFRAME);
      _root.Voi_All_Mc.base1_mc.ttext._width = 223;
   }
   if(Number(bf_sts_Voi.STUP_VOIREC_STS_HISLST2ICON) == DRW_STSATR_OFF)
   {
      _root.Voi_All_Mc.MissedCall2_mc.gotoAndStop(N_OBFRAME);
      _root.Voi_All_Mc.base2_mc.ttext._width = 185;
   }
   else
   {
      _root.Voi_All_Mc.MissedCall2_mc.gotoAndStop(N_NDFRAME);
      _root.Voi_All_Mc.base2_mc.ttext._width = 223;
   }
   if(Number(bf_sts_Voi.STUP_VOIREC_STS_HISLST3ICON) == DRW_STSATR_OFF)
   {
      _root.Voi_All_Mc.MissedCall3_mc.gotoAndStop(N_OBFRAME);
      _root.Voi_All_Mc.base3_mc.ttext._width = 185;
   }
   else
   {
      _root.Voi_All_Mc.MissedCall3_mc.gotoAndStop(N_NDFRAME);
      _root.Voi_All_Mc.base3_mc.ttext._width = 223;
   }
   if(Number(bf_sts_Voi.STUP_VOIREC_STS_HISLST4ICON) == DRW_STSATR_OFF)
   {
      _root.Voi_All_Mc.MissedCall4_mc.gotoAndStop(N_OBFRAME);
      _root.Voi_All_Mc.base4_mc.ttext._width = 185;
   }
   else
   {
      _root.Voi_All_Mc.MissedCall4_mc.gotoAndStop(N_NDFRAME);
      _root.Voi_All_Mc.base4_mc.ttext._width = 223;
   }
   if(Number(bf_sts_Voi.STUP_VOIREC_STS_HISLST5ICON) == DRW_STSATR_OFF)
   {
      _root.Voi_All_Mc.MissedCall5_mc.gotoAndStop(N_OBFRAME);
      _root.Voi_All_Mc.base5_mc.ttext._width = 185;
   }
   else
   {
      _root.Voi_All_Mc.MissedCall5_mc.gotoAndStop(N_NDFRAME);
      _root.Voi_All_Mc.base5_mc.ttext._width = 223;
   }
   _root.Voi_All_Mc.historyLst1_mc.lst_text.text = bf_sts_Voi.STUP_VOIREC_STS_HISLST1VAL;
   _root.Voi_All_Mc.historyLst2_mc.lst_text.text = bf_sts_Voi.STUP_VOIREC_STS_HISLST2VAL;
   _root.Voi_All_Mc.historyLst3_mc.lst_text.text = bf_sts_Voi.STUP_VOIREC_STS_HISLST3VAL;
   _root.Voi_All_Mc.historyLst4_mc.lst_text.text = bf_sts_Voi.STUP_VOIREC_STS_HISLST4VAL;
   _root.Voi_All_Mc.historyLst5_mc.lst_text.text = bf_sts_Voi.STUP_VOIREC_STS_HISLST5VAL;
   _root.Voi_All_Mc.base1_mc.ttext.text = bf_sts_Voi.STUP_VOIREC_STS_HISLST1;
   _root.Voi_All_Mc.base2_mc.ttext.text = bf_sts_Voi.STUP_VOIREC_STS_HISLST2;
   _root.Voi_All_Mc.base3_mc.ttext.text = bf_sts_Voi.STUP_VOIREC_STS_HISLST3;
   _root.Voi_All_Mc.base4_mc.ttext.text = bf_sts_Voi.STUP_VOIREC_STS_HISLST4;
   _root.Voi_All_Mc.base5_mc.ttext.text = bf_sts_Voi.STUP_VOIREC_STS_HISLST5;
   _root.Voi_All_Mc.Pat_SclBase_Mc.gotoAndStop(1);
   if(Number(bf_sts_Voi.STUP_VOIREC_STS_LSTSIZ) == 0)
   {
      _root.Voi_All_Mc.ScrollBar_Mc._height = 0;
   }
   else
   {
      _root.Voi_All_Mc.ScrollBar_Mc._y = 95 + Number(bf_sts_Voi.STUP_VOIREC_STS_LSTOFS);
      _root.Voi_All_Mc.ScrollBar_Mc._height = Number(bf_sts_Voi.STUP_VOIREC_STS_LSTSIZ);
   }
   fc_mcp_VoiRecHisInCallUpdStsStr();
}
function fc_mcp_VoiRecHisOutCallUpdate()
{
   fc_mcp_VoiRecBtnTextUpdate();
   if(DRW_STSATR_OFF == Number(bf_sts_Voi.STUP_VOIREC_STS_HISGOINGSTS))
   {
      _root.Voi_All_Mc.InOutChange_mc.gotoAndStop(N_OBFRAME);
   }
   else
   {
      _root.Voi_All_Mc.InOutChange_mc.gotoAndStop(N_NDFRAME);
   }
   if(Number(bf_sts_Voi.STUP_VOIREC_STS_HISLST1STS) == DRW_STSATR_OFF)
   {
      _root.Voi_All_Mc.historyLst1_mc.gotoAndStop(N_OBFRAME);
      _root.Voi_All_Mc.base1_mc.gotoAndStop(N_OBFRAME);
      _root.Voi_All_Mc.base1_mc.ttext._width = 223;
   }
   else
   {
      _root.Voi_All_Mc.historyLst1_mc.gotoAndStop(N_NDFRAME);
      _root.Voi_All_Mc.base1_mc.gotoAndStop(N_NDFRAME);
   }
   if(Number(bf_sts_Voi.STUP_VOIREC_STS_HISLST2STS) == DRW_STSATR_OFF)
   {
      _root.Voi_All_Mc.historyLst2_mc.gotoAndStop(N_OBFRAME);
      _root.Voi_All_Mc.base2_mc.gotoAndStop(N_OBFRAME);
      _root.Voi_All_Mc.base2_mc.ttext._width = 223;
   }
   else
   {
      _root.Voi_All_Mc.historyLst2_mc.gotoAndStop(N_NDFRAME);
      _root.Voi_All_Mc.base2_mc.gotoAndStop(N_NDFRAME);
   }
   if(Number(bf_sts_Voi.STUP_VOIREC_STS_HISLST3STS) == DRW_STSATR_OFF)
   {
      _root.Voi_All_Mc.historyLst3_mc.gotoAndStop(N_OBFRAME);
      _root.Voi_All_Mc.base3_mc.gotoAndStop(N_OBFRAME);
      _root.Voi_All_Mc.base3_mc.ttext._width = 223;
   }
   else
   {
      _root.Voi_All_Mc.historyLst3_mc.gotoAndStop(N_NDFRAME);
      _root.Voi_All_Mc.base3_mc.gotoAndStop(N_NDFRAME);
   }
   if(Number(bf_sts_Voi.STUP_VOIREC_STS_HISLST4STS) == DRW_STSATR_OFF)
   {
      _root.Voi_All_Mc.historyLst4_mc.gotoAndStop(N_OBFRAME);
      _root.Voi_All_Mc.base4_mc.gotoAndStop(N_OBFRAME);
      _root.Voi_All_Mc.base4_mc.ttext._width = 223;
   }
   else
   {
      _root.Voi_All_Mc.historyLst4_mc.gotoAndStop(N_NDFRAME);
      _root.Voi_All_Mc.base4_mc.gotoAndStop(N_NDFRAME);
   }
   if(Number(bf_sts_Voi.STUP_VOIREC_STS_HISLST5STS) == DRW_STSATR_OFF)
   {
      _root.Voi_All_Mc.historyLst5_mc.gotoAndStop(N_OBFRAME);
      _root.Voi_All_Mc.base5_mc.gotoAndStop(N_OBFRAME);
      _root.Voi_All_Mc.base5_mc.ttext._width = 223;
   }
   else
   {
      _root.Voi_All_Mc.historyLst5_mc.gotoAndStop(N_NDFRAME);
      _root.Voi_All_Mc.base5_mc.gotoAndStop(N_NDFRAME);
   }
   _root.Voi_All_Mc.historyLst1_mc.lst_text.text = bf_sts_Voi.STUP_VOIREC_STS_HISLST1VAL;
   _root.Voi_All_Mc.historyLst2_mc.lst_text.text = bf_sts_Voi.STUP_VOIREC_STS_HISLST2VAL;
   _root.Voi_All_Mc.historyLst3_mc.lst_text.text = bf_sts_Voi.STUP_VOIREC_STS_HISLST3VAL;
   _root.Voi_All_Mc.historyLst4_mc.lst_text.text = bf_sts_Voi.STUP_VOIREC_STS_HISLST4VAL;
   _root.Voi_All_Mc.historyLst5_mc.lst_text.text = bf_sts_Voi.STUP_VOIREC_STS_HISLST5VAL;
   _root.Voi_All_Mc.base1_mc.ttext.text = bf_sts_Voi.STUP_VOIREC_STS_HISLST1;
   _root.Voi_All_Mc.base2_mc.ttext.text = bf_sts_Voi.STUP_VOIREC_STS_HISLST2;
   _root.Voi_All_Mc.base3_mc.ttext.text = bf_sts_Voi.STUP_VOIREC_STS_HISLST3;
   _root.Voi_All_Mc.base4_mc.ttext.text = bf_sts_Voi.STUP_VOIREC_STS_HISLST4;
   _root.Voi_All_Mc.base5_mc.ttext.text = bf_sts_Voi.STUP_VOIREC_STS_HISLST5;
   _root.Voi_All_Mc.Pat_SclBase_Mc.gotoAndStop(1);
   if(Number(bf_sts_Voi.STUP_VOIREC_STS_LSTSIZ) == 0)
   {
      _root.Voi_All_Mc.ScrollBar_Mc._height = 0;
   }
   else
   {
      _root.Voi_All_Mc.ScrollBar_Mc._y = 95 + Number(bf_sts_Voi.STUP_VOIREC_STS_LSTOFS);
      _root.Voi_All_Mc.ScrollBar_Mc._height = Number(bf_sts_Voi.STUP_VOIREC_STS_LSTSIZ);
   }
   fc_mcp_VoiRecHisOutCallUpdStsStr();
}
function fc_mcp_VoiRecDialUpdate()
{
   fc_mcp_VoiRecBtnTextUpdate();
   _root.Voi_All_Mc.dial_text.text = bf_sts_Voi.STUP_VOIREC_STS_DIALNUM;
   _root.Voi_All_Mc.dialLst1_mc.gotoAndStop(N_OBFRAME);
   if(Number(bf_sts_Voi.STUP_VOIREC_STS_DIALLSTSTS) == DRW_STSATR_OFF)
   {
      _root.Voi_All_Mc.dialLst2_mc.gotoAndStop(N_OBFRAME);
      _root.Voi_All_Mc.dialLst3_mc.gotoAndStop(N_OBFRAME);
      _root.Voi_All_Mc.Pat_Base285x26_Mc.gotoAndStop(N_OBFRAME);
   }
   else
   {
      _root.Voi_All_Mc.dialLst2_mc.gotoAndStop(N_NDFRAME);
      _root.Voi_All_Mc.dialLst3_mc.gotoAndStop(N_NDFRAME);
      _root.Voi_All_Mc.Pat_Base285x26_Mc.gotoAndStop(N_NDFRAME);
   }
   fc_mcp_VoiRecDialUpdStsStr();
}
function fc_mcp_VoiRecBtnTextUpdate()
{
   fc_mcp_VoiRecBtnTextUpdStsStr();
}
function fc_com_VoiUpdBtn()
{
   fc_com_SetBtn(_root.Voi_All_Mc.btn_chang_mc,Number(bf_sts_Voi.STUP_VOIREC_BTN_CHANGE));
   fc_com_SetBtn(_root.Voi_All_Mc.btn_ope_mc,Number(bf_sts_Voi.STUP_VOIREC_BTN_AVOPE));
   fc_com_SetBtn(_root.Voi_All_Mc.btn_src_mc,Number(bf_sts_Voi.STUP_VOIREC_BTN_AVSRC));
   fc_com_SetBtn(_root.Voi_All_Mc.btn_phone_mc,Number(bf_sts_Voi.STUP_VOIREC_BTN_PHONE));
   fc_com_SetBtn(_root.Voi_All_Mc.btn_nav_mc,Number(bf_sts_Voi.STUP_VOIREC_BTN_NAVI));
   fc_com_SetBtn(_root.Voi_All_Mc.lst_up_mc,Number(bf_sts_Voi.STUP_VOIREC_BTN_LSTUP));
   fc_com_SetBtn(_root.Voi_All_Mc.lst_ctrl_mc.lst_up_mc,Number(bf_sts_Voi.STUP_VOIREC_BTN_LSTUP));
   fc_com_SetBtn(_root.Voi_All_Mc.lst_dwn_mc,Number(bf_sts_Voi.STUP_VOIREC_BTN_LSTDN));
   fc_com_SetBtn(_root.Voi_All_Mc.lst_ctrl_mc.lst_dwn_mc,Number(bf_sts_Voi.STUP_VOIREC_BTN_LSTDN));
   fc_com_SetBtn(_root.Voi_All_Mc.btn_cancl_mc,Number(bf_sts_Voi.STUP_VOIREC_BTN_CANCEL));
   fc_com_SetBtn(_root.Voi_All_Mc.btn_bck_mc,Number(bf_sts_Voi.STUP_VOIREC_BTN_BACK));
   fc_com_SetBtn(_root.Voi_All_Mc.btn_tim_mc,Number(bf_sts_Voi.STUP_VOIREC_BTN_TIME));
   fc_com_SetBtn(_root.Voi_All_Mc.btn_rpt_mc,Number(bf_sts_Voi.STUP_VOIREC_BTN_RPT));
   _root.voi_chang_mc = fc_com_SkinClrBtnUpd(_root.voi_chang_mc,_root.Voi_All_Mc.SkinChg_chang_mc,Number(bf_sts_Voi.STUP_VOIREC_BTN_CHANGE));
}
function fc_mcp_VoiRecBtnTextUpdStsStr()
{
   _root.Voi_All_Mc.btn_cancl_mc.btn_text.text = bf_sts_Voi.STUP_VOIREC_STR_CANCEL;
   _root.Voi_All_Mc.btn_bck_mc.btn_text.text = bf_sts_Voi.STUP_VOIREC_STR_BACK;
   _root.Voi_All_Mc.btn_tim_mc.btn_text.text = bf_sts_Voi.STUP_VOIREC_STR_TIME;
   _root.Voi_All_Mc.btn_rpt_mc.btn_text.text = bf_sts_Voi.STUP_VOIREC_STR_REPEAT;
   _root.Voi_All_Mc.btn_chang_mc.btn_text.text = bf_sts_Voi.STUP_VOIREC_STR_CHANGE;
}
function fc_mcp_VoiRecMainmenuUpdStsStr()
{
   _root.Voi_All_Mc.title_txt.text = bf_sts_Voi.STUP_VOIREC_STR_MAINMENU;
   _root.Voi_All_Mc.help_txt.text = bf_sts_Voi.STUP_VOIREC_STR_MAINHELP;
}
function fc_mcp_VoiRecHelpUpdStsStr()
{
   _root.Voi_All_Mc.btn_ope_mc.btn_text.text = bf_sts_Voi.STUP_VOIREC_STR_AVOPE;
   _root.Voi_All_Mc.btn_ope_mc.btn_text1.text = bf_sts_Voi.STUP_VOIREC_STR_AVOPE1;
   _root.Voi_All_Mc.btn_ope_mc.btn_text2.text = bf_sts_Voi.STUP_VOIREC_STR_AVOPE2;
   _root.Voi_All_Mc.btn_src_mc.btn_text.text = bf_sts_Voi.STUP_VOIREC_STR_AVSRC;
   _root.Voi_All_Mc.btn_src_mc.btn_text1.text = bf_sts_Voi.STUP_VOIREC_STR_AVSRC1;
   _root.Voi_All_Mc.btn_src_mc.btn_text2.text = bf_sts_Voi.STUP_VOIREC_STR_AVSRC2;
   _root.Voi_All_Mc.btn_phone_mc.btn_text.text = bf_sts_Voi.STUP_VOIREC_STR_PHONE;
   _root.Voi_All_Mc.btn_phone_mc.btn_text1.text = bf_sts_Voi.STUP_VOIREC_STR_PHONE1;
   _root.Voi_All_Mc.btn_phone_mc.btn_text2.text = bf_sts_Voi.STUP_VOIREC_STR_PHONE2;
   _root.Voi_All_Mc.btn_nav_mc.btn_text.text = bf_sts_Voi.STUP_VOIREC_STR_NAVI;
   _root.Voi_All_Mc.btn_nav_mc.btn_text1.text = bf_sts_Voi.STUP_VOIREC_STR_NAVI1;
   _root.Voi_All_Mc.btn_nav_mc.btn_text2.text = bf_sts_Voi.STUP_VOIREC_STR_NAVI2;
   _root.Voi_All_Mc.title_txt.text = bf_sts_Voi.STUP_VOIREC_STR_HELPTITLE;
}
function fc_mcp_VoiRecSchArtistUpdStsStr()
{
   _root.Voi_All_Mc.title_txt.text = bf_sts_Voi.STUP_VOIREC_STR_SCHARTTITLE;
   _root.Voi_All_Mc.lst_name_mc.lst_text.text = bf_sts_Voi.STUP_VOIREC_STR_SCHARTLST;
}
function fc_mcp_VoiRecSchGenreUpdStsStr()
{
   _root.Voi_All_Mc.title_txt.text = bf_sts_Voi.STUP_VOIREC_STR_SCHGENTITLE;
   _root.Voi_All_Mc.lst_name_mc.lst_text.text = bf_sts_Voi.STUP_VOIREC_STR_SCHGENLST;
}
function fc_mcp_VoiRecSchPlyLstUpdStsStr()
{
   _root.Voi_All_Mc.title_txt.text = bf_sts_Voi.STUP_VOIREC_STR_SCHPLYTITLE;
   switch(Number(bf_sts_com.STUP_COM_DSPLNG))
   {
      case M_SET_LNG_ESP_NA:
         _root.Voi_All_Mc.lst_name_mc.lst_textmc.gotoAndStop(2);
         _root.Voi_All_Mc.lst_name_mc.lst_text.text = "";
         return;
      case M_SET_LNG_ESP_EU:
         _root.Voi_All_Mc.lst_name_mc.lst_textmc.gotoAndStop(3);
         _root.Voi_All_Mc.lst_name_mc.lst_text.text = "";
         return;
      case M_SET_LNG_RUS:
         _root.Voi_All_Mc.lst_name_mc.lst_textmc.gotoAndStop(4);
         _root.Voi_All_Mc.lst_name_mc.lst_text.text = "";
         return;
      default:
         _root.Voi_All_Mc.lst_name_mc.lst_textmc.gotoAndStop(1);
         _root.Voi_All_Mc.lst_name_mc.lst_text.text = bf_sts_Voi.STUP_VOIREC_STR_SCHPLYLST;
         return;
   }
}
function fc_mcp_VoiRecLocChoiceUpdStsStr()
{
   _root.Voi_All_Mc.title_txt.text = bf_sts_Voi.STUP_VOIREC_STR_LCTCHCTITLE;
   arr_locachoice_sts[0] = bf_sts_Voi.STUP_VOIREC_STS_LCTCHCLST1STS;
   arr_locachoice_sts[1] = bf_sts_Voi.STUP_VOIREC_STS_LCTCHCLST2STS;
   arr_locachoice_sts[2] = bf_sts_Voi.STUP_VOIREC_STS_LCTCHCLST3STS;
   arr_locachoice_sts[3] = bf_sts_Voi.STUP_VOIREC_STS_LCTCHCLST4STS;
   arr_locachoice_lstmc[0] = _root.Voi_All_Mc.LClst1_mc;
   arr_locachoice_lstmc[1] = _root.Voi_All_Mc.LClst2_mc;
   arr_locachoice_lstmc[2] = _root.Voi_All_Mc.LClst3_mc;
   arr_locachoice_lstmc[3] = _root.Voi_All_Mc.LClst4_mc;
   var _loc4_ = new Array(bf_sts_Voi.STUP_VOIREC_STR_LCTCHCLST1,bf_sts_Voi.STUP_VOIREC_STR_LCTCHCLST2,bf_sts_Voi.STUP_VOIREC_STR_LCTCHCLST3,bf_sts_Voi.STUP_VOIREC_STR_LCTCHCLST4);
   var _loc2_;
   var _loc3_ = 0;
   _loc2_ = 0;
   while(_loc2_ < 4)
   {
      if(Number(arr_locachoice_sts[_loc2_]) == DRW_STSATR_OFF)
      {
         arr_locachoice_lstmc[_loc3_].lst_text.text = _loc4_[_loc2_];
         _loc3_ = _loc3_ + 1;
      }
      _loc2_ = _loc2_ + 1;
   }
}
function fc_mcp_VoiRecCallingUpdStsStr()
{
   _root.Voi_All_Mc.title_txt.text = bf_sts_Voi.STUP_VOIREC_STR_CALLTITLE;
   _root.Voi_All_Mc.callComand1_mc.lst_text.text = bf_sts_Voi.STUP_VOIREC_STR_CALLYES;
   _root.Voi_All_Mc.callComand2_mc.lst_text.text = bf_sts_Voi.STUP_VOIREC_STR_CALLNO;
}
function fc_mcp_VoiRecLstChoiceUpdStsStr()
{
   _root.Voi_All_Mc.title_txt.text = bf_sts_Voi.STUP_VOIREC_STR_LSTCHCTITLE;
}
function fc_mcp_VoiRecSpeedDialUpdStsStr()
{
   _root.Voi_All_Mc.title_txt.text = bf_sts_Voi.STUP_VOIREC_STR_SPDDIALTITLE;
}
function fc_mcp_VoiRecHisInCallUpdStsStr()
{
   _root.Voi_All_Mc.title_txt.text = bf_sts_Voi.STUP_VOIREC_STR_HISINCTITLE;
   _root.Voi_All_Mc.InOutChange_mc.lst_text.text = bf_sts_Voi.STUP_VOIREC_STR_HISINCOUT;
}
function fc_mcp_VoiRecHisOutCallUpdStsStr()
{
   _root.Voi_All_Mc.title_txt.text = bf_sts_Voi.STUP_VOIREC_STR_HISOUTCTITLE;
   _root.Voi_All_Mc.InOutChange_mc.lst_text.text = bf_sts_Voi.STUP_VOIREC_STR_HISOUTCIN;
}
function fc_mcp_VoiRecDialUpdStsStr()
{
   _root.Voi_All_Mc.title_txt.text = bf_sts_Voi.STUP_VOIREC_STR_DALTITLE;
   _root.Voi_All_Mc.dialLst1_mc.lst_text.text = bf_sts_Voi.STUP_VOIREC_STR_DIALNUM;
   _root.Voi_All_Mc.dialLst2_mc.lst_text.text = bf_sts_Voi.STUP_VOIREC_STR_DALCAL;
   _root.Voi_All_Mc.dialLst3_mc.lst_text.text = bf_sts_Voi.STUP_VOIREC_STR_DALDEL;
}
function fc_mcp_VoiRecSchFolderUpdStsStr()
{
   _root.Voi_All_Mc.title_txt.text = bf_sts_Voi.STUP_VOIREC_STR_SCHFDTITLE;
   _root.Voi_All_Mc.lst_name_mc.lst_text.text = bf_sts_Voi.STUP_VOIREC_STR_SCHFDNAME;
}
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
function fc_com_OnsCtlMain(pic_mod, voi_mod, mlt_mod, ons_req, scrn_id, txt_mod, ons_dsp)
{
   switch(ons_req)
   {
      case M_OS_REQ_DSP:
      case M_OS_REQ_DSPFOR:
         if(pic_mod == M_PIC_MOD_RGB || pic_mod == M_PIC_MOD_NTSC || pic_mod == M_PIC_MOD_TV || pic_mod == M_PIC_MOD_VTR || pic_mod == M_PIC_MOD_DTV || pic_mod == M_PIC_MOD_DVD || pic_mod == M_PIC_MOD_OSEG || pic_mod == M_PIC_MOD_CAM || pic_mod == M_PIC_MOD_AV || pic_mod == M_PIC_MOD_TVAV || pic_mod == M_PIC_MOD_VTRAV || pic_mod == M_PIC_MOD_DTVAV || pic_mod == M_PIC_MOD_TILT || pic_mod == M_PIC_MOD_MNU || pic_mod == M_PIC_MOD_NAVI && mlt_mod == M_MLT_MOD_ON)
         {
            return undefined;
         }
         if(this.tweenOns != undefined)
         {
            this.tweenOns.stop();
         }
         clearInterval(_root.Ons_Mc.intervalId);
         _root.attachMovie("Ons_Mc","Ons_Mc",160);
         _root.Ons_Mc._y = ONS_ANM_STA_FIX_Y;
         _root.ons = ON;
         switch(voi_mod)
         {
            case M_VOI_MOD_AM:
               _root.Ons_Mc.gotoAndStop(ONS_FRMNUM_AM);
               fc_com_OnsSetStsAm();
               break;
            case M_VOI_MOD_FM:
               if(1 == txt_mod)
               {
                  _root.Ons_Mc.gotoAndStop(ONS_FRMNUM_FME2);
                  closeFlag = 1;
                  fc_com_OnsSetStsFme2();
                  _root.Ons_Mc.btn_close_mc.onPress = fc_btn_OnsClosePressHdlr;
                  _root.Ons_Mc.btn_close_mc.onRelease = fc_btn_OnsCloseReleaseHdlr;
                  break;
               }
               if(scrn_id == Number(DRW_DSPBAS_FME) || scrn_id == Number(DRW_DSPBAS_SETFME))
               {
                  _root.Ons_Mc.gotoAndStop(ONS_FRMNUM_FME);
                  rdsFlag = 1;
                  fc_com_OnsSetStsFme();
                  _root.Ons_Mc.btn_rds_mc.onPress = fc_btn_OnsRdsTextPressHdlr;
                  _root.Ons_Mc.btn_rds_mc.onRelease = fc_btn_OnsRdsTextReleaseHdlr;
                  break;
               }
               _root.Ons_Mc.gotoAndStop(ONS_FRMNUM_FM);
               fc_com_OnsSetStsFm();
               break;
            case M_VOI_MOD_CDP:
               _root.Ons_Mc.gotoAndStop(ONS_FRMNUM_CD);
               fc_com_OnsSetStsCd();
               break;
            case M_VOI_MOD_MP3:
               _root.Ons_Mc.gotoAndStop(ONS_FRMNUM_MP3);
               fc_com_OnsSetStsMp3();
               break;
            case M_VOI_MOD_DIVX:
               _root.Ons_Mc.gotoAndStop(ONS_FRMNUM_DIV);
               fc_com_OnsSetStsDivx();
               break;
            case M_VOI_MOD_USB:
               _root.Ons_Mc.gotoAndStop(ONS_FRMNUM_USB);
               if(scrn_id == Number(DRW_DSPBAS_USB))
               {
                  fc_com_OnsSetStsUsb();
               }
               else if(scrn_id == Number(DRW_DSPBAS_USV))
               {
                  fc_com_OnsSetStsUsv();
               }
               break;
            case M_VOI_MOD_IPOD:
               _root.Ons_Mc.gotoAndStop(ONS_FRMNUM_IPD);
               if(scrn_id == Number(DRW_DSPBAS_IPD))
               {
                  fc_com_OnsSetStsIpd();
               }
               else if(scrn_id == Number(DRW_DSPBAS_IPV))
               {
                  fc_com_OnsSetStsIpv();
               }
               break;
            case M_VOI_MOD_BTA:
               _root.Ons_Mc.gotoAndStop(ONS_FRMNUM_BTADO);
               fc_com_OnsSetStsBta();
               break;
            case M_VOI_MOD_TEL:
               _root.Ons_Mc.gotoAndStop(ONS_FRMNUM_BTHF);
               fc_com_OnsSetStsBthf();
               break;
            case M_VOI_MOD_XM:
               _root.Ons_Mc.gotoAndStop(ONS_FRMNUM_XM);
               fc_com_OnsSetStsXm();
               break;
            case M_VOI_MOD_VTR:
               _root.Ons_Mc.gotoAndStop(ONS_FRMNUM_EXT);
               fc_com_OnsSetStsExt();
               break;
            case M_VOI_MOD_OFF:
               _root.Ons_Mc.gotoAndStop(ONS_FRMNUM_ADOOFF);
               fc_com_OnsSetStsAdooff();
               break;
            case M_VOI_MOD_AUX:
               _root.Ons_Mc.gotoAndStop(ONS_FRMNUM_AUX);
               fc_com_OnsSetStsAux();
               break;
            case M_VOI_MOD_FME2:
               _root.Ons_Mc.gotoAndStop(ONS_FRMNUM_FME2);
               fc_mcp_OnsCloseSetHdlr();
               closeFlag = 1;
               fc_com_OnsSetStsFme2();
               break;
            default:
               if(_root.ons == ON)
               {
                  _root.Ons_Mc.removeMovieClip();
                  if(this.tweenOns != undefined)
                  {
                     this.tweenOns.stop();
                  }
                  _root.ons = OFF;
                  rdsFlag = 0;
                  closeFlag = 0;
               }
         }
         if(_root.ons == ON)
         {
            if(ons_req == M_OS_REQ_DSP)
            {
               fc_com_OnsStaAnmBgn(6000);
            }
         }
         ColorCh_mc1 = [_root.Ons_Mc.SkinChg_rds_mc];
         ColorCh_mc5 = [_root.Ons_Mc.Pat_AvDisp_480x50_Mc];
         ColorCh_mc7 = [_root.Ons_Mc.PAT_OnSbase_420x264_Mc];
         ColorCh_mc9 = [_root.Ons_Mc.PAT_AVDisp_base_372x50,_root.Ons_Mc.over_mc.Pat_AvDisp2_372x50_Mc];
         ColorCh_mc10 = [_root.Ons_Mc.Pat_AVDispLine_Mc];
         if(nCurrentSkin == N_SKIN_BLUE)
         {
            ColorCh_Cmd(ColorCh_mc1,ColorSet_Blue1);
            ColorCh_Cmd(ColorCh_mc5,ColorSet_Blue5);
            ColorCh_Cmd(ColorCh_mc7,ColorSet_Blue7);
            ColorCh_Cmd(ColorCh_mc9,ColorSet_Blue9);
            ColorCh_Cmd(ColorCh_mc10,ColorSet_Blue10);
         }
         else if(nCurrentSkin == N_SKIN_GREEN)
         {
            ColorCh_Cmd(ColorCh_mc1,ColorSet_Green1);
            ColorCh_Cmd(ColorCh_mc5,ColorSet_Green5);
            ColorCh_Cmd(ColorCh_mc7,ColorSet_Green7);
            ColorCh_Cmd(ColorCh_mc9,ColorSet_Green9);
            ColorCh_Cmd(ColorCh_mc10,ColorSet_Green10);
         }
         else if(nCurrentSkin == N_SKIN_AMBER)
         {
            ColorCh_Cmd(ColorCh_mc1,ColorSet_Amber1);
            ColorCh_Cmd(ColorCh_mc5,ColorSet_Amber5);
            ColorCh_Cmd(ColorCh_mc7,ColorSet_Amber7);
            ColorCh_Cmd(ColorCh_mc9,ColorSet_Amber9);
            ColorCh_Cmd(ColorCh_mc10,ColorSet_Amber10);
         }
         else
         {
            ColorCh_Cmd(ColorCh_mc1,ColorSet_Black);
            ColorCh_Cmd(ColorCh_mc5,ColorSet_Black);
            ColorCh_Cmd(ColorCh_mc7,ColorSet_Black);
            ColorCh_Cmd(ColorCh_mc9,ColorSet_Black);
            ColorCh_Cmd(ColorCh_mc10,ColorSet_Black);
         }
         return;
         break;
      case M_OS_REQ_DEL:
         if(_root.ons == ON)
         {
            clearInterval(_root.Ons_Mc.intervalId);
            _root.Ons_Mc.removeMovieClip();
            if(this.tweenOns != undefined)
            {
               this.tweenOns.stop();
            }
            _root.ons = OFF;
            rdsFlag = 0;
            closeFlag = 0;
            fc_mcp_OnsNonSwDelHdlr();
         }
         return;
      case M_OS_REQ_OFF:
      case M_OS_REQ_VOL:
      default:
         return;
   }
}
function fc_com_OnsStaAnmBgn(tim)
{
   if(_root.bf_com_SetAnm == _root.SET_INF_ANM_ON)
   {
      this.tweenOns = new mx.transitions.Tween(_root.Ons_Mc,"_y",_root.F_MULTANUME_EASETYPE,ONS_ANM_STA_BGN_Y,ONS_ANM_STA_FIX_Y,0.5,true);
      if(tim == 3000)
      {
         this.tweenOns.onMotionFinished = fc_com_OnsStaAnmFix1;
      }
      else
      {
         this.tweenOns.onMotionFinished = fc_com_OnsStaAnmFix2;
      }
   }
   else if(tim == 3000)
   {
      fc_com_OnsStaAnmFix1();
   }
   else
   {
      fc_com_OnsStaAnmFix2();
   }
}
function fc_com_OnsStaAnmFix1()
{
   _root.Ons_Mc.intervalId = setInterval(_root.fc_com_OnsEndAnmBgn,3000);
}
function fc_com_OnsStaAnmFix2()
{
   _root.Ons_Mc.intervalId = setInterval(_root.fc_com_OnsEndAnmBgn,6000);
}
function fc_com_OnsEndAnmBgn()
{
   clearInterval(_root.Ons_Mc.intervalId);
   if(_root.bf_com_SetAnm == _root.SET_INF_ANM_ON)
   {
      this.tweenOns = new mx.transitions.Tween(_root.Ons_Mc,"_y",_root.F_MULTANUME_EASETYPE,ONS_ANM_END_BGN_Y,ONS_ANM_END_FIX_Y,0.5,true);
      this.tweenOns.onMotionFinished = fc_com_OnsEndAnmFix;
   }
   else
   {
      fc_com_OnsEndAnmFix();
   }
}
function fc_com_OnsEndAnmFix()
{
   _root.Ons_Mc.removeMovieClip();
   _root.ons = OFF;
   rdsFlag = 0;
   closeFlag = 0;
}
function fc_com_OnsSetStsAm()
{
   fc_com_OnsSetMuteStr();
   fc_com_AmOnsSetFrq(bf_sts_Am.STUP_AM_STS_CRNFRQ);
   switch(Number(bf_sts_Am.STUP_AM_STS_PCHNUM))
   {
      case 1:
         _root.Ons_Mc.Am_Pch_num.gotoAndStop("PCH1");
         break;
      case 2:
         _root.Ons_Mc.Am_Pch_num.gotoAndStop("PCH2");
         break;
      case 3:
         _root.Ons_Mc.Am_Pch_num.gotoAndStop("PCH3");
         break;
      case 4:
         _root.Ons_Mc.Am_Pch_num.gotoAndStop("PCH4");
         break;
      case 5:
         _root.Ons_Mc.Am_Pch_num.gotoAndStop("PCH5");
         break;
      case 6:
         _root.Ons_Mc.Am_Pch_num.gotoAndStop("PCH6");
         break;
      default:
         _root.Ons_Mc.Am_Pch_num.gotoAndStop("NONE");
   }
   switch(Number(bf_sts_com.STUP_COM_DSPLNG))
   {
      case M_SET_LNG_ENG_NA:
         _root.Ons_Mc.Am_Pch_num.mlng_mc.gotoAndStop("ENG_NA");
         break;
      case M_SET_LNG_FRN_NA:
         _root.Ons_Mc.Am_Pch_num.mlng_mc.gotoAndStop("FRN_NA");
         break;
      case M_SET_LNG_ESP_NA:
         _root.Ons_Mc.Am_Pch_num.mlng_mc.gotoAndStop("ESP_NA");
         break;
      case M_SET_LNG_CZE:
         _root.Ons_Mc.Am_Pch_num.mlng_mc.gotoAndStop("CZE");
         break;
      case M_SET_LNG_DAN:
         _root.Ons_Mc.Am_Pch_num.mlng_mc.gotoAndStop("DAN");
         break;
      case M_SET_LNG_GER:
         _root.Ons_Mc.Am_Pch_num.mlng_mc.gotoAndStop("GER");
         break;
      case M_SET_LNG_GRE:
         _root.Ons_Mc.Am_Pch_num.mlng_mc.gotoAndStop("GRE");
         break;
      case M_SET_LNG_ENG_EU:
         _root.Ons_Mc.Am_Pch_num.mlng_mc.gotoAndStop("ENG_EU");
         break;
      case M_SET_LNG_ESP_EU:
         _root.Ons_Mc.Am_Pch_num.mlng_mc.gotoAndStop("ESP_EU");
         break;
      case M_SET_LNG_FRN_EU:
         _root.Ons_Mc.Am_Pch_num.mlng_mc.gotoAndStop("FRN_EU");
         break;
      case M_SET_LNG_ITA:
         _root.Ons_Mc.Am_Pch_num.mlng_mc.gotoAndStop("ITA");
         break;
      case M_SET_LNG_ROM:
         _root.Ons_Mc.Am_Pch_num.mlng_mc.gotoAndStop("ROM");
         break;
      case M_SET_LNG_HUN:
         _root.Ons_Mc.Am_Pch_num.mlng_mc.gotoAndStop("HUN");
         break;
      case M_SET_LNG_DUT:
         _root.Ons_Mc.Am_Pch_num.mlng_mc.gotoAndStop("DUT");
         break;
      case M_SET_LNG_NOR:
         _root.Ons_Mc.Am_Pch_num.mlng_mc.gotoAndStop("NOR");
         break;
      case M_SET_LNG_POL:
         _root.Ons_Mc.Am_Pch_num.mlng_mc.gotoAndStop("POL");
         break;
      case M_SET_LNG_POR:
         _root.Ons_Mc.Am_Pch_num.mlng_mc.gotoAndStop("POR");
         break;
      case M_SET_LNG_RUS:
         _root.Ons_Mc.Am_Pch_num.mlng_mc.gotoAndStop("RUS");
         break;
      case M_SET_LNG_SLO:
         _root.Ons_Mc.Am_Pch_num.mlng_mc.gotoAndStop("SLO");
         break;
      case M_SET_LNG_FIN:
         _root.Ons_Mc.Am_Pch_num.mlng_mc.gotoAndStop("FIN");
         break;
      case M_SET_LNG_SWE:
         _root.Ons_Mc.Am_Pch_num.mlng_mc.gotoAndStop("SWE");
         break;
      case M_SET_LNG_TUR:
         _root.Ons_Mc.Am_Pch_num.mlng_mc.gotoAndStop("TUR");
         break;
      case M_SET_LNG_UKR:
         _root.Ons_Mc.Am_Pch_num.mlng_mc.gotoAndStop("UKR");
         break;
      case M_SET_LNG_ENG_AU:
         _root.Ons_Mc.Am_Pch_num.mlng_mc.gotoAndStop("AU");
         break;
      default:
         _root.Ons_Mc.Am_Pch_num.mlng_mc.gotoAndStop("NONE");
   }
   _root.Ons_Mc.am_psn_text.text = bf_sts_Am.STUP_AM_STS_CRNPSN;
   if(Number(bf_sts_Am.STUP_AM_STS_ST) == 1)
   {
      switch(Number(bf_sts_com.STUP_COM_DSPLNG))
      {
         case M_SET_LNG_GRE:
            _root.Ons_Mc.am_st_mc.gotoAndStop("Greece");
            break;
         case M_SET_LNG_RUS:
            _root.Ons_Mc.am_st_mc.gotoAndStop("Russia");
            break;
         case M_SET_LNG_UKR:
            _root.Ons_Mc.am_st_mc.gotoAndStop("Ukraine");
            break;
         default:
            _root.Ons_Mc.am_st_mc.gotoAndStop("Other");
      }
   }
   else
   {
      _root.Ons_Mc.am_st_mc.gotoAndStop("None");
   }
   if(Number(bf_sts_Am.STUP_AM_STS_DIGI) == 1)
   {
      _root.Ons_Mc.am_digital_mc.gotoAndStop(_global.nIndiNormal);
      _root.Ons_Mc.am_digital_mc.txt.text = bf_sts_Am.STUP_AM_STR_DIGI;
      _root.Ons_Mc.am_digital_mc.txt.textColor = N_TXTCOLOR_BLACK;
   }
   else
   {
      _root.Ons_Mc.am_digital_mc.gotoAndStop(_global.nIndiClear);
   }
   switch(Number(bf_sts_Am.STUP_AM_STS_IBOC))
   {
      case 0:
      case 1:
      case 2:
         _root.Ons_Mc.am_auto_mc.gotoAndStop(2);
         _root.Ons_Mc.am_auto_mc.txt.text = bf_sts_Am.STUP_AM_STR_IBOC;
         _root.Ons_Mc.am_auto_mc.txt.textColor = N_TXTCOLOR_BLACK;
         break;
      case 3:
      default:
         _root.Ons_Mc.am_auto_mc.gotoAndStop(1);
   }
   switch(Number(bf_sts_Am.STUP_AM_STS_HDICON))
   {
      case DRW_RDO_HDICN_GRAY:
         _root.Ons_Mc.ind_amhd_mc.gotoAndStop(2);
         break;
      case DRW_RDO_HDICN_AMBER:
         _root.Ons_Mc.ind_amhd_mc.gotoAndStop(3);
         break;
      default:
         _root.Ons_Mc.ind_amhd_mc.gotoAndStop(1);
   }
   var _loc0_;
   if((_loc0_ = Number(bf_sts_com.STUP_COM_DSPLNG)) !== M_SET_LNG_GER)
   {
      _root.Ons_Mc.Am_Ons.gotoAndStop(1);
   }
   else
   {
      _root.Ons_Mc.Am_Ons.gotoAndStop(2);
   }
}
function fc_com_OnsSetStsFm()
{
   fc_com_OnsSetMuteStr();
   if(bf_sts_Fm.STUP_FM_STS_RCVMCCH != "")
   {
      _root.Ons_Mc.rcvch_mc.gotoAndStop(Number(bf_sts_Fm.STUP_FM_STS_RCVMCCH));
   }
   else
   {
      _root.Ons_Mc.rcvch_mc.gotoAndStop(1);
   }
   fc_com_FmOnsSetFrq(bf_sts_Fm.STUP_FM_STS_CRNFRQ);
   switch(Number(bf_sts_Fm.STUP_FM_STS_PCHNUM))
   {
      case 1:
         _root.Ons_Mc.Fm_Pch_num.gotoAndStop("PCH1");
         break;
      case 2:
         _root.Ons_Mc.Fm_Pch_num.gotoAndStop("PCH2");
         break;
      case 3:
         _root.Ons_Mc.Fm_Pch_num.gotoAndStop("PCH3");
         break;
      case 4:
         _root.Ons_Mc.Fm_Pch_num.gotoAndStop("PCH4");
         break;
      case 5:
         _root.Ons_Mc.Fm_Pch_num.gotoAndStop("PCH5");
         break;
      case 6:
         _root.Ons_Mc.Fm_Pch_num.gotoAndStop("PCH6");
         break;
      default:
         _root.Ons_Mc.Fm_Pch_num.gotoAndStop("NONE");
   }
   switch(Number(bf_sts_com.STUP_COM_DSPLNG))
   {
      case M_SET_LNG_ENG_NA:
         _root.Ons_Mc.Fm_Pch_num.mlng_mc.gotoAndStop("ENG_NA");
         break;
      case M_SET_LNG_FRN_NA:
         _root.Ons_Mc.Fm_Pch_num.mlng_mc.gotoAndStop("FRN_NA");
         break;
      case M_SET_LNG_ESP_NA:
         _root.Ons_Mc.Fm_Pch_num.mlng_mc.gotoAndStop("ESP_NA");
         break;
      case M_SET_LNG_CZE:
         _root.Ons_Mc.Fm_Pch_num.mlng_mc.gotoAndStop("CZE");
         break;
      case M_SET_LNG_DAN:
         _root.Ons_Mc.Fm_Pch_num.mlng_mc.gotoAndStop("DAN");
         break;
      case M_SET_LNG_GER:
         _root.Ons_Mc.Fm_Pch_num.mlng_mc.gotoAndStop("GER");
         break;
      case M_SET_LNG_GRE:
         _root.Ons_Mc.Fm_Pch_num.mlng_mc.gotoAndStop("GRE");
         break;
      case M_SET_LNG_ENG_EU:
         _root.Ons_Mc.Fm_Pch_num.mlng_mc.gotoAndStop("ENG_EU");
         break;
      case M_SET_LNG_ESP_EU:
         _root.Ons_Mc.Fm_Pch_num.mlng_mc.gotoAndStop("ESP_EU");
         break;
      case M_SET_LNG_FRN_EU:
         _root.Ons_Mc.Fm_Pch_num.mlng_mc.gotoAndStop("FRN_EU");
         break;
      case M_SET_LNG_ITA:
         _root.Ons_Mc.Fm_Pch_num.mlng_mc.gotoAndStop("ITA");
         break;
      case M_SET_LNG_ROM:
         _root.Ons_Mc.Fm_Pch_num.mlng_mc.gotoAndStop("ROM");
         break;
      case M_SET_LNG_HUN:
         _root.Ons_Mc.Fm_Pch_num.mlng_mc.gotoAndStop("HUN");
         break;
      case M_SET_LNG_DUT:
         _root.Ons_Mc.Fm_Pch_num.mlng_mc.gotoAndStop("DUT");
         break;
      case M_SET_LNG_NOR:
         _root.Ons_Mc.Fm_Pch_num.mlng_mc.gotoAndStop("NOR");
         break;
      case M_SET_LNG_POL:
         _root.Ons_Mc.Fm_Pch_num.mlng_mc.gotoAndStop("POL");
         break;
      case M_SET_LNG_POR:
         _root.Ons_Mc.Fm_Pch_num.mlng_mc.gotoAndStop("POR");
         break;
      case M_SET_LNG_RUS:
         _root.Ons_Mc.Fm_Pch_num.mlng_mc.gotoAndStop("RUS");
         break;
      case M_SET_LNG_SLO:
         _root.Ons_Mc.Fm_Pch_num.mlng_mc.gotoAndStop("SLO");
         break;
      case M_SET_LNG_FIN:
         _root.Ons_Mc.Fm_Pch_num.mlng_mc.gotoAndStop("FIN");
         break;
      case M_SET_LNG_SWE:
         _root.Ons_Mc.Fm_Pch_num.mlng_mc.gotoAndStop("SWE");
         break;
      case M_SET_LNG_TUR:
         _root.Ons_Mc.Fm_Pch_num.mlng_mc.gotoAndStop("TUR");
         break;
      case M_SET_LNG_UKR:
         _root.Ons_Mc.Fm_Pch_num.mlng_mc.gotoAndStop("UKR");
         break;
      case M_SET_LNG_ENG_AU:
         _root.Ons_Mc.Fm_Pch_num.mlng_mc.gotoAndStop("AU");
         break;
      default:
         _root.Ons_Mc.Fm_Pch_num.mlng_mc.gotoAndStop("NONE");
   }
   _root.Ons_Mc.fm_psn_text.text = bf_sts_Fm.STUP_FM_STS_CRNPSN;
   _root.Ons_Mc.fm_title_text.text = bf_sts_Fm.STUP_FM_STS_FMMODE;
   if(bf_sts_Fm.STUP_FM_STS_MCCHCNT != "")
   {
      _root.Ons_Mc.fm_of_mc.gotoAndStop(2);
      _root.Ons_Mc.cntch_mc.gotoAndStop(Number(bf_sts_Fm.STUP_FM_STS_MCCHCNT));
   }
   else
   {
      _root.Ons_Mc.fm_of_mc.gotoAndStop(1);
      _root.Ons_Mc.cntch_mc.gotoAndStop(1);
   }
   if(Number(bf_sts_Fm.STUP_FM_STS_ST) == 1)
   {
      _root.Ons_Mc.fm_st_mc.gotoAndStop(_global.nIndiNormal);
   }
   else
   {
      _root.Ons_Mc.fm_st_mc.gotoAndStop(_global.nIndiClear);
   }
   if(Number(bf_sts_Fm.STUP_FM_STS_DIGI) == 1)
   {
      _root.Ons_Mc.fm_digital_mc.gotoAndStop(_global.nIndiNormal);
      _root.Ons_Mc.fm_digital_txt.text = bf_sts_Fm.STUP_FM_STR_DIGI;
      _root.Ons_Mc.fm_digital_txt.textColor = N_TXTCOLOR_BLACK;
   }
   else
   {
      _root.Ons_Mc.fm_digital_mc.gotoAndStop(_global.nIndiClear);
      _root.Ons_Mc.fm_digital_txt.text = "";
   }
   switch(Number(bf_sts_Fm.STUP_FM_STS_IBOC))
   {
      case 0:
      case 1:
      case 2:
         _root.Ons_Mc.fm_auto_mc.gotoAndStop(4);
         _root.Ons_Mc.fm_auto_mc.gotoAndStop(2);
         _root.Ons_Mc.fm_auto_mc.txt.text = bf_sts_Fm.STUP_FM_STR_IBOC;
         _root.Ons_Mc.fm_auto_mc.txt.textColor = N_TXTCOLOR_BLACK;
         break;
      case 3:
      default:
         _root.Ons_Mc.fm_auto_mc.gotoAndStop(1);
         _root.Ons_Mc.fm_auto_mc.txt = "";
   }
   switch(Number(bf_sts_Fm.STUP_FM_STS_HDICON))
   {
      case DRW_RDO_HDICN_GRAY:
         _root.Ons_Mc.ind_fmhd_mc.gotoAndStop(2);
         return;
      case DRW_RDO_HDICN_AMBER:
         _root.Ons_Mc.ind_fmhd_mc.gotoAndStop(3);
         return;
      default:
         _root.Ons_Mc.ind_fmhd_mc.gotoAndStop(1);
         return;
   }
}
function fc_com_OnsSetStsFme()
{
   fc_com_OnsSetMuteStr();
   fc_com_FmeOnsSetFrq(bf_sts_Fme.STUP_FM_STS_CRNFRQ);
   _root.Ons_Mc.fme_psn_text.text = bf_sts_Fme.STUP_FM_STS_CRNPSN;
   fc_com_SetBtn(_root.Ons_Mc.btn_rds_mc,Number(bf_sts_Fme.STUP_FM_BTN_RDS));
   if(Number(bf_sts_Fme.STUP_FM_BTN_RDS) == DRW_BTNATR_NONE)
   {
      _root.Ons_Mc.btn_rds_mc.btn_text.text = "";
      _root.Ons_Mc.SkinChg_rds_mc.gotoAndStop(1);
   }
   else
   {
      _root.Ons_Mc.btn_rds_mc.btn_text.text = bf_sts_Fme.STUP_FM_STS_RDSTXT;
      _root.Ons_Mc.SkinChg_rds_mc.gotoAndStop(2);
   }
   _root.Ons_Mc.fme_title_text.text = bf_sts_Fme.STUP_FM_STS_FMMODE;
   switch(Number(bf_sts_Fme.STUP_FM_STS_ST))
   {
      case 1:
         switch(Number(bf_sts_com.STUP_COM_DSPLNG))
         {
            case M_SET_LNG_GRE:
               _root.Ons_Mc.fme_st_mc.gotoAndStop("Greece");
               break;
            case M_SET_LNG_RUS:
               _root.Ons_Mc.fme_st_mc.gotoAndStop("Russia");
               break;
            case M_SET_LNG_UKR:
               _root.Ons_Mc.fme_st_mc.gotoAndStop("Ukraine");
               break;
            default:
               _root.Ons_Mc.fme_st_mc.gotoAndStop("Other");
         }
         break;
      case 0:
      default:
         _root.Ons_Mc.fme_st_mc.gotoAndStop("None");
   }
   switch(Number(bf_sts_Fme.STUP_FM_STS_TP))
   {
      case 1:
         switch(Number(bf_sts_com.STUP_COM_DSPLNG))
         {
            case M_SET_LNG_ESP_EU:
               _root.Ons_Mc.fme_tp_mc.gotoAndStop("Spain");
               break;
            case M_SET_LNG_UKR:
               _root.Ons_Mc.fme_tp_mc.gotoAndStop("Ukraine");
               break;
            default:
               _root.Ons_Mc.fme_tp_mc.gotoAndStop("Other");
         }
         break;
      case 0:
      default:
         _root.Ons_Mc.fme_tp_mc.gotoAndStop("None");
   }
   var _loc0_;
   switch(Number(bf_sts_Fme.STUP_FM_STS_REG))
   {
      case 1:
         if((_loc0_ = Number(bf_sts_com.STUP_COM_DSPLNG)) !== M_SET_LNG_UKR)
         {
            _root.Ons_Mc.fme_reg_mc.gotoAndStop("Other");
         }
         else
         {
            _root.Ons_Mc.fme_reg_mc.gotoAndStop("Ukraine");
         }
         break;
      case 0:
      default:
         _root.Ons_Mc.fme_reg_mc.gotoAndStop("None");
   }
   switch(Number(bf_sts_Fme.STUP_FM_STS_AF))
   {
      case 1:
         if((_loc0_ = Number(bf_sts_com.STUP_COM_DSPLNG)) !== M_SET_LNG_ESP_EU)
         {
            _root.Ons_Mc.fme_af_mc.gotoAndStop("Other");
         }
         else
         {
            _root.Ons_Mc.fme_af_mc.gotoAndStop("Spain");
         }
         break;
      case 0:
      default:
         _root.Ons_Mc.fme_af_mc.gotoAndStop("None");
   }
   switch(Number(bf_sts_Fme.STUP_FM_STS_EON))
   {
      case 1:
         _root.Ons_Mc.fme_eon_mc.gotoAndStop(2);
         break;
      case 0:
      default:
         _root.Ons_Mc.fme_eon_mc.gotoAndStop(1);
   }
   switch(Number(bf_sts_Fme.STUP_FM_STS_TRAF))
   {
      case 1:
         switch(Number(bf_sts_com.STUP_COM_DSPLNG))
         {
            case M_SET_LNG_GRE:
               _root.Ons_Mc.fme_traf_mc.gotoAndStop(3);
               break;
            case M_SET_LNG_DUT:
               _root.Ons_Mc.fme_traf_mc.gotoAndStop(4);
               break;
            case M_SET_LNG_UKR:
               _root.Ons_Mc.fme_traf_mc.gotoAndStop(5);
               break;
            default:
               _root.Ons_Mc.fme_traf_mc.gotoAndStop(2);
         }
         break;
      case 0:
      default:
         _root.Ons_Mc.fme_traf_mc.gotoAndStop(1);
   }
   if((_loc0_ = Number(bf_sts_com.STUP_COM_DSPLNG)) !== M_SET_LNG_GER)
   {
      _root.Ons_Mc.Fm_Ons.gotoAndStop(1);
   }
   else
   {
      _root.Ons_Mc.Fm_Ons.gotoAndStop(2);
   }
}
function fc_com_OnsSetStsCd()
{
   fc_com_OnsCdSetPauseStr();
   _root.Ons_Mc.cd_album_text.text = bf_sts_Cd.STUP_CDP_STS_DSCTTL;
   _root.Ons_Mc.cd_track_text.text = bf_sts_Cd.STUP_CDP_STS_TRKTTL;
   if(Number(bf_sts_Cd.STUP_CDP_STS_RAND) == 1)
   {
      _root.Ons_Mc.cd_random_mc.gotoAndStop(_global.nIndiNormal);
   }
   else
   {
      _root.Ons_Mc.cd_random_mc.gotoAndStop(_global.nIndiClear);
   }
   if(Number(bf_sts_Cd.STUP_CDP_STS_RPT) == 1)
   {
      _root.Ons_Mc.cd_repeat_mc.gotoAndStop(_global.nIndiNormal);
   }
   else
   {
      _root.Ons_Mc.cd_repeat_mc.gotoAndStop(_global.nIndiClear);
   }
   fc_com_CdOnsSetTim();
   fc_com_CdOnsSetTrk();
   var _loc0_;
   if((_loc0_ = Number(bf_sts_com.STUP_COM_DSPLNG)) !== M_SET_LNG_DUT)
   {
      _root.Ons_Mc.Cd_Ons.gotoAndStop(1);
   }
   else
   {
      _root.Ons_Mc.Cd_Ons.gotoAndStop(2);
   }
}
function fc_com_OnsSetStsMp3()
{
   fc_com_OnsMp3SetPauseStr();
   _root.Ons_Mc.mp3_file_text.text = bf_sts_Mp3.STUP_MP3_STS_FILTXT;
   _root.Ons_Mc.mp3_folder_text.text = bf_sts_Mp3.STUP_MP3_STS_FLDTXT;
   switch(Number(bf_sts_Mp3.STUP_MP3_STS_RPT))
   {
      case 1:
         _root.Ons_Mc.mp3_repeat_mc.gotoAndStop(RPT_FRM_FILE);
         break;
      case 2:
         _root.Ons_Mc.mp3_repeat_mc.gotoAndStop(RPT_FRM_FOLD);
         break;
      case 0:
      default:
         _root.Ons_Mc.mp3_repeat_mc.gotoAndStop(RPT_FRM_OFF);
   }
   switch(Number(bf_sts_Mp3.STUP_MP3_STS_RAND))
   {
      case 2:
         _root.Ons_Mc.mp3_random_mc.gotoAndStop(RAND_FRM_ALL);
         break;
      case 1:
         _root.Ons_Mc.mp3_random_mc.gotoAndStop(RAND_FRM_FOLD);
         break;
      case 0:
      default:
         _root.Ons_Mc.mp3_random_mc.gotoAndStop(RAND_FRM_OFF);
   }
   fc_com_Mp3OnsSetTrk();
   fc_com_Mp3OnsSetTim();
}
function fc_com_OnsSetStsDivx()
{
}
function fc_com_OnsSetStsUsb()
{
   fc_com_OnsUsbSetPauseStr();
   _root.Ons_Mc.FileName_text.text = bf_sts_Usb.STUP_USB_STS_FILTXT;
   _root.Ons_Mc.FolderName_text.text = bf_sts_Usb.STUP_USB_STS_FLDTXT;
   fc_com_UsbOnsSetTrk(bf_sts_Usb.STUP_USB_STS_ATRTRK,bf_sts_Usb.STUP_USB_STS_TRKNUM,bf_sts_Usb.STUP_USB_STS_TRKCNT);
   fc_com_UsbOnsSetTim(bf_sts_Usb.STUP_USB_STS_ATRTIME,bf_sts_Usb.STUP_USB_STS_PLYHOUR,bf_sts_Usb.STUP_USB_STS_PLYMIN,bf_sts_Usb.STUP_USB_STS_PLYSEC);
   fc_com_UsbOnsSetRand(Number(bf_sts_Usb.STUP_USB_STS_RAND));
   fc_com_UsbOnsSetRpt(Number(bf_sts_Usb.STUP_USB_STS_RPT));
   var _loc0_;
   if((_loc0_ = Number(bf_sts_com.STUP_COM_DSPLNG)) !== M_SET_LNG_DUT)
   {
      _root.Ons_Mc.Usb_Ons.gotoAndStop(1);
   }
   else
   {
      _root.Ons_Mc.Usb_Ons.gotoAndStop(2);
   }
}
function fc_com_OnsSetStsUsv()
{
   fc_com_OnsUsvSetPauseStr();
   _root.Ons_Mc.FileName_text.text = bf_sts_Usv.STUP_USV_STS_FILTXT;
   _root.Ons_Mc.FolderName_text.text = bf_sts_Usv.STUP_USV_STS_FLDTXT;
   fc_com_UsbOnsSetTrk(bf_sts_Usv.STUP_USV_STS_ATRTRK,bf_sts_Usv.STUP_USV_STS_TRKNUM,bf_sts_Usv.STUP_USV_STS_TRKCNT);
   fc_com_UsbOnsSetTim(bf_sts_Usv.STUP_USV_STS_ATRTIME,bf_sts_Usv.STUP_USV_STS_PLYHOUR,bf_sts_Usv.STUP_USV_STS_PLYMIN,bf_sts_Usv.STUP_USV_STS_PLYSEC);
   _root.Ons_Mc.ply_mc.gotoAndStop(Number(bf_sts_Usv.STUP_USV_STS_PLAY) + 1);
   fc_com_UsbOnsSetRand(Number(bf_sts_Usv.STUP_USV_STS_RAND));
   fc_com_UsbOnsSetRpt(Number(bf_sts_Usv.STUP_USV_STS_RPT));
}
function fc_com_OnsSetStsIpd()
{
   fc_com_OnsIpdSetPauseStr();
   _root.Ons_Mc.title_text.text = bf_sts_Ipd.STUP_IPD_STS_SNGTXT;
   _root.Ons_Mc.album_text.text = bf_sts_Ipd.STUP_IPD_STS_ABMTXT;
   fc_com_IpdOnsSetTrk(bf_sts_Ipd.STUP_IPD_STS_ATRTRK,bf_sts_Ipd.STUP_IPD_STS_TRKNUM,bf_sts_Ipd.STUP_IPD_STS_TRKCNT);
   fc_com_IpdOnsSetTim(bf_sts_Ipd.STUP_IPD_STS_ATRTIME,bf_sts_Ipd.STUP_IPD_STS_PLYHOUR,bf_sts_Ipd.STUP_IPD_STS_PLYMIN,bf_sts_Ipd.STUP_IPD_STS_PLYSEC);
   switch(Number(bf_sts_Ipd.STUP_IPD_STS_RPT))
   {
      case 1:
         _root.Ons_Mc.repeat_mc.gotoAndStop(RPT_FRM_RPT);
         break;
      case 0:
      default:
         _root.Ons_Mc.repeat_mc.gotoAndStop(RPT_FRM_OFF);
   }
   switch(Number(bf_sts_Ipd.STUP_IPD_STS_SHFL))
   {
      case 1:
         _root.Ons_Mc.shuffle_mc.gotoAndStop(RAND_FRM_RAND);
         return;
      case 2:
         _root.Ons_Mc.shuffle_mc.gotoAndStop(RAND_FRM_ALBM);
         return;
      case 0:
      default:
         _root.Ons_Mc.shuffle_mc.gotoAndStop(RAND_FRM_OFF);
         return;
   }
}
function fc_com_OnsSetStsIpv()
{
   _root.Ons_Mc.shuffle_mc.gotoAndStop(RAND_FRM_OFF);
   _root.Ons_Mc.repeat_mc.gotoAndStop(RPT_FRM_RPT);
   fc_com_OnsIpvSetPauseStr();
   _root.Ons_Mc.title_text.text = "";
   fc_com_IpdOnsSetTrk(bf_sts_Ipv.STUP_IPV_STS_ATRTRK,bf_sts_Ipv.STUP_IPV_STS_TRKNUM,bf_sts_Ipv.STUP_IPV_STS_TRKCNT);
   fc_com_IpdOnsSetTim(bf_sts_Ipv.STUP_IPD_STS_ATRTIME,bf_sts_Ipv.STUP_IPV_STS_PLYHOUR,bf_sts_Ipv.STUP_IPV_STS_PLYMIN,bf_sts_Ipv.STUP_IPV_STS_PLYSEC);
}
function fc_com_OnsSetStsBta()
{
   fc_com_OnsBtaSetPauseStr();
   if(S_DRW_DSPBAS_BTA_NON == bf_sts_Bta.STUP_BTA_STS_CURMOD)
   {
      _root.Ons_Mc.over_mc.gotoAndStop(4);
      _root.Ons_Mc.over_mc.bta_noconn_text.text = bf_sts_Bta.STUP_BTA_STR_NCN;
      fc_com_OverMcSkinChg();
      if(Number(bf_sts_Bta.STUP_BTA_STS_ATRBT) == _root.DRW_STSATR_OFF)
      {
         _root.Ons_Mc.over_mc.bta_bt_mc.gotoAndStop(Number(bf_sts_Bta.STUP_BTA_STS_BTL));
      }
      else
      {
         _root.Ons_Mc.over_mc.bta_bt_mc.gotoAndStop(1);
      }
   }
   else if(S_DRW_DSPBAS_BTA_CON == bf_sts_Bta.STUP_BTA_STS_CURMOD)
   {
      _root.Ons_Mc.conn_text.text = bf_sts_Bta.STUP_BTA_STR_CON;
      _root.Ons_Mc.title_text.text = "";
   }
   else
   {
      _root.Ons_Mc.conn_text.text = "";
      _root.Ons_Mc.title_text.text = bf_sts_Bta.STUP_BTA_STS_TRACKNAME;
   }
   fc_com_BtaOnsSetTrk();
   fc_com_BtaOnsSetTim();
   if(Number(bf_sts_Bta.STUP_BTA_STS_ATRBATT) == _root.DRW_STSATR_OFF)
   {
      _root.Ons_Mc.bta_bat_mc.gotoAndStop(Number(bf_sts_Bta.STUP_BTA_STS_BATTERY));
   }
   else
   {
      _root.Ons_Mc.bta_bat_mc.gotoAndStop(1);
   }
   if(Number(bf_sts_Bta.STUP_BTA_STS_ATRBT) == _root.DRW_STSATR_OFF)
   {
      _root.Ons_Mc.bta_bt_mc.gotoAndStop(Number(bf_sts_Bta.STUP_BTA_STS_BTL));
   }
   else
   {
      _root.Ons_Mc.bta_bt_mc.gotoAndStop(1);
   }
   if(Number(bf_sts_Bta.STUP_BTA_STS_RAND) == 2)
   {
      _root.Ons_Mc.random_mc.gotoAndStop(_global.nIndiNormal);
   }
   else
   {
      _root.Ons_Mc.random_mc.gotoAndStop(_global.nIndiClear);
   }
   if(Number(bf_sts_Bta.STUP_BTA_STS_RPT) == 2)
   {
      _root.Ons_Mc.repeat_mc.gotoAndStop(_global.nIndiNormal);
   }
   else
   {
      _root.Ons_Mc.repeat_mc.gotoAndStop(_global.nIndiClear);
   }
}
function fc_com_OnsSetStsBthf()
{
   fc_com_OnsSetMuteStr();
   switch(Number(bf_sts_HfTel.STUP_HFTEL_STS_MOD))
   {
      case DRW_BLTEL_MOD_COMMIN:
      case DRW_BLTEL_MOD_COMMOUT:
      case DRW_BLTEL_MOD_CALL:
      case DRW_BLTEL_MOD_RECV:
         _root.Ons_Mc.bthf_phoneName_text.text = bf_sts_HfTel.STUP_HFTEL_STS_TELNAME;
         _root.Ons_Mc.bthf_state_text.text = bf_sts_HfTel.STUP_HFTEL_STS_TTL;
         _root.Ons_Mc.bthf_bt_mc.gotoAndStop(Number(bf_sts_HfTel.STUP_HFTEL_STS_BLT));
         _root.Ons_Mc.bthf_bat_mc.gotoAndStop(Number(bf_sts_HfTel.STUP_HFTEL_STS_BAT));
         _root.Ons_Mc.bthf_signal_mc.gotoAndStop(Number(bf_sts_HfTel.STUP_HFTEL_STS_ANT));
         _root.Ons_Mc.bthf_rm_mc.gotoAndStop(Number(bf_sts_HfTel.STUP_HFTEL_STS_RMA));
   }
   switch(Number(bf_sts_HfTel.STUP_HFTEL_STS_MOD))
   {
      case DRW_BLTEL_MOD_COMMIN:
      case DRW_BLTEL_MOD_COMMOUT:
         fc_com_BthfOnsSetTim();
   }
   switch(Number(bf_sts_com.STUP_COM_DSPLNG))
   {
      case M_SET_LNG_SLO:
         _root.Ons_Mc.Phone_Ons.gotoAndStop(2);
         return;
      case M_SET_LNG_CZE:
         _root.Ons_Mc.Phone_Ons.gotoAndStop(3);
         return;
      case M_SET_LNG_RUS:
      case M_SET_LNG_UKR:
         _root.Ons_Mc.Phone_Ons.gotoAndStop(4);
         return;
      case M_SET_LNG_GRE:
         _root.Ons_Mc.Phone_Ons.gotoAndStop(5);
         return;
      case M_SET_LNG_FIN:
         _root.Ons_Mc.Phone_Ons.gotoAndStop(6);
         return;
      case M_SET_LNG_DUT:
         _root.Ons_Mc.Phone_Ons.gotoAndStop(7);
         return;
      case M_SET_LNG_ESP_EU:
         _root.Ons_Mc.Phone_Ons.gotoAndStop(8);
         return;
      case M_SET_LNG_GER:
      case M_SET_LNG_SWE:
      case M_SET_LNG_NOR:
      case M_SET_LNG_DAN:
      case M_SET_LNG_POL:
      case M_SET_LNG_TUR:
      case M_SET_LNG_HUN:
      case M_SET_LNG_ROM:
         _root.Ons_Mc.Phone_Ons.gotoAndStop(9);
         return;
      case M_SET_LNG_ITA:
      case M_SET_LNG_POR:
         _root.Ons_Mc.Phone_Ons.gotoAndStop(10);
         return;
      case M_SET_LNG_FRN_EU:
         _root.Ons_Mc.Phone_Ons.gotoAndStop(11);
         return;
      case M_SET_LNG_ESP_NA:
         _root.Ons_Mc.Phone_Ons.gotoAndStop(12);
         return;
      case M_SET_LNG_FRN_NA:
         _root.Ons_Mc.Phone_Ons.gotoAndStop(13);
         return;
      default:
         _root.Ons_Mc.Phone_Ons.gotoAndStop(1);
         return;
   }
}
function fc_com_OnsSetStsXm()
{
   var _loc4_;
   var _loc2_;
   var _loc3_;
   var _loc5_;
   fc_com_OnsSetMuteStr();
   _root.Ons_Mc.sat_text1.text = bf_sts_Sat.STUP_XM_STS_BAND;
   if(0 == Number(bf_sts_Sat.STUP_XM_STS_CHNO))
   {
      _root.Ons_Mc.sat_text2.text = bf_sts_Sat.STUP_XM_STS_CHNAME;
      _root.Ons_Mc.xm_ch1_mc.gotoAndStop(1);
      _root.Ons_Mc.xm_ch2_mc.gotoAndStop(1);
      _root.Ons_Mc.xm_ch3_mc.gotoAndStop(2);
      _root.Ons_Mc.xm_ch_mc._x = 129;
      _root.Ons_Mc.xm_pchnum_mc.gotoAndStop("NONE");
      _root.Ons_Mc.sat_text5.text = "";
      switch(Number(bf_sts_com.STUP_COM_DSPLNG))
      {
         case M_SET_LNG_ENG_NA:
            _root.Ons_Mc.xm_ch_mc.gotoAndStop("US");
            break;
         case M_SET_LNG_FRN_NA:
            _root.Ons_Mc.xm_ch_mc.gotoAndStop("NFrance");
            break;
         case M_SET_LNG_ESP_NA:
            _root.Ons_Mc.xm_ch_mc.gotoAndStop("NSpain");
            break;
         default:
            _root.Ons_Mc.xm_ch_mc.gotoAndStop("NONE");
      }
   }
   else
   {
      _root.Ons_Mc.sat_text2.text = bf_sts_Sat.STUP_XM_STS_CHNAME;
      _loc4_ = Number(bf_sts_Sat.STUP_XM_STS_CHNO);
      _loc2_ = _loc4_ / 100 >> 0;
      _loc3_ = (_loc4_ - _loc2_ * 100) / 10 >> 0;
      _loc5_ = _loc4_ - _loc2_ * 100 - _loc3_ * 10 >> 0;
      if(_loc2_ == 0)
      {
         _root.Ons_Mc.xm_ch1_mc.gotoAndStop(1);
      }
      else
      {
         _root.Ons_Mc.xm_ch1_mc.gotoAndStop(_loc2_ + 2);
      }
      if(_loc3_ == 0 && _loc2_ == 0)
      {
         _root.Ons_Mc.xm_ch2_mc.gotoAndStop(1);
      }
      else
      {
         _root.Ons_Mc.xm_ch2_mc.gotoAndStop(_loc3_ + 2);
      }
      _root.Ons_Mc.xm_ch3_mc.gotoAndStop(_loc5_ + 2);
      _root.Ons_Mc.xm_ch_mc._x = 107;
      switch(Number(bf_sts_com.STUP_COM_DSPLNG))
      {
         case M_SET_LNG_ENG_NA:
            _root.Ons_Mc.xm_ch_mc.gotoAndStop("US");
            break;
         case M_SET_LNG_FRN_NA:
            _root.Ons_Mc.xm_ch_mc.gotoAndStop("NFrance");
            break;
         case M_SET_LNG_ESP_NA:
            _root.Ons_Mc.xm_ch_mc.gotoAndStop("NSpain");
            break;
         default:
            _root.Ons_Mc.xm_ch_mc.gotoAndStop("NONE");
      }
      switch(Number(bf_sts_Sat.STUP_XM_STS_PCHNO))
      {
         case 1:
            _root.Ons_Mc.xm_pchnum_mc.gotoAndStop("PCH1");
            break;
         case 2:
            _root.Ons_Mc.xm_pchnum_mc.gotoAndStop("PCH2");
            break;
         case 3:
            _root.Ons_Mc.xm_pchnum_mc.gotoAndStop("PCH3");
            break;
         case 4:
            _root.Ons_Mc.xm_pchnum_mc.gotoAndStop("PCH4");
            break;
         case 5:
            _root.Ons_Mc.xm_pchnum_mc.gotoAndStop("PCH5");
            break;
         case 6:
            _root.Ons_Mc.xm_pchnum_mc.gotoAndStop("PCH6");
            break;
         default:
            _root.Ons_Mc.xm_pchnum_mc.gotoAndStop("NONE");
      }
      switch(Number(bf_sts_com.STUP_COM_DSPLNG))
      {
         case M_SET_LNG_ENG_NA:
            _root.Ons_Mc.xm_pchnum_mc.mlng_mc.gotoAndStop("ENG_NA");
            break;
         case M_SET_LNG_FRN_NA:
            _root.Ons_Mc.xm_pchnum_mc.mlng_mc.gotoAndStop("FRN_NA");
            break;
         case M_SET_LNG_ESP_NA:
            _root.Ons_Mc.xm_pchnum_mc.mlng_mc.gotoAndStop("ESP_NA");
            break;
         default:
            _root.Ons_Mc.xm_pchnum_mc.mlng_mc.gotoAndStop("NONE");
      }
      _root.Ons_Mc.sat_text5.text = bf_sts_Sat.STUP_XM_STS_CATEGORY;
   }
}
function fc_com_OnsSetStsExt()
{
   switch(Number(bf_sts_com.STUP_COM_DSPLNG))
   {
      case M_SET_LNG_GER:
         _root.Ons_Mc.Avin_Ons.gotoAndStop(2);
         return;
      case M_SET_LNG_POL:
         _root.Ons_Mc.Avin_Ons.gotoAndStop(3);
         return;
      default:
         _root.Ons_Mc.Avin_Ons.gotoAndStop(1);
         return;
   }
}
function fc_com_OnsSetStsAdooff()
{
   _root.Ons_Mc.off_text.text = bf_sts_Off.STUP_OFF_STR_OSTTL;
}
function fc_com_OnsSetStsAux()
{
   fc_com_OnsSetMuteStr();
   _root.Ons_Mc.aux_text.text = bf_sts_Aux.STUP_AUX_STR_DSPCON;
}
function fc_com_OnsSetStsFme2()
{
   _root.Ons_Mc.fme2_title_text.text = bf_sts_Fme.STUP_FM_STR_DSPTXT;
   _root.Ons_Mc.fme2_rds_txt.text = bf_sts_Fme.STUP_FM_STS_RDSTXT;
}
function fc_com_OnsSetStsNonSound(mod, str)
{
   _root.Ons_Mc.non_sound_mc.gotoAndStop(mod);
   _root.Ons_Mc.non_sound_mc.text = str;
}
function fc_com_AmOnsSetFrq(frq)
{
   var _loc0_;
   if(frq.length != 0)
   {
      if((_loc0_ = frq.length) !== 4)
      {
         _root.Ons_Mc.am_frq1_mc.gotoAndStop(1);
         _root.Ons_Mc.am_frq2_mc.gotoAndStop(1);
         _root.Ons_Mc.am_frq3_mc.gotoAndStop(1);
         _root.Ons_Mc.am_frq4_mc.gotoAndStop(2);
      }
      else
      {
         if(frq.charAt(0) == " ")
         {
            _root.Ons_Mc.am_frq1_mc.gotoAndStop(1);
         }
         else
         {
            _root.Ons_Mc.am_frq1_mc.gotoAndStop(Number(frq.charAt(0)) + 2);
         }
         if(frq1.charAt(1) == " ")
         {
            _root.Ons_Mc.am_frq2_mc.gotoAndStop(1);
         }
         else
         {
            _root.Ons_Mc.am_frq2_mc.gotoAndStop(Number(frq.charAt(1)) + 2);
         }
         if(frq1.charAt(2) == " ")
         {
            _root.Ons_Mc.am_frq3_mc.gotoAndStop(1);
         }
         else
         {
            _root.Ons_Mc.am_frq3_mc.gotoAndStop(Number(frq.charAt(2)) + 2);
         }
         if(frq1.charAt(3) == " ")
         {
            _root.Ons_Mc.am_frq4_mc.gotoAndStop(1);
         }
         else
         {
            _root.Ons_Mc.am_frq4_mc.gotoAndStop(Number(frq.charAt(3)) + 2);
         }
      }
      _root.Ons_Mc.am_kHz_mc.gotoAndStop(2);
   }
   else
   {
      _root.Ons_Mc.am_frq1_mc.gotoAndStop(1);
      _root.Ons_Mc.am_frq2_mc.gotoAndStop(1);
      _root.Ons_Mc.am_frq3_mc.gotoAndStop(1);
      _root.Ons_Mc.am_frq4_mc.gotoAndStop(1);
      _root.Ons_Mc.am_kHz_mc.gotoAndStop(1);
   }
}
function fc_com_FmOnsSetFrq(frq)
{
   var _loc3_;
   var _loc2_;
   var _loc4_;
   _loc3_ = frq.split(".");
   len = _loc3_[1].length;
   _loc2_ = _loc3_[0];
   _loc4_ = _loc3_[1];
   var _loc0_;
   if(frq.length != 0)
   {
      if((_loc0_ = _loc2_.length) !== 3)
      {
         _root.Ons_Mc.frq1_mc.gotoAndStop(1);
         _root.Ons_Mc.frq2_mc.gotoAndStop(1);
         _root.Ons_Mc.frq3_mc.gotoAndStop(2);
      }
      else
      {
         if(_loc2_.charAt(0) == " ")
         {
            _root.Ons_Mc.frq1_mc.gotoAndStop(1);
         }
         else
         {
            _root.Ons_Mc.frq1_mc.gotoAndStop(Number(_loc2_.charAt(0)) + 2);
         }
         if(_loc2_.charAt(1) == " ")
         {
            _root.Ons_Mc.frq2_mc.gotoAndStop(1);
         }
         else
         {
            _root.Ons_Mc.frq2_mc.gotoAndStop(Number(_loc2_.charAt(1)) + 2);
         }
         if(_loc2_.charAt(2) == " ")
         {
            _root.Ons_Mc.frq3_mc.gotoAndStop(1);
         }
         else
         {
            _root.Ons_Mc.frq3_mc.gotoAndStop(Number(_loc2_.charAt(2)) + 2);
         }
      }
      if((_loc0_ = _loc4_.length) !== 1)
      {
         _root.Ons_Mc.frq4_mc.gotoAndStop(2);
         _root.Ons_Mc.frq5_mc.gotoAndStop(1);
      }
      else
      {
         _root.Ons_Mc.frq4_mc.gotoAndStop(Number(_loc4_.charAt(0)) + 2);
         _root.Ons_Mc.frq5_mc.gotoAndStop(1);
      }
      _root.Ons_Mc.MHz_mc.gotoAndStop(2);
      _root.Ons_Mc.dot_mc.gotoAndStop(2);
   }
   else
   {
      _root.Ons_Mc.frq1_mc.gotoAndStop(1);
      _root.Ons_Mc.frq2_mc.gotoAndStop(1);
      _root.Ons_Mc.frq3_mc.gotoAndStop(1);
      _root.Ons_Mc.frq4_mc.gotoAndStop(1);
      _root.Ons_Mc.frq5_mc.gotoAndStop(1);
      _root.Ons_Mc.dot_mc.gotoAndStop(1);
      _root.Ons_Mc.MHz_mc.gotoAndStop(1);
   }
}
function fc_com_FmeOnsSetFrq(frq)
{
   var _loc4_;
   var _loc2_;
   var _loc3_;
   _loc4_ = frq.split(".");
   len = _loc4_[1].length;
   _loc2_ = _loc4_[0];
   _loc3_ = _loc4_[1];
   var _loc0_;
   if(frq.length != 0)
   {
      if((_loc0_ = _loc2_.length) !== 3)
      {
         _root.Ons_Mc.frq1_mc.gotoAndStop(1);
         _root.Ons_Mc.frq2_mc.gotoAndStop(1);
         _root.Ons_Mc.frq3_mc.gotoAndStop(2);
      }
      else
      {
         if(_loc2_.charAt(0) == " ")
         {
            _root.Ons_Mc.frq1_mc.gotoAndStop(1);
         }
         else
         {
            _root.Ons_Mc.frq1_mc.gotoAndStop(Number(_loc2_.charAt(0)) + 2);
         }
         if(_loc2_.charAt(1) == " ")
         {
            _root.Ons_Mc.frq2_mc.gotoAndStop(1);
         }
         else
         {
            _root.Ons_Mc.frq2_mc.gotoAndStop(Number(_loc2_.charAt(1)) + 2);
         }
         if(_loc2_.charAt(2) == " ")
         {
            _root.Ons_Mc.frq3_mc.gotoAndStop(1);
         }
         else
         {
            _root.Ons_Mc.frq3_mc.gotoAndStop(Number(_loc2_.charAt(2)) + 2);
         }
      }
      switch(_loc3_.length)
      {
         case 2:
            _root.Ons_Mc.frq4_mc.gotoAndStop(Number(_loc3_.charAt(0)) + 2);
            _root.Ons_Mc.frq5_mc.gotoAndStop(Number(_loc3_.charAt(1)) + 2);
            break;
         case 1:
            _root.Ons_Mc.frq4_mc.gotoAndStop(Number(_loc3_.charAt(0)) + 2);
            _root.Ons_Mc.frq5_mc.gotoAndStop(1);
            break;
         default:
            _root.Ons_Mc.frq4_mc.gotoAndStop(2);
            _root.Ons_Mc.frq5_mc.gotoAndStop(1);
      }
      _root.Ons_Mc.MHz_mc.gotoAndStop(2);
      _root.Ons_Mc.dot_mc.gotoAndStop(2);
      if(_loc3_.length == 1)
      {
         _root.Ons_Mc.frq1_mc._x = 94;
         _root.Ons_Mc.frq2_mc._x = 105;
         _root.Ons_Mc.frq3_mc._x = 116;
         _root.Ons_Mc.frq4_mc._x = 132;
         _root.Ons_Mc.dot_mc._x = 127;
      }
   }
   else
   {
      _root.Ons_Mc.frq1_mc.gotoAndStop(1);
      _root.Ons_Mc.frq2_mc.gotoAndStop(1);
      _root.Ons_Mc.frq3_mc.gotoAndStop(1);
      _root.Ons_Mc.frq4_mc.gotoAndStop(1);
      _root.Ons_Mc.frq5_mc.gotoAndStop(1);
      _root.Ons_Mc.dot_mc.gotoAndStop(1);
      _root.Ons_Mc.MHz_mc.gotoAndStop(1);
   }
}
function fc_com_CdOnsSetTim()
{
   var _loc2_;
   var _loc5_;
   var _loc4_;
   var _loc3_;
   if(Number(bf_sts_Cd.STUP_CDP_STS_ATRTIME) == DRW_STSATR_CLR)
   {
      _root.Ons_Mc.cd_hourm_mc.gotoAndStop(1);
      _root.Ons_Mc.cd_hour1_mc.gotoAndStop(1);
      _root.Ons_Mc.cd_hour2_mc.gotoAndStop(1);
      _root.Ons_Mc.cd_hour_mc.gotoAndStop(1);
      _root.Ons_Mc.cd_minm_mc.gotoAndStop(1);
      _root.Ons_Mc.cd_min1_mc.gotoAndStop(1);
      _root.Ons_Mc.cd_min2_mc.gotoAndStop(1);
      _root.Ons_Mc.cd_min_mc.gotoAndStop(1);
      _root.Ons_Mc.cd_sec1_mc.gotoAndStop(1);
      _root.Ons_Mc.cd_sec2_mc.gotoAndStop(1);
      _root.Ons_Mc.cd_sec_mc.gotoAndStop(1);
      return undefined;
   }
   if(bf_sts_Cd.STUP_CDP_STS_PLYHOUR == "")
   {
      _root.Ons_Mc.cd_hourm_mc.gotoAndStop(1);
      _root.Ons_Mc.cd_hour1_mc.gotoAndStop(1);
      _root.Ons_Mc.cd_hour2_mc.gotoAndStop(1);
      _root.Ons_Mc.cd_hour_mc.gotoAndStop(1);
   }
   else
   {
      if(bf_sts_Cd.STUP_CDP_STS_PLYHOUR.substr(0,1) == "-")
      {
         _loc2_ = bf_sts_Cd.STUP_CDP_STS_PLYHOUR.substr(1,bf_sts_Cd.STUP_CDP_STS_PLYHOUR.length - 1);
         _loc4_ = _loc2_ / 10 >> 0;
         _loc3_ = _loc2_ % 10 >> 0;
         if(_loc2_ >= 10)
         {
            _root.Ons_Mc.cd_hourm_mc.gotoAndStop(12);
            _root.Ons_Mc.cd_hour1_mc.gotoAndStop(_loc4_ + 2);
            _root.Ons_Mc.cd_hour2_mc.gotoAndStop(_loc3_ + 2);
         }
         else
         {
            _root.Ons_Mc.cd_hourm_mc.gotoAndStop(1);
            _root.Ons_Mc.cd_hour1_mc.gotoAndStop(12);
            _root.Ons_Mc.cd_hour2_mc.gotoAndStop(_loc3_ + 2);
         }
      }
      else
      {
         _loc2_ = Number(bf_sts_Cd.STUP_CDP_STS_PLYHOUR);
         _loc4_ = _loc2_ / 10 >> 0;
         _loc3_ = _loc2_ % 10 >> 0;
         _root.Ons_Mc.cd_hourm_mc.gotoAndStop(1);
         if(_loc2_ >= 10)
         {
            _root.Ons_Mc.cd_hour1_mc.gotoAndStop(_loc4_ + 2);
            _root.Ons_Mc.cd_hour2_mc.gotoAndStop(_loc3_ + 2);
         }
         else
         {
            _root.Ons_Mc.cd_hour1_mc.gotoAndStop(1);
            _root.Ons_Mc.cd_hour2_mc.gotoAndStop(_loc3_ + 2);
         }
      }
      _root.Ons_Mc.cd_hour_mc.gotoAndStop(2);
   }
   if(bf_sts_Cd.STUP_CDP_STS_PLYMIN.substr(0,1) == "-")
   {
      _loc2_ = bf_sts_Cd.STUP_CDP_STS_PLYMIN.substr(1,bf_sts_Cd.STUP_CDP_STS_PLYMIN.length - 1);
      _loc4_ = _loc2_ / 10 >> 0;
      _loc3_ = _loc2_ % 10 >> 0;
      if(_loc2_ >= 10)
      {
         _root.Ons_Mc.cd_minm_mc.gotoAndStop(12);
         _root.Ons_Mc.cd_min1_mc.gotoAndStop(_loc4_ + 2);
         _root.Ons_Mc.cd_min2_mc.gotoAndStop(_loc3_ + 2);
      }
      else
      {
         _root.Ons_Mc.cd_minm_mc.gotoAndStop(1);
         _root.Ons_Mc.cd_min1_mc.gotoAndStop(12);
         _root.Ons_Mc.cd_min2_mc.gotoAndStop(_loc3_ + 2);
      }
   }
   else
   {
      _loc2_ = Number(bf_sts_Cd.STUP_CDP_STS_PLYMIN);
      _loc4_ = _loc2_ / 10 >> 0;
      _loc3_ = _loc2_ % 10 >> 0;
      _root.Ons_Mc.cd_minm_mc.gotoAndStop(1);
      if(_loc2_ >= 10)
      {
         _root.Ons_Mc.cd_min1_mc.gotoAndStop(_loc4_ + 2);
         _root.Ons_Mc.cd_min2_mc.gotoAndStop(_loc3_ + 2);
      }
      else if(bf_sts_Cd.STUP_CDP_STS_PLYHOUR == "")
      {
         _root.Ons_Mc.cd_min1_mc.gotoAndStop(1);
         _root.Ons_Mc.cd_min2_mc.gotoAndStop(_loc3_ + 2);
      }
      else
      {
         _root.Ons_Mc.cd_min1_mc.gotoAndStop(2);
         _root.Ons_Mc.cd_min2_mc.gotoAndStop(_loc3_ + 2);
      }
   }
   _root.Ons_Mc.cd_min_mc.gotoAndStop(2);
   _loc2_ = Number(bf_sts_Cd.STUP_CDP_STS_PLYSEC);
   _loc4_ = _loc2_ / 10 >> 0;
   _loc3_ = _loc2_ % 10 >> 0;
   if(_loc2_ >= 10)
   {
      _root.Ons_Mc.cd_sec1_mc.gotoAndStop(_loc4_ + 2);
      _root.Ons_Mc.cd_sec2_mc.gotoAndStop(_loc3_ + 2);
   }
   else
   {
      _root.Ons_Mc.cd_sec1_mc.gotoAndStop(2);
      _root.Ons_Mc.cd_sec2_mc.gotoAndStop(_loc3_ + 2);
   }
   _root.Ons_Mc.cd_sec_mc.gotoAndStop(2);
}
function fc_com_CdOnsSetTrk()
{
   var _loc4_;
   var _loc3_;
   var _loc5_;
   var _loc6_;
   if(Number(bf_sts_Cd.STUP_CDP_STS_ATRTRK) == DRW_STSATR_CLR)
   {
      _root.Ons_Mc.cd_trk1_mc.gotoAndStop(1);
      _root.Ons_Mc.cd_trk2_mc.gotoAndStop(1);
      _root.Ons_Mc.cd_trk3_mc.gotoAndStop(1);
      _root.Ons_Mc.cd_alltrk1_mc.gotoAndStop(1);
      _root.Ons_Mc.cd_alltrk2_mc.gotoAndStop(1);
      _root.Ons_Mc.cd_alltrk3_mc.gotoAndStop(1);
      _root.Ons_Mc.cd_slash_mc.gotoAndStop(_global.nIndiClear);
      return undefined;
   }
   _root.Ons_Mc.cd_slash_mc.gotoAndStop(_global.nIndiNormal);
   _loc4_ = Number(bf_sts_Cd.STUP_CDP_STS_TRKNUM);
   _loc3_ = _loc4_ / 100 >> 0;
   _loc5_ = (_loc4_ - _loc3_ * 100) / 10 >> 0;
   _loc6_ = _loc4_ - _loc3_ * 100 - _loc5_ * 10 >> 0;
   if(_loc3_ == 0)
   {
      _root.Ons_Mc.cd_trk1_mc.gotoAndStop(1);
   }
   else
   {
      _root.Ons_Mc.cd_trk1_mc.gotoAndStop(_loc3_ + 2);
   }
   if(_loc5_ == 0 && _loc3_ == 0)
   {
      _root.Ons_Mc.cd_trk2_mc.gotoAndStop(1);
   }
   else
   {
      _root.Ons_Mc.cd_trk2_mc.gotoAndStop(_loc5_ + 2);
   }
   _root.Ons_Mc.cd_trk3_mc.gotoAndStop(_loc6_ + 2);
   _loc4_ = Number(bf_sts_Cd.STUP_CDP_STS_TRKCNT);
   _loc3_ = _loc4_ / 100 >> 0;
   _loc5_ = (_loc4_ - _loc3_ * 100) / 10 >> 0;
   _loc6_ = _loc4_ - _loc3_ * 100 - _loc5_ * 10 >> 0;
   if(_loc4_ >= 100)
   {
      _root.Ons_Mc.cd_alltrk1_mc.gotoAndStop(_loc3_ + 2);
      _root.Ons_Mc.cd_alltrk2_mc.gotoAndStop(_loc5_ + 2);
      _root.Ons_Mc.cd_alltrk3_mc.gotoAndStop(_loc6_ + 2);
   }
   else if(_loc4_ >= 10)
   {
      _root.Ons_Mc.cd_alltrk1_mc.gotoAndStop(_loc5_ + 2);
      _root.Ons_Mc.cd_alltrk2_mc.gotoAndStop(_loc6_ + 2);
      _root.Ons_Mc.cd_alltrk3_mc.gotoAndStop(1);
   }
   else
   {
      _root.Ons_Mc.cd_alltrk1_mc.gotoAndStop(_loc6_ + 2);
      _root.Ons_Mc.cd_alltrk2_mc.gotoAndStop(1);
      _root.Ons_Mc.cd_alltrk3_mc.gotoAndStop(1);
   }
}
function fc_com_Mp3OnsSetTrk()
{
   var _loc3_;
   var _loc2_;
   var _loc4_;
   var _loc5_;
   if(Number(bf_sts_Mp3.STUP_MP3_STS_ATRTRK) == DRW_STSATR_CLR)
   {
      _root.Ons_Mc.mp3_trk1_mc.gotoAndStop(1);
      _root.Ons_Mc.mp3_trk2_mc.gotoAndStop(1);
      _root.Ons_Mc.mp3_trk3_mc.gotoAndStop(1);
      _root.Ons_Mc.mp3_alltrk1_mc.gotoAndStop(1);
      _root.Ons_Mc.mp3_alltrk2_mc.gotoAndStop(1);
      _root.Ons_Mc.mp3_alltrk3_mc.gotoAndStop(1);
      _root.Ons_Mc.mp3_slash_mc.gotoAndStop(1);
      return undefined;
   }
   _loc3_ = Number(bf_sts_Mp3.STUP_MP3_STS_TRKNUM);
   _loc2_ = _loc3_ / 100 >> 0;
   _loc4_ = (_loc3_ - _loc2_ * 100) / 10 >> 0;
   _loc5_ = _loc3_ - _loc2_ * 100 - _loc4_ * 10 >> 0;
   if(_loc2_ == 0)
   {
      _root.Ons_Mc.mp3_trk1_mc.gotoAndStop(1);
   }
   else
   {
      _root.Ons_Mc.mp3_trk1_mc.gotoAndStop(_loc2_ + 2);
   }
   if(_loc4_ == 0 && _loc2_ == 0)
   {
      _root.Ons_Mc.mp3_trk2_mc.gotoAndStop(1);
   }
   else
   {
      _root.Ons_Mc.mp3_trk2_mc.gotoAndStop(_loc4_ + 2);
   }
   _root.Ons_Mc.mp3_trk3_mc.gotoAndStop(_loc5_ + 2);
   _loc3_ = Number(bf_sts_Mp3.STUP_MP3_STS_TRKCNT);
   _loc2_ = _loc3_ / 100 >> 0;
   _loc4_ = (_loc3_ - _loc2_ * 100) / 10 >> 0;
   _loc5_ = _loc3_ - _loc2_ * 100 - _loc4_ * 10 >> 0;
   if(_loc3_ >= 100)
   {
      _root.Ons_Mc.mp3_alltrk1_mc.gotoAndStop(_loc2_ + 2);
      _root.Ons_Mc.mp3_alltrk2_mc.gotoAndStop(_loc4_ + 2);
      _root.Ons_Mc.mp3_alltrk3_mc.gotoAndStop(_loc5_ + 2);
   }
   else if(_loc3_ >= 10)
   {
      _root.Ons_Mc.mp3_alltrk1_mc.gotoAndStop(_loc4_ + 2);
      _root.Ons_Mc.mp3_alltrk2_mc.gotoAndStop(_loc5_ + 2);
      _root.Ons_Mc.mp3_alltrk3_mc.gotoAndStop(1);
   }
   else
   {
      _root.Ons_Mc.mp3_alltrk1_mc.gotoAndStop(_loc5_ + 2);
      _root.Ons_Mc.mp3_alltrk2_mc.gotoAndStop(1);
      _root.Ons_Mc.mp3_alltrk3_mc.gotoAndStop(1);
   }
   _root.Ons_Mc.mp3_slash_mc.gotoAndStop(2);
}
function fc_com_Mp3OnsSetTim()
{
   var _loc2_;
   var _loc5_;
   var _loc4_;
   var _loc3_;
   if(Number(bf_sts_Mp3.STUP_MP3_STS_ATRTIME) == DRW_STSATR_CLR)
   {
      _root.Ons_Mc.mp3_hourm_mc.gotoAndStop(1);
      _root.Ons_Mc.mp3_hour1_mc.gotoAndStop(1);
      _root.Ons_Mc.mp3_hour2_mc.gotoAndStop(1);
      _root.Ons_Mc.mp3_hour_mc.gotoAndStop(1);
      _root.Ons_Mc.mp3_minm_mc.gotoAndStop(1);
      _root.Ons_Mc.mp3_min1_mc.gotoAndStop(1);
      _root.Ons_Mc.mp3_min2_mc.gotoAndStop(1);
      _root.Ons_Mc.mp3_min_mc.gotoAndStop(1);
      _root.Ons_Mc.mp3_sec1_mc.gotoAndStop(1);
      _root.Ons_Mc.mp3_sec2_mc.gotoAndStop(1);
      _root.Ons_Mc.mp3_sec_mc.gotoAndStop(1);
      return undefined;
   }
   if(bf_sts_Mp3.STUP_MP3_STS_PLYHOUR == "")
   {
      _root.Ons_Mc.mp3_hourm_mc.gotoAndStop(1);
      _root.Ons_Mc.mp3_hour1_mc.gotoAndStop(1);
      _root.Ons_Mc.mp3_hour2_mc.gotoAndStop(1);
      _root.Ons_Mc.mp3_hour_mc.gotoAndStop(1);
   }
   else
   {
      if(bf_sts_Mp3.STUP_MP3_STS_PLYHOUR.substr(0,1) == "-")
      {
         _loc2_ = bf_sts_Mp3.STUP_MP3_STS_PLYHOUR.substr(1,bf_sts_Mp3.STUP_MP3_STS_PLYHOUR.length - 1);
         _loc4_ = _loc2_ / 10 >> 0;
         _loc3_ = _loc2_ % 10 >> 0;
         if(_loc2_ >= 10)
         {
            _root.Ons_Mc.mp3_hourm_mc.gotoAndStop(12);
            _root.Ons_Mc.mp3_hour1_mc.gotoAndStop(_loc4_ + 2);
            _root.Ons_Mc.mp3_hour2_mc.gotoAndStop(_loc3_ + 2);
         }
         else
         {
            _root.Ons_Mc.mp3_hourm_mc.gotoAndStop(1);
            _root.Ons_Mc.mp3_hour1_mc.gotoAndStop(12);
            _root.Ons_Mc.mp3_hour2_mc.gotoAndStop(_loc3_ + 2);
         }
      }
      else
      {
         _loc2_ = Number(bf_sts_Mp3.STUP_MP3_STS_PLYHOUR);
         _loc4_ = _loc2_ / 10 >> 0;
         _loc3_ = _loc2_ % 10 >> 0;
         _root.Ons_Mc.mp3_hourm_mc.gotoAndStop(1);
         if(_loc2_ >= 10)
         {
            _root.Ons_Mc.mp3_hour1_mc.gotoAndStop(_loc4_ + 2);
            _root.Ons_Mc.mp3_hour2_mc.gotoAndStop(_loc3_ + 2);
         }
         else
         {
            _root.Ons_Mc.mp3_hour1_mc.gotoAndStop(1);
            _root.Ons_Mc.mp3_hour2_mc.gotoAndStop(_loc3_ + 2);
         }
      }
      _root.Ons_Mc.mp3_hour_mc.gotoAndStop(2);
   }
   if(bf_sts_Mp3.STUP_MP3_STS_PLYMIN.substr(0,1) == "-")
   {
      _loc2_ = bf_sts_Mp3.STUP_MP3_STS_PLYMIN.substr(1,bf_sts_Mp3.STUP_MP3_STS_PLYMIN.length - 1);
      _loc4_ = _loc2_ / 10 >> 0;
      _loc3_ = _loc2_ % 10 >> 0;
      if(_loc2_ >= 10)
      {
         _root.Ons_Mc.mp3_minm_mc.gotoAndStop(12);
         _root.Ons_Mc.mp3_min1_mc.gotoAndStop(_loc4_ + 2);
         _root.Ons_Mc.mp3_min2_mc.gotoAndStop(_loc3_ + 2);
      }
      else
      {
         _root.Ons_Mc.mp3_minm_mc.gotoAndStop(1);
         _root.Ons_Mc.mp3_min1_mc.gotoAndStop(12);
         _root.Ons_Mc.mp3_min2_mc.gotoAndStop(_loc3_ + 2);
      }
   }
   else
   {
      _loc2_ = Number(bf_sts_Mp3.STUP_MP3_STS_PLYMIN);
      _loc4_ = _loc2_ / 10 >> 0;
      _loc3_ = _loc2_ % 10 >> 0;
      _root.Ons_Mc.mp3_minm_mc.gotoAndStop(1);
      if(_loc2_ >= 10)
      {
         _root.Ons_Mc.mp3_min1_mc.gotoAndStop(_loc4_ + 2);
         _root.Ons_Mc.mp3_min2_mc.gotoAndStop(_loc3_ + 2);
      }
      else if(bf_sts_Mp3.STUP_MP3_STS_PLYHOUR == "")
      {
         _root.Ons_Mc.mp3_min1_mc.gotoAndStop(1);
         _root.Ons_Mc.mp3_min2_mc.gotoAndStop(_loc3_ + 2);
      }
      else
      {
         _root.Ons_Mc.mp3_min1_mc.gotoAndStop(2);
         _root.Ons_Mc.mp3_min2_mc.gotoAndStop(_loc3_ + 2);
      }
   }
   _root.Ons_Mc.mp3_min_mc.gotoAndStop(2);
   _loc2_ = Number(bf_sts_Mp3.STUP_MP3_STS_PLYSEC);
   _loc4_ = _loc2_ / 10 >> 0;
   _loc3_ = _loc2_ % 10 >> 0;
   if(_loc2_ >= 10)
   {
      _root.Ons_Mc.mp3_sec1_mc.gotoAndStop(_loc4_ + 2);
      _root.Ons_Mc.mp3_sec2_mc.gotoAndStop(_loc3_ + 2);
   }
   else
   {
      _root.Ons_Mc.mp3_sec1_mc.gotoAndStop(2);
      _root.Ons_Mc.mp3_sec2_mc.gotoAndStop(_loc3_ + 2);
   }
   _root.Ons_Mc.mp3_sec_mc.gotoAndStop(2);
}
function fc_com_UsbOnsSetTrk(STS_ATRTRK, STS_TRKNUM, STS_TRKCNT)
{
   var _loc4_;
   var _loc3_;
   var _loc5_;
   var _loc6_;
   var _loc7_;
   if(Number(STS_ATRTRK) == DRW_STSATR_CLR)
   {
      _root.Ons_Mc.usb_trk1_mc.gotoAndStop(1);
      _root.Ons_Mc.usb_trk2_mc.gotoAndStop(1);
      _root.Ons_Mc.usb_trk3_mc.gotoAndStop(1);
      _root.Ons_Mc.usb_trk4_mc.gotoAndStop(1);
      _root.Ons_Mc.usb_alltrk1_mc.gotoAndStop(1);
      _root.Ons_Mc.usb_alltrk2_mc.gotoAndStop(1);
      _root.Ons_Mc.usb_alltrk3_mc.gotoAndStop(1);
      _root.Ons_Mc.usb_alltrk4_mc.gotoAndStop(1);
      _root.Ons_Mc.slash_mc.gotoAndStop(_global.nIndiClear);
      return undefined;
   }
   _root.Ons_Mc.slash_mc.gotoAndStop(_global.nIndiNormal);
   _loc4_ = Number(STS_TRKNUM);
   _loc3_ = _loc4_ / 1000 >> 0;
   _loc5_ = (_loc4_ - _loc3_ * 1000) / 100 >> 0;
   _loc6_ = (_loc4_ - _loc3_ * 1000 - _loc5_ * 100) / 10 >> 0;
   _loc7_ = _loc4_ - _loc3_ * 1000 - _loc5_ * 100 - _loc6_ * 10 >> 0;
   if(_loc3_ == 0)
   {
      _root.Ons_Mc.usb_trk1_mc.gotoAndStop(1);
   }
   else
   {
      _root.Ons_Mc.usb_trk1_mc.gotoAndStop(_loc3_ + 2);
   }
   if(_loc5_ == 0 && _loc3_ == 0)
   {
      _root.Ons_Mc.usb_trk2_mc.gotoAndStop(1);
   }
   else
   {
      _root.Ons_Mc.usb_trk2_mc.gotoAndStop(_loc5_ + 2);
   }
   if(_loc6_ == 0 && _loc5_ == 0 && _loc3_ == 0)
   {
      _root.Ons_Mc.usb_trk3_mc.gotoAndStop(1);
   }
   else
   {
      _root.Ons_Mc.usb_trk3_mc.gotoAndStop(_loc6_ + 2);
   }
   _root.Ons_Mc.usb_trk4_mc.gotoAndStop(_loc7_ + 2);
   _loc4_ = Number(STS_TRKCNT);
   _loc3_ = _loc4_ / 1000 >> 0;
   _loc5_ = (_loc4_ - _loc3_ * 1000) / 100 >> 0;
   _loc6_ = (_loc4_ - _loc3_ * 1000 - _loc5_ * 100) / 10 >> 0;
   _loc7_ = _loc4_ - _loc3_ * 1000 - _loc5_ * 100 - _loc6_ * 10 >> 0;
   if(_loc4_ >= 1000)
   {
      _root.Ons_Mc.usb_alltrk1_mc.gotoAndStop(_loc3_ + 2);
      _root.Ons_Mc.usb_alltrk2_mc.gotoAndStop(_loc5_ + 2);
      _root.Ons_Mc.usb_alltrk3_mc.gotoAndStop(_loc6_ + 2);
      _root.Ons_Mc.usb_alltrk4_mc.gotoAndStop(_loc7_ + 2);
   }
   else if(_loc4_ >= 100)
   {
      _root.Ons_Mc.usb_alltrk1_mc.gotoAndStop(_loc5_ + 2);
      _root.Ons_Mc.usb_alltrk2_mc.gotoAndStop(_loc6_ + 2);
      _root.Ons_Mc.usb_alltrk3_mc.gotoAndStop(_loc7_ + 2);
      _root.Ons_Mc.usb_alltrk4_mc.gotoAndStop(1);
   }
   else if(_loc4_ >= 10)
   {
      _root.Ons_Mc.usb_alltrk1_mc.gotoAndStop(_loc6_ + 2);
      _root.Ons_Mc.usb_alltrk2_mc.gotoAndStop(_loc7_ + 2);
      _root.Ons_Mc.usb_alltrk3_mc.gotoAndStop(1);
      _root.Ons_Mc.usb_alltrk4_mc.gotoAndStop(1);
   }
   else
   {
      _root.Ons_Mc.usb_alltrk1_mc.gotoAndStop(_loc7_ + 2);
      _root.Ons_Mc.usb_alltrk2_mc.gotoAndStop(1);
      _root.Ons_Mc.usb_alltrk3_mc.gotoAndStop(1);
      _root.Ons_Mc.usb_alltrk4_mc.gotoAndStop(1);
   }
}
function fc_com_UsbOnsSetTim(STS_ATRTIME, STS_PLYHOUR, STS_PLYMIN, STS_PLYSEC)
{
   var _loc2_;
   var _loc8_;
   var _loc4_;
   var _loc3_;
   if(Number(STS_ATRTIME) == DRW_STSATR_CLR)
   {
      _root.Ons_Mc.usb_hourm_mc.gotoAndStop(1);
      _root.Ons_Mc.usb_hour1_mc.gotoAndStop(1);
      _root.Ons_Mc.usb_hour2_mc.gotoAndStop(1);
      _root.Ons_Mc.hour_mc.gotoAndStop(1);
      _root.Ons_Mc.usb_minm_mc.gotoAndStop(1);
      _root.Ons_Mc.usb_min1_mc.gotoAndStop(1);
      _root.Ons_Mc.usb_min2_mc.gotoAndStop(1);
      _root.Ons_Mc.min_mc.gotoAndStop(1);
      _root.Ons_Mc.usb_sec1_mc.gotoAndStop(1);
      _root.Ons_Mc.usb_sec2_mc.gotoAndStop(1);
      _root.Ons_Mc.sec_mc.gotoAndStop(1);
      return undefined;
   }
   if(STS_PLYHOUR == "")
   {
      _root.Ons_Mc.usb_hourm_mc.gotoAndStop(1);
      _root.Ons_Mc.usb_hour1_mc.gotoAndStop(1);
      _root.Ons_Mc.usb_hour2_mc.gotoAndStop(1);
      _root.Ons_Mc.hour_mc.gotoAndStop(1);
   }
   else
   {
      if(STS_PLYHOUR.substr(0,1) == "-")
      {
         _loc2_ = Number(STS_PLYHOUR.substr(1,STS_PLYHOUR.length - 1));
         _loc4_ = _loc2_ / 10 >> 0;
         _loc3_ = _loc2_ % 10 >> 0;
         if(_loc2_ >= 10)
         {
            _root.Ons_Mc.usb_hourm_mc.gotoAndStop(12);
            _root.Ons_Mc.usb_hour1_mc.gotoAndStop(_loc4_ + 2);
            _root.Ons_Mc.usb_hour2_mc.gotoAndStop(_loc3_ + 2);
         }
         else
         {
            _root.Ons_Mc.usb_hourm_mc.gotoAndStop(1);
            _root.Ons_Mc.usb_hour1_mc.gotoAndStop(12);
            _root.Ons_Mc.usb_hour2_mc.gotoAndStop(_loc3_ + 2);
         }
      }
      else
      {
         _loc2_ = Number(STS_PLYHOUR);
         _loc4_ = _loc2_ / 10 >> 0;
         _loc3_ = _loc2_ % 10 >> 0;
         _root.Ons_Mc.usb_hourm_mc.gotoAndStop(1);
         if(_loc2_ >= 10)
         {
            _root.Ons_Mc.usb_hour1_mc.gotoAndStop(_loc4_ + 2);
            _root.Ons_Mc.usb_hour2_mc.gotoAndStop(_loc3_ + 2);
         }
         else
         {
            _root.Ons_Mc.usb_hour1_mc.gotoAndStop(1);
            _root.Ons_Mc.usb_hour2_mc.gotoAndStop(_loc3_ + 2);
         }
      }
      _root.Ons_Mc.hour_mc.gotoAndStop(2);
   }
   if(STS_PLYMIN.substr(0,1) == "-")
   {
      _loc2_ = Number(STS_PLYMIN.substr(1,bf_sts_Usb.STUP_USB_STS_PLYMIN.length - 1));
      _loc4_ = _loc2_ / 10 >> 0;
      _loc3_ = _loc2_ % 10 >> 0;
      if(_loc2_ >= 10)
      {
         _root.Ons_Mc.usb_minm_mc.gotoAndStop(12);
         _root.Ons_Mc.usb_min1_mc.gotoAndStop(_loc4_ + 2);
         _root.Ons_Mc.usb_min2_mc.gotoAndStop(_loc3_ + 2);
      }
      else
      {
         _root.Ons_Mc.usb_minm_mc.gotoAndStop(1);
         _root.Ons_Mc.usb_min1_mc.gotoAndStop(12);
         _root.Ons_Mc.usb_min2_mc.gotoAndStop(_loc3_ + 2);
      }
   }
   else
   {
      _loc2_ = Number(STS_PLYMIN);
      _loc4_ = _loc2_ / 10 >> 0;
      _loc3_ = _loc2_ % 10 >> 0;
      _root.Ons_Mc.usb_minm_mc.gotoAndStop(1);
      if(_loc2_ >= 10)
      {
         _root.Ons_Mc.usb_min1_mc.gotoAndStop(_loc4_ + 2);
         _root.Ons_Mc.usb_min2_mc.gotoAndStop(_loc3_ + 2);
      }
      else if(STS_PLYHOUR == "")
      {
         _root.Ons_Mc.usb_min1_mc.gotoAndStop(1);
         _root.Ons_Mc.usb_min2_mc.gotoAndStop(_loc3_ + 2);
      }
      else
      {
         _root.Ons_Mc.usb_min1_mc.gotoAndStop(2);
         _root.Ons_Mc.usb_min2_mc.gotoAndStop(_loc3_ + 2);
      }
   }
   _root.Ons_Mc.min_mc.gotoAndStop(2);
   _loc2_ = Number(STS_PLYSEC);
   _loc4_ = _loc2_ / 10 >> 0;
   _loc3_ = _loc2_ % 10 >> 0;
   if(_loc2_ >= 10)
   {
      _root.Ons_Mc.usb_sec1_mc.gotoAndStop(_loc4_ + 2);
      _root.Ons_Mc.usb_sec2_mc.gotoAndStop(_loc3_ + 2);
   }
   else
   {
      _root.Ons_Mc.usb_sec1_mc.gotoAndStop(2);
      _root.Ons_Mc.usb_sec2_mc.gotoAndStop(_loc3_ + 2);
   }
   _root.Ons_Mc.sec_mc.gotoAndStop(2);
}
function fc_com_IpdOnsSetTrk(STS_ATRTRK, STS_TRKNUM, STS_TRKCNT)
{
   var _loc4_;
   var _loc3_;
   var _loc5_;
   var _loc6_;
   var _loc7_;
   if(Number(STS_ATRTRK) == DRW_STSATR_CLR)
   {
      _root.Ons_Mc.ipod_trk1_mc.gotoAndStop(1);
      _root.Ons_Mc.ipod_trk2_mc.gotoAndStop(1);
      _root.Ons_Mc.ipod_trk3_mc.gotoAndStop(1);
      _root.Ons_Mc.ipod_trk4_mc.gotoAndStop(1);
      _root.Ons_Mc.ipod_alltrk1_mc.gotoAndStop(1);
      _root.Ons_Mc.ipod_alltrk2_mc.gotoAndStop(1);
      _root.Ons_Mc.ipod_alltrk3_mc.gotoAndStop(1);
      _root.Ons_Mc.ipod_alltrk4_mc.gotoAndStop(1);
      _root.Ons_Mc.ipod_slash_mc.gotoAndStop(_global.nIndiClear);
      return undefined;
   }
   _root.Ons_Mc.ipod_slash_mc.gotoAndStop(_global.nIndiNormal);
   _loc4_ = Number(STS_TRKNUM);
   _loc3_ = _loc4_ / 1000 >> 0;
   _loc5_ = (_loc4_ - _loc3_ * 1000) / 100 >> 0;
   _loc6_ = (_loc4_ - _loc3_ * 1000 - _loc5_ * 100) / 10 >> 0;
   _loc7_ = _loc4_ - _loc3_ * 1000 - _loc5_ * 100 - _loc6_ * 10 >> 0;
   if(_loc3_ == 0)
   {
      _root.Ons_Mc.ipod_trk1_mc.gotoAndStop(1);
   }
   else
   {
      _root.Ons_Mc.ipod_trk1_mc.gotoAndStop(_loc3_ + 2);
   }
   if(_loc5_ == 0 && _loc3_ == 0)
   {
      _root.Ons_Mc.ipod_trk2_mc.gotoAndStop(1);
   }
   else
   {
      _root.Ons_Mc.ipod_trk2_mc.gotoAndStop(_loc5_ + 2);
   }
   if(_loc6_ == 0 && _loc5_ == 0 && _loc3_ == 0)
   {
      _root.Ons_Mc.ipod_trk3_mc.gotoAndStop(1);
   }
   else
   {
      _root.Ons_Mc.ipod_trk3_mc.gotoAndStop(_loc6_ + 2);
   }
   _root.Ons_Mc.ipod_trk4_mc.gotoAndStop(_loc7_ + 2);
   _loc4_ = Number(STS_TRKCNT);
   _loc3_ = _loc4_ / 1000 >> 0;
   _loc5_ = (_loc4_ - _loc3_ * 1000) / 100 >> 0;
   _loc6_ = (_loc4_ - _loc3_ * 1000 - _loc5_ * 100) / 10 >> 0;
   _loc7_ = _loc4_ - _loc3_ * 1000 - _loc5_ * 100 - _loc6_ * 10 >> 0;
   if(_loc4_ >= 1000)
   {
      _root.Ons_Mc.ipod_alltrk1_mc.gotoAndStop(_loc3_ + 2);
      _root.Ons_Mc.ipod_alltrk2_mc.gotoAndStop(_loc5_ + 2);
      _root.Ons_Mc.ipod_alltrk3_mc.gotoAndStop(_loc6_ + 2);
      _root.Ons_Mc.ipod_alltrk4_mc.gotoAndStop(_loc7_ + 2);
   }
   else if(_loc4_ >= 100)
   {
      _root.Ons_Mc.ipod_alltrk1_mc.gotoAndStop(_loc5_ + 2);
      _root.Ons_Mc.ipod_alltrk2_mc.gotoAndStop(_loc6_ + 2);
      _root.Ons_Mc.ipod_alltrk3_mc.gotoAndStop(_loc7_ + 2);
      _root.Ons_Mc.ipod_alltrk4_mc.gotoAndStop(1);
   }
   else if(_loc4_ >= 10)
   {
      _root.Ons_Mc.ipod_alltrk1_mc.gotoAndStop(_loc6_ + 2);
      _root.Ons_Mc.ipod_alltrk2_mc.gotoAndStop(_loc7_ + 2);
      _root.Ons_Mc.ipod_alltrk3_mc.gotoAndStop(1);
      _root.Ons_Mc.ipod_alltrk4_mc.gotoAndStop(1);
   }
   else
   {
      _root.Ons_Mc.ipod_alltrk1_mc.gotoAndStop(_loc7_ + 2);
      _root.Ons_Mc.ipod_alltrk2_mc.gotoAndStop(1);
      _root.Ons_Mc.ipod_alltrk3_mc.gotoAndStop(1);
      _root.Ons_Mc.ipod_alltrk4_mc.gotoAndStop(1);
   }
}
function fc_com_IpdOnsSetTim(STS_ATRTIME, STS_PLYHOUR, STS_PLYMIN, STS_PLYSEC)
{
   var _loc2_;
   var _loc8_;
   var _loc4_;
   var _loc3_;
   if(Number(STS_ATRTIME) == DRW_STSATR_CLR)
   {
      _root.Ons_Mc.ipod_hourm_mc.gotoAndStop(1);
      _root.Ons_Mc.ipod_hour1_mc.gotoAndStop(1);
      _root.Ons_Mc.ipod_hour2_mc.gotoAndStop(1);
      _root.Ons_Mc.ipod_hour_mc.gotoAndStop(1);
      _root.Ons_Mc.ipod_minm_mc.gotoAndStop(1);
      _root.Ons_Mc.ipod_min1_mc.gotoAndStop(1);
      _root.Ons_Mc.ipod_min2_mc.gotoAndStop(1);
      _root.Ons_Mc.ipod_min_mc.gotoAndStop(1);
      _root.Ons_Mc.ipod_sec1_mc.gotoAndStop(1);
      _root.Ons_Mc.ipod_sec2_mc.gotoAndStop(1);
      _root.Ons_Mc.ipod_sec_mc.gotoAndStop(1);
      return undefined;
   }
   if(STS_PLYHOUR == "")
   {
      _root.Ons_Mc.ipod_hourm_mc.gotoAndStop(1);
      _root.Ons_Mc.ipod_hour1_mc.gotoAndStop(1);
      _root.Ons_Mc.ipod_hour2_mc.gotoAndStop(1);
      _root.Ons_Mc.ipod_hour_mc.gotoAndStop(1);
   }
   else
   {
      if(STS_PLYHOUR.substr(0,1) == "-")
      {
         _loc2_ = Number(STS_PLYHOUR.substr(1,STS_PLYHOUR.length - 1));
         _loc4_ = _loc2_ / 10 >> 0;
         _loc3_ = _loc2_ % 10 >> 0;
         if(_loc2_ >= 10)
         {
            _root.Ons_Mc.ipod_hourm_mc.gotoAndStop(12);
            _root.Ons_Mc.ipod_hour1_mc.gotoAndStop(_loc4_ + 2);
            _root.Ons_Mc.ipod_hour2_mc.gotoAndStop(_loc3_ + 2);
         }
         else
         {
            _root.Ons_Mc.ipod_hourm_mc.gotoAndStop(1);
            _root.Ons_Mc.ipod_hour1_mc.gotoAndStop(12);
            _root.Ons_Mc.ipod_hour2_mc.gotoAndStop(_loc3_ + 2);
         }
      }
      else
      {
         _loc2_ = Number(STS_PLYHOUR);
         _loc4_ = _loc2_ / 10 >> 0;
         _loc3_ = _loc2_ % 10 >> 0;
         _root.Ons_Mc.ipod_hourm_mc.gotoAndStop(1);
         if(_loc2_ >= 10)
         {
            _root.Ons_Mc.ipod_hour1_mc.gotoAndStop(_loc4_ + 2);
            _root.Ons_Mc.ipod_hour2_mc.gotoAndStop(_loc3_ + 2);
         }
         else
         {
            _root.Ons_Mc.ipod_hour1_mc.gotoAndStop(1);
            _root.Ons_Mc.ipod_hour2_mc.gotoAndStop(_loc3_ + 2);
         }
      }
      _root.Ons_Mc.ipod_hour_mc.gotoAndStop(2);
   }
   if(STS_PLYMIN.substr(0,1) == "-")
   {
      _loc2_ = Number(STS_PLYMIN.substr(1,STS_PLYMIN.length - 1));
      _loc4_ = _loc2_ / 10 >> 0;
      _loc3_ = _loc2_ % 10 >> 0;
      if(_loc2_ >= 10)
      {
         _root.Ons_Mc.ipod_minm_mc.gotoAndStop(12);
         _root.Ons_Mc.ipod_min1_mc.gotoAndStop(_loc4_ + 2);
         _root.Ons_Mc.ipod_min2_mc.gotoAndStop(_loc3_ + 2);
      }
      else
      {
         _root.Ons_Mc.ipod_minm_mc.gotoAndStop(1);
         _root.Ons_Mc.ipod_min1_mc.gotoAndStop(12);
         _root.Ons_Mc.ipod_min2_mc.gotoAndStop(_loc3_ + 2);
      }
   }
   else
   {
      _loc2_ = Number(STS_PLYMIN);
      _loc4_ = _loc2_ / 10 >> 0;
      _loc3_ = _loc2_ % 10 >> 0;
      _root.Ons_Mc.ipod_minm_mc.gotoAndStop(1);
      if(_loc2_ >= 10)
      {
         _root.Ons_Mc.ipod_min1_mc.gotoAndStop(_loc4_ + 2);
         _root.Ons_Mc.ipod_min2_mc.gotoAndStop(_loc3_ + 2);
      }
      else if(STS_PLYHOUR == "")
      {
         _root.Ons_Mc.ipod_min1_mc.gotoAndStop(1);
         _root.Ons_Mc.ipod_min2_mc.gotoAndStop(_loc3_ + 2);
      }
      else
      {
         _root.Ons_Mc.ipod_min1_mc.gotoAndStop(2);
         _root.Ons_Mc.ipod_min2_mc.gotoAndStop(_loc3_ + 2);
      }
   }
   _root.Ons_Mc.ipod_min_mc.gotoAndStop(2);
   _loc2_ = Number(STS_PLYSEC);
   _loc4_ = _loc2_ / 10 >> 0;
   _loc3_ = _loc2_ % 10 >> 0;
   if(_loc2_ >= 10)
   {
      _root.Ons_Mc.ipod_sec1_mc.gotoAndStop(_loc4_ + 2);
      _root.Ons_Mc.ipod_sec2_mc.gotoAndStop(_loc3_ + 2);
   }
   else
   {
      _root.Ons_Mc.ipod_sec1_mc.gotoAndStop(2);
      _root.Ons_Mc.ipod_sec2_mc.gotoAndStop(_loc3_ + 2);
   }
   _root.Ons_Mc.ipod_sec_mc.gotoAndStop(2);
}
function fc_com_BtaOnsSetTrk()
{
   var _loc4_;
   var _loc2_;
   var _loc3_;
   var _loc5_;
   if(Number(bf_sts_Bta.STUP_BTA_STS_ATRTRK) == DRW_STSATR_CLR)
   {
      _root.Ons_Mc.bta_trk1_mc.gotoAndStop(1);
      _root.Ons_Mc.bta_trk2_mc.gotoAndStop(1);
      _root.Ons_Mc.bta_trk3_mc.gotoAndStop(1);
      _root.Ons_Mc.bta_alltrk1_mc.gotoAndStop(1);
      _root.Ons_Mc.bta_alltrk2_mc.gotoAndStop(1);
      _root.Ons_Mc.bta_alltrk3_mc.gotoAndStop(1);
      _root.Ons_Mc.bta_slash_mc.gotoAndStop(1);
      return undefined;
   }
   _loc4_ = Number(bf_sts_Bta.STUP_BTA_STS_TRACKNO);
   _loc2_ = _loc4_ / 100 >> 0;
   _loc3_ = (_loc4_ - _loc2_ * 100) / 10 >> 0;
   _loc5_ = _loc4_ - _loc2_ * 100 - _loc3_ * 10 >> 0;
   if(_loc2_ == 0)
   {
      _root.Ons_Mc.bta_trk1_mc.gotoAndStop(1);
   }
   else
   {
      _root.Ons_Mc.bta_trk1_mc.gotoAndStop(_loc2_ + 2);
   }
   if(_loc3_ == 0 && _loc2_ == 0)
   {
      _root.Ons_Mc.bta_trk2_mc.gotoAndStop(1);
   }
   else
   {
      _root.Ons_Mc.bta_trk2_mc.gotoAndStop(_loc3_ + 2);
   }
   _root.Ons_Mc.bta_trk3_mc.gotoAndStop(_loc5_ + 2);
   _root.Ons_Mc.bta_alltrk1_mc.gotoAndStop(1);
   _root.Ons_Mc.bta_alltrk2_mc.gotoAndStop(1);
   _root.Ons_Mc.bta_alltrk3_mc.gotoAndStop(1);
   _root.Ons_Mc.bta_slash_mc.gotoAndStop(1);
}
function fc_com_BtaOnsSetTim()
{
   var _loc2_;
   var _loc5_;
   var _loc4_;
   var _loc3_;
   if(Number(bf_sts_Bta.STUP_BTA_STS_ATRTIME) == DRW_STSATR_CLR)
   {
      _root.Ons_Mc.bta_hour1_mc.gotoAndStop(1);
      _root.Ons_Mc.bta_hour2_mc.gotoAndStop(1);
      _root.Ons_Mc.bta_hour_mc.gotoAndStop(1);
      _root.Ons_Mc.bta_min1_mc.gotoAndStop(1);
      _root.Ons_Mc.bta_min2_mc.gotoAndStop(1);
      _root.Ons_Mc.bta_min_mc.gotoAndStop(1);
      _root.Ons_Mc.bta_sec1_mc.gotoAndStop(1);
      _root.Ons_Mc.bta_sec2_mc.gotoAndStop(1);
      _root.Ons_Mc.bta_sec_mc.gotoAndStop(1);
      return undefined;
   }
   if(Number(bf_sts_Bta.STUP_BTA_STS_PLYHOUR) == 0)
   {
      _root.Ons_Mc.bta_hour_mc.gotoAndStop(1);
      _root.Ons_Mc.bta_hour1_mc.gotoAndStop(1);
      _root.Ons_Mc.bta_hour2_mc.gotoAndStop(1);
   }
   else
   {
      _loc2_ = Number(bf_sts_Bta.STUP_BTA_STS_PLYHOUR);
      _loc4_ = _loc2_ / 10 >> 0;
      _loc3_ = _loc2_ % 10 >> 0;
      _root.Ons_Mc.bta_hour_mc.gotoAndStop(2);
      if(_loc2_ >= 10)
      {
         _root.Ons_Mc.bta_hour1_mc.gotoAndStop(_loc4_ + 2);
         _root.Ons_Mc.bta_hour2_mc.gotoAndStop(_loc3_ + 2);
      }
      else
      {
         _root.Ons_Mc.bta_hour1_mc.gotoAndStop(1);
         _root.Ons_Mc.bta_hour2_mc.gotoAndStop(_loc3_ + 2);
      }
   }
   _loc2_ = Number(bf_sts_Bta.STUP_BTA_STS_PLYMIN);
   _loc4_ = _loc2_ / 10 >> 0;
   _loc3_ = _loc2_ % 10 >> 0;
   _root.Ons_Mc.bta_min_mc.gotoAndStop(1);
   if(_loc2_ >= 10)
   {
      _root.Ons_Mc.bta_min1_mc.gotoAndStop(_loc4_ + 2);
      _root.Ons_Mc.bta_min2_mc.gotoAndStop(_loc3_ + 2);
   }
   else if(Number(bf_sts_Bta.STUP_BTA_STS_PLYHOUR) == 0)
   {
      _root.Ons_Mc.bta_min1_mc.gotoAndStop(1);
      _root.Ons_Mc.bta_min2_mc.gotoAndStop(_loc3_ + 2);
   }
   else
   {
      _root.Ons_Mc.bta_min1_mc.gotoAndStop(2);
      _root.Ons_Mc.bta_min2_mc.gotoAndStop(_loc3_ + 2);
   }
   _root.Ons_Mc.bta_min_mc.gotoAndStop(2);
   _loc2_ = Number(bf_sts_Bta.STUP_BTA_STS_PLYSEC);
   _loc4_ = _loc2_ / 10 >> 0;
   _loc3_ = _loc2_ % 10 >> 0;
   if(_loc2_ >= 10)
   {
      _root.Ons_Mc.bta_sec1_mc.gotoAndStop(_loc4_ + 2);
      _root.Ons_Mc.bta_sec2_mc.gotoAndStop(_loc3_ + 2);
   }
   else
   {
      _root.Ons_Mc.bta_sec1_mc.gotoAndStop(2);
      _root.Ons_Mc.bta_sec2_mc.gotoAndStop(_loc3_ + 2);
   }
   _root.Ons_Mc.bta_sec_mc.gotoAndStop(2);
}
function fc_com_BthfOnsSetTim()
{
   var _loc2_;
   var _loc5_;
   var _loc4_;
   var _loc3_;
   if(DRW_STSATR_CLR == Number(bf_sts_HfTel.STUP_HFTEL_STS_ATRTIM))
   {
      _root.Ons_Mc.bthf_hour1_mc.gotoAndStop(1);
      _root.Ons_Mc.bthf_hour2_mc.gotoAndStop(1);
      _root.Ons_Mc.bthf_min1_mc.gotoAndStop(1);
      _root.Ons_Mc.bthf_min2_mc.gotoAndStop(1);
      _root.Ons_Mc.bthf_sec1_mc.gotoAndStop(1);
      _root.Ons_Mc.bthf_sec2_mc.gotoAndStop(1);
      _root.Ons_Mc.bthf_hour_mc.gotoAndStop(1);
      _root.Ons_Mc.bthf_min_mc.gotoAndStop(1);
      return undefined;
   }
   if(Number(bf_sts_HfTel.STUP_HFTEL_STS_HOUR) == 0)
   {
      _root.Ons_Mc.bthf_hour1_mc.gotoAndStop(1);
      _root.Ons_Mc.bthf_hour2_mc.gotoAndStop(1);
      _root.Ons_Mc.bthf_hour_mc.gotoAndStop(1);
   }
   else
   {
      _loc2_ = Number(bf_sts_HfTel.STUP_HFTEL_STS_HOUR);
      _loc4_ = _loc2_ / 10 >> 0;
      _loc3_ = _loc2_ % 10 >> 0;
      _root.Ons_Mc.bthf_hour_mc.gotoAndStop(2);
      if(_loc2_ >= 10)
      {
         _root.Ons_Mc.bthf_hour1_mc.gotoAndStop(_loc4_ + 2);
         _root.Ons_Mc.bthf_hour2_mc.gotoAndStop(_loc3_ + 2);
      }
      else
      {
         _root.Ons_Mc.bthf_hour1_mc.gotoAndStop(1);
         _root.Ons_Mc.bthf_hour2_mc.gotoAndStop(_loc3_ + 2);
      }
   }
   _loc2_ = Number(bf_sts_HfTel.STUP_HFTEL_STS_MIN);
   _loc4_ = _loc2_ / 10 >> 0;
   _loc3_ = _loc2_ % 10 >> 0;
   _root.Ons_Mc.bthf_min_mc.gotoAndStop(2);
   if(_loc2_ >= 10)
   {
      _root.Ons_Mc.bthf_min1_mc.gotoAndStop(_loc4_ + 2);
      _root.Ons_Mc.bthf_min2_mc.gotoAndStop(_loc3_ + 2);
   }
   else if(Number(bf_sts_HfTel.STUP_HFTEL_STS_HOUR) == 0)
   {
      _root.Ons_Mc.bthf_min1_mc.gotoAndStop(1);
      _root.Ons_Mc.bthf_min2_mc.gotoAndStop(_loc3_ + 2);
   }
   else
   {
      _root.Ons_Mc.bthf_min1_mc.gotoAndStop(2);
      _root.Ons_Mc.bthf_min2_mc.gotoAndStop(_loc3_ + 2);
   }
   _loc2_ = Number(bf_sts_HfTel.STUP_HFTEL_STS_SEC);
   _loc4_ = _loc2_ / 10 >> 0;
   _loc3_ = _loc2_ % 10 >> 0;
   if(_loc2_ >= 10)
   {
      _root.Ons_Mc.bthf_sec1_mc.gotoAndStop(_loc4_ + 2);
      _root.Ons_Mc.bthf_sec2_mc.gotoAndStop(_loc3_ + 2);
   }
   else
   {
      _root.Ons_Mc.bthf_sec1_mc.gotoAndStop(2);
      _root.Ons_Mc.bthf_sec2_mc.gotoAndStop(_loc3_ + 2);
   }
}
function fc_com_UsbOnsSetRand(USB_RAND)
{
   switch(USB_RAND)
   {
      case 2:
         _root.Ons_Mc.random_mc.gotoAndStop(RAND_FRM_ALL);
         return;
      case 1:
         _root.Ons_Mc.random_mc.gotoAndStop(RAND_FRM_FOLD);
         return;
      case 0:
      default:
         _root.Ons_Mc.random_mc.gotoAndStop(RAND_FRM_OFF);
         return;
   }
}
function fc_com_UsbOnsSetRpt(USB_RPT)
{
   switch(USB_RPT)
   {
      case 2:
         _root.Ons_Mc.repeat_mc.gotoAndStop(RPT_FRM_FOLD);
         return;
      case 1:
         _root.Ons_Mc.repeat_mc.gotoAndStop(RPT_FRM_FILE);
         return;
      case 0:
      default:
         _root.Ons_Mc.repeat_mc.gotoAndStop(RPT_FRM_OFF);
         return;
   }
}
function fc_com_OnsSetMuteStr()
{
   if(Number(bf_sts_com.STUP_COM_MUTE) == STS_MUTE_ON)
   {
      _root.Ons_Mc.over_mc.gotoAndStop(2);
      _root.Ons_Mc.over_mc.over_mute_text.text = bf_sts_Aud.STUP_AUD_STR_MUTE;
      return undefined;
   }
   _root.Ons_Mc.over_mc.gotoAndStop(1);
   fc_com_OverMcSkinChg();
}
function fc_com_OnsCdSetPauseStr()
{
   if(bf_sts_Cd.STUP_CDP_STR_PAUSE == "")
   {
      _root.Ons_Mc.over_mc.gotoAndStop(1);
   }
   else
   {
      _root.Ons_Mc.over_mc.gotoAndStop(3);
      _root.Ons_Mc.over_mc.over_pause_text.text = bf_sts_Cd.STUP_CDP_STR_PAUSE;
   }
   fc_com_OverMcSkinChg();
}
function fc_com_OnsMp3SetPauseStr()
{
   if(bf_sts_Mp3.STUP_MP3_STR_PAUSE == "")
   {
      _root.Ons_Mc.over_mc.gotoAndStop(1);
   }
   else
   {
      _root.Ons_Mc.over_mc.gotoAndStop(3);
      _root.Ons_Mc.over_mc.over_pause_text.text = bf_sts_Mp3.STUP_MP3_STR_PAUSE;
   }
   fc_com_OverMcSkinChg();
}
function fc_com_OnsUsbSetPauseStr()
{
   if(bf_sts_Usb.STUP_USB_STR_PAUSE == "")
   {
      _root.Ons_Mc.over_mc.gotoAndStop(1);
   }
   else
   {
      _root.Ons_Mc.over_mc.gotoAndStop(3);
      _root.Ons_Mc.over_mc.over_pause_text.text = bf_sts_Usb.STUP_USB_STR_PAUSE;
   }
   fc_com_OverMcSkinChg();
}
function fc_com_OnsUsvSetPauseStr()
{
   if(bf_sts_Usv.STUP_USV_STR_PAUSE == "")
   {
      _root.Ons_Mc.over_mc.gotoAndStop(1);
   }
   else
   {
      _root.Ons_Mc.over_mc.gotoAndStop(3);
      _root.Ons_Mc.over_mc.over_pause_text.text = bf_sts_Usv.STUP_USV_STR_PAUSE;
   }
   fc_com_OverMcSkinChg();
}
function fc_com_OnsIpdSetPauseStr()
{
   if(bf_sts_Ipd.STUP_IPD_STR_PAUSE == "")
   {
      _root.Ons_Mc.over_mc.gotoAndStop(1);
   }
   else
   {
      _root.Ons_Mc.over_mc.gotoAndStop(3);
      _root.Ons_Mc.over_mc.over_pause_text.text = bf_sts_Ipd.STUP_IPD_STR_PAUSE;
   }
   fc_com_OverMcSkinChg();
}
function fc_com_OnsIpvSetPauseStr()
{
   if(bf_sts_Ipv.STUP_IPV_STR_PAUSE == "")
   {
      _root.Ons_Mc.over_mc.gotoAndStop(1);
   }
   else
   {
      _root.Ons_Mc.over_mc.gotoAndStop(3);
      _root.Ons_Mc.over_mc.over_pause_text.text = bf_sts_Ipv.STUP_IPV_STR_PAUSE;
   }
   fc_com_OverMcSkinChg();
}
function fc_com_OnsBtaSetPauseStr()
{
   if(bf_sts_Bta.STUP_BTA_STR_PAUSE == "")
   {
      _root.Ons_Mc.over_mc.gotoAndStop(1);
   }
   else
   {
      _root.Ons_Mc.over_mc.gotoAndStop(3);
      _root.Ons_Mc.over_mc.over_pause_text.text = bf_sts_Bta.STUP_BTA_STR_PAUSE;
   }
   fc_com_OverMcSkinChg();
}
function fc_com_OverMcSkinChg()
{
   _root.ColorCh_OverMc = [_root.Ons_Mc.over_mc.Pat_AvDisp2_372x50_Mc];
   if(nCurrentSkin == N_SKIN_BLUE)
   {
      ColorCh_Cmd(_root.ColorCh_OverMc,ColorSet_Blue9);
   }
   else if(nCurrentSkin == N_SKIN_GREEN)
   {
      ColorCh_Cmd(_root.ColorCh_OverMc,ColorSet_Green9);
   }
   else if(nCurrentSkin == N_SKIN_AMBER)
   {
      ColorCh_Cmd(_root.ColorCh_OverMc,ColorSet_Amber9);
   }
   else
   {
      ColorCh_Cmd(_root.ColorCh_OverMc,ColorSet_Black);
   }
}
function fc_mcp_OnsRdsTxtSetHdlr()
{
   _root.Ons_Mc.btn_rds_mc.onPress = fc_btn_OnsRdsTextPressHdlr;
   _root.Ons_Mc.btn_rds_mc.onRelease = _root.Ons_Mc.btn_rds_mc.onReleaseOutside = fc_btn_OnsRdsTextReleaseHdlr;
}
function fc_mcp_OnsRdsTxtDelHdlr()
{
   delete _root.Ons_Mc.btn_rds_mc.onPress;
   delete _root.Ons_Mc.onRelease;
   delete _root.Ons_Mc.btn_rds_mc.onReleaseOutside;
}
function fc_mcp_OnsCloseSetHdlr()
{
   _root.Ons_Mc.btn_close_mc.onPress = fc_btn_OnsClosePressHdlr;
   _root.Ons_Mc.btn_close_mc.onRelease = _root.Ons_Mc.btn_close_mc.onReleaseOutside = fc_btn_OnsCloseReleaseHdlr;
}
function fc_mcp_OnsCloseDelHdlr()
{
   delete _root.Ons_Mc.btn_close_mc.onPress;
   delete _root.Ons_Mc.onRelease;
   delete _root.Ons_Mc.btn_close_mc.onReleaseOutside;
}
function fc_mcp_OnsSplitSetHdlr()
{
   _root.Ons_Mc.btn_split_mc.onPress = fc_btn_OnsSplitPressHdlr;
   _root.Ons_Mc.btn_split_mc.onRelease = _root.Ons_Mc.btn_split_mc.onReleaseOutside = fc_btn_OnsSplitReleaseHdlr;
}
function fc_mcp_OnsSplitDelHdlr()
{
   delete _root.Ons_Mc.btn_split_mc.onPress;
   delete _root.Ons_Mc.onRelease;
   delete _root.Ons_Mc.btn_split_mc.onReleaseOutside;
}
function fc_com_AltCtlMain()
{
   var _loc2_ = OFF;
   var _loc3_ = Number(bf_sts_Alt.STUP_ALT_STS_ALTMOD);
   if(_root.ScnLck == ON)
   {
      return _loc2_;
   }
   if(Number(bf_sts_Alt.STUP_ALT_STS_ALTMOD) != M_ALT_MOD_OFF)
   {
      _loc2_ = fc_com_AltCtlOn(_loc3_);
   }
   else
   {
      _loc2_ = fc_com_AltCtlOff();
   }
   bf_com_AltMng.last = _loc3_;
   return _loc2_;
}
function fc_com_AltCtlOn(mode)
{
   var _loc4_;
   var _loc5_;
   if(mode != bf_com_AltMng.last)
   {
      if(bf_com_AltMng.last != M_ALT_MOD_OFF)
      {
         _root.tsw_inp = null;
         _root.alt_mc.removeMovieClip();
         _root.alt_bak_mc.removeMovieClip();
         bf_com_AltDel = bf_com_AltMng.last;
      }
      _root.attachMovie("alt_bak_mc","alt_bak_mc",104);
      _root.alt_bak_mc.non_mc.onPress = fc_com_AltBtnNonPressHdlr;
      _root.attachMovie(tb_com_Alt[mode][ALT_IDX_TYPE],"alt_mc",105);
      if(tb_com_Alt[mode][ALT_IDX_TYPE] == ALT_MCTYP_NAV)
      {
         fc_com_AltDspNv(mode);
      }
      else
      {
         fc_com_AltDspAv(mode);
      }
      _loc5_ = [_root.alt_mc.Pat_Frame420x180_Mc,_root.alt_mc.Pat_Frame460x180_Mc];
      fc_CautionBg_SkinChgHdlr(_loc5_);
      _global.MFExt.doGC();
      _loc4_ = ON;
   }
   else if(mode == M_BL_ALT_MOD_MSG_RCV)
   {
      fc_com_AltDspAv(mode);
      _loc4_ = ON;
   }
   else
   {
      if(tb_com_Alt[mode][ALT_IDX_TYPE] == ALT_MCTYP_NAV)
      {
      }
      _loc4_ = OFF;
   }
   return _loc4_;
}
function fc_com_AltDspAv(mode)
{
   _root.alt_mc.txt1.text = bf_sts_Alt.STUP_ALT_STR_STR1;
   _root.alt_mc.txt2.text = bf_sts_Alt.STUP_ALT_STR_STR2;
   _root.alt_mc.txt3.text = bf_sts_Alt.STUP_ALT_STR_STR3;
   _root.alt_mc.txt4.text = bf_sts_Alt.STUP_ALT_STR_STR4;
   if(tb_com_Alt[mode][ALT_IDX_TYPE] == ALT_MCTYP_NML)
   {
      _root.alt_mc.txt1._y = tb_com_TxtPos[1][Number(bf_sts_Alt.STUP_ALT_STS_STRCNT)][0];
      _root.alt_mc.txt2._y = tb_com_TxtPos[1][Number(bf_sts_Alt.STUP_ALT_STS_STRCNT)][1];
      _root.alt_mc.txt3._y = tb_com_TxtPos[1][Number(bf_sts_Alt.STUP_ALT_STS_STRCNT)][2];
      _root.alt_mc.txt4._y = tb_com_TxtPos[1][Number(bf_sts_Alt.STUP_ALT_STS_STRCNT)][3];
   }
   else if(tb_com_Alt[mode][ALT_IDX_TYPE] == ALT_MCTYP_ICN)
   {
      _root.alt_mc.txt1._y = tb_com_TxtPos[2][Number(bf_sts_Alt.STUP_ALT_STS_STRCNT)][0];
      _root.alt_mc.txt2._y = tb_com_TxtPos[2][Number(bf_sts_Alt.STUP_ALT_STS_STRCNT)][1];
      _root.alt_mc.txt3._y = tb_com_TxtPos[2][Number(bf_sts_Alt.STUP_ALT_STS_STRCNT)][2];
      _root.alt_mc.txt4._y = tb_com_TxtPos[2][Number(bf_sts_Alt.STUP_ALT_STS_STRCNT)][3];
      if(Number(bf_sts_Alt.STUP_ALT_STS_STRCNT) == 4)
      {
         _root.alt_mc.icn_mc._y = 50;
      }
      else
      {
         _root.alt_mc.icn_mc._y = 62;
      }
   }
   else if(tb_com_Alt[mode][ALT_IDX_TYPE] == ALT_MCTYP_MSG)
   {
      _root.alt_mc.txt1._y = tb_com_TxtPos[3][Number(bf_sts_Alt.STUP_ALT_STS_STRCNT)][0];
      _root.alt_mc.txt2._y = tb_com_TxtPos[3][Number(bf_sts_Alt.STUP_ALT_STS_STRCNT)][1];
      _root.alt_mc.txt3._y = tb_com_TxtPos[3][Number(bf_sts_Alt.STUP_ALT_STS_STRCNT)][2];
      _root.alt_mc.txt4._y = tb_com_TxtPos[3][Number(bf_sts_Alt.STUP_ALT_STS_STRCNT)][3];
   }
   else
   {
      _root.alt_mc.txt1._y = tb_com_TxtPos[0][Number(bf_sts_Alt.STUP_ALT_STS_STRCNT)][0];
      _root.alt_mc.txt2._y = tb_com_TxtPos[0][Number(bf_sts_Alt.STUP_ALT_STS_STRCNT)][1];
      _root.alt_mc.txt3._y = tb_com_TxtPos[0][Number(bf_sts_Alt.STUP_ALT_STS_STRCNT)][2];
      _root.alt_mc.txt4._y = tb_com_TxtPos[0][Number(bf_sts_Alt.STUP_ALT_STS_STRCNT)][3];
   }
   var _loc4_;
   switch(Number(bf_sts_Alt.STUP_ALT_STS_BTNCNT))
   {
      case 1:
         _root.alt_mc.attachMovie(tb_com_Alt[mode][ALT_IDX_BTN1],"btn1_mc",106);
         _root.alt_mc.btn1_mc._x = 110;
         _root.alt_mc.btn1_mc._y = 178;
         _root.alt_mc.btn1_mc.onPress = fc_btn_AltBtn1PressHdlr;
         _root.alt_mc.btn1_mc.onRelease = fc_btn_AltBtn1ReleaseHdlr;
         _root.alt_mc.btn1_mc.btn_text1.text = bf_sts_Alt.STUP_ALT_STR_BTN1L1;
         _root.alt_mc.btn1_mc.btn_text2.text = bf_sts_Alt.STUP_ALT_STR_BTN1L2;
         _root.alt_mc.btn1_mc.btn_text3.text = bf_sts_Alt.STUP_ALT_STR_BTN1L3;
         _loc4_ = [_root.alt_mc.btn1_mc.Skin_BtnBg_Mc];
         fc_CautionBtn_SkinChgHdlr(_loc4_);
         _global.MFExt.doGC();
         return;
      case 2:
         _root.alt_mc.attachMovie(tb_com_Alt[mode][ALT_IDX_BTN1],"btn1_mc",106);
         _root.alt_mc.attachMovie(tb_com_Alt[mode][ALT_IDX_BTN2],"btn2_mc",107);
         _root.alt_mc.btn1_mc._x = 24;
         _root.alt_mc.btn1_mc._y = 178;
         _root.alt_mc.btn2_mc._x = 246;
         _root.alt_mc.btn2_mc._y = 178;
         _root.alt_mc.btn1_mc.onPress = fc_btn_AltBtn1PressHdlr;
         _root.alt_mc.btn1_mc.onRelease = fc_btn_AltBtn1ReleaseHdlr;
         _root.alt_mc.btn2_mc.onPress = fc_btn_AltBtn2PressHdlr;
         _root.alt_mc.btn2_mc.onRelease = fc_btn_AltBtn2ReleaseHdlr;
         _root.alt_mc.btn1_mc.btn_text1.text = bf_sts_Alt.STUP_ALT_STR_BTN1L1;
         _root.alt_mc.btn1_mc.btn_text2.text = bf_sts_Alt.STUP_ALT_STR_BTN1L2;
         _root.alt_mc.btn1_mc.btn_text3.text = bf_sts_Alt.STUP_ALT_STR_BTN1L3;
         _root.alt_mc.btn2_mc.btn_text1.text = bf_sts_Alt.STUP_ALT_STR_BTN2L1;
         _root.alt_mc.btn2_mc.btn_text2.text = bf_sts_Alt.STUP_ALT_STR_BTN2L2;
         _root.alt_mc.btn2_mc.btn_text3.text = bf_sts_Alt.STUP_ALT_STR_BTN2L3;
         _loc4_ = [_root.alt_mc.btn1_mc.Skin_BtnBg_Mc,_root.alt_mc.btn2_mc.Skin_BtnBg_Mc];
         fc_CautionBtn_SkinChgHdlr(_loc4_);
         _global.MFExt.doGC();
         return;
      case 3:
         _root.alt_mc.attachMovie(tb_com_Alt[mode][ALT_IDX_BTN1],"btn1_mc",106);
         _root.alt_mc.attachMovie(tb_com_Alt[mode][ALT_IDX_BTN2],"btn2_mc",107);
         _root.alt_mc.attachMovie(tb_com_Alt[mode][ALT_IDX_BTN3],"btn3_mc",108);
         _root.alt_mc.btn1_mc._x = 24;
         _root.alt_mc.btn1_mc._y = 178;
         _root.alt_mc.btn2_mc._x = 170;
         _root.alt_mc.btn2_mc._y = 178;
         _root.alt_mc.btn3_mc._x = 316;
         _root.alt_mc.btn3_mc._y = 178;
         _root.alt_mc.btn1_mc.onPress = fc_btn_AltBtn1PressHdlr;
         _root.alt_mc.btn1_mc.onRelease = fc_btn_AltBtn1ReleaseHdlr;
         _root.alt_mc.btn2_mc.onPress = fc_btn_AltBtn2PressHdlr;
         _root.alt_mc.btn2_mc.onRelease = fc_btn_AltBtn2ReleaseHdlr;
         _root.alt_mc.btn3_mc.onPress = fc_btn_AltBtn3PressHdlr;
         _root.alt_mc.btn3_mc.onRelease = fc_btn_AltBtn3ReleaseHdlr;
         _root.alt_mc.btn1_mc.btn_text1.text = bf_sts_Alt.STUP_ALT_STR_BTN1L1;
         _root.alt_mc.btn1_mc.btn_text2.text = bf_sts_Alt.STUP_ALT_STR_BTN1L2;
         _root.alt_mc.btn1_mc.btn_text3.text = bf_sts_Alt.STUP_ALT_STR_BTN1L3;
         _root.alt_mc.btn2_mc.btn_text1.text = bf_sts_Alt.STUP_ALT_STR_BTN2L1;
         _root.alt_mc.btn2_mc.btn_text2.text = bf_sts_Alt.STUP_ALT_STR_BTN2L2;
         _root.alt_mc.btn2_mc.btn_text3.text = bf_sts_Alt.STUP_ALT_STR_BTN2L3;
         _root.alt_mc.btn3_mc.btn_text1.text = bf_sts_Alt.STUP_ALT_STR_BTN3L1;
         _root.alt_mc.btn3_mc.btn_text2.text = bf_sts_Alt.STUP_ALT_STR_BTN3L2;
         _root.alt_mc.btn3_mc.btn_text3.text = bf_sts_Alt.STUP_ALT_STR_BTN3L3;
         _loc4_ = [_root.alt_mc.btn1_mc.Skin_BtnBg_Mc,_root.alt_mc.btn2_mc.Skin_BtnBg_Mc,_root.alt_mc.btn3_mc.Skin_BtnBg_Mc];
         fc_CautionBtn_SkinChgHdlr(_loc4_);
         _global.MFExt.doGC();
         return;
      default:
         return;
   }
}
function fc_com_AltDspNv(mode)
{
   _root.alt_mc.txt1.text = bf_sts_Alt.STUP_ALT_STR_STR1;
   _root.alt_mc.txt2.text = bf_sts_Alt.STUP_ALT_STR_STR2;
   _root.alt_mc.txt3.text = bf_sts_Alt.STUP_ALT_STR_STR3;
   _root.alt_mc.txt4.text = bf_sts_Alt.STUP_ALT_STR_STR4;
   _root.alt_mc.txt5.text = bf_sts_Alt.STUP_ALT_STR_STR5;
   var _loc3_;
   switch(Number(bf_sts_Alt.STUP_ALT_STS_BTNCNT))
   {
      case 1:
         _root.alt_mc.attachMovie("btn1_icon_mc","btn1_mc",106);
         _root.alt_mc.btn1_mc._x = 110;
         _root.alt_mc.btn1_mc._y = 178;
         _root.alt_mc.btn1_mc.onPress = fc_btn_AltBtn1PressHdlr;
         _root.alt_mc.btn1_mc.onRelease = fc_btn_AltBtn1ReleaseHdlr;
         fc_com_AltTxtWid();
         _root.alt_mc.btn1_mc.btn_text1.text = bf_sts_Alt.STUP_ALT_STR_BTN1L1;
         _root.alt_mc.btn1_mc.btn_text2.text = bf_sts_Alt.STUP_ALT_STR_BTN1L2;
         _root.alt_mc.btn1_mc.btn_text3.text = bf_sts_Alt.STUP_ALT_STR_BTN1L3;
         _root.alt_mc.btn1_mc.icon_mc.gotoAndStop(Number(bf_sts_Alt.STUP_ALT_STS_BTNICN1) + 1);
         _loc3_ = [_root.alt_mc.btn1_mc.Skin_BtnBg_Mc];
         fc_CautionBtn_SkinChgHdlr(_loc3_);
         _global.MFExt.doGC();
         return;
      case 2:
         _root.alt_mc.attachMovie("btn2_icon_mc","btn1_mc",106);
         _root.alt_mc.attachMovie("btn2_icon_mc","btn2_mc",107);
         _root.alt_mc.btn1_mc._x = 24;
         _root.alt_mc.btn1_mc._y = 178;
         _root.alt_mc.btn2_mc._x = 246;
         _root.alt_mc.btn2_mc._y = 178;
         _root.alt_mc.btn1_mc.onPress = fc_btn_AltBtn1PressHdlr;
         _root.alt_mc.btn1_mc.onRelease = fc_btn_AltBtn1ReleaseHdlr;
         _root.alt_mc.btn2_mc.onPress = fc_btn_AltBtn2PressHdlr;
         _root.alt_mc.btn2_mc.onRelease = fc_btn_AltBtn2ReleaseHdlr;
         fc_com_AltTxtWid();
         _root.alt_mc.btn1_mc.btn_text1.text = bf_sts_Alt.STUP_ALT_STR_BTN1L1;
         _root.alt_mc.btn1_mc.btn_text2.text = bf_sts_Alt.STUP_ALT_STR_BTN1L2;
         _root.alt_mc.btn1_mc.btn_text3.text = bf_sts_Alt.STUP_ALT_STR_BTN1L3;
         _root.alt_mc.btn2_mc.btn_text1.text = bf_sts_Alt.STUP_ALT_STR_BTN2L1;
         _root.alt_mc.btn2_mc.btn_text2.text = bf_sts_Alt.STUP_ALT_STR_BTN2L2;
         _root.alt_mc.btn2_mc.btn_text3.text = bf_sts_Alt.STUP_ALT_STR_BTN2L3;
         _root.alt_mc.btn1_mc.icon_mc.gotoAndStop(Number(bf_sts_Alt.STUP_ALT_STS_BTNICN1) + 1);
         _root.alt_mc.btn2_mc.icon_mc.gotoAndStop(Number(bf_sts_Alt.STUP_ALT_STS_BTNICN2) + 1);
         _loc3_ = [_root.alt_mc.btn1_mc.Skin_BtnBg_Mc,_root.alt_mc.btn2_mc.Skin_BtnBg_Mc];
         fc_CautionBtn_SkinChgHdlr(_loc3_);
         _global.MFExt.doGC();
         return;
      case 3:
         _root.alt_mc.attachMovie("btn3_icon_mc","btn1_mc",106);
         _root.alt_mc.attachMovie("btn3_icon_mc","btn2_mc",107);
         _root.alt_mc.attachMovie("btn3_icon_mc","btn3_mc",108);
         _root.alt_mc.btn1_mc._x = 24;
         _root.alt_mc.btn1_mc._y = 178;
         _root.alt_mc.btn2_mc._x = 170;
         _root.alt_mc.btn2_mc._y = 178;
         _root.alt_mc.btn3_mc._x = 316;
         _root.alt_mc.btn3_mc._y = 178;
         _root.alt_mc.btn1_mc.onPress = fc_btn_AltBtn1PressHdlr;
         _root.alt_mc.btn1_mc.onRelease = fc_btn_AltBtn1ReleaseHdlr;
         _root.alt_mc.btn2_mc.onPress = fc_btn_AltBtn2PressHdlr;
         _root.alt_mc.btn2_mc.onRelease = fc_btn_AltBtn2ReleaseHdlr;
         _root.alt_mc.btn3_mc.onPress = fc_btn_AltBtn3PressHdlr;
         _root.alt_mc.btn3_mc.onRelease = fc_btn_AltBtn3ReleaseHdlr;
         fc_com_AltTxtWid();
         _root.alt_mc.btn1_mc.btn_text1.text = bf_sts_Alt.STUP_ALT_STR_BTN1L1;
         _root.alt_mc.btn1_mc.btn_text2.text = bf_sts_Alt.STUP_ALT_STR_BTN1L2;
         _root.alt_mc.btn1_mc.btn_text3.text = bf_sts_Alt.STUP_ALT_STR_BTN1L3;
         _root.alt_mc.btn2_mc.btn_text1.text = bf_sts_Alt.STUP_ALT_STR_BTN2L1;
         _root.alt_mc.btn2_mc.btn_text2.text = bf_sts_Alt.STUP_ALT_STR_BTN2L2;
         _root.alt_mc.btn2_mc.btn_text3.text = bf_sts_Alt.STUP_ALT_STR_BTN2L3;
         _root.alt_mc.btn3_mc.btn_text1.text = bf_sts_Alt.STUP_ALT_STR_BTN3L1;
         _root.alt_mc.btn3_mc.btn_text2.text = bf_sts_Alt.STUP_ALT_STR_BTN3L2;
         _root.alt_mc.btn3_mc.btn_text3.text = bf_sts_Alt.STUP_ALT_STR_BTN3L3;
         _root.alt_mc.btn1_mc.icon_mc.gotoAndStop(Number(bf_sts_Alt.STUP_ALT_STS_BTNICN1) + 1);
         _root.alt_mc.btn2_mc.icon_mc.gotoAndStop(Number(bf_sts_Alt.STUP_ALT_STS_BTNICN2) + 1);
         _root.alt_mc.btn3_mc.icon_mc.gotoAndStop(Number(bf_sts_Alt.STUP_ALT_STS_BTNICN3) + 1);
         _loc3_ = [_root.alt_mc.btn1_mc.Skin_BtnBg_Mc,_root.alt_mc.btn2_mc.Skin_BtnBg_Mc,_root.alt_mc.btn3_mc.Skin_BtnBg_Mc];
         fc_CautionBtn_SkinChgHdlr(_loc3_);
         _global.MFExt.doGC();
         return;
      default:
         return;
   }
}
function fc_com_AltTxtWid()
{
   if(Number(bf_sts_Alt.STUP_ALT_STS_BTNICN1) == 0)
   {
      _root.alt_mc.btn1_mc.btn_text1._x = 2;
      _root.alt_mc.btn1_mc.btn_text2._x = 2;
      _root.alt_mc.btn1_mc.btn_text3._x = 2;
   }
   else
   {
      _root.alt_mc.btn1_mc.btn_text1._x = 42;
      _root.alt_mc.btn1_mc.btn_text2._x = 42;
      _root.alt_mc.btn1_mc.btn_text3._x = 42;
      _root.alt_mc.btn1_mc.btn_text1._width -= 40;
      _root.alt_mc.btn1_mc.btn_text2._width -= 40;
      _root.alt_mc.btn1_mc.btn_text3._width -= 40;
   }
   if(Number(bf_sts_Alt.STUP_ALT_STS_BTNICN2) == 0)
   {
      _root.alt_mc.btn2_mc.btn_text1._x = 2;
      _root.alt_mc.btn2_mc.btn_text2._x = 2;
      _root.alt_mc.btn2_mc.btn_text3._x = 2;
   }
   else
   {
      _root.alt_mc.btn2_mc.btn_text1._x = 42;
      _root.alt_mc.btn2_mc.btn_text2._x = 42;
      _root.alt_mc.btn2_mc.btn_text3._x = 42;
      _root.alt_mc.btn2_mc.btn_text1._width -= 40;
      _root.alt_mc.btn2_mc.btn_text2._width -= 40;
      _root.alt_mc.btn2_mc.btn_text3._width -= 40;
   }
   if(Number(bf_sts_Alt.STUP_ALT_STS_BTNICN3) == 0)
   {
      _root.alt_mc.btn3_mc.btn_text1._x = 2;
      _root.alt_mc.btn3_mc.btn_text2._x = 2;
      _root.alt_mc.btn3_mc.btn_text3._x = 2;
   }
   else
   {
      _root.alt_mc.btn3_mc.btn_text1._x = 42;
      _root.alt_mc.btn3_mc.btn_text2._x = 42;
      _root.alt_mc.btn3_mc.btn_text3._x = 42;
      _root.alt_mc.btn3_mc.btn_text1._width -= 40;
      _root.alt_mc.btn3_mc.btn_text2._width -= 40;
      _root.alt_mc.btn3_mc.btn_text3._width -= 40;
   }
}
function fc_com_AltCtlOff()
{
   var _loc2_ = OFF;
   if(bf_com_AltMng.last != M_ALT_MOD_OFF)
   {
      _root.tsw_inp = null;
      _root.alt_mc.removeMovieClip();
      _root.alt_bak_mc.removeMovieClip();
      bf_com_AltDel = bf_com_AltMng.last;
      _loc2_ = ON;
      fc_com_AudUpdSts();
   }
   return _loc2_;
}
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
function fc_com_AudInit()
{
}
function fc_com_AudSetHdlr()
{
   _root.Av_Mult_Mc.btn_sound_mc.onPress = fc_btn_Sound_PressHdlr;
   _root.Av_Mult_Mc.btn_sound_mc.onRelease = fc_btn_Sound_ReleaseHdlr;
   _root.Av_Mult_Mc.btn_sound_mc.onReleaseOutside = fc_btn_Sound_ReleaseHdlr;
   _root.Av_Mult_Mc.btn_amsound_mc.onPress = fc_btn_AmSound_PressHdlr;
   _root.Av_Mult_Mc.btn_amsound_mc.onRelease = fc_btn_AmSound_ReleaseHdlr;
   _root.Av_Mult_Mc.btn_amsound_mc.onReleaseOutside = fc_btn_AmSound_ReleaseHdlr;
   _root.Av_Mult_Mc.btn_fmsound_mc.onPress = fc_btn_FmSound_PressHdlr;
   _root.Av_Mult_Mc.btn_fmsound_mc.onRelease = fc_btn_FmSound_ReleaseHdlr;
   _root.Av_Mult_Mc.btn_fmsound_mc.onReleaseOutside = fc_btn_FmSound_ReleaseHdlr;
   _root.Av_Mult_Mc.btn_cdsound_mc.onPress = fc_btn_CdSound_PressHdlr;
   _root.Av_Mult_Mc.btn_cdsound_mc.onRelease = fc_btn_CdSound_ReleaseHdlr;
   _root.Av_Mult_Mc.btn_cdsound_mc.onReleaseOutside = fc_btn_CdSound_ReleaseHdlr;
   _root.Av_Mult_Mc.btn_btasound_mc.onPress = fc_btn_Bta_Sound_PressHdlr;
   _root.Av_Mult_Mc.btn_btasound_mc.onRelease = fc_btn_Bta_Sound_ReleaseHdlr;
   _root.Av_Mult_Mc.btn_btasound_mc.onReleaseOutside = fc_btn_Bta_Sound_ReleaseHdlr;
   _root.Av_Mult_Mc.btn_xmsound_mc.onPress = fc_btn_Xm_Sound_PressHdlr;
   _root.Av_Mult_Mc.btn_xmsound_mc.onRelease = fc_btn_Xm_Sound_ReleaseHdlr;
   _root.Av_Mult_Mc.btn_xmsound_mc.onReleaseOutside = fc_btn_Xm_Sound_ReleaseHdlr;
}
function fc_com_AudDelHdlr()
{
   _root.tsw_inp = null;
   delete _root.Av_Mult_Mc.btn_sound_mc.onPress;
   delete _root.Av_Mult_Mc.btn_sound_mc.onRelease;
}
function fc_com_AudUpdSts()
{
   var _loc3_;
   var _loc2_;
   var _loc4_;
   _loc2_ = 0;
   if(bf_sts_Aud.chg == "ON")
   {
      _root.Av_Mult_Mc.btn_AvSource_mc.btn_am_mc.removeMovieClip();
      _root.Av_Mult_Mc.btn_AvSource_mc.btn_fm_mc.removeMovieClip();
      _root.Av_Mult_Mc.btn_AvSource_mc.btnSAT_mc.removeMovieClip();
      _root.Av_Mult_Mc.btn_AvSource_mc.btnDAB_mc.removeMovieClip();
      _root.Av_Mult_Mc.btn_AvSource_mc.btnDisc_mc.removeMovieClip();
      _root.Av_Mult_Mc.btn_AvSource_mc.btnCD_mc.removeMovieClip();
      _root.Av_Mult_Mc.btn_AvSource_mc.btnMP3WMA_mc.removeMovieClip();
      _root.Av_Mult_Mc.btn_AvSource_mc.btnDVD_mc.removeMovieClip();
      _root.Av_Mult_Mc.btn_AvSource_mc.btnDIVX_mc.removeMovieClip();
      _root.Av_Mult_Mc.btn_AvSource_mc.btnUSB_mc.removeMovieClip();
      _root.Av_Mult_Mc.btn_AvSource_mc.btnIPod_mc.removeMovieClip();
      _root.Av_Mult_Mc.btn_AvSource_mc.btnBT_mc.removeMovieClip();
      _root.Av_Mult_Mc.btn_AvSource_mc.btnAVIN_mc.removeMovieClip();
      _root.Av_Mult_Mc.btn_AvSource_mc.btnAUX_mc.removeMovieClip();
      _root.Av_Mult_Mc.btn_AvSource_mc.btnTV_mc.removeMovieClip();
      _root.Av_Mult_Mc.btn_AvSource_mc.btnInfo_mc.removeMovieClip();
      _root.Av_Mult_Mc.btn_AvSource_mc.btn_phone_mc.removeMovieClip();
      _root.Av_Mult_Mc.btn_AvSource_mc.btn_prev_mc.removeMovieClip();
      _root.Av_Mult_Mc.btn_AvSource_mc.btn_next_mc.removeMovieClip();
   }
   fc_com_AudSetSrcBtn(Number(bf_sts_Aud.STUP_AUD_STS_SRC1),Number(bf_sts_Aud.STUP_AUD_BTN_SRC1),0);
   fc_com_AudSetSrcBtn(Number(bf_sts_Aud.STUP_AUD_STS_SRC2),Number(bf_sts_Aud.STUP_AUD_BTN_SRC2),1);
   fc_com_AudSetSrcBtn(Number(bf_sts_Aud.STUP_AUD_STS_SRC3),Number(bf_sts_Aud.STUP_AUD_BTN_SRC3),2);
   fc_com_AudSetSrcBtn(Number(bf_sts_Aud.STUP_AUD_STS_SRC4),Number(bf_sts_Aud.STUP_AUD_BTN_SRC4),3);
   fc_com_AudSetSrcBtn(Number(bf_sts_Aud.STUP_AUD_STS_SRC5),Number(bf_sts_Aud.STUP_AUD_BTN_SRC5),4);
   fc_com_AudSetSrcBtn(Number(bf_sts_Aud.STUP_AUD_STS_SRC6),Number(bf_sts_Aud.STUP_AUD_BTN_SRC6),5);
   fc_com_AudSetSrcBtn(Number(bf_sts_Aud.STUP_AUD_STS_SRC7),Number(bf_sts_Aud.STUP_AUD_BTN_SRC7),6);
   _root.Av_Mult_Mc.btn_sound_mc.btn_text.text = bf_sts_Aud.STUP_AUD_STR_BTNSND;
   _root.Av_Mult_Mc.btn_amsound_mc.btn_text.text = bf_sts_Aud.STUP_AUD_STR_BTNSND;
   _root.Av_Mult_Mc.btn_fmsound_mc.btn_text.text = bf_sts_Aud.STUP_AUD_STR_BTNSND;
   _root.Av_Mult_Mc.btn_cdsound_mc.btn_text.text = bf_sts_Aud.STUP_AUD_STR_BTNSND;
   _root.Av_Mult_Mc.btn_btasound_mc.btn_text.text = bf_sts_Aud.STUP_AUD_STR_BTNSND;
   _root.Av_Mult_Mc.btn_xmsound_mc.btn_text.text = bf_sts_Aud.STUP_AUD_STR_BTNSND;
   fc_com_SetBtn(_root.Av_Mult_Mc.btn_sound_mc,Number(bf_sts_Aud.STUP_AUD_BTN_SNDCOM));
   fc_com_SetBtn(_root.Av_Mult_Mc.btn_amsound_mc,Number(bf_sts_Aud.STUP_AUD_BTN_SNDAM));
   fc_com_SetBtn(_root.Av_Mult_Mc.btn_fmsound_mc,Number(bf_sts_Aud.STUP_AUD_BTN_SNDFM));
   fc_com_SetBtn(_root.Av_Mult_Mc.btn_cdsound_mc,Number(bf_sts_Aud.STUP_AUD_BTN_SNDCD));
   fc_com_SetBtn(_root.Av_Mult_Mc.btn_btasound_mc,Number(bf_sts_Aud.STUP_AUD_BTN_SNDBTA));
   fc_com_SetBtn(_root.Av_Mult_Mc.btn_xmsound_mc,Number(bf_sts_Aud.STUP_AUD_BTN_SNDXM));
   fc_com_SetBtn(_root.SpltBack_Mc.btn_Full_mc,Number(bf_sts_Aud.STUP_AUD_BTN_SPLT));
   if(Number(bf_sts_Aud.STUP_AUD_BTN_SNDBTA) == DRW_BTNATR_NONE)
   {
      _root.Av_Mult_Mc.SkinChg_btasound_mc.gotoAndStop(1);
   }
   else
   {
      _root.Av_Mult_Mc.SkinChg_btasound_mc.gotoAndStop(2);
   }
   if(Number(bf_sts_Aud.STUP_AUD_BTN_SNDXM) == DRW_BTNATR_NONE)
   {
      _root.Av_Mult_Mc.SkinChg_xmsound_mc.gotoAndStop(1);
   }
   else
   {
      _root.Av_Mult_Mc.SkinChg_xmsound_mc.gotoAndStop(2);
   }
}
function fc_com_AudSetSrcBtn(pid, atr, num)
{
   var _loc2_;
   var _loc3_ = [4,43,82,121,160,199,234];
   _loc2_ = null;
   var _loc0_;
   switch(pid)
   {
      case PID_AUD_BTN_AM:
         if(bf_sts_Aud.chg == "ON")
         {
            if((_loc0_ = Number(bf_sts_com.STUP_COM_DSPLNG)) !== M_SET_LNG_GER)
            {
               _root.Av_Mult_Mc.btn_AvSource_mc.attachMovie("btn_am_mc","btn_am_mc",1);
            }
            else
            {
               _root.Av_Mult_Mc.btn_AvSource_mc.attachMovie("btn_am01_mc","btn_am_mc",1);
            }
            _root.Av_Mult_Mc.btn_AvSource_mc.btn_am_mc._x = 0;
            _root.Av_Mult_Mc.btn_AvSource_mc.btn_am_mc._y = _loc3_[num];
            _root.Av_Mult_Mc.btn_AvSource_mc.btn_am_mc.onPress = fc_btn_SourceAm_PressHdlr;
            _root.Av_Mult_Mc.btn_AvSource_mc.btn_am_mc.onRelease = fc_btn_SourceAm_ReleaseHdlr;
         }
         _loc2_ = _root.Av_Mult_Mc.btn_AvSource_mc.btn_am_mc;
         break;
      case PID_AUD_BTN_FM:
         if(bf_sts_Aud.chg == "ON")
         {
            if((_loc0_ = Number(bf_sts_com.STUP_COM_DSPLNG)) !== M_SET_LNG_GER)
            {
               _root.Av_Mult_Mc.btn_AvSource_mc.attachMovie("btn_fm_mc","btn_fm_mc",2);
            }
            else
            {
               _root.Av_Mult_Mc.btn_AvSource_mc.attachMovie("btn_fm01_mc","btn_fm_mc",2);
            }
            _root.Av_Mult_Mc.btn_AvSource_mc.btn_fm_mc._x = 0;
            _root.Av_Mult_Mc.btn_AvSource_mc.btn_fm_mc._y = _loc3_[num];
            _root.Av_Mult_Mc.btn_AvSource_mc.btn_fm_mc.onPress = fc_btn_SourceFm_PressHdlr;
            _root.Av_Mult_Mc.btn_AvSource_mc.btn_fm_mc.onRelease = fc_btn_SourceFm_ReleaseHdlr;
         }
         _loc2_ = _root.Av_Mult_Mc.btn_AvSource_mc.btn_fm_mc;
         break;
      case PID_AUD_BTN_SAT:
         if(bf_sts_Aud.chg == "ON")
         {
            _root.Av_Mult_Mc.btn_AvSource_mc.attachMovie("btnSAT_mc","btnSAT_mc",3);
            _root.Av_Mult_Mc.btn_AvSource_mc.btnSAT_mc._x = 0;
            _root.Av_Mult_Mc.btn_AvSource_mc.btnSAT_mc._y = _loc3_[num];
            _root.Av_Mult_Mc.btn_AvSource_mc.btnSAT_mc.onPress = fc_btn_SourceSat_PressHdlr;
            _root.Av_Mult_Mc.btn_AvSource_mc.btnSAT_mc.onRelease = fc_btn_SourceSat_ReleaseHdlr;
         }
         _loc2_ = _root.Av_Mult_Mc.btn_AvSource_mc.btnSAT_mc;
         break;
      case PID_AUD_BTN_DAB:
         if(bf_sts_Aud.chg == "ON")
         {
            _root.Av_Mult_Mc.btn_AvSource_mc.attachMovie("btnDAB_mc","btnDAB_mc",4);
            _root.Av_Mult_Mc.btn_AvSource_mc.btnDAB_mc._x = 0;
            _root.Av_Mult_Mc.btn_AvSource_mc.btnDAB_mc._y = _loc3_[num];
            _root.Av_Mult_Mc.btn_AvSource_mc.btnDAB_mc.onPress = fc_btn_SourceDab_PressHdlr;
            _root.Av_Mult_Mc.btn_AvSource_mc.btnDAB_mc.onRelease = fc_btn_SourceSab_ReleaseHdlr;
         }
         _loc2_ = _root.Av_Mult_Mc.btn_AvSource_mc.btnDAB_mc;
         break;
      case PID_AUD_BTN_DISC:
         if(bf_sts_Aud.chg == "ON")
         {
            switch(Number(bf_sts_com.STUP_COM_DSPLNG))
            {
               case M_SET_LNG_POL:
                  _root.Av_Mult_Mc.btn_AvSource_mc.attachMovie("btnDisc01_mc","btnDisc_mc",5);
                  break;
               case M_SET_LNG_GRE:
                  _root.Av_Mult_Mc.btn_AvSource_mc.attachMovie("btnDisc02_mc","btnDisc_mc",5);
                  break;
               case M_SET_LNG_FIN:
                  _root.Av_Mult_Mc.btn_AvSource_mc.attachMovie("btnDisc03_mc","btnDisc_mc",5);
                  break;
               case M_SET_LNG_DAN:
               case M_SET_LNG_TUR:
               case M_SET_LNG_CZE:
                  _root.Av_Mult_Mc.btn_AvSource_mc.attachMovie("btnDisc04_mc","btnDisc_mc",5);
                  break;
               case M_SET_LNG_NOR:
                  _root.Av_Mult_Mc.btn_AvSource_mc.attachMovie("btnDisc05_mc","btnDisc_mc",5);
                  break;
               case M_SET_LNG_SWE:
                  _root.Av_Mult_Mc.btn_AvSource_mc.attachMovie("btnDisc06_mc","btnDisc_mc",5);
                  break;
               case M_SET_LNG_RUS:
               case M_SET_LNG_UKR:
                  _root.Av_Mult_Mc.btn_AvSource_mc.attachMovie("btnDisc07_mc","btnDisc_mc",5);
                  break;
               case M_SET_LNG_ESP_NA:
               case M_SET_LNG_ESP_EU:
               case M_SET_LNG_ITA:
               case M_SET_LNG_POR:
                  _root.Av_Mult_Mc.btn_AvSource_mc.attachMovie("btnDisc08_mc","btnDisc_mc",5);
                  break;
               case M_SET_LNG_FRN_NA:
               case M_SET_LNG_FRN_EU:
                  _root.Av_Mult_Mc.btn_AvSource_mc.attachMovie("btnDisc09_mc","btnDisc_mc",5);
                  break;
               default:
                  _root.Av_Mult_Mc.btn_AvSource_mc.attachMovie("btnDisc_mc","btnDisc_mc",5);
            }
            _root.Av_Mult_Mc.btn_AvSource_mc.btnDisc_mc._x = 0;
            _root.Av_Mult_Mc.btn_AvSource_mc.btnDisc_mc._y = _loc3_[num];
            _root.Av_Mult_Mc.btn_AvSource_mc.btnDisc_mc.onPress = fc_btn_SourceDisc_PressHdlr;
            _root.Av_Mult_Mc.btn_AvSource_mc.btnDisc_mc.onRelease = fc_btn_SourceDisc_ReleaseHdlr;
         }
         _loc2_ = _root.Av_Mult_Mc.btn_AvSource_mc.btnDisc_mc;
         break;
      case PID_AUD_BTN_CD:
         if(bf_sts_Aud.chg == "ON")
         {
            if((_loc0_ = Number(bf_sts_com.STUP_COM_DSPLNG)) !== M_SET_LNG_DUT)
            {
               _root.Av_Mult_Mc.btn_AvSource_mc.attachMovie("btnCD_mc","btnCD_mc",6);
            }
            else
            {
               _root.Av_Mult_Mc.btn_AvSource_mc.attachMovie("btnCD01_mc","btnCD_mc",6);
            }
            _root.Av_Mult_Mc.btn_AvSource_mc.btnCD_mc._x = 0;
            _root.Av_Mult_Mc.btn_AvSource_mc.btnCD_mc._y = _loc3_[num];
            _root.Av_Mult_Mc.btn_AvSource_mc.btnCD_mc.onPress = fc_btn_SourceCd_PressHdlr;
            _root.Av_Mult_Mc.btn_AvSource_mc.btnCD_mc.onRelease = fc_btn_SourceCd_ReleaseHdlr;
         }
         _loc2_ = _root.Av_Mult_Mc.btn_AvSource_mc.btnCD_mc;
         break;
      case PID_AUD_BTN_MP3:
         if(bf_sts_Aud.chg == "ON")
         {
            _root.Av_Mult_Mc.btn_AvSource_mc.attachMovie("btnMP3WMA_mc","btnMP3WMA_mc",7);
            _root.Av_Mult_Mc.btn_AvSource_mc.btnMP3WMA_mc._x = 0;
            _root.Av_Mult_Mc.btn_AvSource_mc.btnMP3WMA_mc._y = _loc3_[num];
            _root.Av_Mult_Mc.btn_AvSource_mc.btnMP3WMA_mc.onPress = fc_btn_SourceMp3_PressHdlr;
            _root.Av_Mult_Mc.btn_AvSource_mc.btnMP3WMA_mc.onRelease = fc_btn_SourceMp3_ReleaseHdlr;
         }
         _loc2_ = _root.Av_Mult_Mc.btn_AvSource_mc.btn_MP3WMA_mc;
         break;
      case PID_AUD_BTN_DVD:
         if(bf_sts_Aud.chg == "ON")
         {
            _root.Av_Mult_Mc.btn_AvSource_mc.attachMovie("btnDVD_mc","btnDVD_mc",8);
            _root.Av_Mult_Mc.btn_AvSource_mc.btnDVD_mc._x = 0;
            _root.Av_Mult_Mc.btn_AvSource_mc.btnDVD_mc._y = _loc3_[num];
            _root.Av_Mult_Mc.btn_AvSource_mc.btnDVD_mc.onPress = fc_btn_SourceDvd_PressHdlr;
            _root.Av_Mult_Mc.btn_AvSource_mc.btnDVD_mc.onRelease = fc_btn_SourceDvd_ReleaseHdlr;
         }
         _loc2_ = _root.Av_Mult_Mc.btn_AvSource_mc.btn_DVD_mc;
         break;
      case PID_AUD_BTN_DIVX:
         if(bf_sts_Aud.chg == "ON")
         {
            _root.Av_Mult_Mc.btn_AvSource_mc.attachMovie("btnDIVX_mc","btnDIVX_mc",9);
            _root.Av_Mult_Mc.btn_AvSource_mc.btnDIVX_mc._x = 0;
            _root.Av_Mult_Mc.btn_AvSource_mc.btnDIVX_mc._y = _loc3_[num];
            _root.Av_Mult_Mc.btn_AvSource_mc.btnDIVX_mc.onPress = fc_btn_SourceDivx_PressHdlr;
            _root.Av_Mult_Mc.btn_AvSource_mc.btnDIVX_mc.onRelease = fc_btn_SourceDivx_ReleaseHdlr;
         }
         _loc2_ = _root.Av_Mult_Mc.btn_AvSource_mc.btn_DIVX_mc;
         break;
      case PID_AUD_BTN_USB:
         if(bf_sts_Aud.chg == "ON")
         {
            if((_loc0_ = Number(bf_sts_com.STUP_COM_DSPLNG)) !== M_SET_LNG_DUT)
            {
               _root.Av_Mult_Mc.btn_AvSource_mc.attachMovie("btnUSB_mc","btnUSB_mc",10);
            }
            else
            {
               _root.Av_Mult_Mc.btn_AvSource_mc.attachMovie("btnUSB01_mc","btnUSB_mc",10);
            }
            _root.Av_Mult_Mc.btn_AvSource_mc.btnUSB_mc._x = 0;
            _root.Av_Mult_Mc.btn_AvSource_mc.btnUSB_mc._y = _loc3_[num];
            _root.Av_Mult_Mc.btn_AvSource_mc.btnUSB_mc.onPress = fc_btn_SourceUsb_PressHdlr;
            _root.Av_Mult_Mc.btn_AvSource_mc.btnUSB_mc.onRelease = fc_btn_SourceUsb_ReleaseHdlr;
         }
         _loc2_ = _root.Av_Mult_Mc.btn_AvSource_mc.btnUSB_mc;
         break;
      case PID_AUD_BTN_IPOD:
         if(bf_sts_Aud.chg == "ON")
         {
            _root.Av_Mult_Mc.btn_AvSource_mc.attachMovie("btnIPod_mc","btnIPod_mc",11);
            _root.Av_Mult_Mc.btn_AvSource_mc.btnIPod_mc._x = 0;
            _root.Av_Mult_Mc.btn_AvSource_mc.btnIPod_mc._y = _loc3_[num];
            _root.Av_Mult_Mc.btn_AvSource_mc.btnIPod_mc.onPress = fc_btn_SourceIpod_PressHdlr;
            _root.Av_Mult_Mc.btn_AvSource_mc.btnIPod_mc.onRelease = fc_btn_SourceIpod_ReleaseHdlr;
         }
         _loc2_ = _root.Av_Mult_Mc.btn_AvSource_mc.btnIPod_mc;
         break;
      case PID_AUD_BTN_BT:
         if(bf_sts_Aud.chg == "ON")
         {
            _root.Av_Mult_Mc.btn_AvSource_mc.attachMovie("btnBT_mc","btnBT_mc",12);
            _root.Av_Mult_Mc.btn_AvSource_mc.btnBT_mc._x = 0;
            _root.Av_Mult_Mc.btn_AvSource_mc.btnBT_mc._y = _loc3_[num];
            _root.Av_Mult_Mc.btn_AvSource_mc.btnBT_mc.onPress = fc_btn_SourceBta_PressHdlr;
            _root.Av_Mult_Mc.btn_AvSource_mc.btnBT_mc.onRelease = fc_btn_SourceBta_ReleaseHdlr;
         }
         _loc2_ = _root.Av_Mult_Mc.btn_AvSource_mc.btnBT_mc;
         break;
      case PID_AUD_BTN_AVIN:
         if(bf_sts_Aud.chg == "ON")
         {
            switch(Number(bf_sts_com.STUP_COM_DSPLNG))
            {
               case M_SET_LNG_GER:
                  _root.Av_Mult_Mc.btn_AvSource_mc.attachMovie("btnAVIN01_mc","btnAVIN_mc",13);
                  break;
               case M_SET_LNG_POL:
                  _root.Av_Mult_Mc.btn_AvSource_mc.attachMovie("btnAVIN02_mc","btnAVIN_mc",13);
                  break;
               default:
                  _root.Av_Mult_Mc.btn_AvSource_mc.attachMovie("btnAVIN_mc","btnAVIN_mc",13);
            }
            _root.Av_Mult_Mc.btn_AvSource_mc.btnAVIN_mc._x = 0;
            _root.Av_Mult_Mc.btn_AvSource_mc.btnAVIN_mc._y = _loc3_[num];
            _root.Av_Mult_Mc.btn_AvSource_mc.btnAVIN_mc.onPress = fc_btn_SourceAvin_PressHdlr;
            _root.Av_Mult_Mc.btn_AvSource_mc.btnAVIN_mc.onRelease = fc_btn_SourceAvin_ReleaseHdlr;
         }
         _loc2_ = _root.Av_Mult_Mc.btn_AvSource_mc.btnAVIN_mc;
         break;
      case PID_AUD_BTN_AUX:
         if(bf_sts_Aud.chg == "ON")
         {
            _root.Av_Mult_Mc.btn_AvSource_mc.attachMovie("btnAUX_mc","btnAUX_mc",14);
            _root.Av_Mult_Mc.btn_AvSource_mc.btnAUX_mc._x = 0;
            _root.Av_Mult_Mc.btn_AvSource_mc.btnAUX_mc._y = _loc3_[num];
            _root.Av_Mult_Mc.btn_AvSource_mc.btnAUX_mc.onPress = fc_btn_SourceAux_PressHdlr;
            _root.Av_Mult_Mc.btn_AvSource_mc.btnAUX_mc.onRelease = fc_btn_SourceAux_ReleaseHdlr;
         }
         _loc2_ = _root.Av_Mult_Mc.btn_AvSource_mc.btnAUX_mc;
         break;
      case PID_AUD_BTN_TV:
         if(bf_sts_Aud.chg == "ON")
         {
            _root.Av_Mult_Mc.btn_AvSource_mc.attachMovie("btnTV_mc","btnTV_mc",15);
            _root.Av_Mult_Mc.btn_AvSource_mc.btnTV_mc._x = 0;
            _root.Av_Mult_Mc.btn_AvSource_mc.btnTV_mc._y = _loc3_[num];
            _root.Av_Mult_Mc.btn_AvSource_mc.btnTV_mc.onPress = fc_btn_SourceTv_PressHdlr;
            _root.Av_Mult_Mc.btn_AvSource_mc.btnTV_mc.onRelease = fc_btn_SourceTv_ReleaseHdlr;
         }
         _loc2_ = _root.Av_Mult_Mc.btn_AvSource_mc.btnTV_mc;
         break;
      case PID_AUD_BTN_INFO:
         if(bf_sts_Aud.chg == "ON")
         {
            switch(Number(bf_sts_com.STUP_COM_DSPLNG))
            {
               case M_SET_LNG_UKR:
                  _root.Av_Mult_Mc.btn_AvSource_mc.attachMovie("btnInfo01_mc","btnInfo_mc",16);
                  break;
               case M_SET_LNG_GRE:
                  _root.Av_Mult_Mc.btn_AvSource_mc.attachMovie("btnInfo02_mc","btnInfo_mc",16);
                  break;
               case M_SET_LNG_RUS:
                  _root.Av_Mult_Mc.btn_AvSource_mc.attachMovie("btnInfo03_mc","btnInfo_mc",16);
                  break;
               default:
                  _root.Av_Mult_Mc.btn_AvSource_mc.attachMovie("btnInfo_mc","btnInfo_mc",16);
            }
            _root.Av_Mult_Mc.btn_AvSource_mc.btnInfo_mc._x = 0;
            _root.Av_Mult_Mc.btn_AvSource_mc.btnInfo_mc._y = _loc3_[num];
            _root.Av_Mult_Mc.btn_AvSource_mc.btnInfo_mc.onPress = fc_btn_SourceInfo_PressHdlr;
            _root.Av_Mult_Mc.btn_AvSource_mc.btnInfo_mc.onRelease = fc_btn_SourceInfo_ReleaseHdlr;
         }
         _loc2_ = _root.Av_Mult_Mc.btn_AvSource_mc.btnInfo_mc;
         break;
      case PID_AUD_BTN_PHONE:
         if(bf_sts_Aud.chg == "ON")
         {
            switch(Number(bf_sts_com.STUP_COM_DSPLNG))
            {
               case M_SET_LNG_SLO:
                  _root.Av_Mult_Mc.btn_AvSource_mc.attachMovie("btn_phone01_mc","btn_phone_mc",17);
                  break;
               case M_SET_LNG_CZE:
                  _root.Av_Mult_Mc.btn_AvSource_mc.attachMovie("btn_phone02_mc","btn_phone_mc",17);
                  break;
               case M_SET_LNG_RUS:
               case M_SET_LNG_UKR:
                  _root.Av_Mult_Mc.btn_AvSource_mc.attachMovie("btn_phone03_mc","btn_phone_mc",17);
                  break;
               case M_SET_LNG_GRE:
                  _root.Av_Mult_Mc.btn_AvSource_mc.attachMovie("btn_phone04_mc","btn_phone_mc",17);
                  break;
               case M_SET_LNG_FIN:
                  _root.Av_Mult_Mc.btn_AvSource_mc.attachMovie("btn_phone05_mc","btn_phone_mc",17);
                  break;
               case M_SET_LNG_DUT:
                  _root.Av_Mult_Mc.btn_AvSource_mc.attachMovie("btn_phone06_mc","btn_phone_mc",17);
                  break;
               case M_SET_LNG_ESP_EU:
                  _root.Av_Mult_Mc.btn_AvSource_mc.attachMovie("btn_phone07_mc","btn_phone_mc",17);
                  break;
               case M_SET_LNG_GER:
               case M_SET_LNG_SWE:
               case M_SET_LNG_NOR:
               case M_SET_LNG_DAN:
               case M_SET_LNG_POL:
               case M_SET_LNG_TUR:
               case M_SET_LNG_HUN:
               case M_SET_LNG_ROM:
                  _root.Av_Mult_Mc.btn_AvSource_mc.attachMovie("btn_phone08_mc","btn_phone_mc",17);
                  break;
               case M_SET_LNG_ITA:
               case M_SET_LNG_POR:
                  _root.Av_Mult_Mc.btn_AvSource_mc.attachMovie("btn_phone09_mc","btn_phone_mc",17);
                  break;
               case M_SET_LNG_FRN_EU:
                  _root.Av_Mult_Mc.btn_AvSource_mc.attachMovie("btn_phone10_mc","btn_phone_mc",17);
                  break;
               case M_SET_LNG_ESP_NA:
                  _root.Av_Mult_Mc.btn_AvSource_mc.attachMovie("btn_phone11_mc","btn_phone_mc",17);
                  break;
               case M_SET_LNG_FRN_NA:
                  _root.Av_Mult_Mc.btn_AvSource_mc.attachMovie("btn_phone12_mc","btn_phone_mc",17);
                  break;
               default:
                  _root.Av_Mult_Mc.btn_AvSource_mc.attachMovie("btn_phone_mc","btn_phone_mc",17);
            }
            _root.Av_Mult_Mc.btn_AvSource_mc.btn_phone_mc._x = 0;
            _root.Av_Mult_Mc.btn_AvSource_mc.btn_phone_mc._y = _loc3_[num];
            _root.Av_Mult_Mc.btn_AvSource_mc.btn_phone_mc.onPress = fc_btn_SourceHF_PressHdlr;
            _root.Av_Mult_Mc.btn_AvSource_mc.btn_phone_mc.onRelease = fc_btn_SourceHF_ReleaseHdlr;
         }
         _loc2_ = _root.Av_Mult_Mc.btn_AvSource_mc.btn_phone_mc;
         break;
      case PID_AUD_BTN_UP:
         if(bf_sts_Aud.chg == "ON")
         {
            _root.Av_Mult_Mc.btn_AvSource_mc.attachMovie("btn_prev_mc","btn_prev_mc",18);
            _root.Av_Mult_Mc.btn_AvSource_mc.btn_prev_mc._x = 0;
            _root.Av_Mult_Mc.btn_AvSource_mc.btn_prev_mc._y = _loc3_[num];
            _root.Av_Mult_Mc.btn_AvSource_mc.btn_prev_mc.onPress = fc_btn_SourcePrev_PressHdlr;
            _root.Av_Mult_Mc.btn_AvSource_mc.btn_prev_mc.onRelease = fc_btn_SourcePrev_ReleaseHdlr;
         }
         _loc2_ = _root.Av_Mult_Mc.btn_AvSource_mc.btn_prev_mc;
         break;
      case PID_AUD_BTN_DN:
         if(bf_sts_Aud.chg == "ON")
         {
            _root.Av_Mult_Mc.btn_AvSource_mc.attachMovie("btn_next_mc","btn_next_mc",19);
            _root.Av_Mult_Mc.btn_AvSource_mc.btn_next_mc._x = 0;
            _root.Av_Mult_Mc.btn_AvSource_mc.btn_next_mc._y = _loc3_[num];
            _root.Av_Mult_Mc.btn_AvSource_mc.btn_next_mc.onPress = fc_btn_SourceNext_PressHdlr;
            _root.Av_Mult_Mc.btn_AvSource_mc.btn_next_mc.onRelease = fc_btn_SourceNext_ReleaseHdlr;
         }
         _loc2_ = _root.Av_Mult_Mc.btn_AvSource_mc.btn_next_mc;
   }
   fc_com_SetBtn(_loc2_,atr);
}
function fc_com_BkmSetHdlr()
{
   _root.bkm_mc.non_mc.onPress = fc_btn_NonPressHdlr;
}
function fc_com_BkmDelHdlr()
{
   _root.tsw_inp = null;
   delete _root.bkm_mc.non_mc.onPress;
}
function fc_com_BkmSetCau()
{
   switch(Number(bf_sts_com.STUP_COM_DSPLNG))
   {
      case M_SET_LNG_ENG_NA:
         _root.bkm_mc.cau_mc.gotoAndStop(BKM_FRAME_US);
         return;
      case M_SET_LNG_FRN_NA:
         _root.bkm_mc.cau_mc.gotoAndStop(BKM_FRAME_NFRN);
         return;
      case M_SET_LNG_FRN_EU:
         _root.bkm_mc.cau_mc.gotoAndStop(BKM_FRAME_FRN);
         return;
      case M_SET_LNG_ESP_NA:
         _root.bkm_mc.cau_mc.gotoAndStop(BKM_FRAME_NESP);
         return;
      case M_SET_LNG_ESP_EU:
         _root.bkm_mc.cau_mc.gotoAndStop(BKM_FRAME_ESP);
         return;
      case M_SET_LNG_DAN:
         _root.bkm_mc.cau_mc.gotoAndStop(BKM_FRAME_DEN);
         return;
      case M_SET_LNG_GER:
         _root.bkm_mc.cau_mc.gotoAndStop(BKM_FRAME_GER);
         return;
      case M_SET_LNG_ENG_EU:
      case M_SET_LNG_ENG_AU:
         if(Number(bf_sts_com.STUP_COM_MODEL) == DRW_MODEL_SUBARU)
         {
            _root.bkm_mc.cau_mc.gotoAndStop(BKM_FRAME_UK);
         }
         else
         {
            _root.bkm_mc.cau_mc.gotoAndStop(BKM_FRAME_CBU);
         }
         return;
      case M_SET_LNG_ITA:
         _root.bkm_mc.cau_mc.gotoAndStop(BKM_FRAME_ITA);
         return;
      case M_SET_LNG_DUT:
         _root.bkm_mc.cau_mc.gotoAndStop(BKM_FRAME_DUT);
         return;
      case M_SET_LNG_NOR:
         _root.bkm_mc.cau_mc.gotoAndStop(BKM_FRAME_NOR);
         return;
      case M_SET_LNG_POR:
         _root.bkm_mc.cau_mc.gotoAndStop(BKM_FRAME_POR);
         return;
      case M_SET_LNG_FIN:
         _root.bkm_mc.cau_mc.gotoAndStop(BKM_FRAME_FIN);
         return;
      case M_SET_LNG_SWE:
         _root.bkm_mc.cau_mc.gotoAndStop(BKM_FRAME_SWE);
         return;
      case M_SET_LNG_CZE:
         _root.bkm_mc.cau_mc.gotoAndStop(BKM_FRAME_CZE);
         return;
      case M_SET_LNG_ROM:
         _root.bkm_mc.cau_mc.gotoAndStop(BKM_FRAME_ROM);
         return;
      case M_SET_LNG_HUN:
         _root.bkm_mc.cau_mc.gotoAndStop(BKM_FRAME_HUN);
         return;
      case M_SET_LNG_POL:
         _root.bkm_mc.cau_mc.gotoAndStop(BKM_FRAME_POL);
         return;
      case M_SET_LNG_GRE:
         _root.bkm_mc.cau_mc.gotoAndStop(BKM_FRAME_GRE);
         return;
      case M_SET_LNG_RUS:
         _root.bkm_mc.cau_mc.gotoAndStop(BKM_FRAME_RUS);
         return;
      case M_SET_LNG_SLO:
         _root.bkm_mc.cau_mc.gotoAndStop(BKM_FRAME_SLO);
         return;
      case M_SET_LNG_TUR:
         _root.bkm_mc.cau_mc.gotoAndStop(BKM_FRAME_TUR);
         return;
      case M_SET_LNG_UKR:
         _root.bkm_mc.cau_mc.gotoAndStop(BKM_FRAME_UKR);
         return;
      case M_SET_LNG_ENG_AU:
         _root.bkm_mc.cau_mc.gotoAndStop(BKM_FRAME_AU);
         return;
      default:
         _root.bkm_mc.cau_mc.gotoAndStop(BKM_FRAME_US);
         return;
   }
}
function fc_com_BkmUpdSts()
{
}
function fc_com_FullSetHdlr()
{
   _root.SpltBack_Mc.btn_Full_mc.onPress = fc_btn_FullPressHdlr;
   _root.SpltBack_Mc.btn_Full_mc.onRelease = fc_btn_FullReleaseHdlr;
   _root.SpltBack_Mc.btn_Full_mc.onReleaseOutside = fc_btn_FullReleaseHdlr;
}
function fc_com_FullDelHdlr()
{
   delete _root.SpltBack_Mc.btn_Full_mc.onPress;
   delete _root.SpltBack_Mc.btn_Full_mc.onRelease;
   delete _root.SpltBack_Mc.btn_Full_mc.onReleaseOutside;
}
var standard = 10;
var Start = 0;
var IntervalID = Array();
var IntervalTime = 200;
var m_gcIntervalCounter = 0;
onEnterFrame = intervalGC;
var tb_drw_IndSiz = [[0,0,0],[0,0,0],[0,0,0],[0,0,0],[0,0,0],[42,0,0],[37,67,0],[32,57,97],[27,52,82],[22,47,77],[22,42,67],[17,37,62],[17,32,57],[17,32,52],[17,27,47],[12,27,47],[12,27,42],[12,22,42],[12,22,37],[12,22,37],[12,22,32],[12,22,32],[7,17,32],[7,17,27],[7,17,27],[7,17,27],[7,17,27],[7,17,27],[7,17,22],[7,12,22],[7,12,22],[7,12,22],[7,12,22],[7,12,22],[7,12,22],[7,12,17],[7,12,17],[7,12,17],[7,12,17],[7,12,17],[7,12,17],[7,12,17],[7,12,17],[7,12,17],[7,7,17],[7,7,17],[7,7,17],[7,7,12],[7,7,12],[7,7,12],[7,7,12],[7,7,12],[7,7,12],[7,7,12],[7,7,12],[7,7,12],[7,7,12],[7,7,12],[7,7,12],[7,7,12],[7,7,12],[7,7,12],[7,7,12],[7,7,12],[7,7,12],[7,7,12],[7,7,12],[7,7,12],[7,7,12],[7,7,12],[7,7,12],[7,7,7],[7,7,7]];
var MSG_MCTYP_NONE = "";
var MSG_MCTYP_NML = "msg_nml_mc";
var MSG_MCTYP_VOI = "msg_voi_mc";
var MSG_MCTYP_VOI2 = "msg_voi_mc2";
var MSG_MCTYP_NV = "msg_nv_mc";
var bf_com_MsgMng = new Object();
bf_com_MsgMng.last = M_DSP_MSG_OFF;
bf_com_MsgMng.dsp_mc = null;
var tb_com_Msg = [MSG_MCTYP_NONE,MSG_MCTYP_NML,MSG_MCTYP_NML,MSG_MCTYP_NML,MSG_MCTYP_NML,MSG_MCTYP_NML,MSG_MCTYP_NML,MSG_MCTYP_NML,MSG_MCTYP_NML,MSG_MCTYP_NML,MSG_MCTYP_NML,MSG_MCTYP_NML,MSG_MCTYP_NML,MSG_MCTYP_NML,MSG_MCTYP_NML,MSG_MCTYP_NML,MSG_MCTYP_NML,MSG_MCTYP_NML,MSG_MCTYP_NML,MSG_MCTYP_NML,MSG_MCTYP_NML,MSG_MCTYP_NML,MSG_MCTYP_NML,MSG_MCTYP_NML,MSG_MCTYP_NML,MSG_MCTYP_NML,MSG_MCTYP_NML,MSG_MCTYP_NML,MSG_MCTYP_NML,MSG_MCTYP_NML,MSG_MCTYP_NML,MSG_MCTYP_NML,MSG_MCTYP_NML,MSG_MCTYP_NML,MSG_MCTYP_NML,MSG_MCTYP_NML,MSG_MCTYP_NML,MSG_MCTYP_NML,MSG_MCTYP_NML,MSG_MCTYP_NML,MSG_MCTYP_NML,MSG_MCTYP_NML,MSG_MCTYP_NML,MSG_MCTYP_NML,MSG_MCTYP_NML,MSG_MCTYP_NML,MSG_MCTYP_NML,MSG_MCTYP_NML,MSG_MCTYP_NONE,MSG_MCTYP_NONE,MSG_MCTYP_NML,MSG_MCTYP_NML,MSG_MCTYP_NML,MSG_MCTYP_NML,MSG_MCTYP_NML,MSG_MCTYP_NML,MSG_MCTYP_NML,MSG_MCTYP_NONE,MSG_MCTYP_NONE,MSG_MCTYP_NONE,MSG_MCTYP_NML,MSG_MCTYP_NML,MSG_MCTYP_NML,MSG_MCTYP_NML,MSG_MCTYP_NML,MSG_MCTYP_NML,MSG_MCTYP_NML,MSG_MCTYP_NML,MSG_MCTYP_NML,MSG_MCTYP_VOI,MSG_MCTYP_VOI,MSG_MCTYP_VOI,MSG_MCTYP_VOI,MSG_MCTYP_VOI,MSG_MCTYP_VOI,MSG_MCTYP_VOI,MSG_MCTYP_VOI,MSG_MCTYP_VOI,MSG_MCTYP_VOI,MSG_MCTYP_VOI,MSG_MCTYP_VOI,MSG_MCTYP_NML,MSG_MCTYP_NML,MSG_MCTYP_NML,MSG_MCTYP_NML,MSG_MCTYP_NML,MSG_MCTYP_NML,MSG_MCTYP_NML,MSG_MCTYP_NML,MSG_MCTYP_NML,MSG_MCTYP_NML,MSG_MCTYP_NML,MSG_MCTYP_NML,MSG_MCTYP_NML,MSG_MCTYP_NML,MSG_MCTYP_NML,MSG_MCTYP_NML,MSG_MCTYP_NML,MSG_MCTYP_NML,MSG_MCTYP_NML,MSG_MCTYP_VOI,MSG_MCTYP_VOI,MSG_MCTYP_VOI,MSG_MCTYP_VOI,MSG_MCTYP_VOI,MSG_MCTYP_VOI,MSG_MCTYP_VOI,MSG_MCTYP_VOI,MSG_MCTYP_VOI,MSG_MCTYP_NML,MSG_MCTYP_NML,MSG_MCTYP_NML,MSG_MCTYP_NML,MSG_MCTYP_NML,MSG_MCTYP_NML,MSG_MCTYP_NML,MSG_MCTYP_NML,MSG_MCTYP_NML,MSG_MCTYP_NML,MSG_MCTYP_NML,MSG_MCTYP_NML,MSG_MCTYP_NML,MSG_MCTYP_NML,MSG_MCTYP_NML,MSG_MCTYP_NML,MSG_MCTYP_NML,MSG_MCTYP_NML,MSG_MCTYP_NML,MSG_MCTYP_VOI,MSG_MCTYP_VOI,MSG_MCTYP_VOI,MSG_MCTYP_VOI,MSG_MCTYP_NONE,MSG_MCTYP_NONE,MSG_MCTYP_NONE,MSG_MCTYP_NONE,MSG_MCTYP_NONE,MSG_MCTYP_NONE,MSG_MCTYP_VOI,MSG_MCTYP_NONE,MSG_MCTYP_VOI,MSG_MCTYP_VOI,MSG_MCTYP_NONE,MSG_MCTYP_VOI,MSG_MCTYP_VOI,MSG_MCTYP_VOI,MSG_MCTYP_VOI,MSG_MCTYP_VOI,MSG_MCTYP_VOI,MSG_MCTYP_VOI,MSG_MCTYP_VOI,MSG_MCTYP_VOI,MSG_MCTYP_VOI,MSG_MCTYP_VOI,MSG_MCTYP_VOI,MSG_MCTYP_VOI,MSG_MCTYP_VOI,MSG_MCTYP_VOI,MSG_MCTYP_VOI,MSG_MCTYP_VOI,MSG_MCTYP_VOI,MSG_MCTYP_NML,MSG_MCTYP_NML,MSG_MCTYP_NML,MSG_MCTYP_NML,MSG_MCTYP_NONE,MSG_MCTYP_NML,MSG_MCTYP_NML,MSG_MCTYP_NML,MSG_MCTYP_NML,MSG_MCTYP_NML,MSG_MCTYP_VOI,MSG_MCTYP_NONE,MSG_MCTYP_NONE,MSG_MCTYP_VOI,MSG_MCTYP_VOI,MSG_MCTYP_VOI,MSG_MCTYP_VOI,MSG_MCTYP_VOI,MSG_MCTYP_NML,MSG_MCTYP_VOI,MSG_MCTYP_VOI,MSG_MCTYP_VOI,MSG_MCTYP_VOI,MSG_MCTYP_VOI2,MSG_MCTYP_VOI,MSG_MCTYP_VOI,MSG_MCTYP_VOI,MSG_MCTYP_VOI,MSG_MCTYP_VOI,MSG_MCTYP_NML,MSG_MCTYP_NML,MSG_MCTYP_NML,MSG_MCTYP_NML,MSG_MCTYP_NML,MSG_MCTYP_NONE,MSG_MCTYP_NONE,MSG_MCTYP_NONE,MSG_MCTYP_NONE,MSG_MCTYP_NONE,MSG_MCTYP_NONE,MSG_MCTYP_NV,MSG_MCTYP_NONE,MSG_MCTYP_NONE,MSG_MCTYP_NONE,MSG_MCTYP_NONE,MSG_MCTYP_NONE,MSG_MCTYP_NONE,MSG_MCTYP_NONE,MSG_MCTYP_NONE,MSG_MCTYP_NONE,MSG_MCTYP_NONE,MSG_MCTYP_NONE,MSG_MCTYP_NONE,MSG_MCTYP_NONE,MSG_MCTYP_NONE,MSG_MCTYP_NONE,MSG_MCTYP_NONE,MSG_MCTYP_NONE,MSG_MCTYP_NONE,MSG_MCTYP_NONE,MSG_MCTYP_NONE,MSG_MCTYP_NONE,MSG_MCTYP_NONE,MSG_MCTYP_NONE,MSG_MCTYP_NONE,MSG_MCTYP_NONE,MSG_MCTYP_NONE,MSG_MCTYP_NONE,MSG_MCTYP_NONE,MSG_MCTYP_NONE,MSG_MCTYP_NONE,MSG_MCTYP_NONE,MSG_MCTYP_NONE,MSG_MCTYP_NONE,MSG_MCTYP_NONE,MSG_MCTYP_NONE,MSG_MCTYP_NONE,MSG_MCTYP_NONE,MSG_MCTYP_NONE,MSG_MCTYP_NONE,MSG_MCTYP_NONE,MSG_MCTYP_NONE,MSG_MCTYP_NONE,MSG_MCTYP_NONE,MSG_MCTYP_NONE,MSG_MCTYP_NONE,MSG_MCTYP_NONE,MSG_MCTYP_NONE,MSG_MCTYP_NONE,MSG_MCTYP_NONE,MSG_MCTYP_NONE,MSG_MCTYP_NONE,MSG_MCTYP_NONE,MSG_MCTYP_NONE,MSG_MCTYP_NONE,MSG_MCTYP_NONE,MSG_MCTYP_NONE,MSG_MCTYP_NONE,MSG_MCTYP_NONE,MSG_MCTYP_NONE,MSG_MCTYP_NONE,MSG_MCTYP_NONE,MSG_MCTYP_NONE,MSG_MCTYP_NONE,MSG_MCTYP_NONE,MSG_MCTYP_NONE,MSG_MCTYP_NONE,MSG_MCTYP_NONE,MSG_MCTYP_NONE,MSG_MCTYP_NONE,MSG_MCTYP_NONE,MSG_MCTYP_NONE,MSG_MCTYP_NONE,MSG_MCTYP_NONE,MSG_MCTYP_NONE,MSG_MCTYP_NONE,MSG_MCTYP_NONE,MSG_MCTYP_NONE,MSG_MCTYP_NONE,MSG_MCTYP_NONE,MSG_MCTYP_NONE,MSG_MCTYP_NONE,MSG_MCTYP_NONE,MSG_MCTYP_NONE,MSG_MCTYP_NONE,MSG_MCTYP_NONE,MSG_MCTYP_NONE,MSG_MCTYP_NONE,MSG_MCTYP_NONE,MSG_MCTYP_NONE,MSG_MCTYP_NONE,MSG_MCTYP_NONE,MSG_MCTYP_NONE,MSG_MCTYP_NONE,MSG_MCTYP_NONE,MSG_MCTYP_NONE,MSG_MCTYP_NONE,MSG_MCTYP_NONE,MSG_MCTYP_NONE,MSG_MCTYP_NONE,MSG_MCTYP_NML,MSG_MCTYP_NML,MSG_MCTYP_NML,MSG_MCTYP_NML,MSG_MCTYP_NML,MSG_MCTYP_NML,MSG_MCTYP_NML,MSG_MCTYP_NML,MSG_MCTYP_NML,MSG_MCTYP_NML,MSG_MCTYP_NML,MSG_MCTYP_NML,MSG_MCTYP_NML,MSG_MCTYP_NML,MSG_MCTYP_NML,MSG_MCTYP_NML,MSG_MCTYP_NML,MSG_MCTYP_NML,MSG_MCTYP_NML,MSG_MCTYP_NML,MSG_MCTYP_NML,MSG_MCTYP_NML,MSG_MCTYP_NML,MSG_MCTYP_NML,MSG_MCTYP_NML,MSG_MCTYP_NML,MSG_MCTYP_NML,MSG_MCTYP_NML,MSG_MCTYP_NML,MSG_MCTYP_NML,MSG_MCTYP_NML];
var voi_fmt16BL = new TextFormat();
voi_fmt16BL.bold = true;
voi_fmt16BL.font = "Tahoma";
voi_fmt16BL.size = 16;
voi_fmt16BL.align = "left";
voi_fmt16BL.color = 16777215;
var voi_fmt18BL = new TextFormat();
voi_fmt18BL.bold = true;
voi_fmt18BL.font = "Tahoma";
voi_fmt18BL.size = 18;
voi_fmt18BL.align = "left";
voi_fmt18BL.color = 16777215;
var voi_fmt12BC = new TextFormat();
voi_fmt12BC.bold = true;
voi_fmt12BC.font = "Tahoma";
voi_fmt12BC.size = 12;
voi_fmt12BC.align = "center";
voi_fmt12BC.color = 16777215;
var voi_fmt14BC = new TextFormat();
voi_fmt14BC.bold = true;
voi_fmt14BC.font = "Tahoma";
voi_fmt14BC.size = 14;
voi_fmt14BC.align = "center";
voi_fmt14BC.color = 16777215;
var voi_fmt16BC = new TextFormat();
voi_fmt16BC.bold = true;
voi_fmt16BC.font = "Tahoma";
voi_fmt16BC.size = 16;
voi_fmt16BC.align = "center";
voi_fmt16BC.color = 16777215;
var arr_handsfree_sts = new Array(6);
var arr_handsfree_lstmc = new Array(6);
var arr_handsfree_lstval = new Array("Call <Name>","Call <Name> Mobile/Office","Speed Dial <Number>","History","Dial <Number>","Redial");
var arr_locachoice_sts = new Array(4);
var arr_locachoice_lstmc = new Array(4);
var arr_locachoice_basemc = new Array(4);
var arr_locachoice_basetext = new Array(4);
var arr_locachoice_lstval = new Array("Mobile","Office","Home","Other");
this.Av_Mult_Mc._x = this.N_MULTX_NV;
this.Av_Mult_Mc._x = this.N_MULTX_NV;
var tb_sud_FadPos = [0,0,0,10,10,22,22,36,36,49,49,62,62,75,75,88,102,102,113,113,125,125,142,142,154,154,168,168,178,178,178];
var tb_sud_BalPos = [0,0,0,13,13,29,29,46,46,62,62,78,78,94,94,110,126,126,142,142,158,158,176,176,190,190,206,206,220,220,220];
var ONS_ANM_STA_BGN_Y = -69;
var ONS_ANM_STA_FIX_Y = 0;
var ONS_ANM_END_BGN_Y = 0;
var ONS_ANM_END_FIX_Y = -69;
var ONS_OVER_MUTE = 1;
var ONS_OVER_PAUSE = 2;
var ons_fmt = new TextFormat();
ons_fmt.bold = true;
ons_fmt.font = "Tahoma";
stop();
var ALT_MCTYP_NONE = "";
var ALT_MCTYP_NML = "alt_nml_mc";
var ALT_MCTYP_ICN = "alt_icn_mc";
var ALT_MCTYP_MSG = "msg_nml_mc";
var ALT_MCTYP_NAV = "nv_alt_mc";
var ALT_BTNTYP_260x40 = "btn_260x40_mc";
var ALT_BTNTYP_210x40 = "btn_210x40_mc";
var ALT_BTNTYP_140x40 = "btn_140x40_mc";
var ALT_BTNTYP_OFFHOCK = "btn_offhk_mc";
var ALT_IDX_TYPE = 0;
var ALT_IDX_BTN1 = 1;
var ALT_IDX_BTN2 = 2;
var ALT_IDX_BTN3 = 3;
var ALT_IDX_BTNID1 = 4;
var ALT_IDX_BTNID2 = 5;
var ALT_IDX_BTNID3 = 6;
var M_BL_ALT_MOD_MSG_RCV = 63;
var bf_com_AltMng = new Object();
bf_com_AltMng.last = M_ALT_MOD_OFF;
bf_com_AltMng.dsp_mc = null;
var tb_com_Alt = [[ALT_MCTYP_NONE,ALT_BTNTYP_NONE,ALT_BTNTYP_NONE,ALT_BTNTYP_NONE,"00000","00000","00000"],[ALT_MCTYP_NML,ALT_BTNTYP_210x40,ALT_BTNTYP_210x40,ALT_BTNTYP_NONE,BID_HFALT_YES,BID_HFALT_NO,"00000"],[ALT_MCTYP_NML,ALT_BTNTYP_210x40,ALT_BTNTYP_210x40,ALT_BTNTYP_NONE,BID_HFALT_YES,BID_HFALT_NO,"00000"],[ALT_MCTYP_NML,ALT_BTNTYP_210x40,ALT_BTNTYP_210x40,ALT_BTNTYP_NONE,BID_HFALT_YES,BID_HFALT_NO,"00000"],[ALT_MCTYP_MSG,ALT_BTNTYP_NONE,ALT_BTNTYP_NONE,ALT_BTNTYP_NONE,"00000","00000","00000"],[ALT_MCTYP_NML,ALT_BTNTYP_210x40,ALT_BTNTYP_210x40,ALT_BTNTYP_NONE,BID_HFALT_YES,BID_HFALT_NO,"00000"],[ALT_MCTYP_MSG,ALT_BTNTYP_NONE,ALT_BTNTYP_NONE,ALT_BTNTYP_NONE,"00000","00000","00000"],[ALT_MCTYP_ICN,ALT_BTNTYP_210x40,ALT_BTNTYP_210x40,ALT_BTNTYP_NONE,BID_HFALT_YES,BID_HFALT_NO,"00000"],[ALT_MCTYP_NML,ALT_BTNTYP_210x40,ALT_BTNTYP_210x40,ALT_BTNTYP_NONE,BID_HFALT_YES,BID_HFALT_NO,"00000"],[ALT_MCTYP_NML,ALT_BTNTYP_260x40,ALT_BTNTYP_NONE,ALT_BTNTYP_NONE,BID_HFALT_CANCEL,"00000","00000"],[ALT_MCTYP_NML,ALT_BTNTYP_210x40,ALT_BTNTYP_210x40,ALT_BTNTYP_NONE,BID_HFALT_YES,BID_HFALT_NO,"00000"],[ALT_MCTYP_NML,ALT_BTNTYP_210x40,ALT_BTNTYP_210x40,ALT_BTNTYP_NONE,BID_HFALT_YES,BID_HFALT_NO,"00000"],null,null,null,null,null,null,null,null,[ALT_MCTYP_NAV,ALT_BTNTYP_NONE,ALT_BTNTYP_NONE,ALT_BTNTYP_NONE,BID_NVALT_BTN1,"00000","00000"],[ALT_MCTYP_NAV,ALT_BTNTYP_NONE,ALT_BTNTYP_NONE,ALT_BTNTYP_NONE,BID_NVALT_BTN1,BID_NVALT_BTN2,"00000"],[ALT_MCTYP_NAV,ALT_BTNTYP_NONE,ALT_BTNTYP_NONE,ALT_BTNTYP_NONE,BID_NVALT_BTN1,BID_NVALT_BTN2,BID_NVALT_BTN3],null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,[ALT_MCTYP_NML,ALT_BTNTYP_210x40,ALT_BTNTYP_210x40,ALT_BTNTYP_NONE,BID_HFALT_YES,BID_HFALT_NO,"00000"],[ALT_MCTYP_NML,ALT_BTNTYP_210x40,ALT_BTNTYP_210x40,ALT_BTNTYP_NONE,BID_HFALT_YES,BID_HFALT_NO,"00000"],[ALT_MCTYP_NML,ALT_BTNTYP_210x40,ALT_BTNTYP_210x40,ALT_BTNTYP_NONE,BID_HFALT_YES,BID_HFALT_NO,"00000"],[ALT_MCTYP_NML,ALT_BTNTYP_210x40,ALT_BTNTYP_210x40,ALT_BTNTYP_NONE,BID_HFALT_YES,BID_HFALT_NO,"00000"],[ALT_MCTYP_NML,ALT_BTNTYP_210x40,ALT_BTNTYP_210x40,ALT_BTNTYP_NONE,BID_HFALT_YES,BID_HFALT_NO,"00000"],[ALT_MCTYP_MSG,ALT_BTNTYP_NONE,ALT_BTNTYP_NONE,ALT_BTNTYP_NONE,"00000","00000","00000"],[ALT_MCTYP_NML,ALT_BTNTYP_210x40,ALT_BTNTYP_210x40,ALT_BTNTYP_NONE,BID_HFALT_YES,BID_HFALT_NO,"00000"],[ALT_MCTYP_NML,ALT_BTNTYP_210x40,ALT_BTNTYP_210x40,ALT_BTNTYP_NONE,BID_HFALT_YES,BID_HFALT_NO,"00000"],[ALT_MCTYP_NML,ALT_BTNTYP_210x40,ALT_BTNTYP_210x40,ALT_BTNTYP_NONE,BID_HFALT_YES,BID_HFALT_NO,"00000"],[ALT_MCTYP_NML,ALT_BTNTYP_260x40,ALT_BTNTYP_NONE,ALT_BTNTYP_NONE,BID_HFALT_CANCEL,"00000","00000"],[ALT_MCTYP_NML,ALT_BTNTYP_210x40,ALT_BTNTYP_210x40,ALT_BTNTYP_NONE,BID_HFALT_RTRY,BID_HFALT_CANCEL,"00000"],[ALT_MCTYP_NML,ALT_BTNTYP_210x40,ALT_BTNTYP_210x40,ALT_BTNTYP_NONE,BID_HFALT_YES,BID_HFALT_NO,"00000"],[ALT_MCTYP_NML,ALT_BTNTYP_140x40,ALT_BTNTYP_OFFHOCK,ALT_BTNTYP_140x40,BID_HFALT_READ,BID_HFALT_OFFHK,BID_HFALT_IGNR],null,null,[ALT_MCTYP_NML,ALT_BTNTYP_260x40,ALT_BTNTYP_NONE,ALT_BTNTYP_NONE,BID_HFALT_CANCEL,"00000","00000"],null,[ALT_MCTYP_NML,ALT_BTNTYP_210x40,ALT_BTNTYP_210x40,ALT_BTNTYP_NONE,BID_HFALT_YES,BID_HFALT_NO,"00000"],[ALT_MCTYP_NML,ALT_BTNTYP_210x40,ALT_BTNTYP_210x40,ALT_BTNTYP_NONE,BID_HFALT_YES,BID_HFALT_NO,"00000"],[ALT_MCTYP_NML,ALT_BTNTYP_210x40,ALT_BTNTYP_210x40,ALT_BTNTYP_NONE,BID_HFALT_YES,BID_HFALT_NO,"00000"],[ALT_MCTYP_NML,ALT_BTNTYP_210x40,ALT_BTNTYP_210x40,ALT_BTNTYP_NONE,BID_HFALT_YES,BID_HFALT_NO,"00000"]];
var tb_com_TxtPos = [[[-100,-100,-100,-100],[-100,-100,-100,-100],[-100,-100,-100,-100],[-100,-100,-100,-100],[-100,-100,-100,-100]],[[-100,-100,-100,-100],[103,-100,-100,-100],[91,115,-100,-100],[79,103,127,-100],[67,91,115,139]],[[-100,-100,-100,-100],[118,-100,-100,-100],[106,130,-100,-100],[94,118,142,-100],[82,106,130,154]],[[-100,-100,-100,-100],[119,-100,-100,-100],[107,131,-100,-100],[95,119,143,-100],[83,107,131,155]]];
_root.Av_Mult_Mc.time_mc._y = N_TIME_NON;
var BKM_FRAME_NFRN = "NFrance";
var BKM_FRAME_NESP = "NSpain";
var BKM_FRAME_RUS = "Russia";
var BKM_FRAME_GRE = "Greece";
var BKM_FRAME_POL = "Poland";
var BKM_FRAME_UKR = "Ukraine";
var BKM_FRAME_TUR = "Turkey";
var BKM_FRAME_HUN = "Hungary";
var BKM_FRAME_CZE = "Czech";
var BKM_FRAME_SLO = "Slovakia";
var BKM_FRAME_ROM = "Romania";
var BKM_FRAME_NOR = "Norway";
var BKM_FRAME_FIN = "Finland";
var BKM_FRAME_SWE = "Sweden";
var BKM_FRAME_DEN = "Denmark";
var BKM_FRAME_POR = "Portugal";
var BKM_FRAME_DUT = "Netherlands";
var BKM_FRAME_ESP = "Spain";
var BKM_FRAME_ITA = "Italy";
var BKM_FRAME_FRN = "France";
var BKM_FRAME_GER = "Germany";
var BKM_FRAME_US = "US";
var BKM_FRAME_UK = "UK";
var BKM_FRAME_AU = "AU";
var BKM_FRAME_CBU = "AU CBU";
var str_ver_Inf = "XX.0300 11/03/10 0:00";
MFExt.command("SWF Version Start");
MFExt.command(str_ver_Inf);
MFExt.command("SWF Version End");
