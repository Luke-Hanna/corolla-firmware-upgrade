function objEventStsUpdComHdlr(STUP_COM_DSPBAS, STUP_COM_VOIMOD, STUP_COM_PICMOD, STUP_COM_VAJMOD, STUP_COM_PAJMOD, STUP_COM_DSCMOD, STUP_COM_TXTMOD, STUP_COM_MLTMOD, STUP_COM_ALTMOD, STUP_COM_SALMOD, STUP_COM_SMLMOD, STUP_COM_DBGMOD, STUP_COM_RDOMOD, STUP_COM_SETMOD, STUP_COM_SRCMOD, STUP_COM_VRCMOD, STUP_COM_VDTMOD, STUP_COM_STATMOD, STUP_COM_INTMOD, STUP_COM_D_NMOD, STUP_COM_DSPLNG, STUP_COM_ANMREQ, STUP_COM_ONSREQ, STUP_COM_DSPMSG, STUP_COM_ONSDSP, STUP_COM_STATINF1, STUP_COM_STATINF2, STUP_COM_STATECOD, STUP_COM_STATEINF1, STUP_COM_STATEINF2, STUP_COM_CLKAVA, STUP_COM_CLKTYP, STUP_COM_SKINPTN, STUP_COM_OPNREAD, STUP_COM_CAUPRG, STUP_COM_ALTADD, STUP_COM_MSGADD1, STUP_COM_MSGADD2, STUP_COM_MODEL, STUP_COM_RTCTIM, STUP_COM_SCRMOD, STUP_COM_SCRSTS, STUP_COM_SCRSTR, STUP_COM_SCRMOD1, STUP_COM_SCRMOD2, STUP_COM_SCRMOD3, STUP_COM_SCRMOD4, STUP_COM_SCRMOD5, STUP_COM_SCRMOD6, STUP_COM_MUTE, STUP_COM_BLNK500, STUP_COM_SERIALSTR, STUP_COM_SERIAL, STUP_COM_ECODESTR, STUP_COM_ECODE, STUP_COM_SDMOUNT, STUP_COM_GRAPOS, STUP_COM_AGRTYP, STUP_COM_XMMOD, STUP_COM_BTAMOD)
{
   bf_sts_com.STUP_COM_MODEL = STUP_COM_MODEL;
   bf_sts_com.STUP_COM_DSPLNG = STUP_COM_DSPLNG;
   bf_sts_com.STUP_COM_MUTE = STUP_COM_MUTE;
   bf_sts_com.STUP_COM_BLNK500 = STUP_COM_BLNK500;
   nCurrentSkin = STUP_COM_SKINPTN;
   var _loc7_;
   var _loc9_ = OFF;
   _loc7_ = STUP_COM_ANMREQ;
   var _loc14_;
   var _loc12_;
   var _loc55_;
   var _loc27_;
   var _loc15_ = OFF;
   var _loc26_ = "00";
   var _loc33_ = "000";
   var _loc34_ = "0";
   var _loc30_ = "00";
   fc_com_DrwKeyBoardCursor(Number(STUP_COM_BLNK500));
   fc_com_DrwMuteVol(Number(STUP_COM_MUTE),Number(STUP_COM_BLNK500));
   bf_sts_com.STUP_COM_MUTE = STUP_COM_MUTE;
   fc_com_DrwGraBarAnm(Number(STUP_COM_GRAPOS),Number(STUP_COM_AGRTYP));
   _root.ScrMod[0] = STUP_COM_SCRMOD1;
   _root.ScrMod[1] = STUP_COM_SCRMOD2;
   _root.ScrMod[2] = STUP_COM_SCRMOD3;
   _root.ScrMod[3] = STUP_COM_SCRMOD4;
   _root.ScrMod[4] = STUP_COM_SCRMOD5;
   _root.ScrMod[5] = STUP_COM_SCRMOD6;
   if(fc_com_DrwStatChk(STUP_COM_STATMOD,STUP_COM_STATINF1,STUP_COM_STATINF2,STUP_COM_STATECOD,STUP_COM_STATEINF1,STUP_COM_STATEINF2) == M_SPC_CAU_ON)
   {
      return undefined;
   }
   nLastDispMode = nCurrentDispMode;
   var _loc2_ = true;
   fc_com_ComSetTim(STUP_COM_RTCTIM,Number(STUP_COM_CLKAVA),Number(STUP_COM_CLKTYP));
   OldAvMultMode = CurrentAvMultMode;
   if(_root.opg == ON && STUP_COM_DSPBAS != DRW_DSPBAS_OPNG)
   {
      if(Number(STUP_COM_OPNREAD) == 1)
      {
         opg_mc.unloadMovie();
      }
      else
      {
         opg_mc.bmdOpg.dispose();
      }
      delete opg_mc.onPress;
      opg_mc.removeMovieClip();
      blk_mc.removeMovieClip();
      _root.opg = OFF;
   }
   if(on_anm == OFF)
   {
      _root.pic_req = Number(STUP_COM_PICMOD);
      _root.mlt_req = Number(STUP_COM_MLTMOD);
      switch(nCurrentDispMode)
      {
         case N_MODE_NV:
            if(Number(STUP_COM_ANMREQ) == M_ANM_REQ_NVMLT)
            {
               _loc15_ = ON;
            }
            break;
         case N_MODE_MULT:
            if(Number(STUP_COM_ANMREQ) == M_ANM_REQ_MLTAV || Number(STUP_COM_ANMREQ) == M_ANM_REQ_MLTNV)
            {
               _loc15_ = ON;
            }
            break;
         case N_MODE_AV:
            if(Number(STUP_COM_ANMREQ) == M_ANM_REQ_AVMLT)
            {
               _loc15_ = ON;
            }
      }
      if(_loc15_ == ON)
      {
         switch(Number(STUP_COM_ANMREQ))
         {
            case M_ANM_REQ_MLTAV:
               stTweenAvMult(false);
               break;
            case M_ANM_REQ_AVMLT:
               stTweenAvMult(true);
               break;
            case M_ANM_REQ_MLTNV:
               stTweenNvMult(false);
               break;
            case M_ANM_REQ_NVMLT:
               stTweenNvMult(true);
         }
      }
      else if(Number(STUP_COM_ANMREQ) != M_ANM_REQ_NOSET)
      {
         _loc9_ = ON;
      }
   }
   if(_root.nLstSetMod != STUP_COM_SETMOD && (ANM_REQ_NONE == Number(STUP_COM_ANMREQ) || 0 == Number(STUP_COM_ANMREQ)))
   {
      if(_root.nLstSetMod == M_SET_MOD_OFF)
      {
      }
      if(STUP_COM_SETMOD == M_SET_MOD_OFF)
      {
      }
   }
   if(ANM_REQ_NONE != Number(STUP_COM_ANMREQ) && 0 != Number(STUP_COM_ANMREQ) && lastAnmReq != Number(STUP_COM_ANMREQ))
   {
      AnmReqFlg = ON;
   }
   if(AnmReqFlg == ON && on_setanm == OFF)
   {
      _root.mcAvSet._x = 480;
      AnmReqFlg = OFF;
   }
   _root.nLstSetMod = STUP_COM_SETMOD;
   lastAnmReq = Number(STUP_COM_ANMREQ);
   if(_root.nLstTxtMod != STUP_COM_TXTMOD && (ANM_REQ_NONE == Number(STUP_COM_ANMREQ) || 0 == Number(STUP_COM_ANMREQ)))
   {
      if(_root.nLstTxtMod == M_TXT_MOD_OFF)
      {
      }
      if(STUP_COM_TXTMOD == M_TXT_MOD_OFF)
      {
      }
   }
   if(ANM_REQ_NONE != Number(STUP_COM_ANMREQ) && 0 != Number(STUP_COM_ANMREQ) && lastAnmReq != Number(STUP_COM_ANMREQ))
   {
      AnmReqFlg = ON;
   }
   if(AnmReqFlg == ON && on_setanm == OFF)
   {
      AnmReqFlg = OFF;
   }
   _root.nLstTxtMod = STUP_COM_TXTMOD;
   lastAnmReq = Number(STUP_COM_ANMREQ);
   if(Number(STUP_COM_ALTMOD) < 10)
   {
      _loc14_ = "0" + STUP_COM_ALTMOD;
   }
   else
   {
      _loc14_ = STUP_COM_ALTMOD;
   }
   if(Number(STUP_COM_DSPMSG) < 10)
   {
      _loc12_ = "00" + STUP_COM_DSPMSG;
   }
   else if(Number(STUP_COM_DSPMSG) < 100)
   {
      _loc12_ = "0" + STUP_COM_DSPMSG;
   }
   else
   {
      _loc12_ = STUP_COM_DSPMSG;
   }
   if(_root.vts == ON && DRW_DSPBAS_OPNG != DRW_DSPBAS_SETVTR)
   {
      fc_com_VtrSetDelHdlr();
      _root.Vtr_setting_Mc.removeMovieClip();
      _root.vts = OFF;
      _loc9_ = ON;
   }
   if(_root.bkm == ON && STUP_COM_DSPBAS != DRW_DSPBAS_BKM)
   {
      _root.bkm_mc.removeMovieClip();
      fc_com_BkmDelHdlr();
      _root.bkm = OFF;
      _root.bif = OFF;
      _loc9_ = ON;
   }
   if(_root.con == ON && STUP_COM_DSPBAS != DRW_DSPBAS_HF_CON)
   {
      _root.All_HfCon_Mc._y = -272;
      _root.con = OFF;
   }
   if(bf_sts_Ipd.abm_art == "ON" && STUP_COM_DSPBAS != DRW_DSPBAS_IPD)
   {
      _root.Av_Mult_Mc.art_mc.unloadMovie();
      _root.Av_Mult_Mc.art_mc.removeMovieClip();
      bf_sts_Ipd.abm_art = "OFF";
   }
   if(bf_sts_Usb.abm_art == "ON" && STUP_COM_DSPBAS != DRW_DSPBAS_USB)
   {
      _root.Av_Mult_Mc.art_mc.unloadMovie();
      _root.Av_Mult_Mc.art_mc.removeMovieClip();
      bf_sts_Usb.abm_art = "OFF";
   }
   if(_root.on_anm != ON)
   {
      if(STUP_COM_PICMOD == "19" && STUP_COM_MLTMOD == "1")
      {
         nCurrentDispMode = N_MODE_MULT;
      }
      else if(STUP_COM_PICMOD == "36" && STUP_COM_MLTMOD == "1")
      {
         nCurrentDispMode = N_MODE_MULT;
      }
      else if(STUP_COM_PICMOD == "19" && STUP_COM_MLTMOD == "0")
      {
         if(STUP_COM_INTMOD == "29")
         {
            nCurrentDispMode = N_MODE_AV;
            strMainFrame = STR_FRAME_BL_TEL;
         }
         else
         {
            nCurrentDispMode = N_MODE_NV;
         }
      }
      else
      {
         nCurrentDispMode = N_MODE_AV;
      }
      if(nCurrentDispMode != nLastDispMode)
      {
         _root.gotoAndPlay(strMainFrame);
         _loc9_ = ON;
      }
   }
   var _loc24_;
   switch(STUP_COM_DSPBAS)
   {
      case DRW_DSPBAS_FM:
         if(nCurrentMode == N_MODE_FM)
         {
            if(bf_sts_Fm.STUP_COM_RDOMOD == STUP_COM_RDOMOD)
            {
               _loc2_ = false;
               break;
            }
         }
         bf_sts_Fm.STUP_COM_RDOMOD = STUP_COM_RDOMOD;
         nCurrentMode = N_MODE_FM;
         strMainFrame = STR_FRAME_FM;
         break;
      case DRW_DSPBAS_FME:
         if(nCurrentMode == N_MODE_FME)
         {
            if(bf_sts_Fme.STUP_COM_RDOMOD == STUP_COM_RDOMOD && bf_sts_Fme.STUP_COM_TXTMOD == STUP_COM_TXTMOD)
            {
               _loc2_ = false;
               break;
            }
         }
         bf_sts_Fme.STUP_COM_RDOMOD = STUP_COM_RDOMOD;
         bf_sts_Fme.STUP_COM_TXTMOD = STUP_COM_TXTMOD;
         nCurrentMode = N_MODE_FME;
         strMainFrame = STR_FRAME_FME;
         break;
      case DRW_DSPBAS_FMT:
         if(nCurrentMode == N_MODE_FMT)
         {
            if(bf_sts_FmeSet.STUP_COM_TXTMOD == STUP_COM_TXTMOD)
            {
               _loc2_ = false;
               break;
            }
         }
         bf_sts_FmeSet.STUP_COM_TXTMOD = STUP_COM_TXTMOD;
         nCurrentMode = N_MODE_FMT;
         strMainFrame = STR_FRAME_SETFME;
         break;
      case DRW_DSPBAS_AM:
         if(nCurrentMode == N_MODE_AM)
         {
            if(bf_sts_Am.STUP_COM_RDOMOD == STUP_COM_RDOMOD)
            {
               _loc2_ = false;
               break;
            }
         }
         bf_sts_Am.STUP_COM_RDOMOD = STUP_COM_RDOMOD;
         nCurrentMode = N_MODE_AM;
         strMainFrame = STR_FRAME_AM;
         break;
      case DRW_DSPBAS_CD:
         if(nCurrentMode == N_MODE_CD)
         {
            if(bf_sts_Cd.STUP_COM_DSCMOD == STUP_COM_DSCMOD)
            {
               _loc2_ = false;
               break;
            }
         }
         bf_sts_Cd.STUP_COM_DSCMOD = STUP_COM_DSCMOD;
         nCurrentMode = N_MODE_CD;
         strMainFrame = STR_FRAME_CD;
         break;
      case DRW_DSPBAS_MP3:
         if(nCurrentMode == N_MODE_MP3)
         {
            if(bf_sts_Mp3.STUP_COM_DSCMOD == STUP_COM_DSCMOD)
            {
               _loc2_ = false;
               break;
            }
         }
         bf_sts_Mp3.STUP_COM_DSCMOD = STUP_COM_DSCMOD;
         nCurrentMode = N_MODE_MP3;
         strMainFrame = STR_FRAME_MP3;
         break;
      case DRW_DSPBAS_IPD:
         if(nCurrentMode == N_MODE_IPD)
         {
            if(bf_sts_Ipd.STUP_COM_DSCMOD == STUP_COM_DSCMOD)
            {
               _loc2_ = false;
               break;
            }
         }
         bf_sts_Ipd.STUP_COM_DSCMOD = STUP_COM_DSCMOD;
         nCurrentMode = N_MODE_IPD;
         strMainFrame = STR_FRAME_IPD;
         break;
      case DRW_DSPBAS_IPV:
         if(nCurrentMode == N_MODE_IPV)
         {
            if(bf_sts_Ipv.STUP_COM_DSCMOD == STUP_COM_DSCMOD)
            {
               _loc2_ = false;
               break;
            }
         }
         bf_sts_Ipv.STUP_COM_DSCMOD = STUP_COM_DSCMOD;
         nCurrentMode = N_MODE_IPV;
         strMainFrame = STR_FRAME_IPV;
         break;
      case DRW_DSPBAS_IPF:
         if(nCurrentMode == N_MODE_IPF)
         {
            _loc2_ = false;
            break;
         }
         nCurrentMode = N_MODE_IPF;
         strMainFrame = STR_FRAME_FULL;
         break;
      case DRW_DSPBAS_USB:
         if(nCurrentMode == N_MODE_USB)
         {
            if(bf_sts_Usb.STUP_COM_DSCMOD == STUP_COM_DSCMOD)
            {
               _loc2_ = false;
               break;
            }
         }
         bf_sts_Usb.STUP_COM_DSCMOD = STUP_COM_DSCMOD;
         nCurrentMode = N_MODE_USB;
         strMainFrame = STR_FRAME_USB;
         break;
      case DRW_DSPBAS_USV:
         if(nCurrentMode == N_MODE_USV)
         {
            if(bf_sts_Usv.STUP_COM_DSCMOD == STUP_COM_DSCMOD)
            {
               _loc2_ = false;
               break;
            }
         }
         bf_sts_Usv.STUP_COM_DSCMOD = STUP_COM_DSCMOD;
         nCurrentMode = N_MODE_USV;
         strMainFrame = STR_FRAME_USV;
         break;
      case DRW_DSPBAS_USF:
         if(nCurrentMode == N_MODE_USF)
         {
            _loc2_ = false;
            break;
         }
         nCurrentMode = N_MODE_USF;
         strMainFrame = STR_FRAME_FULL;
         break;
      case DRW_DSPBAS_VTR:
         if(nCurrentMode == N_MODE_VTR)
         {
            _loc2_ = false;
            break;
         }
         nCurrentMode = N_MODE_VTR;
         strMainFrame = STR_FRAME_VTR;
         break;
      case DRW_DSPBAS_VTF:
         if(nCurrentMode == N_MODE_VTF)
         {
            _loc2_ = false;
            break;
         }
         nCurrentMode = N_MODE_VTF;
         strMainFrame = STR_FRAME_FULL;
         break;
      case DRW_DSPBAS_AUX:
         if(nCurrentMode == N_MODE_AUX)
         {
            _loc2_ = false;
            break;
         }
         nCurrentMode = N_MODE_AUX;
         strMainFrame = STR_FRAME_AUX;
         break;
      case DRW_DSPBAS_XM:
         if(nCurrentMode == N_MODE_XM)
         {
            if(bf_sts_Sat.STUP_COM_XMMOD == STUP_COM_XMMOD)
            {
               _loc2_ = false;
               break;
            }
         }
         bf_sts_Sat.STUP_COM_XMMOD = STUP_COM_XMMOD;
         nCurrentMode = N_MODE_XM;
         strMainFrame = STR_FRAME_XM;
         break;
      case DRW_DSPBAS_BTA:
         if(nCurrentMode == N_MODE_BTA)
         {
            if(CurrentBtaAllMode == Number(STUP_COM_BTAMOD))
            {
               _loc2_ = false;
               break;
            }
         }
         CurrentBtaAllMode = Number(STUP_COM_BTAMOD);
         bf_sts_Bta.STUP_BTA_STS_CURMOD = STUP_COM_BTAMOD;
         nCurrentMode = N_MODE_BTA;
         strMainFrame = STR_FRAME_BTA;
         break;
      case DRW_DSPBAS_AUOFF:
         if(nCurrentMode == N_MODE_AUOFF)
         {
            _loc2_ = false;
            break;
         }
         nCurrentMode = N_MODE_AUOFF;
         strMainFrame = STR_FRAME_AUOFF;
         break;
      case DRW_DSPBAS_PICOFF:
         if(nCurrentMode == N_MODE_POFF)
         {
            _loc2_ = false;
            break;
         }
         nCurrentMode = N_MODE_POFF;
         strMainFrame = STR_FRAME_PICOFF;
         break;
      case DRW_DSPBAS_SUD:
         if(nCurrentMode == N_MODE_SUD)
         {
            if(bf_sts_Sud.STUP_COM_SUDMOD == STUP_COM_VAJMOD)
            {
               _loc2_ = false;
               break;
            }
         }
         bf_sts_Sud.STUP_COM_SUDMOD = STUP_COM_VAJMOD;
         nCurrentMode = N_MODE_SUD;
         strMainFrame = STR_FRAME_SUD;
         break;
      case DRW_DSPBAS_VRC:
         if(nCurrentMode == N_MODE_VRC)
         {
            if(bf_sts_Voi.STUP_VOIREC_STS_MOD == STUP_COM_VDTMOD)
            {
               _loc2_ = false;
               break;
            }
         }
         bf_sts_Voi.STUP_VOIREC_STS_MOD = STUP_COM_VDTMOD;
         nCurrentMode = N_MODE_VRC;
         strMainFrame = STR_FRAME_VRC;
         break;
      case DRW_DSPBAS_OPNG:
         if(_root.opg == OFF)
         {
            attachMovie("blk_mc","blk_mc",500);
            if(Number(STUP_COM_OPNREAD) == 1)
            {
               createEmptyMovieClip("opg_mc",510);
               opg_mc.loadMovie("OPENING.jpg400");
            }
            else
            {
               createEmptyMovieClip("opg_mc",500);
               if(Number(bf_sts_com.STUP_COM_MODEL) == DRW_MODEL_SUBARU)
               {
                  _loc24_ = flash.display.BitmapData.loadBitmap("opg_img_subaru");
               }
               else
               {
                  _loc24_ = flash.display.BitmapData.loadBitmap("opg_img_toyota");
               }
               opg_mc.attachBitmap(_loc24_,1);
               opg_mc._width = 480;
               opg_mc._height = 272;
            }
            _root.opg = ON;
            opg_mc.onPress = fc_btn_NonPressHdlr;
            nCurrentMode = N_MODE_OPNG;
         }
         _loc2_ = false;
         break;
      case DRW_DSPBAS_AGRTOP:
         if(nCurrentMode == N_MODE_AGRTOP)
         {
            _loc2_ = false;
            break;
         }
         nCurrentMode = N_MODE_AGRTOP;
         strMainFrame = STR_FRAME_AGR;
         break;
      case DRW_DSPBAS_AGRLNA:
         if(nCurrentMode == N_MODE_AGRLNA)
         {
            _loc2_ = false;
            break;
         }
         nCurrentMode = N_MODE_AGRLNA;
         strMainFrame = STR_FRAME_AGR;
         break;
      case DRW_DSPBAS_AGRLE1:
         if(nCurrentMode == N_MODE_AGRLE1)
         {
            _loc2_ = false;
            break;
         }
         nCurrentMode = N_MODE_AGRLE1;
         strMainFrame = STR_FRAME_AGR;
         break;
      case DRW_DSPBAS_AGRLE2:
         if(nCurrentMode == N_MODE_AGRLE2)
         {
            _loc2_ = false;
            break;
         }
         nCurrentMode = N_MODE_AGRLE2;
         strMainFrame = STR_FRAME_AGR;
         break;
      case DRW_DSPBAS_AGRSDE:
         if(nCurrentMode == N_MODE_AGRSDE)
         {
            _loc2_ = false;
            break;
         }
         nCurrentMode = N_MODE_AGRSDE;
         strMainFrame = STR_FRAME_AGR;
         break;
      case DRW_DSPBAS_AGRVUP:
         if(nCurrentMode == N_MODE_AGRVUP)
         {
            _loc2_ = false;
            break;
         }
         nCurrentMode = N_MODE_AGRVUP;
         strMainFrame = STR_FRAME_AGR;
         break;
      case DRW_DSPBAS_BKM:
         if(_root.bkm == OFF)
         {
            _root.attachMovie("bkm_mc","bkm_mc",530);
            _root.bkm_mc.gotoAndStop(1);
            fc_com_BkmSetHdlr();
            fc_com_BkmUpdSts();
            fc_com_BkmSetCau();
            _root.bkm = ON;
         }
         if(_root.bif == ON)
         {
            delete bkm_mc.bck_mc.onPress;
            delete bkm_mc.bck_mc.onRelease;
            delete bkm_mc.non_mc.onPress;
            _root.bkm_mc.gotoAndStop(1);
            _root.bif = OFF;
         }
         _loc2_ = false;
         break;
      case DRW_DSPBAS_BTCY:
         if(nCurrentMode == N_MODE_BTCY)
         {
            _loc2_ = false;
            break;
         }
         nCurrentMode = N_MODE_BTCY;
         strMainFrame = STR_FRAME_BTCY;
         break;
      case DRW_DSPBAS_SETFM:
         if(nCurrentMode == N_MODE_SETFM)
         {
            if(bf_sts_FmSet.STUP_COM_SETMOD == STUP_COM_SETMOD)
            {
               _loc2_ = false;
               break;
            }
         }
         bf_sts_FmSet.STUP_COM_SETMOD = STUP_COM_SETMOD;
         nCurrentMode = N_MODE_SETFM;
         strMainFrame = STR_FRAME_SETFM;
         break;
      case DRW_DSPBAS_SETFME:
         if(nCurrentMode == N_MODE_SETFME)
         {
            if(bf_sts_FmeSet.STUP_COM_SETMOD == STUP_COM_SETMOD)
            {
               _loc2_ = false;
               break;
            }
         }
         bf_sts_FmeSet.STUP_COM_SETMOD = STUP_COM_SETMOD;
         bf_sts_FmeSet.STUP_COM_TXTMOD = STUP_COM_TXTMOD;
         nCurrentMode = N_MODE_SETFME;
         strMainFrame = STR_FRAME_SETFME;
         break;
      case DRW_DSPBAS_SETAM:
         if(nCurrentMode == N_MODE_SETAM)
         {
            if(bf_sts_AmSet.STUP_COM_SETMOD == STUP_COM_SETMOD)
            {
               _loc2_ = false;
               break;
            }
         }
         bf_sts_AmSet.STUP_COM_SETMOD = STUP_COM_SETMOD;
         nCurrentMode = N_MODE_SETAM;
         strMainFrame = STR_FRAME_SETAM;
         break;
      case DRW_DSPBAS_SETCD:
         if(nCurrentMode == N_MODE_SETCD)
         {
            _loc2_ = false;
            break;
         }
         nCurrentMode = N_MODE_SETCD;
         strMainFrame = STR_FRAME_SETCD;
         break;
      case DRW_DSPBAS_SETMP3:
         if(nCurrentMode == N_MODE_SETMP3)
         {
            _loc2_ = false;
            break;
         }
         nCurrentMode = N_MODE_SETMP3;
         strMainFrame = STR_FRAME_SETMP3;
         break;
      case DRW_DSPBAS_SETIPD:
         if(nCurrentMode == N_MODE_SETIPD)
         {
            _loc2_ = false;
            break;
         }
         nCurrentMode = N_MODE_SETIPD;
         strMainFrame = STR_FRAME_SETIPD;
         break;
      case DRW_DSPBAS_SETIPV1:
         if(nCurrentMode == N_MODE_SETIPV1)
         {
            _loc2_ = false;
            break;
         }
         nCurrentMode = N_MODE_SETIPV1;
         strMainFrame = STR_FRAME_SETIPV;
         break;
      case DRW_DSPBAS_SETIPV2:
         if(nCurrentMode == N_MODE_SETIPV2)
         {
            _loc2_ = false;
            break;
         }
         nCurrentMode = N_MODE_SETIPV2;
         strMainFrame = STR_FRAME_SETIPV;
         break;
      case DRW_DSPBAS_SETUSB:
         if(nCurrentMode == N_MODE_SETUSB && CurrentUsbSetMode == oldUsbSetMode)
         {
            _loc2_ = false;
            break;
         }
         nCurrentMode = N_MODE_SETUSB;
         strMainFrame = STR_FRAME_SETUSB;
         break;
      case DRW_DSPBAS_SETUSV1:
         if(nCurrentMode == N_MODE_SETUSV1)
         {
            _loc2_ = false;
            break;
         }
         nCurrentMode = N_MODE_SETUSV1;
         strMainFrame = STR_FRAME_SETUSV;
         break;
      case DRW_DSPBAS_SETUSV2:
         if(nCurrentMode == N_MODE_SETUSV2)
         {
            _loc2_ = false;
            break;
         }
         nCurrentMode = N_MODE_SETUSV2;
         strMainFrame = STR_FRAME_SETUSV;
         break;
      case DRW_DSPBAS_SETUSV3:
         if(nCurrentMode == N_MODE_SETUSV3)
         {
            _loc2_ = false;
            break;
         }
         nCurrentMode = N_MODE_SETUSV3;
         strMainFrame = STR_FRAME_SETUSV;
         break;
      case DRW_DSPBAS_SETUSV4:
         if(nCurrentMode == N_MODE_SETUSV4)
         {
            _loc2_ = false;
            break;
         }
         nCurrentMode = N_MODE_SETUSV4;
         strMainFrame = STR_FRAME_SETUSV;
         break;
      case DRW_DSPBAS_SETVTR1:
         if(nCurrentMode == N_MODE_SETVTR1)
         {
            _loc2_ = false;
            break;
         }
         nCurrentMode = N_MODE_SETVTR1;
         strMainFrame = STR_FRAME_SETVTR;
         break;
      case DRW_DSPBAS_SETVTR2:
         if(nCurrentMode == N_MODE_SETVTR2)
         {
            _loc2_ = false;
            break;
         }
         nCurrentMode = N_MODE_SETVTR2;
         strMainFrame = STR_FRAME_SETVTR;
         break;
      case DRW_DSPBAS_SETAUX:
         if(nCurrentMode == N_MODE_SETAUX)
         {
            _loc2_ = false;
            break;
         }
         nCurrentMode = N_MODE_SETAUX;
         strMainFrame = STR_FRAME_SETAUX;
         break;
      case DRW_DSPBAS_SETXM:
         if(nCurrentMode == N_MODE_SETXM && oldXmSetAllMode == CurrentXmSetAllMode)
         {
            _loc2_ = false;
            break;
         }
         nCurrentMode = N_MODE_SETXM;
         strMainFrame = STR_FRAME_SETXM;
         break;
      case DRW_DSPBAS_SETBTA:
         if(nCurrentMode == N_MODE_SETBTA)
         {
            _loc2_ = false;
            break;
         }
         nCurrentMode = N_MODE_SETBTA;
         strMainFrame = STR_FRAME_SETBTA;
         break;
      case DRW_DSPBAS_BL_AU:
         if(nCurrentMode == N_MODE_BL_AU)
         {
            _loc2_ = false;
            break;
         }
         nCurrentMode = N_MODE_BL_AU;
         strMainFrame = STR_FRAME_BL_AU;
         break;
      case DRW_DSPBAS_INTOP:
         if(nCurrentMode == N_MODE_INTOP)
         {
            _loc2_ = false;
            break;
         }
         nCurrentMode = N_MODE_INTOP;
         strMainFrame = STR_FRAME_INF1;
         break;
      case DRW_DSPBAS_INSET1:
         if(nCurrentMode == N_MODE_INSET1 && nLastSkin == nCurrentSkin)
         {
            _loc2_ = false;
            break;
         }
         nCurrentMode = N_MODE_INSET1;
         strMainFrame = STR_FRAME_INF1;
         break;
      case DRW_DSPBAS_INSET2:
         if(nCurrentMode == N_MODE_INSET2 && nLastSkin == nCurrentSkin)
         {
            _loc2_ = false;
         }
         nCurrentMode = N_MODE_INSET2;
         strMainFrame = STR_FRAME_INF1;
         break;
      case DRW_DSPBAS_INTIM:
         if(nCurrentMode == N_MODE_INTIM)
         {
            _loc2_ = false;
         }
         nCurrentMode = N_MODE_INTIM;
         strMainFrame = STR_FRAME_INF1;
         break;
      case DRW_DSPBAS_INDX1:
         if(nCurrentMode == N_MODE_INDX1)
         {
            _loc2_ = false;
         }
         nCurrentMode = N_MODE_INDX1;
         strMainFrame = STR_FRAME_INF1;
         break;
      case DRW_DSPBAS_INDX2:
         if(nCurrentMode == N_MODE_INDX2)
         {
            _loc2_ = false;
         }
         nCurrentMode = N_MODE_INDX2;
         strMainFrame = STR_FRAME_INF1;
         break;
      case DRW_DSPBAS_INDX3:
         if(nCurrentMode == N_MODE_INDX3)
         {
            _loc2_ = false;
         }
         nCurrentMode = N_MODE_INDX3;
         strMainFrame = STR_FRAME_INF1;
         break;
      case DRW_DSPBAS_INDX4:
         if(nCurrentMode == N_MODE_INDX4)
         {
            _loc2_ = false;
         }
         nCurrentMode = N_MODE_INDX4;
         strMainFrame = STR_FRAME_INF1;
         break;
      case DRW_DSPBAS_INCHK:
         if(nCurrentMode == N_MODE_INCHK)
         {
            _loc2_ = false;
         }
         nCurrentMode = N_MODE_INCHK;
         strMainFrame = STR_FRAME_INF1;
         break;
      case DRW_DSPBAS_INVER:
         if(nCurrentMode == N_MODE_INVER)
         {
            _loc2_ = false;
         }
         nCurrentMode = N_MODE_INVER;
         strMainFrame = STR_FRAME_INF2;
         break;
      case DRW_DSPBAS_INVRC:
         if(nCurrentMode == N_MODE_INVRC)
         {
            _loc2_ = false;
         }
         nCurrentMode = N_MODE_INVRC;
         strMainFrame = STR_FRAME_INF1;
         break;
      case DRW_DSPBAS_INTZN:
         if(nCurrentMode == N_MODE_INTZN)
         {
            _loc2_ = false;
         }
         nCurrentMode = N_MODE_INTZN;
         strMainFrame = STR_FRAME_INF1;
         break;
      case DRW_DSPBAS_INDEL:
         if(nCurrentMode == N_MODE_INDEL)
         {
            _loc2_ = false;
         }
         nCurrentMode = N_MODE_INDEL;
         strMainFrame = STR_FRAME_INF1;
         break;
      case DRW_DSPBAS_INLNA:
         if(nCurrentMode == N_MODE_INLNA)
         {
            _loc2_ = false;
         }
         nCurrentMode = N_MODE_INLNA;
         strMainFrame = STR_FRAME_INF1;
         break;
      case DRW_DSPBAS_INLE1:
         if(nCurrentMode == N_MODE_INLE1)
         {
            _loc2_ = false;
         }
         nCurrentMode = N_MODE_INLE1;
         strMainFrame = STR_FRAME_INF1;
         break;
      case DRW_DSPBAS_INLE2:
         if(nCurrentMode == N_MODE_INLE2)
         {
            _loc2_ = false;
         }
         nCurrentMode = N_MODE_INLE2;
         strMainFrame = STR_FRAME_INF1;
         break;
      case DRW_DSPBAS_INLE3:
         if(nCurrentMode == N_MODE_INLE3)
         {
            _loc2_ = false;
         }
         nCurrentMode = N_MODE_INLE3;
         strMainFrame = STR_FRAME_INF1;
         break;
      case DRW_DSPBAS_INSEC1:
         if(nCurrentMode == N_MODE_INSEC1)
         {
            _loc2_ = false;
         }
         nCurrentMode = N_MODE_INSEC1;
         strMainFrame = STR_FRAME_INF1;
         break;
      case DRW_DSPBAS_INSEC2:
         if(nCurrentMode == N_MODE_INSEC2)
         {
            _loc2_ = false;
         }
         nCurrentMode = N_MODE_INSEC2;
         strMainFrame = STR_FRAME_INF1;
         break;
      case DRW_DSPBAS_INSEC3:
         if(nCurrentMode == N_MODE_INSEC3)
         {
            _loc2_ = false;
         }
         nCurrentMode = N_MODE_INSEC3;
         strMainFrame = STR_FRAME_INF1;
         break;
      case DRW_DSPBAS_INSEC4:
         if(nCurrentMode == N_MODE_INSEC4)
         {
            _loc2_ = false;
         }
         nCurrentMode = N_MODE_INSEC4;
         strMainFrame = STR_FRAME_INF1;
         break;
      case DRW_DSPBAS_INBLT:
         if(nCurrentMode == N_MODE_INBLT)
         {
            _loc2_ = false;
         }
         nCurrentMode = N_MODE_INBLT;
         strMainFrame = STR_FRAME_INF1;
         break;
      case DRW_DSPBAS_INSD:
         if(nCurrentMode == N_MODE_INSD)
         {
            _loc2_ = false;
         }
         nCurrentMode = N_MODE_INSD;
         strMainFrame = STR_FRAME_INF1;
         break;
      case DRW_DSPBAS_INSETD1:
         if(nCurrentMode == N_MODE_INSETD1 && nLastSkin == nCurrentSkin)
         {
            _loc2_ = false;
            break;
         }
         nCurrentMode = N_MODE_INSETD1;
         strMainFrame = STR_FRAME_INF1;
         break;
      case DRW_DSPBAS_INSETD2:
         if(nCurrentMode == N_MODE_INSETD2 && nLastSkin == nCurrentSkin)
         {
            _loc2_ = false;
         }
         nCurrentMode = N_MODE_INSETD2;
         strMainFrame = STR_FRAME_INF1;
         break;
      case DRW_DSPBAS_SEC:
         if(nCurrentMode == N_MODE_SEC)
         {
            _loc2_ = false;
            break;
         }
         nCurrentMode = N_MODE_SEC;
         strMainFrame = STR_FRAME_SEC;
         break;
      case DRW_DSPBAS_MST:
         if(nCurrentMode == N_MODE_MST)
         {
            _loc2_ = false;
            break;
         }
         nCurrentMode = N_MODE_MST;
         strMainFrame = STR_FRAME_SEC;
         break;
      case DRW_DSPBAS_NOSEC:
         if(nCurrentMode == N_MODE_NOSEC)
         {
            _loc2_ = false;
            break;
         }
         nCurrentMode = N_MODE_NOSEC;
         strMainFrame = STR_FRAME_SEC;
         break;
      case DRW_DSPBAS_PCT:
         if(nCurrentMode == N_MODE_PCT && oldPctAllMode == CurrentPctAllMode)
         {
            _loc2_ = false;
            break;
         }
         nCurrentMode = N_MODE_PCT;
         strMainFrame = STR_FRAME_PCT;
         break;
      case DRW_DSPBAS_BL_DMN:
         if(nCurrentMode == N_MODE_BL_DMN && oldHfDmnMode == newHfDmnMode)
         {
            _loc2_ = false;
            break;
         }
         nCurrentMode = N_MODE_BL_DMN;
         strMainFrame = STR_FRAME_BL_DMN;
         break;
      case DRW_DSPBAS_BL_DTL:
         if(nCurrentMode == N_MODE_BL_DTL && CurrentDspMod == LastDspMod)
         {
            _loc2_ = false;
            break;
         }
         nCurrentMode = N_MODE_BL_DTL;
         strMainFrame = STR_FRAME_BL_DTL;
         break;
      case DRW_DSPBAS_BL_DIN:
         if(nCurrentMode == N_MODE_BL_DIN && CurrentDspMod == LastDspMod)
         {
            _loc2_ = false;
            break;
         }
         nCurrentMode = N_MODE_BL_DIN;
         strMainFrame = STR_FRAME_BL_DIN;
         break;
      case DRW_DSPBAS_BL_TEL:
         if(nCurrentMode == N_MODE_BL_TEL && CurrentDspMod == LastDspMod && bf_sts_com.STUP_COM_MLTMOD == STUP_COM_MLTMOD)
         {
            _loc2_ = false;
            break;
         }
         bf_sts_com.STUP_COM_MLTMOD = STUP_COM_MLTMOD;
         nCurrentMode = N_MODE_BL_TEL;
         strMainFrame = STR_FRAME_BL_TEL;
         break;
      case DRW_DSPBAS_BL_CON:
         if(_root.con == OFF)
         {
            _root.con = ON;
            _root.All_HfCon_Mc._y = 0;
         }
         _loc2_ = false;
         break;
      case DRW_DSPBAS_BL_TRN:
         if(nCurrentMode == N_MODE_BL_TRN && CurrentDspMod == LastDspMod)
         {
            _loc2_ = false;
            break;
         }
         nCurrentMode = N_MODE_BL_TRN;
         strMainFrame = STR_FRAME_BL_TRN;
         break;
      case DRW_DSPBAS_BL_VOL:
         if(nCurrentMode == N_MODE_BL_VOL)
         {
            _loc2_ = false;
            break;
         }
         nCurrentMode = N_MODE_BL_VOL;
         strMainFrame = STR_FRAME_BL_VOL;
         break;
      case DRW_DSPBAS_BL_PAS:
         if(nCurrentMode == N_MODE_BL_PAS)
         {
            _loc2_ = false;
            break;
         }
         nCurrentMode = N_MODE_BL_PAS;
         strMainFrame = STR_FRAME_BL_PAS;
         break;
      case DRW_DSPBAS_BL_MED:
         if(nCurrentMode == N_MODE_BL_MED && CurrentDspMod == LastDspMod)
         {
            _loc2_ = false;
            break;
         }
         nCurrentMode = N_MODE_BL_MED;
         strMainFrame = STR_FRAME_BL_MED;
         break;
      case DRW_DSPBAS_BL_HFR:
         if(nCurrentMode == N_MODE_BL_HFR && CurrentDspMod == LastDspMod)
         {
            _loc2_ = false;
            break;
         }
         nCurrentMode = N_MODE_BL_HFR;
         strMainFrame = STR_FRAME_BL_HFR;
         break;
      case DRW_DSPBAS_BL_DBS:
         if(nCurrentMode == N_MODE_BL_DBS && CurrentDspMod == LastDspMod)
         {
            _loc2_ = false;
            break;
         }
         nCurrentMode = N_MODE_BL_DBS;
         strMainFrame = STR_FRAME_BL_DBS;
         break;
      case DRW_DSPBAS_BL_ODL:
         if(nCurrentMode == N_MODE_BL_ODL && CurrentDspMod == LastDspMod)
         {
            _loc2_ = false;
            break;
         }
         nCurrentMode = N_MODE_BL_ODL;
         strMainFrame = STR_FRAME_BL_ODL;
         break;
      case DRW_DSPBAS_BL_CNF:
         if(nCurrentMode == N_MODE_BL_CNF)
         {
            _loc2_ = false;
            break;
         }
         nCurrentMode = N_MODE_BL_CNF;
         strMainFrame = STR_FRAME_BL_CNF;
         break;
      case DRW_DSPBAS_BL_PBL:
         if(nCurrentMode == N_MODE_BL_PBL && CurrentDspMod == LastDspMod)
         {
            _loc2_ = false;
            break;
         }
         nCurrentMode = N_MODE_BL_PBL;
         strMainFrame = STR_FRAME_BL_PBL;
         break;
      case DRW_DSPBAS_BL_HSL:
         if(nCurrentMode == N_MODE_BL_HSL && oldHfHstMode == newHfHstMode)
         {
            _loc2_ = false;
            break;
         }
         nCurrentMode = N_MODE_BL_HSL;
         strMainFrame = STR_FRAME_BL_HSL;
         break;
      case DRW_DSPBAS_BL_RLY:
         if(nCurrentMode == N_MODE_BL_RLY)
         {
            _loc2_ = false;
            break;
         }
         nCurrentMode = N_MODE_BL_RLY;
         strMainFrame = STR_FRAME_BL_RLY;
         break;
      case DRW_DSPBAS_BL_RCV:
         if(nCurrentMode == N_MODE_BL_RCV)
         {
            _loc2_ = false;
            break;
         }
         nCurrentMode = N_MODE_BL_RCV;
         strMainFrame = STR_FRAME_BL_RCV;
         break;
      case DRW_DSPBAS_BL_MVOL:
         if(nCurrentMode == N_MODE_BL_MVOL)
         {
            _loc2_ = false;
            break;
         }
         nCurrentMode = N_MODE_BL_MVOL;
         strMainFrame = STR_FRAME_BL_MVOL;
         break;
      case DRW_DSPBAS_BL_MSET:
         if(nCurrentMode == N_MODE_BL_MSET)
         {
            _loc2_ = false;
            break;
         }
         nCurrentMode = N_MODE_BL_MSET;
         strMainFrame = STR_FRAME_BL_MSET;
         break;
      case DRW_DSPBAS_BL_MSGRD:
         if(nCurrentMode == N_MODE_BL_MSGRD && CurrentDspMod == LastDspMod)
         {
            _loc2_ = false;
            break;
         }
         nCurrentMode = N_MODE_BL_MSGRD;
         strMainFrame = STR_FRAME_BL_MSGRD;
         break;
      default:
         _loc2_ = false;
   }
   if(_loc2_ == true)
   {
      _root.Av_Mult_Mc.fc_mcp_SelectMultMode();
      setHdlrAvSource();
      _root.setHdlrCom();
      fc_com_AudSetHdlr();
      DelMultHdlr(OldAvMultMode);
      _root.gotoAndPlay(strMainFrame);
      LastDspMod = CurrentDspMod;
      bf_sts_Aud.chg = "ON";
      fc_com_AudUpdSts();
      _loc9_ = ON;
   }
   fc_com_PctDelUpd(STUP_COM_SDMOUNT);
   fc_com_PctFullUpd(STUP_COM_PICMOD,STUP_COM_MLTMOD);
   fc_com_PctSpltUpd(STUP_COM_PICMOD,STUP_COM_MLTMOD);
   fc_com_DbgMain(Number(STUP_COM_DBGMOD));
   fc_com_PicMain(Number(STUP_COM_PAJMOD),Number(STUP_COM_D_NMOD));
   fc_com_VoiMain(STUP_COM_VRCMOD,STUP_COM_VDTMOD);
   fc_com_NsdMain(Number(STUP_COM_PICMOD),Number(STUP_COM_MLTMOD),Number(STUP_COM_SDMOUNT),STUP_COM_SERIALSTR,STUP_COM_SERIAL,STUP_COM_ECODESTR,STUP_COM_ECODE);
   fc_com_OnsCtlMain(Number(STUP_COM_PICMOD),Number(STUP_COM_VOIMOD),Number(STUP_COM_MLTMOD),Number(STUP_COM_ONSREQ),Number(STUP_COM_DSPBAS),Number(STUP_COM_TXTMOD),Number(STUP_COM_ONSDSP));
   if(Number(STUP_COM_ALTMOD) != M_ALT_MOD_OFF && N_ALTMOD_SAV != Number(STUP_COM_ALTMOD))
   {
      _loc9_ = ON;
   }
   if(Number(STUP_COM_DSPMSG) != M_DSP_MSG_OFF && N_MSGMOD_SAV != Number(STUP_COM_DSPMSG))
   {
      _loc9_ = ON;
   }
   if(Number(STUP_COM_DSPMSG) != M_DSP_MSG_OFF)
   {
      N_MSGMOD_SAV = Number(STUP_COM_DSPMSG);
      N_MSGMOD_INF1 = STUP_COM_MSGADD1;
      N_MSGMOD_INF2 = STUP_COM_MSGADD2;
   }
   else
   {
      N_MSGMOD_SAV = M_DSP_MSG_OFF;
      _loc27_ = fc_com_MsgCtlMain(Number(STUP_COM_DSPMSG),STUP_COM_MSGADD1,STUP_COM_MSGADD2);
   }
   if(_loc9_ == ON)
   {
      if(Number(STUP_COM_PICMOD) < 10)
      {
         if(_root.on_anm == ON)
         {
            _loc7_ = "120" + _loc7_ + "0" + STUP_COM_PICMOD + STUP_COM_MLTMOD + STUP_COM_SMLMOD + _loc14_ + _loc12_ + STUP_COM_SALMOD;
         }
         else
         {
            _loc7_ = "100" + _loc7_ + "0" + STUP_COM_PICMOD + STUP_COM_MLTMOD + STUP_COM_SMLMOD + _loc14_ + _loc12_ + STUP_COM_SALMOD;
         }
      }
      else if(_root.on_anm == ON)
      {
         _loc7_ = "120" + _loc7_ + STUP_COM_PICMOD + STUP_COM_MLTMOD + STUP_COM_SMLMOD + _loc14_ + _loc12_ + STUP_COM_SALMOD;
      }
      else
      {
         _loc7_ = "100" + _loc7_ + STUP_COM_PICMOD + STUP_COM_MLTMOD + STUP_COM_SMLMOD + _loc14_ + _loc12_ + STUP_COM_SALMOD;
      }
      MFExt.command(_loc7_);
   }
   fc_com_SetScrStr(_root.ScrMod,scrrTxt,scrTxtMc);
   oldAmAllMode = CurrentAmAllMode;
   oldFmAllMode = CurrentFmAllMode;
   oldFmeAllMode = CurrentFmeAllMode;
   oldAmSetMode == CurrentAmSetDspMode;
   oldFmSetMode == CurrentFmSetDspMode;
   oldFmeSetMode == CurrentFmeSetDspMode;
   oldCdAllMode = CurrentCdAllMode;
   oldMp3AllMode = CurrentMp3AllMode;
   oldXmAllMode = CurrentXmAllMode;
   oldXmSetAllMode = CurrentXmSetAllMode;
   oldUsbAllMode = CurrentUsbAllMode;
   oldUsbSetMode = CurrentUsbSetMode;
   oldExtAllMode = CurrentExtAllMode;
   oldExsAllMode = CurrentExsAllMode;
   oldPctAllMode = CurrentPctAllMode;
   oldHfDmnMode = newHfDmnMode;
   oldIpdAllMode = CurrentIpdAllMode;
   oldBtaAllMode = CurrentBtaAllMode;
   oldHfHstMode = newHfHstMode;
   nLastSkin = nCurrentSkin;
}
function fc_com_PctFullUpd(picmod, mltmod)
{
   if(_root.Pct_Full_Mc._x == 0 && (picmod != "36" || mltmod == "1"))
   {
      _root.Pct_Full_Mc._x = 480;
      _root.Pct_Full_Mc._y = 272;
   }
   if(_root.Pct_Full_Mc._x == 480 && picmod == "36" && mltmod == "0")
   {
      _root.Pct_Full_Mc._x = 0;
      _root.Pct_Full_Mc._y = 0;
   }
}
function fc_com_PctDelUpd(sdmount)
{
   if(sdmount == "0")
   {
      if(_root.Pct_Full_Mc.pic1_mc != null)
      {
         _root.Pct_Full_Mc.pic1_mc.removeMovieClip();
      }
      if(_root.Pct_Full_Mc.pic2_mc != null)
      {
         _root.Pct_Full_Mc.pic2_mc.removeMovieClip();
      }
      if(_root.SpltBack_Mc.img_mc.pic_mc != null)
      {
         _root.SpltBack_Mc.img_mc.pic_mc.removeMovieClip();
      }
   }
}
function fc_com_PctSpltUpd(picmod, mltmod)
{
   if(picSpltFlg == ON && picmod != "36")
   {
      fc_com_FullDelHdlr();
      _root.SpltBack_Mc._x = 0;
      _root.SpltBack_Mc._y = 272;
      picSpltFlg = OFF;
   }
   if(mltmod == "0" && picmod == "36")
   {
      if(lastMltMod == "1")
      {
         fc_com_FullDelHdlr();
         _root.SpltBack_Mc._x = 0;
         _root.SpltBack_Mc._y = 272;
         picSpltFlg = OFF;
      }
   }
   if(mltmod == "1" && picmod == "36")
   {
      if(lastMltMod == "0")
      {
         fc_com_FullSetHdlr();
         _root.SpltBack_Mc._x = 0;
         _root.SpltBack_Mc._y = 0;
         picSpltFlg = ON;
         fc_com_PctSpltSkinChg();
      }
      if(picSpltFlg == OFF)
      {
         fc_com_FullSetHdlr();
         _root.SpltBack_Mc._x = 0;
         _root.SpltBack_Mc._y = 0;
         picSpltFlg = ON;
         fc_com_PctSpltSkinChg();
      }
   }
   lastMltMod = mltmod;
}
function fc_com_PctSpltSkinChg()
{
   ColorCh_mc1 = [_root.SpltBack_Mc.SkinChg_Full_mc];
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
function fc_com_SetAniChg()
{
   var _loc3_;
   MFExt.command("11000000000000",0);
   on_setanm = ON;
   if(this.tweenSetAni != undefined)
   {
      this.tweenSetAni.stop();
   }
   this.tweenSetAni = new mx.transitions.Tween(_root.mcAvSet,"_x",_root.F_MULTANIME_EASETYPE,_root.N_SETTX_AVNON,_root.N_SETTX_AVDSP,_root.N_MULTANIME_TIME,true);
   this.tweenSetAni.onMotionFinished = function()
   {
      _root.on_setanm = OFF;
      MFExt.command("13000000000000",0);
   };
}
function fc_com_ClrAniChg()
{
   var _loc3_;
   MFExt.command("11000000000000",0);
   on_setanm = ON;
   if(this.tweenSetAni != undefined)
   {
      this.tweenSetAni.stop();
   }
   this.tweenSetAni = new mx.transitions.Tween(_root.mcAvSet,"_x",_root.F_MULTANIME_EASETYPE,_root.N_SETTX_AVDSP,_root.N_SETTX_AVNON,_root.N_MULTANIME_TIME,true);
   this.tweenSetAni.onMotionFinished = function()
   {
      _root.on_setanm = OFF;
      MFExt.command("13000000000000",0);
      if(_root.mcAvSet == _root.Ipod_setting_mc)
      {
         _root.Ipod_setting_mc.removeMovieClip();
      }
   };
}
function fc_com_skinChange()
{
   skinBackMc = _root.Info_Setting_Mc.background_mc;
   if(nCurrentSkin != N_SKIN_BLACK)
   {
      if(Number(bf_sts_InSet1.STUP_INSET1_BTN_BLACK) == DRW_BTNATR_SEL)
      {
         nLastSkin = nCurrentSkin;
         nCurrentSkin = N_SKIN_BLACK;
         skinBackMc.transform.colorTransform = new flash.geom.ColorTransform();
      }
   }
   if(nCurrentSkin != N_SKIN_BLUE)
   {
      if(Number(bf_sts_InSet1.STUP_INSET1_BTN_BLUE) == DRW_BTNATR_SEL)
      {
         nLastSkin = nCurrentSkin;
         nCurrentSkin = N_SKIN_BLUE;
         skinBackMc.transform.colorTransform = new flash.geom.ColorTransform(1,1,1,1,41,56,96,0);
      }
   }
   if(nCurrentSkin != N_SKIN_GREEN)
   {
      if(Number(bf_sts_InSet1.STUP_INSET1_BTN_GREEN) == DRW_BTNATR_SEL)
      {
         nLastSkin = nCurrentSkin;
         nCurrentSkin = N_SKIN_GREEN;
         skinBackMc.transform.colorTransform = new flash.geom.ColorTransform(1,1,1,1,33,69,90,0);
      }
   }
   if(nCurrentSkin != N_SKIN_AMBER)
   {
      if(Number(bf_sts_InSet1.STUP_INSET1_BTN_AMBER) == DRW_BTNATR_SEL)
      {
         nLastSkin = nCurrentSkin;
         nCurrentSkin = N_SKIN_AMBER;
         skinBackMc.transform.colorTransform = new flash.geom.ColorTransform(1,1,1,1,82,52,41,0);
      }
   }
}
function objEventStsUpdAudHdlr(STUP_AUD_BTN_SRC1, STUP_AUD_BTN_SRC2, STUP_AUD_BTN_SRC3, STUP_AUD_BTN_SRC4, STUP_AUD_BTN_SRC5, STUP_AUD_BTN_SRC6, STUP_AUD_BTN_SRC7, STUP_AUD_BTN_SNDCOM, STUP_AUD_BTN_SNDAM, STUP_AUD_BTN_SNDFM, STUP_AUD_BTN_SNDCD, STUP_AUD_BTN_SNDBTA, STUP_AUD_BTN_SNDXM, STUP_AUD_BTN_SPLT, STUP_AUD_STS_SRC1, STUP_AUD_STS_SRC2, STUP_AUD_STS_SRC3, STUP_AUD_STS_SRC4, STUP_AUD_STS_SRC5, STUP_AUD_STS_SRC6, STUP_AUD_STS_SRC7, STUP_AUD_STR_BTNSND, STUP_AUD_STR_MUTE)
{
   if(bf_sts_Aud.STUP_AUD_STS_SRC1 != STUP_AUD_STS_SRC1 || bf_sts_Aud.STUP_AUD_STS_SRC2 != STUP_AUD_STS_SRC2 || bf_sts_Aud.STUP_AUD_STS_SRC3 != STUP_AUD_STS_SRC3 || bf_sts_Aud.STUP_AUD_STS_SRC4 != STUP_AUD_STS_SRC4 || bf_sts_Aud.STUP_AUD_STS_SRC5 != STUP_AUD_STS_SRC5 || bf_sts_Aud.STUP_AUD_STS_SRC6 != STUP_AUD_STS_SRC6 || bf_sts_Aud.STUP_AUD_STS_SRC7 != STUP_AUD_STS_SRC7)
   {
      bf_sts_Aud.chg = "ON";
   }
   else
   {
      bf_sts_Aud.chg = "OFF";
   }
   bf_sts_Aud.STUP_AUD_BTN_SRC1 = STUP_AUD_BTN_SRC1;
   bf_sts_Aud.STUP_AUD_BTN_SRC2 = STUP_AUD_BTN_SRC2;
   bf_sts_Aud.STUP_AUD_BTN_SRC3 = STUP_AUD_BTN_SRC3;
   bf_sts_Aud.STUP_AUD_BTN_SRC4 = STUP_AUD_BTN_SRC4;
   bf_sts_Aud.STUP_AUD_BTN_SRC5 = STUP_AUD_BTN_SRC5;
   bf_sts_Aud.STUP_AUD_BTN_SRC6 = STUP_AUD_BTN_SRC6;
   bf_sts_Aud.STUP_AUD_BTN_SRC7 = STUP_AUD_BTN_SRC7;
   bf_sts_Aud.STUP_AUD_BTN_SNDCOM = STUP_AUD_BTN_SNDCOM;
   bf_sts_Aud.STUP_AUD_BTN_SNDAM = STUP_AUD_BTN_SNDAM;
   bf_sts_Aud.STUP_AUD_BTN_SNDFM = STUP_AUD_BTN_SNDFM;
   bf_sts_Aud.STUP_AUD_BTN_SNDCD = STUP_AUD_BTN_SNDCD;
   bf_sts_Aud.STUP_AUD_BTN_SNDBTA = STUP_AUD_BTN_SNDBTA;
   bf_sts_Aud.STUP_AUD_BTN_SNDXM = STUP_AUD_BTN_SNDXM;
   bf_sts_Aud.STUP_AUD_BTN_SPLT = STUP_AUD_BTN_SPLT;
   bf_sts_Aud.STUP_AUD_STS_SRC1 = STUP_AUD_STS_SRC1;
   bf_sts_Aud.STUP_AUD_STS_SRC2 = STUP_AUD_STS_SRC2;
   bf_sts_Aud.STUP_AUD_STS_SRC3 = STUP_AUD_STS_SRC3;
   bf_sts_Aud.STUP_AUD_STS_SRC4 = STUP_AUD_STS_SRC4;
   bf_sts_Aud.STUP_AUD_STS_SRC5 = STUP_AUD_STS_SRC5;
   bf_sts_Aud.STUP_AUD_STS_SRC6 = STUP_AUD_STS_SRC6;
   bf_sts_Aud.STUP_AUD_STS_SRC7 = STUP_AUD_STS_SRC7;
   bf_sts_Aud.STUP_AUD_STR_BTNSND = STUP_AUD_STR_BTNSND;
   bf_sts_Aud.STUP_AUD_STR_MUTE = STUP_AUD_STR_MUTE;
   fc_com_AudUpdSts();
}
function objEventStsUpdBkmHdlr(STUP_BKM_STR_MSG1, STUP_BKM_STR_MSG2, STUP_BKM_STR_MSG3)
{
   bf_sts_bkm.STUP_BKM_STR_MSG1 = STUP_BKM_STR_MSG1;
   bf_sts_bkm.STUP_BKM_STR_MSG2 = STUP_BKM_STR_MSG2;
   bf_sts_bkm.STUP_BKM_STR_MSG3 = STUP_BKM_STR_MSG3;
   fc_com_BkmErrUpdSts();
}
function objEventStsUpdAltHdlr(STUP_ALT_BTN_BTN1, STUP_ALT_BTN_BTN2, STUP_ALT_BTN_BTN3, STUP_ALT_STS_ALTMOD, STUP_ALT_STS_STRCNT, STUP_ALT_STS_BTNCNT, STUP_ALT_STS_BTNICN1, STUP_ALT_STS_BTNICN2, STUP_ALT_STS_BTNICN3, STUP_ALT_STR_STR1, STUP_ALT_STR_STR2, STUP_ALT_STR_STR3, STUP_ALT_STR_STR4, STUP_ALT_STR_STR5, STUP_ALT_STR_BTN1L1, STUP_ALT_STR_BTN1L2, STUP_ALT_STR_BTN1L3, STUP_ALT_STR_BTN2L1, STUP_ALT_STR_BTN2L2, STUP_ALT_STR_BTN2L3, STUP_ALT_STR_BTN3L1, STUP_ALT_STR_BTN3L2, STUP_ALT_STR_BTN3L3)
{
   bf_sts_Alt.STUP_ALT_BTN_BTN1 = STUP_ALT_BTN_BTN1;
   bf_sts_Alt.STUP_ALT_BTN_BTN2 = STUP_ALT_BTN_BTN2;
   bf_sts_Alt.STUP_ALT_BTN_BTN3 = STUP_ALT_BTN_BTN3;
   bf_sts_Alt.STUP_ALT_STS_ALTMOD = STUP_ALT_STS_ALTMOD;
   bf_sts_Alt.STUP_ALT_STS_STRCNT = STUP_ALT_STS_STRCNT;
   bf_sts_Alt.STUP_ALT_STS_BTNCNT = STUP_ALT_STS_BTNCNT;
   bf_sts_Alt.STUP_ALT_STS_BTNICN1 = STUP_ALT_STS_BTNICN1;
   bf_sts_Alt.STUP_ALT_STS_BTNICN2 = STUP_ALT_STS_BTNICN2;
   bf_sts_Alt.STUP_ALT_STS_BTNICN3 = STUP_ALT_STS_BTNICN3;
   bf_sts_Alt.STUP_ALT_STR_STR1 = STUP_ALT_STR_STR1;
   bf_sts_Alt.STUP_ALT_STR_STR2 = STUP_ALT_STR_STR2;
   bf_sts_Alt.STUP_ALT_STR_STR3 = STUP_ALT_STR_STR3;
   bf_sts_Alt.STUP_ALT_STR_STR4 = STUP_ALT_STR_STR4;
   bf_sts_Alt.STUP_ALT_STR_STR5 = STUP_ALT_STR_STR5;
   bf_sts_Alt.STUP_ALT_STR_BTN1L1 = STUP_ALT_STR_BTN1L1;
   bf_sts_Alt.STUP_ALT_STR_BTN1L2 = STUP_ALT_STR_BTN1L2;
   bf_sts_Alt.STUP_ALT_STR_BTN1L3 = STUP_ALT_STR_BTN1L3;
   bf_sts_Alt.STUP_ALT_STR_BTN2L1 = STUP_ALT_STR_BTN2L1;
   bf_sts_Alt.STUP_ALT_STR_BTN2L2 = STUP_ALT_STR_BTN2L2;
   bf_sts_Alt.STUP_ALT_STR_BTN2L3 = STUP_ALT_STR_BTN2L3;
   bf_sts_Alt.STUP_ALT_STR_BTN3L1 = STUP_ALT_STR_BTN3L1;
   bf_sts_Alt.STUP_ALT_STR_BTN3L2 = STUP_ALT_STR_BTN3L2;
   bf_sts_Alt.STUP_ALT_STR_BTN3L3 = STUP_ALT_STR_BTN3L3;
   fc_com_AltCtlMain();
}
function objEventStsUpdMsgHdlr(STUP_MSG_STS_STRCNT, STUP_MSG_STR_STR1, STUP_MSG_STR_STR2, STUP_MSG_STR_STR3, STUP_MSG_STR_STR4, STUP_MSG_STR_STR5)
{
   bf_sts_Msg.STUP_MSG_STS_STRCNT = STUP_MSG_STS_STRCNT;
   bf_sts_Msg.STUP_MSG_STR_STR1 = STUP_MSG_STR_STR1;
   bf_sts_Msg.STUP_MSG_STR_STR2 = STUP_MSG_STR_STR2;
   bf_sts_Msg.STUP_MSG_STR_STR3 = STUP_MSG_STR_STR3;
   bf_sts_Msg.STUP_MSG_STR_STR4 = STUP_MSG_STR_STR4;
   bf_sts_Msg.STUP_MSG_STR_STR5 = STUP_MSG_STR_STR5;
   fc_com_MsgCtlMain(N_MSGMOD_SAV,N_MSGMOD_INF1,N_MSGMOD_INF2);
}
function objEventStsUpdAgrTopHdlr(STUP_AGRTOP_BTN_LNG, STUP_AGRTOP_BTN_AGR, STUP_AGRTOP_STR_BTNLNG, STUP_AGRTOP_STR_BTNAGR, STUP_AGRTOP_STR_CAU1, STUP_AGRTOP_STR_CAU2, STUP_AGRTOP_STR_CAU3, STUP_AGRTOP_STR_CAU4, STUP_AGRTOP_STR_CAU5, STUP_AGRTOP_STR_CAU6, STUP_AGRTOP_STR_CAU7, STUP_AGRTOP_STR_CAU8, STUP_AGRTOP_STR_TTLBAS)
{
   bf_sts_AgrTop.STUP_AGRTOP_BTN_LNG = STUP_AGRTOP_BTN_LNG;
   bf_sts_AgrTop.STUP_AGRTOP_BTN_AGR = STUP_AGRTOP_BTN_AGR;
   bf_sts_AgrTop.STUP_AGRTOP_STR_BTNLNG = STUP_AGRTOP_STR_BTNLNG;
   bf_sts_AgrTop.STUP_AGRTOP_STR_BTNAGR = STUP_AGRTOP_STR_BTNAGR;
   bf_sts_AgrTop.STUP_AGRTOP_STR_CAU1 = STUP_AGRTOP_STR_CAU1;
   bf_sts_AgrTop.STUP_AGRTOP_STR_CAU2 = STUP_AGRTOP_STR_CAU2;
   bf_sts_AgrTop.STUP_AGRTOP_STR_CAU3 = STUP_AGRTOP_STR_CAU3;
   bf_sts_AgrTop.STUP_AGRTOP_STR_CAU4 = STUP_AGRTOP_STR_CAU4;
   bf_sts_AgrTop.STUP_AGRTOP_STR_CAU5 = STUP_AGRTOP_STR_CAU5;
   bf_sts_AgrTop.STUP_AGRTOP_STR_CAU6 = STUP_AGRTOP_STR_CAU6;
   bf_sts_AgrTop.STUP_AGRTOP_STR_CAU7 = STUP_AGRTOP_STR_CAU7;
   bf_sts_AgrTop.STUP_AGRTOP_STR_CAU8 = STUP_AGRTOP_STR_CAU8;
   bf_sts_AgrTop.STUP_AGRTOP_STR_TTLBAS = STUP_AGRTOP_STR_TTLBAS;
   if(nCurrentMode == N_MODE_AGRTOP)
   {
      fc_com_AgrTopUpdSts();
   }
}
function objEventStsUpdAgrLnaHdlr(STUP_AGRLNA_BTN_BACK, STUP_AGRLNA_BTN_LNG1, STUP_AGRLNA_BTN_LNG2, STUP_AGRLNA_BTN_LNG3, STUP_AGRLNA_STS_BTNLNG1, STUP_AGRLNA_STS_BTNLNG2, STUP_AGRLNA_STS_BTNLNG3, STUP_AGRLNA_STR_BTNLNG1, STUP_AGRLNA_STR_BTNLNG2, STUP_AGRLNA_STR_BTNLNG3, STUP_AGRLNA_STR_TTLBAS)
{
   bf_sts_AgrLna.STUP_AGRLNA_BTN_BACK = STUP_AGRLNA_BTN_BACK;
   bf_sts_AgrLna.STUP_AGRLNA_BTN_LNG1 = STUP_AGRLNA_BTN_LNG1;
   bf_sts_AgrLna.STUP_AGRLNA_BTN_LNG2 = STUP_AGRLNA_BTN_LNG2;
   bf_sts_AgrLna.STUP_AGRLNA_BTN_LNG3 = STUP_AGRLNA_BTN_LNG3;
   bf_sts_AgrLna.STUP_AGRLNA_STS_BTNLNG1 = STUP_AGRLNA_STS_BTNLNG1;
   bf_sts_AgrLna.STUP_AGRLNA_STS_BTNLNG2 = STUP_AGRLNA_STS_BTNLNG2;
   bf_sts_AgrLna.STUP_AGRLNA_STS_BTNLNG3 = STUP_AGRLNA_STS_BTNLNG3;
   bf_sts_AgrLna.STUP_AGRLNA_STR_BTNLNG1 = STUP_AGRLNA_STR_BTNLNG1;
   bf_sts_AgrLna.STUP_AGRLNA_STR_BTNLNG2 = STUP_AGRLNA_STR_BTNLNG2;
   bf_sts_AgrLna.STUP_AGRLNA_STR_BTNLNG3 = STUP_AGRLNA_STR_BTNLNG3;
   bf_sts_AgrLna.STUP_AGRLNA_STR_TTLBAS = STUP_AGRLNA_STR_TTLBAS;
   if(nCurrentMode == N_MODE_AGRLNA)
   {
      fc_com_AgrLnaUpdSts();
   }
}
function objEventStsUpdAgrLe1Hdlr(STUP_AGRLE1_BTN_BACK, STUP_AGRLE1_BTN_PUP, STUP_AGRLE1_BTN_PDN, STUP_AGRLE1_BTN_LNG1, STUP_AGRLE1_BTN_LNG2, STUP_AGRLE1_BTN_LNG3, STUP_AGRLE1_BTN_LNG4, STUP_AGRLE1_BTN_LNG5, STUP_AGRLE1_BTN_LNG6, STUP_AGRLE1_BTN_LNG7, STUP_AGRLE1_BTN_LNG8, STUP_AGRLE1_BTN_LNG9, STUP_AGRLE1_BTN_LNG10, STUP_AGRLE1_STS_BTNLNG1, STUP_AGRLE1_STS_BTNLNG2, STUP_AGRLE1_STS_BTNLNG3, STUP_AGRLE1_STS_BTNLNG4, STUP_AGRLE1_STS_BTNLNG5, STUP_AGRLE1_STS_BTNLNG6, STUP_AGRLE1_STS_BTNLNG7, STUP_AGRLE1_STS_BTNLNG8, STUP_AGRLE1_STS_BTNLNG9, STUP_AGRLE1_STS_BTNLNG10, STUP_AGRLE1_STR_BTNLNG1, STUP_AGRLE1_STR_BTNLNG2, STUP_AGRLE1_STR_BTNLNG3, STUP_AGRLE1_STR_BTNLNG4, STUP_AGRLE1_STR_BTNLNG5, STUP_AGRLE1_STR_BTNLNG6, STUP_AGRLE1_STR_BTNLNG7, STUP_AGRLE1_STR_BTNLNG8, STUP_AGRLE1_STR_BTNLNG9, STUP_AGRLE1_STR_BTNLNG10, STUP_AGRLE1_STR_TTLBAS)
{
   bf_sts_AgrLe1.STUP_AGRLE1_BTN_BACK = STUP_AGRLE1_BTN_BACK;
   bf_sts_AgrLe1.STUP_AGRLE1_BTN_PUP = STUP_AGRLE1_BTN_PUP;
   bf_sts_AgrLe1.STUP_AGRLE1_BTN_PDN = STUP_AGRLE1_BTN_PDN;
   bf_sts_AgrLe1.STUP_AGRLE1_BTN_LNG1 = STUP_AGRLE1_BTN_LNG1;
   bf_sts_AgrLe1.STUP_AGRLE1_BTN_LNG2 = STUP_AGRLE1_BTN_LNG2;
   bf_sts_AgrLe1.STUP_AGRLE1_BTN_LNG3 = STUP_AGRLE1_BTN_LNG3;
   bf_sts_AgrLe1.STUP_AGRLE1_BTN_LNG4 = STUP_AGRLE1_BTN_LNG4;
   bf_sts_AgrLe1.STUP_AGRLE1_BTN_LNG5 = STUP_AGRLE1_BTN_LNG5;
   bf_sts_AgrLe1.STUP_AGRLE1_BTN_LNG6 = STUP_AGRLE1_BTN_LNG6;
   bf_sts_AgrLe1.STUP_AGRLE1_BTN_LNG7 = STUP_AGRLE1_BTN_LNG7;
   bf_sts_AgrLe1.STUP_AGRLE1_BTN_LNG8 = STUP_AGRLE1_BTN_LNG8;
   bf_sts_AgrLe1.STUP_AGRLE1_BTN_LNG9 = STUP_AGRLE1_BTN_LNG9;
   bf_sts_AgrLe1.STUP_AGRLE1_BTN_LNG10 = STUP_AGRLE1_BTN_LNG10;
   bf_sts_AgrLe1.STUP_AGRLE1_STS_BTNLNG1 = STUP_AGRLE1_STS_BTNLNG1;
   bf_sts_AgrLe1.STUP_AGRLE1_STS_BTNLNG2 = STUP_AGRLE1_STS_BTNLNG2;
   bf_sts_AgrLe1.STUP_AGRLE1_STS_BTNLNG3 = STUP_AGRLE1_STS_BTNLNG3;
   bf_sts_AgrLe1.STUP_AGRLE1_STS_BTNLNG4 = STUP_AGRLE1_STS_BTNLNG4;
   bf_sts_AgrLe1.STUP_AGRLE1_STS_BTNLNG5 = STUP_AGRLE1_STS_BTNLNG5;
   bf_sts_AgrLe1.STUP_AGRLE1_STS_BTNLNG6 = STUP_AGRLE1_STS_BTNLNG6;
   bf_sts_AgrLe1.STUP_AGRLE1_STS_BTNLNG7 = STUP_AGRLE1_STS_BTNLNG7;
   bf_sts_AgrLe1.STUP_AGRLE1_STS_BTNLNG8 = STUP_AGRLE1_STS_BTNLNG8;
   bf_sts_AgrLe1.STUP_AGRLE1_STS_BTNLNG9 = STUP_AGRLE1_STS_BTNLNG9;
   bf_sts_AgrLe1.STUP_AGRLE1_STS_BTNLNG10 = STUP_AGRLE1_STS_BTNLNG10;
   bf_sts_AgrLe1.STUP_AGRLE1_STR_BTNLNG1 = STUP_AGRLE1_STR_BTNLNG1;
   bf_sts_AgrLe1.STUP_AGRLE1_STR_BTNLNG2 = STUP_AGRLE1_STR_BTNLNG2;
   bf_sts_AgrLe1.STUP_AGRLE1_STR_BTNLNG3 = STUP_AGRLE1_STR_BTNLNG3;
   bf_sts_AgrLe1.STUP_AGRLE1_STR_BTNLNG4 = STUP_AGRLE1_STR_BTNLNG4;
   bf_sts_AgrLe1.STUP_AGRLE1_STR_BTNLNG5 = STUP_AGRLE1_STR_BTNLNG5;
   bf_sts_AgrLe1.STUP_AGRLE1_STR_BTNLNG6 = STUP_AGRLE1_STR_BTNLNG6;
   bf_sts_AgrLe1.STUP_AGRLE1_STR_BTNLNG7 = STUP_AGRLE1_STR_BTNLNG7;
   bf_sts_AgrLe1.STUP_AGRLE1_STR_BTNLNG8 = STUP_AGRLE1_STR_BTNLNG8;
   bf_sts_AgrLe1.STUP_AGRLE1_STR_BTNLNG9 = STUP_AGRLE1_STR_BTNLNG9;
   bf_sts_AgrLe1.STUP_AGRLE1_STR_BTNLNG10 = STUP_AGRLE1_STR_BTNLNG10;
   bf_sts_AgrLe1.STUP_AGRLE1_STR_TTLBAS = STUP_AGRLE1_STR_TTLBAS;
   if(nCurrentMode == N_MODE_AGRLE1)
   {
      fc_com_AgrLe1UpdSts();
   }
}
function objEventStsUpdAgrLe2Hdlr(STUP_AGRLE2_BTN_BACK, STUP_AGRLE2_BTN_PUP, STUP_AGRLE2_BTN_PDN, STUP_AGRLE2_BTN_LNG1, STUP_AGRLE2_BTN_LNG2, STUP_AGRLE2_BTN_LNG3, STUP_AGRLE2_BTN_LNG4, STUP_AGRLE2_BTN_LNG5, STUP_AGRLE2_BTN_LNG6, STUP_AGRLE2_BTN_LNG7, STUP_AGRLE2_BTN_LNG8, STUP_AGRLE2_BTN_LNG9, STUP_AGRLE2_BTN_LNG10, STUP_AGRLE2_STS_BTNLNG1, STUP_AGRLE2_STS_BTNLNG2, STUP_AGRLE2_STS_BTNLNG3, STUP_AGRLE2_STS_BTNLNG4, STUP_AGRLE2_STS_BTNLNG5, STUP_AGRLE2_STS_BTNLNG6, STUP_AGRLE2_STS_BTNLNG7, STUP_AGRLE2_STS_BTNLNG8, STUP_AGRLE2_STS_BTNLNG9, STUP_AGRLE2_STS_BTNLNG10, STUP_AGRLE2_STR_BTNLNG1, STUP_AGRLE2_STR_BTNLNG2, STUP_AGRLE2_STR_BTNLNG3, STUP_AGRLE2_STR_BTNLNG4, STUP_AGRLE2_STR_BTNLNG5, STUP_AGRLE2_STR_BTNLNG6, STUP_AGRLE2_STR_BTNLNG7, STUP_AGRLE2_STR_BTNLNG8, STUP_AGRLE2_STR_BTNLNG9, STUP_AGRLE2_STR_BTNLNG10, STUP_AGRLE2_STR_TTLBAS)
{
   bf_sts_AgrLe2.STUP_AGRLE2_BTN_BACK = STUP_AGRLE2_BTN_BACK;
   bf_sts_AgrLe2.STUP_AGRLE2_BTN_PUP = STUP_AGRLE2_BTN_PUP;
   bf_sts_AgrLe2.STUP_AGRLE2_BTN_PDN = STUP_AGRLE2_BTN_PDN;
   bf_sts_AgrLe2.STUP_AGRLE2_BTN_LNG1 = STUP_AGRLE2_BTN_LNG1;
   bf_sts_AgrLe2.STUP_AGRLE2_BTN_LNG2 = STUP_AGRLE2_BTN_LNG2;
   bf_sts_AgrLe2.STUP_AGRLE2_BTN_LNG3 = STUP_AGRLE2_BTN_LNG3;
   bf_sts_AgrLe2.STUP_AGRLE2_BTN_LNG4 = STUP_AGRLE2_BTN_LNG4;
   bf_sts_AgrLe2.STUP_AGRLE2_BTN_LNG5 = STUP_AGRLE2_BTN_LNG5;
   bf_sts_AgrLe2.STUP_AGRLE2_BTN_LNG6 = STUP_AGRLE2_BTN_LNG6;
   bf_sts_AgrLe2.STUP_AGRLE2_BTN_LNG7 = STUP_AGRLE2_BTN_LNG7;
   bf_sts_AgrLe2.STUP_AGRLE2_BTN_LNG8 = STUP_AGRLE2_BTN_LNG8;
   bf_sts_AgrLe2.STUP_AGRLE2_BTN_LNG9 = STUP_AGRLE2_BTN_LNG9;
   bf_sts_AgrLe2.STUP_AGRLE2_BTN_LNG10 = STUP_AGRLE2_BTN_LNG10;
   bf_sts_AgrLe2.STUP_AGRLE2_STS_BTNLNG1 = STUP_AGRLE2_STS_BTNLNG1;
   bf_sts_AgrLe2.STUP_AGRLE2_STS_BTNLNG2 = STUP_AGRLE2_STS_BTNLNG2;
   bf_sts_AgrLe2.STUP_AGRLE2_STS_BTNLNG3 = STUP_AGRLE2_STS_BTNLNG3;
   bf_sts_AgrLe2.STUP_AGRLE2_STS_BTNLNG4 = STUP_AGRLE2_STS_BTNLNG4;
   bf_sts_AgrLe2.STUP_AGRLE2_STS_BTNLNG5 = STUP_AGRLE2_STS_BTNLNG5;
   bf_sts_AgrLe2.STUP_AGRLE2_STS_BTNLNG6 = STUP_AGRLE2_STS_BTNLNG6;
   bf_sts_AgrLe2.STUP_AGRLE2_STS_BTNLNG7 = STUP_AGRLE2_STS_BTNLNG7;
   bf_sts_AgrLe2.STUP_AGRLE2_STS_BTNLNG8 = STUP_AGRLE2_STS_BTNLNG8;
   bf_sts_AgrLe2.STUP_AGRLE2_STS_BTNLNG9 = STUP_AGRLE2_STS_BTNLNG9;
   bf_sts_AgrLe2.STUP_AGRLE2_STS_BTNLNG10 = STUP_AGRLE2_STS_BTNLNG10;
   bf_sts_AgrLe2.STUP_AGRLE2_STR_BTNLNG1 = STUP_AGRLE2_STR_BTNLNG1;
   bf_sts_AgrLe2.STUP_AGRLE2_STR_BTNLNG2 = STUP_AGRLE2_STR_BTNLNG2;
   bf_sts_AgrLe2.STUP_AGRLE2_STR_BTNLNG3 = STUP_AGRLE2_STR_BTNLNG3;
   bf_sts_AgrLe2.STUP_AGRLE2_STR_BTNLNG4 = STUP_AGRLE2_STR_BTNLNG4;
   bf_sts_AgrLe2.STUP_AGRLE2_STR_BTNLNG5 = STUP_AGRLE2_STR_BTNLNG5;
   bf_sts_AgrLe2.STUP_AGRLE2_STR_BTNLNG6 = STUP_AGRLE2_STR_BTNLNG6;
   bf_sts_AgrLe2.STUP_AGRLE2_STR_BTNLNG7 = STUP_AGRLE2_STR_BTNLNG7;
   bf_sts_AgrLe2.STUP_AGRLE2_STR_BTNLNG8 = STUP_AGRLE2_STR_BTNLNG8;
   bf_sts_AgrLe2.STUP_AGRLE2_STR_BTNLNG9 = STUP_AGRLE2_STR_BTNLNG9;
   bf_sts_AgrLe2.STUP_AGRLE2_STR_BTNLNG10 = STUP_AGRLE2_STR_BTNLNG10;
   bf_sts_AgrLe2.STUP_AGRLE2_STR_TTLBAS = STUP_AGRLE2_STR_TTLBAS;
   if(nCurrentMode == N_MODE_AGRLE2)
   {
      fc_com_AgrLe2UpdSts();
   }
}
function objEventStsUpdAgrSdeHdlr(STUP_AGRSDE_BTN_OK, STUP_AGRSDE_BTN_NODSP, STUP_AGRSDE_STS_INDI, STUP_AGRSDE_STR_BTNOK, STUP_AGRSDE_STR_BTNNODSP, STUP_AGRSDE_STR_CAU1, STUP_AGRSDE_STR_CAU2, STUP_AGRSDE_STR_CAU3, STUP_AGRSDE_STR_CAU4, STUP_AGRSDE_STR_CAU5, STUP_AGRSDE_STR_CAU6, STUP_AGRSDE_STR_CAU7, STUP_AGRSDE_STR_CAU8, STUP_AGRSDE_STR_TTLBAS)
{
   bf_sts_AgrSde.STUP_AGRSDE_BTN_OK = STUP_AGRSDE_BTN_OK;
   bf_sts_AgrSde.STUP_AGRSDE_BTN_NODSP = STUP_AGRSDE_BTN_NODSP;
   bf_sts_AgrSde.STUP_AGRSDE_STS_INDI = STUP_AGRSDE_STS_INDI;
   bf_sts_AgrSde.STUP_AGRSDE_STR_BTNOK = STUP_AGRSDE_STR_BTNOK;
   bf_sts_AgrSde.STUP_AGRSDE_STR_BTNNODSP = STUP_AGRSDE_STR_BTNNODSP;
   bf_sts_AgrSde.STUP_AGRSDE_STR_CAU1 = STUP_AGRSDE_STR_CAU1;
   bf_sts_AgrSde.STUP_AGRSDE_STR_CAU2 = STUP_AGRSDE_STR_CAU2;
   bf_sts_AgrSde.STUP_AGRSDE_STR_CAU3 = STUP_AGRSDE_STR_CAU3;
   bf_sts_AgrSde.STUP_AGRSDE_STR_CAU4 = STUP_AGRSDE_STR_CAU4;
   bf_sts_AgrSde.STUP_AGRSDE_STR_CAU5 = STUP_AGRSDE_STR_CAU5;
   bf_sts_AgrSde.STUP_AGRSDE_STR_CAU6 = STUP_AGRSDE_STR_CAU6;
   bf_sts_AgrSde.STUP_AGRSDE_STR_CAU7 = STUP_AGRSDE_STR_CAU7;
   bf_sts_AgrSde.STUP_AGRSDE_STR_CAU8 = STUP_AGRSDE_STR_CAU8;
   bf_sts_AgrSde.STUP_AGRSDE_STR_TTLBAS = STUP_AGRSDE_STR_TTLBAS;
   if(nCurrentMode == N_MODE_AGRSDE)
   {
      fc_com_AgrSdeUpdSts();
   }
}
function objEventStsUpdAgrVupHdlr(STUP_AGRVUP_STS_PBR, STUP_AGRVUP_STR_TXT1, STUP_AGRVUP_STR_TXT2, STUP_AGRVUP_STR_TXT3, STUP_AGRVUP_STR_TXT4, STUP_AGRVUP_STR_STRCNT)
{
   bf_sts_AgrVup.STUP_AGRVUP_STS_PBR = STUP_AGRVUP_STS_PBR;
   bf_sts_AgrVup.STUP_AGRVUP_STR_TXT1 = STUP_AGRVUP_STR_TXT1;
   bf_sts_AgrVup.STUP_AGRVUP_STR_TXT2 = STUP_AGRVUP_STR_TXT2;
   bf_sts_AgrVup.STUP_AGRVUP_STR_TXT3 = STUP_AGRVUP_STR_TXT3;
   bf_sts_AgrVup.STUP_AGRVUP_STR_TXT4 = STUP_AGRVUP_STR_TXT4;
   bf_sts_AgrVup.STUP_AGRVUP_STR_STRCNT = STUP_AGRVUP_STR_STRCNT;
   if(nCurrentMode == N_MODE_AGRVUP)
   {
      fc_com_AgrVupUpdSts();
   }
}
function objEventStsUpdAmHdlr(STUP_AM_BTN_TUNEDW, STUP_AM_BTN_TUNEUP, STUP_AM_BTN_PCHDW, STUP_AM_BTN_PCHUP, STUP_AM_BTN_SND, STUP_AM_BTN_PCH1, STUP_AM_BTN_PCH2, STUP_AM_BTN_PCH3, STUP_AM_BTN_PCH4, STUP_AM_BTN_PCH5, STUP_AM_BTN_PCH6, STUP_AM_BTN_TAG, STUP_AM_BTN_TTL, STUP_AM_BTN_PRESET, STUP_AM_BTN_HDRDO, STUP_AM_BTN_SETTING, STUP_AM_BTN_ALBUMSCR, STUP_AM_BTN_ALBUMSCL, STUP_AM_BTN_TITLESCR, STUP_AM_BTN_TITLESCL, STUP_AM_BTN_ARTISTSCR, STUP_AM_BTN_ARTISTSCL, STUP_AM_BTN_GENRESCR, STUP_AM_BTN_GENRESCL, STUP_AM_STS_CRNFRQ, STUP_AM_STS_CRNPSN, STUP_AM_STS_PCHNUM, STUP_AM_STS_LST1NUM, STUP_AM_STS_LST2NUM, STUP_AM_STS_LST3NUM, STUP_AM_STS_LST4NUM, STUP_AM_STS_LST5NUM, STUP_AM_STS_LST6NUM, STUP_AM_STS_LST1TXT, STUP_AM_STS_LST2TXT, STUP_AM_STS_LST3TXT, STUP_AM_STS_LST4TXT, STUP_AM_STS_LST5TXT, STUP_AM_STS_LST6TXT, STUP_AM_STS_LST1HDR, STUP_AM_STS_LST2HDR, STUP_AM_STS_LST3HDR, STUP_AM_STS_LST4HDR, STUP_AM_STS_LST5HDR, STUP_AM_STS_LST6HDR, STUP_AM_STS_ALBUM, STUP_AM_STS_TITLE, STUP_AM_STS_ARTIST, STUP_AM_STS_GENRE, STUP_AM_STS_IBOC, STUP_AM_STS_ST, STUP_AM_STS_DIGI, STUP_AM_STS_HDRDO, STUP_AM_STS_HDICON, STUP_AM_STR_BTNSND, STUP_AM_STR_BTNTTL, STUP_AM_STR_BTNSETTING, STUP_AM_STR_BTNTAG, STUP_AM_STR_BTNHDRDO, STUP_AM_STR_BTNPRESET, STUP_AM_STR_DSPPCH, STUP_AM_STR_ST, STUP_AM_STR_DIGI, STUP_AM_STR_IBOC)
{
   bf_sts_Am.STUP_AM_BTN_TUNEDW = STUP_AM_BTN_TUNEDW;
   bf_sts_Am.STUP_AM_BTN_TUNEUP = STUP_AM_BTN_TUNEUP;
   bf_sts_Am.STUP_AM_BTN_PCHDW = STUP_AM_BTN_PCHDW;
   bf_sts_Am.STUP_AM_BTN_PCHUP = STUP_AM_BTN_PCHUP;
   bf_sts_Am.STUP_AM_BTN_SND = STUP_AM_BTN_SND;
   bf_sts_Am.STUP_AM_BTN_PCH1 = STUP_AM_BTN_PCH1;
   bf_sts_Am.STUP_AM_BTN_PCH2 = STUP_AM_BTN_PCH2;
   bf_sts_Am.STUP_AM_BTN_PCH3 = STUP_AM_BTN_PCH3;
   bf_sts_Am.STUP_AM_BTN_PCH4 = STUP_AM_BTN_PCH4;
   bf_sts_Am.STUP_AM_BTN_PCH5 = STUP_AM_BTN_PCH5;
   bf_sts_Am.STUP_AM_BTN_PCH6 = STUP_AM_BTN_PCH6;
   bf_sts_Am.STUP_AM_BTN_TAG = STUP_AM_BTN_TAG;
   bf_sts_Am.STUP_AM_BTN_TTL = STUP_AM_BTN_TTL;
   bf_sts_Am.STUP_AM_BTN_PRESET = STUP_AM_BTN_PRESET;
   bf_sts_Am.STUP_AM_BTN_HDRDO = STUP_AM_BTN_HDRDO;
   bf_sts_Am.STUP_AM_BTN_SETTING = STUP_AM_BTN_SETTING;
   bf_sts_Am.STUP_AM_BTN_ALBUMSCR = STUP_AM_BTN_ALBUMSCR;
   bf_sts_Am.STUP_AM_BTN_ALBUMSCL = STUP_AM_BTN_ALBUMSCL;
   bf_sts_Am.STUP_AM_BTN_TITLESCR = STUP_AM_BTN_TITLESCR;
   bf_sts_Am.STUP_AM_BTN_TITLESCL = STUP_AM_BTN_TITLESCL;
   bf_sts_Am.STUP_AM_BTN_ARTISTSCR = STUP_AM_BTN_ARTISTSCR;
   bf_sts_Am.STUP_AM_BTN_ARTISTSCL = STUP_AM_BTN_ARTISTSCL;
   bf_sts_Am.STUP_AM_BTN_GENRESCR = STUP_AM_BTN_GENRESCR;
   bf_sts_Am.STUP_AM_BTN_GENRESCL = STUP_AM_BTN_GENRESCL;
   bf_sts_Am.STUP_AM_STS_CRNFRQ = STUP_AM_STS_CRNFRQ;
   bf_sts_Am.STUP_AM_STS_CRNPSN = STUP_AM_STS_CRNPSN;
   bf_sts_Am.STUP_AM_STS_PCHNUM = STUP_AM_STS_PCHNUM;
   bf_sts_Am.STUP_AM_STS_LST1NUM = STUP_AM_STS_LST1NUM;
   bf_sts_Am.STUP_AM_STS_LST2NUM = STUP_AM_STS_LST2NUM;
   bf_sts_Am.STUP_AM_STS_LST3NUM = STUP_AM_STS_LST3NUM;
   bf_sts_Am.STUP_AM_STS_LST4NUM = STUP_AM_STS_LST4NUM;
   bf_sts_Am.STUP_AM_STS_LST5NUM = STUP_AM_STS_LST5NUM;
   bf_sts_Am.STUP_AM_STS_LST6NUM = STUP_AM_STS_LST6NUM;
   bf_sts_Am.STUP_AM_STS_LST1TXT = STUP_AM_STS_LST1TXT;
   bf_sts_Am.STUP_AM_STS_LST2TXT = STUP_AM_STS_LST2TXT;
   bf_sts_Am.STUP_AM_STS_LST3TXT = STUP_AM_STS_LST3TXT;
   bf_sts_Am.STUP_AM_STS_LST4TXT = STUP_AM_STS_LST4TXT;
   bf_sts_Am.STUP_AM_STS_LST5TXT = STUP_AM_STS_LST5TXT;
   bf_sts_Am.STUP_AM_STS_LST6TXT = STUP_AM_STS_LST6TXT;
   bf_sts_Am.STUP_AM_STS_LST1HDR = STUP_AM_STS_LST1HDR;
   bf_sts_Am.STUP_AM_STS_LST2HDR = STUP_AM_STS_LST2HDR;
   bf_sts_Am.STUP_AM_STS_LST3HDR = STUP_AM_STS_LST3HDR;
   bf_sts_Am.STUP_AM_STS_LST4HDR = STUP_AM_STS_LST4HDR;
   bf_sts_Am.STUP_AM_STS_LST5HDR = STUP_AM_STS_LST5HDR;
   bf_sts_Am.STUP_AM_STS_LST6HDR = STUP_AM_STS_LST6HDR;
   bf_sts_Am.STUP_AM_STS_ALBUM = STUP_AM_STS_ALBUM;
   bf_sts_Am.STUP_AM_STS_TITLE = STUP_AM_STS_TITLE;
   bf_sts_Am.STUP_AM_STS_ARTIST = STUP_AM_STS_ARTIST;
   bf_sts_Am.STUP_AM_STS_GENRE = STUP_AM_STS_GENRE;
   bf_sts_Am.STUP_AM_STS_IBOC = STUP_AM_STS_IBOC;
   bf_sts_Am.STUP_AM_STS_ST = STUP_AM_STS_ST;
   bf_sts_Am.STUP_AM_STS_DIGI = STUP_AM_STS_DIGI;
   bf_sts_Am.STUP_AM_STS_HDRDO = STUP_AM_STS_HDRDO;
   bf_sts_Am.STUP_AM_STS_HDICON = STUP_AM_STS_HDICON;
   bf_sts_Am.STUP_AM_STR_BTNSND = STUP_AM_STR_BTNSND;
   bf_sts_Am.STUP_AM_STR_BTNTTL = STUP_AM_STR_BTNTTL;
   bf_sts_Am.STUP_AM_STR_BTNSETTING = STUP_AM_STR_BTNSETTING;
   bf_sts_Am.STUP_AM_STR_BTNTAG = STUP_AM_STR_BTNTAG;
   bf_sts_Am.STUP_AM_STR_BTNHDRDO = STUP_AM_STR_BTNHDRDO;
   bf_sts_Am.STUP_AM_STR_BTNPRESET = STUP_AM_STR_BTNPRESET;
   bf_sts_Am.STUP_AM_STR_DSPPCH = STUP_AM_STR_DSPPCH;
   bf_sts_Am.STUP_AM_STR_ST = STUP_AM_STR_ST;
   bf_sts_Am.STUP_AM_STR_DIGI = STUP_AM_STR_DIGI;
   bf_sts_Am.STUP_AM_STR_IBOC = STUP_AM_STR_IBOC;
   scrFlag = bf_sts_Am.STUP_AM_STS_PCHNUM + bf_sts_Am.STUP_AM_STS_CRNFRQ + bf_sts_Am.STUP_AM_STS_ALBUM + bf_sts_Am.STUP_AM_STS_TITLE + bf_sts_Am.STUP_AM_STS_ARTIST + bf_sts_Am.STUP_AM_STS_GENRE + "AM";
   scrrTxt[0] = bf_sts_Am.STUP_AM_STS_ALBUM;
   scrrTxt[1] = bf_sts_Am.STUP_AM_STS_TITLE;
   scrrTxt[2] = bf_sts_Am.STUP_AM_STS_ARTIST;
   scrrTxt[3] = bf_sts_Am.STUP_AM_STS_GENRE;
   if(lastscrflg != scrFlag && _root.Am_All_Mc.album_txt != null)
   {
      _root.Am_All_Mc.album_txt.text = bf_sts_Am.STUP_AM_STS_ALBUM;
      _root.Am_All_Mc.title_txt.text = bf_sts_Am.STUP_AM_STS_TITLE;
      _root.Am_All_Mc.artist_txt.text = bf_sts_Am.STUP_AM_STS_ARTIST;
      _root.Am_All_Mc.genre_txt.text = bf_sts_Am.STUP_AM_STS_GENRE;
      fc_com_getTxtLen();
      lastscrflg = scrFlag;
   }
   if(nCurrentMode == N_MODE_AM)
   {
      fc_com_AmUpdSts();
   }
}
function objEventStsUpdFmHdlr(STUP_FM_BTN_TUNEDW, STUP_FM_BTN_TUNEUP, STUP_FM_BTN_PCHDW, STUP_FM_BTN_PCHUP, STUP_FM_BTN_SND, STUP_FM_BTN_PCH1, STUP_FM_BTN_PCH2, STUP_FM_BTN_PCH3, STUP_FM_BTN_PCH4, STUP_FM_BTN_PCH5, STUP_FM_BTN_PCH6, STUP_FM_BTN_TAG, STUP_FM_BTN_SUBCH, STUP_FM_BTN_TTL, STUP_FM_BTN_PRESET, STUP_FM_BTN_HDRDO, STUP_FM_BTN_SETTING, STUP_FM_BTN_ALBUMSCR, STUP_FM_BTN_ALBUMSCL, STUP_FM_BTN_TITLESCR, STUP_FM_BTN_TITLESCL, STUP_FM_BTN_ARTISTSCR, STUP_FM_BTN_ARTISTSCL, STUP_FM_BTN_GENRESCR, STUP_FM_BTN_GENRESCL, STUP_FM_STS_CRNFRQ, STUP_FM_STS_CRNPSN, STUP_FM_STS_PCHNUM, STUP_FM_STS_LST1NUM, STUP_FM_STS_LST2NUM, STUP_FM_STS_LST3NUM, STUP_FM_STS_LST4NUM, STUP_FM_STS_LST5NUM, STUP_FM_STS_LST6NUM, STUP_FM_STS_LST1TXT, STUP_FM_STS_LST2TXT, STUP_FM_STS_LST3TXT, STUP_FM_STS_LST4TXT, STUP_FM_STS_LST5TXT, STUP_FM_STS_LST6TXT, STUP_FM_STS_LST1HDR, STUP_FM_STS_LST2HDR, STUP_FM_STS_LST3HDR, STUP_FM_STS_LST4HDR, STUP_FM_STS_LST5HDR, STUP_FM_STS_LST6HDR, STUP_FM_STS_ALBUM, STUP_FM_STS_TITLE, STUP_FM_STS_ARTIST, STUP_FM_STS_GENRE, STUP_FM_STS_IBOC, STUP_FM_STS_ST, STUP_FM_STS_DIGI, STUP_FM_STS_FMMODE, STUP_FM_STS_HDRDO, STUP_FM_STS_HDICON, STUP_FM_STS_RCVMCCH, STUP_FM_STS_MCCHCNT, STUP_FM_STR_BTNSND, STUP_FM_STR_BTNTTL, STUP_FM_STR_BTNSETTING, STUP_FM_STR_BTNTAG, STUP_FM_STR_BTNSUBCH, STUP_FM_STR_BTNHDRDO, STUP_FM_STR_BTNPRESET, STUP_FM_STR_DSPPCH, STUP_FM_STR_ST, STUP_FM_STR_DIGI, STUP_FM_STR_IBOC)
{
   bf_sts_Fm.STUP_FM_BTN_TUNEDW = STUP_FM_BTN_TUNEDW;
   bf_sts_Fm.STUP_FM_BTN_TUNEUP = STUP_FM_BTN_TUNEUP;
   bf_sts_Fm.STUP_FM_BTN_PCHDW = STUP_FM_BTN_PCHDW;
   bf_sts_Fm.STUP_FM_BTN_PCHUP = STUP_FM_BTN_PCHUP;
   bf_sts_Fm.STUP_FM_BTN_SND = STUP_FM_BTN_SND;
   bf_sts_Fm.STUP_FM_BTN_PCH1 = STUP_FM_BTN_PCH1;
   bf_sts_Fm.STUP_FM_BTN_PCH2 = STUP_FM_BTN_PCH2;
   bf_sts_Fm.STUP_FM_BTN_PCH3 = STUP_FM_BTN_PCH3;
   bf_sts_Fm.STUP_FM_BTN_PCH4 = STUP_FM_BTN_PCH4;
   bf_sts_Fm.STUP_FM_BTN_PCH5 = STUP_FM_BTN_PCH5;
   bf_sts_Fm.STUP_FM_BTN_PCH6 = STUP_FM_BTN_PCH6;
   bf_sts_Fm.STUP_FM_BTN_TAG = STUP_FM_BTN_TAG;
   bf_sts_Fm.STUP_FM_BTN_SUBCH = STUP_FM_BTN_SUBCH;
   bf_sts_Fm.STUP_FM_BTN_TTL = STUP_FM_BTN_TTL;
   bf_sts_Fm.STUP_FM_BTN_PRESET = STUP_FM_BTN_PRESET;
   bf_sts_Fm.STUP_FM_BTN_HDRDO = STUP_FM_BTN_HDRDO;
   bf_sts_Fm.STUP_FM_BTN_SETTING = STUP_FM_BTN_SETTING;
   bf_sts_Fm.STUP_FM_BTN_ALBUMSCR = STUP_FM_BTN_ALBUMSCR;
   bf_sts_Fm.STUP_FM_BTN_ALBUMSCL = STUP_FM_BTN_ALBUMSCL;
   bf_sts_Fm.STUP_FM_BTN_TITLESCR = STUP_FM_BTN_TITLESCR;
   bf_sts_Fm.STUP_FM_BTN_TITLESCL = STUP_FM_BTN_TITLESCL;
   bf_sts_Fm.STUP_FM_BTN_ARTISTSCR = STUP_FM_BTN_ARTISTSCR;
   bf_sts_Fm.STUP_FM_BTN_ARTISTSCL = STUP_FM_BTN_ARTISTSCL;
   bf_sts_Fm.STUP_FM_BTN_GENRESCR = STUP_FM_BTN_GENRESCR;
   bf_sts_Fm.STUP_FM_BTN_GENRESCL = STUP_FM_BTN_GENRESCL;
   bf_sts_Fm.STUP_FM_STS_CRNFRQ = STUP_FM_STS_CRNFRQ;
   bf_sts_Fm.STUP_FM_STS_CRNPSN = STUP_FM_STS_CRNPSN;
   bf_sts_Fm.STUP_FM_STS_PCHNUM = STUP_FM_STS_PCHNUM;
   bf_sts_Fm.STUP_FM_STS_LST1NUM = STUP_FM_STS_LST1NUM;
   bf_sts_Fm.STUP_FM_STS_LST2NUM = STUP_FM_STS_LST2NUM;
   bf_sts_Fm.STUP_FM_STS_LST3NUM = STUP_FM_STS_LST3NUM;
   bf_sts_Fm.STUP_FM_STS_LST4NUM = STUP_FM_STS_LST4NUM;
   bf_sts_Fm.STUP_FM_STS_LST5NUM = STUP_FM_STS_LST5NUM;
   bf_sts_Fm.STUP_FM_STS_LST6NUM = STUP_FM_STS_LST6NUM;
   bf_sts_Fm.STUP_FM_STS_LST1TXT = STUP_FM_STS_LST1TXT;
   bf_sts_Fm.STUP_FM_STS_LST2TXT = STUP_FM_STS_LST2TXT;
   bf_sts_Fm.STUP_FM_STS_LST3TXT = STUP_FM_STS_LST3TXT;
   bf_sts_Fm.STUP_FM_STS_LST4TXT = STUP_FM_STS_LST4TXT;
   bf_sts_Fm.STUP_FM_STS_LST5TXT = STUP_FM_STS_LST5TXT;
   bf_sts_Fm.STUP_FM_STS_LST6TXT = STUP_FM_STS_LST6TXT;
   bf_sts_Fm.STUP_FM_STS_LST1HDR = STUP_FM_STS_LST1HDR;
   bf_sts_Fm.STUP_FM_STS_LST2HDR = STUP_FM_STS_LST2HDR;
   bf_sts_Fm.STUP_FM_STS_LST3HDR = STUP_FM_STS_LST3HDR;
   bf_sts_Fm.STUP_FM_STS_LST4HDR = STUP_FM_STS_LST4HDR;
   bf_sts_Fm.STUP_FM_STS_LST5HDR = STUP_FM_STS_LST5HDR;
   bf_sts_Fm.STUP_FM_STS_LST6HDR = STUP_FM_STS_LST6HDR;
   bf_sts_Fm.STUP_FM_STS_ALBUM = STUP_FM_STS_ALBUM;
   bf_sts_Fm.STUP_FM_STS_TITLE = STUP_FM_STS_TITLE;
   bf_sts_Fm.STUP_FM_STS_ARTIST = STUP_FM_STS_ARTIST;
   bf_sts_Fm.STUP_FM_STS_GENRE = STUP_FM_STS_GENRE;
   bf_sts_Fm.STUP_FM_STS_IBOC = STUP_FM_STS_IBOC;
   bf_sts_Fm.STUP_FM_STS_ST = STUP_FM_STS_ST;
   bf_sts_Fm.STUP_FM_STS_DIGI = STUP_FM_STS_DIGI;
   bf_sts_Fm.STUP_FM_STS_FMMODE = STUP_FM_STS_FMMODE;
   bf_sts_Fm.STUP_FM_STS_HDRDO = STUP_FM_STS_HDRDO;
   bf_sts_Fm.STUP_FM_STS_HDICON = STUP_FM_STS_HDICON;
   bf_sts_Fm.STUP_FM_STS_RCVMCCH = STUP_FM_STS_RCVMCCH;
   bf_sts_Fm.STUP_FM_STS_MCCHCNT = STUP_FM_STS_MCCHCNT;
   bf_sts_Fm.STUP_FM_STR_BTNSND = STUP_FM_STR_BTNSND;
   bf_sts_Fm.STUP_FM_STR_BTNTTL = STUP_FM_STR_BTNTTL;
   bf_sts_Fm.STUP_FM_STR_BTNSETTING = STUP_FM_STR_BTNSETTING;
   bf_sts_Fm.STUP_FM_STR_BTNTAG = STUP_FM_STR_BTNTAG;
   bf_sts_Fm.STUP_FM_STR_BTNSUBCH = STUP_FM_STR_BTNSUBCH;
   bf_sts_Fm.STUP_FM_STR_BTNHDRDO = STUP_FM_STR_BTNHDRDO;
   bf_sts_Fm.STUP_FM_STR_BTNPRESET = STUP_FM_STR_BTNPRESET;
   bf_sts_Fm.STUP_FM_STR_DSPPCH = STUP_FM_STR_DSPPCH;
   bf_sts_Fm.STUP_FM_STR_ST = STUP_FM_STR_ST;
   bf_sts_Fm.STUP_FM_STR_DIGI = STUP_FM_STR_DIGI;
   bf_sts_Fm.STUP_FM_STR_IBOC = STUP_FM_STR_IBOC;
   scrFlag = bf_sts_Fm.STUP_FM_STS_PCHNUM + bf_sts_Fm.STUP_FM_STS_CRNFRQ + bf_sts_Fm.STUP_FM_STS_ALBUM + bf_sts_Fm.STUP_FM_STS_TITLE + bf_sts_Fm.STUP_FM_STS_ARTIST + bf_sts_Fm.STUP_FM_STS_GENRE + "FM";
   scrrTxt[0] = bf_sts_Fm.STUP_FM_STS_ALBUM;
   scrrTxt[1] = bf_sts_Fm.STUP_FM_STS_TITLE;
   scrrTxt[2] = bf_sts_Fm.STUP_FM_STS_ARTIST;
   scrrTxt[3] = bf_sts_Fm.STUP_FM_STS_GENRE;
   if(lastscrflg != scrFlag && _root.Fm_All_Mc.album_txt != null)
   {
      _root.Fm_All_Mc.album_txt.text = bf_sts_Fm.STUP_FM_STS_ALBUM;
      _root.Fm_All_Mc.title_txt.text = bf_sts_Fm.STUP_FM_STS_TITLE;
      _root.Fm_All_Mc.artist_txt.text = bf_sts_Fm.STUP_FM_STS_ARTIST;
      _root.Fm_All_Mc.genre_txt.text = bf_sts_Fm.STUP_FM_STS_GENRE;
      fc_com_getTxtLen();
      lastscrflg = scrFlag;
   }
   if(nCurrentMode == N_MODE_FM)
   {
      fc_com_FmUpdSts();
   }
}
function objEventStsUpdFmeHdlr(STUP_FM_BTN_TUNEDW, STUP_FM_BTN_TUNEUP, STUP_FM_BTN_PCHDW, STUP_FM_BTN_PCHUP, STUP_FM_BTN_SND, STUP_FM_BTN_PCH1, STUP_FM_BTN_PCH2, STUP_FM_BTN_PCH3, STUP_FM_BTN_PCH4, STUP_FM_BTN_PCH5, STUP_FM_BTN_PCH6, STUP_FM_BTN_PCHS1, STUP_FM_BTN_PCHS2, STUP_FM_BTN_PCHS3, STUP_FM_BTN_PCHS4, STUP_FM_BTN_PCHS5, STUP_FM_BTN_PCHS6, STUP_FM_BTN_STALST, STUP_FM_BTN_PRESET, STUP_FM_BTN_SETTING, STUP_FM_BTN_RDS, STUP_FM_BTN_LSTUP, STUP_FM_BTN_LSTDN, STUP_FM_BTN_BACK, STUP_FM_STS_CRNFRQ, STUP_FM_STS_CRNPSN, STUP_FM_STS_LST1NUM, STUP_FM_STS_LST2NUM, STUP_FM_STS_LST3NUM, STUP_FM_STS_LST4NUM, STUP_FM_STS_LST5NUM, STUP_FM_STS_LST6NUM, STUP_FM_STS_LST1TXT, STUP_FM_STS_LST2TXT, STUP_FM_STS_LST3TXT, STUP_FM_STS_LST4TXT, STUP_FM_STS_LST5TXT, STUP_FM_STS_LST6TXT, STUP_FM_STS_LST1STXT, STUP_FM_STS_LST2STXT, STUP_FM_STS_LST3STXT, STUP_FM_STS_LST4STXT, STUP_FM_STS_LST5STXT, STUP_FM_STS_LST6STXT, STUP_FM_STS_ST, STUP_FM_STS_FMMODE, STUP_FM_STS_TRAF, STUP_FM_STS_TP, STUP_FM_STS_AF, STUP_FM_STS_REG, STUP_FM_STS_EON, STUP_FM_STS_RDSTXT, STUP_FM_STS_OFS, STUP_FM_STS_SIZ, STUP_FM_STR_BTNSND, STUP_FM_STR_BTNSTALST, STUP_FM_STR_BTNSETTING, STUP_FM_STR_BTNPRESET, STUP_FM_STR_DSPPCH, STUP_FM_STR_ST, STUP_FM_STR_DSPTXT)
{
   bf_sts_Fme.STUP_FM_BTN_TUNEDW = STUP_FM_BTN_TUNEDW;
   bf_sts_Fme.STUP_FM_BTN_TUNEUP = STUP_FM_BTN_TUNEUP;
   bf_sts_Fme.STUP_FM_BTN_PCHDW = STUP_FM_BTN_PCHDW;
   bf_sts_Fme.STUP_FM_BTN_PCHUP = STUP_FM_BTN_PCHUP;
   bf_sts_Fme.STUP_FM_BTN_SND = STUP_FM_BTN_SND;
   bf_sts_Fme.STUP_FM_BTN_PCH1 = STUP_FM_BTN_PCH1;
   bf_sts_Fme.STUP_FM_BTN_PCH2 = STUP_FM_BTN_PCH2;
   bf_sts_Fme.STUP_FM_BTN_PCH3 = STUP_FM_BTN_PCH3;
   bf_sts_Fme.STUP_FM_BTN_PCH4 = STUP_FM_BTN_PCH4;
   bf_sts_Fme.STUP_FM_BTN_PCH5 = STUP_FM_BTN_PCH5;
   bf_sts_Fme.STUP_FM_BTN_PCH6 = STUP_FM_BTN_PCH6;
   bf_sts_Fme.STUP_FM_BTN_PCHS1 = STUP_FM_BTN_PCHS1;
   bf_sts_Fme.STUP_FM_BTN_PCHS2 = STUP_FM_BTN_PCHS2;
   bf_sts_Fme.STUP_FM_BTN_PCHS3 = STUP_FM_BTN_PCHS3;
   bf_sts_Fme.STUP_FM_BTN_PCHS4 = STUP_FM_BTN_PCHS4;
   bf_sts_Fme.STUP_FM_BTN_PCHS5 = STUP_FM_BTN_PCHS5;
   bf_sts_Fme.STUP_FM_BTN_PCHS6 = STUP_FM_BTN_PCHS6;
   bf_sts_Fme.STUP_FM_BTN_STALST = STUP_FM_BTN_STALST;
   bf_sts_Fme.STUP_FM_BTN_PRESET = STUP_FM_BTN_PRESET;
   bf_sts_Fme.STUP_FM_BTN_SETTING = STUP_FM_BTN_SETTING;
   bf_sts_Fme.STUP_FM_BTN_RDS = STUP_FM_BTN_RDS;
   bf_sts_Fme.STUP_FM_BTN_LSTUP = STUP_FM_BTN_LSTUP;
   bf_sts_Fme.STUP_FM_BTN_LSTDN = STUP_FM_BTN_LSTDN;
   bf_sts_Fme.STUP_FM_BTN_BACK = STUP_FM_BTN_BACK;
   bf_sts_Fme.STUP_FM_STS_CRNFRQ = STUP_FM_STS_CRNFRQ;
   bf_sts_Fme.STUP_FM_STS_CRNPSN = STUP_FM_STS_CRNPSN;
   bf_sts_Fme.STUP_FM_STS_LST1NUM = STUP_FM_STS_LST1NUM;
   bf_sts_Fme.STUP_FM_STS_LST2NUM = STUP_FM_STS_LST2NUM;
   bf_sts_Fme.STUP_FM_STS_LST3NUM = STUP_FM_STS_LST3NUM;
   bf_sts_Fme.STUP_FM_STS_LST4NUM = STUP_FM_STS_LST4NUM;
   bf_sts_Fme.STUP_FM_STS_LST5NUM = STUP_FM_STS_LST5NUM;
   bf_sts_Fme.STUP_FM_STS_LST6NUM = STUP_FM_STS_LST6NUM;
   bf_sts_Fme.STUP_FM_STS_LST1TXT = STUP_FM_STS_LST1TXT;
   bf_sts_Fme.STUP_FM_STS_LST2TXT = STUP_FM_STS_LST2TXT;
   bf_sts_Fme.STUP_FM_STS_LST3TXT = STUP_FM_STS_LST3TXT;
   bf_sts_Fme.STUP_FM_STS_LST4TXT = STUP_FM_STS_LST4TXT;
   bf_sts_Fme.STUP_FM_STS_LST5TXT = STUP_FM_STS_LST5TXT;
   bf_sts_Fme.STUP_FM_STS_LST6TXT = STUP_FM_STS_LST6TXT;
   bf_sts_Fme.STUP_FM_STS_LST1STXT = STUP_FM_STS_LST1STXT;
   bf_sts_Fme.STUP_FM_STS_LST2STXT = STUP_FM_STS_LST2STXT;
   bf_sts_Fme.STUP_FM_STS_LST3STXT = STUP_FM_STS_LST3STXT;
   bf_sts_Fme.STUP_FM_STS_LST4STXT = STUP_FM_STS_LST4STXT;
   bf_sts_Fme.STUP_FM_STS_LST5STXT = STUP_FM_STS_LST5STXT;
   bf_sts_Fme.STUP_FM_STS_LST6STXT = STUP_FM_STS_LST6STXT;
   bf_sts_Fme.STUP_FM_STS_ST = STUP_FM_STS_ST;
   bf_sts_Fme.STUP_FM_STS_FMMODE = STUP_FM_STS_FMMODE;
   bf_sts_Fme.STUP_FM_STS_TRAF = STUP_FM_STS_TRAF;
   bf_sts_Fme.STUP_FM_STS_TP = STUP_FM_STS_TP;
   bf_sts_Fme.STUP_FM_STS_AF = STUP_FM_STS_AF;
   bf_sts_Fme.STUP_FM_STS_REG = STUP_FM_STS_REG;
   bf_sts_Fme.STUP_FM_STS_EON = STUP_FM_STS_EON;
   bf_sts_Fme.STUP_FM_STS_RDSTXT = STUP_FM_STS_RDSTXT;
   bf_sts_Fme.STUP_FM_STS_OFS = STUP_FM_STS_OFS;
   bf_sts_Fme.STUP_FM_STS_SIZ = STUP_FM_STS_SIZ;
   bf_sts_Fme.STUP_FM_STR_BTNSND = STUP_FM_STR_BTNSND;
   bf_sts_Fme.STUP_FM_STR_BTNSTALST = STUP_FM_STR_BTNSTALST;
   bf_sts_Fme.STUP_FM_STR_BTNSETTING = STUP_FM_STR_BTNSETTING;
   bf_sts_Fme.STUP_FM_STR_BTNPRESET = STUP_FM_STR_BTNPRESET;
   bf_sts_Fme.STUP_FM_STR_DSPPCH = STUP_FM_STR_DSPPCH;
   bf_sts_Fme.STUP_FM_STR_ST = STUP_FM_STR_ST;
   bf_sts_Fme.STUP_FM_STR_DSPTXT = STUP_FM_STR_DSPTXT;
   if(nCurrentMode == N_MODE_FME)
   {
      fc_com_FmeUpdSts();
   }
   if(nCurrentMode == N_MODE_FMT)
   {
      fc_com_FmeTxtUpdSts();
   }
}
function objEventStsUpdAmSetHdlr(STUP_AMSET_BTN_CLOSE, STUP_AMSET_BTN_BACK, STUP_AMSET_BTN_AUTOP, STUP_AMSET_BTN_RDOID, STUP_AMSET_BTN_ALL, STUP_AMSET_BTN_HD, STUP_AMSET_BTN_ANG, STUP_AMSET_STS_RDOID, STUP_AMSET_STR_BTNAUTOP, STUP_AMSET_STR_BTNRDOID, STUP_AMSET_STR_BTNALL, STUP_AMSET_STR_BTNHD, STUP_AMSET_STR_BTNANG, STUP_AMSET_STR_TTLBAS, STUP_AMSET_STR_TTLRID, STUP_AMSET_STR_DSPSET1, STUP_AMSET_STR_DSPSET2, STUP_AMSET_STR_DSPSET3, STUP_AMSET_STR_DSPRID)
{
   bf_sts_AmSet.STUP_AMSET_BTN_CLOSE = STUP_AMSET_BTN_CLOSE;
   bf_sts_AmSet.STUP_AMSET_BTN_BACK = STUP_AMSET_BTN_BACK;
   bf_sts_AmSet.STUP_AMSET_BTN_AUTOP = STUP_AMSET_BTN_AUTOP;
   bf_sts_AmSet.STUP_AMSET_BTN_RDOID = STUP_AMSET_BTN_RDOID;
   bf_sts_AmSet.STUP_AMSET_BTN_ALL = STUP_AMSET_BTN_ALL;
   bf_sts_AmSet.STUP_AMSET_BTN_HD = STUP_AMSET_BTN_HD;
   bf_sts_AmSet.STUP_AMSET_BTN_ANG = STUP_AMSET_BTN_ANG;
   bf_sts_AmSet.STUP_AMSET_STS_RDOID = STUP_AMSET_STS_RDOID;
   bf_sts_AmSet.STUP_AMSET_STR_BTNAUTOP = STUP_AMSET_STR_BTNAUTOP;
   bf_sts_AmSet.STUP_AMSET_STR_BTNRDOID = STUP_AMSET_STR_BTNRDOID;
   bf_sts_AmSet.STUP_AMSET_STR_BTNALL = STUP_AMSET_STR_BTNALL;
   bf_sts_AmSet.STUP_AMSET_STR_BTNHD = STUP_AMSET_STR_BTNHD;
   bf_sts_AmSet.STUP_AMSET_STR_BTNANG = STUP_AMSET_STR_BTNANG;
   bf_sts_AmSet.STUP_AMSET_STR_TTLBAS = STUP_AMSET_STR_TTLBAS;
   bf_sts_AmSet.STUP_AMSET_STR_TTLRID = STUP_AMSET_STR_TTLRID;
   bf_sts_AmSet.STUP_AMSET_STR_DSPSET1 = STUP_AMSET_STR_DSPSET1;
   bf_sts_AmSet.STUP_AMSET_STR_DSPSET2 = STUP_AMSET_STR_DSPSET2;
   bf_sts_AmSet.STUP_AMSET_STR_DSPSET3 = STUP_AMSET_STR_DSPSET3;
   bf_sts_AmSet.STUP_AMSET_STR_DSPRID = STUP_AMSET_STR_DSPRID;
   if(nCurrentMode == N_MODE_SETAM)
   {
      fc_com_AmSetUpdSts();
   }
}
function objEventStsUpdFmSetHdlr(STUP_FMSET_BTN_CLOSE, STUP_FMSET_BTN_BACK, STUP_FMSET_BTN_AUTOP, STUP_FMSET_BTN_RDOID, STUP_FMSET_BTN_ALL, STUP_FMSET_BTN_HD, STUP_FMSET_BTN_ANG, STUP_FMSET_STS_RDOID, STUP_FMSET_STR_BTNAUTOP, STUP_FMSET_STR_BTNRDOID, STUP_FMSET_STR_BTNALL, STUP_FMSET_STR_BTNHD, STUP_FMSET_STR_BTNANG, STUP_FMSET_STR_TTLBAS, STUP_FMSET_STR_TTLRID, STUP_FMSET_STR_DSPSET1, STUP_FMSET_STR_DSPSET2, STUP_FMSET_STR_DSPSET3, STUP_FMSET_STR_DSPRID)
{
   bf_sts_FmSet.STUP_FMSET_BTN_CLOSE = STUP_FMSET_BTN_CLOSE;
   bf_sts_FmSet.STUP_FMSET_BTN_BACK = STUP_FMSET_BTN_BACK;
   bf_sts_FmSet.STUP_FMSET_BTN_AUTOP = STUP_FMSET_BTN_AUTOP;
   bf_sts_FmSet.STUP_FMSET_BTN_RDOID = STUP_FMSET_BTN_RDOID;
   bf_sts_FmSet.STUP_FMSET_BTN_ALL = STUP_FMSET_BTN_ALL;
   bf_sts_FmSet.STUP_FMSET_BTN_HD = STUP_FMSET_BTN_HD;
   bf_sts_FmSet.STUP_FMSET_BTN_ANG = STUP_FMSET_BTN_ANG;
   bf_sts_FmSet.STUP_FMSET_STS_RDOID = STUP_FMSET_STS_RDOID;
   bf_sts_FmSet.STUP_FMSET_STR_BTNAUTOP = STUP_FMSET_STR_BTNAUTOP;
   bf_sts_FmSet.STUP_FMSET_STR_BTNRDOID = STUP_FMSET_STR_BTNRDOID;
   bf_sts_FmSet.STUP_FMSET_STR_BTNALL = STUP_FMSET_STR_BTNALL;
   bf_sts_FmSet.STUP_FMSET_STR_BTNHD = STUP_FMSET_STR_BTNHD;
   bf_sts_FmSet.STUP_FMSET_STR_BTNANG = STUP_FMSET_STR_BTNANG;
   bf_sts_FmSet.STUP_FMSET_STR_TTLBAS = STUP_FMSET_STR_TTLBAS;
   bf_sts_FmSet.STUP_FMSET_STR_TTLRID = STUP_FMSET_STR_TTLRID;
   bf_sts_FmSet.STUP_FMSET_STR_DSPSET1 = STUP_FMSET_STR_DSPSET1;
   bf_sts_FmSet.STUP_FMSET_STR_DSPSET2 = STUP_FMSET_STR_DSPSET2;
   bf_sts_FmSet.STUP_FMSET_STR_DSPSET3 = STUP_FMSET_STR_DSPSET3;
   bf_sts_FmSet.STUP_FMSET_STR_DSPRID = STUP_FMSET_STR_DSPRID;
   if(nCurrentMode == N_MODE_SETFM)
   {
      fc_com_FmSetUpdSts();
   }
}
function objEventStsUpdFmeSetHdlr(STUP_FMSET_BTN_CLOSE, STUP_FMSET_BTN_AUTOP, STUP_FMSET_BTN_TAON, STUP_FMSET_BTN_TAOFF, STUP_FMSET_BTN_AFON, STUP_FMSET_BTN_AFOFF, STUP_FMSET_BTN_REGON, STUP_FMSET_BTN_REGOFF, STUP_FMSET_BTN_TXTON, STUP_FMSET_BTN_TXTOFF, STUP_FMSET_STR_BTNAUTOP, STUP_FMSET_STR_BTNTAON, STUP_FMSET_STR_BTNTAOFF, STUP_FMSET_STR_BTNAFON, STUP_FMSET_STR_BTNAFOFF, STUP_FMSET_STR_BTNREGON, STUP_FMSET_STR_BTNREGOFF, STUP_FMSET_STR_BTNTXTON, STUP_FMSET_STR_BTNTXTOFF, STUP_FMSET_STR_TTLBAS, STUP_FMSET_STR_DSPTA, STUP_FMSET_STR_DSPAF, STUP_FMSET_STR_DSPREG, STUP_FMSET_STR_DSPTXT)
{
   bf_sts_FmeSet.STUP_FMSET_BTN_CLOSE = STUP_FMSET_BTN_CLOSE;
   bf_sts_FmeSet.STUP_FMSET_BTN_AUTOP = STUP_FMSET_BTN_AUTOP;
   bf_sts_FmeSet.STUP_FMSET_BTN_TAON = STUP_FMSET_BTN_TAON;
   bf_sts_FmeSet.STUP_FMSET_BTN_TAOFF = STUP_FMSET_BTN_TAOFF;
   bf_sts_FmeSet.STUP_FMSET_BTN_AFON = STUP_FMSET_BTN_AFON;
   bf_sts_FmeSet.STUP_FMSET_BTN_AFOFF = STUP_FMSET_BTN_AFOFF;
   bf_sts_FmeSet.STUP_FMSET_BTN_REGON = STUP_FMSET_BTN_REGON;
   bf_sts_FmeSet.STUP_FMSET_BTN_REGOFF = STUP_FMSET_BTN_REGOFF;
   bf_sts_FmeSet.STUP_FMSET_BTN_TXTON = STUP_FMSET_BTN_TXTON;
   bf_sts_FmeSet.STUP_FMSET_BTN_TXTOFF = STUP_FMSET_BTN_TXTOFF;
   bf_sts_FmeSet.STUP_FMSET_STR_BTNAUTOP = STUP_FMSET_STR_BTNAUTOP;
   bf_sts_FmeSet.STUP_FMSET_STR_BTNTAON = STUP_FMSET_STR_BTNTAON;
   bf_sts_FmeSet.STUP_FMSET_STR_BTNTAOFF = STUP_FMSET_STR_BTNTAOFF;
   bf_sts_FmeSet.STUP_FMSET_STR_BTNAFON = STUP_FMSET_STR_BTNAFON;
   bf_sts_FmeSet.STUP_FMSET_STR_BTNAFOFF = STUP_FMSET_STR_BTNAFOFF;
   bf_sts_FmeSet.STUP_FMSET_STR_BTNREGON = STUP_FMSET_STR_BTNREGON;
   bf_sts_FmeSet.STUP_FMSET_STR_BTNREGOFF = STUP_FMSET_STR_BTNREGOFF;
   bf_sts_FmeSet.STUP_FMSET_STR_BTNTXTON = STUP_FMSET_STR_BTNTXTON;
   bf_sts_FmeSet.STUP_FMSET_STR_BTNTXTOFF = STUP_FMSET_STR_BTNTXTOFF;
   bf_sts_FmeSet.STUP_FMSET_STR_TTLBAS = STUP_FMSET_STR_TTLBAS;
   bf_sts_FmeSet.STUP_FMSET_STR_DSPTA = STUP_FMSET_STR_DSPTA;
   bf_sts_FmeSet.STUP_FMSET_STR_DSPAF = STUP_FMSET_STR_DSPAF;
   bf_sts_FmeSet.STUP_FMSET_STR_DSPREG = STUP_FMSET_STR_DSPREG;
   bf_sts_FmeSet.STUP_FMSET_STR_DSPTXT = STUP_FMSET_STR_DSPTXT;
   if(nCurrentMode == N_MODE_SETFME)
   {
      fc_com_FmeSetUpdSts();
   }
}
function objEventStsUpdCdHdlr(STUP_CDP_BTN_TRKUP, STUP_CDP_BTN_TRKDN, STUP_CDP_BTN_LSTUP, STUP_CDP_BTN_LSTDN, STUP_CDP_BTN_LSTSEL1, STUP_CDP_BTN_LSTSEL2, STUP_CDP_BTN_LSTSEL3, STUP_CDP_BTN_LSTSEL4, STUP_CDP_BTN_LSTSEL5, STUP_CDP_BTN_LSTSEL6, STUP_CDP_BTN_SEARCH, STUP_CDP_BTN_SETTING, STUP_CDP_BTN_DSCSCR, STUP_CDP_BTN_TRKSCR, STUP_CDP_BTN_ARTSCR, STUP_CDP_BTN_BACK, STUP_CDP_STS_TRKNUM, STUP_CDP_STS_TRKCNT, STUP_CDP_STS_PLYHOUR, STUP_CDP_STS_PLYMIN, STUP_CDP_STS_PLYSEC, STUP_CDP_STS_ALLHOUR, STUP_CDP_STS_ALLMIN, STUP_CDP_STS_ALLSEC, STUP_CDP_STS_DSCTTL, STUP_CDP_STS_TRKTTL, STUP_CDP_STS_DSCTXT, STUP_CDP_STS_TRKTXT, STUP_CDP_STS_ARTTXT, STUP_CDP_STS_DSCICON, STUP_CDP_STS_TRKICON, STUP_CDP_STS_ARTICON, STUP_CDP_STS_LSTTTL1, STUP_CDP_STS_LSTTTL2, STUP_CDP_STS_LSTTTL3, STUP_CDP_STS_LSTTTL4, STUP_CDP_STS_LSTTTL5, STUP_CDP_STS_LSTTTL6, STUP_CDP_STS_LSTNUM1, STUP_CDP_STS_LSTNUM2, STUP_CDP_STS_LSTNUM3, STUP_CDP_STS_LSTNUM4, STUP_CDP_STS_LSTNUM5, STUP_CDP_STS_LSTNUM6, STUP_CDP_STS_LSTSIZ, STUP_CDP_STS_LSTOFS, STUP_CDP_STS_RPT, STUP_CDP_STS_RAND, STUP_CDP_STS_ATRTIME, STUP_CDP_STS_ATRTRK, STUP_CDP_STR_BTNSEARCH, STUP_CDP_STR_BTNSETTING, STUP_CDP_STR_PAUSE)
{
   bf_sts_Cd.STUP_CDP_BTN_TRKUP = STUP_CDP_BTN_TRKUP;
   bf_sts_Cd.STUP_CDP_BTN_TRKDN = STUP_CDP_BTN_TRKDN;
   bf_sts_Cd.STUP_CDP_BTN_LSTUP = STUP_CDP_BTN_LSTUP;
   bf_sts_Cd.STUP_CDP_BTN_LSTDN = STUP_CDP_BTN_LSTDN;
   bf_sts_Cd.STUP_CDP_BTN_LSTSEL1 = STUP_CDP_BTN_LSTSEL1;
   bf_sts_Cd.STUP_CDP_BTN_LSTSEL2 = STUP_CDP_BTN_LSTSEL2;
   bf_sts_Cd.STUP_CDP_BTN_LSTSEL3 = STUP_CDP_BTN_LSTSEL3;
   bf_sts_Cd.STUP_CDP_BTN_LSTSEL4 = STUP_CDP_BTN_LSTSEL4;
   bf_sts_Cd.STUP_CDP_BTN_LSTSEL5 = STUP_CDP_BTN_LSTSEL5;
   bf_sts_Cd.STUP_CDP_BTN_LSTSEL6 = STUP_CDP_BTN_LSTSEL6;
   bf_sts_Cd.STUP_CDP_BTN_SEARCH = STUP_CDP_BTN_SEARCH;
   bf_sts_Cd.STUP_CDP_BTN_SETTING = STUP_CDP_BTN_SETTING;
   bf_sts_Cd.STUP_CDP_BTN_DSCSCR = STUP_CDP_BTN_DSCSCR;
   bf_sts_Cd.STUP_CDP_BTN_TRKSCR = STUP_CDP_BTN_TRKSCR;
   bf_sts_Cd.STUP_CDP_BTN_ARTSCR = STUP_CDP_BTN_ARTSCR;
   bf_sts_Cd.STUP_CDP_BTN_BACK = STUP_CDP_BTN_BACK;
   bf_sts_Cd.STUP_CDP_STS_TRKNUM = STUP_CDP_STS_TRKNUM;
   bf_sts_Cd.STUP_CDP_STS_TRKCNT = STUP_CDP_STS_TRKCNT;
   bf_sts_Cd.STUP_CDP_STS_PLYHOUR = STUP_CDP_STS_PLYHOUR;
   bf_sts_Cd.STUP_CDP_STS_PLYMIN = STUP_CDP_STS_PLYMIN;
   bf_sts_Cd.STUP_CDP_STS_PLYSEC = STUP_CDP_STS_PLYSEC;
   bf_sts_Cd.STUP_CDP_STS_ALLHOUR = STUP_CDP_STS_ALLHOUR;
   bf_sts_Cd.STUP_CDP_STS_ALLMIN = STUP_CDP_STS_ALLMIN;
   bf_sts_Cd.STUP_CDP_STS_ALLSEC = STUP_CDP_STS_ALLSEC;
   bf_sts_Cd.STUP_CDP_STS_DSCTTL = STUP_CDP_STS_DSCTTL;
   bf_sts_Cd.STUP_CDP_STS_TRKTTL = STUP_CDP_STS_TRKTTL;
   bf_sts_Cd.STUP_CDP_STS_DSCTXT = STUP_CDP_STS_DSCTXT;
   bf_sts_Cd.STUP_CDP_STS_TRKTXT = STUP_CDP_STS_TRKTXT;
   bf_sts_Cd.STUP_CDP_STS_ARTTXT = STUP_CDP_STS_ARTTXT;
   bf_sts_Cd.STUP_CDP_STS_DSCICON = STUP_CDP_STS_DSCICON;
   bf_sts_Cd.STUP_CDP_STS_TRKICON = STUP_CDP_STS_TRKICON;
   bf_sts_Cd.STUP_CDP_STS_ARTICON = STUP_CDP_STS_ARTICON;
   bf_sts_Cd.STUP_CDP_STS_LSTTTL1 = STUP_CDP_STS_LSTTTL1;
   bf_sts_Cd.STUP_CDP_STS_LSTTTL2 = STUP_CDP_STS_LSTTTL2;
   bf_sts_Cd.STUP_CDP_STS_LSTTTL3 = STUP_CDP_STS_LSTTTL3;
   bf_sts_Cd.STUP_CDP_STS_LSTTTL4 = STUP_CDP_STS_LSTTTL4;
   bf_sts_Cd.STUP_CDP_STS_LSTTTL5 = STUP_CDP_STS_LSTTTL5;
   bf_sts_Cd.STUP_CDP_STS_LSTTTL6 = STUP_CDP_STS_LSTTTL6;
   bf_sts_Cd.STUP_CDP_STS_LSTNUM1 = STUP_CDP_STS_LSTNUM1;
   bf_sts_Cd.STUP_CDP_STS_LSTNUM2 = STUP_CDP_STS_LSTNUM2;
   bf_sts_Cd.STUP_CDP_STS_LSTNUM3 = STUP_CDP_STS_LSTNUM3;
   bf_sts_Cd.STUP_CDP_STS_LSTNUM4 = STUP_CDP_STS_LSTNUM4;
   bf_sts_Cd.STUP_CDP_STS_LSTNUM5 = STUP_CDP_STS_LSTNUM5;
   bf_sts_Cd.STUP_CDP_STS_LSTNUM6 = STUP_CDP_STS_LSTNUM6;
   bf_sts_Cd.STUP_CDP_STS_LSTSIZ = STUP_CDP_STS_LSTSIZ;
   bf_sts_Cd.STUP_CDP_STS_LSTOFS = STUP_CDP_STS_LSTOFS;
   bf_sts_Cd.STUP_CDP_STS_RPT = STUP_CDP_STS_RPT;
   bf_sts_Cd.STUP_CDP_STS_RAND = STUP_CDP_STS_RAND;
   bf_sts_Cd.STUP_CDP_STS_ATRTIME = STUP_CDP_STS_ATRTIME;
   bf_sts_Cd.STUP_CDP_STS_ATRTRK = STUP_CDP_STS_ATRTRK;
   bf_sts_Cd.STUP_CDP_STR_BTNSEARCH = STUP_CDP_STR_BTNSEARCH;
   bf_sts_Cd.STUP_CDP_STR_BTNSETTING = STUP_CDP_STR_BTNSETTING;
   bf_sts_Cd.STUP_CDP_STR_PAUSE = STUP_CDP_STR_PAUSE;
   scrFlag = bf_sts_Cd.STUP_CDP_STS_TRKNUM + bf_sts_Cd.STUP_CDP_STS_DSCTXT + bf_sts_Cd.STUP_CDP_STS_TRKTXT + bf_sts_Cd.STUP_CDP_STS_ARTTXT + "Cdp";
   scrrTxt[0] = bf_sts_Cd.STUP_CDP_STS_DSCTXT;
   scrrTxt[1] = bf_sts_Cd.STUP_CDP_STS_TRKTXT;
   scrrTxt[2] = bf_sts_Cd.STUP_CDP_STS_ARTTXT;
   if(lastscrflg != scrFlag && _root.Cd_All_Mc.cd_album_txt != null)
   {
      _root.Cd_All_Mc.cd_album_txt.text = bf_sts_Cd.STUP_CDP_STS_DSCTXT;
      _root.Cd_All_Mc.cd_track_txt.text = bf_sts_Cd.STUP_CDP_STS_TRKTXT;
      _root.Cd_All_Mc.cd_artist_txt.text = bf_sts_Cd.STUP_CDP_STS_ARTTXT;
      fc_com_getTxtLen();
      lastscrflg = scrFlag;
   }
   if(nCurrentMode == N_MODE_CD)
   {
      fc_com_CdUpdSts();
   }
}
function objEventStsUpdCdSetHdlr(STUP_CDPSET_BTN_RPTON, STUP_CDPSET_BTN_RPTOFF, STUP_CDPSET_BTN_RANDON, STUP_CDPSET_BTN_RANDOFF, STUP_CDPSET_BTN_BACK, STUP_CDPSET_STR_BTNRPTON, STUP_CDPSET_STR_BTNRPTOFF, STUP_CDPSET_STR_BTNRANDON, STUP_CDPSET_STR_BTNRANDOFF, STUP_CDPSET_STR_TTLBAS, STUP_CDPSET_STR_DSPRPT, STUP_CDPSET_STR_DSPRAND1, STUP_CDPSET_STR_DSPRAND2, STUP_CDPSET_STR_DSPRAND3)
{
   bf_sts_CdSet.STUP_CDPSET_BTN_RPTON = STUP_CDPSET_BTN_RPTON;
   bf_sts_CdSet.STUP_CDPSET_BTN_RPTOFF = STUP_CDPSET_BTN_RPTOFF;
   bf_sts_CdSet.STUP_CDPSET_BTN_RANDON = STUP_CDPSET_BTN_RANDON;
   bf_sts_CdSet.STUP_CDPSET_BTN_RANDOFF = STUP_CDPSET_BTN_RANDOFF;
   bf_sts_CdSet.STUP_CDPSET_BTN_BACK = STUP_CDPSET_BTN_BACK;
   bf_sts_CdSet.STUP_CDPSET_STR_BTNRPTON = STUP_CDPSET_STR_BTNRPTON;
   bf_sts_CdSet.STUP_CDPSET_STR_BTNRPTOFF = STUP_CDPSET_STR_BTNRPTOFF;
   bf_sts_CdSet.STUP_CDPSET_STR_BTNRANDON = STUP_CDPSET_STR_BTNRANDON;
   bf_sts_CdSet.STUP_CDPSET_STR_BTNRANDOFF = STUP_CDPSET_STR_BTNRANDOFF;
   bf_sts_CdSet.STUP_CDPSET_STR_TTLBAS = STUP_CDPSET_STR_TTLBAS;
   bf_sts_CdSet.STUP_CDPSET_STR_DSPRPT = STUP_CDPSET_STR_DSPRPT;
   bf_sts_CdSet.STUP_CDPSET_STR_DSPRAND1 = STUP_CDPSET_STR_DSPRAND1;
   bf_sts_CdSet.STUP_CDPSET_STR_DSPRAND2 = STUP_CDPSET_STR_DSPRAND2;
   bf_sts_CdSet.STUP_CDPSET_STR_DSPRAND3 = STUP_CDPSET_STR_DSPRAND3;
   if(nCurrentMode == N_MODE_SETCD)
   {
      fc_com_CdSetUpdSts();
   }
}
function objEventStsUpdMp3Hdlr(STUP_MP3_BTN_TRKUP, STUP_MP3_BTN_TRKDN, STUP_MP3_BTN_FLDUP, STUP_MP3_BTN_FLDDN, STUP_MP3_BTN_LSTUP, STUP_MP3_BTN_LSTDN, STUP_MP3_BTN_LSTSEL1, STUP_MP3_BTN_LSTSEL2, STUP_MP3_BTN_LSTSEL3, STUP_MP3_BTN_LSTSEL4, STUP_MP3_BTN_LSTSEL5, STUP_MP3_BTN_LSTSEL6, STUP_MP3_BTN_SEARCH, STUP_MP3_BTN_SETTING, STUP_MP3_BTN_DSCSCR, STUP_MP3_BTN_TTLSCR, STUP_MP3_BTN_ARTSCR, STUP_MP3_BTN_BACK, STUP_MP3_STS_TRKNUM, STUP_MP3_STS_TRKCNT, STUP_MP3_STS_PLYHOUR, STUP_MP3_STS_PLYMIN, STUP_MP3_STS_PLYSEC, STUP_MP3_STS_ALLHOUR, STUP_MP3_STS_ALLMIN, STUP_MP3_STS_ALLSEC, STUP_MP3_STS_FILTXT, STUP_MP3_STS_FLDTXT, STUP_MP3_STS_DSCTXT, STUP_MP3_STS_TTLTXT, STUP_MP3_STS_ARTTXT, STUP_MP3_STS_LSTTTL1, STUP_MP3_STS_LSTTTL2, STUP_MP3_STS_LSTTTL3, STUP_MP3_STS_LSTTTL4, STUP_MP3_STS_LSTTTL5, STUP_MP3_STS_LSTTTL6, STUP_MP3_STS_LSTNUM1, STUP_MP3_STS_LSTNUM2, STUP_MP3_STS_LSTNUM3, STUP_MP3_STS_LSTNUM4, STUP_MP3_STS_LSTNUM5, STUP_MP3_STS_LSTNUM6, STUP_MP3_STS_LSTTYP1, STUP_MP3_STS_LSTTYP2, STUP_MP3_STS_LSTTYP3, STUP_MP3_STS_LSTTYP4, STUP_MP3_STS_LSTTYP5, STUP_MP3_STS_LSTTYP6, STUP_MP3_STS_LSTSIZ, STUP_MP3_STS_LSTOFS, STUP_MP3_STS_RPT, STUP_MP3_STS_RAND, STUP_MP3_STS_ATRTIME, STUP_MP3_STS_ATRTRK, STUP_MP3_STS_FILTYP, STUP_MP3_STS_DSCICON, STUP_MP3_STS_TTLICON, STUP_MP3_STS_ARTICON, STUP_MP3_STS_FLDICON, STUP_MP3_STR_BTNSEARCH, STUP_MP3_STR_BTNSETTING, STUP_MP3_STR_DSPFLD, STUP_MP3_STR_PAUSE)
{
   bf_sts_Mp3.STUP_MP3_BTN_TRKUP = STUP_MP3_BTN_TRKUP;
   bf_sts_Mp3.STUP_MP3_BTN_TRKDN = STUP_MP3_BTN_TRKDN;
   bf_sts_Mp3.STUP_MP3_BTN_FLDUP = STUP_MP3_BTN_FLDUP;
   bf_sts_Mp3.STUP_MP3_BTN_FLDDN = STUP_MP3_BTN_FLDDN;
   bf_sts_Mp3.STUP_MP3_BTN_LSTUP = STUP_MP3_BTN_LSTUP;
   bf_sts_Mp3.STUP_MP3_BTN_LSTDN = STUP_MP3_BTN_LSTDN;
   bf_sts_Mp3.STUP_MP3_BTN_LSTSEL1 = STUP_MP3_BTN_LSTSEL1;
   bf_sts_Mp3.STUP_MP3_BTN_LSTSEL2 = STUP_MP3_BTN_LSTSEL2;
   bf_sts_Mp3.STUP_MP3_BTN_LSTSEL3 = STUP_MP3_BTN_LSTSEL3;
   bf_sts_Mp3.STUP_MP3_BTN_LSTSEL4 = STUP_MP3_BTN_LSTSEL4;
   bf_sts_Mp3.STUP_MP3_BTN_LSTSEL5 = STUP_MP3_BTN_LSTSEL5;
   bf_sts_Mp3.STUP_MP3_BTN_LSTSEL6 = STUP_MP3_BTN_LSTSEL6;
   bf_sts_Mp3.STUP_MP3_BTN_SEARCH = STUP_MP3_BTN_SEARCH;
   bf_sts_Mp3.STUP_MP3_BTN_SETTING = STUP_MP3_BTN_SETTING;
   bf_sts_Mp3.STUP_MP3_BTN_DSCSCR = STUP_MP3_BTN_DSCSCR;
   bf_sts_Mp3.STUP_MP3_BTN_TTLSCR = STUP_MP3_BTN_TTLSCR;
   bf_sts_Mp3.STUP_MP3_BTN_ARTSCR = STUP_MP3_BTN_ARTSCR;
   bf_sts_Mp3.STUP_MP3_BTN_BACK = STUP_MP3_BTN_BACK;
   bf_sts_Mp3.STUP_MP3_STS_TRKNUM = STUP_MP3_STS_TRKNUM;
   bf_sts_Mp3.STUP_MP3_STS_TRKCNT = STUP_MP3_STS_TRKCNT;
   bf_sts_Mp3.STUP_MP3_STS_PLYHOUR = STUP_MP3_STS_PLYHOUR;
   bf_sts_Mp3.STUP_MP3_STS_PLYMIN = STUP_MP3_STS_PLYMIN;
   bf_sts_Mp3.STUP_MP3_STS_PLYSEC = STUP_MP3_STS_PLYSEC;
   bf_sts_Mp3.STUP_MP3_STS_ALLHOUR = STUP_MP3_STS_ALLHOUR;
   bf_sts_Mp3.STUP_MP3_STS_ALLMIN = STUP_MP3_STS_ALLMIN;
   bf_sts_Mp3.STUP_MP3_STS_ALLSEC = STUP_MP3_STS_ALLSEC;
   bf_sts_Mp3.STUP_MP3_STS_FILTXT = STUP_MP3_STS_FILTXT;
   bf_sts_Mp3.STUP_MP3_STS_FLDTXT = STUP_MP3_STS_FLDTXT;
   bf_sts_Mp3.STUP_MP3_STS_DSCTXT = STUP_MP3_STS_DSCTXT;
   bf_sts_Mp3.STUP_MP3_STS_TTLTXT = STUP_MP3_STS_TTLTXT;
   bf_sts_Mp3.STUP_MP3_STS_ARTTXT = STUP_MP3_STS_ARTTXT;
   bf_sts_Mp3.STUP_MP3_STS_LSTTTL1 = STUP_MP3_STS_LSTTTL1;
   bf_sts_Mp3.STUP_MP3_STS_LSTTTL2 = STUP_MP3_STS_LSTTTL2;
   bf_sts_Mp3.STUP_MP3_STS_LSTTTL3 = STUP_MP3_STS_LSTTTL3;
   bf_sts_Mp3.STUP_MP3_STS_LSTTTL4 = STUP_MP3_STS_LSTTTL4;
   bf_sts_Mp3.STUP_MP3_STS_LSTTTL5 = STUP_MP3_STS_LSTTTL5;
   bf_sts_Mp3.STUP_MP3_STS_LSTTTL6 = STUP_MP3_STS_LSTTTL6;
   bf_sts_Mp3.STUP_MP3_STS_LSTNUM1 = STUP_MP3_STS_LSTNUM1;
   bf_sts_Mp3.STUP_MP3_STS_LSTNUM2 = STUP_MP3_STS_LSTNUM2;
   bf_sts_Mp3.STUP_MP3_STS_LSTNUM3 = STUP_MP3_STS_LSTNUM3;
   bf_sts_Mp3.STUP_MP3_STS_LSTNUM4 = STUP_MP3_STS_LSTNUM4;
   bf_sts_Mp3.STUP_MP3_STS_LSTNUM5 = STUP_MP3_STS_LSTNUM5;
   bf_sts_Mp3.STUP_MP3_STS_LSTNUM6 = STUP_MP3_STS_LSTNUM6;
   bf_sts_Mp3.STUP_MP3_STS_LSTTYP1 = STUP_MP3_STS_LSTTYP1;
   bf_sts_Mp3.STUP_MP3_STS_LSTTYP2 = STUP_MP3_STS_LSTTYP2;
   bf_sts_Mp3.STUP_MP3_STS_LSTTYP3 = STUP_MP3_STS_LSTTYP3;
   bf_sts_Mp3.STUP_MP3_STS_LSTTYP4 = STUP_MP3_STS_LSTTYP4;
   bf_sts_Mp3.STUP_MP3_STS_LSTTYP5 = STUP_MP3_STS_LSTTYP5;
   bf_sts_Mp3.STUP_MP3_STS_LSTTYP6 = STUP_MP3_STS_LSTTYP6;
   bf_sts_Mp3.STUP_MP3_STS_LSTSIZ = STUP_MP3_STS_LSTSIZ;
   bf_sts_Mp3.STUP_MP3_STS_LSTOFS = STUP_MP3_STS_LSTOFS;
   bf_sts_Mp3.STUP_MP3_STS_RPT = STUP_MP3_STS_RPT;
   bf_sts_Mp3.STUP_MP3_STS_RAND = STUP_MP3_STS_RAND;
   bf_sts_Mp3.STUP_MP3_STS_ATRTIME = STUP_MP3_STS_ATRTIME;
   bf_sts_Mp3.STUP_MP3_STS_ATRTRK = STUP_MP3_STS_ATRTRK;
   bf_sts_Mp3.STUP_MP3_STS_FILTYP = STUP_MP3_STS_FILTYP;
   bf_sts_Mp3.STUP_MP3_STS_DSCICON = STUP_MP3_STS_DSCICON;
   bf_sts_Mp3.STUP_MP3_STS_TTLICON = STUP_MP3_STS_TTLICON;
   bf_sts_Mp3.STUP_MP3_STS_ARTICON = STUP_MP3_STS_ARTICON;
   bf_sts_Mp3.STUP_MP3_STS_FLDICON = STUP_MP3_STS_FLDICON;
   bf_sts_Mp3.STUP_MP3_STR_BTNSEARCH = STUP_MP3_STR_BTNSEARCH;
   bf_sts_Mp3.STUP_MP3_STR_BTNSETTING = STUP_MP3_STR_BTNSETTING;
   bf_sts_Mp3.STUP_MP3_STR_DSPFLD = STUP_MP3_STR_DSPFLD;
   bf_sts_Mp3.STUP_MP3_STR_PAUSE = STUP_MP3_STR_PAUSE;
   scrFlag = bf_sts_Mp3.STUP_MP3_STS_TRKNUM + bf_sts_Mp3.STUP_MP3_STS_DSCTXT + bf_sts_Mp3.STUP_MP3_STS_TTLTXT + bf_sts_Mp3.STUP_MP3_STS_ARTTXT + "Mp3";
   scrrTxt[0] = bf_sts_Mp3.STUP_MP3_STS_DSCTXT;
   scrrTxt[1] = bf_sts_Mp3.STUP_MP3_STS_TTLTXT;
   scrrTxt[2] = bf_sts_Mp3.STUP_MP3_STS_ARTTXT;
   if(lastscrflg != scrFlag && _root.Mp3_All_Mc.mp3_album != null)
   {
      _root.Mp3_All_Mc.mp3_album.text = bf_sts_Mp3.STUP_MP3_STS_DSCTXT;
      _root.Mp3_All_Mc.mp3_title.text = bf_sts_Mp3.STUP_MP3_STS_TTLTXT;
      _root.Mp3_All_Mc.mp3_artist.text = bf_sts_Mp3.STUP_MP3_STS_ARTTXT;
      fc_com_getTxtLen();
      lastscrflg = scrFlag;
   }
   if(nCurrentMode == N_MODE_MP3)
   {
      fc_com_Mp3UpdSts();
   }
}
function objEventStsUpdMp3SetHdlr(STUP_MP3SET_BTN_RPTFLD, STUP_MP3SET_BTN_RPTFIL, STUP_MP3SET_BTN_RPTOFF, STUP_MP3SET_BTN_RANDALL, STUP_MP3SET_BTN_RANDFLD, STUP_MP3SET_BTN_RANDOFF, STUP_MP3SET_BTN_BACK, STUP_MP3SET_STR_BTNRPTFLD, STUP_MP3SET_STR_BTNRPTFIL, STUP_MP3SET_STR_BTNRPTOFF, STUP_MP3SET_STR_BTNRANDALL, STUP_MP3SET_STR_BTNRANDFLD, STUP_MP3SET_STR_BTNRANDOFF, STUP_MP3SET_STR_TTLBAS, STUP_MP3SET_STR_DSPRPT, STUP_MP3SET_STR_DSPRAND1, STUP_MP3SET_STR_DSPRAND2, STUP_MP3SET_STR_DSPRAND3)
{
   bf_sts_Mp3Set.STUP_MP3SET_BTN_RPTFLD = STUP_MP3SET_BTN_RPTFLD;
   bf_sts_Mp3Set.STUP_MP3SET_BTN_RPTFIL = STUP_MP3SET_BTN_RPTFIL;
   bf_sts_Mp3Set.STUP_MP3SET_BTN_RPTOFF = STUP_MP3SET_BTN_RPTOFF;
   bf_sts_Mp3Set.STUP_MP3SET_BTN_RANDALL = STUP_MP3SET_BTN_RANDALL;
   bf_sts_Mp3Set.STUP_MP3SET_BTN_RANDFLD = STUP_MP3SET_BTN_RANDFLD;
   bf_sts_Mp3Set.STUP_MP3SET_BTN_RANDOFF = STUP_MP3SET_BTN_RANDOFF;
   bf_sts_Mp3Set.STUP_MP3SET_BTN_BACK = STUP_MP3SET_BTN_BACK;
   bf_sts_Mp3Set.STUP_MP3SET_STR_BTNRPTFLD = STUP_MP3SET_STR_BTNRPTFLD;
   bf_sts_Mp3Set.STUP_MP3SET_STR_BTNRPTFIL = STUP_MP3SET_STR_BTNRPTFIL;
   bf_sts_Mp3Set.STUP_MP3SET_STR_BTNRPTOFF = STUP_MP3SET_STR_BTNRPTOFF;
   bf_sts_Mp3Set.STUP_MP3SET_STR_BTNRANDALL = STUP_MP3SET_STR_BTNRANDALL;
   bf_sts_Mp3Set.STUP_MP3SET_STR_BTNRANDFLD = STUP_MP3SET_STR_BTNRANDFLD;
   bf_sts_Mp3Set.STUP_MP3SET_STR_BTNRANDOFF = STUP_MP3SET_STR_BTNRANDOFF;
   bf_sts_Mp3Set.STUP_MP3SET_STR_TTLBAS = STUP_MP3SET_STR_TTLBAS;
   bf_sts_Mp3Set.STUP_MP3SET_STR_DSPRPT = STUP_MP3SET_STR_DSPRPT;
   bf_sts_Mp3Set.STUP_MP3SET_STR_DSPRAND1 = STUP_MP3SET_STR_DSPRAND1;
   bf_sts_Mp3Set.STUP_MP3SET_STR_DSPRAND2 = STUP_MP3SET_STR_DSPRAND2;
   bf_sts_Mp3Set.STUP_MP3SET_STR_DSPRAND3 = STUP_MP3SET_STR_DSPRAND3;
   if(nCurrentMode == N_MODE_SETMP3)
   {
      fc_com_Mp3SetUpdSts();
   }
}
function objEventStsUpdIpdHdlr(STUP_IPD_BTN_TRKUP, STUP_IPD_BTN_TRKDN, STUP_IPD_BTN_SHULE, STUP_IPD_BTN_LSTUP, STUP_IPD_BTN_LSTDN, STUP_IPD_BTN_ALHUP, STUP_IPD_BTN_ALHDN, STUP_IPD_BTN_LSTSEL1, STUP_IPD_BTN_LSTSEL2, STUP_IPD_BTN_LSTSEL3, STUP_IPD_BTN_LSTSEL4, STUP_IPD_BTN_LSTSEL5, STUP_IPD_BTN_PLYLST, STUP_IPD_BTN_ALBUM, STUP_IPD_BTN_ARTIST, STUP_IPD_BTN_SONG, STUP_IPD_BTN_OHTER, STUP_IPD_BTN_SEARCH, STUP_IPD_BTN_VIDEO, STUP_IPD_BTN_SETTING, STUP_IPD_BTN_ABMSCR, STUP_IPD_BTN_SNGSCR, STUP_IPD_BTN_ARTSCR, STUP_IPD_BTN_BACK, STUP_IPD_STS_TRKNUM, STUP_IPD_STS_TRKCNT, STUP_IPD_STS_PLYHOUR, STUP_IPD_STS_PLYMIN, STUP_IPD_STS_PLYSEC, STUP_IPD_STS_ALLHOUR, STUP_IPD_STS_ALLMIN, STUP_IPD_STS_ALLSEC, STUP_IPD_STS_ABMTXT, STUP_IPD_STS_SNGTXT, STUP_IPD_STS_ARTTXT, STUP_IPD_STS_LSTTTL1, STUP_IPD_STS_LSTTTL2, STUP_IPD_STS_LSTTTL3, STUP_IPD_STS_LSTTTL4, STUP_IPD_STS_LSTTTL5, STUP_IPD_STS_LSTNUM1, STUP_IPD_STS_LSTNUM2, STUP_IPD_STS_LSTNUM3, STUP_IPD_STS_LSTNUM4, STUP_IPD_STS_LSTNUM5, STUP_IPD_STS_LSTTYP1, STUP_IPD_STS_LSTTYP2, STUP_IPD_STS_LSTTYP3, STUP_IPD_STS_LSTTYP4, STUP_IPD_STS_LSTTYP5, STUP_IPD_STS_LSTSIZ, STUP_IPD_STS_LSTOFS, STUP_IPD_STS_RPT, STUP_IPD_STS_SHFL, STUP_IPD_STS_ATRTIME, STUP_IPD_STS_ATRTRK, STUP_IPD_STS_ALPHA, STUP_IPD_STS_ABMART, STUP_IPD_STS_ABMWID, STUP_IPD_STS_ABMHGT, STUP_IPD_STR_BTNSHULE, STUP_IPD_STR_BTNPLYLST, STUP_IPD_STR_BTNPLYLST1, STUP_IPD_STR_BTNPLYLST2, STUP_IPD_STR_BTNALBUM, STUP_IPD_STR_BTNALBUM1, STUP_IPD_STR_BTNALBUM2, STUP_IPD_STR_BTNARTIST, STUP_IPD_STR_BTNARTIST1, STUP_IPD_STR_BTNARTIST2, STUP_IPD_STR_BTNSONG, STUP_IPD_STR_BTNSONG1, STUP_IPD_STR_BTNSONG2, STUP_IPD_STR_BTNOTHER, STUP_IPD_STR_BTNOTHER1, STUP_IPD_STR_BTNOTHER2, STUP_IPD_STR_BTNSEARCH, STUP_IPD_STR_BTNVIDEO, STUP_IPD_STR_BTNSETTING, STUP_IPD_STR_PAUSE)
{
   bf_sts_Ipd.STUP_IPD_BTN_TRKUP = STUP_IPD_BTN_TRKUP;
   bf_sts_Ipd.STUP_IPD_BTN_TRKDN = STUP_IPD_BTN_TRKDN;
   bf_sts_Ipd.STUP_IPD_BTN_SHULE = STUP_IPD_BTN_SHULE;
   bf_sts_Ipd.STUP_IPD_BTN_LSTUP = STUP_IPD_BTN_LSTUP;
   bf_sts_Ipd.STUP_IPD_BTN_LSTDN = STUP_IPD_BTN_LSTDN;
   bf_sts_Ipd.STUP_IPD_BTN_ALHUP = STUP_IPD_BTN_ALHUP;
   bf_sts_Ipd.STUP_IPD_BTN_ALHDN = STUP_IPD_BTN_ALHDN;
   bf_sts_Ipd.STUP_IPD_BTN_LSTSEL1 = STUP_IPD_BTN_LSTSEL1;
   bf_sts_Ipd.STUP_IPD_BTN_LSTSEL2 = STUP_IPD_BTN_LSTSEL2;
   bf_sts_Ipd.STUP_IPD_BTN_LSTSEL3 = STUP_IPD_BTN_LSTSEL3;
   bf_sts_Ipd.STUP_IPD_BTN_LSTSEL4 = STUP_IPD_BTN_LSTSEL4;
   bf_sts_Ipd.STUP_IPD_BTN_LSTSEL5 = STUP_IPD_BTN_LSTSEL5;
   bf_sts_Ipd.STUP_IPD_BTN_PLYLST = STUP_IPD_BTN_PLYLST;
   bf_sts_Ipd.STUP_IPD_BTN_ALBUM = STUP_IPD_BTN_ALBUM;
   bf_sts_Ipd.STUP_IPD_BTN_ARTIST = STUP_IPD_BTN_ARTIST;
   bf_sts_Ipd.STUP_IPD_BTN_SONG = STUP_IPD_BTN_SONG;
   bf_sts_Ipd.STUP_IPD_BTN_OHTER = STUP_IPD_BTN_OHTER;
   bf_sts_Ipd.STUP_IPD_BTN_SEARCH = STUP_IPD_BTN_SEARCH;
   bf_sts_Ipd.STUP_IPD_BTN_VIDEO = STUP_IPD_BTN_VIDEO;
   bf_sts_Ipd.STUP_IPD_BTN_SETTING = STUP_IPD_BTN_SETTING;
   bf_sts_Ipd.STUP_IPD_BTN_ABMSCR = STUP_IPD_BTN_ABMSCR;
   bf_sts_Ipd.STUP_IPD_BTN_SNGSCR = STUP_IPD_BTN_SNGSCR;
   bf_sts_Ipd.STUP_IPD_BTN_ARTSCR = STUP_IPD_BTN_ARTSCR;
   bf_sts_Ipd.STUP_IPD_BTN_BACK = STUP_IPD_BTN_BACK;
   bf_sts_Ipd.STUP_IPD_STS_TRKNUM = STUP_IPD_STS_TRKNUM;
   bf_sts_Ipd.STUP_IPD_STS_TRKCNT = STUP_IPD_STS_TRKCNT;
   bf_sts_Ipd.STUP_IPD_STS_PLYHOUR = STUP_IPD_STS_PLYHOUR;
   bf_sts_Ipd.STUP_IPD_STS_PLYMIN = STUP_IPD_STS_PLYMIN;
   bf_sts_Ipd.STUP_IPD_STS_PLYSEC = STUP_IPD_STS_PLYSEC;
   bf_sts_Ipd.STUP_IPD_STS_ALLHOUR = STUP_IPD_STS_ALLHOUR;
   bf_sts_Ipd.STUP_IPD_STS_ALLMIN = STUP_IPD_STS_ALLMIN;
   bf_sts_Ipd.STUP_IPD_STS_ALLSEC = STUP_IPD_STS_ALLSEC;
   bf_sts_Ipd.STUP_IPD_STS_ABMTXT = STUP_IPD_STS_ABMTXT;
   bf_sts_Ipd.STUP_IPD_STS_SNGTXT = STUP_IPD_STS_SNGTXT;
   bf_sts_Ipd.STUP_IPD_STS_ARTTXT = STUP_IPD_STS_ARTTXT;
   bf_sts_Ipd.STUP_IPD_STS_LSTTTL1 = STUP_IPD_STS_LSTTTL1;
   bf_sts_Ipd.STUP_IPD_STS_LSTTTL2 = STUP_IPD_STS_LSTTTL2;
   bf_sts_Ipd.STUP_IPD_STS_LSTTTL3 = STUP_IPD_STS_LSTTTL3;
   bf_sts_Ipd.STUP_IPD_STS_LSTTTL4 = STUP_IPD_STS_LSTTTL4;
   bf_sts_Ipd.STUP_IPD_STS_LSTTTL5 = STUP_IPD_STS_LSTTTL5;
   bf_sts_Ipd.STUP_IPD_STS_LSTNUM1 = STUP_IPD_STS_LSTNUM1;
   bf_sts_Ipd.STUP_IPD_STS_LSTNUM2 = STUP_IPD_STS_LSTNUM2;
   bf_sts_Ipd.STUP_IPD_STS_LSTNUM3 = STUP_IPD_STS_LSTNUM3;
   bf_sts_Ipd.STUP_IPD_STS_LSTNUM4 = STUP_IPD_STS_LSTNUM4;
   bf_sts_Ipd.STUP_IPD_STS_LSTNUM5 = STUP_IPD_STS_LSTNUM5;
   bf_sts_Ipd.STUP_IPD_STS_LSTTYP1 = STUP_IPD_STS_LSTTYP1;
   bf_sts_Ipd.STUP_IPD_STS_LSTTYP2 = STUP_IPD_STS_LSTTYP2;
   bf_sts_Ipd.STUP_IPD_STS_LSTTYP3 = STUP_IPD_STS_LSTTYP3;
   bf_sts_Ipd.STUP_IPD_STS_LSTTYP4 = STUP_IPD_STS_LSTTYP4;
   bf_sts_Ipd.STUP_IPD_STS_LSTTYP5 = STUP_IPD_STS_LSTTYP5;
   bf_sts_Ipd.STUP_IPD_STS_LSTSIZ = STUP_IPD_STS_LSTSIZ;
   bf_sts_Ipd.STUP_IPD_STS_LSTOFS = STUP_IPD_STS_LSTOFS;
   bf_sts_Ipd.STUP_IPD_STS_RPT = STUP_IPD_STS_RPT;
   bf_sts_Ipd.STUP_IPD_STS_SHFL = STUP_IPD_STS_SHFL;
   bf_sts_Ipd.STUP_IPD_STS_ATRTIME = STUP_IPD_STS_ATRTIME;
   bf_sts_Ipd.STUP_IPD_STS_ATRTRK = STUP_IPD_STS_ATRTRK;
   bf_sts_Ipd.STUP_IPD_STS_ALPHA = STUP_IPD_STS_ALPHA;
   bf_sts_Ipd.STUP_IPD_STS_ABMART = STUP_IPD_STS_ABMART;
   bf_sts_Ipd.STUP_IPD_STS_ABMWID = STUP_IPD_STS_ABMWID;
   bf_sts_Ipd.STUP_IPD_STS_ABMHGT = STUP_IPD_STS_ABMHGT;
   bf_sts_Ipd.STUP_IPD_STR_BTNSHULE = STUP_IPD_STR_BTNSHULE;
   bf_sts_Ipd.STUP_IPD_STR_BTNPLYLST = STUP_IPD_STR_BTNPLYLST;
   bf_sts_Ipd.STUP_IPD_STR_BTNPLYLST1 = STUP_IPD_STR_BTNPLYLST1;
   bf_sts_Ipd.STUP_IPD_STR_BTNPLYLST2 = STUP_IPD_STR_BTNPLYLST2;
   bf_sts_Ipd.STUP_IPD_STR_BTNALBUM = STUP_IPD_STR_BTNALBUM;
   bf_sts_Ipd.STUP_IPD_STR_BTNALBUM1 = STUP_IPD_STR_BTNALBUM1;
   bf_sts_Ipd.STUP_IPD_STR_BTNALBUM2 = STUP_IPD_STR_BTNALBUM2;
   bf_sts_Ipd.STUP_IPD_STR_BTNARTIST = STUP_IPD_STR_BTNARTIST;
   bf_sts_Ipd.STUP_IPD_STR_BTNARTIST1 = STUP_IPD_STR_BTNARTIST1;
   bf_sts_Ipd.STUP_IPD_STR_BTNARTIST2 = STUP_IPD_STR_BTNARTIST2;
   bf_sts_Ipd.STUP_IPD_STR_BTNSONG = STUP_IPD_STR_BTNSONG;
   bf_sts_Ipd.STUP_IPD_STR_BTNSONG1 = STUP_IPD_STR_BTNSONG1;
   bf_sts_Ipd.STUP_IPD_STR_BTNSONG2 = STUP_IPD_STR_BTNSONG2;
   bf_sts_Ipd.STUP_IPD_STR_BTNOTHER = STUP_IPD_STR_BTNOTHER;
   bf_sts_Ipd.STUP_IPD_STR_BTNOTHER1 = STUP_IPD_STR_BTNOTHER1;
   bf_sts_Ipd.STUP_IPD_STR_BTNOTHER2 = STUP_IPD_STR_BTNOTHER2;
   bf_sts_Ipd.STUP_IPD_STR_BTNSEARCH = STUP_IPD_STR_BTNSEARCH;
   bf_sts_Ipd.STUP_IPD_STR_BTNVIDEO = STUP_IPD_STR_BTNVIDEO;
   bf_sts_Ipd.STUP_IPD_STR_BTNSETTING = STUP_IPD_STR_BTNSETTING;
   bf_sts_Ipd.STUP_IPD_STR_PAUSE = STUP_IPD_STR_PAUSE;
   scrFlag = bf_sts_Ipd.STUP_IPD_STS_TRKNUM + bf_sts_Ipd.STUP_IPD_STS_ABMTXT + bf_sts_Ipd.STUP_IPD_STS_SNGTXT + bf_sts_Ipd.STUP_IPD_STS_ARTTXT + "Ipd";
   scrrTxt[0] = bf_sts_Ipd.STUP_IPD_STS_ABMTXT;
   scrrTxt[1] = bf_sts_Ipd.STUP_IPD_STS_SNGTXT;
   scrrTxt[2] = bf_sts_Ipd.STUP_IPD_STS_ARTTXT;
   if(lastscrflg != scrFlag && _root.iPod_All_Mc.album_text != null)
   {
      _root.iPod_All_Mc.album_text.text = bf_sts_Ipd.STUP_IPD_STS_ABMTXT;
      _root.iPod_All_Mc.title_text.text = bf_sts_Ipd.STUP_IPD_STS_SNGTXT;
      _root.iPod_All_Mc.artist_text.text = bf_sts_Ipd.STUP_IPD_STS_ARTTXT;
      fc_com_getTxtLen();
      lastscrflg = scrFlag;
   }
   if(nCurrentMode == N_MODE_IPD)
   {
      fc_com_IpdUpdSts();
   }
}
function objEventStsUpdIpdSetHdlr(STUP_IPDSET_BTN_RPTON, STUP_IPDSET_BTN_RPTOFF, STUP_IPDSET_BTN_SHFLABM, STUP_IPDSET_BTN_SHFLSNG, STUP_IPDSET_BTN_SHFLOFF, STUP_IPDSET_BTN_ASPDSLW, STUP_IPDSET_BTN_ASPDNML, STUP_IPDSET_BTN_ASPDFST, STUP_IPDSET_BTN_BACK, STUP_IPDSET_STR_BTNRPTON, STUP_IPDSET_STR_BTNRPTOFF, STUP_IPDSET_STR_BTNAHFLABM, STUP_IPDSET_STR_BTNAHFLSNG, STUP_IPDSET_STR_BTNAHFLOFF, STUP_IPDSET_STR_BTNASPDSLW, STUP_IPDSET_STR_BTNASPDNML, STUP_IPDSET_STR_BTNASPDFST, STUP_IPDSET_STR_TTLBAS, STUP_IPDSET_STR_DSPRPT, STUP_IPDSET_STR_DSPSHFL, STUP_IPDSET_STR_DSPASPD)
{
   bf_sts_IpdSet.STUP_IPDSET_BTN_RPTON = STUP_IPDSET_BTN_RPTON;
   bf_sts_IpdSet.STUP_IPDSET_BTN_RPTOFF = STUP_IPDSET_BTN_RPTOFF;
   bf_sts_IpdSet.STUP_IPDSET_BTN_SHFLABM = STUP_IPDSET_BTN_SHFLABM;
   bf_sts_IpdSet.STUP_IPDSET_BTN_SHFLSNG = STUP_IPDSET_BTN_SHFLSNG;
   bf_sts_IpdSet.STUP_IPDSET_BTN_SHFLOFF = STUP_IPDSET_BTN_SHFLOFF;
   bf_sts_IpdSet.STUP_IPDSET_BTN_ASPDSLW = STUP_IPDSET_BTN_ASPDSLW;
   bf_sts_IpdSet.STUP_IPDSET_BTN_ASPDNML = STUP_IPDSET_BTN_ASPDNML;
   bf_sts_IpdSet.STUP_IPDSET_BTN_ASPDFST = STUP_IPDSET_BTN_ASPDFST;
   bf_sts_IpdSet.STUP_IPDSET_BTN_BACK = STUP_IPDSET_BTN_BACK;
   bf_sts_IpdSet.STUP_IPDSET_STR_BTNRPTON = STUP_IPDSET_STR_BTNRPTON;
   bf_sts_IpdSet.STUP_IPDSET_STR_BTNRPTOFF = STUP_IPDSET_STR_BTNRPTOFF;
   bf_sts_IpdSet.STUP_IPDSET_STR_BTNAHFLABM = STUP_IPDSET_STR_BTNAHFLABM;
   bf_sts_IpdSet.STUP_IPDSET_STR_BTNAHFLSNG = STUP_IPDSET_STR_BTNAHFLSNG;
   bf_sts_IpdSet.STUP_IPDSET_STR_BTNAHFLOFF = STUP_IPDSET_STR_BTNAHFLOFF;
   bf_sts_IpdSet.STUP_IPDSET_STR_BTNASPDSLW = STUP_IPDSET_STR_BTNASPDSLW;
   bf_sts_IpdSet.STUP_IPDSET_STR_BTNASPDNML = STUP_IPDSET_STR_BTNASPDNML;
   bf_sts_IpdSet.STUP_IPDSET_STR_BTNASPDFST = STUP_IPDSET_STR_BTNASPDFST;
   bf_sts_IpdSet.STUP_IPDSET_STR_TTLBAS = STUP_IPDSET_STR_TTLBAS;
   bf_sts_IpdSet.STUP_IPDSET_STR_DSPRPT = STUP_IPDSET_STR_DSPRPT;
   bf_sts_IpdSet.STUP_IPDSET_STR_DSPSHFL = STUP_IPDSET_STR_DSPSHFL;
   bf_sts_IpdSet.STUP_IPDSET_STR_DSPASPD = STUP_IPDSET_STR_DSPASPD;
   if(nCurrentMode == N_MODE_SETIPD)
   {
      fc_com_IpdSetUpdSts();
   }
}
function objEventStsUpdIpvHdlr(STUP_IPV_BTN_TRKUP, STUP_IPV_BTN_TRKDN, STUP_IPV_BTN_LSTUP, STUP_IPV_BTN_LSTDN, STUP_IPV_BTN_ALHUP, STUP_IPV_BTN_ALHDN, STUP_IPV_BTN_LSTSEL1, STUP_IPV_BTN_LSTSEL2, STUP_IPV_BTN_LSTSEL3, STUP_IPV_BTN_LSTSEL4, STUP_IPV_BTN_LSTSEL5, STUP_IPV_BTN_PLYLST, STUP_IPV_BTN_PODCAST, STUP_IPV_BTN_TVSHOW, STUP_IPV_BTN_MSCVDO, STUP_IPV_BTN_OTHER, STUP_IPV_BTN_PLAY, STUP_IPV_BTN_STOP, STUP_IPV_BTN_SEARCH, STUP_IPV_BTN_MUSIC, STUP_IPV_BTN_SETTING, STUP_IPV_BTN_BACK, STUP_IPV_STS_TRKNUM, STUP_IPV_STS_TRKCNT, STUP_IPV_STS_PLYHOUR, STUP_IPV_STS_PLYMIN, STUP_IPV_STS_PLYSEC, STUP_IPV_STS_ALLHOUR, STUP_IPV_STS_ALLMIN, STUP_IPV_STS_ALLSEC, STUP_IPV_STS_VDOTXT, STUP_IPV_STS_LSTTTL1, STUP_IPV_STS_LSTTTL2, STUP_IPV_STS_LSTTTL3, STUP_IPV_STS_LSTTTL4, STUP_IPV_STS_LSTTTL5, STUP_IPV_STS_LSTNUM1, STUP_IPV_STS_LSTNUM2, STUP_IPV_STS_LSTNUM3, STUP_IPV_STS_LSTNUM4, STUP_IPV_STS_LSTNUM5, STUP_IPV_STS_LSTTYP1, STUP_IPV_STS_LSTTYP2, STUP_IPV_STS_LSTTYP3, STUP_IPV_STS_LSTTYP4, STUP_IPV_STS_LSTTYP5, STUP_IPV_STS_LSTSIZ, STUP_IPV_STS_LSTOFS, STUP_IPV_STS_ATRTIME, STUP_IPV_STS_ATRTRK, STUP_IPV_STS_ALPHA, STUP_IPV_STS_WIND, STUP_IPV_STS_FULL, STUP_IPV_STS_MIDL, STUP_IPV_STR_BTNPLYLST, STUP_IPV_STR_BTNPLYLST1, STUP_IPV_STR_BTNPLYLST2, STUP_IPV_STR_BTNPODCAST, STUP_IPV_STR_BTNPODCAST1, STUP_IPV_STR_BTNPODCAST2, STUP_IPV_STR_BTNTVSHOW, STUP_IPV_STR_BTNTVSHOW1, STUP_IPV_STR_BTNTVSHOW2, STUP_IPV_STR_BTNMSCVDO, STUP_IPV_STR_BTNMSCVDO1, STUP_IPV_STR_BTNMSCVDO2, STUP_IPV_STR_BTNOTHER, STUP_IPV_STR_BTNOTHER1, STUP_IPV_STR_BTNOTHER2, STUP_IPV_STR_BTNSEARCH, STUP_IPV_STR_BTNMUSIC, STUP_IPV_STR_BTNSETTING, STUP_IPV_STR_PAUSE)
{
   bf_sts_Ipv.STUP_IPV_BTN_TRKUP = STUP_IPV_BTN_TRKUP;
   bf_sts_Ipv.STUP_IPV_BTN_TRKDN = STUP_IPV_BTN_TRKDN;
   bf_sts_Ipv.STUP_IPV_BTN_LSTUP = STUP_IPV_BTN_LSTUP;
   bf_sts_Ipv.STUP_IPV_BTN_LSTDN = STUP_IPV_BTN_LSTDN;
   bf_sts_Ipv.STUP_IPV_BTN_ALHUP = STUP_IPV_BTN_ALHUP;
   bf_sts_Ipv.STUP_IPV_BTN_ALHDN = STUP_IPV_BTN_ALHDN;
   bf_sts_Ipv.STUP_IPV_BTN_LSTSEL1 = STUP_IPV_BTN_LSTSEL1;
   bf_sts_Ipv.STUP_IPV_BTN_LSTSEL2 = STUP_IPV_BTN_LSTSEL2;
   bf_sts_Ipv.STUP_IPV_BTN_LSTSEL3 = STUP_IPV_BTN_LSTSEL3;
   bf_sts_Ipv.STUP_IPV_BTN_LSTSEL4 = STUP_IPV_BTN_LSTSEL4;
   bf_sts_Ipv.STUP_IPV_BTN_LSTSEL5 = STUP_IPV_BTN_LSTSEL5;
   bf_sts_Ipv.STUP_IPV_BTN_PLYLST = STUP_IPV_BTN_PLYLST;
   bf_sts_Ipv.STUP_IPV_BTN_PODCAST = STUP_IPV_BTN_PODCAST;
   bf_sts_Ipv.STUP_IPV_BTN_TVSHOW = STUP_IPV_BTN_TVSHOW;
   bf_sts_Ipv.STUP_IPV_BTN_MSCVDO = STUP_IPV_BTN_MSCVDO;
   bf_sts_Ipv.STUP_IPV_BTN_OTHER = STUP_IPV_BTN_OTHER;
   bf_sts_Ipv.STUP_IPV_BTN_PLAY = STUP_IPV_BTN_PLAY;
   bf_sts_Ipv.STUP_IPV_BTN_STOP = STUP_IPV_BTN_STOP;
   bf_sts_Ipv.STUP_IPV_BTN_SEARCH = STUP_IPV_BTN_SEARCH;
   bf_sts_Ipv.STUP_IPV_BTN_MUSIC = STUP_IPV_BTN_MUSIC;
   bf_sts_Ipv.STUP_IPV_BTN_SETTING = STUP_IPV_BTN_SETTING;
   bf_sts_Ipv.STUP_IPV_BTN_BACK = STUP_IPV_BTN_BACK;
   bf_sts_Ipv.STUP_IPV_STS_TRKNUM = STUP_IPV_STS_TRKNUM;
   bf_sts_Ipv.STUP_IPV_STS_TRKCNT = STUP_IPV_STS_TRKCNT;
   bf_sts_Ipv.STUP_IPV_STS_PLYHOUR = STUP_IPV_STS_PLYHOUR;
   bf_sts_Ipv.STUP_IPV_STS_PLYMIN = STUP_IPV_STS_PLYMIN;
   bf_sts_Ipv.STUP_IPV_STS_PLYSEC = STUP_IPV_STS_PLYSEC;
   bf_sts_Ipv.STUP_IPV_STS_ALLHOUR = STUP_IPV_STS_ALLHOUR;
   bf_sts_Ipv.STUP_IPV_STS_ALLMIN = STUP_IPV_STS_ALLMIN;
   bf_sts_Ipv.STUP_IPV_STS_ALLSEC = STUP_IPV_STS_ALLSEC;
   bf_sts_Ipv.STUP_IPV_STS_VDOTXT = STUP_IPV_STS_VDOTXT;
   bf_sts_Ipv.STUP_IPV_STS_LSTTTL1 = STUP_IPV_STS_LSTTTL1;
   bf_sts_Ipv.STUP_IPV_STS_LSTTTL2 = STUP_IPV_STS_LSTTTL2;
   bf_sts_Ipv.STUP_IPV_STS_LSTTTL3 = STUP_IPV_STS_LSTTTL3;
   bf_sts_Ipv.STUP_IPV_STS_LSTTTL4 = STUP_IPV_STS_LSTTTL4;
   bf_sts_Ipv.STUP_IPV_STS_LSTTTL5 = STUP_IPV_STS_LSTTTL5;
   bf_sts_Ipv.STUP_IPV_STS_LSTNUM1 = STUP_IPV_STS_LSTNUM1;
   bf_sts_Ipv.STUP_IPV_STS_LSTNUM2 = STUP_IPV_STS_LSTNUM2;
   bf_sts_Ipv.STUP_IPV_STS_LSTNUM3 = STUP_IPV_STS_LSTNUM3;
   bf_sts_Ipv.STUP_IPV_STS_LSTNUM4 = STUP_IPV_STS_LSTNUM4;
   bf_sts_Ipv.STUP_IPV_STS_LSTNUM5 = STUP_IPV_STS_LSTNUM5;
   bf_sts_Ipv.STUP_IPV_STS_LSTTYP1 = STUP_IPV_STS_LSTTYP1;
   bf_sts_Ipv.STUP_IPV_STS_LSTTYP2 = STUP_IPV_STS_LSTTYP2;
   bf_sts_Ipv.STUP_IPV_STS_LSTTYP3 = STUP_IPV_STS_LSTTYP3;
   bf_sts_Ipv.STUP_IPV_STS_LSTTYP4 = STUP_IPV_STS_LSTTYP4;
   bf_sts_Ipv.STUP_IPV_STS_LSTTYP5 = STUP_IPV_STS_LSTTYP5;
   bf_sts_Ipv.STUP_IPV_STS_LSTSIZ = STUP_IPV_STS_LSTSIZ;
   bf_sts_Ipv.STUP_IPV_STS_LSTOFS = STUP_IPV_STS_LSTOFS;
   bf_sts_Ipv.STUP_IPV_STS_ATRTIME = STUP_IPV_STS_ATRTIME;
   bf_sts_Ipv.STUP_IPV_STS_ATRTRK = STUP_IPV_STS_ATRTRK;
   bf_sts_Ipv.STUP_IPV_STS_ALPHA = STUP_IPV_STS_ALPHA;
   bf_sts_Ipv.STUP_IPV_STS_WIND = STUP_IPV_STS_WIND;
   bf_sts_Ipv.STUP_IPV_STS_FULL = STUP_IPV_STS_FULL;
   bf_sts_Ipv.STUP_IPV_STS_MIDL = STUP_IPV_STS_MIDL;
   bf_sts_Ipv.STUP_IPV_STR_BTNPLYLST = STUP_IPV_STR_BTNPLYLST;
   bf_sts_Ipv.STUP_IPV_STR_BTNPLYLST1 = STUP_IPV_STR_BTNPLYLST1;
   bf_sts_Ipv.STUP_IPV_STR_BTNPLYLST2 = STUP_IPV_STR_BTNPLYLST2;
   bf_sts_Ipv.STUP_IPV_STR_BTNPODCAST = STUP_IPV_STR_BTNPODCAST;
   bf_sts_Ipv.STUP_IPV_STR_BTNPODCAST1 = STUP_IPV_STR_BTNPODCAST1;
   bf_sts_Ipv.STUP_IPV_STR_BTNPODCAST2 = STUP_IPV_STR_BTNPODCAST2;
   bf_sts_Ipv.STUP_IPV_STR_BTNTVSHOW = STUP_IPV_STR_BTNTVSHOW;
   bf_sts_Ipv.STUP_IPV_STR_BTNTVSHOW1 = STUP_IPV_STR_BTNTVSHOW1;
   bf_sts_Ipv.STUP_IPV_STR_BTNTVSHOW2 = STUP_IPV_STR_BTNTVSHOW2;
   bf_sts_Ipv.STUP_IPV_STR_BTNMSCVDO = STUP_IPV_STR_BTNMSCVDO;
   bf_sts_Ipv.STUP_IPV_STR_BTNMSCVDO1 = STUP_IPV_STR_BTNMSCVDO1;
   bf_sts_Ipv.STUP_IPV_STR_BTNMSCVDO2 = STUP_IPV_STR_BTNMSCVDO2;
   bf_sts_Ipv.STUP_IPV_STR_BTNOTHER = STUP_IPV_STR_BTNOTHER;
   bf_sts_Ipv.STUP_IPV_STR_BTNOTHER1 = STUP_IPV_STR_BTNOTHER1;
   bf_sts_Ipv.STUP_IPV_STR_BTNOTHER2 = STUP_IPV_STR_BTNOTHER2;
   bf_sts_Ipv.STUP_IPV_STR_BTNSEARCH = STUP_IPV_STR_BTNSEARCH;
   bf_sts_Ipv.STUP_IPV_STR_BTNMUSIC = STUP_IPV_STR_BTNMUSIC;
   bf_sts_Ipv.STUP_IPV_STR_BTNSETTING = STUP_IPV_STR_BTNSETTING;
   bf_sts_Ipv.STUP_IPV_STR_PAUSE = STUP_IPV_STR_PAUSE;
   if(nCurrentMode == N_MODE_IPV)
   {
      fc_com_IpvUpdSts();
   }
}
function objEventStsUpdIpvSet1Hdlr(STUP_IPVSET1_BTN_ASPECT, STUP_IPVSET1_BTN_BACK, STUP_IPVSET1_STR_BTNASPECT, STUP_IPVSET1_STR_TTLBAS)
{
   bf_sts_IpvSet1.STUP_IPVSET1_BTN_ASPECT = STUP_IPVSET1_BTN_ASPECT;
   bf_sts_IpvSet1.STUP_IPVSET1_BTN_BACK = STUP_IPVSET1_BTN_BACK;
   bf_sts_IpvSet1.STUP_IPVSET1_STR_BTNASPECT = STUP_IPVSET1_STR_BTNASPECT;
   bf_sts_IpvSet1.STUP_IPVSET1_STR_TTLBAS = STUP_IPVSET1_STR_TTLBAS;
   if(nCurrentMode == N_MODE_SETIPV1)
   {
      fc_com_IpvSet1UpdSts();
   }
}
function objEventStsUpdIpvSet2Hdlr(STUP_IPVSET2_BTN_NORMAL, STUP_IPVSET2_BTN_WIDE1, STUP_IPVSET2_BTN_WIDE2, STUP_IPVSET2_BTN_BACK, STUP_IPVSET2_STR_BTNNORMAL, STUP_IPVSET2_STR_BTNWIDE1, STUP_IPVSET2_STR_BTNWIDE2, STUP_IPVSET2_STR_TTLBAS)
{
   bf_sts_IpvSet2.STUP_IPVSET2_BTN_NORMAL = STUP_IPVSET2_BTN_NORMAL;
   bf_sts_IpvSet2.STUP_IPVSET2_BTN_WIDE1 = STUP_IPVSET2_BTN_WIDE1;
   bf_sts_IpvSet2.STUP_IPVSET2_BTN_WIDE2 = STUP_IPVSET2_BTN_WIDE2;
   bf_sts_IpvSet2.STUP_IPVSET2_BTN_BACK = STUP_IPVSET2_BTN_BACK;
   bf_sts_IpvSet2.STUP_IPVSET2_STR_BTNNORMAL = STUP_IPVSET2_STR_BTNNORMAL;
   bf_sts_IpvSet2.STUP_IPVSET2_STR_BTNWIDE1 = STUP_IPVSET2_STR_BTNWIDE1;
   bf_sts_IpvSet2.STUP_IPVSET2_STR_BTNWIDE2 = STUP_IPVSET2_STR_BTNWIDE2;
   bf_sts_IpvSet2.STUP_IPVSET2_STR_TTLBAS = STUP_IPVSET2_STR_TTLBAS;
   if(nCurrentMode == N_MODE_SETIPV2)
   {
      fc_com_IpvSet2UpdSts();
   }
}
function objEventStsUpdUsbHdlr(STUP_USB_BTN_TRKUP, STUP_USB_BTN_TRKDN, STUP_USB_BTN_FLDUP, STUP_USB_BTN_FLDDN, STUP_USB_BTN_LSTUP, STUP_USB_BTN_LSTDN, STUP_USB_BTN_LSTSEL1, STUP_USB_BTN_LSTSEL2, STUP_USB_BTN_LSTSEL3, STUP_USB_BTN_LSTSEL4, STUP_USB_BTN_LSTSEL5, STUP_USB_BTN_LSTSEL6, STUP_USB_BTN_SEARCH, STUP_USB_BTN_VIDEO, STUP_USB_BTN_SETTING, STUP_USB_BTN_ABMSCR, STUP_USB_BTN_TTLSCR, STUP_USB_BTN_ARTSCR, STUP_USB_BTN_BACK, STUP_USB_STS_TRKNUM, STUP_USB_STS_TRKCNT, STUP_USB_STS_PLYHOUR, STUP_USB_STS_PLYMIN, STUP_USB_STS_PLYSEC, STUP_USB_STS_ALLHOUR, STUP_USB_STS_ALLMIN, STUP_USB_STS_ALLSEC, STUP_USB_STS_FILTXT, STUP_USB_STS_FLDTXT, STUP_USB_STS_ABMTXT, STUP_USB_STS_TTLTXT, STUP_USB_STS_ARTTXT, STUP_USB_STS_LSTTTL1, STUP_USB_STS_LSTTTL2, STUP_USB_STS_LSTTTL3, STUP_USB_STS_LSTTTL4, STUP_USB_STS_LSTTTL5, STUP_USB_STS_LSTTTL6, STUP_USB_STS_LSTNUM1, STUP_USB_STS_LSTNUM2, STUP_USB_STS_LSTNUM3, STUP_USB_STS_LSTNUM4, STUP_USB_STS_LSTNUM5, STUP_USB_STS_LSTNUM6, STUP_USB_STS_LSTTYP1, STUP_USB_STS_LSTTYP2, STUP_USB_STS_LSTTYP3, STUP_USB_STS_LSTTYP4, STUP_USB_STS_LSTTYP5, STUP_USB_STS_LSTTYP6, STUP_USB_STS_LSTSIZ, STUP_USB_STS_LSTOFS, STUP_USB_STS_RPT, STUP_USB_STS_RAND, STUP_USB_STS_ATRTIME, STUP_USB_STS_ATRTRK, STUP_USB_STS_ABMART, STUP_USB_STS_ABMWID, STUP_USB_STS_ABMHGT, STUP_USB_STS_FILTYP, STUP_USB_STR_BTNSEARCH, STUP_USB_STR_BTNVIDEO, STUP_USB_STR_BTNSETTING, STUP_USB_STR_DSPFLD, STUP_USB_STR_PAUSE)
{
   bf_sts_Usb.STUP_USB_BTN_TRKUP = STUP_USB_BTN_TRKUP;
   bf_sts_Usb.STUP_USB_BTN_TRKDN = STUP_USB_BTN_TRKDN;
   bf_sts_Usb.STUP_USB_BTN_FLDUP = STUP_USB_BTN_FLDUP;
   bf_sts_Usb.STUP_USB_BTN_FLDDN = STUP_USB_BTN_FLDDN;
   bf_sts_Usb.STUP_USB_BTN_LSTUP = STUP_USB_BTN_LSTUP;
   bf_sts_Usb.STUP_USB_BTN_LSTDN = STUP_USB_BTN_LSTDN;
   bf_sts_Usb.STUP_USB_BTN_LSTSEL1 = STUP_USB_BTN_LSTSEL1;
   bf_sts_Usb.STUP_USB_BTN_LSTSEL2 = STUP_USB_BTN_LSTSEL2;
   bf_sts_Usb.STUP_USB_BTN_LSTSEL3 = STUP_USB_BTN_LSTSEL3;
   bf_sts_Usb.STUP_USB_BTN_LSTSEL4 = STUP_USB_BTN_LSTSEL4;
   bf_sts_Usb.STUP_USB_BTN_LSTSEL5 = STUP_USB_BTN_LSTSEL5;
   bf_sts_Usb.STUP_USB_BTN_LSTSEL6 = STUP_USB_BTN_LSTSEL6;
   bf_sts_Usb.STUP_USB_BTN_SEARCH = STUP_USB_BTN_SEARCH;
   bf_sts_Usb.STUP_USB_BTN_VIDEO = STUP_USB_BTN_VIDEO;
   bf_sts_Usb.STUP_USB_BTN_SETTING = STUP_USB_BTN_SETTING;
   bf_sts_Usb.STUP_USB_BTN_ABMSCR = STUP_USB_BTN_ABMSCR;
   bf_sts_Usb.STUP_USB_BTN_TTLSCR = STUP_USB_BTN_TTLSCR;
   bf_sts_Usb.STUP_USB_BTN_ARTSCR = STUP_USB_BTN_ARTSCR;
   bf_sts_Usb.STUP_USB_BTN_BACK = STUP_USB_BTN_BACK;
   bf_sts_Usb.STUP_USB_STS_TRKNUM = STUP_USB_STS_TRKNUM;
   bf_sts_Usb.STUP_USB_STS_TRKCNT = STUP_USB_STS_TRKCNT;
   bf_sts_Usb.STUP_USB_STS_PLYHOUR = STUP_USB_STS_PLYHOUR;
   bf_sts_Usb.STUP_USB_STS_PLYMIN = STUP_USB_STS_PLYMIN;
   bf_sts_Usb.STUP_USB_STS_PLYSEC = STUP_USB_STS_PLYSEC;
   bf_sts_Usb.STUP_USB_STS_ALLHOUR = STUP_USB_STS_ALLHOUR;
   bf_sts_Usb.STUP_USB_STS_ALLMIN = STUP_USB_STS_ALLMIN;
   bf_sts_Usb.STUP_USB_STS_ALLSEC = STUP_USB_STS_ALLSEC;
   bf_sts_Usb.STUP_USB_STS_FILTXT = STUP_USB_STS_FILTXT;
   bf_sts_Usb.STUP_USB_STS_FLDTXT = STUP_USB_STS_FLDTXT;
   bf_sts_Usb.STUP_USB_STS_ABMTXT = STUP_USB_STS_ABMTXT;
   bf_sts_Usb.STUP_USB_STS_TTLTXT = STUP_USB_STS_TTLTXT;
   bf_sts_Usb.STUP_USB_STS_ARTTXT = STUP_USB_STS_ARTTXT;
   bf_sts_Usb.STUP_USB_STS_LSTTTL1 = STUP_USB_STS_LSTTTL1;
   bf_sts_Usb.STUP_USB_STS_LSTTTL2 = STUP_USB_STS_LSTTTL2;
   bf_sts_Usb.STUP_USB_STS_LSTTTL3 = STUP_USB_STS_LSTTTL3;
   bf_sts_Usb.STUP_USB_STS_LSTTTL4 = STUP_USB_STS_LSTTTL4;
   bf_sts_Usb.STUP_USB_STS_LSTTTL5 = STUP_USB_STS_LSTTTL5;
   bf_sts_Usb.STUP_USB_STS_LSTTTL6 = STUP_USB_STS_LSTTTL6;
   bf_sts_Usb.STUP_USB_STS_LSTNUM1 = STUP_USB_STS_LSTNUM1;
   bf_sts_Usb.STUP_USB_STS_LSTNUM2 = STUP_USB_STS_LSTNUM2;
   bf_sts_Usb.STUP_USB_STS_LSTNUM3 = STUP_USB_STS_LSTNUM3;
   bf_sts_Usb.STUP_USB_STS_LSTNUM4 = STUP_USB_STS_LSTNUM4;
   bf_sts_Usb.STUP_USB_STS_LSTNUM5 = STUP_USB_STS_LSTNUM5;
   bf_sts_Usb.STUP_USB_STS_LSTNUM6 = STUP_USB_STS_LSTNUM6;
   bf_sts_Usb.STUP_USB_STS_LSTTYP1 = STUP_USB_STS_LSTTYP1;
   bf_sts_Usb.STUP_USB_STS_LSTTYP2 = STUP_USB_STS_LSTTYP2;
   bf_sts_Usb.STUP_USB_STS_LSTTYP3 = STUP_USB_STS_LSTTYP3;
   bf_sts_Usb.STUP_USB_STS_LSTTYP4 = STUP_USB_STS_LSTTYP4;
   bf_sts_Usb.STUP_USB_STS_LSTTYP5 = STUP_USB_STS_LSTTYP5;
   bf_sts_Usb.STUP_USB_STS_LSTTYP6 = STUP_USB_STS_LSTTYP6;
   bf_sts_Usb.STUP_USB_STS_LSTSIZ = STUP_USB_STS_LSTSIZ;
   bf_sts_Usb.STUP_USB_STS_LSTOFS = STUP_USB_STS_LSTOFS;
   bf_sts_Usb.STUP_USB_STS_RPT = STUP_USB_STS_RPT;
   bf_sts_Usb.STUP_USB_STS_RAND = STUP_USB_STS_RAND;
   bf_sts_Usb.STUP_USB_STS_ATRTIME = STUP_USB_STS_ATRTIME;
   bf_sts_Usb.STUP_USB_STS_ATRTRK = STUP_USB_STS_ATRTRK;
   bf_sts_Usb.STUP_USB_STS_ABMART = STUP_USB_STS_ABMART;
   bf_sts_Usb.STUP_USB_STS_ABMWID = STUP_USB_STS_ABMWID;
   bf_sts_Usb.STUP_USB_STS_ABMHGT = STUP_USB_STS_ABMHGT;
   bf_sts_Usb.STUP_USB_STS_FILTYP = STUP_USB_STS_FILTYP;
   bf_sts_Usb.STUP_USB_STR_BTNSEARCH = STUP_USB_STR_BTNSEARCH;
   bf_sts_Usb.STUP_USB_STR_BTNVIDEO = STUP_USB_STR_BTNVIDEO;
   bf_sts_Usb.STUP_USB_STR_BTNSETTING = STUP_USB_STR_BTNSETTING;
   bf_sts_Usb.STUP_USB_STR_DSPFLD = STUP_USB_STR_DSPFLD;
   bf_sts_Usb.STUP_USB_STR_PAUSE = STUP_USB_STR_PAUSE;
   scrFlag = bf_sts_Usb.STUP_USB_STS_TRKNUM + bf_sts_Usb.STUP_USB_STS_ABMTXT + bf_sts_Usb.STUP_USB_STS_TTLTXT + bf_sts_Usb.STUP_USB_STS_ARTTXT + "Usb";
   scrrTxt[0] = bf_sts_Usb.STUP_USB_STS_ABMTXT;
   scrrTxt[1] = bf_sts_Usb.STUP_USB_STS_TTLTXT;
   scrrTxt[2] = bf_sts_Usb.STUP_USB_STS_ARTTXT;
   if(lastscrflg != scrFlag && _root.Usb_All_Mc.cd_text != null)
   {
      _root.Usb_All_Mc.cd_text.text = bf_sts_Usb.STUP_USB_STS_ABMTXT;
      _root.Usb_All_Mc.track_text.text = bf_sts_Usb.STUP_USB_STS_TTLTXT;
      _root.Usb_All_Mc.artist_text.text = bf_sts_Usb.STUP_USB_STS_ARTTXT;
      fc_com_getTxtLen();
      lastscrflg = scrFlag;
   }
   if(nCurrentMode == N_MODE_USB)
   {
      fc_com_UsbUpdSts();
   }
}
function objEventStsUpdUsbSetHdlr(STUP_USBSET_BTN_RPTFLD, STUP_USBSET_BTN_RPTFIL, STUP_USBSET_BTN_RPTOFF, STUP_USBSET_BTN_RANDALL, STUP_USBSET_BTN_RANDFLD, STUP_USBSET_BTN_RANDOFF, STUP_USBSET_BTN_BACK, STUP_USBSET_STR_BTNRPTFLD, STUP_USBSET_STR_BTNRPTFIL, STUP_USBSET_STR_BTNRPTOFF, STUP_USBSET_STR_BTNRANDALL, STUP_USBSET_STR_BTNRANDFLD, STUP_USBSET_STR_BTNRANDOFF, STUP_USBSET_STR_TTLBAS, STUP_USBSET_STR_DSPRPT, STUP_USBSET_STR_DSPRAND)
{
   bf_sts_UsbSet.STUP_USBSET_BTN_RPTFLD = STUP_USBSET_BTN_RPTFLD;
   bf_sts_UsbSet.STUP_USBSET_BTN_RPTFIL = STUP_USBSET_BTN_RPTFIL;
   bf_sts_UsbSet.STUP_USBSET_BTN_RPTOFF = STUP_USBSET_BTN_RPTOFF;
   bf_sts_UsbSet.STUP_USBSET_BTN_RANDALL = STUP_USBSET_BTN_RANDALL;
   bf_sts_UsbSet.STUP_USBSET_BTN_RANDFLD = STUP_USBSET_BTN_RANDFLD;
   bf_sts_UsbSet.STUP_USBSET_BTN_RANDOFF = STUP_USBSET_BTN_RANDOFF;
   bf_sts_UsbSet.STUP_USBSET_BTN_BACK = STUP_USBSET_BTN_BACK;
   bf_sts_UsbSet.STUP_USBSET_STR_BTNRPTFLD = STUP_USBSET_STR_BTNRPTFLD;
   bf_sts_UsbSet.STUP_USBSET_STR_BTNRPTFIL = STUP_USBSET_STR_BTNRPTFIL;
   bf_sts_UsbSet.STUP_USBSET_STR_BTNRPTOFF = STUP_USBSET_STR_BTNRPTOFF;
   bf_sts_UsbSet.STUP_USBSET_STR_BTNRANDALL = STUP_USBSET_STR_BTNRANDALL;
   bf_sts_UsbSet.STUP_USBSET_STR_BTNRANDFLD = STUP_USBSET_STR_BTNRANDFLD;
   bf_sts_UsbSet.STUP_USBSET_STR_BTNRANDOFF = STUP_USBSET_STR_BTNRANDOFF;
   bf_sts_UsbSet.STUP_USBSET_STR_TTLBAS = STUP_USBSET_STR_TTLBAS;
   bf_sts_UsbSet.STUP_USBSET_STR_DSPRPT = STUP_USBSET_STR_DSPRPT;
   bf_sts_UsbSet.STUP_USBSET_STR_DSPRAND = STUP_USBSET_STR_DSPRAND;
   if(nCurrentMode == N_MODE_SETUSB)
   {
      fc_com_UsbSetUpdSts();
   }
}
function objEventStsUpdUsvHdlr(STUP_USV_BTN_TRKUP, STUP_USV_BTN_TRKDN, STUP_USV_BTN_FLDUP, STUP_USV_BTN_FLDDN, STUP_USV_BTN_LSTUP, STUP_USV_BTN_LSTDN, STUP_USV_BTN_LSTSEL1, STUP_USV_BTN_LSTSEL2, STUP_USV_BTN_LSTSEL3, STUP_USV_BTN_LSTSEL4, STUP_USV_BTN_LSTSEL5, STUP_USV_BTN_LSTSEL6, STUP_USV_BTN_PLAY, STUP_USV_BTN_STOP, STUP_USV_BTN_SEARCH, STUP_USV_BTN_MUSIC, STUP_USV_BTN_SETTING, STUP_USV_BTN_BACK, STUP_USV_STS_TRKNUM, STUP_USV_STS_TRKCNT, STUP_USV_STS_PLYHOUR, STUP_USV_STS_PLYMIN, STUP_USV_STS_PLYSEC, STUP_USV_STS_ALLHOUR, STUP_USV_STS_ALLMIN, STUP_USV_STS_ALLSEC, STUP_USV_STS_FILTXT, STUP_USV_STS_FLDTXT, STUP_USV_STS_LSTTTL1, STUP_USV_STS_LSTTTL2, STUP_USV_STS_LSTTTL3, STUP_USV_STS_LSTTTL4, STUP_USV_STS_LSTTTL5, STUP_USV_STS_LSTTTL6, STUP_USV_STS_LSTNUM1, STUP_USV_STS_LSTNUM2, STUP_USV_STS_LSTNUM3, STUP_USV_STS_LSTNUM4, STUP_USV_STS_LSTNUM5, STUP_USV_STS_LSTNUM6, STUP_USV_STS_LSTTYP1, STUP_USV_STS_LSTTYP2, STUP_USV_STS_LSTTYP3, STUP_USV_STS_LSTTYP4, STUP_USV_STS_LSTTYP5, STUP_USV_STS_LSTTYP6, STUP_USV_STS_LSTSIZ, STUP_USV_STS_LSTOFS, STUP_USV_STS_RPT, STUP_USV_STS_RAND, STUP_USV_STS_PLAY, STUP_USV_STS_ATRTIME, STUP_USV_STS_ATRTRK, STUP_USV_STS_WIND, STUP_USV_STS_FULL, STUP_USV_STS_MIDL, STUP_USV_STR_BTNSEARCH, STUP_USV_STR_BTNMUSIC, STUP_USV_STR_BTNSETTING, STUP_USV_STR_DSPFLD, STUP_USV_STR_PAUSE)
{
   bf_sts_Usv.STUP_USV_BTN_TRKUP = STUP_USV_BTN_TRKUP;
   bf_sts_Usv.STUP_USV_BTN_TRKDN = STUP_USV_BTN_TRKDN;
   bf_sts_Usv.STUP_USV_BTN_FLDUP = STUP_USV_BTN_FLDUP;
   bf_sts_Usv.STUP_USV_BTN_FLDDN = STUP_USV_BTN_FLDDN;
   bf_sts_Usv.STUP_USV_BTN_LSTUP = STUP_USV_BTN_LSTUP;
   bf_sts_Usv.STUP_USV_BTN_LSTDN = STUP_USV_BTN_LSTDN;
   bf_sts_Usv.STUP_USV_BTN_LSTSEL1 = STUP_USV_BTN_LSTSEL1;
   bf_sts_Usv.STUP_USV_BTN_LSTSEL2 = STUP_USV_BTN_LSTSEL2;
   bf_sts_Usv.STUP_USV_BTN_LSTSEL3 = STUP_USV_BTN_LSTSEL3;
   bf_sts_Usv.STUP_USV_BTN_LSTSEL4 = STUP_USV_BTN_LSTSEL4;
   bf_sts_Usv.STUP_USV_BTN_LSTSEL5 = STUP_USV_BTN_LSTSEL5;
   bf_sts_Usv.STUP_USV_BTN_LSTSEL6 = STUP_USV_BTN_LSTSEL6;
   bf_sts_Usv.STUP_USV_BTN_PLAY = STUP_USV_BTN_PLAY;
   bf_sts_Usv.STUP_USV_BTN_STOP = STUP_USV_BTN_STOP;
   bf_sts_Usv.STUP_USV_BTN_SEARCH = STUP_USV_BTN_SEARCH;
   bf_sts_Usv.STUP_USV_BTN_MUSIC = STUP_USV_BTN_MUSIC;
   bf_sts_Usv.STUP_USV_BTN_SETTING = STUP_USV_BTN_SETTING;
   bf_sts_Usv.STUP_USV_BTN_BACK = STUP_USV_BTN_BACK;
   bf_sts_Usv.STUP_USV_STS_TRKNUM = STUP_USV_STS_TRKNUM;
   bf_sts_Usv.STUP_USV_STS_TRKCNT = STUP_USV_STS_TRKCNT;
   bf_sts_Usv.STUP_USV_STS_PLYHOUR = STUP_USV_STS_PLYHOUR;
   bf_sts_Usv.STUP_USV_STS_PLYMIN = STUP_USV_STS_PLYMIN;
   bf_sts_Usv.STUP_USV_STS_PLYSEC = STUP_USV_STS_PLYSEC;
   bf_sts_Usv.STUP_USV_STS_ALLHOUR = STUP_USV_STS_ALLHOUR;
   bf_sts_Usv.STUP_USV_STS_ALLMIN = STUP_USV_STS_ALLMIN;
   bf_sts_Usv.STUP_USV_STS_ALLSEC = STUP_USV_STS_ALLSEC;
   bf_sts_Usv.STUP_USV_STS_FILTXT = STUP_USV_STS_FILTXT;
   bf_sts_Usv.STUP_USV_STS_FLDTXT = STUP_USV_STS_FLDTXT;
   bf_sts_Usv.STUP_USV_STS_LSTTTL1 = STUP_USV_STS_LSTTTL1;
   bf_sts_Usv.STUP_USV_STS_LSTTTL2 = STUP_USV_STS_LSTTTL2;
   bf_sts_Usv.STUP_USV_STS_LSTTTL3 = STUP_USV_STS_LSTTTL3;
   bf_sts_Usv.STUP_USV_STS_LSTTTL4 = STUP_USV_STS_LSTTTL4;
   bf_sts_Usv.STUP_USV_STS_LSTTTL5 = STUP_USV_STS_LSTTTL5;
   bf_sts_Usv.STUP_USV_STS_LSTTTL6 = STUP_USV_STS_LSTTTL6;
   bf_sts_Usv.STUP_USV_STS_LSTNUM1 = STUP_USV_STS_LSTNUM1;
   bf_sts_Usv.STUP_USV_STS_LSTNUM2 = STUP_USV_STS_LSTNUM2;
   bf_sts_Usv.STUP_USV_STS_LSTNUM3 = STUP_USV_STS_LSTNUM3;
   bf_sts_Usv.STUP_USV_STS_LSTNUM4 = STUP_USV_STS_LSTNUM4;
   bf_sts_Usv.STUP_USV_STS_LSTNUM5 = STUP_USV_STS_LSTNUM5;
   bf_sts_Usv.STUP_USV_STS_LSTNUM6 = STUP_USV_STS_LSTNUM6;
   bf_sts_Usv.STUP_USV_STS_LSTTYP1 = STUP_USV_STS_LSTTYP1;
   bf_sts_Usv.STUP_USV_STS_LSTTYP2 = STUP_USV_STS_LSTTYP2;
   bf_sts_Usv.STUP_USV_STS_LSTTYP3 = STUP_USV_STS_LSTTYP3;
   bf_sts_Usv.STUP_USV_STS_LSTTYP4 = STUP_USV_STS_LSTTYP4;
   bf_sts_Usv.STUP_USV_STS_LSTTYP5 = STUP_USV_STS_LSTTYP5;
   bf_sts_Usv.STUP_USV_STS_LSTTYP6 = STUP_USV_STS_LSTTYP6;
   bf_sts_Usv.STUP_USV_STS_LSTSIZ = STUP_USV_STS_LSTSIZ;
   bf_sts_Usv.STUP_USV_STS_LSTOFS = STUP_USV_STS_LSTOFS;
   bf_sts_Usv.STUP_USV_STS_RPT = STUP_USV_STS_RPT;
   bf_sts_Usv.STUP_USV_STS_RAND = STUP_USV_STS_RAND;
   bf_sts_Usv.STUP_USV_STS_PLAY = STUP_USV_STS_PLAY;
   bf_sts_Usv.STUP_USV_STS_ATRTIME = STUP_USV_STS_ATRTIME;
   bf_sts_Usv.STUP_USV_STS_ATRTRK = STUP_USV_STS_ATRTRK;
   bf_sts_Usv.STUP_USV_STS_WIND = STUP_USV_STS_WIND;
   bf_sts_Usv.STUP_USV_STS_FULL = STUP_USV_STS_FULL;
   bf_sts_Usv.STUP_USV_STS_MIDL = STUP_USV_STS_MIDL;
   bf_sts_Usv.STUP_USV_STR_BTNSEARCH = STUP_USV_STR_BTNSEARCH;
   bf_sts_Usv.STUP_USV_STR_BTNMUSIC = STUP_USV_STR_BTNMUSIC;
   bf_sts_Usv.STUP_USV_STR_BTNSETTING = STUP_USV_STR_BTNSETTING;
   bf_sts_Usv.STUP_USV_STR_DSPFLD = STUP_USV_STR_DSPFLD;
   bf_sts_Usv.STUP_USV_STR_PAUSE = STUP_USV_STR_PAUSE;
   if(nCurrentMode == N_MODE_USV)
   {
      fc_com_UsvUpdSts();
   }
   if(nCurrentMode == N_MODE_USF)
   {
      fc_com_FdsUsvUpdSts();
   }
}
function objEventStsUpdUsvSet1Hdlr(STUP_USVSET1_BTN_RPTFLD, STUP_USVSET1_BTN_RPTFIL, STUP_USVSET1_BTN_RPTOFF, STUP_USVSET1_BTN_RANDALL, STUP_USVSET1_BTN_RANDFLD, STUP_USVSET1_BTN_RANDOFF, STUP_USVSET1_BTN_ASPECT, STUP_USVSET1_BTN_AUDIO, STUP_USVSET1_BTN_SUBTTL, STUP_USVSET1_BTN_BACK, STUP_USVSET1_STR_BTNRPTFLD, STUP_USVSET1_STR_BTNRPTFIL, STUP_USVSET1_STR_BTNRPTOFF, STUP_USVSET1_STR_BTNRANDALL, STUP_USVSET1_STR_BTNRANDFLD, STUP_USVSET1_STR_BTNRANDOFF, STUP_USVSET1_STR_BTNASPECT, STUP_USVSET1_STR_BTNAUDIO, STUP_USVSET1_STR_BTNSUBTTL, STUP_USVSET1_STR_TTLBAS, STUP_USVSET1_STR_DSPRPT, STUP_USVSET1_STR_DSPRAND)
{
   bf_sts_UsvSet1.STUP_USVSET1_BTN_RPTFLD = STUP_USVSET1_BTN_RPTFLD;
   bf_sts_UsvSet1.STUP_USVSET1_BTN_RPTFIL = STUP_USVSET1_BTN_RPTFIL;
   bf_sts_UsvSet1.STUP_USVSET1_BTN_RPTOFF = STUP_USVSET1_BTN_RPTOFF;
   bf_sts_UsvSet1.STUP_USVSET1_BTN_RANDALL = STUP_USVSET1_BTN_RANDALL;
   bf_sts_UsvSet1.STUP_USVSET1_BTN_RANDFLD = STUP_USVSET1_BTN_RANDFLD;
   bf_sts_UsvSet1.STUP_USVSET1_BTN_RANDOFF = STUP_USVSET1_BTN_RANDOFF;
   bf_sts_UsvSet1.STUP_USVSET1_BTN_ASPECT = STUP_USVSET1_BTN_ASPECT;
   bf_sts_UsvSet1.STUP_USVSET1_BTN_AUDIO = STUP_USVSET1_BTN_AUDIO;
   bf_sts_UsvSet1.STUP_USVSET1_BTN_SUBTTL = STUP_USVSET1_BTN_SUBTTL;
   bf_sts_UsvSet1.STUP_USVSET1_BTN_BACK = STUP_USVSET1_BTN_BACK;
   bf_sts_UsvSet1.STUP_USVSET1_STR_BTNRPTFLD = STUP_USVSET1_STR_BTNRPTFLD;
   bf_sts_UsvSet1.STUP_USVSET1_STR_BTNRPTFIL = STUP_USVSET1_STR_BTNRPTFIL;
   bf_sts_UsvSet1.STUP_USVSET1_STR_BTNRPTOFF = STUP_USVSET1_STR_BTNRPTOFF;
   bf_sts_UsvSet1.STUP_USVSET1_STR_BTNRANDALL = STUP_USVSET1_STR_BTNRANDALL;
   bf_sts_UsvSet1.STUP_USVSET1_STR_BTNRANDFLD = STUP_USVSET1_STR_BTNRANDFLD;
   bf_sts_UsvSet1.STUP_USVSET1_STR_BTNRANDOFF = STUP_USVSET1_STR_BTNRANDOFF;
   bf_sts_UsvSet1.STUP_USVSET1_STR_BTNASPECT = STUP_USVSET1_STR_BTNASPECT;
   bf_sts_UsvSet1.STUP_USVSET1_STR_BTNAUDIO = STUP_USVSET1_STR_BTNAUDIO;
   bf_sts_UsvSet1.STUP_USVSET1_STR_BTNSUBTTL = STUP_USVSET1_STR_BTNSUBTTL;
   bf_sts_UsvSet1.STUP_USVSET1_STR_TTLBAS = STUP_USVSET1_STR_TTLBAS;
   bf_sts_UsvSet1.STUP_USVSET1_STR_DSPRPT = STUP_USVSET1_STR_DSPRPT;
   bf_sts_UsvSet1.STUP_USVSET1_STR_DSPRAND = STUP_USVSET1_STR_DSPRAND;
   if(nCurrentMode == N_MODE_SETUSV1)
   {
      fc_com_UsvSet1UpdSts();
   }
}
function objEventStsUpdUsvSet2Hdlr(STUP_USVSET2_BTN_NORMAL, STUP_USVSET2_BTN_WIDE1, STUP_USVSET2_BTN_WIDE2, STUP_USVSET2_BTN_BACK, STUP_USVSET2_STR_BTNNORMAL, STUP_USVSET2_STR_BTNWIDE1, STUP_USVSET2_STR_BTNWIDE2, STUP_USVSET2_STR_TTLBAS)
{
   bf_sts_UsvSet2.STUP_USVSET2_BTN_NORMAL = STUP_USVSET2_BTN_NORMAL;
   bf_sts_UsvSet2.STUP_USVSET2_BTN_WIDE1 = STUP_USVSET2_BTN_WIDE1;
   bf_sts_UsvSet2.STUP_USVSET2_BTN_WIDE2 = STUP_USVSET2_BTN_WIDE2;
   bf_sts_UsvSet2.STUP_USVSET2_BTN_BACK = STUP_USVSET2_BTN_BACK;
   bf_sts_UsvSet2.STUP_USVSET2_STR_BTNNORMAL = STUP_USVSET2_STR_BTNNORMAL;
   bf_sts_UsvSet2.STUP_USVSET2_STR_BTNWIDE1 = STUP_USVSET2_STR_BTNWIDE1;
   bf_sts_UsvSet2.STUP_USVSET2_STR_BTNWIDE2 = STUP_USVSET2_STR_BTNWIDE2;
   bf_sts_UsvSet2.STUP_USVSET2_STR_TTLBAS = STUP_USVSET2_STR_TTLBAS;
   if(nCurrentMode == N_MODE_SETUSV2)
   {
      fc_com_UsvSet2UpdSts();
   }
}
function objEventStsUpdUsvSet3Hdlr(STUP_USVSET3_BTN_CHGAUD, STUP_USVSET3_BTN_BACK, STUP_USVSET3_STS_LNG, STUP_USVSET3_STS_NUM, STUP_USVSET3_STS_TYP, STUP_USVSET3_STS_WIND, STUP_USVSET3_STR_BTNCHGAUD, STUP_USVSET3_STR_TTLBAS)
{
   bf_sts_UsvSet3.STUP_USVSET3_BTN_CHGAUD = STUP_USVSET3_BTN_CHGAUD;
   bf_sts_UsvSet3.STUP_USVSET3_BTN_BACK = STUP_USVSET3_BTN_BACK;
   bf_sts_UsvSet3.STUP_USVSET3_STS_LNG = STUP_USVSET3_STS_LNG;
   bf_sts_UsvSet3.STUP_USVSET3_STS_NUM = STUP_USVSET3_STS_NUM;
   bf_sts_UsvSet3.STUP_USVSET3_STS_TYP = STUP_USVSET3_STS_TYP;
   bf_sts_UsvSet3.STUP_USVSET3_STS_WIND = STUP_USVSET3_STS_WIND;
   bf_sts_UsvSet3.STUP_USVSET3_STR_BTNCHGAUD = STUP_USVSET3_STR_BTNCHGAUD;
   bf_sts_UsvSet3.STUP_USVSET3_STR_TTLBAS = STUP_USVSET3_STR_TTLBAS;
   if(nCurrentMode == N_MODE_SETUSV3)
   {
      fc_com_UsvSet3UpdSts();
   }
}
function objEventStsUpdUsvSet4Hdlr(STUP_USVSET4_BTN_CHGSUB, STUP_USVSET4_BTN_SUBOFF, STUP_USVSET4_BTN_BACK, STUP_USVSET4_STS_LNG, STUP_USVSET4_STS_NUM, STUP_USVSET4_STS_WIND, STUP_USVSET4_STR_BTNCHGSUB, STUP_USVSET4_STR_BTNSUBOFF, STUP_USVSET4_STR_TTLBAS)
{
   bf_sts_UsvSet4.STUP_USVSET4_BTN_CHGSUB = STUP_USVSET4_BTN_CHGSUB;
   bf_sts_UsvSet4.STUP_USVSET4_BTN_SUBOFF = STUP_USVSET4_BTN_SUBOFF;
   bf_sts_UsvSet4.STUP_USVSET4_BTN_BACK = STUP_USVSET4_BTN_BACK;
   bf_sts_UsvSet4.STUP_USVSET4_STS_LNG = STUP_USVSET4_STS_LNG;
   bf_sts_UsvSet4.STUP_USVSET4_STS_NUM = STUP_USVSET4_STS_NUM;
   bf_sts_UsvSet4.STUP_USVSET4_STS_WIND = STUP_USVSET4_STS_WIND;
   bf_sts_UsvSet4.STUP_USVSET4_STR_BTNCHGSUB = STUP_USVSET4_STR_BTNCHGSUB;
   bf_sts_UsvSet4.STUP_USVSET4_STR_BTNSUBOFF = STUP_USVSET4_STR_BTNSUBOFF;
   bf_sts_UsvSet4.STUP_USVSET4_STR_TTLBAS = STUP_USVSET4_STR_TTLBAS;
   if(nCurrentMode == N_MODE_SETUSV4)
   {
      fc_com_UsvSet4UpdSts();
   }
}
function objEventStsUpdVtrHdlr(STUP_VTR_BTN_SETTING, STUP_VTR_STS_WIND, STUP_VTR_STS_FULL, STUP_VTR_STR_BTNSETTING)
{
   bf_sts_Vtr.STUP_VTR_BTN_SETTING = STUP_VTR_BTN_SETTING;
   bf_sts_Vtr.STUP_VTR_STS_WIND = STUP_VTR_STS_WIND;
   bf_sts_Vtr.STUP_VTR_STS_FULL = STUP_VTR_STS_FULL;
   bf_sts_Vtr.STUP_VTR_STR_BTNSETTING = STUP_VTR_STR_BTNSETTING;
   if(nCurrentMode == N_MODE_VTR)
   {
      fc_com_VtrUpdSts();
   }
   if(nCurrentMode == N_MODE_VTF)
   {
      fc_com_FdsVtrUpdSts();
   }
}
function objEventStsUpdVtrSet1Hdlr(STUP_VTRSET1_BTN_ASPECT, STUP_VTRSET1_BTN_BACK, STUP_VTRSET1_STR_BTNASPECT, STUP_VTRSET1_STR_TTLBAS)
{
   bf_sts_VtrSet1.STUP_VTRSET1_BTN_ASPECT = STUP_VTRSET1_BTN_ASPECT;
   bf_sts_VtrSet1.STUP_VTRSET1_BTN_BACK = STUP_VTRSET1_BTN_BACK;
   bf_sts_VtrSet1.STUP_VTRSET1_STR_BTNASPECT = STUP_VTRSET1_STR_BTNASPECT;
   bf_sts_VtrSet1.STUP_VTRSET1_STR_TTLBAS = STUP_VTRSET1_STR_TTLBAS;
   if(nCurrentMode == N_MODE_SETVTR1)
   {
      fc_com_VtrSet1UpdSts();
   }
}
function objEventStsUpdVtrSet2Hdlr(STUP_VTRSET2_BTN_NORMAL, STUP_VTRSET2_BTN_WIDE1, STUP_VTRSET2_BTN_WIDE2, STUP_VTRSET2_BTN_BACK, STUP_VTRSET2_STR_BTNNORMAL, STUP_VTRSET2_STR_BTNWIDE1, STUP_VTRSET2_STR_BTNWIDE2, STUP_VTRSET2_STR_TTLBAS)
{
   bf_sts_VtrSet2.STUP_VTRSET2_BTN_NORMAL = STUP_VTRSET2_BTN_NORMAL;
   bf_sts_VtrSet2.STUP_VTRSET2_BTN_WIDE1 = STUP_VTRSET2_BTN_WIDE1;
   bf_sts_VtrSet2.STUP_VTRSET2_BTN_WIDE2 = STUP_VTRSET2_BTN_WIDE2;
   bf_sts_VtrSet2.STUP_VTRSET2_BTN_BACK = STUP_VTRSET2_BTN_BACK;
   bf_sts_VtrSet2.STUP_VTRSET2_STR_BTNNORMAL = STUP_VTRSET2_STR_BTNNORMAL;
   bf_sts_VtrSet2.STUP_VTRSET2_STR_BTNWIDE1 = STUP_VTRSET2_STR_BTNWIDE1;
   bf_sts_VtrSet2.STUP_VTRSET2_STR_BTNWIDE2 = STUP_VTRSET2_STR_BTNWIDE2;
   bf_sts_VtrSet2.STUP_VTRSET2_STR_TTLBAS = STUP_VTRSET2_STR_TTLBAS;
   if(nCurrentMode == N_MODE_SETVTR2)
   {
      fc_com_VtrSet2UpdSts();
   }
}
function objEventStsUpdAuxHdlr(STUP_AUX_STR_DSPCON)
{
   bf_sts_Aux.STUP_AUX_STR_DSPCON = STUP_AUX_STR_DSPCON;
   if(nCurrentMode == N_MODE_AUX)
   {
      fc_com_AuxUpdSts();
   }
}
function objEventStsUpdOffHdlr(STUP_OFF_STR_TTLBAS1, STUP_OFF_STR_TTLBAS2, STUP_OFF_STR_OSTTL)
{
   bf_sts_Off.STUP_OFF_STR_TTLBAS1 = STUP_OFF_STR_TTLBAS1;
   bf_sts_Off.STUP_OFF_STR_TTLBAS2 = STUP_OFF_STR_TTLBAS2;
   bf_sts_Off.STUP_OFF_STR_OSTTL = STUP_OFF_STR_OSTTL;
   if(nCurrentMode == N_MODE_AUOFF)
   {
      fc_com_OffUpdSts();
   }
}
function objEventStsUpdSatHdlr(STUP_XM_BTN_CHUP, STUP_XM_BTN_CHDN, STUP_XM_BTN_ABMSCR, STUP_XM_BTN_TTLSCR, STUP_XM_BTN_ARTSCR, STUP_XM_BTN_CONSCR, STUP_XM_BTN_PCH, STUP_XM_BTN_CH, STUP_XM_BTN_DIR, STUP_XM_BTN_CAT, STUP_XM_BTN_LST1, STUP_XM_BTN_LST2, STUP_XM_BTN_LST3, STUP_XM_BTN_LST4, STUP_XM_BTN_LST5, STUP_XM_BTN_LST6, STUP_XM_BTN_PCHLST1, STUP_XM_BTN_PCHLST2, STUP_XM_BTN_PCHLST3, STUP_XM_BTN_PCHLST4, STUP_XM_BTN_PCHLST5, STUP_XM_BTN_PCHLST6, STUP_XM_BTN_LSTUP, STUP_XM_BTN_LSTDN, STUP_XM_BTN_LSTSCR, STUP_XM_BTN_BS, STUP_XM_BTN_DONE, STUP_XM_BTN_PCHDN, STUP_XM_BTN_PCHUP, STUP_XM_STS_CRNMOD, STUP_XM_STS_PCHNO, STUP_XM_STS_BAND, STUP_XM_STS_CHNO, STUP_XM_STS_CHNAME, STUP_XM_STS_CATEGORY, STUP_XM_STS_ALBUM, STUP_XM_STS_TITLE, STUP_XM_STS_ARTIST, STUP_XM_STS_COMPOSER, STUP_XM_STS_LSTTIL1, STUP_XM_STS_LSTTIL2, STUP_XM_STS_LSTTIL3, STUP_XM_STS_LSTTIL4, STUP_XM_STS_LSTTIL5, STUP_XM_STS_LSTTIL6, STUP_XM_STS_LSTCAT1, STUP_XM_STS_LSTCAT2, STUP_XM_STS_LSTCAT3, STUP_XM_STS_LSTCAT4, STUP_XM_STS_LSTCAT5, STUP_XM_STS_LSTCAT6, STUP_XM_STS_PCHLSTTIL1, STUP_XM_STS_PCHLSTTIL2, STUP_XM_STS_PCHLSTTIL3, STUP_XM_STS_PCHLSTTIL4, STUP_XM_STS_PCHLSTTIL5, STUP_XM_STS_PCHLSTTIL6, STUP_XM_STS_LSTOFS, STUP_XM_STS_LSTSIZ, STUP_XM_STS_INPCODE, STUP_XM_STS_RADIOID, STUP_XM_STS_DIAGTEXT, STUP_XM_STS_ICONDSP, STUP_XM_STR_SET, STUP_XM_STR_SEARCH, STUP_XM_STR_PRESENT, STUP_XM_STR_CHANNEL, STUP_XM_STR_DIRECT, STUP_XM_STR_CATEGORY, STUP_XM_STR_DONE, STUP_XM_STR_PCH, STUP_XM_STR_CH, STUP_XM_BTN_BT0, STUP_XM_BTN_BT1, STUP_XM_BTN_BT2, STUP_XM_BTN_BT3, STUP_XM_BTN_BT4, STUP_XM_BTN_BT5, STUP_XM_BTN_BT6, STUP_XM_BTN_BT7, STUP_XM_BTN_BT8, STUP_XM_BTN_BT9, STUP_XM_BTN_SEARCH, STUP_XM_BTN_SETTING, STUP_XM_BTN_BACK, STUP_XM_STS_TCHNO, STUP_XM_STR_RADIO, STUP_XM_STS_LSTCHNO1, STUP_XM_STS_LSTCHNO2, STUP_XM_STS_LSTCHNO3, STUP_XM_STS_LSTCHNO4, STUP_XM_STS_LSTCHNO5, STUP_XM_STS_LSTCHNO6)
{
   bf_sts_Sat.STUP_XM_BTN_CHUP = STUP_XM_BTN_CHUP;
   bf_sts_Sat.STUP_XM_BTN_CHDN = STUP_XM_BTN_CHDN;
   bf_sts_Sat.STUP_XM_BTN_ABMSCR = STUP_XM_BTN_ABMSCR;
   bf_sts_Sat.STUP_XM_BTN_TTLSCR = STUP_XM_BTN_TTLSCR;
   bf_sts_Sat.STUP_XM_BTN_ARTSCR = STUP_XM_BTN_ARTSCR;
   bf_sts_Sat.STUP_XM_BTN_CONSCR = STUP_XM_BTN_CONSCR;
   bf_sts_Sat.STUP_XM_BTN_PCH = STUP_XM_BTN_PCH;
   bf_sts_Sat.STUP_XM_BTN_CH = STUP_XM_BTN_CH;
   bf_sts_Sat.STUP_XM_BTN_DIR = STUP_XM_BTN_DIR;
   bf_sts_Sat.STUP_XM_BTN_CAT = STUP_XM_BTN_CAT;
   bf_sts_Sat.STUP_XM_BTN_LST1 = STUP_XM_BTN_LST1;
   bf_sts_Sat.STUP_XM_BTN_LST2 = STUP_XM_BTN_LST2;
   bf_sts_Sat.STUP_XM_BTN_LST3 = STUP_XM_BTN_LST3;
   bf_sts_Sat.STUP_XM_BTN_LST4 = STUP_XM_BTN_LST4;
   bf_sts_Sat.STUP_XM_BTN_LST5 = STUP_XM_BTN_LST5;
   bf_sts_Sat.STUP_XM_BTN_LST6 = STUP_XM_BTN_LST6;
   bf_sts_Sat.STUP_XM_BTN_PCHLST1 = STUP_XM_BTN_PCHLST1;
   bf_sts_Sat.STUP_XM_BTN_PCHLST2 = STUP_XM_BTN_PCHLST2;
   bf_sts_Sat.STUP_XM_BTN_PCHLST3 = STUP_XM_BTN_PCHLST3;
   bf_sts_Sat.STUP_XM_BTN_PCHLST4 = STUP_XM_BTN_PCHLST4;
   bf_sts_Sat.STUP_XM_BTN_PCHLST5 = STUP_XM_BTN_PCHLST5;
   bf_sts_Sat.STUP_XM_BTN_PCHLST6 = STUP_XM_BTN_PCHLST6;
   bf_sts_Sat.STUP_XM_BTN_LSTUP = STUP_XM_BTN_LSTUP;
   bf_sts_Sat.STUP_XM_BTN_LSTDN = STUP_XM_BTN_LSTDN;
   bf_sts_Sat.STUP_XM_BTN_LSTSCR = STUP_XM_BTN_LSTSCR;
   bf_sts_Sat.STUP_XM_BTN_BS = STUP_XM_BTN_BS;
   bf_sts_Sat.STUP_XM_BTN_DONE = STUP_XM_BTN_DONE;
   bf_sts_Sat.STUP_XM_BTN_PCHDN = STUP_XM_BTN_PCHDN;
   bf_sts_Sat.STUP_XM_BTN_PCHUP = STUP_XM_BTN_PCHUP;
   bf_sts_Sat.STUP_XM_BTN_BT0 = STUP_XM_BTN_BT0;
   bf_sts_Sat.STUP_XM_BTN_BT1 = STUP_XM_BTN_BT1;
   bf_sts_Sat.STUP_XM_BTN_BT2 = STUP_XM_BTN_BT2;
   bf_sts_Sat.STUP_XM_BTN_BT3 = STUP_XM_BTN_BT3;
   bf_sts_Sat.STUP_XM_BTN_BT4 = STUP_XM_BTN_BT4;
   bf_sts_Sat.STUP_XM_BTN_BT5 = STUP_XM_BTN_BT5;
   bf_sts_Sat.STUP_XM_BTN_BT6 = STUP_XM_BTN_BT6;
   bf_sts_Sat.STUP_XM_BTN_BT7 = STUP_XM_BTN_BT7;
   bf_sts_Sat.STUP_XM_BTN_BT8 = STUP_XM_BTN_BT8;
   bf_sts_Sat.STUP_XM_BTN_BT9 = STUP_XM_BTN_BT9;
   bf_sts_Sat.STUP_XM_STS_CRNMOD = STUP_XM_STS_CRNMOD;
   bf_sts_Sat.STUP_XM_STS_PCHNO = STUP_XM_STS_PCHNO;
   bf_sts_Sat.STUP_XM_STS_BAND = STUP_XM_STS_BAND;
   bf_sts_Sat.STUP_XM_STS_CHNO = STUP_XM_STS_CHNO;
   bf_sts_Sat.STUP_XM_STS_CHNAME = STUP_XM_STS_CHNAME;
   bf_sts_Sat.STUP_XM_STS_CATEGORY = STUP_XM_STS_CATEGORY;
   bf_sts_Sat.STUP_XM_STS_ALBUM = STUP_XM_STS_ALBUM;
   bf_sts_Sat.STUP_XM_STS_TITLE = STUP_XM_STS_TITLE;
   bf_sts_Sat.STUP_XM_STS_ARTIST = STUP_XM_STS_ARTIST;
   bf_sts_Sat.STUP_XM_STS_COMPOSER = STUP_XM_STS_COMPOSER;
   bf_sts_Sat.STUP_XM_STS_LSTTIL1 = STUP_XM_STS_LSTTIL1;
   bf_sts_Sat.STUP_XM_STS_LSTTIL2 = STUP_XM_STS_LSTTIL2;
   bf_sts_Sat.STUP_XM_STS_LSTTIL3 = STUP_XM_STS_LSTTIL3;
   bf_sts_Sat.STUP_XM_STS_LSTTIL4 = STUP_XM_STS_LSTTIL4;
   bf_sts_Sat.STUP_XM_STS_LSTTIL5 = STUP_XM_STS_LSTTIL5;
   bf_sts_Sat.STUP_XM_STS_LSTTIL6 = STUP_XM_STS_LSTTIL6;
   bf_sts_Sat.STUP_XM_STS_LSTCAT1 = STUP_XM_STS_LSTCAT1;
   bf_sts_Sat.STUP_XM_STS_LSTCAT2 = STUP_XM_STS_LSTCAT2;
   bf_sts_Sat.STUP_XM_STS_LSTCAT3 = STUP_XM_STS_LSTCAT3;
   bf_sts_Sat.STUP_XM_STS_LSTCAT4 = STUP_XM_STS_LSTCAT4;
   bf_sts_Sat.STUP_XM_STS_LSTCAT5 = STUP_XM_STS_LSTCAT5;
   bf_sts_Sat.STUP_XM_STS_LSTCAT6 = STUP_XM_STS_LSTCAT6;
   bf_sts_Sat.STUP_XM_STS_PCHLSTTIL1 = STUP_XM_STS_PCHLSTTIL1;
   bf_sts_Sat.STUP_XM_STS_PCHLSTTIL2 = STUP_XM_STS_PCHLSTTIL2;
   bf_sts_Sat.STUP_XM_STS_PCHLSTTIL3 = STUP_XM_STS_PCHLSTTIL3;
   bf_sts_Sat.STUP_XM_STS_PCHLSTTIL4 = STUP_XM_STS_PCHLSTTIL4;
   bf_sts_Sat.STUP_XM_STS_PCHLSTTIL5 = STUP_XM_STS_PCHLSTTIL5;
   bf_sts_Sat.STUP_XM_STS_PCHLSTTIL6 = STUP_XM_STS_PCHLSTTIL6;
   bf_sts_Sat.STUP_XM_STS_LSTOFS = STUP_XM_STS_LSTOFS;
   bf_sts_Sat.STUP_XM_STS_LSTSIZ = STUP_XM_STS_LSTSIZ;
   bf_sts_Sat.STUP_XM_STS_INPCODE = STUP_XM_STS_INPCODE;
   bf_sts_Sat.STUP_XM_STS_RADIOID = STUP_XM_STS_RADIOID;
   bf_sts_Sat.STUP_XM_STS_DIAGTEXT = STUP_XM_STS_DIAGTEXT;
   bf_sts_Sat.STUP_XM_STS_ICONDSP = STUP_XM_STS_ICONDSP;
   bf_sts_Sat.STUP_XM_STR_SET = STUP_XM_STR_SET;
   bf_sts_Sat.STUP_XM_STR_SEARCH = STUP_XM_STR_SEARCH;
   bf_sts_Sat.STUP_XM_STR_PRESENT = STUP_XM_STR_PRESENT;
   bf_sts_Sat.STUP_XM_STR_CHANNEL = STUP_XM_STR_CHANNEL;
   bf_sts_Sat.STUP_XM_STR_DIRECT = STUP_XM_STR_DIRECT;
   bf_sts_Sat.STUP_XM_STR_CATEGORY = STUP_XM_STR_CATEGORY;
   bf_sts_Sat.STUP_XM_STR_DONE = STUP_XM_STR_DONE;
   bf_sts_Sat.STUP_XM_STR_PCH = STUP_XM_STR_PCH;
   bf_sts_Sat.STUP_XM_STR_CH = STUP_XM_STR_CH;
   bf_sts_Sat.STUP_XM_BTN_SEARCH = STUP_XM_BTN_SEARCH;
   bf_sts_Sat.STUP_XM_BTN_SETTING = STUP_XM_BTN_SETTING;
   bf_sts_Sat.STUP_XM_BTN_BACK = STUP_XM_BTN_BACK;
   bf_sts_Sat.STUP_XM_STS_TCHNO = STUP_XM_STS_TCHNO;
   bf_sts_Sat.STUP_XM_STR_RADIO = STUP_XM_STR_RADIO;
   bf_sts_Sat.STUP_XM_STS_LSTCHNO1 = STUP_XM_STS_LSTCHNO1;
   bf_sts_Sat.STUP_XM_STS_LSTCHNO2 = STUP_XM_STS_LSTCHNO2;
   bf_sts_Sat.STUP_XM_STS_LSTCHNO3 = STUP_XM_STS_LSTCHNO3;
   bf_sts_Sat.STUP_XM_STS_LSTCHNO4 = STUP_XM_STS_LSTCHNO4;
   bf_sts_Sat.STUP_XM_STS_LSTCHNO5 = STUP_XM_STS_LSTCHNO5;
   bf_sts_Sat.STUP_XM_STS_LSTCHNO6 = STUP_XM_STS_LSTCHNO6;
   scrFlag = bf_sts_Sat.STUP_XM_STS_CHNO + bf_sts_Sat.STUP_XM_STS_TITLE + bf_sts_Sat.STUP_XM_STS_ARTIST + "Xm";
   scrrTxt[0] = bf_sts_Sat.STUP_XM_STS_TITLE.substr(0,DRW_XM_SONG_MAX);
   scrrTxt[1] = bf_sts_Sat.STUP_XM_STS_ARTIST.substr(0,DRW_XM_AST_MAX);
   if(lastscrflg != scrFlag && _root.Xm_All_Mc.xm_title_text != null)
   {
      _root.Xm_All_Mc.xm_album_text.text = bf_sts_Sat.STUP_XM_STS_ALBUM;
      _root.Xm_All_Mc.xm_title_text.text = bf_sts_Sat.STUP_XM_STS_TITLE;
      _root.Xm_All_Mc.xm_artist_text.text = bf_sts_Sat.STUP_XM_STS_ARTIST;
      _root.Xm_All_Mc.xm_composer_text.text = bf_sts_Sat.STUP_XM_STS_COMPOSER;
      fc_com_getTxtLen();
      lastscrflg = scrFlag;
   }
   fc_com_SatUpdBtn();
   fc_com_SatUpdSts();
}
function objEventStsUpdSatSetHdlr(STUP_XMSET_BTN_LST1, STUP_XMSET_BTN_LST2, STUP_XMSET_BTN_LST3, STUP_XMSET_BTN_LST4, STUP_XMSET_BTN_LST5, STUP_XMSET_BTN_LSTUP, STUP_XMSET_BTN_LSTDN, STUP_XMSET_BTN_LSTSCR, STUP_XMSET_BTN_TENKEY, STUP_XMSET_BTN_BS, STUP_XMSET_BTN_DONE, STUP_XMSET_BTN_LOCK, STUP_XMSET_BTN_ALLLOCK, STUP_XMSET_STS_CRNMOD, STUP_XMSET_STS_INPCODE, STUP_XMSET_STS_LSTTIL1, STUP_XMSET_STS_LSTTIL2, STUP_XMSET_STS_LSTTIL3, STUP_XMSET_STS_LSTTIL4, STUP_XMSET_STS_LSTTIL5, STUP_XMSET_STS_LSTICON1, STUP_XMSET_STS_LSTICON2, STUP_XMSET_STS_LSTICON3, STUP_XMSET_STS_LSTICON4, STUP_XMSET_STS_LSTICON5, STUP_XMSET_STS_LSTOFS, STUP_XMSET_STS_LSTSIZ, STUP_XMSET_STS_LOCKSTS, STUP_XMSET_STR_PARLOCK, STUP_XMSET_STR_SETTING, STUP_XMSET_STR_DONE, STUP_XMSET_STR_PARLOCKCODE, STUP_XMSET_STR_LOCK, STUP_XMSET_STR_UNLOCK, STUP_XMSET_STR_ALLUNLOCK, STUP_XMSET_STR_SETCH, STUP_XMSET_STR_PARLOCKCSEL, STUP_XMSET_STR_ENTERPAR, STUP_XMSET_BTN_PARLOCK, STUP_XMSET_BTN_BACK, STUP_XMSET_BTN_KEY0, STUP_XMSET_BTN_KEY1, STUP_XMSET_BTN_KEY2, STUP_XMSET_BTN_KEY3, STUP_XMSET_BTN_KEY4, STUP_XMSET_BTN_KEY5, STUP_XMSET_BTN_KEY6, STUP_XMSET_BTN_KEY7, STUP_XMSET_BTN_KEY8, STUP_XMSET_BTN_KEY9, STUP_XMSET_STS_LSTCHNO1, STUP_XMSET_STS_LSTCHNO2, STUP_XMSET_STS_LSTCHNO3, STUP_XMSET_STS_LSTCHNO4, STUP_XMSET_STS_LSTCHNO5)
{
   bf_sts_SatSet.STUP_XMSET_BTN_LST1 = STUP_XMSET_BTN_LST1;
   bf_sts_SatSet.STUP_XMSET_BTN_LST2 = STUP_XMSET_BTN_LST2;
   bf_sts_SatSet.STUP_XMSET_BTN_LST3 = STUP_XMSET_BTN_LST3;
   bf_sts_SatSet.STUP_XMSET_BTN_LST4 = STUP_XMSET_BTN_LST4;
   bf_sts_SatSet.STUP_XMSET_BTN_LST5 = STUP_XMSET_BTN_LST5;
   bf_sts_SatSet.STUP_XMSET_BTN_LSTUP = STUP_XMSET_BTN_LSTUP;
   bf_sts_SatSet.STUP_XMSET_BTN_LSTDN = STUP_XMSET_BTN_LSTDN;
   bf_sts_SatSet.STUP_XMSET_BTN_LSTSCR = STUP_XMSET_BTN_LSTSCR;
   bf_sts_SatSet.STUP_XMSET_BTN_TENKEY = STUP_XMSET_BTN_TENKEY;
   bf_sts_SatSet.STUP_XMSET_BTN_BS = STUP_XMSET_BTN_BS;
   bf_sts_SatSet.STUP_XMSET_BTN_DONE = STUP_XMSET_BTN_DONE;
   bf_sts_SatSet.STUP_XMSET_BTN_LOCK = STUP_XMSET_BTN_LOCK;
   bf_sts_SatSet.STUP_XMSET_BTN_ALLLOCK = STUP_XMSET_BTN_ALLLOCK;
   bf_sts_SatSet.STUP_XMSET_STS_CRNMOD = STUP_XMSET_STS_CRNMOD;
   bf_sts_SatSet.STUP_XMSET_STS_INPCODE = STUP_XMSET_STS_INPCODE;
   bf_sts_SatSet.STUP_XMSET_STS_LSTTIL1 = STUP_XMSET_STS_LSTTIL1;
   bf_sts_SatSet.STUP_XMSET_STS_LSTTIL2 = STUP_XMSET_STS_LSTTIL2;
   bf_sts_SatSet.STUP_XMSET_STS_LSTTIL3 = STUP_XMSET_STS_LSTTIL3;
   bf_sts_SatSet.STUP_XMSET_STS_LSTTIL4 = STUP_XMSET_STS_LSTTIL4;
   bf_sts_SatSet.STUP_XMSET_STS_LSTTIL5 = STUP_XMSET_STS_LSTTIL5;
   bf_sts_SatSet.STUP_XMSET_STS_LSTICON1 = STUP_XMSET_STS_LSTICON1;
   bf_sts_SatSet.STUP_XMSET_STS_LSTICON2 = STUP_XMSET_STS_LSTICON2;
   bf_sts_SatSet.STUP_XMSET_STS_LSTICON3 = STUP_XMSET_STS_LSTICON3;
   bf_sts_SatSet.STUP_XMSET_STS_LSTICON4 = STUP_XMSET_STS_LSTICON4;
   bf_sts_SatSet.STUP_XMSET_STS_LSTICON5 = STUP_XMSET_STS_LSTICON5;
   bf_sts_SatSet.STUP_XMSET_STS_LSTOFS = STUP_XMSET_STS_LSTOFS;
   bf_sts_SatSet.STUP_XMSET_STS_LSTSIZ = STUP_XMSET_STS_LSTSIZ;
   bf_sts_SatSet.STUP_XMSET_STS_LOCKSTS = STUP_XMSET_STS_LOCKSTS;
   bf_sts_SatSet.STUP_XMSET_STR_PARLOCK = STUP_XMSET_STR_PARLOCK;
   bf_sts_SatSet.STUP_XMSET_STR_SETTING = STUP_XMSET_STR_SETTING;
   bf_sts_SatSet.STUP_XMSET_STR_DONE = STUP_XMSET_STR_DONE;
   bf_sts_SatSet.STUP_XMSET_STR_PARLOCKCODE = STUP_XMSET_STR_PARLOCKCODE;
   bf_sts_SatSet.STUP_XMSET_STR_LOCK = STUP_XMSET_STR_LOCK;
   bf_sts_SatSet.STUP_XMSET_STR_UNLOCK = STUP_XMSET_STR_UNLOCK;
   bf_sts_SatSet.STUP_XMSET_STR_ALLUNLOCK = STUP_XMSET_STR_ALLUNLOCK;
   bf_sts_SatSet.STUP_XMSET_STR_SETCH = STUP_XMSET_STR_SETCH;
   bf_sts_SatSet.STUP_XMSET_STR_PARLOCKCSEL = STUP_XMSET_STR_PARLOCKCSEL;
   bf_sts_SatSet.STUP_XMSET_STR_ENTERPAR = STUP_XMSET_STR_ENTERPAR;
   bf_sts_SatSet.STUP_XMSET_BTN_PARLOCK = STUP_XMSET_BTN_PARLOCK;
   bf_sts_SatSet.STUP_XMSET_BTN_BACK = STUP_XMSET_BTN_BACK;
   bf_sts_SatSet.STUP_XMSET_BTN_KEY0 = STUP_XMSET_BTN_KEY0;
   bf_sts_SatSet.STUP_XMSET_BTN_KEY1 = STUP_XMSET_BTN_KEY1;
   bf_sts_SatSet.STUP_XMSET_BTN_KEY2 = STUP_XMSET_BTN_KEY2;
   bf_sts_SatSet.STUP_XMSET_BTN_KEY3 = STUP_XMSET_BTN_KEY3;
   bf_sts_SatSet.STUP_XMSET_BTN_KEY4 = STUP_XMSET_BTN_KEY4;
   bf_sts_SatSet.STUP_XMSET_BTN_KEY5 = STUP_XMSET_BTN_KEY5;
   bf_sts_SatSet.STUP_XMSET_BTN_KEY6 = STUP_XMSET_BTN_KEY6;
   bf_sts_SatSet.STUP_XMSET_BTN_KEY7 = STUP_XMSET_BTN_KEY7;
   bf_sts_SatSet.STUP_XMSET_BTN_KEY8 = STUP_XMSET_BTN_KEY8;
   bf_sts_SatSet.STUP_XMSET_BTN_KEY9 = STUP_XMSET_BTN_KEY9;
   bf_sts_SatSet.STUP_XMSET_STS_LSTCHNO1 = STUP_XMSET_STS_LSTCHNO1;
   bf_sts_SatSet.STUP_XMSET_STS_LSTCHNO2 = STUP_XMSET_STS_LSTCHNO2;
   bf_sts_SatSet.STUP_XMSET_STS_LSTCHNO3 = STUP_XMSET_STS_LSTCHNO3;
   bf_sts_SatSet.STUP_XMSET_STS_LSTCHNO4 = STUP_XMSET_STS_LSTCHNO4;
   bf_sts_SatSet.STUP_XMSET_STS_LSTCHNO5 = STUP_XMSET_STS_LSTCHNO5;
   CurrentXmSetAllMode = Number(bf_sts_SatSet.STUP_XMSET_STS_CRNMOD);
   fc_com_SatSetUpdBtn();
   fc_com_SatSetUpdSts();
}
function objEventStsUpdBtaHdlr(STUP_BTA_SUBEVENT, STUP_BTA_BTN_PAUSE, STUP_BTA_BTN_PLAY, STUP_BTA_BTN_TRKDN, STUP_BTA_BTN_TRKUP, STUP_BTA_BTN_ABMDN, STUP_BTA_BTN_ABMUP, STUP_BTA_BTN_SOUND, STUP_BTA_BTN_SELECT, STUP_BTA_BTN_ABMSCR, STUP_BTA_BTN_TRKSCR, STUP_BTA_BTN_ARTSCR, STUP_BTA_BTN_LSTUP, STUP_BTA_BTN_LSTDN, STUP_BTA_BTN_LST1, STUP_BTA_BTN_LST2, STUP_BTA_BTN_LST3, STUP_BTA_BTN_LST4, STUP_BTA_BTN_LST5, STUP_BTA_BTN_LST6, STUP_BTA_BTN_TRK, STUP_BTA_BTN_SET, STUP_BTA_BTN_BACK, STUP_BTA_STS_ALBUMNAME, STUP_BTA_STS_TRACKNAME, STUP_BTA_STS_ARTISTNAME, STUP_BTA_STS_ATRABM, STUP_BTA_STS_ATRTTL, STUP_BTA_STS_ATRART, STUP_BTA_STS_LSTTIL1, STUP_BTA_STS_LSTTIL2, STUP_BTA_STS_LSTTIL3, STUP_BTA_STS_LSTTIL4, STUP_BTA_STS_LSTTIL5, STUP_BTA_STS_LSTTIL6, STUP_BTA_STS_LSTTYP1, STUP_BTA_STS_LSTTYP2, STUP_BTA_STS_LSTTYP3, STUP_BTA_STS_LSTTYP4, STUP_BTA_STS_LSTTYP5, STUP_BTA_STS_LSTTYP6, STUP_BTA_STS_LSTNO1, STUP_BTA_STS_LSTNO2, STUP_BTA_STS_LSTNO3, STUP_BTA_STS_LSTNO4, STUP_BTA_STS_LSTNO5, STUP_BTA_STS_LSTNO6, STUP_BTA_STS_LSTSIZ, STUP_BTA_STS_LSTOFS, STUP_BTA_STS_LSTBAR, STUP_BTA_STS_BTL, STUP_BTA_STS_BATTERY, STUP_BTA_STS_DEVNAME, STUP_BTA_STS_TRACKNO, STUP_BTA_STS_TRACKALL, STUP_BTA_STS_PLYHOUR, STUP_BTA_STS_PLYMIN, STUP_BTA_STS_PLYSEC, STUP_BTA_STS_ALLHOUR, STUP_BTA_STS_ALLMIN, STUP_BTA_STS_ALLSEC, STUP_BTA_STS_ATRTIME, STUP_BTA_STS_ATRTRK, STUP_BTA_STS_ATRBT, STUP_BTA_STS_ATRBATT, STUP_BTA_STS_RPT, STUP_BTA_STS_RAND, STUP_BTA_STS_CON, STUP_BTA_STS_CURMOD, STUP_BTA_STR_SET, STUP_BTA_STR_SRH, STUP_BTA_STR_TRK, STUP_BTA_STR_DEV, STUP_BTA_STR_FLD, STUP_BTA_STR_NCN, STUP_BTA_STR_CON, STUP_BTA_STS_ATRIMG, STUP_BTA_STR_PAUSE)
{
   bf_sts_Bta.STUP_BTA_BTN_PAUSE = STUP_BTA_BTN_PAUSE;
   bf_sts_Bta.STUP_BTA_BTN_PLAY = STUP_BTA_BTN_PLAY;
   bf_sts_Bta.STUP_BTA_BTN_TRKDN = STUP_BTA_BTN_TRKDN;
   bf_sts_Bta.STUP_BTA_BTN_TRKUP = STUP_BTA_BTN_TRKUP;
   bf_sts_Bta.STUP_BTA_BTN_ABMDN = STUP_BTA_BTN_ABMDN;
   bf_sts_Bta.STUP_BTA_BTN_ABMUP = STUP_BTA_BTN_ABMUP;
   bf_sts_Bta.STUP_BTA_BTN_SOUND = STUP_BTA_BTN_SOUND;
   bf_sts_Bta.STUP_BTA_BTN_SELECT = STUP_BTA_BTN_SELECT;
   bf_sts_Bta.STUP_BTA_BTN_ABMSCR = STUP_BTA_BTN_ABMSCR;
   bf_sts_Bta.STUP_BTA_BTN_TRKSCR = STUP_BTA_BTN_TRKSCR;
   bf_sts_Bta.STUP_BTA_BTN_ARTSCR = STUP_BTA_BTN_ARTSCR;
   bf_sts_Bta.STUP_BTA_BTN_LSTUP = STUP_BTA_BTN_LSTUP;
   bf_sts_Bta.STUP_BTA_BTN_LSTDN = STUP_BTA_BTN_LSTDN;
   bf_sts_Bta.STUP_BTA_BTN_LST1 = STUP_BTA_BTN_LST1;
   bf_sts_Bta.STUP_BTA_BTN_LST2 = STUP_BTA_BTN_LST2;
   bf_sts_Bta.STUP_BTA_BTN_LST3 = STUP_BTA_BTN_LST3;
   bf_sts_Bta.STUP_BTA_BTN_LST4 = STUP_BTA_BTN_LST4;
   bf_sts_Bta.STUP_BTA_BTN_LST5 = STUP_BTA_BTN_LST5;
   bf_sts_Bta.STUP_BTA_BTN_LST6 = STUP_BTA_BTN_LST6;
   bf_sts_Bta.STUP_BTA_BTN_TRK = STUP_BTA_BTN_TRK;
   bf_sts_Bta.STUP_BTA_BTN_SET = STUP_BTA_BTN_SET;
   bf_sts_Bta.STUP_BTA_BTN_BACK = STUP_BTA_BTN_BACK;
   bf_sts_Bta.STUP_BTA_STS_ALBUMNAME = STUP_BTA_STS_ALBUMNAME;
   bf_sts_Bta.STUP_BTA_STS_TRACKNAME = STUP_BTA_STS_TRACKNAME;
   bf_sts_Bta.STUP_BTA_STS_ARTISTNAME = STUP_BTA_STS_ARTISTNAME;
   bf_sts_Bta.STUP_BTA_STS_ATRABM = STUP_BTA_STS_ATRABM;
   bf_sts_Bta.STUP_BTA_STS_ATRTTL = STUP_BTA_STS_ATRTTL;
   bf_sts_Bta.STUP_BTA_STS_ATRART = STUP_BTA_STS_ATRART;
   bf_sts_Bta.STUP_BTA_STS_LSTTIL1 = STUP_BTA_STS_LSTTIL1;
   bf_sts_Bta.STUP_BTA_STS_LSTTIL2 = STUP_BTA_STS_LSTTIL2;
   bf_sts_Bta.STUP_BTA_STS_LSTTIL3 = STUP_BTA_STS_LSTTIL3;
   bf_sts_Bta.STUP_BTA_STS_LSTTIL4 = STUP_BTA_STS_LSTTIL4;
   bf_sts_Bta.STUP_BTA_STS_LSTTIL5 = STUP_BTA_STS_LSTTIL5;
   bf_sts_Bta.STUP_BTA_STS_LSTTIL6 = STUP_BTA_STS_LSTTIL6;
   bf_sts_Bta.STUP_BTA_STS_LSTTYP1 = STUP_BTA_STS_LSTTYP1;
   bf_sts_Bta.STUP_BTA_STS_LSTTYP2 = STUP_BTA_STS_LSTTYP2;
   bf_sts_Bta.STUP_BTA_STS_LSTTYP3 = STUP_BTA_STS_LSTTYP3;
   bf_sts_Bta.STUP_BTA_STS_LSTTYP4 = STUP_BTA_STS_LSTTYP4;
   bf_sts_Bta.STUP_BTA_STS_LSTTYP5 = STUP_BTA_STS_LSTTYP5;
   bf_sts_Bta.STUP_BTA_STS_LSTTYP6 = STUP_BTA_STS_LSTTYP6;
   bf_sts_Bta.STUP_BTA_STS_LSTNO1 = STUP_BTA_STS_LSTNO1;
   bf_sts_Bta.STUP_BTA_STS_LSTNO2 = STUP_BTA_STS_LSTNO2;
   bf_sts_Bta.STUP_BTA_STS_LSTNO3 = STUP_BTA_STS_LSTNO3;
   bf_sts_Bta.STUP_BTA_STS_LSTNO4 = STUP_BTA_STS_LSTNO4;
   bf_sts_Bta.STUP_BTA_STS_LSTNO5 = STUP_BTA_STS_LSTNO5;
   bf_sts_Bta.STUP_BTA_STS_LSTNO6 = STUP_BTA_STS_LSTNO6;
   bf_sts_Bta.STUP_BTA_STS_LSTSIZ = STUP_BTA_STS_LSTSIZ;
   bf_sts_Bta.STUP_BTA_STS_LSTOFS = STUP_BTA_STS_LSTOFS;
   bf_sts_Bta.STUP_BTA_STS_LSTBAR = STUP_BTA_STS_LSTBAR;
   bf_sts_Bta.STUP_BTA_STS_BTL = STUP_BTA_STS_BTL;
   bf_sts_Bta.STUP_BTA_STS_BATTERY = STUP_BTA_STS_BATTERY;
   bf_sts_Bta.STUP_BTA_STS_DEVNAME = STUP_BTA_STS_DEVNAME;
   bf_sts_Bta.STUP_BTA_STS_TRACKNO = STUP_BTA_STS_TRACKNO;
   bf_sts_Bta.STUP_BTA_STS_TRACKALL = STUP_BTA_STS_TRACKALL;
   bf_sts_Bta.STUP_BTA_STS_PLYHOUR = STUP_BTA_STS_PLYHOUR;
   bf_sts_Bta.STUP_BTA_STS_PLYMIN = STUP_BTA_STS_PLYMIN;
   bf_sts_Bta.STUP_BTA_STS_PLYSEC = STUP_BTA_STS_PLYSEC;
   bf_sts_Bta.STUP_BTA_STS_ALLHOUR = STUP_BTA_STS_ALLHOUR;
   bf_sts_Bta.STUP_BTA_STS_ALLMIN = STUP_BTA_STS_ALLMIN;
   bf_sts_Bta.STUP_BTA_STS_ALLSEC = STUP_BTA_STS_ALLSEC;
   bf_sts_Bta.STUP_BTA_STS_ATRTIME = STUP_BTA_STS_ATRTIME;
   bf_sts_Bta.STUP_BTA_STS_ATRTRK = STUP_BTA_STS_ATRTRK;
   bf_sts_Bta.STUP_BTA_STS_ATRBT = STUP_BTA_STS_ATRBT;
   bf_sts_Bta.STUP_BTA_STS_ATRBATT = STUP_BTA_STS_ATRBATT;
   bf_sts_Bta.STUP_BTA_STS_RPT = STUP_BTA_STS_RPT;
   bf_sts_Bta.STUP_BTA_STS_RAND = STUP_BTA_STS_RAND;
   bf_sts_Bta.STUP_BTA_STS_CON = STUP_BTA_STS_CON;
   bf_sts_Bta.STUP_BTA_STR_SET = STUP_BTA_STR_SET;
   bf_sts_Bta.STUP_BTA_STR_SRH = STUP_BTA_STR_SRH;
   bf_sts_Bta.STUP_BTA_STR_TRK = STUP_BTA_STR_TRK;
   bf_sts_Bta.STUP_BTA_STR_DEV = STUP_BTA_STR_DEV;
   bf_sts_Bta.STUP_BTA_STR_FLD = STUP_BTA_STR_FLD;
   bf_sts_Bta.STUP_BTA_STR_NCN = STUP_BTA_STR_NCN;
   bf_sts_Bta.STUP_BTA_STR_CON = STUP_BTA_STR_CON;
   bf_sts_Bta.STUP_BTA_STS_ATRIMG = STUP_BTA_STS_ATRIMG;
   bf_sts_Bta.STUP_BTA_STR_PAUSE = STUP_BTA_STR_PAUSE;
   scrFlag = bf_sts_Bta.STUP_BTA_STS_TRACKNO + bf_sts_Bta.STUP_BTA_STS_ALBUMNAME + bf_sts_Bta.STUP_BTA_STS_TRACKNAME + bf_sts_Bta.STUP_BTA_STS_ARTISTNAME + bf_sts_Bta.STUP_BTA_STS_CURMOD + "Bta";
   scrrTxt[0] = bf_sts_Bta.STUP_BTA_STS_ALBUMNAME;
   scrrTxt[1] = bf_sts_Bta.STUP_BTA_STS_TRACKNAME;
   scrrTxt[2] = bf_sts_Bta.STUP_BTA_STS_ARTISTNAME;
   if(lastscrflg != scrFlag && _root.Bta_All_Mc.album_text != null)
   {
      _root.Bta_All_Mc.album_text.text = bf_sts_Bta.STUP_BTA_STS_ALBUMNAME;
      _root.Bta_All_Mc.track_text.text = bf_sts_Bta.STUP_BTA_STS_TRACKNAME;
      _root.Bta_All_Mc.artist_text.text = bf_sts_Bta.STUP_BTA_STS_ARTISTNAME;
      fc_com_getTxtLen();
      lastscrflg = scrFlag;
   }
   fc_com_BtaUpdBtn();
   fc_com_BtaUpdSts();
}
function objEventStsUpdBtaSetHdlr(STUP_BTASET_BTN_RPTON, STUP_BTASET_BTN_RPTOFF, STUP_BTASET_BTN_RANDON, STUP_BTASET_BTN_RANDOFF, STUP_BTASET_BTN_ATON, STUP_BTASET_BTN_ATOFF, STUP_BTASET_BTN_BTON, STUP_BTASET_BTN_BTOFF, STUP_BTASET_BTN_CONN, STUP_BTASET_BTN_BACK, STUP_BTASET_STS_CURMOD, STUP_BTASET_STR_ON, STUP_BTASET_STR_OFF, STUP_BTASET_STR_RPT, STUP_BTASET_STR_RDM, STUP_BTASET_STR_AUTOCNT1, STUP_BTASET_STR_AUTOCNT2, STUP_BTASET_STR_AUTOCNT3, STUP_BTASET_STR_BT, STUP_BTASET_STR_TTL, STUP_BTASET_STR_CNT)
{
   bf_sts_BtaSet.STUP_BTASET_BTN_RPTON = STUP_BTASET_BTN_RPTON;
   bf_sts_BtaSet.STUP_BTASET_BTN_RPTOFF = STUP_BTASET_BTN_RPTOFF;
   bf_sts_BtaSet.STUP_BTASET_BTN_RANDON = STUP_BTASET_BTN_RANDON;
   bf_sts_BtaSet.STUP_BTASET_BTN_RANDOFF = STUP_BTASET_BTN_RANDOFF;
   bf_sts_BtaSet.STUP_BTASET_BTN_ATON = STUP_BTASET_BTN_ATON;
   bf_sts_BtaSet.STUP_BTASET_BTN_ATOFF = STUP_BTASET_BTN_ATOFF;
   bf_sts_BtaSet.STUP_BTASET_BTN_BTON = STUP_BTASET_BTN_BTON;
   bf_sts_BtaSet.STUP_BTASET_BTN_BTOFF = STUP_BTASET_BTN_BTOFF;
   bf_sts_BtaSet.STUP_BTASET_BTN_CONN = STUP_BTASET_BTN_CONN;
   bf_sts_BtaSet.STUP_BTASET_BTN_BACK = STUP_BTASET_BTN_BACK;
   bf_sts_BtaSet.STUP_BTASET_STS_CURMOD = STUP_BTASET_STS_CURMOD;
   bf_sts_BtaSet.STUP_BTASET_STR_ON = STUP_BTASET_STR_ON;
   bf_sts_BtaSet.STUP_BTASET_STR_OFF = STUP_BTASET_STR_OFF;
   bf_sts_BtaSet.STUP_BTASET_STR_RPT = STUP_BTASET_STR_RPT;
   bf_sts_BtaSet.STUP_BTASET_STR_RDM = STUP_BTASET_STR_RDM;
   bf_sts_BtaSet.STUP_BTASET_STR_AUTOCNT1 = STUP_BTASET_STR_AUTOCNT1;
   bf_sts_BtaSet.STUP_BTASET_STR_AUTOCNT2 = STUP_BTASET_STR_AUTOCNT2;
   bf_sts_BtaSet.STUP_BTASET_STR_AUTOCNT3 = STUP_BTASET_STR_AUTOCNT3;
   bf_sts_BtaSet.STUP_BTASET_STR_BT = STUP_BTASET_STR_BT;
   bf_sts_BtaSet.STUP_BTASET_STR_TTL = STUP_BTASET_STR_TTL;
   bf_sts_BtaSet.STUP_BTASET_STR_CNT = STUP_BTASET_STR_CNT;
   if(nCurrentMode == N_MODE_SETBTA)
   {
      fc_com_BtaSetUpdBtn();
      fc_com_BtaSetUpdSts();
   }
}
function objEventStsUpdKykHdlr(STUP_KYK_BTN_IAGREE, STUP_KYK_BTN_LANGUAGE, STUP_KYK_BTN_LSTDN, STUP_KYK_BTN_LSTUP, STUP_KYK_BTN_LSTLANG1, STUP_KYK_BTN_LSTLANG2, STUP_KYK_BTN_LSTLANG3, STUP_KYK_BTN_LSTLANG4, STUP_KYK_BTN_LSTLANG5, STUP_KYK_BTN_LSTLANG6, STUP_KYK_BTN_LSTLANG7, STUP_KYK_BTN_LSTLANG8, STUP_KYK_BTN_LSTLANG9, STUP_KYK_BTN_LSTLANG10, STUP_KYK_BTN_LSTLANG11, STUP_KYK_BTN_LSTLANG12, STUP_KYK_STS_INF1, STUP_KYK_STS_INF2, STUP_KYK_STS_INF3, STUP_KYK_STS_INF4, STUP_KYK_STS_PNUM, STUP_KYK_STS_MODE, STUP_KYK_STR_IAGRERR, STUP_KYK_STR_LAUGUAGE, STUP_KYK_STR_TIL, STUP_KYK_STR_TIL1, STUP_KYK_STR_LNG1, STUP_KYK_STR_LNG2, STUP_KYK_STR_LNG3, STUP_KYK_STR_LNG4, STUP_KYK_STR_LNG5, STUP_KYK_STR_LNG6, STUP_KYK_STR_LNG7, STUP_KYK_STR_LNG8, STUP_KYK_STR_LNG9, STUP_KYK_STR_LNG10)
{
   bf_sts_Kyk.STUP_KYK_BTN_IAGREE = STUP_KYK_BTN_IAGREE;
   bf_sts_Kyk.STUP_KYK_BTN_LANGUAGE = STUP_KYK_BTN_LANGUAGE;
   bf_sts_Kyk.STUP_KYK_BTN_LSTDN = STUP_KYK_BTN_LSTDN;
   bf_sts_Kyk.STUP_KYK_BTN_LSTUP = STUP_KYK_BTN_LSTUP;
   bf_sts_Kyk.STUP_KYK_BTN_LSTLANG1 = STUP_KYK_BTN_LSTLANG1;
   bf_sts_Kyk.STUP_KYK_BTN_LSTLANG2 = STUP_KYK_BTN_LSTLANG2;
   bf_sts_Kyk.STUP_KYK_BTN_LSTLANG3 = STUP_KYK_BTN_LSTLANG3;
   bf_sts_Kyk.STUP_KYK_BTN_LSTLANG4 = STUP_KYK_BTN_LSTLANG4;
   bf_sts_Kyk.STUP_KYK_BTN_LSTLANG5 = STUP_KYK_BTN_LSTLANG5;
   bf_sts_Kyk.STUP_KYK_BTN_LSTLANG6 = STUP_KYK_BTN_LSTLANG6;
   bf_sts_Kyk.STUP_KYK_BTN_LSTLANG7 = STUP_KYK_BTN_LSTLANG7;
   bf_sts_Kyk.STUP_KYK_BTN_LSTLANG8 = STUP_KYK_BTN_LSTLANG8;
   bf_sts_Kyk.STUP_KYK_BTN_LSTLANG9 = STUP_KYK_BTN_LSTLANG9;
   bf_sts_Kyk.STUP_KYK_BTN_LSTLANG10 = STUP_KYK_BTN_LSTLANG10;
   bf_sts_Kyk.STUP_KYK_BTN_LSTLANG11 = STUP_KYK_BTN_LSTLANG11;
   bf_sts_Kyk.STUP_KYK_BTN_LSTLANG12 = STUP_KYK_BTN_LSTLANG12;
   bf_sts_Kyk.STUP_KYK_STS_INF1 = STUP_KYK_STS_INF1;
   bf_sts_Kyk.STUP_KYK_STS_INF2 = STUP_KYK_STS_INF2;
   bf_sts_Kyk.STUP_KYK_STS_INF3 = STUP_KYK_STS_INF3;
   bf_sts_Kyk.STUP_KYK_STS_INF4 = STUP_KYK_STS_INF4;
   bf_sts_Kyk.STUP_KYK_STS_PNUM = STUP_KYK_STS_PNUM;
   bf_sts_Kyk.STUP_KYK_STS_MODE = STUP_KYK_STS_MODE;
   bf_sts_Kyk.STUP_KYK_STR_IAGRERR = STUP_KYK_STR_IAGRERR;
   bf_sts_Kyk.STUP_KYK_STR_LAUGUAGE = STUP_KYK_STR_LAUGUAGE;
   bf_sts_Kyk.STUP_KYK_STR_TIL = STUP_KYK_STR_TIL;
   bf_sts_Kyk.STUP_KYK_STR_TIL1 = STUP_KYK_STR_TIL1;
   bf_sts_Kyk.STUP_KYK_STR_LNG1 = STUP_KYK_STR_LNG1;
   bf_sts_Kyk.STUP_KYK_STR_LNG2 = STUP_KYK_STR_LNG2;
   bf_sts_Kyk.STUP_KYK_STR_LNG3 = STUP_KYK_STR_LNG3;
   bf_sts_Kyk.STUP_KYK_STR_LNG4 = STUP_KYK_STR_LNG4;
   bf_sts_Kyk.STUP_KYK_STR_LNG5 = STUP_KYK_STR_LNG5;
   bf_sts_Kyk.STUP_KYK_STR_LNG6 = STUP_KYK_STR_LNG6;
   bf_sts_Kyk.STUP_KYK_STR_LNG7 = STUP_KYK_STR_LNG7;
   bf_sts_Kyk.STUP_KYK_STR_LNG8 = STUP_KYK_STR_LNG8;
   bf_sts_Kyk.STUP_KYK_STR_LNG9 = STUP_KYK_STR_LNG9;
   bf_sts_Kyk.STUP_KYK_STR_LNG10 = STUP_KYK_STR_LNG10;
   CurrentDspMod = Number(bf_sts_Kyk.STUP_KYK_STS_MODE);
   fc_com_KykUpdBtn();
   fc_com_KykUpdSts();
}
function objEventStsUpdPctHdlr(STUP_PCT_BTN_SLIDE, STUP_PCT_BTN_NEXT, STUP_PCT_BTN_PREV, STUP_PCT_BTN_STARTUP, STUP_PCT_BTN_CONF, STUP_PCT_BTN_SELECT, STUP_PCT_BTN_ADD, STUP_PCT_BTN_MINUS, STUP_PCT_BTN_UP, STUP_PCT_BTN_DOWN, STUP_PCT_BTN_LST1, STUP_PCT_BTN_LST2, STUP_PCT_BTN_LST3, STUP_PCT_BTN_LST4, STUP_PCT_BTN_LST5, STUP_PCT_BTN_LST6, STUP_PCT_BTN_LSTDN, STUP_PCT_BTN_LSTUP, STUP_PCT_BTN_SIMU, STUP_PCT_STS_PCTSTS, STUP_PCT_STS_INTERVAL, STUP_PCT_STS_PATTERN, STUP_PCT_STS_LST1NAME, STUP_PCT_STS_LST2NAME, STUP_PCT_STS_LST3NAME, STUP_PCT_STS_LST4NAME, STUP_PCT_STS_LST5NAME, STUP_PCT_STS_LST6NAME, STUP_PCT_STS_LST1TYP, STUP_PCT_STS_LST2TYP, STUP_PCT_STS_LST3TYP, STUP_PCT_STS_LST4TYP, STUP_PCT_STS_LST5TYP, STUP_PCT_STS_LST6TYP, STUP_PCT_STS_LST1SIZE, STUP_PCT_STS_LST2SIZE, STUP_PCT_STS_LST3SIZE, STUP_PCT_STS_LST4SIZE, STUP_PCT_STS_LST5SIZE, STUP_PCT_STS_LST6SIZE, STUP_PCT_STS_LST1SIZUNI, STUP_PCT_STS_LST2SIZUNI, STUP_PCT_STS_LST3SIZUNI, STUP_PCT_STS_LST4SIZUNI, STUP_PCT_STS_LST5SIZUNI, STUP_PCT_STS_LST6SIZUNI, STUP_PCT_STS_LST1DATE, STUP_PCT_STS_LST2DATE, STUP_PCT_STS_LST3DATE, STUP_PCT_STS_LST4DATE, STUP_PCT_STS_LST5DATE, STUP_PCT_STS_LST6DATE, STUP_PCT_STS_FOLDERNAME, STUP_PCT_STS_FILENAME, STUP_PCT_STS_MOD, STUP_PCT_STS_SCRSIZ, STUP_PCT_STS_SCROFS, STUP_PCT_STS_SIMUSERIAL, STUP_PCT_STS_PCT0_LOAD, STUP_PCT_STS_PCT1_LOAD, STUP_PCT_STS_PCT0_SERIAL, STUP_PCT_STS_PCT1_SERIAL, STUP_PCT_STR_MENU, STUP_PCT_STR_SPLIT, STUP_PCT_STR_STARTUP, STUP_PCT_STR_CONF, STUP_PCT_STR_SEARCH, STUP_PCT_STR_MENU2, STUP_PCT_STR_PICTURE, STUP_PCT_STR_SLIDESHOW, STUP_PCT_STR_SLDSHWCONF, STUP_PCT_STR_INTERVAL, STUP_PCT_STR_PATTERN, STUP_PCT_STR_SEC, STUP_PCT_STR_KIND, STUP_PCT_STR_CANCEL, STUP_PCT_STR_OPG, STUP_PCT_STR_COMPLETE, STUP_PCT_BTN_MENU, STUP_PCT_BTN_BACK, STUP_PCT_BTN_SPLIT)
{
   bf_sts_Pct.STUP_PCT_BTN_SLIDE = STUP_PCT_BTN_SLIDE;
   bf_sts_Pct.STUP_PCT_BTN_NEXT = STUP_PCT_BTN_NEXT;
   bf_sts_Pct.STUP_PCT_BTN_PREV = STUP_PCT_BTN_PREV;
   bf_sts_Pct.STUP_PCT_BTN_STARTUP = STUP_PCT_BTN_STARTUP;
   bf_sts_Pct.STUP_PCT_BTN_CONF = STUP_PCT_BTN_CONF;
   bf_sts_Pct.STUP_PCT_BTN_SELECT = STUP_PCT_BTN_SELECT;
   bf_sts_Pct.STUP_PCT_BTN_ADD = STUP_PCT_BTN_ADD;
   bf_sts_Pct.STUP_PCT_BTN_MINUS = STUP_PCT_BTN_MINUS;
   bf_sts_Pct.STUP_PCT_BTN_UP = STUP_PCT_BTN_UP;
   bf_sts_Pct.STUP_PCT_BTN_DOWN = STUP_PCT_BTN_DOWN;
   bf_sts_Pct.STUP_PCT_BTN_LST1 = STUP_PCT_BTN_LST1;
   bf_sts_Pct.STUP_PCT_BTN_LST2 = STUP_PCT_BTN_LST2;
   bf_sts_Pct.STUP_PCT_BTN_LST3 = STUP_PCT_BTN_LST3;
   bf_sts_Pct.STUP_PCT_BTN_LST4 = STUP_PCT_BTN_LST4;
   bf_sts_Pct.STUP_PCT_BTN_LST5 = STUP_PCT_BTN_LST5;
   bf_sts_Pct.STUP_PCT_BTN_LST6 = STUP_PCT_BTN_LST6;
   bf_sts_Pct.STUP_PCT_BTN_LSTDN = STUP_PCT_BTN_LSTDN;
   bf_sts_Pct.STUP_PCT_BTN_LSTUP = STUP_PCT_BTN_LSTUP;
   bf_sts_Pct.STUP_PCT_BTN_SIMU = STUP_PCT_BTN_SIMU;
   bf_sts_Pct.STUP_PCT_STS_PCTSTS = STUP_PCT_STS_PCTSTS;
   bf_sts_Pct.STUP_PCT_STS_INTERVAL = STUP_PCT_STS_INTERVAL;
   bf_sts_Pct.STUP_PCT_STS_PATTERN = STUP_PCT_STS_PATTERN;
   bf_sts_Pct.STUP_PCT_STS_LST1NAME = STUP_PCT_STS_LST1NAME;
   bf_sts_Pct.STUP_PCT_STS_LST2NAME = STUP_PCT_STS_LST2NAME;
   bf_sts_Pct.STUP_PCT_STS_LST3NAME = STUP_PCT_STS_LST3NAME;
   bf_sts_Pct.STUP_PCT_STS_LST4NAME = STUP_PCT_STS_LST4NAME;
   bf_sts_Pct.STUP_PCT_STS_LST5NAME = STUP_PCT_STS_LST5NAME;
   bf_sts_Pct.STUP_PCT_STS_LST6NAME = STUP_PCT_STS_LST6NAME;
   bf_sts_Pct.STUP_PCT_STS_LST1TYP = STUP_PCT_STS_LST1TYP;
   bf_sts_Pct.STUP_PCT_STS_LST2TYP = STUP_PCT_STS_LST2TYP;
   bf_sts_Pct.STUP_PCT_STS_LST3TYP = STUP_PCT_STS_LST3TYP;
   bf_sts_Pct.STUP_PCT_STS_LST4TYP = STUP_PCT_STS_LST4TYP;
   bf_sts_Pct.STUP_PCT_STS_LST5TYP = STUP_PCT_STS_LST5TYP;
   bf_sts_Pct.STUP_PCT_STS_LST6TYP = STUP_PCT_STS_LST6TYP;
   bf_sts_Pct.STUP_PCT_STS_LST1SIZE = STUP_PCT_STS_LST1SIZE;
   bf_sts_Pct.STUP_PCT_STS_LST2SIZE = STUP_PCT_STS_LST2SIZE;
   bf_sts_Pct.STUP_PCT_STS_LST3SIZE = STUP_PCT_STS_LST3SIZE;
   bf_sts_Pct.STUP_PCT_STS_LST4SIZE = STUP_PCT_STS_LST4SIZE;
   bf_sts_Pct.STUP_PCT_STS_LST5SIZE = STUP_PCT_STS_LST5SIZE;
   bf_sts_Pct.STUP_PCT_STS_LST6SIZE = STUP_PCT_STS_LST6SIZE;
   bf_sts_Pct.STUP_PCT_STS_LST1SIZUNI = STUP_PCT_STS_LST1SIZUNI;
   bf_sts_Pct.STUP_PCT_STS_LST2SIZUNI = STUP_PCT_STS_LST2SIZUNI;
   bf_sts_Pct.STUP_PCT_STS_LST3SIZUNI = STUP_PCT_STS_LST3SIZUNI;
   bf_sts_Pct.STUP_PCT_STS_LST4SIZUNI = STUP_PCT_STS_LST4SIZUNI;
   bf_sts_Pct.STUP_PCT_STS_LST5SIZUNI = STUP_PCT_STS_LST5SIZUNI;
   bf_sts_Pct.STUP_PCT_STS_LST6SIZUNI = STUP_PCT_STS_LST6SIZUNI;
   bf_sts_Pct.STUP_PCT_STS_LST1DATE = STUP_PCT_STS_LST1DATE;
   bf_sts_Pct.STUP_PCT_STS_LST2DATE = STUP_PCT_STS_LST2DATE;
   bf_sts_Pct.STUP_PCT_STS_LST3DATE = STUP_PCT_STS_LST3DATE;
   bf_sts_Pct.STUP_PCT_STS_LST4DATE = STUP_PCT_STS_LST4DATE;
   bf_sts_Pct.STUP_PCT_STS_LST5DATE = STUP_PCT_STS_LST5DATE;
   bf_sts_Pct.STUP_PCT_STS_LST6DATE = STUP_PCT_STS_LST6DATE;
   bf_sts_Pct.STUP_PCT_STS_FOLDERNAME = STUP_PCT_STS_FOLDERNAME;
   bf_sts_Pct.STUP_PCT_STS_FILENAME = STUP_PCT_STS_FILENAME;
   bf_sts_Pct.STUP_PCT_STS_MOD = STUP_PCT_STS_MOD;
   bf_sts_Pct.STUP_PCT_STS_SCRSIZ = STUP_PCT_STS_SCRSIZ;
   bf_sts_Pct.STUP_PCT_STS_SCROFS = STUP_PCT_STS_SCROFS;
   bf_sts_Pct.STUP_PCT_STS_SIMUSERIAL = STUP_PCT_STS_SIMUSERIAL;
   bf_sts_Pct.STUP_PCT_STS_PCT0_LOAD = STUP_PCT_STS_PCT0_LOAD;
   bf_sts_Pct.STUP_PCT_STS_PCT1_LOAD = STUP_PCT_STS_PCT1_LOAD;
   bf_sts_Pct.STUP_PCT_STS_PCT0_SERIAL = STUP_PCT_STS_PCT0_SERIAL;
   bf_sts_Pct.STUP_PCT_STS_PCT1_SERIAL = STUP_PCT_STS_PCT1_SERIAL;
   bf_sts_Pct.STUP_PCT_STR_MENU = STUP_PCT_STR_MENU;
   bf_sts_Pct.STUP_PCT_STR_SPLIT = STUP_PCT_STR_SPLIT;
   bf_sts_Pct.STUP_PCT_STR_STARTUP = STUP_PCT_STR_STARTUP;
   bf_sts_Pct.STUP_PCT_STR_CONF = STUP_PCT_STR_CONF;
   bf_sts_Pct.STUP_PCT_STR_SEARCH = STUP_PCT_STR_SEARCH;
   bf_sts_Pct.STUP_PCT_STR_MENU2 = STUP_PCT_STR_MENU2;
   bf_sts_Pct.STUP_PCT_STR_PICTURE = STUP_PCT_STR_PICTURE;
   bf_sts_Pct.STUP_PCT_STR_SLIDESHOW = STUP_PCT_STR_SLIDESHOW;
   bf_sts_Pct.STUP_PCT_STR_SLDSHWCONF = STUP_PCT_STR_SLDSHWCONF;
   bf_sts_Pct.STUP_PCT_STR_INTERVAL = STUP_PCT_STR_INTERVAL;
   bf_sts_Pct.STUP_PCT_STR_PATTERN = STUP_PCT_STR_PATTERN;
   bf_sts_Pct.STUP_PCT_STR_SEC = STUP_PCT_STR_SEC;
   bf_sts_Pct.STUP_PCT_STR_KIND = STUP_PCT_STR_KIND;
   bf_sts_Pct.STUP_PCT_STR_CANCEL = STUP_PCT_STR_CANCEL;
   bf_sts_Pct.STUP_PCT_STR_OPG = STUP_PCT_STR_OPG;
   bf_sts_Pct.STUP_PCT_STR_COMPLETE = STUP_PCT_STR_COMPLETE;
   bf_sts_Pct.STUP_PCT_BTN_MENU = STUP_PCT_BTN_MENU;
   bf_sts_Pct.STUP_PCT_BTN_BACK = STUP_PCT_BTN_BACK;
   bf_sts_Pct.STUP_PCT_BTN_SPLIT = STUP_PCT_BTN_SPLIT;
   CurrentPctAllMode = Number(bf_sts_Pct.STUP_PCT_STS_MOD);
   fc_com_PctUpdBtn();
   fc_com_PctUpdSts();
}
function objEventStsUpdLoadMovieHdlr(STUP_LOADMOVIE_TYPE, STUP_LOADMOVIE_INDEX)
{
   var _loc4_ = Number(STUP_LOADMOVIE_TYPE);
   var _loc2_ = Number(STUP_LOADMOVIE_INDEX);
   bf_sts_LoadMovie.STUP_LOADMOVIE_TYPE = STUP_LOADMOVIE_TYPE;
   bf_sts_LoadMovie.STUP_LOADMOVIE_INDEX = STUP_LOADMOVIE_INDEX;
   fc_mcp_PctLoadMovie();
}
function objEventStsUpdHfDmnHdlr(STUP_HFDMN_BTN_LSTBACK, STUP_HFDMN_BTN_LSTADDNEW, STUP_HFDMN_BTN_LSTDEL, STUP_HFDMN_BTN_LSTDTL, STUP_HFDMN_BTN_LSTLST1, STUP_HFDMN_BTN_LSTLST2, STUP_HFDMN_BTN_LSTLST3, STUP_HFDMN_BTN_LSTLST4, STUP_HFDMN_BTN_LSTLST5, STUP_HFDMN_BTN_SELBACK, STUP_HFDMN_BTN_SELADDNEW, STUP_HFDMN_BTN_SELCON, STUP_HFDMN_BTN_SELDISCON, STUP_HFDMN_BTN_SELLST1, STUP_HFDMN_BTN_SELLST2, STUP_HFDMN_BTN_SELLST3, STUP_HFDMN_BTN_SELLST4, STUP_HFDMN_BTN_SELLST5, STUP_HFDMN_STS_MODE, STUP_HFDMN_STS_LSTLTTL1, STUP_HFDMN_STS_LSTLTTL2, STUP_HFDMN_STS_LSTLTTL3, STUP_HFDMN_STS_LSTLTTL4, STUP_HFDMN_STS_LSTLTTL5, STUP_HFDMN_STS_LSTPRO1, STUP_HFDMN_STS_LSTPRO2, STUP_HFDMN_STS_LSTPRO3, STUP_HFDMN_STS_LSTPRO4, STUP_HFDMN_STS_LSTPRO5, STUP_HFDMN_STS_LSTBT1, STUP_HFDMN_STS_LSTBT2, STUP_HFDMN_STS_LSTBT3, STUP_HFDMN_STS_LSTBT4, STUP_HFDMN_STS_LSTBT5, STUP_HFDMN_STS_LSTTELNAME, STUP_HFDMN_STS_SELLTTL1, STUP_HFDMN_STS_SELLTTL2, STUP_HFDMN_STS_SELLTTL3, STUP_HFDMN_STS_SELLTTL4, STUP_HFDMN_STS_SELLTTL5, STUP_HFDMN_STS_SELPRO1, STUP_HFDMN_STS_SELPRO2, STUP_HFDMN_STS_SELPRO3, STUP_HFDMN_STS_SELPRO4, STUP_HFDMN_STS_SELPRO5, STUP_HFDMN_STS_SELBT1, STUP_HFDMN_STS_SELBT2, STUP_HFDMN_STS_SELBT3, STUP_HFDMN_STS_SELBT4, STUP_HFDMN_STS_SELBT5, STUP_HFDMN_STS_SELTELNAME, STUP_HFDMN_STR_LSTADDNEW, STUP_HFDMN_STR_LSTDEL, STUP_HFDMN_STR_LSTDTL, STUP_HFDMN_STR_LSTTTL, STUP_HFDMN_STR_SELADDNEW, STUP_HFDMN_STR_SELCON, STUP_HFDMN_STR_SELDISCON, STUP_HFDMN_STR_SELTTL)
{
   bf_sts_HfDmn.STUP_HFDMN_BTN_LSTBACK = STUP_HFDMN_BTN_LSTBACK;
   bf_sts_HfDmn.STUP_HFDMN_BTN_LSTADDNEW = STUP_HFDMN_BTN_LSTADDNEW;
   bf_sts_HfDmn.STUP_HFDMN_BTN_LSTDEL = STUP_HFDMN_BTN_LSTDEL;
   bf_sts_HfDmn.STUP_HFDMN_BTN_LSTDTL = STUP_HFDMN_BTN_LSTDTL;
   bf_sts_HfDmn.STUP_HFDMN_BTN_LSTLST1 = STUP_HFDMN_BTN_LSTLST1;
   bf_sts_HfDmn.STUP_HFDMN_BTN_LSTLST2 = STUP_HFDMN_BTN_LSTLST2;
   bf_sts_HfDmn.STUP_HFDMN_BTN_LSTLST3 = STUP_HFDMN_BTN_LSTLST3;
   bf_sts_HfDmn.STUP_HFDMN_BTN_LSTLST4 = STUP_HFDMN_BTN_LSTLST4;
   bf_sts_HfDmn.STUP_HFDMN_BTN_LSTLST5 = STUP_HFDMN_BTN_LSTLST5;
   bf_sts_HfDmn.STUP_HFDMN_BTN_SELBACK = STUP_HFDMN_BTN_SELBACK;
   bf_sts_HfDmn.STUP_HFDMN_BTN_SELADDNEW = STUP_HFDMN_BTN_SELADDNEW;
   bf_sts_HfDmn.STUP_HFDMN_BTN_SELCON = STUP_HFDMN_BTN_SELCON;
   bf_sts_HfDmn.STUP_HFDMN_BTN_SELDISCON = STUP_HFDMN_BTN_SELDISCON;
   bf_sts_HfDmn.STUP_HFDMN_BTN_SELLST1 = STUP_HFDMN_BTN_SELLST1;
   bf_sts_HfDmn.STUP_HFDMN_BTN_SELLST2 = STUP_HFDMN_BTN_SELLST2;
   bf_sts_HfDmn.STUP_HFDMN_BTN_SELLST3 = STUP_HFDMN_BTN_SELLST3;
   bf_sts_HfDmn.STUP_HFDMN_BTN_SELLST4 = STUP_HFDMN_BTN_SELLST4;
   bf_sts_HfDmn.STUP_HFDMN_BTN_SELLST5 = STUP_HFDMN_BTN_SELLST5;
   bf_sts_HfDmn.STUP_HFDMN_STS_MODE = STUP_HFDMN_STS_MODE;
   bf_sts_HfDmn.STUP_HFDMN_STS_LSTLTTL1 = STUP_HFDMN_STS_LSTLTTL1;
   bf_sts_HfDmn.STUP_HFDMN_STS_LSTLTTL2 = STUP_HFDMN_STS_LSTLTTL2;
   bf_sts_HfDmn.STUP_HFDMN_STS_LSTLTTL3 = STUP_HFDMN_STS_LSTLTTL3;
   bf_sts_HfDmn.STUP_HFDMN_STS_LSTLTTL4 = STUP_HFDMN_STS_LSTLTTL4;
   bf_sts_HfDmn.STUP_HFDMN_STS_LSTLTTL5 = STUP_HFDMN_STS_LSTLTTL5;
   bf_sts_HfDmn.STUP_HFDMN_STS_LSTPRO1 = STUP_HFDMN_STS_LSTPRO1;
   bf_sts_HfDmn.STUP_HFDMN_STS_LSTPRO2 = STUP_HFDMN_STS_LSTPRO2;
   bf_sts_HfDmn.STUP_HFDMN_STS_LSTPRO3 = STUP_HFDMN_STS_LSTPRO3;
   bf_sts_HfDmn.STUP_HFDMN_STS_LSTPRO4 = STUP_HFDMN_STS_LSTPRO4;
   bf_sts_HfDmn.STUP_HFDMN_STS_LSTPRO5 = STUP_HFDMN_STS_LSTPRO5;
   bf_sts_HfDmn.STUP_HFDMN_STS_LSTBT1 = STUP_HFDMN_STS_LSTBT1;
   bf_sts_HfDmn.STUP_HFDMN_STS_LSTBT2 = STUP_HFDMN_STS_LSTBT2;
   bf_sts_HfDmn.STUP_HFDMN_STS_LSTBT3 = STUP_HFDMN_STS_LSTBT3;
   bf_sts_HfDmn.STUP_HFDMN_STS_LSTBT4 = STUP_HFDMN_STS_LSTBT4;
   bf_sts_HfDmn.STUP_HFDMN_STS_LSTBT5 = STUP_HFDMN_STS_LSTBT5;
   bf_sts_HfDmn.STUP_HFDMN_STS_LSTTELNAME = STUP_HFDMN_STS_LSTTELNAME;
   bf_sts_HfDmn.STUP_HFDMN_STS_SELLTTL1 = STUP_HFDMN_STS_SELLTTL1;
   bf_sts_HfDmn.STUP_HFDMN_STS_SELLTTL2 = STUP_HFDMN_STS_SELLTTL2;
   bf_sts_HfDmn.STUP_HFDMN_STS_SELLTTL3 = STUP_HFDMN_STS_SELLTTL3;
   bf_sts_HfDmn.STUP_HFDMN_STS_SELLTTL4 = STUP_HFDMN_STS_SELLTTL4;
   bf_sts_HfDmn.STUP_HFDMN_STS_SELLTTL5 = STUP_HFDMN_STS_SELLTTL5;
   bf_sts_HfDmn.STUP_HFDMN_STS_SELPRO1 = STUP_HFDMN_STS_SELPRO1;
   bf_sts_HfDmn.STUP_HFDMN_STS_SELPRO2 = STUP_HFDMN_STS_SELPRO2;
   bf_sts_HfDmn.STUP_HFDMN_STS_SELPRO3 = STUP_HFDMN_STS_SELPRO3;
   bf_sts_HfDmn.STUP_HFDMN_STS_SELPRO4 = STUP_HFDMN_STS_SELPRO4;
   bf_sts_HfDmn.STUP_HFDMN_STS_SELPRO5 = STUP_HFDMN_STS_SELPRO5;
   bf_sts_HfDmn.STUP_HFDMN_STS_SELBT1 = STUP_HFDMN_STS_SELBT1;
   bf_sts_HfDmn.STUP_HFDMN_STS_SELBT2 = STUP_HFDMN_STS_SELBT2;
   bf_sts_HfDmn.STUP_HFDMN_STS_SELBT3 = STUP_HFDMN_STS_SELBT3;
   bf_sts_HfDmn.STUP_HFDMN_STS_SELBT4 = STUP_HFDMN_STS_SELBT4;
   bf_sts_HfDmn.STUP_HFDMN_STS_SELBT5 = STUP_HFDMN_STS_SELBT5;
   bf_sts_HfDmn.STUP_HFDMN_STS_SELTELNAME = STUP_HFDMN_STS_SELTELNAME;
   bf_sts_HfDmn.STUP_HFDMN_STR_LSTADDNEW = STUP_HFDMN_STR_LSTADDNEW;
   bf_sts_HfDmn.STUP_HFDMN_STR_LSTDEL = STUP_HFDMN_STR_LSTDEL;
   bf_sts_HfDmn.STUP_HFDMN_STR_LSTDTL = STUP_HFDMN_STR_LSTDTL;
   bf_sts_HfDmn.STUP_HFDMN_STR_LSTTTL = STUP_HFDMN_STR_LSTTTL;
   bf_sts_HfDmn.STUP_HFDMN_STR_SELADDNEW = STUP_HFDMN_STR_SELADDNEW;
   bf_sts_HfDmn.STUP_HFDMN_STR_SELCON = STUP_HFDMN_STR_SELCON;
   bf_sts_HfDmn.STUP_HFDMN_STR_SELDISCON = STUP_HFDMN_STR_SELDISCON;
   bf_sts_HfDmn.STUP_HFDMN_STR_SELTTL = STUP_HFDMN_STR_SELTTL;
   newHfDmnMode = Number(bf_sts_HfDmn.STUP_HFDMN_STS_MODE);
   if(nCurrentMode == N_MODE_BL_DMN || nCurrentMode == N_MODE_BL_AU)
   {
      fc_com_HfDmnUpdBtn();
      fc_com_HfDmnUpdSts();
   }
}
function objEventStsUpdHfDtlHdlr(STUP_HFDTL_BTN_BACK, STUP_HFDTL_BTN_HEADUNIT, STUP_HFDTL_BTN_DEVICE, STUP_HFDTL_BTN_DEFAULT, STUP_HFDTL_STS_NAME, STUP_HFDTL_STS_ADDRESS, STUP_HFDTL_STS_PHONENUM, STUP_HFDTL_STR_TTL, STUP_HFDTL_STR_NAME, STUP_HFDTL_STR_ADDRESS, STUP_HFDTL_STR_PHONENUM, STUP_HFDTL_STR_CONNECTION, STUP_HFDTL_STR_PLAYER, STUP_HFDTL_STR_HEADUNIT, STUP_HFDTL_STR_DEVICE, STUP_HFDTL_STR_DEFAULT)
{
   bf_sts_HfDtl.STUP_HFDTL_BTN_BACK = STUP_HFDTL_BTN_BACK;
   bf_sts_HfDtl.STUP_HFDTL_BTN_HEADUNIT = STUP_HFDTL_BTN_HEADUNIT;
   bf_sts_HfDtl.STUP_HFDTL_BTN_DEVICE = STUP_HFDTL_BTN_DEVICE;
   bf_sts_HfDtl.STUP_HFDTL_BTN_DEFAULT = STUP_HFDTL_BTN_DEFAULT;
   bf_sts_HfDtl.STUP_HFDTL_STS_NAME = STUP_HFDTL_STS_NAME;
   bf_sts_HfDtl.STUP_HFDTL_STS_ADDRESS = STUP_HFDTL_STS_ADDRESS;
   bf_sts_HfDtl.STUP_HFDTL_STS_PHONENUM = STUP_HFDTL_STS_PHONENUM;
   bf_sts_HfDtl.STUP_HFDTL_STR_TTL = STUP_HFDTL_STR_TTL;
   bf_sts_HfDtl.STUP_HFDTL_STR_NAME = STUP_HFDTL_STR_NAME;
   bf_sts_HfDtl.STUP_HFDTL_STR_ADDRESS = STUP_HFDTL_STR_ADDRESS;
   bf_sts_HfDtl.STUP_HFDTL_STR_PHONENUM = STUP_HFDTL_STR_PHONENUM;
   bf_sts_HfDtl.STUP_HFDTL_STR_CONNECTION = STUP_HFDTL_STR_CONNECTION;
   bf_sts_HfDtl.STUP_HFDTL_STR_PLAYER = STUP_HFDTL_STR_PLAYER;
   bf_sts_HfDtl.STUP_HFDTL_STR_HEADUNIT = STUP_HFDTL_STR_HEADUNIT;
   bf_sts_HfDtl.STUP_HFDTL_STR_DEVICE = STUP_HFDTL_STR_DEVICE;
   bf_sts_HfDtl.STUP_HFDTL_STR_DEFAULT = STUP_HFDTL_STR_DEFAULT;
   if(nCurrentMode == N_MODE_BL_DTL)
   {
      fc_com_HfDtlUpdBtn();
      fc_com_HfDtlUpdSts();
   }
}
function objEventStsUpdHfDinHdlr(STUP_HFDIN_BTN_TEN, STUP_HFDIN_BTN_DEL, STUP_HFDIN_BTN_CON, STUP_HFDIN_BTN_MSG, STUP_HFDIN_BTN_SET, STUP_HFDIN_BTN_ONHK, STUP_HFDIN_BTN_OFFHK, STUP_HFDIN_BTN_MICLV, STUP_HFDIN_STS_MOD, STUP_HFDIN_STS_TELNAME, STUP_HFDIN_STS_INP, STUP_HFDIN_STS_ANT, STUP_HFDIN_STS_BAT, STUP_HFDIN_STS_BLT, STUP_HFDIN_STS_TTL, STUP_HFDIN_STS_CONTTL, STUP_HFDIN_STS_RMA, STUP_HFDIN_STR_CON, STUP_HFDIN_STR_MSG, STUP_HFDIN_STR_SET)
{
   bf_sts_HfDin.STUP_HFDIN_BTN_TEN = STUP_HFDIN_BTN_TEN;
   bf_sts_HfDin.STUP_HFDIN_BTN_DEL = STUP_HFDIN_BTN_DEL;
   bf_sts_HfDin.STUP_HFDIN_BTN_CON = STUP_HFDIN_BTN_CON;
   bf_sts_HfDin.STUP_HFDIN_BTN_MSG = STUP_HFDIN_BTN_MSG;
   bf_sts_HfDin.STUP_HFDIN_BTN_SET = STUP_HFDIN_BTN_SET;
   bf_sts_HfDin.STUP_HFDIN_BTN_ONHK = STUP_HFDIN_BTN_ONHK;
   bf_sts_HfDin.STUP_HFDIN_BTN_OFFHK = STUP_HFDIN_BTN_OFFHK;
   bf_sts_HfDin.STUP_HFDIN_BTN_MICLV = STUP_HFDIN_BTN_MICLV;
   bf_sts_HfDin.STUP_HFDIN_STS_MOD = STUP_HFDIN_STS_MOD;
   bf_sts_HfDin.STUP_HFDIN_STS_TELNAME = STUP_HFDIN_STS_TELNAME;
   bf_sts_HfDin.STUP_HFDIN_STS_INP = STUP_HFDIN_STS_INP;
   bf_sts_HfDin.STUP_HFDIN_STS_ANT = STUP_HFDIN_STS_ANT;
   bf_sts_HfDin.STUP_HFDIN_STS_BAT = STUP_HFDIN_STS_BAT;
   bf_sts_HfDin.STUP_HFDIN_STS_BLT = STUP_HFDIN_STS_BLT;
   bf_sts_HfDin.STUP_HFDIN_STS_TTL = STUP_HFDIN_STS_TTL;
   bf_sts_HfDin.STUP_HFDIN_STS_CONTTL = STUP_HFDIN_STS_CONTTL;
   bf_sts_HfDin.STUP_HFDIN_STS_RMA = STUP_HFDIN_STS_RMA;
   bf_sts_HfDin.STUP_HFDIN_STR_CON = STUP_HFDIN_STR_CON;
   bf_sts_HfDin.STUP_HFDIN_STR_MSG = STUP_HFDIN_STR_MSG;
   bf_sts_HfDin.STUP_HFDIN_STR_SET = STUP_HFDIN_STR_SET;
   CurrentDspMod = Number(bf_sts_HfDin.STUP_HFDIN_STS_MOD);
   if(nCurrentMode == N_MODE_BL_DIN)
   {
      fc_com_HfDinUpdBtn();
      fc_com_HfDinUpdSts();
   }
}
function objEventStsUpdHfConHdlr(STUP_HFCON_STS_MODE, STUP_HFCON_STS_NAME, STUP_HFCON_STS_ADDR, STUP_HFCON_STS_PAS, STUP_HFCON_STS_CON1, STUP_HFCON_STS_CON2, STUP_HFCON_STS_HCON, STUP_HFCON_STS_BCON, STUP_HFCON_STS_SSP1, STUP_HFCON_STS_SSP2, STUP_HFCON_STS_PAB, STUP_HFCON_STR_CAN, STUP_HFCON_STR_ITEM1, STUP_HFCON_STR_ITEM2, STUP_HFCON_STR_ITEM3, STUP_HFCON_STR_TXT1, STUP_HFCON_STR_TXT2, STUP_HFCON_STR_TXT3)
{
   bf_sts_HfCon.STUP_HFCON_STS_MODE = STUP_HFCON_STS_MODE;
   bf_sts_HfCon.STUP_HFCON_STS_NAME = STUP_HFCON_STS_NAME;
   bf_sts_HfCon.STUP_HFCON_STS_ADDR = STUP_HFCON_STS_ADDR;
   bf_sts_HfCon.STUP_HFCON_STS_PAS = STUP_HFCON_STS_PAS;
   bf_sts_HfCon.STUP_HFCON_STS_CON1 = STUP_HFCON_STS_CON1;
   bf_sts_HfCon.STUP_HFCON_STS_CON2 = STUP_HFCON_STS_CON2;
   bf_sts_HfCon.STUP_HFCON_STS_HCON = STUP_HFCON_STS_HCON;
   bf_sts_HfCon.STUP_HFCON_STS_BCON = STUP_HFCON_STS_BCON;
   bf_sts_HfCon.STUP_HFCON_STS_SSP1 = STUP_HFCON_STS_SSP1;
   bf_sts_HfCon.STUP_HFCON_STS_SSP2 = STUP_HFCON_STS_SSP2;
   bf_sts_HfCon.STUP_HFCON_STS_PAB = STUP_HFCON_STS_PAB;
   bf_sts_HfCon.STUP_HFCON_STR_CAN = STUP_HFCON_STR_CAN;
   bf_sts_HfCon.STUP_HFCON_STR_ITEM1 = STUP_HFCON_STR_ITEM1;
   bf_sts_HfCon.STUP_HFCON_STR_ITEM2 = STUP_HFCON_STR_ITEM2;
   bf_sts_HfCon.STUP_HFCON_STR_ITEM3 = STUP_HFCON_STR_ITEM3;
   bf_sts_HfCon.STUP_HFCON_STR_TXT1 = STUP_HFCON_STR_TXT1;
   bf_sts_HfCon.STUP_HFCON_STR_TXT2 = STUP_HFCON_STR_TXT2;
   bf_sts_HfCon.STUP_HFCON_STR_TXT3 = STUP_HFCON_STR_TXT3;
   CurrentDspMod = Number(bf_sts_HfCon.STUP_HFCON_STS_MODE);
   switch(Number(bf_sts_HfCon.STUP_HFCON_STS_MODE))
   {
      case DRW_BLCON_ENT:
      case DRW_BLCON_CON:
         _root.All_HfCon_Mc.gotoAndStop("TOP");
         fc_com_HfConSetHdlr();
         fc_com_HfConSkinChg();
   }
   fc_com_HfConUpdBtn();
   fc_com_HfConUpdSts();
}
function objEventStsUpdHfHstHdlr(STUP_HFHST_BTN_BACK, STUP_HFHST_BTN_ONHK, STUP_HFHST_BTN_OFFHK, STUP_HFHST_BTN_MICLV, STUP_HFHST_BTN_LSTUP, STUP_HFHST_BTN_LSTDN, STUP_HFHST_BTN_SPDDAL, STUP_HFHST_BTN_PHEBK, STUP_HFHST_BTN_OUTCALL, STUP_HFHST_BTN_INCALL, STUP_HFHST_BTN_LST1, STUP_HFHST_BTN_LST2, STUP_HFHST_BTN_LST3, STUP_HFHST_BTN_LST4, STUP_HFHST_BTN_LST5, STUP_HFHST_STS_TTL, STUP_HFHST_STS_ATRANT, STUP_HFHST_STS_ANT, STUP_HFHST_STS_ATRBAT, STUP_HFHST_STS_BAT, STUP_HFHST_STS_ATRBLT, STUP_HFHST_STS_BLT, STUP_HFHST_STS_TELNAME, STUP_HFHST_STS_LSTTTL1, STUP_HFHST_STS_LSTTTL2, STUP_HFHST_STS_LSTTTL3, STUP_HFHST_STS_LSTTTL4, STUP_HFHST_STS_LSTTTL5, STUP_HFHST_STS_LSTNO1, STUP_HFHST_STS_LSTNO2, STUP_HFHST_STS_LSTNO3, STUP_HFHST_STS_LSTNO4, STUP_HFHST_STS_LSTNO5, STUP_HFHST_STS_LSTSIZ, STUP_HFHST_STS_LSTOFS, STUP_HFHST_STS_SCRBAR, STUP_HFHST_STS_RICON1, STUP_HFHST_STS_RICON2, STUP_HFHST_STS_RICON3, STUP_HFHST_STS_RICON4, STUP_HFHST_STS_RICON5, STUP_HFHST_STS_RMA, STUP_HFHST_STS_DATE1, STUP_HFHST_STS_DATE2, STUP_HFHST_STS_DATE3, STUP_HFHST_STS_DATE4, STUP_HFHST_STS_DATE5, STUP_HFHST_STS_TIME1, STUP_HFHST_STS_TIME2, STUP_HFHST_STS_TIME3, STUP_HFHST_STS_TIME4, STUP_HFHST_STS_TIME5, STUP_HFHST_STS_AMPM1, STUP_HFHST_STS_AMPM2, STUP_HFHST_STS_AMPM3, STUP_HFHST_STS_AMPM4, STUP_HFHST_STS_AMPM5, STUP_HFHST_STS_MOD, STUP_HFHST_STR_SPDDAL, STUP_HFHST_STR_PHEBK, STUP_HFHST_STR_OUTCALL, STUP_HFHST_STR_INCALL)
{
   bf_sts_HfHst.STUP_HFHST_BTN_BACK = STUP_HFHST_BTN_BACK;
   bf_sts_HfHst.STUP_HFHST_BTN_ONHK = STUP_HFHST_BTN_ONHK;
   bf_sts_HfHst.STUP_HFHST_BTN_OFFHK = STUP_HFHST_BTN_OFFHK;
   bf_sts_HfHst.STUP_HFHST_BTN_MICLV = STUP_HFHST_BTN_MICLV;
   bf_sts_HfHst.STUP_HFHST_BTN_LSTUP = STUP_HFHST_BTN_LSTUP;
   bf_sts_HfHst.STUP_HFHST_BTN_LSTDN = STUP_HFHST_BTN_LSTDN;
   bf_sts_HfHst.STUP_HFHST_BTN_SPDDAL = STUP_HFHST_BTN_SPDDAL;
   bf_sts_HfHst.STUP_HFHST_BTN_PHEBK = STUP_HFHST_BTN_PHEBK;
   bf_sts_HfHst.STUP_HFHST_BTN_OUTCALL = STUP_HFHST_BTN_OUTCALL;
   bf_sts_HfHst.STUP_HFHST_BTN_INCALL = STUP_HFHST_BTN_INCALL;
   bf_sts_HfHst.STUP_HFHST_BTN_LST1 = STUP_HFHST_BTN_LST1;
   bf_sts_HfHst.STUP_HFHST_BTN_LST2 = STUP_HFHST_BTN_LST2;
   bf_sts_HfHst.STUP_HFHST_BTN_LST3 = STUP_HFHST_BTN_LST3;
   bf_sts_HfHst.STUP_HFHST_BTN_LST4 = STUP_HFHST_BTN_LST4;
   bf_sts_HfHst.STUP_HFHST_BTN_LST5 = STUP_HFHST_BTN_LST5;
   bf_sts_HfHst.STUP_HFHST_STS_TTL = STUP_HFHST_STS_TTL;
   bf_sts_HfHst.STUP_HFHST_STS_ATRANT = STUP_HFHST_STS_ATRANT;
   bf_sts_HfHst.STUP_HFHST_STS_ANT = STUP_HFHST_STS_ANT;
   bf_sts_HfHst.STUP_HFHST_STS_ATRBAT = STUP_HFHST_STS_ATRBAT;
   bf_sts_HfHst.STUP_HFHST_STS_BAT = STUP_HFHST_STS_BAT;
   bf_sts_HfHst.STUP_HFHST_STS_ATRBLT = STUP_HFHST_STS_ATRBLT;
   bf_sts_HfHst.STUP_HFHST_STS_BLT = STUP_HFHST_STS_BLT;
   bf_sts_HfHst.STUP_HFHST_STS_TELNAME = STUP_HFHST_STS_TELNAME;
   bf_sts_HfHst.STUP_HFHST_STS_LSTTTL1 = STUP_HFHST_STS_LSTTTL1;
   bf_sts_HfHst.STUP_HFHST_STS_LSTTTL2 = STUP_HFHST_STS_LSTTTL2;
   bf_sts_HfHst.STUP_HFHST_STS_LSTTTL3 = STUP_HFHST_STS_LSTTTL3;
   bf_sts_HfHst.STUP_HFHST_STS_LSTTTL4 = STUP_HFHST_STS_LSTTTL4;
   bf_sts_HfHst.STUP_HFHST_STS_LSTTTL5 = STUP_HFHST_STS_LSTTTL5;
   bf_sts_HfHst.STUP_HFHST_STS_LSTNO1 = STUP_HFHST_STS_LSTNO1;
   bf_sts_HfHst.STUP_HFHST_STS_LSTNO2 = STUP_HFHST_STS_LSTNO2;
   bf_sts_HfHst.STUP_HFHST_STS_LSTNO3 = STUP_HFHST_STS_LSTNO3;
   bf_sts_HfHst.STUP_HFHST_STS_LSTNO4 = STUP_HFHST_STS_LSTNO4;
   bf_sts_HfHst.STUP_HFHST_STS_LSTNO5 = STUP_HFHST_STS_LSTNO5;
   bf_sts_HfHst.STUP_HFHST_STS_LSTSIZ = STUP_HFHST_STS_LSTSIZ;
   bf_sts_HfHst.STUP_HFHST_STS_LSTOFS = STUP_HFHST_STS_LSTOFS;
   bf_sts_HfHst.STUP_HFHST_STS_SCRBAR = STUP_HFHST_STS_SCRBAR;
   bf_sts_HfHst.STUP_HFHST_STS_RICON1 = STUP_HFHST_STS_RICON1;
   bf_sts_HfHst.STUP_HFHST_STS_RICON2 = STUP_HFHST_STS_RICON2;
   bf_sts_HfHst.STUP_HFHST_STS_RICON3 = STUP_HFHST_STS_RICON3;
   bf_sts_HfHst.STUP_HFHST_STS_RICON4 = STUP_HFHST_STS_RICON4;
   bf_sts_HfHst.STUP_HFHST_STS_RICON5 = STUP_HFHST_STS_RICON5;
   bf_sts_HfHst.STUP_HFHST_STS_RMA = STUP_HFHST_STS_RMA;
   bf_sts_HfHst.STUP_HFHST_STS_DATE1 = STUP_HFHST_STS_DATE1;
   bf_sts_HfHst.STUP_HFHST_STS_DATE2 = STUP_HFHST_STS_DATE2;
   bf_sts_HfHst.STUP_HFHST_STS_DATE3 = STUP_HFHST_STS_DATE3;
   bf_sts_HfHst.STUP_HFHST_STS_DATE4 = STUP_HFHST_STS_DATE4;
   bf_sts_HfHst.STUP_HFHST_STS_DATE5 = STUP_HFHST_STS_DATE5;
   bf_sts_HfHst.STUP_HFHST_STS_TIME1 = STUP_HFHST_STS_TIME1;
   bf_sts_HfHst.STUP_HFHST_STS_TIME2 = STUP_HFHST_STS_TIME2;
   bf_sts_HfHst.STUP_HFHST_STS_TIME3 = STUP_HFHST_STS_TIME3;
   bf_sts_HfHst.STUP_HFHST_STS_TIME4 = STUP_HFHST_STS_TIME4;
   bf_sts_HfHst.STUP_HFHST_STS_TIME5 = STUP_HFHST_STS_TIME5;
   bf_sts_HfHst.STUP_HFHST_STS_AMPM1 = STUP_HFHST_STS_AMPM1;
   bf_sts_HfHst.STUP_HFHST_STS_AMPM2 = STUP_HFHST_STS_AMPM2;
   bf_sts_HfHst.STUP_HFHST_STS_AMPM3 = STUP_HFHST_STS_AMPM3;
   bf_sts_HfHst.STUP_HFHST_STS_AMPM4 = STUP_HFHST_STS_AMPM4;
   bf_sts_HfHst.STUP_HFHST_STS_AMPM5 = STUP_HFHST_STS_AMPM5;
   bf_sts_HfHst.STUP_HFHST_STS_MOD = STUP_HFHST_STS_MOD;
   bf_sts_HfHst.STUP_HFHST_STR_SPDDAL = STUP_HFHST_STR_SPDDAL;
   bf_sts_HfHst.STUP_HFHST_STR_PHEBK = STUP_HFHST_STR_PHEBK;
   bf_sts_HfHst.STUP_HFHST_STR_OUTCALL = STUP_HFHST_STR_OUTCALL;
   bf_sts_HfHst.STUP_HFHST_STR_INCALL = STUP_HFHST_STR_INCALL;
   newHfHstMode = Number(bf_sts_HfHst.STUP_HFHST_STS_MOD);
   fc_com_HfHstUpdBtn();
   fc_com_HfHstUpdSts();
}
function objEventStsUpdHfPblHdlr(STUP_HFPBL_BTN_ONHK, STUP_HFPBL_BTN_OFFHK, STUP_HFPBL_BTN_MICLV, STUP_HFPBL_BTN_LSTUP, STUP_HFPBL_BTN_LSTDN, STUP_HFPBL_BTN_SRHUP, STUP_HFPBL_BTN_SRHDN, STUP_HFPBL_BTN_SPDDAL, STUP_HFPBL_BTN_PHEBK, STUP_HFPBL_BTN_OUTCALL, STUP_HFPBL_BTN_INCALL, STUP_HFPBL_BTN_DELALL, STUP_HFPBL_BTN_TRS, STUP_HFPBL_BTN_LST1, STUP_HFPBL_BTN_LST2, STUP_HFPBL_BTN_LST3, STUP_HFPBL_BTN_LST4, STUP_HFPBL_BTN_LST5, STUP_HFPBL_BTN_DTL1, STUP_HFPBL_BTN_DTL2, STUP_HFPBL_BTN_DTL3, STUP_HFPBL_BTN_DTL4, STUP_HFPBL_STS_MODE, STUP_HFPBL_STS_TTL, STUP_HFPBL_STS_ATRANT, STUP_HFPBL_STS_ANT, STUP_HFPBL_STS_ATRBAT, STUP_HFPBL_STS_BAT, STUP_HFPBL_STS_ATRBLT, STUP_HFPBL_STS_BLT, STUP_HFPBL_STS_TELNAME, STUP_HFPBL_STS_LSTTTL1, STUP_HFPBL_STS_LSTTTL2, STUP_HFPBL_STS_LSTTTL3, STUP_HFPBL_STS_LSTTTL4, STUP_HFPBL_STS_LSTTTL5, STUP_HFPBL_STS_LSTSIZ, STUP_HFPBL_STS_LSTOFS, STUP_HFPBL_STS_SCRBAR, STUP_HFPBL_STS_SRHIDX, STUP_HFPBL_STS_PHKNM, STUP_HFPBL_STS_KIND1, STUP_HFPBL_STS_KIND2, STUP_HFPBL_STS_KIND3, STUP_HFPBL_STS_KIND4, STUP_HFPBL_STS_ICN1, STUP_HFPBL_STS_ICN2, STUP_HFPBL_STS_ICN3, STUP_HFPBL_STS_ICN4, STUP_HFPBL_STS_LSTDTL1, STUP_HFPBL_STS_LSTDTL2, STUP_HFPBL_STS_LSTDTL3, STUP_HFPBL_STS_LSTDTL4, STUP_HFPBL_STS_RMA, STUP_HFPBL_STR_SPDDAL, STUP_HFPBL_STR_PHEBK, STUP_HFPBL_STR_OUTCALL, STUP_HFPBL_STR_INCALL, STUP_HFPBL_STR_DATATRS, STUP_HFPBL_STR_DELALL, STUP_HFPBL_BTN_BACK)
{
   bf_sts_HfPbl.STUP_HFPBL_BTN_ONHK = STUP_HFPBL_BTN_ONHK;
   bf_sts_HfPbl.STUP_HFPBL_BTN_OFFHK = STUP_HFPBL_BTN_OFFHK;
   bf_sts_HfPbl.STUP_HFPBL_BTN_MICLV = STUP_HFPBL_BTN_MICLV;
   bf_sts_HfPbl.STUP_HFPBL_BTN_LSTUP = STUP_HFPBL_BTN_LSTUP;
   bf_sts_HfPbl.STUP_HFPBL_BTN_LSTDN = STUP_HFPBL_BTN_LSTDN;
   bf_sts_HfPbl.STUP_HFPBL_BTN_SRHUP = STUP_HFPBL_BTN_SRHUP;
   bf_sts_HfPbl.STUP_HFPBL_BTN_SRHDN = STUP_HFPBL_BTN_SRHDN;
   bf_sts_HfPbl.STUP_HFPBL_BTN_SPDDAL = STUP_HFPBL_BTN_SPDDAL;
   bf_sts_HfPbl.STUP_HFPBL_BTN_PHEBK = STUP_HFPBL_BTN_PHEBK;
   bf_sts_HfPbl.STUP_HFPBL_BTN_OUTCALL = STUP_HFPBL_BTN_OUTCALL;
   bf_sts_HfPbl.STUP_HFPBL_BTN_INCALL = STUP_HFPBL_BTN_INCALL;
   bf_sts_HfPbl.STUP_HFPBL_BTN_DELALL = STUP_HFPBL_BTN_DELALL;
   bf_sts_HfPbl.STUP_HFPBL_BTN_TRS = STUP_HFPBL_BTN_TRS;
   bf_sts_HfPbl.STUP_HFPBL_BTN_LST1 = STUP_HFPBL_BTN_LST1;
   bf_sts_HfPbl.STUP_HFPBL_BTN_LST2 = STUP_HFPBL_BTN_LST2;
   bf_sts_HfPbl.STUP_HFPBL_BTN_LST3 = STUP_HFPBL_BTN_LST3;
   bf_sts_HfPbl.STUP_HFPBL_BTN_LST4 = STUP_HFPBL_BTN_LST4;
   bf_sts_HfPbl.STUP_HFPBL_BTN_LST5 = STUP_HFPBL_BTN_LST5;
   bf_sts_HfPbl.STUP_HFPBL_BTN_DTL1 = STUP_HFPBL_BTN_DTL1;
   bf_sts_HfPbl.STUP_HFPBL_BTN_DTL2 = STUP_HFPBL_BTN_DTL2;
   bf_sts_HfPbl.STUP_HFPBL_BTN_DTL3 = STUP_HFPBL_BTN_DTL3;
   bf_sts_HfPbl.STUP_HFPBL_BTN_DTL4 = STUP_HFPBL_BTN_DTL4;
   bf_sts_HfPbl.STUP_HFPBL_STS_MODE = STUP_HFPBL_STS_MODE;
   bf_sts_HfPbl.STUP_HFPBL_STS_TTL = STUP_HFPBL_STS_TTL;
   bf_sts_HfPbl.STUP_HFPBL_STS_ATRANT = STUP_HFPBL_STS_ATRANT;
   bf_sts_HfPbl.STUP_HFPBL_STS_ANT = STUP_HFPBL_STS_ANT;
   bf_sts_HfPbl.STUP_HFPBL_STS_ATRBAT = STUP_HFPBL_STS_ATRBAT;
   bf_sts_HfPbl.STUP_HFPBL_STS_BAT = STUP_HFPBL_STS_BAT;
   bf_sts_HfPbl.STUP_HFPBL_STS_ATRBLT = STUP_HFPBL_STS_ATRBLT;
   bf_sts_HfPbl.STUP_HFPBL_STS_BLT = STUP_HFPBL_STS_BLT;
   bf_sts_HfPbl.STUP_HFPBL_STS_TELNAME = STUP_HFPBL_STS_TELNAME;
   bf_sts_HfPbl.STUP_HFPBL_STS_LSTTTL1 = STUP_HFPBL_STS_LSTTTL1;
   bf_sts_HfPbl.STUP_HFPBL_STS_LSTTTL2 = STUP_HFPBL_STS_LSTTTL2;
   bf_sts_HfPbl.STUP_HFPBL_STS_LSTTTL3 = STUP_HFPBL_STS_LSTTTL3;
   bf_sts_HfPbl.STUP_HFPBL_STS_LSTTTL4 = STUP_HFPBL_STS_LSTTTL4;
   bf_sts_HfPbl.STUP_HFPBL_STS_LSTTTL5 = STUP_HFPBL_STS_LSTTTL5;
   bf_sts_HfPbl.STUP_HFPBL_STS_LSTSIZ = STUP_HFPBL_STS_LSTSIZ;
   bf_sts_HfPbl.STUP_HFPBL_STS_LSTOFS = STUP_HFPBL_STS_LSTOFS;
   bf_sts_HfPbl.STUP_HFPBL_STS_SCRBAR = STUP_HFPBL_STS_SCRBAR;
   bf_sts_HfPbl.STUP_HFPBL_STS_SRHIDX = STUP_HFPBL_STS_SRHIDX;
   bf_sts_HfPbl.STUP_HFPBL_STS_PHKNM = STUP_HFPBL_STS_PHKNM;
   bf_sts_HfPbl.STUP_HFPBL_STS_KIND1 = STUP_HFPBL_STS_KIND1;
   bf_sts_HfPbl.STUP_HFPBL_STS_KIND2 = STUP_HFPBL_STS_KIND2;
   bf_sts_HfPbl.STUP_HFPBL_STS_KIND3 = STUP_HFPBL_STS_KIND3;
   bf_sts_HfPbl.STUP_HFPBL_STS_KIND4 = STUP_HFPBL_STS_KIND4;
   bf_sts_HfPbl.STUP_HFPBL_STS_ICN1 = STUP_HFPBL_STS_ICN1;
   bf_sts_HfPbl.STUP_HFPBL_STS_ICN2 = STUP_HFPBL_STS_ICN2;
   bf_sts_HfPbl.STUP_HFPBL_STS_ICN3 = STUP_HFPBL_STS_ICN3;
   bf_sts_HfPbl.STUP_HFPBL_STS_ICN4 = STUP_HFPBL_STS_ICN4;
   bf_sts_HfPbl.STUP_HFPBL_STS_LSTDTL1 = STUP_HFPBL_STS_LSTDTL1;
   bf_sts_HfPbl.STUP_HFPBL_STS_LSTDTL2 = STUP_HFPBL_STS_LSTDTL2;
   bf_sts_HfPbl.STUP_HFPBL_STS_LSTDTL3 = STUP_HFPBL_STS_LSTDTL3;
   bf_sts_HfPbl.STUP_HFPBL_STS_LSTDTL4 = STUP_HFPBL_STS_LSTDTL4;
   bf_sts_HfPbl.STUP_HFPBL_STS_RMA = STUP_HFPBL_STS_RMA;
   bf_sts_HfPbl.STUP_HFPBL_STR_SPDDAL = STUP_HFPBL_STR_SPDDAL;
   bf_sts_HfPbl.STUP_HFPBL_STR_PHEBK = STUP_HFPBL_STR_PHEBK;
   bf_sts_HfPbl.STUP_HFPBL_STR_OUTCALL = STUP_HFPBL_STR_OUTCALL;
   bf_sts_HfPbl.STUP_HFPBL_STR_INCALL = STUP_HFPBL_STR_INCALL;
   bf_sts_HfPbl.STUP_HFPBL_STR_DATATRS = STUP_HFPBL_STR_DATATRS;
   bf_sts_HfPbl.STUP_HFPBL_STR_DELALL = STUP_HFPBL_STR_DELALL;
   bf_sts_HfPbl.STUP_HFPBL_BTN_BACK = STUP_HFPBL_BTN_BACK;
   CurrentDspMod = Number(bf_sts_HfPbl.STUP_HFPBL_STS_MODE);
   fc_com_HfPblUpdBtn();
   fc_com_HfPblUpdSts();
}
function objEventStsUpdHfOdlHdlr(STUP_HFODL_BTN_ONHK, STUP_HFODL_BTN_OFFHK, STUP_HFODL_BTN_MICLV, STUP_HFODL_BTN_LSTUP, STUP_HFODL_BTN_LSTDN, STUP_HFODL_BTN_SPDDAL, STUP_HFODL_BTN_PHEBK, STUP_HFODL_BTN_OUTCALL, STUP_HFODL_BTN_INCALL, STUP_HFODL_BTN_DELALL, STUP_HFODL_BTN_LST1, STUP_HFODL_BTN_LST2, STUP_HFODL_BTN_LST3, STUP_HFODL_BTN_LST4, STUP_HFODL_BTN_LST5, STUP_HFODL_STS_TELNAME, STUP_HFODL_STS_ATRANT, STUP_HFODL_STS_ANT, STUP_HFODL_STS_ATRBAT, STUP_HFODL_STS_BAT, STUP_HFODL_STS_ATRBLT, STUP_HFODL_STS_BLT, STUP_HFODL_STS_TTL, STUP_HFODL_STS_LSTTTL1, STUP_HFODL_STS_LSTTTL2, STUP_HFODL_STS_LSTTTL3, STUP_HFODL_STS_LSTTTL4, STUP_HFODL_STS_LSTTTL5, STUP_HFODL_STS_LSTNO1, STUP_HFODL_STS_LSTNO2, STUP_HFODL_STS_LSTNO3, STUP_HFODL_STS_LSTNO4, STUP_HFODL_STS_LSTNO5, STUP_HFODL_STS_LSTCNT, STUP_HFODL_STS_LSTPOS, STUP_HFODL_STS_RMA, STUP_HFODL_STS_CURMOD, STUP_HFODL_STS_LSTOFS, STUP_HFODL_STS_LSTSIZ, STUP_HFODL_STR_SPDDAL, STUP_HFODL_STR_PHEBK, STUP_HFODL_STR_OUTCALL, STUP_HFODL_STR_INCALL, STUP_HFODL_STR_DELALL, STUP_HFODL_BTN_BACK)
{
   bf_sts_HfOdl.STUP_HFODL_BTN_ONHK = STUP_HFODL_BTN_ONHK;
   bf_sts_HfOdl.STUP_HFODL_BTN_OFFHK = STUP_HFODL_BTN_OFFHK;
   bf_sts_HfOdl.STUP_HFODL_BTN_MICLV = STUP_HFODL_BTN_MICLV;
   bf_sts_HfOdl.STUP_HFODL_BTN_LSTUP = STUP_HFODL_BTN_LSTUP;
   bf_sts_HfOdl.STUP_HFODL_BTN_LSTDN = STUP_HFODL_BTN_LSTDN;
   bf_sts_HfOdl.STUP_HFODL_BTN_SPDDAL = STUP_HFODL_BTN_SPDDAL;
   bf_sts_HfOdl.STUP_HFODL_BTN_PHEBK = STUP_HFODL_BTN_PHEBK;
   bf_sts_HfOdl.STUP_HFODL_BTN_OUTCALL = STUP_HFODL_BTN_OUTCALL;
   bf_sts_HfOdl.STUP_HFODL_BTN_INCALL = STUP_HFODL_BTN_INCALL;
   bf_sts_HfOdl.STUP_HFODL_BTN_DELALL = STUP_HFODL_BTN_DELALL;
   bf_sts_HfOdl.STUP_HFODL_BTN_LST1 = STUP_HFODL_BTN_LST1;
   bf_sts_HfOdl.STUP_HFODL_BTN_LST2 = STUP_HFODL_BTN_LST2;
   bf_sts_HfOdl.STUP_HFODL_BTN_LST3 = STUP_HFODL_BTN_LST3;
   bf_sts_HfOdl.STUP_HFODL_BTN_LST4 = STUP_HFODL_BTN_LST4;
   bf_sts_HfOdl.STUP_HFODL_BTN_LST5 = STUP_HFODL_BTN_LST5;
   bf_sts_HfOdl.STUP_HFODL_STS_TELNAME = STUP_HFODL_STS_TELNAME;
   bf_sts_HfOdl.STUP_HFODL_STS_ATRANT = STUP_HFODL_STS_ATRANT;
   bf_sts_HfOdl.STUP_HFODL_STS_ANT = STUP_HFODL_STS_ANT;
   bf_sts_HfOdl.STUP_HFODL_STS_ATRBAT = STUP_HFODL_STS_ATRBAT;
   bf_sts_HfOdl.STUP_HFODL_STS_BAT = STUP_HFODL_STS_BAT;
   bf_sts_HfOdl.STUP_HFODL_STS_ATRBLT = STUP_HFODL_STS_ATRBLT;
   bf_sts_HfOdl.STUP_HFODL_STS_BLT = STUP_HFODL_STS_BLT;
   bf_sts_HfOdl.STUP_HFODL_STS_TTL = STUP_HFODL_STS_TTL;
   bf_sts_HfOdl.STUP_HFODL_STS_LSTTTL1 = STUP_HFODL_STS_LSTTTL1;
   bf_sts_HfOdl.STUP_HFODL_STS_LSTTTL2 = STUP_HFODL_STS_LSTTTL2;
   bf_sts_HfOdl.STUP_HFODL_STS_LSTTTL3 = STUP_HFODL_STS_LSTTTL3;
   bf_sts_HfOdl.STUP_HFODL_STS_LSTTTL4 = STUP_HFODL_STS_LSTTTL4;
   bf_sts_HfOdl.STUP_HFODL_STS_LSTTTL5 = STUP_HFODL_STS_LSTTTL5;
   bf_sts_HfOdl.STUP_HFODL_STS_LSTNO1 = STUP_HFODL_STS_LSTNO1;
   bf_sts_HfOdl.STUP_HFODL_STS_LSTNO2 = STUP_HFODL_STS_LSTNO2;
   bf_sts_HfOdl.STUP_HFODL_STS_LSTNO3 = STUP_HFODL_STS_LSTNO3;
   bf_sts_HfOdl.STUP_HFODL_STS_LSTNO4 = STUP_HFODL_STS_LSTNO4;
   bf_sts_HfOdl.STUP_HFODL_STS_LSTNO5 = STUP_HFODL_STS_LSTNO5;
   bf_sts_HfOdl.STUP_HFODL_STS_LSTCNT = STUP_HFODL_STS_LSTCNT;
   bf_sts_HfOdl.STUP_HFODL_STS_LSTPOS = STUP_HFODL_STS_LSTPOS;
   bf_sts_HfOdl.STUP_HFODL_STS_RMA = STUP_HFODL_STS_RMA;
   bf_sts_HfOdl.STUP_HFODL_STS_CURMOD = STUP_HFODL_STS_CURMOD;
   bf_sts_HfOdl.STUP_HFODL_STS_LSTOFS = STUP_HFODL_STS_LSTOFS;
   bf_sts_HfOdl.STUP_HFODL_STS_LSTSIZ = STUP_HFODL_STS_LSTSIZ;
   bf_sts_HfOdl.STUP_HFODL_STR_SPDDAL = STUP_HFODL_STR_SPDDAL;
   bf_sts_HfOdl.STUP_HFODL_STR_PHEBK = STUP_HFODL_STR_PHEBK;
   bf_sts_HfOdl.STUP_HFODL_STR_OUTCALL = STUP_HFODL_STR_OUTCALL;
   bf_sts_HfOdl.STUP_HFODL_STR_INCALL = STUP_HFODL_STR_INCALL;
   bf_sts_HfOdl.STUP_HFODL_STR_DELALL = STUP_HFODL_STR_DELALL;
   bf_sts_HfOdl.STUP_HFODL_BTN_BACK = STUP_HFODL_BTN_BACK;
   fc_com_HfOdlUpdBtn();
   fc_com_HfOdlUpdSts();
}
function objEventStsUpdHfCnfHdlr(STUP_HFCNF_BTN_DEL, STUP_HFCNF_BTN_ONHK, STUP_HFCNF_BTN_OFFHK, STUP_HFCNF_BTN_MICLV, STUP_HFCNF_BTN_SPD, STUP_HFCNF_STS_TELNAME, STUP_HFCNF_STS_ATRANT, STUP_HFCNF_STS_ANT, STUP_HFCNF_STS_ATRBAT, STUP_HFCNF_STS_BAT, STUP_HFCNF_STS_ATRBLT, STUP_HFCNF_STS_BLT, STUP_HFCNF_STS_TTL, STUP_HFCNF_STS_KIND, STUP_HFCNF_STS_ICON, STUP_HFCNF_STS_NUM, STUP_HFCNF_STS_NAME, STUP_HFCNF_STR_DEL, STUP_HFCNF_STS_RMA, STUP_HFCNF_STR_ADDTOSPD, STUP_HFCNF_BTN_BACK)
{
   bf_sts_HfCnf.STUP_HFCNF_BTN_DEL = STUP_HFCNF_BTN_DEL;
   bf_sts_HfCnf.STUP_HFCNF_BTN_ONHK = STUP_HFCNF_BTN_ONHK;
   bf_sts_HfCnf.STUP_HFCNF_BTN_OFFHK = STUP_HFCNF_BTN_OFFHK;
   bf_sts_HfCnf.STUP_HFCNF_BTN_MICLV = STUP_HFCNF_BTN_MICLV;
   bf_sts_HfCnf.STUP_HFCNF_BTN_SPD = STUP_HFCNF_BTN_SPD;
   bf_sts_HfCnf.STUP_HFCNF_STS_TELNAME = STUP_HFCNF_STS_TELNAME;
   bf_sts_HfCnf.STUP_HFCNF_STS_ATRANT = STUP_HFCNF_STS_ATRANT;
   bf_sts_HfCnf.STUP_HFCNF_STS_ANT = STUP_HFCNF_STS_ANT;
   bf_sts_HfCnf.STUP_HFCNF_STS_ATRBAT = STUP_HFCNF_STS_ATRBAT;
   bf_sts_HfCnf.STUP_HFCNF_STS_BAT = STUP_HFCNF_STS_BAT;
   bf_sts_HfCnf.STUP_HFCNF_STS_ATRBLT = STUP_HFCNF_STS_ATRBLT;
   bf_sts_HfCnf.STUP_HFCNF_STS_BLT = STUP_HFCNF_STS_BLT;
   bf_sts_HfCnf.STUP_HFCNF_STS_TTL = STUP_HFCNF_STS_TTL;
   bf_sts_HfCnf.STUP_HFCNF_STS_KIND = STUP_HFCNF_STS_KIND;
   bf_sts_HfCnf.STUP_HFCNF_STS_ICON = STUP_HFCNF_STS_ICON;
   bf_sts_HfCnf.STUP_HFCNF_STS_NUM = STUP_HFCNF_STS_NUM;
   bf_sts_HfCnf.STUP_HFCNF_STS_NAME = STUP_HFCNF_STS_NAME;
   bf_sts_HfCnf.STUP_HFCNF_STR_DEL = STUP_HFCNF_STR_DEL;
   bf_sts_HfCnf.STUP_HFCNF_STS_RMA = STUP_HFCNF_STS_RMA;
   bf_sts_HfCnf.STUP_HFCNF_STR_ADDTOSPD = STUP_HFCNF_STR_ADDTOSPD;
   bf_sts_HfCnf.STUP_HFCNF_BTN_BACK = STUP_HFCNF_BTN_BACK;
   fc_com_HfCnfUpdBtn();
   fc_com_HfCnfUpdSts();
}
function objEventStsUpdHfmVolHdlr(STUP_HFMVOL_BTN_MSGVOLON, STUP_HFMVOL_BTN_MSGVOLOFF, STUP_HFMVOL_BTN_MSGVOLDN, STUP_HFMVOL_BTN_MSGVOLUP, STUP_HFMVOL_BTN_RDVOLPRE, STUP_HFMVOL_BTN_RDVOLNXT, STUP_HFMVOL_STS_VOLVAL, STUP_HFMVOL_STS_RDVAL, STUP_HFMVOL_STR_MSGVOLON, STUP_HFMVOL_STR_MSGVOLOFF, STUP_HFMVOL_STR_DEFAULT, STUP_HFMVOL_STR_TIL, STUP_HFMVOL_STR_STS1L1, STUP_HFMVOL_STR_STS1L2, STUP_HFMVOL_STR_STS1L3, STUP_HFMVOL_STR_STS2L1, STUP_HFMVOL_STR_STS2L2, STUP_HFMVOL_STR_STS2L3, STUP_HFMVOL_STR_STS3L1, STUP_HFMVOL_STR_STS3L2, STUP_HFMVOL_STR_STS3L3, STUP_HFMVOL_BTN_BACK, STUP_HFMVOL_BTN_DEFAULT)
{
   bf_sts_HfmVol.STUP_HFMVOL_BTN_MSGVOLON = STUP_HFMVOL_BTN_MSGVOLON;
   bf_sts_HfmVol.STUP_HFMVOL_BTN_MSGVOLOFF = STUP_HFMVOL_BTN_MSGVOLOFF;
   bf_sts_HfmVol.STUP_HFMVOL_BTN_MSGVOLDN = STUP_HFMVOL_BTN_MSGVOLDN;
   bf_sts_HfmVol.STUP_HFMVOL_BTN_MSGVOLUP = STUP_HFMVOL_BTN_MSGVOLUP;
   bf_sts_HfmVol.STUP_HFMVOL_BTN_RDVOLPRE = STUP_HFMVOL_BTN_RDVOLPRE;
   bf_sts_HfmVol.STUP_HFMVOL_BTN_RDVOLNXT = STUP_HFMVOL_BTN_RDVOLNXT;
   bf_sts_HfmVol.STUP_HFMVOL_STS_VOLVAL = STUP_HFMVOL_STS_VOLVAL;
   bf_sts_HfmVol.STUP_HFMVOL_STS_RDVAL = STUP_HFMVOL_STS_RDVAL;
   bf_sts_HfmVol.STUP_HFMVOL_STR_MSGVOLON = STUP_HFMVOL_STR_MSGVOLON;
   bf_sts_HfmVol.STUP_HFMVOL_STR_MSGVOLOFF = STUP_HFMVOL_STR_MSGVOLOFF;
   bf_sts_HfmVol.STUP_HFMVOL_STR_DEFAULT = STUP_HFMVOL_STR_DEFAULT;
   bf_sts_HfmVol.STUP_HFMVOL_STR_TIL = STUP_HFMVOL_STR_TIL;
   bf_sts_HfmVol.STUP_HFMVOL_STR_STS1L1 = STUP_HFMVOL_STR_STS1L1;
   bf_sts_HfmVol.STUP_HFMVOL_STR_STS1L2 = STUP_HFMVOL_STR_STS1L2;
   bf_sts_HfmVol.STUP_HFMVOL_STR_STS1L3 = STUP_HFMVOL_STR_STS1L3;
   bf_sts_HfmVol.STUP_HFMVOL_STR_STS2L1 = STUP_HFMVOL_STR_STS2L1;
   bf_sts_HfmVol.STUP_HFMVOL_STR_STS2L2 = STUP_HFMVOL_STR_STS2L2;
   bf_sts_HfmVol.STUP_HFMVOL_STR_STS2L3 = STUP_HFMVOL_STR_STS2L3;
   bf_sts_HfmVol.STUP_HFMVOL_STR_STS3L1 = STUP_HFMVOL_STR_STS3L1;
   bf_sts_HfmVol.STUP_HFMVOL_STR_STS3L2 = STUP_HFMVOL_STR_STS3L2;
   bf_sts_HfmVol.STUP_HFMVOL_STR_STS3L3 = STUP_HFMVOL_STR_STS3L3;
   bf_sts_HfmVol.STUP_HFMVOL_BTN_BACK = STUP_HFMVOL_BTN_BACK;
   bf_sts_HfmVol.STUP_HFMVOL_BTN_DEFAULT = STUP_HFMVOL_BTN_DEFAULT;
   fc_com_HfmVolUpdBtn();
   fc_com_HfmVolUpdSts();
}
function objEventStsUpdHmsHdlr(STUP_HMS_BTN_VOMSET, STUP_HMS_BTN_TRANSON, STUP_HMS_BTN_TRANSOFF, STUP_HMS_BTN_POPON, STUP_HMS_BTN_POPOFF, STUP_HMS_BTN_AURDON, STUP_HMS_BTN_AURDOFF, STUP_HMS_STR_TRANSON, STUP_HMS_STR_TRANSOFF, STUP_HMS_STR_POPON, STUP_HMS_STR_POPOFF, STUP_HMS_STR_AURDON, STUP_HMS_STR_AURDOFF, STUP_HMS_STR_VOMSET, STUP_HMS_STR_DEFAULT, STUP_HMS_STR_MSGSET, STUP_HMS_STR_AUTRN1, STUP_HMS_STR_AUTRN2, STUP_HMS_STR_AUTRN3, STUP_HMS_STR_PUP1, STUP_HMS_STR_PUP2, STUP_HMS_STR_PUP3, STUP_HMS_STR_AREAD, STUP_HMS_BTN_BACK, STUP_HMS_BTN_DEFAULT)
{
   bf_sts_Hms.STUP_HMS_BTN_VOMSET = STUP_HMS_BTN_VOMSET;
   bf_sts_Hms.STUP_HMS_BTN_TRANSON = STUP_HMS_BTN_TRANSON;
   bf_sts_Hms.STUP_HMS_BTN_TRANSOFF = STUP_HMS_BTN_TRANSOFF;
   bf_sts_Hms.STUP_HMS_BTN_POPON = STUP_HMS_BTN_POPON;
   bf_sts_Hms.STUP_HMS_BTN_POPOFF = STUP_HMS_BTN_POPOFF;
   bf_sts_Hms.STUP_HMS_BTN_AURDON = STUP_HMS_BTN_AURDON;
   bf_sts_Hms.STUP_HMS_BTN_AURDOFF = STUP_HMS_BTN_AURDOFF;
   bf_sts_Hms.STUP_HMS_STR_TRANSON = STUP_HMS_STR_TRANSON;
   bf_sts_Hms.STUP_HMS_STR_TRANSOFF = STUP_HMS_STR_TRANSOFF;
   bf_sts_Hms.STUP_HMS_STR_POPON = STUP_HMS_STR_POPON;
   bf_sts_Hms.STUP_HMS_STR_POPOFF = STUP_HMS_STR_POPOFF;
   bf_sts_Hms.STUP_HMS_STR_AURDON = STUP_HMS_STR_AURDON;
   bf_sts_Hms.STUP_HMS_STR_AURDOFF = STUP_HMS_STR_AURDOFF;
   bf_sts_Hms.STUP_HMS_STR_VOMSET = STUP_HMS_STR_VOMSET;
   bf_sts_Hms.STUP_HMS_STR_DEFAULT = STUP_HMS_STR_DEFAULT;
   bf_sts_Hms.STUP_HMS_STR_MSGSET = STUP_HMS_STR_MSGSET;
   bf_sts_Hms.STUP_HMS_STR_AUTRN1 = STUP_HMS_STR_AUTRN1;
   bf_sts_Hms.STUP_HMS_STR_AUTRN2 = STUP_HMS_STR_AUTRN2;
   bf_sts_Hms.STUP_HMS_STR_AUTRN3 = STUP_HMS_STR_AUTRN3;
   bf_sts_Hms.STUP_HMS_STR_PUP1 = STUP_HMS_STR_PUP1;
   bf_sts_Hms.STUP_HMS_STR_PUP2 = STUP_HMS_STR_PUP2;
   bf_sts_Hms.STUP_HMS_STR_PUP3 = STUP_HMS_STR_PUP3;
   bf_sts_Hms.STUP_HMS_STR_AREAD = STUP_HMS_STR_AREAD;
   bf_sts_Hms.STUP_HMS_BTN_BACK = STUP_HMS_BTN_BACK;
   bf_sts_Hms.STUP_HMS_BTN_DEFAULT = STUP_HMS_BTN_DEFAULT;
   fc_com_HfmSetUpdBtn();
   fc_com_HfmSetUpdSts();
}
function objEventStsUpdHfRlyHdlr(STUP_HFRLY_BTN_LSTUP, STUP_HFRLY_BTN_LSTDN, STUP_HFRLY_BTN_LIST1, STUP_HFRLY_BTN_LIST2, STUP_HFRLY_BTN_LIST3, STUP_HFRLY_BTN_LIST4, STUP_HFRLY_BTN_LIST5, STUP_HFRLY_BTN_LIST6, STUP_HFRLY_BTN_SRCTAB1, STUP_HFRLY_BTN_SRCTAB2, STUP_HFRLY_BTN_SRCTAB3, STUP_HFRLY_BTN_SRCTAB4, STUP_HFRLY_BTN_SRCTAB5, STUP_HFRLY_BTN_SRCTAB6, STUP_HFRLY_BTN_EDIT, STUP_HFRLY_BTN_SEND, STUP_HFRLY_STS_LIST1, STUP_HFRLY_STS_LIST2, STUP_HFRLY_STS_LIST3, STUP_HFRLY_STS_LIST4, STUP_HFRLY_STS_LIST5, STUP_HFRLY_STS_LIST6, STUP_HFRLY_STS_NO1, STUP_HFRLY_STS_NO2, STUP_HFRLY_STS_NO3, STUP_HFRLY_STS_NO4, STUP_HFRLY_STS_NO5, STUP_HFRLY_STS_NO6, STUP_HFRLY_STS_ATRANT, STUP_HFRLY_STS_ANT, STUP_HFRLY_STS_ATRBAT, STUP_HFRLY_STS_BAT, STUP_HFRLY_STS_ATRBLT, STUP_HFRLY_STS_BLT, STUP_HFRLY_STS_LSTSIZ, STUP_HFRLY_STS_LSTOFS, STUP_HFRLY_STR_SEND, STUP_HFRLY_STR_EDIT, STUP_HFRLY_STR_TIL, STUP_HFRLY_STS_RAM, STUP_HFRLY_BTN_FREE, STUP_HFRLY_STR_FREE, STUP_HFRLY_BTN_BACK)
{
   bf_sts_HfRly.STUP_HFRLY_BTN_LSTUP = STUP_HFRLY_BTN_LSTUP;
   bf_sts_HfRly.STUP_HFRLY_BTN_LSTDN = STUP_HFRLY_BTN_LSTDN;
   bf_sts_HfRly.STUP_HFRLY_BTN_LIST1 = STUP_HFRLY_BTN_LIST1;
   bf_sts_HfRly.STUP_HFRLY_BTN_LIST2 = STUP_HFRLY_BTN_LIST2;
   bf_sts_HfRly.STUP_HFRLY_BTN_LIST3 = STUP_HFRLY_BTN_LIST3;
   bf_sts_HfRly.STUP_HFRLY_BTN_LIST4 = STUP_HFRLY_BTN_LIST4;
   bf_sts_HfRly.STUP_HFRLY_BTN_LIST5 = STUP_HFRLY_BTN_LIST5;
   bf_sts_HfRly.STUP_HFRLY_BTN_LIST6 = STUP_HFRLY_BTN_LIST6;
   bf_sts_HfRly.STUP_HFRLY_BTN_SRCTAB1 = STUP_HFRLY_BTN_SRCTAB1;
   bf_sts_HfRly.STUP_HFRLY_BTN_SRCTAB2 = STUP_HFRLY_BTN_SRCTAB2;
   bf_sts_HfRly.STUP_HFRLY_BTN_SRCTAB3 = STUP_HFRLY_BTN_SRCTAB3;
   bf_sts_HfRly.STUP_HFRLY_BTN_SRCTAB4 = STUP_HFRLY_BTN_SRCTAB4;
   bf_sts_HfRly.STUP_HFRLY_BTN_SRCTAB5 = STUP_HFRLY_BTN_SRCTAB5;
   bf_sts_HfRly.STUP_HFRLY_BTN_SRCTAB6 = STUP_HFRLY_BTN_SRCTAB6;
   bf_sts_HfRly.STUP_HFRLY_BTN_EDIT = STUP_HFRLY_BTN_EDIT;
   bf_sts_HfRly.STUP_HFRLY_BTN_SEND = STUP_HFRLY_BTN_SEND;
   bf_sts_HfRly.STUP_HFRLY_STS_LIST1 = STUP_HFRLY_STS_LIST1;
   bf_sts_HfRly.STUP_HFRLY_STS_LIST2 = STUP_HFRLY_STS_LIST2;
   bf_sts_HfRly.STUP_HFRLY_STS_LIST3 = STUP_HFRLY_STS_LIST3;
   bf_sts_HfRly.STUP_HFRLY_STS_LIST4 = STUP_HFRLY_STS_LIST4;
   bf_sts_HfRly.STUP_HFRLY_STS_LIST5 = STUP_HFRLY_STS_LIST5;
   bf_sts_HfRly.STUP_HFRLY_STS_LIST6 = STUP_HFRLY_STS_LIST6;
   bf_sts_HfRly.STUP_HFRLY_STS_NO1 = STUP_HFRLY_STS_NO1;
   bf_sts_HfRly.STUP_HFRLY_STS_NO2 = STUP_HFRLY_STS_NO2;
   bf_sts_HfRly.STUP_HFRLY_STS_NO3 = STUP_HFRLY_STS_NO3;
   bf_sts_HfRly.STUP_HFRLY_STS_NO4 = STUP_HFRLY_STS_NO4;
   bf_sts_HfRly.STUP_HFRLY_STS_NO5 = STUP_HFRLY_STS_NO5;
   bf_sts_HfRly.STUP_HFRLY_STS_NO6 = STUP_HFRLY_STS_NO6;
   bf_sts_HfRly.STUP_HFRLY_STS_ATRANT = STUP_HFRLY_STS_ATRANT;
   bf_sts_HfRly.STUP_HFRLY_STS_ANT = STUP_HFRLY_STS_ANT;
   bf_sts_HfRly.STUP_HFRLY_STS_ATRBAT = STUP_HFRLY_STS_ATRBAT;
   bf_sts_HfRly.STUP_HFRLY_STS_BAT = STUP_HFRLY_STS_BAT;
   bf_sts_HfRly.STUP_HFRLY_STS_ATRBLT = STUP_HFRLY_STS_ATRBLT;
   bf_sts_HfRly.STUP_HFRLY_STS_BLT = STUP_HFRLY_STS_BLT;
   bf_sts_HfRly.STUP_HFRLY_STS_LSTSIZ = STUP_HFRLY_STS_LSTSIZ;
   bf_sts_HfRly.STUP_HFRLY_STS_LSTOFS = STUP_HFRLY_STS_LSTOFS;
   bf_sts_HfRly.STUP_HFRLY_STR_SEND = STUP_HFRLY_STR_SEND;
   bf_sts_HfRly.STUP_HFRLY_STR_EDIT = STUP_HFRLY_STR_EDIT;
   bf_sts_HfRly.STUP_HFRLY_STR_TIL = STUP_HFRLY_STR_TIL;
   bf_sts_HfRly.STUP_HFRLY_STS_RAM = STUP_HFRLY_STS_RAM;
   bf_sts_HfRly.STUP_HFRLY_BTN_FREE = STUP_HFRLY_BTN_FREE;
   bf_sts_HfRly.STUP_HFRLY_STR_FREE = STUP_HFRLY_STR_FREE;
   bf_sts_HfRly.STUP_HFRLY_BTN_BACK = STUP_HFRLY_BTN_BACK;
   scrFlag = bf_sts_HfRly.STUP_HFRLY_STS_LSTPOS + bf_sts_HfRly.STUP_HFRLY_STS_LIST1 + bf_sts_HfRly.STUP_HFRLY_STS_LIST2 + bf_sts_HfRly.STUP_HFRLY_STS_LIST3 + bf_sts_HfRly.STUP_HFRLY_STS_LIST4 + bf_sts_HfRly.STUP_HFRLY_STS_LIST5 + bf_sts_HfRly.STUP_HFRLY_STS_LIST6 + "hfrly";
   scrrTxt[0] = bf_sts_HfRly.STUP_HFRLY_STS_LIST1;
   scrrTxt[1] = bf_sts_HfRly.STUP_HFRLY_STS_LIST2;
   scrrTxt[2] = bf_sts_HfRly.STUP_HFRLY_STS_LIST3;
   scrrTxt[3] = bf_sts_HfRly.STUP_HFRLY_STS_LIST4;
   scrrTxt[4] = bf_sts_HfRly.STUP_HFRLY_STS_LIST5;
   scrrTxt[5] = bf_sts_HfRly.STUP_HFRLY_STS_LIST6;
   if(lastscrflg != scrFlag && _root.All_HfRly_Mc.btn_lst1_mc.list_txt != null)
   {
      _root.All_HfRly_Mc.btn_lst1_mc.list_txt.text = bf_sts_HfRly.STUP_HFRLY_STS_LIST1;
      _root.All_HfRly_Mc.btn_lst2_mc.list_txt.text = bf_sts_HfRly.STUP_HFRLY_STS_LIST2;
      _root.All_HfRly_Mc.btn_lst3_mc.list_txt.text = bf_sts_HfRly.STUP_HFRLY_STS_LIST3;
      _root.All_HfRly_Mc.btn_lst4_mc.list_txt.text = bf_sts_HfRly.STUP_HFRLY_STS_LIST4;
      _root.All_HfRly_Mc.btn_lst5_mc.list_txt.text = bf_sts_HfRly.STUP_HFRLY_STS_LIST5;
      _root.All_HfRly_Mc.btn_lst6_mc.list_txt.text = bf_sts_HfRly.STUP_HFRLY_STS_LIST6;
      if(scrTxtMc[0] == _root.All_HfRly_Mc.btn_lst1_mc.list_txt)
      {
         fc_com_getTxtLen();
         lastscrflg = scrFlag;
      }
   }
   fc_com_HfRlyUpdBtn();
   fc_com_HfRlyUpdSts();
}
function objEventStsUpdHfRcvHdlr(STUP_HFRCV_BTN_LSTUP, STUP_HFRCV_BTN_LSTDN, STUP_HFRCV_BTN_LIST1, STUP_HFRCV_BTN_LIST2, STUP_HFRCV_BTN_LIST3, STUP_HFRCV_BTN_LIST4, STUP_HFRCV_BTN_LIST5, STUP_HFRCV_BTN_SRCTAB1, STUP_HFRCV_BTN_SRCTAB2, STUP_HFRCV_BTN_SRCTAB3, STUP_HFRCV_BTN_SRCTAB4, STUP_HFRCV_BTN_SRCTAB5, STUP_HFRCV_BTN_MSG1, STUP_HFRCV_BTN_MSG2, STUP_HFRCV_BTN_MSG3, STUP_HFRCV_BTN_PREV, STUP_HFRCV_BTN_NEXT, STUP_HFRCV_BTN_SET, STUP_HFRCV_BTN_BACK, STUP_HFRCV_BTN_MSGTRN, STUP_HFRCV_STS_LIST1, STUP_HFRCV_STS_LIST2, STUP_HFRCV_STS_LIST3, STUP_HFRCV_STS_LIST4, STUP_HFRCV_STS_LIST5, STUP_HFRCV_STS_DATE1, STUP_HFRCV_STS_DATE2, STUP_HFRCV_STS_DATE3, STUP_HFRCV_STS_DATE4, STUP_HFRCV_STS_DATE5, STUP_HFRCV_STS_TIME1, STUP_HFRCV_STS_TIME2, STUP_HFRCV_STS_TIME3, STUP_HFRCV_STS_TIME4, STUP_HFRCV_STS_TIME5, STUP_HFRCV_STS_AMPM1, STUP_HFRCV_STS_AMPM2, STUP_HFRCV_STS_AMPM3, STUP_HFRCV_STS_AMPM4, STUP_HFRCV_STS_AMPM5, STUP_HFRCV_STS_STS1, STUP_HFRCV_STS_STS2, STUP_HFRCV_STS_STS3, STUP_HFRCV_STS_STS4, STUP_HFRCV_STS_STS5, STUP_HFRCV_STS_MSGACT1, STUP_HFRCV_STS_MSGACT2, STUP_HFRCV_STS_MSGACT3, STUP_HFRCV_STS_ANT, STUP_HFRCV_STS_BAT, STUP_HFRCV_STS_BLT, STUP_HFRCV_STS_LSTSIZ, STUP_HFRCV_STS_LSTOFS, STUP_HFRCV_STS_RMA, STUP_HFRCV_STR_TIL, STUP_HFRCV_STR_SET, STUP_HFRCV_STR_MSGTRN)
{
   bf_sts_HfRcv.STUP_HFRCV_BTN_LSTUP = STUP_HFRCV_BTN_LSTUP;
   bf_sts_HfRcv.STUP_HFRCV_BTN_LSTDN = STUP_HFRCV_BTN_LSTDN;
   bf_sts_HfRcv.STUP_HFRCV_BTN_LIST1 = STUP_HFRCV_BTN_LIST1;
   bf_sts_HfRcv.STUP_HFRCV_BTN_LIST2 = STUP_HFRCV_BTN_LIST2;
   bf_sts_HfRcv.STUP_HFRCV_BTN_LIST3 = STUP_HFRCV_BTN_LIST3;
   bf_sts_HfRcv.STUP_HFRCV_BTN_LIST4 = STUP_HFRCV_BTN_LIST4;
   bf_sts_HfRcv.STUP_HFRCV_BTN_LIST5 = STUP_HFRCV_BTN_LIST5;
   bf_sts_HfRcv.STUP_HFRCV_BTN_SRCTAB1 = STUP_HFRCV_BTN_SRCTAB1;
   bf_sts_HfRcv.STUP_HFRCV_BTN_SRCTAB2 = STUP_HFRCV_BTN_SRCTAB2;
   bf_sts_HfRcv.STUP_HFRCV_BTN_SRCTAB3 = STUP_HFRCV_BTN_SRCTAB3;
   bf_sts_HfRcv.STUP_HFRCV_BTN_SRCTAB4 = STUP_HFRCV_BTN_SRCTAB4;
   bf_sts_HfRcv.STUP_HFRCV_BTN_SRCTAB5 = STUP_HFRCV_BTN_SRCTAB5;
   bf_sts_HfRcv.STUP_HFRCV_BTN_MSG1 = STUP_HFRCV_BTN_MSG1;
   bf_sts_HfRcv.STUP_HFRCV_BTN_MSG2 = STUP_HFRCV_BTN_MSG2;
   bf_sts_HfRcv.STUP_HFRCV_BTN_MSG3 = STUP_HFRCV_BTN_MSG3;
   bf_sts_HfRcv.STUP_HFRCV_BTN_PREV = STUP_HFRCV_BTN_PREV;
   bf_sts_HfRcv.STUP_HFRCV_BTN_NEXT = STUP_HFRCV_BTN_NEXT;
   bf_sts_HfRcv.STUP_HFRCV_BTN_SET = STUP_HFRCV_BTN_SET;
   bf_sts_HfRcv.STUP_HFRCV_BTN_BACK = STUP_HFRCV_BTN_BACK;
   bf_sts_HfRcv.STUP_HFRCV_BTN_MSGTRN = STUP_HFRCV_BTN_MSGTRN;
   bf_sts_HfRcv.STUP_HFRCV_STS_LIST1 = STUP_HFRCV_STS_LIST1;
   bf_sts_HfRcv.STUP_HFRCV_STS_LIST2 = STUP_HFRCV_STS_LIST2;
   bf_sts_HfRcv.STUP_HFRCV_STS_LIST3 = STUP_HFRCV_STS_LIST3;
   bf_sts_HfRcv.STUP_HFRCV_STS_LIST4 = STUP_HFRCV_STS_LIST4;
   bf_sts_HfRcv.STUP_HFRCV_STS_LIST5 = STUP_HFRCV_STS_LIST5;
   bf_sts_HfRcv.STUP_HFRCV_STS_DATE1 = STUP_HFRCV_STS_DATE1;
   bf_sts_HfRcv.STUP_HFRCV_STS_DATE2 = STUP_HFRCV_STS_DATE2;
   bf_sts_HfRcv.STUP_HFRCV_STS_DATE3 = STUP_HFRCV_STS_DATE3;
   bf_sts_HfRcv.STUP_HFRCV_STS_DATE4 = STUP_HFRCV_STS_DATE4;
   bf_sts_HfRcv.STUP_HFRCV_STS_DATE5 = STUP_HFRCV_STS_DATE5;
   bf_sts_HfRcv.STUP_HFRCV_STS_TIME1 = STUP_HFRCV_STS_TIME1;
   bf_sts_HfRcv.STUP_HFRCV_STS_TIME2 = STUP_HFRCV_STS_TIME2;
   bf_sts_HfRcv.STUP_HFRCV_STS_TIME3 = STUP_HFRCV_STS_TIME3;
   bf_sts_HfRcv.STUP_HFRCV_STS_TIME4 = STUP_HFRCV_STS_TIME4;
   bf_sts_HfRcv.STUP_HFRCV_STS_TIME5 = STUP_HFRCV_STS_TIME5;
   bf_sts_HfRcv.STUP_HFRCV_STS_AMPM1 = STUP_HFRCV_STS_AMPM1;
   bf_sts_HfRcv.STUP_HFRCV_STS_AMPM2 = STUP_HFRCV_STS_AMPM2;
   bf_sts_HfRcv.STUP_HFRCV_STS_AMPM3 = STUP_HFRCV_STS_AMPM3;
   bf_sts_HfRcv.STUP_HFRCV_STS_AMPM4 = STUP_HFRCV_STS_AMPM4;
   bf_sts_HfRcv.STUP_HFRCV_STS_AMPM5 = STUP_HFRCV_STS_AMPM5;
   bf_sts_HfRcv.STUP_HFRCV_STS_STS1 = STUP_HFRCV_STS_STS1;
   bf_sts_HfRcv.STUP_HFRCV_STS_STS2 = STUP_HFRCV_STS_STS2;
   bf_sts_HfRcv.STUP_HFRCV_STS_STS3 = STUP_HFRCV_STS_STS3;
   bf_sts_HfRcv.STUP_HFRCV_STS_STS4 = STUP_HFRCV_STS_STS4;
   bf_sts_HfRcv.STUP_HFRCV_STS_STS5 = STUP_HFRCV_STS_STS5;
   bf_sts_HfRcv.STUP_HFRCV_STS_MSGACT1 = STUP_HFRCV_STS_MSGACT1;
   bf_sts_HfRcv.STUP_HFRCV_STS_MSGACT2 = STUP_HFRCV_STS_MSGACT2;
   bf_sts_HfRcv.STUP_HFRCV_STS_MSGACT3 = STUP_HFRCV_STS_MSGACT3;
   bf_sts_HfRcv.STUP_HFRCV_STS_ANT = STUP_HFRCV_STS_ANT;
   bf_sts_HfRcv.STUP_HFRCV_STS_BAT = STUP_HFRCV_STS_BAT;
   bf_sts_HfRcv.STUP_HFRCV_STS_BLT = STUP_HFRCV_STS_BLT;
   bf_sts_HfRcv.STUP_HFRCV_STS_LSTSIZ = STUP_HFRCV_STS_LSTSIZ;
   bf_sts_HfRcv.STUP_HFRCV_STS_LSTOFS = STUP_HFRCV_STS_LSTOFS;
   bf_sts_HfRcv.STUP_HFRCV_STS_RMA = STUP_HFRCV_STS_RMA;
   bf_sts_HfRcv.STUP_HFRCV_STR_TIL = STUP_HFRCV_STR_TIL;
   bf_sts_HfRcv.STUP_HFRCV_STR_SET = STUP_HFRCV_STR_SET;
   bf_sts_HfRcv.STUP_HFRCV_STR_MSGTRN = STUP_HFRCV_STR_MSGTRN;
   scrFlag = bf_sts_HfRcv.STUP_HFRCV_LSTPOS + bf_sts_HfRcv.STUP_HFRCV_STS_LIST1 + bf_sts_HfRcv.STUP_HFRCV_STS_LIST2 + bf_sts_HfRcv.STUP_HFRCV_STS_LIST3 + bf_sts_HfRcv.STUP_HFRCV_STS_LIST4 + bf_sts_HfRcv.STUP_HFRCV_STS_LIST5 + "hfrcv";
   scrrTxt[0] = bf_sts_HfRcv.STUP_HFRCV_STS_LIST1;
   scrrTxt[1] = bf_sts_HfRcv.STUP_HFRCV_STS_LIST2;
   scrrTxt[2] = bf_sts_HfRcv.STUP_HFRCV_STS_LIST3;
   scrrTxt[3] = bf_sts_HfRcv.STUP_HFRCV_STS_LIST4;
   scrrTxt[4] = bf_sts_HfRcv.STUP_HFRCV_STS_LIST5;
   if(lastscrflg != scrFlag && _root.All_HfRcv_Mc.btn_lst1_mc.btn_text != null)
   {
      _root.All_HfRcv_Mc.btn_lst1_mc.btn_text.text = bf_sts_HfRcv.STUP_HFRCV_STS_LIST1;
      _root.All_HfRcv_Mc.btn_lst2_mc.btn_text.text = bf_sts_HfRcv.STUP_HFRCV_STS_LIST2;
      _root.All_HfRcv_Mc.btn_lst3_mc.btn_text.text = bf_sts_HfRcv.STUP_HFRCV_STS_LIST3;
      _root.All_HfRcv_Mc.btn_lst4_mc.btn_text.text = bf_sts_HfRcv.STUP_HFRCV_STS_LIST4;
      _root.All_HfRcv_Mc.btn_lst5_mc.btn_text.text = bf_sts_HfRcv.STUP_HFRCV_STS_LIST5;
      if(scrTxtMc[0] == _root.All_HfRcv_Mc.btn_lst1_mc.btn_text)
      {
         fc_com_getTxtLen();
         lastscrflg = scrFlag;
      }
   }
   fc_com_HfRcvUpdBtn();
   fc_com_HfRcvUpdSts();
}
function objEventStsUpdHfMsgHdlr(STUP_HFMSG_BTN_MSGUP, STUP_HFMSG_BTN_MSGDN, STUP_HFMSG_BTN_PRE, STUP_HFMSG_BTN_NEXT, STUP_HFMSG_BTN_PLAY, STUP_HFMSG_BTN_MSGOFFHK, STUP_HFMSG_BTN_SRC1, STUP_HFMSG_BTN_SRC2, STUP_HFMSG_BTN_BACK, STUP_HFMSG_BTN_REPLY, STUP_HFMSG_STS_MOD, STUP_HFMSG_STS_MSG0, STUP_HFMSG_STS_MSGINF, STUP_HFMSG_STS_MSGDATE, STUP_HFMSG_STS_MSGTIME, STUP_HFMSG_STS_MSGAMPM, STUP_HFMSG_STS_MSGSUB, STUP_HFMSG_STS_MSGCLIP, STUP_HFMSG_STS_MSGACCOUNT, STUP_HFMSG_STS_PLYSTS, STUP_HFMSG_STS_ANT, STUP_HFMSG_STS_BAT, STUP_HFMSG_STS_BLT, STUP_HFMSG_STS_LSTCNT, STUP_HFMSG_STS_RMA, STUP_HFMSG_STS_SCR, STUP_HFMSG_STS_OPE, STUP_HFMSG_STR_REPLY, STUP_HFMSG_STR_SUB, STUP_HFMSG_STR_PLAY, STUP_HFMSG_STR_TIL, STUP_HFMSG_STR_FROM)
{
   bf_sts_HfMsg.STUP_HFMSG_BTN_MSGUP = STUP_HFMSG_BTN_MSGUP;
   bf_sts_HfMsg.STUP_HFMSG_BTN_MSGDN = STUP_HFMSG_BTN_MSGDN;
   bf_sts_HfMsg.STUP_HFMSG_BTN_PRE = STUP_HFMSG_BTN_PRE;
   bf_sts_HfMsg.STUP_HFMSG_BTN_NEXT = STUP_HFMSG_BTN_NEXT;
   bf_sts_HfMsg.STUP_HFMSG_BTN_PLAY = STUP_HFMSG_BTN_PLAY;
   bf_sts_HfMsg.STUP_HFMSG_BTN_MSGOFFHK = STUP_HFMSG_BTN_MSGOFFHK;
   bf_sts_HfMsg.STUP_HFMSG_BTN_SRC1 = STUP_HFMSG_BTN_SRC1;
   bf_sts_HfMsg.STUP_HFMSG_BTN_SRC2 = STUP_HFMSG_BTN_SRC2;
   bf_sts_HfMsg.STUP_HFMSG_BTN_BACK = STUP_HFMSG_BTN_BACK;
   bf_sts_HfMsg.STUP_HFMSG_BTN_REPLY = STUP_HFMSG_BTN_REPLY;
   bf_sts_HfMsg.STUP_HFMSG_STS_MOD = STUP_HFMSG_STS_MOD;
   bf_sts_HfMsg.STUP_HFMSG_STS_MSG0 = STUP_HFMSG_STS_MSG0;
   bf_sts_HfMsg.STUP_HFMSG_STS_MSGINF = STUP_HFMSG_STS_MSGINF;
   bf_sts_HfMsg.STUP_HFMSG_STS_MSGDATE = STUP_HFMSG_STS_MSGDATE;
   bf_sts_HfMsg.STUP_HFMSG_STS_MSGTIME = STUP_HFMSG_STS_MSGTIME;
   bf_sts_HfMsg.STUP_HFMSG_STS_MSGAMPM = STUP_HFMSG_STS_MSGAMPM;
   bf_sts_HfMsg.STUP_HFMSG_STS_MSGSUB = STUP_HFMSG_STS_MSGSUB;
   bf_sts_HfMsg.STUP_HFMSG_STS_MSGCLIP = STUP_HFMSG_STS_MSGCLIP;
   bf_sts_HfMsg.STUP_HFMSG_STS_MSGACCOUNT = STUP_HFMSG_STS_MSGACCOUNT;
   bf_sts_HfMsg.STUP_HFMSG_STS_PLYSTS = STUP_HFMSG_STS_PLYSTS;
   bf_sts_HfMsg.STUP_HFMSG_STS_ANT = STUP_HFMSG_STS_ANT;
   bf_sts_HfMsg.STUP_HFMSG_STS_BAT = STUP_HFMSG_STS_BAT;
   bf_sts_HfMsg.STUP_HFMSG_STS_BLT = STUP_HFMSG_STS_BLT;
   bf_sts_HfMsg.STUP_HFMSG_STS_LSTCNT = STUP_HFMSG_STS_LSTCNT;
   bf_sts_HfMsg.STUP_HFMSG_STS_RMA = STUP_HFMSG_STS_RMA;
   bf_sts_HfMsg.STUP_HFMSG_STS_SCR = STUP_HFMSG_STS_SCR;
   bf_sts_HfMsg.STUP_HFMSG_STS_OPE = STUP_HFMSG_STS_OPE;
   bf_sts_HfMsg.STUP_HFMSG_STR_REPLY = STUP_HFMSG_STR_REPLY;
   bf_sts_HfMsg.STUP_HFMSG_STR_SUB = STUP_HFMSG_STR_SUB;
   bf_sts_HfMsg.STUP_HFMSG_STR_PLAY = STUP_HFMSG_STR_PLAY;
   bf_sts_HfMsg.STUP_HFMSG_STR_TIL = STUP_HFMSG_STR_TIL;
   bf_sts_HfMsg.STUP_HFMSG_STR_FROM = STUP_HFMSG_STR_FROM;
   CurrentDspMod = Number(bf_sts_HfMsg.STUP_HFMSG_STS_MOD);
   scrFlag = bf_sts_HfMsg.STUP_HFMSG_STS_MSGDATE + bf_sts_HfMsg.STUP_HFMSG_STS_MSGTIME + bf_sts_HfMsg.STUP_HFMSG_STS_MSGAMPM + "hfmsg";
   scrrTxt[0] = bf_sts_HfMsg.STUP_HFMSG_STS_MSGINF;
   scrrTxt[1] = bf_sts_HfMsg.STUP_HFMSG_STS_MSGSUB;
   if(lastscrflg != scrFlag && _root.All_HfMsg_Mc.fromName_text != null)
   {
      _root.All_HfMsg_Mc.fromName_text.text = bf_sts_HfMsg.STUP_HFMSG_STS_MSGINF;
      _root.All_HfMsg_Mc.subName_text.text = bf_sts_HfMsg.STUP_HFMSG_STS_MSGSUB;
      if(scrTxtMc[0] == _root.All_HfMsg_Mc.fromName_text)
      {
         fc_com_getTxtLen();
         lastscrflg = scrFlag;
      }
   }
   fc_com_HfMsgUpdBtn();
   fc_com_HfMsgUpdSts();
}
function objEventStsUpdHfVolHdlr(STUP_HFVOL_BTN_PMIN, STUP_HFVOL_BTN_PPLU, STUP_HFVOL_BTN_RON, STUP_HFVOL_BTN_ROFF, STUP_HFVOL_BTN_RMIN, STUP_HFVOL_BTN_RPLU, STUP_HFVOL_BTN_TPRE, STUP_HFVOL_BTN_TNEXT, STUP_HFVOL_STS_CVOL, STUP_HFVOL_STS_RVOL, STUP_HFVOL_STS_TNAM, STUP_HFVOL_STR_RON, STUP_HFVOL_STR_ROFF, STUP_HFVOL_STR_DEFAULT, STUP_HFVOL_STR_CVOL, STUP_HFVOL_STR_RVOL, STUP_HFVOL_STR_TIL, STUP_HFVOL_STR_VOL, STUP_HFVOL_STR_TYP, STUP_HFVOL_BTN_DEF, STUP_HFVOL_BTN_BCK)
{
   bf_sts_HfVol.STUP_HFVOL_BTN_PMIN = STUP_HFVOL_BTN_PMIN;
   bf_sts_HfVol.STUP_HFVOL_BTN_PPLU = STUP_HFVOL_BTN_PPLU;
   bf_sts_HfVol.STUP_HFVOL_BTN_RON = STUP_HFVOL_BTN_RON;
   bf_sts_HfVol.STUP_HFVOL_BTN_ROFF = STUP_HFVOL_BTN_ROFF;
   bf_sts_HfVol.STUP_HFVOL_BTN_RMIN = STUP_HFVOL_BTN_RMIN;
   bf_sts_HfVol.STUP_HFVOL_BTN_RPLU = STUP_HFVOL_BTN_RPLU;
   bf_sts_HfVol.STUP_HFVOL_BTN_TPRE = STUP_HFVOL_BTN_TPRE;
   bf_sts_HfVol.STUP_HFVOL_BTN_TNEXT = STUP_HFVOL_BTN_TNEXT;
   bf_sts_HfVol.STUP_HFVOL_STS_CVOL = STUP_HFVOL_STS_CVOL;
   bf_sts_HfVol.STUP_HFVOL_STS_RVOL = STUP_HFVOL_STS_RVOL;
   bf_sts_HfVol.STUP_HFVOL_STS_TNAM = STUP_HFVOL_STS_TNAM;
   bf_sts_HfVol.STUP_HFVOL_STR_RON = STUP_HFVOL_STR_RON;
   bf_sts_HfVol.STUP_HFVOL_STR_ROFF = STUP_HFVOL_STR_ROFF;
   bf_sts_HfVol.STUP_HFVOL_STR_DEFAULT = STUP_HFVOL_STR_DEFAULT;
   bf_sts_HfVol.STUP_HFVOL_STR_CVOL = STUP_HFVOL_STR_CVOL;
   bf_sts_HfVol.STUP_HFVOL_STR_RVOL = STUP_HFVOL_STR_RVOL;
   bf_sts_HfVol.STUP_HFVOL_STR_TIL = STUP_HFVOL_STR_TIL;
   bf_sts_HfVol.STUP_HFVOL_STR_VOL = STUP_HFVOL_STR_VOL;
   bf_sts_HfVol.STUP_HFVOL_STR_TYP = STUP_HFVOL_STR_TYP;
   bf_sts_HfVol.STUP_HFVOL_BTN_DEF = STUP_HFVOL_BTN_DEF;
   bf_sts_HfVol.STUP_HFVOL_BTN_BCK = STUP_HFVOL_BTN_BCK;
   fc_com_HfVolUpdBtn();
   fc_com_HfVolUpdSts();
}
function objEventStsUpdHfPasHdlr(STUP_HFPAS_BTN_TEN, STUP_HFPAS_BTN_CLR, STUP_HFPAS_BTN_DONE, STUP_HFPAS_BTN_BACK, STUP_HFPAS_STS_CURPAS, STUP_HFPAS_STS_NEWPAS, STUP_HFPAS_STR_DONE, STUP_HFPAS_STR_TTL, STUP_HFPAS_STR_CRT, STUP_HFPAS_STR_NEW)
{
   bf_sts_HfPas.STUP_HFPAS_BTN_TEN = STUP_HFPAS_BTN_TEN;
   bf_sts_HfPas.STUP_HFPAS_BTN_CLR = STUP_HFPAS_BTN_CLR;
   bf_sts_HfPas.STUP_HFPAS_BTN_DONE = STUP_HFPAS_BTN_DONE;
   bf_sts_HfPas.STUP_HFPAS_BTN_BACK = STUP_HFPAS_BTN_BACK;
   bf_sts_HfPas.STUP_HFPAS_STS_CURPAS = STUP_HFPAS_STS_CURPAS;
   bf_sts_HfPas.STUP_HFPAS_STS_NEWPAS = STUP_HFPAS_STS_NEWPAS;
   bf_sts_HfPas.STUP_HFPAS_STR_DONE = STUP_HFPAS_STR_DONE;
   bf_sts_HfPas.STUP_HFPAS_STR_TTL = STUP_HFPAS_STR_TTL;
   bf_sts_HfPas.STUP_HFPAS_STR_CRT = STUP_HFPAS_STR_CRT;
   bf_sts_HfPas.STUP_HFPAS_STR_NEW = STUP_HFPAS_STR_NEW;
   fc_com_HfPasUpdBtn();
   fc_com_HfPasUpdSts();
}
function objEventStsUpdHfMedHdlr(STUP_HFMED_BTN_CUR1, STUP_HFMED_BTN_CUR2, STUP_HFMED_BTN_CUR3, STUP_HFMED_BTN_CUR4, STUP_HFMED_BTN_CUR5, STUP_HFMED_BTN_CUR6, STUP_HFMED_BTN_KEY, STUP_HFMED_BTN_OTHLAG, STUP_HFMED_STS_MOD, STUP_HFMED_STS_ATRANT, STUP_HFMED_STS_ANT, STUP_HFMED_STS_ATRBAT, STUP_HFMED_STS_BAT, STUP_HFMED_STS_ATRBLT, STUP_HFMED_STS_BLT, STUP_HFMED_STS_MSG1, STUP_HFMED_STS_MSG2, STUP_HFMED_STR_SPA, STUP_HFMED_STR_DONE, STUP_HFMED_STR_QWE, STUP_HFMED_STR_TTL, STUP_HFMED_STR_RAM, STUP_HFMED_BTN_BCKEY, STUP_HFMED_BTN_SPA, STUP_HFMED_BTN_QWE, STUP_HFMED_BTN_DONE, STUP_HFMED_BTN_BACK, STUP_HFMED_BTN_SHIFT, STUP_HFMED_BTN_OTHKEY, STUP_HFMED_STR_KEYWRD, STUP_HFMED_BTN_PAGNUM, STUP_HFMED_STS_ROW, STUP_HFMED_STS_CLM)
{
   bf_sts_HfMed.STUP_HFMED_BTN_CUR1 = STUP_HFMED_BTN_CUR1;
   bf_sts_HfMed.STUP_HFMED_BTN_CUR2 = STUP_HFMED_BTN_CUR2;
   bf_sts_HfMed.STUP_HFMED_BTN_CUR3 = STUP_HFMED_BTN_CUR3;
   bf_sts_HfMed.STUP_HFMED_BTN_CUR4 = STUP_HFMED_BTN_CUR4;
   bf_sts_HfMed.STUP_HFMED_BTN_CUR5 = STUP_HFMED_BTN_CUR5;
   bf_sts_HfMed.STUP_HFMED_BTN_CUR6 = STUP_HFMED_BTN_CUR6;
   bf_sts_HfMed.STUP_HFMED_BTN_KEY = STUP_HFMED_BTN_KEY;
   bf_sts_HfMed.STUP_HFMED_BTN_OTHLAG = STUP_HFMED_BTN_OTHLAG;
   bf_sts_HfMed.STUP_HFMED_STS_MOD = STUP_HFMED_STS_MOD;
   bf_sts_HfMed.STUP_HFMED_STS_ATRANT = STUP_HFMED_STS_ATRANT;
   bf_sts_HfMed.STUP_HFMED_STS_ANT = STUP_HFMED_STS_ANT;
   bf_sts_HfMed.STUP_HFMED_STS_ATRBAT = STUP_HFMED_STS_ATRBAT;
   bf_sts_HfMed.STUP_HFMED_STS_BAT = STUP_HFMED_STS_BAT;
   bf_sts_HfMed.STUP_HFMED_STS_ATRBLT = STUP_HFMED_STS_ATRBLT;
   bf_sts_HfMed.STUP_HFMED_STS_BLT = STUP_HFMED_STS_BLT;
   bf_sts_HfMed.STUP_HFMED_STS_MSG1 = STUP_HFMED_STS_MSG1;
   bf_sts_HfMed.STUP_HFMED_STS_MSG2 = STUP_HFMED_STS_MSG2;
   bf_sts_HfMed.STUP_HFMED_STR_SPA = STUP_HFMED_STR_SPA;
   bf_sts_HfMed.STUP_HFMED_STR_DONE = STUP_HFMED_STR_DONE;
   bf_sts_HfMed.STUP_HFMED_STR_QWE = STUP_HFMED_STR_QWE;
   bf_sts_HfMed.STUP_HFMED_STR_TTL = STUP_HFMED_STR_TTL;
   bf_sts_HfMed.STUP_HFMED_STR_RAM = STUP_HFMED_STR_RAM;
   bf_sts_HfMed.STUP_HFMED_BTN_BCKEY = STUP_HFMED_BTN_BCKEY;
   bf_sts_HfMed.STUP_HFMED_BTN_SPA = STUP_HFMED_BTN_SPA;
   bf_sts_HfMed.STUP_HFMED_BTN_QWE = STUP_HFMED_BTN_QWE;
   bf_sts_HfMed.STUP_HFMED_BTN_DONE = STUP_HFMED_BTN_DONE;
   bf_sts_HfMed.STUP_HFMED_BTN_BACK = STUP_HFMED_BTN_BACK;
   bf_sts_HfMed.STUP_HFMED_BTN_SHIFT = STUP_HFMED_BTN_SHIFT;
   bf_sts_HfMed.STUP_HFMED_BTN_OTHKEY = STUP_HFMED_BTN_OTHKEY;
   bf_sts_HfMed.STUP_HFMED_STR_KEYWRD = STUP_HFMED_STR_KEYWRD;
   bf_sts_HfMed.STUP_HFMED_BTN_PAGNUM = STUP_HFMED_BTN_PAGNUM;
   bf_sts_HfMed.STUP_HFMED_STS_ROW = STUP_HFMED_STS_ROW;
   bf_sts_HfMed.STUP_HFMED_STS_CLM = STUP_HFMED_STS_CLM;
   CurrentDspMod = Number(bf_sts_HfMed.STUP_HFMED_STS_MOD);
   if(nCurrentMode == N_MODE_BL_MED)
   {
      fc_com_HfMedUpdBtn();
      fc_com_HfMedUpdSts();
   }
}
function objEventStsUpdHfrHdlr(STUP_HFR_BTN_HDFREON, STUP_HFR_BTN_HDFREOFF, STUP_HFR_BTN_AUTOANSON, STUP_HFR_BTN_AUTOANSOFF, STUP_HFR_BTN_AUTOCONON, STUP_HFR_BTN_AUTOCONOFF, STUP_HFR_BTN_PHBKON, STUP_HFR_BTN_PHBKOFF, STUP_HFR_BTN_BTON, STUP_HFR_BTN_BTOFF, STUP_HFR_BTN_CONTION, STUP_HFR_BTN_VOMSET, STUP_HFR_BTN_PAGUP, STUP_HFR_BTN_PAGDN, STUP_HFR_BTN_BACK, STUP_HFR_BTN_DEFAULT, STUP_HFR_STS_NAME, STUP_HFR_STR_CURPAG, STUP_HFR_STR_CONTION, STUP_HFR_STR_ON, STUP_HFR_STR_OFF, STUP_HFR_STR_VOMSET, STUP_HFR_STR_DEFAULT, STUP_HFR_STR_TTL, STUP_HFR_STR_HFR, STUP_HFR_STR_AUTOANS1, STUP_HFR_STR_AUTOANS2, STUP_HFR_STR_AUTOANS3, STUP_HFR_STR_AUTOCNT1, STUP_HFR_STR_AUTOCNT2, STUP_HFR_STR_AUTOCNT3, STUP_HFR_STR_BT, STUP_HFR_STR_AUTOPBKTRS1, STUP_HFR_STR_AUTOPBKTRS2, STUP_HFR_STR_AUTOPBKTRS3)
{
   bf_sts_Hfr.STUP_HFR_BTN_HDFREON = STUP_HFR_BTN_HDFREON;
   bf_sts_Hfr.STUP_HFR_BTN_HDFREOFF = STUP_HFR_BTN_HDFREOFF;
   bf_sts_Hfr.STUP_HFR_BTN_AUTOANSON = STUP_HFR_BTN_AUTOANSON;
   bf_sts_Hfr.STUP_HFR_BTN_AUTOANSOFF = STUP_HFR_BTN_AUTOANSOFF;
   bf_sts_Hfr.STUP_HFR_BTN_AUTOCONON = STUP_HFR_BTN_AUTOCONON;
   bf_sts_Hfr.STUP_HFR_BTN_AUTOCONOFF = STUP_HFR_BTN_AUTOCONOFF;
   bf_sts_Hfr.STUP_HFR_BTN_PHBKON = STUP_HFR_BTN_PHBKON;
   bf_sts_Hfr.STUP_HFR_BTN_PHBKOFF = STUP_HFR_BTN_PHBKOFF;
   bf_sts_Hfr.STUP_HFR_BTN_BTON = STUP_HFR_BTN_BTON;
   bf_sts_Hfr.STUP_HFR_BTN_BTOFF = STUP_HFR_BTN_BTOFF;
   bf_sts_Hfr.STUP_HFR_BTN_CONTION = STUP_HFR_BTN_CONTION;
   bf_sts_Hfr.STUP_HFR_BTN_VOMSET = STUP_HFR_BTN_VOMSET;
   bf_sts_Hfr.STUP_HFR_BTN_PAGUP = STUP_HFR_BTN_PAGUP;
   bf_sts_Hfr.STUP_HFR_BTN_PAGDN = STUP_HFR_BTN_PAGDN;
   bf_sts_Hfr.STUP_HFR_BTN_BACK = STUP_HFR_BTN_BACK;
   bf_sts_Hfr.STUP_HFR_BTN_DEFAULT = STUP_HFR_BTN_DEFAULT;
   bf_sts_Hfr.STUP_HFR_STS_NAME = STUP_HFR_STS_NAME;
   bf_sts_Hfr.STUP_HFR_STR_CURPAG = STUP_HFR_STR_CURPAG;
   bf_sts_Hfr.STUP_HFR_STR_CONTION = STUP_HFR_STR_CONTION;
   bf_sts_Hfr.STUP_HFR_STR_ON = STUP_HFR_STR_ON;
   bf_sts_Hfr.STUP_HFR_STR_OFF = STUP_HFR_STR_OFF;
   bf_sts_Hfr.STUP_HFR_STR_VOMSET = STUP_HFR_STR_VOMSET;
   bf_sts_Hfr.STUP_HFR_STR_DEFAULT = STUP_HFR_STR_DEFAULT;
   bf_sts_Hfr.STUP_HFR_STR_TTL = STUP_HFR_STR_TTL;
   bf_sts_Hfr.STUP_HFR_STR_HFR = STUP_HFR_STR_HFR;
   bf_sts_Hfr.STUP_HFR_STR_AUTOANS1 = STUP_HFR_STR_AUTOANS1;
   bf_sts_Hfr.STUP_HFR_STR_AUTOANS2 = STUP_HFR_STR_AUTOANS2;
   bf_sts_Hfr.STUP_HFR_STR_AUTOANS3 = STUP_HFR_STR_AUTOANS3;
   bf_sts_Hfr.STUP_HFR_STR_AUTOCNT1 = STUP_HFR_STR_AUTOCNT1;
   bf_sts_Hfr.STUP_HFR_STR_AUTOCNT2 = STUP_HFR_STR_AUTOCNT2;
   bf_sts_Hfr.STUP_HFR_STR_AUTOCNT3 = STUP_HFR_STR_AUTOCNT3;
   bf_sts_Hfr.STUP_HFR_STR_BT = STUP_HFR_STR_BT;
   bf_sts_Hfr.STUP_HFR_STR_AUTOPBKTRS1 = STUP_HFR_STR_AUTOPBKTRS1;
   bf_sts_Hfr.STUP_HFR_STR_AUTOPBKTRS2 = STUP_HFR_STR_AUTOPBKTRS2;
   bf_sts_Hfr.STUP_HFR_STR_AUTOPBKTRS3 = STUP_HFR_STR_AUTOPBKTRS3;
   CurrentDspMod = Number(bf_sts_Hfr.STUP_HFR_STR_CURPAG);
   fc_com_HfrUpdBtn();
   fc_com_HfrUpdSts();
}
function objEventStsUpdDbsHdlr(STUP_HFDBS_BTN_BACK, STUP_HFDBS_BTN_PHONEON, STUP_HFDBS_BTN_PHONEOFF, STUP_HFDBS_BTN_PLAYERON, STUP_HFDBS_BTN_PLAYEROFF, STUP_HFDBS_BTN_DEFAULT, STUP_HFDBS_STS_NAME, STUP_HFDBS_STS_ADDRESS, STUP_HFDBS_STS_PASSCODE, STUP_HFDBS_STR_TTL, STUP_HFDBS_STR_NAME, STUP_HFDBS_STR_ADDRESS, STUP_HFDBS_STR_PASSCODE, STUP_HFDBS_STR_PHONE, STUP_HFDBS_STR_PLAYER1, STUP_HFDBS_STR_PLAYER2, STUP_HFDBS_STR_PLAYER3, STUP_HFDBS_STR_DEFAULT, STUP_HFDBS_STR_ON, STUP_HFDBS_STR_OFF)
{
   bf_sts_HfDbs.STUP_HFDBS_BTN_BACK = STUP_HFDBS_BTN_BACK;
   bf_sts_HfDbs.STUP_HFDBS_BTN_PHONEON = STUP_HFDBS_BTN_PHONEON;
   bf_sts_HfDbs.STUP_HFDBS_BTN_PHONEOFF = STUP_HFDBS_BTN_PHONEOFF;
   bf_sts_HfDbs.STUP_HFDBS_BTN_PLAYERON = STUP_HFDBS_BTN_PLAYERON;
   bf_sts_HfDbs.STUP_HFDBS_BTN_PLAYEROFF = STUP_HFDBS_BTN_PLAYEROFF;
   bf_sts_HfDbs.STUP_HFDBS_BTN_DEFAULT = STUP_HFDBS_BTN_DEFAULT;
   bf_sts_HfDbs.STUP_HFDBS_STS_NAME = STUP_HFDBS_STS_NAME;
   bf_sts_HfDbs.STUP_HFDBS_STS_ADDRESS = STUP_HFDBS_STS_ADDRESS;
   bf_sts_HfDbs.STUP_HFDBS_STS_PASSCODE = STUP_HFDBS_STS_PASSCODE;
   bf_sts_HfDbs.STUP_HFDBS_STR_TTL = STUP_HFDBS_STR_TTL;
   bf_sts_HfDbs.STUP_HFDBS_STR_NAME = STUP_HFDBS_STR_NAME;
   bf_sts_HfDbs.STUP_HFDBS_STR_ADDRESS = STUP_HFDBS_STR_ADDRESS;
   bf_sts_HfDbs.STUP_HFDBS_STR_PASSCODE = STUP_HFDBS_STR_PASSCODE;
   bf_sts_HfDbs.STUP_HFDBS_STR_PHONE = STUP_HFDBS_STR_PHONE;
   bf_sts_HfDbs.STUP_HFDBS_STR_PLAYER1 = STUP_HFDBS_STR_PLAYER1;
   bf_sts_HfDbs.STUP_HFDBS_STR_PLAYER2 = STUP_HFDBS_STR_PLAYER2;
   bf_sts_HfDbs.STUP_HFDBS_STR_PLAYER3 = STUP_HFDBS_STR_PLAYER3;
   bf_sts_HfDbs.STUP_HFDBS_STR_DEFAULT = STUP_HFDBS_STR_DEFAULT;
   bf_sts_HfDbs.STUP_HFDBS_STR_ON = STUP_HFDBS_STR_ON;
   bf_sts_HfDbs.STUP_HFDBS_STR_OFF = STUP_HFDBS_STR_OFF;
   fc_com_HfDbsUpdBtn();
   fc_com_HfDbsUpdSts();
}
function objEventStsUpdHfTelHdlr(STUP_HFTEL_BTN_ONHK, STUP_HFTEL_BTN_OFFHK, STUP_HFTEL_BTN_MICLV, STUP_HFTEL_BTN_TRN, STUP_HFTEL_BTN_TONE, STUP_HFTEL_BTN_LVUP, STUP_HFTEL_BTN_LVDN, STUP_HFTEL_BTN_SEND, STUP_HFTEL_BTN_EXIT, STUP_HFTEL_BTN_TEN, STUP_HFTEL_STS_MOD, STUP_HFTEL_STS_TTL, STUP_HFTEL_STS_NAME, STUP_HFTEL_STS_NUM, STUP_HFTEL_STS_KIND, STUP_HFTEL_STS_ICON, STUP_HFTEL_STS_HOUR, STUP_HFTEL_STS_MIN, STUP_HFTEL_STS_SEC, STUP_HFTEL_STS_ATRANT, STUP_HFTEL_STS_ANT, STUP_HFTEL_STS_ATRBAT, STUP_HFTEL_STS_BAT, STUP_HFTEL_STS_ATRBLT, STUP_HFTEL_STS_BLT, STUP_HFTEL_STS_MIC, STUP_HFTEL_STS_INP, STUP_HFTEL_STS_TELNAME, STUP_HFTEL_STS_ATRTIM, STUP_HFTEL_STS_RMA, STUP_HFTEL_STR_TRN, STUP_HFTEL_STR_TONE, STUP_HFTEL_STR_MICLEV, STUP_HFTEL_STR_SEND, STUP_HFTEL_STR_EXIT, STUP_HFTEL_STS_NAMEATR, STUP_HFTEL_BTN_BACK, STUP_HFTEL_STS_SPLTTL1, STUP_HFTEL_STS_SPLTTL2, STUP_HFTEL_STS_SPLTTL3)
{
   bf_sts_HfTel.STUP_HFTEL_BTN_ONHK = STUP_HFTEL_BTN_ONHK;
   bf_sts_HfTel.STUP_HFTEL_BTN_OFFHK = STUP_HFTEL_BTN_OFFHK;
   bf_sts_HfTel.STUP_HFTEL_BTN_MICLV = STUP_HFTEL_BTN_MICLV;
   bf_sts_HfTel.STUP_HFTEL_BTN_TRN = STUP_HFTEL_BTN_TRN;
   bf_sts_HfTel.STUP_HFTEL_BTN_TONE = STUP_HFTEL_BTN_TONE;
   bf_sts_HfTel.STUP_HFTEL_BTN_LVUP = STUP_HFTEL_BTN_LVUP;
   bf_sts_HfTel.STUP_HFTEL_BTN_LVDN = STUP_HFTEL_BTN_LVDN;
   bf_sts_HfTel.STUP_HFTEL_BTN_SEND = STUP_HFTEL_BTN_SEND;
   bf_sts_HfTel.STUP_HFTEL_BTN_EXIT = STUP_HFTEL_BTN_EXIT;
   bf_sts_HfTel.STUP_HFTEL_BTN_TEN = STUP_HFTEL_BTN_TEN;
   bf_sts_HfTel.STUP_HFTEL_STS_MOD = STUP_HFTEL_STS_MOD;
   bf_sts_HfTel.STUP_HFTEL_STS_TTL = STUP_HFTEL_STS_TTL;
   bf_sts_HfTel.STUP_HFTEL_STS_NAME = STUP_HFTEL_STS_NAME;
   bf_sts_HfTel.STUP_HFTEL_STS_NUM = STUP_HFTEL_STS_NUM;
   bf_sts_HfTel.STUP_HFTEL_STS_KIND = STUP_HFTEL_STS_KIND;
   bf_sts_HfTel.STUP_HFTEL_STS_ICON = STUP_HFTEL_STS_ICON;
   bf_sts_HfTel.STUP_HFTEL_STS_HOUR = STUP_HFTEL_STS_HOUR;
   bf_sts_HfTel.STUP_HFTEL_STS_MIN = STUP_HFTEL_STS_MIN;
   bf_sts_HfTel.STUP_HFTEL_STS_SEC = STUP_HFTEL_STS_SEC;
   bf_sts_HfTel.STUP_HFTEL_STS_ATRANT = STUP_HFTEL_STS_ATRANT;
   bf_sts_HfTel.STUP_HFTEL_STS_ANT = STUP_HFTEL_STS_ANT;
   bf_sts_HfTel.STUP_HFTEL_STS_ATRBAT = STUP_HFTEL_STS_ATRBAT;
   bf_sts_HfTel.STUP_HFTEL_STS_BAT = STUP_HFTEL_STS_BAT;
   bf_sts_HfTel.STUP_HFTEL_STS_ATRBLT = STUP_HFTEL_STS_ATRBLT;
   bf_sts_HfTel.STUP_HFTEL_STS_BLT = STUP_HFTEL_STS_BLT;
   bf_sts_HfTel.STUP_HFTEL_STS_MIC = STUP_HFTEL_STS_MIC;
   bf_sts_HfTel.STUP_HFTEL_STS_INP = STUP_HFTEL_STS_INP;
   bf_sts_HfTel.STUP_HFTEL_STS_TELNAME = STUP_HFTEL_STS_TELNAME;
   bf_sts_HfTel.STUP_HFTEL_STS_ATRTIM = STUP_HFTEL_STS_ATRTIM;
   bf_sts_HfTel.STUP_HFTEL_STS_RMA = STUP_HFTEL_STS_RMA;
   bf_sts_HfTel.STUP_HFTEL_STR_TRN = STUP_HFTEL_STR_TRN;
   bf_sts_HfTel.STUP_HFTEL_STR_TONE = STUP_HFTEL_STR_TONE;
   bf_sts_HfTel.STUP_HFTEL_STR_MICLEV = STUP_HFTEL_STR_MICLEV;
   bf_sts_HfTel.STUP_HFTEL_STR_SEND = STUP_HFTEL_STR_SEND;
   bf_sts_HfTel.STUP_HFTEL_STR_EXIT = STUP_HFTEL_STR_EXIT;
   bf_sts_HfTel.STUP_HFTEL_STS_NAMEATR = STUP_HFTEL_STS_NAMEATR;
   bf_sts_HfTel.STUP_HFTEL_BTN_BACK = STUP_HFTEL_BTN_BACK;
   bf_sts_HfTel.STUP_HFTEL_STS_SPLTTL1 = STUP_HFTEL_STS_SPLTTL1;
   bf_sts_HfTel.STUP_HFTEL_STS_SPLTTL2 = STUP_HFTEL_STS_SPLTTL2;
   bf_sts_HfTel.STUP_HFTEL_STS_SPLTTL3 = STUP_HFTEL_STS_SPLTTL3;
   CurrentDspMod = Number(bf_sts_HfTel.STUP_HFTEL_STS_MOD);
   fc_com_HfTelUpdBtn();
   fc_com_HfTelUpdSts();
}
function objEventStsUpdVoiHdlr(STUP_VOIREC_BTN_CHANGE, STUP_VOIREC_BTN_LSTUP, STUP_VOIREC_BTN_LSTDN, STUP_VOIREC_BTN_AVOPE, STUP_VOIREC_BTN_AVSRC, STUP_VOIREC_BTN_PHONE, STUP_VOIREC_BTN_NAVI, STUP_VOIREC_BTN_CANCEL, STUP_VOIREC_BTN_BACK, STUP_VOIREC_BTN_TIME, STUP_VOIREC_BTN_RPT, STUP_VOIREC_STS_MOD, STUP_VOIREC_STS_TALKICON, STUP_VOIREC_STS_LSTOFS, STUP_VOIREC_STS_LSTSIZ, STUP_VOIREC_STS_HELPLST1STS, STUP_VOIREC_STS_HELPLST2STS, STUP_VOIREC_STS_HELPLST3STS, STUP_VOIREC_STS_HELPLST4STS, STUP_VOIREC_STS_HELPLST5STS, STUP_VOIREC_STS_HELPLST6STS, STUP_VOIREC_STS_PHOMENULST1STS, STUP_VOIREC_STS_PHOMENULST2STS, STUP_VOIREC_STS_PHOMENULST3STS, STUP_VOIREC_STS_PHOMENULST4STS, STUP_VOIREC_STS_PHOMENULST5STS, STUP_VOIREC_STS_PHOMENULST6STS, STUP_VOIREC_STS_LCTCHCNAME, STUP_VOIREC_STS_LCTCHCLST1VAL, STUP_VOIREC_STS_LCTCHCLST2VAL, STUP_VOIREC_STS_LCTCHCLST3VAL, STUP_VOIREC_STS_LCTCHCLST4VAL, STUP_VOIREC_STS_LCTCHCLST1STS, STUP_VOIREC_STS_LCTCHCLST2STS, STUP_VOIREC_STS_LCTCHCLST3STS, STUP_VOIREC_STS_LCTCHCLST4STS, STUP_VOIREC_STS_CALLNAME, STUP_VOIREC_STS_LOCATION, STUP_VOIREC_STS_LOCATIONNUM, STUP_VOIREC_STS_LSTCHCLST1STS, STUP_VOIREC_STS_LSTCHCLST2STS, STUP_VOIREC_STS_LSTCHCLST3STS, STUP_VOIREC_STS_LSTCHCLST1L, STUP_VOIREC_STS_LSTCHCLST2L, STUP_VOIREC_STS_LSTCHCLST3L, STUP_VOIREC_STS_LSTCHCLST1R, STUP_VOIREC_STS_LSTCHCLST2R, STUP_VOIREC_STS_LSTCHCLST3R, STUP_VOIREC_STS_LSTCHCLST1NAME, STUP_VOIREC_STS_LSTCHCLST2NAME, STUP_VOIREC_STS_LSTCHCLST3NAME, STUP_VOIREC_STS_SPDDIALLST1, STUP_VOIREC_STS_SPDDIALLST2, STUP_VOIREC_STS_SPDDIALLST3, STUP_VOIREC_STS_SPDDIALLST4, STUP_VOIREC_STS_SPDDIALLST5, STUP_VOIREC_STS_SPDDIALLST1STS, STUP_VOIREC_STS_SPDDIALLST2STS, STUP_VOIREC_STS_SPDDIALLST3STS, STUP_VOIREC_STS_SPDDIALLST4STS, STUP_VOIREC_STS_SPDDIALLST5STS, STUP_VOIREC_STS_HISLST1STS, STUP_VOIREC_STS_HISLST2STS, STUP_VOIREC_STS_HISLST3STS, STUP_VOIREC_STS_HISLST4STS, STUP_VOIREC_STS_HISLST5STS, STUP_VOIREC_STS_HISLST1ICON, STUP_VOIREC_STS_HISLST2ICON, STUP_VOIREC_STS_HISLST3ICON, STUP_VOIREC_STS_HISLST4ICON, STUP_VOIREC_STS_HISLST5ICON, STUP_VOIREC_STS_HISLST1VAL, STUP_VOIREC_STS_HISLST2VAL, STUP_VOIREC_STS_HISLST3VAL, STUP_VOIREC_STS_HISLST4VAL, STUP_VOIREC_STS_HISLST5VAL, STUP_VOIREC_STS_HISLST1, STUP_VOIREC_STS_HISLST2, STUP_VOIREC_STS_HISLST3, STUP_VOIREC_STS_HISLST4, STUP_VOIREC_STS_HISLST5, STUP_VOIREC_STS_HISGOINGSTS, STUP_VOIREC_STS_DIALLSTSTS, STUP_VOIREC_STS_DIALNUM, STUP_VOIREC_STR_CANCEL, STUP_VOIREC_STR_BACK, STUP_VOIREC_STR_TIME, STUP_VOIREC_STR_REPEAT, STUP_VOIREC_STR_CHANGE, STUP_VOIREC_STR_AVOPE, STUP_VOIREC_STR_AVOPE1, STUP_VOIREC_STR_AVOPE2, STUP_VOIREC_STR_AVSRC, STUP_VOIREC_STR_AVSRC1, STUP_VOIREC_STR_AVSRC2, STUP_VOIREC_STR_PHONE, STUP_VOIREC_STR_PHONE1, STUP_VOIREC_STR_PHONE2, STUP_VOIREC_STR_NAVI, STUP_VOIREC_STR_NAVI1, STUP_VOIREC_STR_NAVI2, STUP_VOIREC_STR_MAINMENU, STUP_VOIREC_STR_MAINTXT1, STUP_VOIREC_STR_MAINTXT2, STUP_VOIREC_STR_MAINTXT3, STUP_VOIREC_STR_MAINTXT4, STUP_VOIREC_STR_MAINHELP, STUP_VOIREC_STR_HELPTITLE, STUP_VOIREC_STS_HELPLST1STR, STUP_VOIREC_STS_HELPLST2STR, STUP_VOIREC_STS_HELPLST3STR, STUP_VOIREC_STS_HELPLST4STR, STUP_VOIREC_STS_HELPLST5STR, STUP_VOIREC_STS_HELPLST6STR, STUP_VOIREC_STR_SCHARTTITLE, STUP_VOIREC_STR_SCHARTLST, STUP_VOIREC_STR_SCHGENTITLE, STUP_VOIREC_STR_SCHGENLST, STUP_VOIREC_STR_SCHPLYTITLE, STUP_VOIREC_STR_SCHPLYLST, STUP_VOIREC_STR_PHMNTITLE, STUP_VOIREC_STR_PHOMENULST1, STUP_VOIREC_STR_PHOMENULST2, STUP_VOIREC_STR_PHOMENULST3, STUP_VOIREC_STR_PHOMENULST4, STUP_VOIREC_STR_PHOMENULST5, STUP_VOIREC_STR_PHOMENULST6, STUP_VOIREC_STR_LCTCHCTITLE, STUP_VOIREC_STR_LCTCHCNAME, STUP_VOIREC_STR_LCTCHCLST1, STUP_VOIREC_STR_LCTCHCLST2, STUP_VOIREC_STR_LCTCHCLST3, STUP_VOIREC_STR_LCTCHCLST4, STUP_VOIREC_STR_CALLTITLE, STUP_VOIREC_STR_CALLNAMETXT, STUP_VOIREC_STR_CALLYES, STUP_VOIREC_STR_CALLNO, STUP_VOIREC_STR_LSTCHCTITLE, STUP_VOIREC_STR_SPDDIALTITLE, STUP_VOIREC_STR_HISINCTITLE, STUP_VOIREC_STR_HISINCOUT, STUP_VOIREC_STR_HISOUTCTITLE, STUP_VOIREC_STR_HISOUTCIN, STUP_VOIREC_STR_DALTITLE, STUP_VOIREC_STR_DIALNUM, STUP_VOIREC_STR_DALCAL, STUP_VOIREC_STR_DALDEL, STUP_VOIREC_STR_SCHFDTITLE, STUP_VOIREC_STR_SCHFDNAME, STUP_VOIREC_STS_SPDDIALLSTNO1, STUP_VOIREC_STS_SPDDIALLSTNO2, STUP_VOIREC_STS_SPDDIALLSTNO3, STUP_VOIREC_STS_SPDDIALLSTNO4, STUP_VOIREC_STS_SPDDIALLSTNO5)
{
   bf_sts_Voi.STUP_VOIREC_BTN_CHANGE = STUP_VOIREC_BTN_CHANGE;
   bf_sts_Voi.STUP_VOIREC_BTN_LSTUP = STUP_VOIREC_BTN_LSTUP;
   bf_sts_Voi.STUP_VOIREC_BTN_LSTDN = STUP_VOIREC_BTN_LSTDN;
   bf_sts_Voi.STUP_VOIREC_BTN_AVOPE = STUP_VOIREC_BTN_AVOPE;
   bf_sts_Voi.STUP_VOIREC_BTN_AVSRC = STUP_VOIREC_BTN_AVSRC;
   bf_sts_Voi.STUP_VOIREC_BTN_PHONE = STUP_VOIREC_BTN_PHONE;
   bf_sts_Voi.STUP_VOIREC_BTN_NAVI = STUP_VOIREC_BTN_NAVI;
   bf_sts_Voi.STUP_VOIREC_BTN_CANCEL = STUP_VOIREC_BTN_CANCEL;
   bf_sts_Voi.STUP_VOIREC_BTN_BACK = STUP_VOIREC_BTN_BACK;
   bf_sts_Voi.STUP_VOIREC_BTN_TIME = STUP_VOIREC_BTN_TIME;
   bf_sts_Voi.STUP_VOIREC_BTN_RPT = STUP_VOIREC_BTN_RPT;
   bf_sts_Voi.STUP_VOIREC_STS_MOD = STUP_VOIREC_STS_MOD;
   bf_sts_Voi.STUP_VOIREC_STS_TALKICON = STUP_VOIREC_STS_TALKICON;
   bf_sts_Voi.STUP_VOIREC_STS_LSTOFS = STUP_VOIREC_STS_LSTOFS;
   bf_sts_Voi.STUP_VOIREC_STS_LSTSIZ = STUP_VOIREC_STS_LSTSIZ;
   bf_sts_Voi.STUP_VOIREC_STS_HELPLST1STS = STUP_VOIREC_STS_HELPLST1STS;
   bf_sts_Voi.STUP_VOIREC_STS_HELPLST2STS = STUP_VOIREC_STS_HELPLST2STS;
   bf_sts_Voi.STUP_VOIREC_STS_HELPLST3STS = STUP_VOIREC_STS_HELPLST3STS;
   bf_sts_Voi.STUP_VOIREC_STS_HELPLST4STS = STUP_VOIREC_STS_HELPLST4STS;
   bf_sts_Voi.STUP_VOIREC_STS_HELPLST5STS = STUP_VOIREC_STS_HELPLST5STS;
   bf_sts_Voi.STUP_VOIREC_STS_HELPLST6STS = STUP_VOIREC_STS_HELPLST6STS;
   bf_sts_Voi.STUP_VOIREC_STS_PHOMENULST1STS = STUP_VOIREC_STS_PHOMENULST1STS;
   bf_sts_Voi.STUP_VOIREC_STS_PHOMENULST2STS = STUP_VOIREC_STS_PHOMENULST2STS;
   bf_sts_Voi.STUP_VOIREC_STS_PHOMENULST3STS = STUP_VOIREC_STS_PHOMENULST3STS;
   bf_sts_Voi.STUP_VOIREC_STS_PHOMENULST4STS = STUP_VOIREC_STS_PHOMENULST4STS;
   bf_sts_Voi.STUP_VOIREC_STS_PHOMENULST5STS = STUP_VOIREC_STS_PHOMENULST5STS;
   bf_sts_Voi.STUP_VOIREC_STS_PHOMENULST6STS = STUP_VOIREC_STS_PHOMENULST6STS;
   bf_sts_Voi.STUP_VOIREC_STS_LCTCHCNAME = STUP_VOIREC_STS_LCTCHCNAME;
   bf_sts_Voi.STUP_VOIREC_STS_LCTCHCLST1VAL = STUP_VOIREC_STS_LCTCHCLST1VAL;
   bf_sts_Voi.STUP_VOIREC_STS_LCTCHCLST2VAL = STUP_VOIREC_STS_LCTCHCLST2VAL;
   bf_sts_Voi.STUP_VOIREC_STS_LCTCHCLST3VAL = STUP_VOIREC_STS_LCTCHCLST3VAL;
   bf_sts_Voi.STUP_VOIREC_STS_LCTCHCLST4VAL = STUP_VOIREC_STS_LCTCHCLST4VAL;
   bf_sts_Voi.STUP_VOIREC_STS_LCTCHCLST1STS = STUP_VOIREC_STS_LCTCHCLST1STS;
   bf_sts_Voi.STUP_VOIREC_STS_LCTCHCLST2STS = STUP_VOIREC_STS_LCTCHCLST2STS;
   bf_sts_Voi.STUP_VOIREC_STS_LCTCHCLST3STS = STUP_VOIREC_STS_LCTCHCLST3STS;
   bf_sts_Voi.STUP_VOIREC_STS_LCTCHCLST4STS = STUP_VOIREC_STS_LCTCHCLST4STS;
   bf_sts_Voi.STUP_VOIREC_STS_CALLNAME = STUP_VOIREC_STS_CALLNAME;
   bf_sts_Voi.STUP_VOIREC_STS_LOCATION = STUP_VOIREC_STS_LOCATION;
   bf_sts_Voi.STUP_VOIREC_STS_LOCATIONNUM = STUP_VOIREC_STS_LOCATIONNUM;
   bf_sts_Voi.STUP_VOIREC_STS_LSTCHCLST1STS = STUP_VOIREC_STS_LSTCHCLST1STS;
   bf_sts_Voi.STUP_VOIREC_STS_LSTCHCLST2STS = STUP_VOIREC_STS_LSTCHCLST2STS;
   bf_sts_Voi.STUP_VOIREC_STS_LSTCHCLST3STS = STUP_VOIREC_STS_LSTCHCLST3STS;
   bf_sts_Voi.STUP_VOIREC_STS_LSTCHCLST1L = STUP_VOIREC_STS_LSTCHCLST1L;
   bf_sts_Voi.STUP_VOIREC_STS_LSTCHCLST2L = STUP_VOIREC_STS_LSTCHCLST2L;
   bf_sts_Voi.STUP_VOIREC_STS_LSTCHCLST3L = STUP_VOIREC_STS_LSTCHCLST3L;
   bf_sts_Voi.STUP_VOIREC_STS_LSTCHCLST1R = STUP_VOIREC_STS_LSTCHCLST1R;
   bf_sts_Voi.STUP_VOIREC_STS_LSTCHCLST2R = STUP_VOIREC_STS_LSTCHCLST2R;
   bf_sts_Voi.STUP_VOIREC_STS_LSTCHCLST3R = STUP_VOIREC_STS_LSTCHCLST3R;
   bf_sts_Voi.STUP_VOIREC_STS_LSTCHCLST1NAME = STUP_VOIREC_STS_LSTCHCLST1NAME;
   bf_sts_Voi.STUP_VOIREC_STS_LSTCHCLST2NAME = STUP_VOIREC_STS_LSTCHCLST2NAME;
   bf_sts_Voi.STUP_VOIREC_STS_LSTCHCLST3NAME = STUP_VOIREC_STS_LSTCHCLST3NAME;
   bf_sts_Voi.STUP_VOIREC_STS_SPDDIALLST1 = STUP_VOIREC_STS_SPDDIALLST1;
   bf_sts_Voi.STUP_VOIREC_STS_SPDDIALLST2 = STUP_VOIREC_STS_SPDDIALLST2;
   bf_sts_Voi.STUP_VOIREC_STS_SPDDIALLST3 = STUP_VOIREC_STS_SPDDIALLST3;
   bf_sts_Voi.STUP_VOIREC_STS_SPDDIALLST4 = STUP_VOIREC_STS_SPDDIALLST4;
   bf_sts_Voi.STUP_VOIREC_STS_SPDDIALLST5 = STUP_VOIREC_STS_SPDDIALLST5;
   bf_sts_Voi.STUP_VOIREC_STS_SPDDIALLST1STS = STUP_VOIREC_STS_SPDDIALLST1STS;
   bf_sts_Voi.STUP_VOIREC_STS_SPDDIALLST2STS = STUP_VOIREC_STS_SPDDIALLST2STS;
   bf_sts_Voi.STUP_VOIREC_STS_SPDDIALLST3STS = STUP_VOIREC_STS_SPDDIALLST3STS;
   bf_sts_Voi.STUP_VOIREC_STS_SPDDIALLST4STS = STUP_VOIREC_STS_SPDDIALLST4STS;
   bf_sts_Voi.STUP_VOIREC_STS_SPDDIALLST5STS = STUP_VOIREC_STS_SPDDIALLST5STS;
   bf_sts_Voi.STUP_VOIREC_STS_HISLST1STS = STUP_VOIREC_STS_HISLST1STS;
   bf_sts_Voi.STUP_VOIREC_STS_HISLST2STS = STUP_VOIREC_STS_HISLST2STS;
   bf_sts_Voi.STUP_VOIREC_STS_HISLST3STS = STUP_VOIREC_STS_HISLST3STS;
   bf_sts_Voi.STUP_VOIREC_STS_HISLST4STS = STUP_VOIREC_STS_HISLST4STS;
   bf_sts_Voi.STUP_VOIREC_STS_HISLST5STS = STUP_VOIREC_STS_HISLST5STS;
   bf_sts_Voi.STUP_VOIREC_STS_HISLST1ICON = STUP_VOIREC_STS_HISLST1ICON;
   bf_sts_Voi.STUP_VOIREC_STS_HISLST2ICON = STUP_VOIREC_STS_HISLST2ICON;
   bf_sts_Voi.STUP_VOIREC_STS_HISLST3ICON = STUP_VOIREC_STS_HISLST3ICON;
   bf_sts_Voi.STUP_VOIREC_STS_HISLST4ICON = STUP_VOIREC_STS_HISLST4ICON;
   bf_sts_Voi.STUP_VOIREC_STS_HISLST5ICON = STUP_VOIREC_STS_HISLST5ICON;
   bf_sts_Voi.STUP_VOIREC_STS_HISLST1VAL = STUP_VOIREC_STS_HISLST1VAL;
   bf_sts_Voi.STUP_VOIREC_STS_HISLST2VAL = STUP_VOIREC_STS_HISLST2VAL;
   bf_sts_Voi.STUP_VOIREC_STS_HISLST3VAL = STUP_VOIREC_STS_HISLST3VAL;
   bf_sts_Voi.STUP_VOIREC_STS_HISLST4VAL = STUP_VOIREC_STS_HISLST4VAL;
   bf_sts_Voi.STUP_VOIREC_STS_HISLST5VAL = STUP_VOIREC_STS_HISLST5VAL;
   bf_sts_Voi.STUP_VOIREC_STS_HISLST1 = STUP_VOIREC_STS_HISLST1;
   bf_sts_Voi.STUP_VOIREC_STS_HISLST2 = STUP_VOIREC_STS_HISLST2;
   bf_sts_Voi.STUP_VOIREC_STS_HISLST3 = STUP_VOIREC_STS_HISLST3;
   bf_sts_Voi.STUP_VOIREC_STS_HISLST4 = STUP_VOIREC_STS_HISLST4;
   bf_sts_Voi.STUP_VOIREC_STS_HISLST5 = STUP_VOIREC_STS_HISLST5;
   bf_sts_Voi.STUP_VOIREC_STS_HISGOINGSTS = STUP_VOIREC_STS_HISGOINGSTS;
   bf_sts_Voi.STUP_VOIREC_STS_DIALLSTSTS = STUP_VOIREC_STS_DIALLSTSTS;
   bf_sts_Voi.STUP_VOIREC_STS_DIALNUM = STUP_VOIREC_STS_DIALNUM;
   bf_sts_Voi.STUP_VOIREC_STR_CANCEL = STUP_VOIREC_STR_CANCEL;
   bf_sts_Voi.STUP_VOIREC_STR_BACK = STUP_VOIREC_STR_BACK;
   bf_sts_Voi.STUP_VOIREC_STR_TIME = STUP_VOIREC_STR_TIME;
   bf_sts_Voi.STUP_VOIREC_STR_REPEAT = STUP_VOIREC_STR_REPEAT;
   bf_sts_Voi.STUP_VOIREC_STR_CHANGE = STUP_VOIREC_STR_CHANGE;
   bf_sts_Voi.STUP_VOIREC_STR_AVOPE = STUP_VOIREC_STR_AVOPE;
   bf_sts_Voi.STUP_VOIREC_STR_AVOPE1 = STUP_VOIREC_STR_AVOPE1;
   bf_sts_Voi.STUP_VOIREC_STR_AVOPE2 = STUP_VOIREC_STR_AVOPE2;
   bf_sts_Voi.STUP_VOIREC_STR_AVSRC = STUP_VOIREC_STR_AVSRC;
   bf_sts_Voi.STUP_VOIREC_STR_AVSRC1 = STUP_VOIREC_STR_AVSRC1;
   bf_sts_Voi.STUP_VOIREC_STR_AVSRC2 = STUP_VOIREC_STR_AVSRC2;
   bf_sts_Voi.STUP_VOIREC_STR_PHONE = STUP_VOIREC_STR_PHONE;
   bf_sts_Voi.STUP_VOIREC_STR_PHONE1 = STUP_VOIREC_STR_PHONE1;
   bf_sts_Voi.STUP_VOIREC_STR_PHONE2 = STUP_VOIREC_STR_PHONE2;
   bf_sts_Voi.STUP_VOIREC_STR_NAVI = STUP_VOIREC_STR_NAVI;
   bf_sts_Voi.STUP_VOIREC_STR_NAVI1 = STUP_VOIREC_STR_NAVI1;
   bf_sts_Voi.STUP_VOIREC_STR_NAVI2 = STUP_VOIREC_STR_NAVI2;
   bf_sts_Voi.STUP_VOIREC_STR_MAINMENU = STUP_VOIREC_STR_MAINMENU;
   bf_sts_Voi.STUP_VOIREC_STR_MAINTXT1 = STUP_VOIREC_STR_MAINTXT1;
   bf_sts_Voi.STUP_VOIREC_STR_MAINTXT2 = STUP_VOIREC_STR_MAINTXT2;
   bf_sts_Voi.STUP_VOIREC_STR_MAINTXT3 = STUP_VOIREC_STR_MAINTXT3;
   bf_sts_Voi.STUP_VOIREC_STR_MAINTXT4 = STUP_VOIREC_STR_MAINTXT4;
   bf_sts_Voi.STUP_VOIREC_STR_MAINHELP = STUP_VOIREC_STR_MAINHELP;
   bf_sts_Voi.STUP_VOIREC_STR_HELPTITLE = STUP_VOIREC_STR_HELPTITLE;
   bf_sts_Voi.STUP_VOIREC_STS_HELPLST1STR = STUP_VOIREC_STS_HELPLST1STR;
   bf_sts_Voi.STUP_VOIREC_STS_HELPLST2STR = STUP_VOIREC_STS_HELPLST2STR;
   bf_sts_Voi.STUP_VOIREC_STS_HELPLST3STR = STUP_VOIREC_STS_HELPLST3STR;
   bf_sts_Voi.STUP_VOIREC_STS_HELPLST4STR = STUP_VOIREC_STS_HELPLST4STR;
   bf_sts_Voi.STUP_VOIREC_STS_HELPLST5STR = STUP_VOIREC_STS_HELPLST5STR;
   bf_sts_Voi.STUP_VOIREC_STS_HELPLST6STR = STUP_VOIREC_STS_HELPLST6STR;
   bf_sts_Voi.STUP_VOIREC_STR_SCHARTTITLE = STUP_VOIREC_STR_SCHARTTITLE;
   bf_sts_Voi.STUP_VOIREC_STR_SCHARTLST = STUP_VOIREC_STR_SCHARTLST;
   bf_sts_Voi.STUP_VOIREC_STR_SCHGENTITLE = STUP_VOIREC_STR_SCHGENTITLE;
   bf_sts_Voi.STUP_VOIREC_STR_SCHGENLST = STUP_VOIREC_STR_SCHGENLST;
   bf_sts_Voi.STUP_VOIREC_STR_SCHPLYTITLE = STUP_VOIREC_STR_SCHPLYTITLE;
   bf_sts_Voi.STUP_VOIREC_STR_SCHPLYLST = STUP_VOIREC_STR_SCHPLYLST;
   bf_sts_Voi.STUP_VOIREC_STR_PHMNTITLE = STUP_VOIREC_STR_PHMNTITLE;
   bf_sts_Voi.STUP_VOIREC_STR_PHOMENULST1 = STUP_VOIREC_STR_PHOMENULST1;
   bf_sts_Voi.STUP_VOIREC_STR_PHOMENULST2 = STUP_VOIREC_STR_PHOMENULST2;
   bf_sts_Voi.STUP_VOIREC_STR_PHOMENULST3 = STUP_VOIREC_STR_PHOMENULST3;
   bf_sts_Voi.STUP_VOIREC_STR_PHOMENULST4 = STUP_VOIREC_STR_PHOMENULST4;
   bf_sts_Voi.STUP_VOIREC_STR_PHOMENULST5 = STUP_VOIREC_STR_PHOMENULST5;
   bf_sts_Voi.STUP_VOIREC_STR_PHOMENULST6 = STUP_VOIREC_STR_PHOMENULST6;
   bf_sts_Voi.STUP_VOIREC_STR_LCTCHCTITLE = STUP_VOIREC_STR_LCTCHCTITLE;
   bf_sts_Voi.STUP_VOIREC_STR_LCTCHCNAME = STUP_VOIREC_STR_LCTCHCNAME;
   bf_sts_Voi.STUP_VOIREC_STR_LCTCHCLST1 = STUP_VOIREC_STR_LCTCHCLST1;
   bf_sts_Voi.STUP_VOIREC_STR_LCTCHCLST2 = STUP_VOIREC_STR_LCTCHCLST2;
   bf_sts_Voi.STUP_VOIREC_STR_LCTCHCLST3 = STUP_VOIREC_STR_LCTCHCLST3;
   bf_sts_Voi.STUP_VOIREC_STR_LCTCHCLST4 = STUP_VOIREC_STR_LCTCHCLST4;
   bf_sts_Voi.STUP_VOIREC_STR_CALLTITLE = STUP_VOIREC_STR_CALLTITLE;
   bf_sts_Voi.STUP_VOIREC_STR_CALLNAMETXT = STUP_VOIREC_STR_CALLNAMETXT;
   bf_sts_Voi.STUP_VOIREC_STR_CALLYES = STUP_VOIREC_STR_CALLYES;
   bf_sts_Voi.STUP_VOIREC_STR_CALLNO = STUP_VOIREC_STR_CALLNO;
   bf_sts_Voi.STUP_VOIREC_STR_LSTCHCTITLE = STUP_VOIREC_STR_LSTCHCTITLE;
   bf_sts_Voi.STUP_VOIREC_STR_SPDDIALTITLE = STUP_VOIREC_STR_SPDDIALTITLE;
   bf_sts_Voi.STUP_VOIREC_STR_HISINCTITLE = STUP_VOIREC_STR_HISINCTITLE;
   bf_sts_Voi.STUP_VOIREC_STR_HISINCOUT = STUP_VOIREC_STR_HISINCOUT;
   bf_sts_Voi.STUP_VOIREC_STR_HISOUTCTITLE = STUP_VOIREC_STR_HISOUTCTITLE;
   bf_sts_Voi.STUP_VOIREC_STR_HISOUTCIN = STUP_VOIREC_STR_HISOUTCIN;
   bf_sts_Voi.STUP_VOIREC_STR_DALTITLE = STUP_VOIREC_STR_DALTITLE;
   bf_sts_Voi.STUP_VOIREC_STR_DIALNUM = STUP_VOIREC_STR_DIALNUM;
   bf_sts_Voi.STUP_VOIREC_STR_DALCAL = STUP_VOIREC_STR_DALCAL;
   bf_sts_Voi.STUP_VOIREC_STR_DALDEL = STUP_VOIREC_STR_DALDEL;
   bf_sts_Voi.STUP_VOIREC_STR_SCHFDTITLE = STUP_VOIREC_STR_SCHFDTITLE;
   bf_sts_Voi.STUP_VOIREC_STR_SCHFDNAME = STUP_VOIREC_STR_SCHFDNAME;
   bf_sts_Voi.STUP_VOIREC_STS_SPDDIALLSTNO1 = STUP_VOIREC_STS_SPDDIALLSTNO1;
   bf_sts_Voi.STUP_VOIREC_STS_SPDDIALLSTNO2 = STUP_VOIREC_STS_SPDDIALLSTNO2;
   bf_sts_Voi.STUP_VOIREC_STS_SPDDIALLSTNO3 = STUP_VOIREC_STS_SPDDIALLSTNO3;
   bf_sts_Voi.STUP_VOIREC_STS_SPDDIALLSTNO4 = STUP_VOIREC_STS_SPDDIALLSTNO4;
   bf_sts_Voi.STUP_VOIREC_STS_SPDDIALLSTNO5 = STUP_VOIREC_STS_SPDDIALLSTNO5;
   fc_com_VoiUpdBtn();
   fc_com_VoiUpdSts(bf_sts_Voi.STUP_VOIREC_STS_MOD);
}
function objEventStsUpdSudHdlr(STUP_SUD1_BTN_EQSET, STUP_SUD1_BTN_POSSET, STUP_SUD1_BTN_LOUON, STUP_SUD1_BTN_LOUOFF, STUP_SUD1_BTN_ASLHIGH, STUP_SUD1_BTN_ASLMID, STUP_SUD1_BTN_ASLLOW, STUP_SUD1_BTN_ASLOFF, STUP_SUD1_BTN_SVCUP, STUP_SUD1_BTN_SVCDN, STUP_SUD1_BTN_BACK, STUP_SUD2_BTN_FRQ63, STUP_SUD2_BTN_FRQ125, STUP_SUD2_BTN_FRQ250, STUP_SUD2_BTN_FRQ500, STUP_SUD2_BTN_FRQ1K, STUP_SUD2_BTN_FRQ4K, STUP_SUD2_BTN_FRQ12K, STUP_SUD2_BTN_EQ1, STUP_SUD2_BTN_EQ2, STUP_SUD2_BTN_EQ3, STUP_SUD2_BTN_EQ4, STUP_SUD2_BTN_EQ5, STUP_SUD2_BTN_FLAT, STUP_SUD2_BTN_LVLUP, STUP_SUD2_BTN_LVLDN, STUP_SUD2_BTN_BACK, STUP_SUD4_BTN_TYPE, STUP_SUD4_BTN_OFF, STUP_SUD4_BTN_FAD, STUP_SUD4_BTN_BACK, STUP_SUD5_BTN_FADF, STUP_SUD5_BTN_FADR, STUP_SUD5_BTN_BALR, STUP_SUD5_BTN_BALL, STUP_SUD5_BTN_CEN, STUP_SUD5_BTN_POS, STUP_SUD5_BTN_BACK, STUP_SUD6_BTN_CON, STUP_SUD6_BTN_SED, STUP_SUD6_BTN_WAG, STUP_SUD6_BTN_MIN, STUP_SUD6_BTN_SUV, STUP_SUD6_BTN_SMA, STUP_SUD6_BTN_TRA, STUP_SUD6_BTN_OTH, STUP_SUD6_BTN_BACK, STUP_SUD1_STS_SVC, STUP_SUD2_STS_EQ63, STUP_SUD2_STS_EQ125, STUP_SUD2_STS_EQ250, STUP_SUD2_STS_EQ500, STUP_SUD2_STS_EQ1K, STUP_SUD2_STS_EQ4K, STUP_SUD2_STS_EQ12K, STUP_SUD4_STS_POSL, STUP_SUD4_STS_POSR, STUP_SUD4_STS_POSB, STUP_SUD5_STS_FAD, STUP_SUD5_STS_BAL, STUP_SUD1_STR_TLT, STUP_SUD1_STR_EQS, STUP_SUD1_STR_SP, STUP_SUD1_STR_LDS, STUP_SUD1_STR_ASL, STUP_SUD1_STR_SVC1, STUP_SUD1_STR_EQSET, STUP_SUD1_STR_POSSET, STUP_SUD1_STR_LOUON, STUP_SUD1_STR_LOUOFF, STUP_SUD1_STR_ASLHIGH, STUP_SUD1_STR_ASLMID, STUP_SUD1_STR_ASLLOW, STUP_SUD1_STR_ASLOFF, STUP_SUD2_STR_EQS, STUP_SUD2_STR_EQ1, STUP_SUD2_STR_EQ2, STUP_SUD2_STR_EQ3, STUP_SUD2_STR_EQ4, STUP_SUD2_STR_EQ5, STUP_SUD2_STR_FLAT, STUP_SUD2_STR_LEVEL, STUP_SUD4_STR_SPS, STUP_SUD4_STR_TYPE, STUP_SUD4_STR_OFF, STUP_SUD4_STR_FAD, STUP_SUD4_STR_BAL, STUP_SUD5_STR_TLT, STUP_SUD5_STR_FADS, STUP_SUD5_STR_BALS, STUP_SUD5_STR_CEN, STUP_SUD5_STR_POS, STUP_SUD6_STR_VTP, STUP_SUD6_STR_CON, STUP_SUD6_STR_SED, STUP_SUD6_STR_WAG, STUP_SUD6_STR_MIN, STUP_SUD6_STR_SUV, STUP_SUD6_STR_SMA, STUP_SUD6_STR_TRA, STUP_SUD6_STR_OTH)
{
   bf_sts_Sud.STUP_SUD1_BTN_EQSET = STUP_SUD1_BTN_EQSET;
   bf_sts_Sud.STUP_SUD1_BTN_POSSET = STUP_SUD1_BTN_POSSET;
   bf_sts_Sud.STUP_SUD1_BTN_LOUON = STUP_SUD1_BTN_LOUON;
   bf_sts_Sud.STUP_SUD1_BTN_LOUOFF = STUP_SUD1_BTN_LOUOFF;
   bf_sts_Sud.STUP_SUD1_BTN_ASLHIGH = STUP_SUD1_BTN_ASLHIGH;
   bf_sts_Sud.STUP_SUD1_BTN_ASLMID = STUP_SUD1_BTN_ASLMID;
   bf_sts_Sud.STUP_SUD1_BTN_ASLLOW = STUP_SUD1_BTN_ASLLOW;
   bf_sts_Sud.STUP_SUD1_BTN_ASLOFF = STUP_SUD1_BTN_ASLOFF;
   bf_sts_Sud.STUP_SUD1_BTN_SVCUP = STUP_SUD1_BTN_SVCUP;
   bf_sts_Sud.STUP_SUD1_BTN_SVCDN = STUP_SUD1_BTN_SVCDN;
   bf_sts_Sud.STUP_SUD1_BTN_BACK = STUP_SUD1_BTN_BACK;
   bf_sts_Sud.STUP_SUD2_BTN_FRQ63 = STUP_SUD2_BTN_FRQ63;
   bf_sts_Sud.STUP_SUD2_BTN_FRQ125 = STUP_SUD2_BTN_FRQ125;
   bf_sts_Sud.STUP_SUD2_BTN_FRQ250 = STUP_SUD2_BTN_FRQ250;
   bf_sts_Sud.STUP_SUD2_BTN_FRQ500 = STUP_SUD2_BTN_FRQ500;
   bf_sts_Sud.STUP_SUD2_BTN_FRQ1K = STUP_SUD2_BTN_FRQ1K;
   bf_sts_Sud.STUP_SUD2_BTN_FRQ4K = STUP_SUD2_BTN_FRQ4K;
   bf_sts_Sud.STUP_SUD2_BTN_FRQ12K = STUP_SUD2_BTN_FRQ12K;
   bf_sts_Sud.STUP_SUD2_BTN_EQ1 = STUP_SUD2_BTN_EQ1;
   bf_sts_Sud.STUP_SUD2_BTN_EQ2 = STUP_SUD2_BTN_EQ2;
   bf_sts_Sud.STUP_SUD2_BTN_EQ3 = STUP_SUD2_BTN_EQ3;
   bf_sts_Sud.STUP_SUD2_BTN_EQ4 = STUP_SUD2_BTN_EQ4;
   bf_sts_Sud.STUP_SUD2_BTN_EQ5 = STUP_SUD2_BTN_EQ5;
   bf_sts_Sud.STUP_SUD2_BTN_FLAT = STUP_SUD2_BTN_FLAT;
   bf_sts_Sud.STUP_SUD2_BTN_LVLUP = STUP_SUD2_BTN_LVLUP;
   bf_sts_Sud.STUP_SUD2_BTN_LVLDN = STUP_SUD2_BTN_LVLDN;
   bf_sts_Sud.STUP_SUD2_BTN_BACK = STUP_SUD2_BTN_BACK;
   bf_sts_Sud.STUP_SUD4_BTN_TYPE = STUP_SUD4_BTN_TYPE;
   bf_sts_Sud.STUP_SUD4_BTN_OFF = STUP_SUD4_BTN_OFF;
   bf_sts_Sud.STUP_SUD4_BTN_FAD = STUP_SUD4_BTN_FAD;
   bf_sts_Sud.STUP_SUD4_BTN_BACK = STUP_SUD4_BTN_BACK;
   bf_sts_Sud.STUP_SUD5_BTN_FADF = STUP_SUD5_BTN_FADF;
   bf_sts_Sud.STUP_SUD5_BTN_FADR = STUP_SUD5_BTN_FADR;
   bf_sts_Sud.STUP_SUD5_BTN_BALR = STUP_SUD5_BTN_BALR;
   bf_sts_Sud.STUP_SUD5_BTN_BALL = STUP_SUD5_BTN_BALL;
   bf_sts_Sud.STUP_SUD5_BTN_CEN = STUP_SUD5_BTN_CEN;
   bf_sts_Sud.STUP_SUD5_BTN_POS = STUP_SUD5_BTN_POS;
   bf_sts_Sud.STUP_SUD5_BTN_BACK = STUP_SUD5_BTN_BACK;
   bf_sts_Sud.STUP_SUD6_BTN_CON = STUP_SUD6_BTN_CON;
   bf_sts_Sud.STUP_SUD6_BTN_SED = STUP_SUD6_BTN_SED;
   bf_sts_Sud.STUP_SUD6_BTN_WAG = STUP_SUD6_BTN_WAG;
   bf_sts_Sud.STUP_SUD6_BTN_MIN = STUP_SUD6_BTN_MIN;
   bf_sts_Sud.STUP_SUD6_BTN_SUV = STUP_SUD6_BTN_SUV;
   bf_sts_Sud.STUP_SUD6_BTN_SMA = STUP_SUD6_BTN_SMA;
   bf_sts_Sud.STUP_SUD6_BTN_TRA = STUP_SUD6_BTN_TRA;
   bf_sts_Sud.STUP_SUD6_BTN_OTH = STUP_SUD6_BTN_OTH;
   bf_sts_Sud.STUP_SUD6_BTN_BACK = STUP_SUD6_BTN_BACK;
   bf_sts_Sud.STUP_SUD1_STS_SVC = STUP_SUD1_STS_SVC;
   bf_sts_Sud.STUP_SUD2_STS_EQ63 = STUP_SUD2_STS_EQ63;
   bf_sts_Sud.STUP_SUD2_STS_EQ125 = STUP_SUD2_STS_EQ125;
   bf_sts_Sud.STUP_SUD2_STS_EQ250 = STUP_SUD2_STS_EQ250;
   bf_sts_Sud.STUP_SUD2_STS_EQ500 = STUP_SUD2_STS_EQ500;
   bf_sts_Sud.STUP_SUD2_STS_EQ1K = STUP_SUD2_STS_EQ1K;
   bf_sts_Sud.STUP_SUD2_STS_EQ4K = STUP_SUD2_STS_EQ4K;
   bf_sts_Sud.STUP_SUD2_STS_EQ12K = STUP_SUD2_STS_EQ12K;
   bf_sts_Sud.STUP_SUD4_STS_POSL = STUP_SUD4_STS_POSL;
   bf_sts_Sud.STUP_SUD4_STS_POSR = STUP_SUD4_STS_POSR;
   bf_sts_Sud.STUP_SUD4_STS_POSB = STUP_SUD4_STS_POSB;
   bf_sts_Sud.STUP_SUD5_STS_FAD = STUP_SUD5_STS_FAD;
   bf_sts_Sud.STUP_SUD5_STS_BAL = STUP_SUD5_STS_BAL;
   bf_sts_Sud.STUP_SUD1_STR_TLT = STUP_SUD1_STR_TLT;
   bf_sts_Sud.STUP_SUD1_STR_EQS = STUP_SUD1_STR_EQS;
   bf_sts_Sud.STUP_SUD1_STR_SP = STUP_SUD1_STR_SP;
   bf_sts_Sud.STUP_SUD1_STR_LDS = STUP_SUD1_STR_LDS;
   bf_sts_Sud.STUP_SUD1_STR_ASL = STUP_SUD1_STR_ASL;
   bf_sts_Sud.STUP_SUD1_STR_SVC1 = STUP_SUD1_STR_SVC1;
   bf_sts_Sud.STUP_SUD1_STR_EQSET = STUP_SUD1_STR_EQSET;
   bf_sts_Sud.STUP_SUD1_STR_POSSET = STUP_SUD1_STR_POSSET;
   bf_sts_Sud.STUP_SUD1_STR_LOUON = STUP_SUD1_STR_LOUON;
   bf_sts_Sud.STUP_SUD1_STR_LOUOFF = STUP_SUD1_STR_LOUOFF;
   bf_sts_Sud.STUP_SUD1_STR_ASLHIGH = STUP_SUD1_STR_ASLHIGH;
   bf_sts_Sud.STUP_SUD1_STR_ASLMID = STUP_SUD1_STR_ASLMID;
   bf_sts_Sud.STUP_SUD1_STR_ASLLOW = STUP_SUD1_STR_ASLLOW;
   bf_sts_Sud.STUP_SUD1_STR_ASLOFF = STUP_SUD1_STR_ASLOFF;
   bf_sts_Sud.STUP_SUD2_STR_EQS = STUP_SUD2_STR_EQS;
   bf_sts_Sud.STUP_SUD2_STR_EQ1 = STUP_SUD2_STR_EQ1;
   bf_sts_Sud.STUP_SUD2_STR_EQ2 = STUP_SUD2_STR_EQ2;
   bf_sts_Sud.STUP_SUD2_STR_EQ3 = STUP_SUD2_STR_EQ3;
   bf_sts_Sud.STUP_SUD2_STR_EQ4 = STUP_SUD2_STR_EQ4;
   bf_sts_Sud.STUP_SUD2_STR_EQ5 = STUP_SUD2_STR_EQ5;
   bf_sts_Sud.STUP_SUD2_STR_FLAT = STUP_SUD2_STR_FLAT;
   bf_sts_Sud.STUP_SUD2_STR_LEVEL = STUP_SUD2_STR_LEVEL;
   bf_sts_Sud.STUP_SUD4_STR_SPS = STUP_SUD4_STR_SPS;
   bf_sts_Sud.STUP_SUD4_STR_TYPE = STUP_SUD4_STR_TYPE;
   bf_sts_Sud.STUP_SUD4_STR_OFF = STUP_SUD4_STR_OFF;
   bf_sts_Sud.STUP_SUD4_STR_FAD = STUP_SUD4_STR_FAD;
   bf_sts_Sud.STUP_SUD4_STR_BAL = STUP_SUD4_STR_BAL;
   bf_sts_Sud.STUP_SUD5_STR_TLT = STUP_SUD5_STR_TLT;
   bf_sts_Sud.STUP_SUD5_STR_FADS = STUP_SUD5_STR_FADS;
   bf_sts_Sud.STUP_SUD5_STR_BALS = STUP_SUD5_STR_BALS;
   bf_sts_Sud.STUP_SUD5_STR_CEN = STUP_SUD5_STR_CEN;
   bf_sts_Sud.STUP_SUD5_STR_POS = STUP_SUD5_STR_POS;
   bf_sts_Sud.STUP_SUD6_STR_VTP = STUP_SUD6_STR_VTP;
   bf_sts_Sud.STUP_SUD6_STR_CON = STUP_SUD6_STR_CON;
   bf_sts_Sud.STUP_SUD6_STR_SED = STUP_SUD6_STR_SED;
   bf_sts_Sud.STUP_SUD6_STR_WAG = STUP_SUD6_STR_WAG;
   bf_sts_Sud.STUP_SUD6_STR_MIN = STUP_SUD6_STR_MIN;
   bf_sts_Sud.STUP_SUD6_STR_SUV = STUP_SUD6_STR_SUV;
   bf_sts_Sud.STUP_SUD6_STR_SMA = STUP_SUD6_STR_SMA;
   bf_sts_Sud.STUP_SUD6_STR_TRA = STUP_SUD6_STR_TRA;
   bf_sts_Sud.STUP_SUD6_STR_OTH = STUP_SUD6_STR_OTH;
   fc_com_SudUpdSts();
}
function objEventStsUpdInTopHdlr(STUP_INTOP_BTN_SET, STUP_INTOP_BTN_VER, STUP_INTOP_BTN_DIX, STUP_INTOP_BTN_CHK, STUP_INTOP_BTN_LNG, STUP_INTOP_BTN_SEC, STUP_INTOP_BTN_SD, STUP_INTOP_BTN_BT, STUP_INTOP_STR_BTNSET, STUP_INTOP_STR_BTNVER, STUP_INTOP_STR_BTNDIX1, STUP_INTOP_STR_BTNDIX2, STUP_INTOP_STR_BTNDIX3, STUP_INTOP_STR_BTNCHK, STUP_INTOP_STR_BTNLNG, STUP_INTOP_STR_BTNSEC, STUP_INTOP_STR_BTNSD, STUP_INTOP_STR_BTNBT)
{
   bf_sts_InTop.STUP_INTOP_BTN_SET = STUP_INTOP_BTN_SET;
   bf_sts_InTop.STUP_INTOP_BTN_VER = STUP_INTOP_BTN_VER;
   bf_sts_InTop.STUP_INTOP_BTN_DIX = STUP_INTOP_BTN_DIX;
   bf_sts_InTop.STUP_INTOP_BTN_CHK = STUP_INTOP_BTN_CHK;
   bf_sts_InTop.STUP_INTOP_BTN_LNG = STUP_INTOP_BTN_LNG;
   bf_sts_InTop.STUP_INTOP_BTN_SEC = STUP_INTOP_BTN_SEC;
   bf_sts_InTop.STUP_INTOP_BTN_SD = STUP_INTOP_BTN_SD;
   bf_sts_InTop.STUP_INTOP_BTN_BT = STUP_INTOP_BTN_BT;
   bf_sts_InTop.STUP_INTOP_STR_BTNSET = STUP_INTOP_STR_BTNSET;
   bf_sts_InTop.STUP_INTOP_STR_BTNVER = STUP_INTOP_STR_BTNVER;
   bf_sts_InTop.STUP_INTOP_STR_BTNDIX1 = STUP_INTOP_STR_BTNDIX1;
   bf_sts_InTop.STUP_INTOP_STR_BTNDIX2 = STUP_INTOP_STR_BTNDIX2;
   bf_sts_InTop.STUP_INTOP_STR_BTNDIX3 = STUP_INTOP_STR_BTNDIX3;
   bf_sts_InTop.STUP_INTOP_STR_BTNCHK = STUP_INTOP_STR_BTNCHK;
   bf_sts_InTop.STUP_INTOP_STR_BTNLNG = STUP_INTOP_STR_BTNLNG;
   bf_sts_InTop.STUP_INTOP_STR_BTNSEC = STUP_INTOP_STR_BTNSEC;
   bf_sts_InTop.STUP_INTOP_STR_BTNSD = STUP_INTOP_STR_BTNSD;
   bf_sts_InTop.STUP_INTOP_STR_BTNBT = STUP_INTOP_STR_BTNBT;
   if(nCurrentMode == N_MODE_INTOP)
   {
      fc_com_InTopUpdSts();
   }
}
function objEventStsUpdInSet1Hdlr(STUP_INSET1_BTN_BACK, STUP_INSET1_BTN_DEL, STUP_INSET1_BTN_SETINI, STUP_INSET1_BTN_LUP, STUP_INSET1_BTN_LDN, STUP_INSET1_BTN_GREEN, STUP_INSET1_BTN_AMBER, STUP_INSET1_BTN_BLUE, STUP_INSET1_BTN_BLACK, STUP_INSET1_BTN_OPNDT, STUP_INSET1_BTN_OPNCM, STUP_INSET1_BTN_CLKON, STUP_INSET1_BTN_CLKOFF, STUP_INSET1_BTN_TIM12, STUP_INSET1_BTN_TIM24, STUP_INSET1_BTN_TZONE, STUP_INSET1_STR_BTNDEL, STUP_INSET1_STR_BTNSETINI, STUP_INSET1_STR_BTNOPNDT, STUP_INSET1_STR_BTNOPNCM, STUP_INSET1_STR_BTNCLKON, STUP_INSET1_STR_BTNCLKOFF, STUP_INSET1_STR_BTNTIM12, STUP_INSET1_STR_BTNTIM24, STUP_INSET1_STR_BTNTZONE, STUP_INSET1_STR_TTLBAS, STUP_INSET1_STR_DSPCOL, STUP_INSET1_STR_DSPOPN, STUP_INSET1_STR_DSPCLK, STUP_INSET1_STR_DSPTIM, STUP_INSET1_STR_DSPTZN)
{
   bf_sts_InSet1.STUP_INSET1_BTN_BACK = STUP_INSET1_BTN_BACK;
   bf_sts_InSet1.STUP_INSET1_BTN_DEL = STUP_INSET1_BTN_DEL;
   bf_sts_InSet1.STUP_INSET1_BTN_SETINI = STUP_INSET1_BTN_SETINI;
   bf_sts_InSet1.STUP_INSET1_BTN_LUP = STUP_INSET1_BTN_LUP;
   bf_sts_InSet1.STUP_INSET1_BTN_LDN = STUP_INSET1_BTN_LDN;
   bf_sts_InSet1.STUP_INSET1_BTN_GREEN = STUP_INSET1_BTN_GREEN;
   bf_sts_InSet1.STUP_INSET1_BTN_AMBER = STUP_INSET1_BTN_AMBER;
   bf_sts_InSet1.STUP_INSET1_BTN_BLUE = STUP_INSET1_BTN_BLUE;
   bf_sts_InSet1.STUP_INSET1_BTN_BLACK = STUP_INSET1_BTN_BLACK;
   bf_sts_InSet1.STUP_INSET1_BTN_OPNDT = STUP_INSET1_BTN_OPNDT;
   bf_sts_InSet1.STUP_INSET1_BTN_OPNCM = STUP_INSET1_BTN_OPNCM;
   bf_sts_InSet1.STUP_INSET1_BTN_CLKON = STUP_INSET1_BTN_CLKON;
   bf_sts_InSet1.STUP_INSET1_BTN_CLKOFF = STUP_INSET1_BTN_CLKOFF;
   bf_sts_InSet1.STUP_INSET1_BTN_TIM12 = STUP_INSET1_BTN_TIM12;
   bf_sts_InSet1.STUP_INSET1_BTN_TIM24 = STUP_INSET1_BTN_TIM24;
   bf_sts_InSet1.STUP_INSET1_BTN_TZONE = STUP_INSET1_BTN_TZONE;
   bf_sts_InSet1.STUP_INSET1_STR_BTNDEL = STUP_INSET1_STR_BTNDEL;
   bf_sts_InSet1.STUP_INSET1_STR_BTNSETINI = STUP_INSET1_STR_BTNSETINI;
   bf_sts_InSet1.STUP_INSET1_STR_BTNOPNDT = STUP_INSET1_STR_BTNOPNDT;
   bf_sts_InSet1.STUP_INSET1_STR_BTNOPNCM = STUP_INSET1_STR_BTNOPNCM;
   bf_sts_InSet1.STUP_INSET1_STR_BTNCLKON = STUP_INSET1_STR_BTNCLKON;
   bf_sts_InSet1.STUP_INSET1_STR_BTNCLKOFF = STUP_INSET1_STR_BTNCLKOFF;
   bf_sts_InSet1.STUP_INSET1_STR_BTNTIM12 = STUP_INSET1_STR_BTNTIM12;
   bf_sts_InSet1.STUP_INSET1_STR_BTNTIM24 = STUP_INSET1_STR_BTNTIM24;
   bf_sts_InSet1.STUP_INSET1_STR_BTNTZONE = STUP_INSET1_STR_BTNTZONE;
   bf_sts_InSet1.STUP_INSET1_STR_TTLBAS = STUP_INSET1_STR_TTLBAS;
   bf_sts_InSet1.STUP_INSET1_STR_DSPCOL = STUP_INSET1_STR_DSPCOL;
   bf_sts_InSet1.STUP_INSET1_STR_DSPOPN = STUP_INSET1_STR_DSPOPN;
   bf_sts_InSet1.STUP_INSET1_STR_DSPCLK = STUP_INSET1_STR_DSPCLK;
   bf_sts_InSet1.STUP_INSET1_STR_DSPTIM = STUP_INSET1_STR_DSPTIM;
   bf_sts_InSet1.STUP_INSET1_STR_DSPTZN = STUP_INSET1_STR_DSPTZN;
   if(nCurrentMode == N_MODE_INSET1)
   {
      fc_com_InSet1UpdSts();
   }
}
function objEventStsUpdInSet2Hdlr(STUP_INSET2_BTN_BACK, STUP_INSET2_BTN_DEL, STUP_INSET2_BTN_SETINI, STUP_INSET2_BTN_LUP, STUP_INSET2_BTN_LDN, STUP_INSET2_BTN_DNHED, STUP_INSET2_BTN_DNTIM, STUP_INSET2_BTN_DNNON, STUP_INSET2_BTN_DNSET, STUP_INSET2_BTN_DNDAY, STUP_INSET2_BTN_DNNGT, STUP_INSET2_BTN_VRC, STUP_INSET2_BTN_OPEON, STUP_INSET2_BTN_OPEOFF, STUP_INSET2_STR_BTNDEL, STUP_INSET2_STR_BTNSETINI, STUP_INSET2_STR_BTNDNHED, STUP_INSET2_STR_BTNDNTIM, STUP_INSET2_STR_BTNDNNON, STUP_INSET2_STR_BTNDNSET, STUP_INSET2_STR_BTNDNDAY, STUP_INSET2_STR_BTNDNNGT, STUP_INSET2_STR_BTNVRC, STUP_INSET2_STR_BTNOPEON, STUP_INSET2_STR_BTNOPEOFF, STUP_INSET2_STR_TTLBAS, STUP_INSET2_STR_DSPDN1, STUP_INSET2_STR_DSPDN2, STUP_INSET2_STR_DSPDN3, STUP_INSET2_STR_DSPVRC1, STUP_INSET2_STR_DSPVRC2, STUP_INSET2_STR_DSPVRC3, STUP_INSET2_STR_DSPOPE)
{
   bf_sts_InSet2.STUP_INSET2_BTN_BACK = STUP_INSET2_BTN_BACK;
   bf_sts_InSet2.STUP_INSET2_BTN_DEL = STUP_INSET2_BTN_DEL;
   bf_sts_InSet2.STUP_INSET2_BTN_SETINI = STUP_INSET2_BTN_SETINI;
   bf_sts_InSet2.STUP_INSET2_BTN_LUP = STUP_INSET2_BTN_LUP;
   bf_sts_InSet2.STUP_INSET2_BTN_LDN = STUP_INSET2_BTN_LDN;
   bf_sts_InSet2.STUP_INSET2_BTN_DNHED = STUP_INSET2_BTN_DNHED;
   bf_sts_InSet2.STUP_INSET2_BTN_DNTIM = STUP_INSET2_BTN_DNTIM;
   bf_sts_InSet2.STUP_INSET2_BTN_DNNON = STUP_INSET2_BTN_DNNON;
   bf_sts_InSet2.STUP_INSET2_BTN_DNSET = STUP_INSET2_BTN_DNSET;
   bf_sts_InSet2.STUP_INSET2_BTN_DNDAY = STUP_INSET2_BTN_DNDAY;
   bf_sts_InSet2.STUP_INSET2_BTN_DNNGT = STUP_INSET2_BTN_DNNGT;
   bf_sts_InSet2.STUP_INSET2_BTN_VRC = STUP_INSET2_BTN_VRC;
   bf_sts_InSet2.STUP_INSET2_BTN_OPEON = STUP_INSET2_BTN_OPEON;
   bf_sts_InSet2.STUP_INSET2_BTN_OPEOFF = STUP_INSET2_BTN_OPEOFF;
   bf_sts_InSet2.STUP_INSET2_STR_BTNDEL = STUP_INSET2_STR_BTNDEL;
   bf_sts_InSet2.STUP_INSET2_STR_BTNSETINI = STUP_INSET2_STR_BTNSETINI;
   bf_sts_InSet2.STUP_INSET2_STR_BTNDNHED = STUP_INSET2_STR_BTNDNHED;
   bf_sts_InSet2.STUP_INSET2_STR_BTNDNTIM = STUP_INSET2_STR_BTNDNTIM;
   bf_sts_InSet2.STUP_INSET2_STR_BTNDNNON = STUP_INSET2_STR_BTNDNNON;
   bf_sts_InSet2.STUP_INSET2_STR_BTNDNSET = STUP_INSET2_STR_BTNDNSET;
   bf_sts_InSet2.STUP_INSET2_STR_BTNDNDAY = STUP_INSET2_STR_BTNDNDAY;
   bf_sts_InSet2.STUP_INSET2_STR_BTNDNNGT = STUP_INSET2_STR_BTNDNNGT;
   bf_sts_InSet2.STUP_INSET2_STR_BTNVRC = STUP_INSET2_STR_BTNVRC;
   bf_sts_InSet2.STUP_INSET2_STR_BTNOPEON = STUP_INSET2_STR_BTNOPEON;
   bf_sts_InSet2.STUP_INSET2_STR_BTNOPEOFF = STUP_INSET2_STR_BTNOPEOFF;
   bf_sts_InSet2.STUP_INSET2_STR_TTLBAS = STUP_INSET2_STR_TTLBAS;
   bf_sts_InSet2.STUP_INSET2_STR_DSPDN1 = STUP_INSET2_STR_DSPDN1;
   bf_sts_InSet2.STUP_INSET2_STR_DSPDN2 = STUP_INSET2_STR_DSPDN2;
   bf_sts_InSet2.STUP_INSET2_STR_DSPDN3 = STUP_INSET2_STR_DSPDN3;
   bf_sts_InSet2.STUP_INSET2_STR_DSPVRC1 = STUP_INSET2_STR_DSPVRC1;
   bf_sts_InSet2.STUP_INSET2_STR_DSPVRC2 = STUP_INSET2_STR_DSPVRC2;
   bf_sts_InSet2.STUP_INSET2_STR_DSPVRC3 = STUP_INSET2_STR_DSPVRC3;
   bf_sts_InSet2.STUP_INSET2_STR_DSPOPE = STUP_INSET2_STR_DSPOPE;
   if(nCurrentMode == N_MODE_INSET2)
   {
      fc_com_InSet2UpdSts();
   }
}
function objEventStsUpdInTimHdlr(STUP_INTIM_BTN_BACK, STUP_INTIM_BTN_DONE, STUP_INTIM_BTN_STAHUP, STUP_INTIM_BTN_STAHDN, STUP_INTIM_BTN_STAMUP, STUP_INTIM_BTN_STAMDN, STUP_INTIM_BTN_ENDHUP, STUP_INTIM_BTN_ENDHDN, STUP_INTIM_BTN_ENDMUP, STUP_INTIM_BTN_ENDMDN, STUP_INTIM_STS_STAHOUR, STUP_INTIM_STS_STAMIN, STUP_INTIM_STS_ENDHOUR, STUP_INTIM_STS_ENDMIN, STUP_INTIM_STR_BTNDONE, STUP_INTIM_STR_TTLBAS, STUP_INTIM_STR_DSPSTA, STUP_INTIM_STR_DSPEND)
{
   bf_sts_InTim.STUP_INTIM_BTN_BACK = STUP_INTIM_BTN_BACK;
   bf_sts_InTim.STUP_INTIM_BTN_DONE = STUP_INTIM_BTN_DONE;
   bf_sts_InTim.STUP_INTIM_BTN_STAHUP = STUP_INTIM_BTN_STAHUP;
   bf_sts_InTim.STUP_INTIM_BTN_STAHDN = STUP_INTIM_BTN_STAHDN;
   bf_sts_InTim.STUP_INTIM_BTN_STAMUP = STUP_INTIM_BTN_STAMUP;
   bf_sts_InTim.STUP_INTIM_BTN_STAMDN = STUP_INTIM_BTN_STAMDN;
   bf_sts_InTim.STUP_INTIM_BTN_ENDHUP = STUP_INTIM_BTN_ENDHUP;
   bf_sts_InTim.STUP_INTIM_BTN_ENDHDN = STUP_INTIM_BTN_ENDHDN;
   bf_sts_InTim.STUP_INTIM_BTN_ENDMUP = STUP_INTIM_BTN_ENDMUP;
   bf_sts_InTim.STUP_INTIM_BTN_ENDMDN = STUP_INTIM_BTN_ENDMDN;
   bf_sts_InTim.STUP_INTIM_STS_STAHOUR = STUP_INTIM_STS_STAHOUR;
   bf_sts_InTim.STUP_INTIM_STS_STAMIN = STUP_INTIM_STS_STAMIN;
   bf_sts_InTim.STUP_INTIM_STS_ENDHOUR = STUP_INTIM_STS_ENDHOUR;
   bf_sts_InTim.STUP_INTIM_STS_ENDMIN = STUP_INTIM_STS_ENDMIN;
   bf_sts_InTim.STUP_INTIM_STR_BTNDONE = STUP_INTIM_STR_BTNDONE;
   bf_sts_InTim.STUP_INTIM_STR_TTLBAS = STUP_INTIM_STR_TTLBAS;
   bf_sts_InTim.STUP_INTIM_STR_DSPSTA = STUP_INTIM_STR_DSPSTA;
   bf_sts_InTim.STUP_INTIM_STR_DSPEND = STUP_INTIM_STR_DSPEND;
   if(nCurrentMode == N_MODE_INTIM)
   {
      fc_com_InTimUpdSts();
   }
}
function objEventStsUpdInDx1Hdlr(STUP_INDX1_BTN_BACK, STUP_INDX1_BTN_REG, STUP_INDX1_BTN_DER, STUP_INDX1_STR_BTNREG, STUP_INDX1_STR_BTNDER, STUP_INDX1_STR_TTLBAS)
{
   bf_sts_InDx1.STUP_INDX1_BTN_BACK = STUP_INDX1_BTN_BACK;
   bf_sts_InDx1.STUP_INDX1_BTN_REG = STUP_INDX1_BTN_REG;
   bf_sts_InDx1.STUP_INDX1_BTN_DER = STUP_INDX1_BTN_DER;
   bf_sts_InDx1.STUP_INDX1_STR_BTNREG = STUP_INDX1_STR_BTNREG;
   bf_sts_InDx1.STUP_INDX1_STR_BTNDER = STUP_INDX1_STR_BTNDER;
   bf_sts_InDx1.STUP_INDX1_STR_TTLBAS = STUP_INDX1_STR_TTLBAS;
   if(nCurrentMode == N_MODE_INDX1)
   {
      fc_com_InDx1UpdSts();
   }
}
function objEventStsUpdInDx2Hdlr(STUP_INDX2_BTN_BACK, STUP_INDX2_BTN_OK, STUP_INDX2_STS_STRCNT, STUP_INDX2_STR_BTNOK, STUP_INDX2_STR_TTLBAS, STUP_INDX2_STR_DSPDIX1, STUP_INDX2_STR_DSPDIX2, STUP_INDX2_STR_DSPDIX3, STUP_INDX2_STR_DSPDIX4)
{
   bf_sts_InDx2.STUP_INDX2_BTN_BACK = STUP_INDX2_BTN_BACK;
   bf_sts_InDx2.STUP_INDX2_BTN_OK = STUP_INDX2_BTN_OK;
   bf_sts_InDx2.STUP_INDX2_STS_STRCNT = STUP_INDX2_STS_STRCNT;
   bf_sts_InDx2.STUP_INDX2_STR_BTNOK = STUP_INDX2_STR_BTNOK;
   bf_sts_InDx2.STUP_INDX2_STR_TTLBAS = STUP_INDX2_STR_TTLBAS;
   bf_sts_InDx2.STUP_INDX2_STR_DSPDIX1 = STUP_INDX2_STR_DSPDIX1;
   bf_sts_InDx2.STUP_INDX2_STR_DSPDIX2 = STUP_INDX2_STR_DSPDIX2;
   bf_sts_InDx2.STUP_INDX2_STR_DSPDIX3 = STUP_INDX2_STR_DSPDIX3;
   bf_sts_InDx2.STUP_INDX2_STR_DSPDIX4 = STUP_INDX2_STR_DSPDIX4;
   if(nCurrentMode == N_MODE_INDX2)
   {
      fc_com_InDx2UpdSts();
   }
}
function objEventStsUpdInDx3Hdlr(STUP_INDX3_BTN_BACK, STUP_INDX3_BTN_YES, STUP_INDX3_BTN_NO, STUP_INDX3_STS_STRCNT, STUP_INDX3_STR_BTNYES, STUP_INDX3_STR_BTNNO, STUP_INDX3_STR_TTLBAS, STUP_INDX3_STR_DSPDIX1, STUP_INDX3_STR_DSPDIX2, STUP_INDX3_STR_DSPDIX3, STUP_INDX3_STR_DSPDIX4)
{
   bf_sts_InDx3.STUP_INDX3_BTN_BACK = STUP_INDX3_BTN_BACK;
   bf_sts_InDx3.STUP_INDX3_BTN_YES = STUP_INDX3_BTN_YES;
   bf_sts_InDx3.STUP_INDX3_BTN_NO = STUP_INDX3_BTN_NO;
   bf_sts_InDx3.STUP_INDX3_STS_STRCNT = STUP_INDX3_STS_STRCNT;
   bf_sts_InDx3.STUP_INDX3_STR_BTNYES = STUP_INDX3_STR_BTNYES;
   bf_sts_InDx3.STUP_INDX3_STR_BTNNO = STUP_INDX3_STR_BTNNO;
   bf_sts_InDx3.STUP_INDX3_STR_TTLBAS = STUP_INDX3_STR_TTLBAS;
   bf_sts_InDx3.STUP_INDX3_STR_DSPDIX1 = STUP_INDX3_STR_DSPDIX1;
   bf_sts_InDx3.STUP_INDX3_STR_DSPDIX2 = STUP_INDX3_STR_DSPDIX2;
   bf_sts_InDx3.STUP_INDX3_STR_DSPDIX3 = STUP_INDX3_STR_DSPDIX3;
   bf_sts_InDx3.STUP_INDX3_STR_DSPDIX4 = STUP_INDX3_STR_DSPDIX4;
   if(nCurrentMode == N_MODE_INDX3)
   {
      fc_com_InDx3UpdSts();
   }
}
function objEventStsUpdInDx4Hdlr(STUP_INDX4_BTN_BACK, STUP_INDX4_BTN_OK, STUP_INDX4_STS_STRCNT, STUP_INDX4_STR_BTNOK, STUP_INDX4_STR_TTLBAS, STUP_INDX4_STR_DSPDIX1, STUP_INDX4_STR_DSPDIX2, STUP_INDX4_STR_DSPDIX3, STUP_INDX4_STR_DSPDIX4)
{
   bf_sts_InDx4.STUP_INDX4_BTN_BACK = STUP_INDX4_BTN_BACK;
   bf_sts_InDx4.STUP_INDX4_BTN_OK = STUP_INDX4_BTN_OK;
   bf_sts_InDx4.STUP_INDX4_STS_STRCNT = STUP_INDX4_STS_STRCNT;
   bf_sts_InDx4.STUP_INDX4_STR_BTNOK = STUP_INDX4_STR_BTNOK;
   bf_sts_InDx4.STUP_INDX4_STR_TTLBAS = STUP_INDX4_STR_TTLBAS;
   bf_sts_InDx4.STUP_INDX4_STR_DSPDIX1 = STUP_INDX4_STR_DSPDIX1;
   bf_sts_InDx4.STUP_INDX4_STR_DSPDIX2 = STUP_INDX4_STR_DSPDIX2;
   bf_sts_InDx4.STUP_INDX4_STR_DSPDIX3 = STUP_INDX4_STR_DSPDIX3;
   bf_sts_InDx4.STUP_INDX4_STR_DSPDIX4 = STUP_INDX4_STR_DSPDIX4;
   if(nCurrentMode == N_MODE_INDX4)
   {
      fc_com_InDx4UpdSts();
   }
}
function objEventStsUpdInChkHdlr(STUP_INCHK_BTN_BACK, STUP_INCHK_STS_GPS, STUP_INCHK_STS_PKB, STUP_INCHK_STS_REV, STUP_INCHK_STR_TTLBAS, STUP_INCHK_STS_DSPGPS, STUP_INCHK_STS_DSPPKB, STUP_INCHK_STS_DSPREV)
{
   bf_sts_InChk.STUP_INCHK_BTN_BACK = STUP_INCHK_BTN_BACK;
   bf_sts_InChk.STUP_INCHK_STS_GPS = STUP_INCHK_STS_GPS;
   bf_sts_InChk.STUP_INCHK_STS_PKB = STUP_INCHK_STS_PKB;
   bf_sts_InChk.STUP_INCHK_STS_REV = STUP_INCHK_STS_REV;
   bf_sts_InChk.STUP_INCHK_STR_TTLBAS = STUP_INCHK_STR_TTLBAS;
   bf_sts_InChk.STUP_INCHK_STS_DSPGPS = STUP_INCHK_STS_DSPGPS;
   bf_sts_InChk.STUP_INCHK_STS_DSPPKB = STUP_INCHK_STS_DSPPKB;
   bf_sts_InChk.STUP_INCHK_STS_DSPREV = STUP_INCHK_STS_DSPREV;
   if(nCurrentMode == N_MODE_INCHK)
   {
      fc_com_InChkUpdSts();
   }
}
function objEventStsUpdInVerHdlr(STUP_INVER_BTN_BACK, STUP_INVER_BTN_MAP, STUP_INVER_STS_NAVDAY, STUP_INVER_STS_NAVVER, STUP_INVER_STS_AUDDAY, STUP_INVER_STS_AUDVER1, STUP_INVER_STS_AUDVER2, STUP_INVER_STR_BTNMAP, STUP_INVER_STR_TTLBAS, STUP_INVER_STR_DSPNAV, STUP_INVER_STR_DSPAUD)
{
   bf_sts_InVer.STUP_INVER_BTN_BACK = STUP_INVER_BTN_BACK;
   bf_sts_InVer.STUP_INVER_BTN_MAP = STUP_INVER_BTN_MAP;
   bf_sts_InVer.STUP_INVER_STS_NAVDAY = STUP_INVER_STS_NAVDAY;
   bf_sts_InVer.STUP_INVER_STS_NAVVER = STUP_INVER_STS_NAVVER;
   bf_sts_InVer.STUP_INVER_STS_AUDDAY = STUP_INVER_STS_AUDDAY;
   bf_sts_InVer.STUP_INVER_STS_AUDVER1 = STUP_INVER_STS_AUDVER1;
   bf_sts_InVer.STUP_INVER_STS_AUDVER2 = STUP_INVER_STS_AUDVER2;
   bf_sts_InVer.STUP_INVER_STR_BTNMAP = STUP_INVER_STR_BTNMAP;
   bf_sts_InVer.STUP_INVER_STR_TTLBAS = STUP_INVER_STR_TTLBAS;
   bf_sts_InVer.STUP_INVER_STR_DSPNAV = STUP_INVER_STR_DSPNAV;
   bf_sts_InVer.STUP_INVER_STR_DSPAUD = STUP_INVER_STR_DSPAUD;
   if(nCurrentMode == N_MODE_INVER)
   {
      fc_com_InVerUpdSts();
   }
}
function objEventStsUpdInVrcHdlr(STUP_INVRC_BTN_BACK, STUP_INVRC_BTN_INIT, STUP_INVRC_BTN_VOLUP, STUP_INVRC_BTN_VOLDN, STUP_INVRC_STS_VOL, STUP_INVRC_STR_BTNINIT, STUP_INVRC_STR_TTLBAS, STUP_INVRC_STR_DSPVRC)
{
   bf_sts_InVrc.STUP_INVRC_BTN_BACK = STUP_INVRC_BTN_BACK;
   bf_sts_InVrc.STUP_INVRC_BTN_INIT = STUP_INVRC_BTN_INIT;
   bf_sts_InVrc.STUP_INVRC_BTN_VOLUP = STUP_INVRC_BTN_VOLUP;
   bf_sts_InVrc.STUP_INVRC_BTN_VOLDN = STUP_INVRC_BTN_VOLDN;
   bf_sts_InVrc.STUP_INVRC_STS_VOL = STUP_INVRC_STS_VOL;
   bf_sts_InVrc.STUP_INVRC_STR_BTNINIT = STUP_INVRC_STR_BTNINIT;
   bf_sts_InVrc.STUP_INVRC_STR_TTLBAS = STUP_INVRC_STR_TTLBAS;
   bf_sts_InVrc.STUP_INVRC_STR_DSPVRC = STUP_INVRC_STR_DSPVRC;
   if(nCurrentMode == N_MODE_INVRC)
   {
      fc_com_InVrcUpdSts();
   }
}
function objEventStsUpdInTznHdlr(STUP_INTZN_BTN_BACK, STUP_INTZN_BTN_DONE, STUP_INTZN_BTN_AUTON, STUP_INTZN_BTN_AUTOFF, STUP_INTZN_BTN_MNLUP, STUP_INTZN_BTN_MNLDN, STUP_INTZN_STS_TIME, STUP_INTZN_STS_SIGN, STUP_INTZN_STR_BTNDONE, STUP_INTZN_STR_BTNAUTON, STUP_INTZN_STR_BTNAUTOFF, STUP_INTZN_STR_TTLBAS, STUP_INTZN_STR_DSPAUT, STUP_INTZN_STR_DSPMNL, STUP_INTZN_STR_DSPGMT)
{
   bf_sts_InTzn.STUP_INTZN_BTN_BACK = STUP_INTZN_BTN_BACK;
   bf_sts_InTzn.STUP_INTZN_BTN_DONE = STUP_INTZN_BTN_DONE;
   bf_sts_InTzn.STUP_INTZN_BTN_AUTON = STUP_INTZN_BTN_AUTON;
   bf_sts_InTzn.STUP_INTZN_BTN_AUTOFF = STUP_INTZN_BTN_AUTOFF;
   bf_sts_InTzn.STUP_INTZN_BTN_MNLUP = STUP_INTZN_BTN_MNLUP;
   bf_sts_InTzn.STUP_INTZN_BTN_MNLDN = STUP_INTZN_BTN_MNLDN;
   bf_sts_InTzn.STUP_INTZN_STS_TIME = STUP_INTZN_STS_TIME;
   bf_sts_InTzn.STUP_INTZN_STS_SIGN = STUP_INTZN_STS_SIGN;
   bf_sts_InTzn.STUP_INTZN_STR_BTNDONE = STUP_INTZN_STR_BTNDONE;
   bf_sts_InTzn.STUP_INTZN_STR_BTNAUTON = STUP_INTZN_STR_BTNAUTON;
   bf_sts_InTzn.STUP_INTZN_STR_BTNAUTOFF = STUP_INTZN_STR_BTNAUTOFF;
   bf_sts_InTzn.STUP_INTZN_STR_TTLBAS = STUP_INTZN_STR_TTLBAS;
   bf_sts_InTzn.STUP_INTZN_STR_DSPAUT = STUP_INTZN_STR_DSPAUT;
   bf_sts_InTzn.STUP_INTZN_STR_DSPMNL = STUP_INTZN_STR_DSPMNL;
   bf_sts_InTzn.STUP_INTZN_STR_DSPGMT = STUP_INTZN_STR_DSPGMT;
   if(nCurrentMode == N_MODE_INTZN)
   {
      fc_com_InTznUpdSts();
   }
}
function objEventStsUpdInDelHdlr(STUP_INDEL_BTN_BACK, STUP_INDEL_BTN_DEL, STUP_INDEL_BTN_NOT, STUP_INDEL_STR_BTNDEL, STUP_INDEL_STR_BTNNOT, STUP_INDEL_STR_TTLBAS, STUP_INDEL_STR_DSPDEL1, STUP_INDEL_STR_DSPDEL2, STUP_INDEL_STR_DSPDEL3, STUP_INDEL_STR_DSPDEL4, STUP_INDEL_STR_DSPDEL5, STUP_INDEL_STR_DSPDEL6)
{
   bf_sts_InDel.STUP_INDEL_BTN_BACK = STUP_INDEL_BTN_BACK;
   bf_sts_InDel.STUP_INDEL_BTN_DEL = STUP_INDEL_BTN_DEL;
   bf_sts_InDel.STUP_INDEL_BTN_NOT = STUP_INDEL_BTN_NOT;
   bf_sts_InDel.STUP_INDEL_STR_BTNDEL = STUP_INDEL_STR_BTNDEL;
   bf_sts_InDel.STUP_INDEL_STR_BTNNOT = STUP_INDEL_STR_BTNNOT;
   bf_sts_InDel.STUP_INDEL_STR_TTLBAS = STUP_INDEL_STR_TTLBAS;
   bf_sts_InDel.STUP_INDEL_STR_DSPDEL1 = STUP_INDEL_STR_DSPDEL1;
   bf_sts_InDel.STUP_INDEL_STR_DSPDEL2 = STUP_INDEL_STR_DSPDEL2;
   bf_sts_InDel.STUP_INDEL_STR_DSPDEL3 = STUP_INDEL_STR_DSPDEL3;
   bf_sts_InDel.STUP_INDEL_STR_DSPDEL4 = STUP_INDEL_STR_DSPDEL4;
   bf_sts_InDel.STUP_INDEL_STR_DSPDEL5 = STUP_INDEL_STR_DSPDEL5;
   bf_sts_InDel.STUP_INDEL_STR_DSPDEL6 = STUP_INDEL_STR_DSPDEL6;
   if(nCurrentMode == N_MODE_INDEL)
   {
      fc_com_InDelUpdSts();
   }
}
function objEventStsUpdInLnaHdlr(STUP_INLNA_BTN_BACK, STUP_INLNA_BTN_LNG1, STUP_INLNA_BTN_LNG2, STUP_INLNA_BTN_LNG3, STUP_INLNA_STS_BTNLNG1, STUP_INLNA_STS_BTNLNG2, STUP_INLNA_STS_BTNLNG3, STUP_INLNA_STR_BTNLNG1, STUP_INLNA_STR_BTNLNG2, STUP_INLNA_STR_BTNLNG3, STUP_INLNA_STR_TTLBAS)
{
   bf_sts_InLna.STUP_INLNA_BTN_BACK = STUP_INLNA_BTN_BACK;
   bf_sts_InLna.STUP_INLNA_BTN_LNG1 = STUP_INLNA_BTN_LNG1;
   bf_sts_InLna.STUP_INLNA_BTN_LNG2 = STUP_INLNA_BTN_LNG2;
   bf_sts_InLna.STUP_INLNA_BTN_LNG3 = STUP_INLNA_BTN_LNG3;
   bf_sts_InLna.STUP_INLNA_STS_BTNLNG1 = STUP_INLNA_STS_BTNLNG1;
   bf_sts_InLna.STUP_INLNA_STS_BTNLNG2 = STUP_INLNA_STS_BTNLNG2;
   bf_sts_InLna.STUP_INLNA_STS_BTNLNG3 = STUP_INLNA_STS_BTNLNG3;
   bf_sts_InLna.STUP_INLNA_STR_BTNLNG1 = STUP_INLNA_STR_BTNLNG1;
   bf_sts_InLna.STUP_INLNA_STR_BTNLNG2 = STUP_INLNA_STR_BTNLNG2;
   bf_sts_InLna.STUP_INLNA_STR_BTNLNG3 = STUP_INLNA_STR_BTNLNG3;
   bf_sts_InLna.STUP_INLNA_STR_TTLBAS = STUP_INLNA_STR_TTLBAS;
   if(nCurrentMode == N_MODE_INLNA)
   {
      fc_com_InLnaUpdSts();
   }
}
function objEventStsUpdInLe1Hdlr(STUP_INLE1_BTN_BACK, STUP_INLE1_BTN_PUP, STUP_INLE1_BTN_PDN, STUP_INLE1_BTN_DSPLNG, STUP_INLE1_BTN_VRCLNG, STUP_INLE1_BTN_LNG1, STUP_INLE1_BTN_LNG2, STUP_INLE1_BTN_LNG3, STUP_INLE1_BTN_LNG4, STUP_INLE1_BTN_LNG5, STUP_INLE1_BTN_LNG6, STUP_INLE1_BTN_LNG7, STUP_INLE1_BTN_LNG8, STUP_INLE1_BTN_LNG9, STUP_INLE1_BTN_LNG10, STUP_INLE1_STS_BTNLNG1, STUP_INLE1_STS_BTNLNG2, STUP_INLE1_STS_BTNLNG3, STUP_INLE1_STS_BTNLNG4, STUP_INLE1_STS_BTNLNG5, STUP_INLE1_STS_BTNLNG6, STUP_INLE1_STS_BTNLNG7, STUP_INLE1_STS_BTNLNG8, STUP_INLE1_STS_BTNLNG9, STUP_INLE1_STS_BTNLNG10, STUP_INLE1_STR_BTNLNG1, STUP_INLE1_STR_BTNLNG2, STUP_INLE1_STR_BTNLNG3, STUP_INLE1_STR_BTNLNG4, STUP_INLE1_STR_BTNLNG5, STUP_INLE1_STR_BTNLNG6, STUP_INLE1_STR_BTNLNG7, STUP_INLE1_STR_BTNLNG8, STUP_INLE1_STR_BTNLNG9, STUP_INLE1_STR_BTNLNG10, STUP_INLE1_STR_BTNDSPLNG, STUP_INLE1_STR_BTNVRCLNG, STUP_INLE1_STR_TTLBAS)
{
   bf_sts_InLe1.STUP_INLE1_BTN_BACK = STUP_INLE1_BTN_BACK;
   bf_sts_InLe1.STUP_INLE1_BTN_PUP = STUP_INLE1_BTN_PUP;
   bf_sts_InLe1.STUP_INLE1_BTN_PDN = STUP_INLE1_BTN_PDN;
   bf_sts_InLe1.STUP_INLE1_BTN_DSPLNG = STUP_INLE1_BTN_DSPLNG;
   bf_sts_InLe1.STUP_INLE1_BTN_VRCLNG = STUP_INLE1_BTN_VRCLNG;
   bf_sts_InLe1.STUP_INLE1_BTN_LNG1 = STUP_INLE1_BTN_LNG1;
   bf_sts_InLe1.STUP_INLE1_BTN_LNG2 = STUP_INLE1_BTN_LNG2;
   bf_sts_InLe1.STUP_INLE1_BTN_LNG3 = STUP_INLE1_BTN_LNG3;
   bf_sts_InLe1.STUP_INLE1_BTN_LNG4 = STUP_INLE1_BTN_LNG4;
   bf_sts_InLe1.STUP_INLE1_BTN_LNG5 = STUP_INLE1_BTN_LNG5;
   bf_sts_InLe1.STUP_INLE1_BTN_LNG6 = STUP_INLE1_BTN_LNG6;
   bf_sts_InLe1.STUP_INLE1_BTN_LNG7 = STUP_INLE1_BTN_LNG7;
   bf_sts_InLe1.STUP_INLE1_BTN_LNG8 = STUP_INLE1_BTN_LNG8;
   bf_sts_InLe1.STUP_INLE1_BTN_LNG9 = STUP_INLE1_BTN_LNG9;
   bf_sts_InLe1.STUP_INLE1_BTN_LNG10 = STUP_INLE1_BTN_LNG10;
   bf_sts_InLe1.STUP_INLE1_STS_BTNLNG1 = STUP_INLE1_STS_BTNLNG1;
   bf_sts_InLe1.STUP_INLE1_STS_BTNLNG2 = STUP_INLE1_STS_BTNLNG2;
   bf_sts_InLe1.STUP_INLE1_STS_BTNLNG3 = STUP_INLE1_STS_BTNLNG3;
   bf_sts_InLe1.STUP_INLE1_STS_BTNLNG4 = STUP_INLE1_STS_BTNLNG4;
   bf_sts_InLe1.STUP_INLE1_STS_BTNLNG5 = STUP_INLE1_STS_BTNLNG5;
   bf_sts_InLe1.STUP_INLE1_STS_BTNLNG6 = STUP_INLE1_STS_BTNLNG6;
   bf_sts_InLe1.STUP_INLE1_STS_BTNLNG7 = STUP_INLE1_STS_BTNLNG7;
   bf_sts_InLe1.STUP_INLE1_STS_BTNLNG8 = STUP_INLE1_STS_BTNLNG8;
   bf_sts_InLe1.STUP_INLE1_STS_BTNLNG9 = STUP_INLE1_STS_BTNLNG9;
   bf_sts_InLe1.STUP_INLE1_STS_BTNLNG10 = STUP_INLE1_STS_BTNLNG10;
   bf_sts_InLe1.STUP_INLE1_STR_BTNLNG1 = STUP_INLE1_STR_BTNLNG1;
   bf_sts_InLe1.STUP_INLE1_STR_BTNLNG2 = STUP_INLE1_STR_BTNLNG2;
   bf_sts_InLe1.STUP_INLE1_STR_BTNLNG3 = STUP_INLE1_STR_BTNLNG3;
   bf_sts_InLe1.STUP_INLE1_STR_BTNLNG4 = STUP_INLE1_STR_BTNLNG4;
   bf_sts_InLe1.STUP_INLE1_STR_BTNLNG5 = STUP_INLE1_STR_BTNLNG5;
   bf_sts_InLe1.STUP_INLE1_STR_BTNLNG6 = STUP_INLE1_STR_BTNLNG6;
   bf_sts_InLe1.STUP_INLE1_STR_BTNLNG7 = STUP_INLE1_STR_BTNLNG7;
   bf_sts_InLe1.STUP_INLE1_STR_BTNLNG8 = STUP_INLE1_STR_BTNLNG8;
   bf_sts_InLe1.STUP_INLE1_STR_BTNLNG9 = STUP_INLE1_STR_BTNLNG9;
   bf_sts_InLe1.STUP_INLE1_STR_BTNLNG10 = STUP_INLE1_STR_BTNLNG10;
   bf_sts_InLe1.STUP_INLE1_STR_BTNDSPLNG = STUP_INLE1_STR_BTNDSPLNG;
   bf_sts_InLe1.STUP_INLE1_STR_BTNVRCLNG = STUP_INLE1_STR_BTNVRCLNG;
   bf_sts_InLe1.STUP_INLE1_STR_TTLBAS = STUP_INLE1_STR_TTLBAS;
   if(nCurrentMode == N_MODE_INLE1)
   {
      fc_com_InLe1UpdSts();
   }
}
function objEventStsUpdInLe2Hdlr(STUP_INLE2_BTN_BACK, STUP_INLE2_BTN_PUP, STUP_INLE2_BTN_PDN, STUP_INLE2_BTN_DSPLNG, STUP_INLE2_BTN_VRCLNG, STUP_INLE2_BTN_LNG1, STUP_INLE2_BTN_LNG2, STUP_INLE2_BTN_LNG3, STUP_INLE2_BTN_LNG4, STUP_INLE2_BTN_LNG5, STUP_INLE2_BTN_LNG6, STUP_INLE2_BTN_LNG7, STUP_INLE2_BTN_LNG8, STUP_INLE2_BTN_LNG9, STUP_INLE2_BTN_LNG10, STUP_INLE2_STS_BTNLNG1, STUP_INLE2_STS_BTNLNG2, STUP_INLE2_STS_BTNLNG3, STUP_INLE2_STS_BTNLNG4, STUP_INLE2_STS_BTNLNG5, STUP_INLE2_STS_BTNLNG6, STUP_INLE2_STS_BTNLNG7, STUP_INLE2_STS_BTNLNG8, STUP_INLE2_STS_BTNLNG9, STUP_INLE2_STS_BTNLNG10, STUP_INLE2_STR_BTNLNG1, STUP_INLE2_STR_BTNLNG2, STUP_INLE2_STR_BTNLNG3, STUP_INLE2_STR_BTNLNG4, STUP_INLE2_STR_BTNLNG5, STUP_INLE2_STR_BTNLNG6, STUP_INLE2_STR_BTNLNG7, STUP_INLE2_STR_BTNLNG8, STUP_INLE2_STR_BTNLNG9, STUP_INLE2_STR_BTNLNG10, STUP_INLE2_STR_BTNDSPLNG, STUP_INLE2_STR_BTNVRCLNG, STUP_INLE2_STR_TTLBAS)
{
   bf_sts_InLe2.STUP_INLE2_BTN_BACK = STUP_INLE2_BTN_BACK;
   bf_sts_InLe2.STUP_INLE2_BTN_PUP = STUP_INLE2_BTN_PUP;
   bf_sts_InLe2.STUP_INLE2_BTN_PDN = STUP_INLE2_BTN_PDN;
   bf_sts_InLe2.STUP_INLE2_BTN_DSPLNG = STUP_INLE2_BTN_DSPLNG;
   bf_sts_InLe2.STUP_INLE2_BTN_VRCLNG = STUP_INLE2_BTN_VRCLNG;
   bf_sts_InLe2.STUP_INLE2_BTN_LNG1 = STUP_INLE2_BTN_LNG1;
   bf_sts_InLe2.STUP_INLE2_BTN_LNG2 = STUP_INLE2_BTN_LNG2;
   bf_sts_InLe2.STUP_INLE2_BTN_LNG3 = STUP_INLE2_BTN_LNG3;
   bf_sts_InLe2.STUP_INLE2_BTN_LNG4 = STUP_INLE2_BTN_LNG4;
   bf_sts_InLe2.STUP_INLE2_BTN_LNG5 = STUP_INLE2_BTN_LNG5;
   bf_sts_InLe2.STUP_INLE2_BTN_LNG6 = STUP_INLE2_BTN_LNG6;
   bf_sts_InLe2.STUP_INLE2_BTN_LNG7 = STUP_INLE2_BTN_LNG7;
   bf_sts_InLe2.STUP_INLE2_BTN_LNG8 = STUP_INLE2_BTN_LNG8;
   bf_sts_InLe2.STUP_INLE2_BTN_LNG9 = STUP_INLE2_BTN_LNG9;
   bf_sts_InLe2.STUP_INLE2_BTN_LNG10 = STUP_INLE2_BTN_LNG10;
   bf_sts_InLe2.STUP_INLE2_STS_BTNLNG1 = STUP_INLE2_STS_BTNLNG1;
   bf_sts_InLe2.STUP_INLE2_STS_BTNLNG2 = STUP_INLE2_STS_BTNLNG2;
   bf_sts_InLe2.STUP_INLE2_STS_BTNLNG3 = STUP_INLE2_STS_BTNLNG3;
   bf_sts_InLe2.STUP_INLE2_STS_BTNLNG4 = STUP_INLE2_STS_BTNLNG4;
   bf_sts_InLe2.STUP_INLE2_STS_BTNLNG5 = STUP_INLE2_STS_BTNLNG5;
   bf_sts_InLe2.STUP_INLE2_STS_BTNLNG6 = STUP_INLE2_STS_BTNLNG6;
   bf_sts_InLe2.STUP_INLE2_STS_BTNLNG7 = STUP_INLE2_STS_BTNLNG7;
   bf_sts_InLe2.STUP_INLE2_STS_BTNLNG8 = STUP_INLE2_STS_BTNLNG8;
   bf_sts_InLe2.STUP_INLE2_STS_BTNLNG9 = STUP_INLE2_STS_BTNLNG9;
   bf_sts_InLe2.STUP_INLE2_STS_BTNLNG10 = STUP_INLE2_STS_BTNLNG10;
   bf_sts_InLe2.STUP_INLE2_STR_BTNLNG1 = STUP_INLE2_STR_BTNLNG1;
   bf_sts_InLe2.STUP_INLE2_STR_BTNLNG2 = STUP_INLE2_STR_BTNLNG2;
   bf_sts_InLe2.STUP_INLE2_STR_BTNLNG3 = STUP_INLE2_STR_BTNLNG3;
   bf_sts_InLe2.STUP_INLE2_STR_BTNLNG4 = STUP_INLE2_STR_BTNLNG4;
   bf_sts_InLe2.STUP_INLE2_STR_BTNLNG5 = STUP_INLE2_STR_BTNLNG5;
   bf_sts_InLe2.STUP_INLE2_STR_BTNLNG6 = STUP_INLE2_STR_BTNLNG6;
   bf_sts_InLe2.STUP_INLE2_STR_BTNLNG7 = STUP_INLE2_STR_BTNLNG7;
   bf_sts_InLe2.STUP_INLE2_STR_BTNLNG8 = STUP_INLE2_STR_BTNLNG8;
   bf_sts_InLe2.STUP_INLE2_STR_BTNLNG9 = STUP_INLE2_STR_BTNLNG9;
   bf_sts_InLe2.STUP_INLE2_STR_BTNLNG10 = STUP_INLE2_STR_BTNLNG10;
   bf_sts_InLe2.STUP_INLE2_STR_BTNDSPLNG = STUP_INLE2_STR_BTNDSPLNG;
   bf_sts_InLe2.STUP_INLE2_STR_BTNVRCLNG = STUP_INLE2_STR_BTNVRCLNG;
   bf_sts_InLe2.STUP_INLE2_STR_TTLBAS = STUP_INLE2_STR_TTLBAS;
   if(nCurrentMode == N_MODE_INLE2)
   {
      fc_com_InLe2UpdSts();
   }
}
function objEventStsUpdInLe3Hdlr(STUP_INLE3_BTN_BACK, STUP_INLE3_BTN_DSPLNG, STUP_INLE3_BTN_VRCLNG, STUP_INLE3_BTN_LNG1, STUP_INLE3_BTN_LNG2, STUP_INLE3_BTN_LNG3, STUP_INLE3_BTN_LNG4, STUP_INLE3_BTN_LNG5, STUP_INLE3_BTN_LNG6, STUP_INLE3_BTN_LNG7, STUP_INLE3_STS_BTNLNG1, STUP_INLE3_STS_BTNLNG2, STUP_INLE3_STS_BTNLNG3, STUP_INLE3_STS_BTNLNG4, STUP_INLE3_STS_BTNLNG5, STUP_INLE3_STS_BTNLNG6, STUP_INLE3_STS_BTNLNG7, STUP_INLE3_STR_BTNLNG1, STUP_INLE3_STR_BTNLNG2, STUP_INLE3_STR_BTNLNG3, STUP_INLE3_STR_BTNLNG4, STUP_INLE3_STR_BTNLNG5, STUP_INLE3_STR_BTNLNG6, STUP_INLE3_STR_BTNLNG7, STUP_INLE3_STR_BTNDSPLNG, STUP_INLE3_STR_BTNVRCLNG, STUP_INLE3_STR_TTLBAS)
{
   bf_sts_InLe3.STUP_INLE3_BTN_BACK = STUP_INLE3_BTN_BACK;
   bf_sts_InLe3.STUP_INLE3_BTN_DSPLNG = STUP_INLE3_BTN_DSPLNG;
   bf_sts_InLe3.STUP_INLE3_BTN_VRCLNG = STUP_INLE3_BTN_VRCLNG;
   bf_sts_InLe3.STUP_INLE3_BTN_LNG1 = STUP_INLE3_BTN_LNG1;
   bf_sts_InLe3.STUP_INLE3_BTN_LNG2 = STUP_INLE3_BTN_LNG2;
   bf_sts_InLe3.STUP_INLE3_BTN_LNG3 = STUP_INLE3_BTN_LNG3;
   bf_sts_InLe3.STUP_INLE3_BTN_LNG4 = STUP_INLE3_BTN_LNG4;
   bf_sts_InLe3.STUP_INLE3_BTN_LNG5 = STUP_INLE3_BTN_LNG5;
   bf_sts_InLe3.STUP_INLE3_BTN_LNG6 = STUP_INLE3_BTN_LNG6;
   bf_sts_InLe3.STUP_INLE3_BTN_LNG7 = STUP_INLE3_BTN_LNG7;
   bf_sts_InLe3.STUP_INLE3_STS_BTNLNG1 = STUP_INLE3_STS_BTNLNG1;
   bf_sts_InLe3.STUP_INLE3_STS_BTNLNG2 = STUP_INLE3_STS_BTNLNG2;
   bf_sts_InLe3.STUP_INLE3_STS_BTNLNG3 = STUP_INLE3_STS_BTNLNG3;
   bf_sts_InLe3.STUP_INLE3_STS_BTNLNG4 = STUP_INLE3_STS_BTNLNG4;
   bf_sts_InLe3.STUP_INLE3_STS_BTNLNG5 = STUP_INLE3_STS_BTNLNG5;
   bf_sts_InLe3.STUP_INLE3_STS_BTNLNG6 = STUP_INLE3_STS_BTNLNG6;
   bf_sts_InLe3.STUP_INLE3_STS_BTNLNG7 = STUP_INLE3_STS_BTNLNG7;
   bf_sts_InLe3.STUP_INLE3_STR_BTNLNG1 = STUP_INLE3_STR_BTNLNG1;
   bf_sts_InLe3.STUP_INLE3_STR_BTNLNG2 = STUP_INLE3_STR_BTNLNG2;
   bf_sts_InLe3.STUP_INLE3_STR_BTNLNG3 = STUP_INLE3_STR_BTNLNG3;
   bf_sts_InLe3.STUP_INLE3_STR_BTNLNG4 = STUP_INLE3_STR_BTNLNG4;
   bf_sts_InLe3.STUP_INLE3_STR_BTNLNG5 = STUP_INLE3_STR_BTNLNG5;
   bf_sts_InLe3.STUP_INLE3_STR_BTNLNG6 = STUP_INLE3_STR_BTNLNG6;
   bf_sts_InLe3.STUP_INLE3_STR_BTNLNG7 = STUP_INLE3_STR_BTNLNG7;
   bf_sts_InLe3.STUP_INLE3_STR_BTNDSPLNG = STUP_INLE3_STR_BTNDSPLNG;
   bf_sts_InLe3.STUP_INLE3_STR_BTNVRCLNG = STUP_INLE3_STR_BTNVRCLNG;
   bf_sts_InLe3.STUP_INLE3_STR_TTLBAS = STUP_INLE3_STR_TTLBAS;
   if(nCurrentMode == N_MODE_INLE3)
   {
      fc_com_InLe3UpdSts();
   }
}
function objEventStsUpdInSec1Hdlr(STUP_INSEC1_BTN_ON, STUP_INSEC1_BTN_OFF, STUP_INSEC1_BTN_BACK, STUP_INSEC1_STR_BTNON, STUP_INSEC1_STR_BTNOFF, STUP_INSEC1_STR_BTNBACK, STUP_INSEC1_STR_TTLSEC, STUP_INSEC1_STR_MSGSEC)
{
   bf_sts_InSec1.STUP_INSEC1_BTN_ON = STUP_INSEC1_BTN_ON;
   bf_sts_InSec1.STUP_INSEC1_BTN_OFF = STUP_INSEC1_BTN_OFF;
   bf_sts_InSec1.STUP_INSEC1_BTN_BACK = STUP_INSEC1_BTN_BACK;
   bf_sts_InSec1.STUP_INSEC1_STR_BTNON = STUP_INSEC1_STR_BTNON;
   bf_sts_InSec1.STUP_INSEC1_STR_BTNOFF = STUP_INSEC1_STR_BTNOFF;
   bf_sts_InSec1.STUP_INSEC1_STR_BTNBACK = STUP_INSEC1_STR_BTNBACK;
   bf_sts_InSec1.STUP_INSEC1_STR_TTLSEC = STUP_INSEC1_STR_TTLSEC;
   bf_sts_InSec1.STUP_INSEC1_STR_MSGSEC = STUP_INSEC1_STR_MSGSEC;
   if(nCurrentMode == N_MODE_INSEC1)
   {
      fc_com_InSec1UpdSts();
   }
}
function objEventStsUpdInSec2Hdlr(STUP_INSEC2_BTN_0, STUP_INSEC2_BTN_1, STUP_INSEC2_BTN_2, STUP_INSEC2_BTN_3, STUP_INSEC2_BTN_4, STUP_INSEC2_BTN_5, STUP_INSEC2_BTN_6, STUP_INSEC2_BTN_7, STUP_INSEC2_BTN_8, STUP_INSEC2_BTN_9, STUP_INSEC2_BTN_BS, STUP_INSEC2_BTN_DONE, STUP_INSEC2_BTN_BACK, STUP_INSEC2_STS_NCODE, STUP_INSEC2_STR_BTN0, STUP_INSEC2_STR_BTN1, STUP_INSEC2_STR_BTN2, STUP_INSEC2_STR_BTN3, STUP_INSEC2_STR_BTN4, STUP_INSEC2_STR_BTN5, STUP_INSEC2_STR_BTN6, STUP_INSEC2_STR_BTN7, STUP_INSEC2_STR_BTN8, STUP_INSEC2_STR_BTN9, STUP_INSEC2_STR_BTNBS, STUP_INSEC2_STR_BTNDONE, STUP_INSEC2_STR_TTLSEC, STUP_INSEC2_STR_MSGSEC)
{
   bf_sts_InSec2.STUP_INSEC2_BTN_0 = STUP_INSEC2_BTN_0;
   bf_sts_InSec2.STUP_INSEC2_BTN_1 = STUP_INSEC2_BTN_1;
   bf_sts_InSec2.STUP_INSEC2_BTN_2 = STUP_INSEC2_BTN_2;
   bf_sts_InSec2.STUP_INSEC2_BTN_3 = STUP_INSEC2_BTN_3;
   bf_sts_InSec2.STUP_INSEC2_BTN_4 = STUP_INSEC2_BTN_4;
   bf_sts_InSec2.STUP_INSEC2_BTN_5 = STUP_INSEC2_BTN_5;
   bf_sts_InSec2.STUP_INSEC2_BTN_6 = STUP_INSEC2_BTN_6;
   bf_sts_InSec2.STUP_INSEC2_BTN_7 = STUP_INSEC2_BTN_7;
   bf_sts_InSec2.STUP_INSEC2_BTN_8 = STUP_INSEC2_BTN_8;
   bf_sts_InSec2.STUP_INSEC2_BTN_9 = STUP_INSEC2_BTN_9;
   bf_sts_InSec2.STUP_INSEC2_BTN_BS = STUP_INSEC2_BTN_BS;
   bf_sts_InSec2.STUP_INSEC2_BTN_DONE = STUP_INSEC2_BTN_DONE;
   bf_sts_InSec2.STUP_INSEC2_BTN_BACK = STUP_INSEC2_BTN_BACK;
   bf_sts_InSec2.STUP_INSEC2_STS_NCODE = STUP_INSEC2_STS_NCODE;
   bf_sts_InSec2.STUP_INSEC2_STR_BTN0 = STUP_INSEC2_STR_BTN0;
   bf_sts_InSec2.STUP_INSEC2_STR_BTN1 = STUP_INSEC2_STR_BTN1;
   bf_sts_InSec2.STUP_INSEC2_STR_BTN2 = STUP_INSEC2_STR_BTN2;
   bf_sts_InSec2.STUP_INSEC2_STR_BTN3 = STUP_INSEC2_STR_BTN3;
   bf_sts_InSec2.STUP_INSEC2_STR_BTN4 = STUP_INSEC2_STR_BTN4;
   bf_sts_InSec2.STUP_INSEC2_STR_BTN5 = STUP_INSEC2_STR_BTN5;
   bf_sts_InSec2.STUP_INSEC2_STR_BTN6 = STUP_INSEC2_STR_BTN6;
   bf_sts_InSec2.STUP_INSEC2_STR_BTN7 = STUP_INSEC2_STR_BTN7;
   bf_sts_InSec2.STUP_INSEC2_STR_BTN8 = STUP_INSEC2_STR_BTN8;
   bf_sts_InSec2.STUP_INSEC2_STR_BTN9 = STUP_INSEC2_STR_BTN9;
   bf_sts_InSec2.STUP_INSEC2_STR_BTNBS = STUP_INSEC2_STR_BTNBS;
   bf_sts_InSec2.STUP_INSEC2_STR_BTNDONE = STUP_INSEC2_STR_BTNDONE;
   bf_sts_InSec2.STUP_INSEC2_STR_TTLSEC = STUP_INSEC2_STR_TTLSEC;
   bf_sts_InSec2.STUP_INSEC2_STR_MSGSEC = STUP_INSEC2_STR_MSGSEC;
   if(nCurrentMode == N_MODE_INSEC2)
   {
      fc_com_InSec2UpdSts();
   }
}
function objEventStsUpdInSec3Hdlr(STUP_INSEC3_BTN_0, STUP_INSEC3_BTN_1, STUP_INSEC3_BTN_2, STUP_INSEC3_BTN_3, STUP_INSEC3_BTN_4, STUP_INSEC3_BTN_5, STUP_INSEC3_BTN_6, STUP_INSEC3_BTN_7, STUP_INSEC3_BTN_8, STUP_INSEC3_BTN_9, STUP_INSEC3_BTN_BS, STUP_INSEC3_BTN_DONE, STUP_INSEC3_BTN_BACK, STUP_INSEC3_STS_RCODE, STUP_INSEC3_STR_BTN0, STUP_INSEC3_STR_BTN1, STUP_INSEC3_STR_BTN2, STUP_INSEC3_STR_BTN3, STUP_INSEC3_STR_BTN4, STUP_INSEC3_STR_BTN5, STUP_INSEC3_STR_BTN6, STUP_INSEC3_STR_BTN7, STUP_INSEC3_STR_BTN8, STUP_INSEC3_STR_BTN9, STUP_INSEC3_STR_BTNBS, STUP_INSEC3_STR_BTNDONE, STUP_INSEC3_STR_TTLSEC, STUP_INSEC3_STR_MSGSEC)
{
   bf_sts_InSec3.STUP_INSEC3_BTN_0 = STUP_INSEC3_BTN_0;
   bf_sts_InSec3.STUP_INSEC3_BTN_1 = STUP_INSEC3_BTN_1;
   bf_sts_InSec3.STUP_INSEC3_BTN_2 = STUP_INSEC3_BTN_2;
   bf_sts_InSec3.STUP_INSEC3_BTN_3 = STUP_INSEC3_BTN_3;
   bf_sts_InSec3.STUP_INSEC3_BTN_4 = STUP_INSEC3_BTN_4;
   bf_sts_InSec3.STUP_INSEC3_BTN_5 = STUP_INSEC3_BTN_5;
   bf_sts_InSec3.STUP_INSEC3_BTN_6 = STUP_INSEC3_BTN_6;
   bf_sts_InSec3.STUP_INSEC3_BTN_7 = STUP_INSEC3_BTN_7;
   bf_sts_InSec3.STUP_INSEC3_BTN_8 = STUP_INSEC3_BTN_8;
   bf_sts_InSec3.STUP_INSEC3_BTN_9 = STUP_INSEC3_BTN_9;
   bf_sts_InSec3.STUP_INSEC3_BTN_BS = STUP_INSEC3_BTN_BS;
   bf_sts_InSec3.STUP_INSEC3_BTN_DONE = STUP_INSEC3_BTN_DONE;
   bf_sts_InSec3.STUP_INSEC3_BTN_BACK = STUP_INSEC3_BTN_BACK;
   bf_sts_InSec3.STUP_INSEC3_STS_RCODE = STUP_INSEC3_STS_RCODE;
   bf_sts_InSec3.STUP_INSEC3_STR_BTN0 = STUP_INSEC3_STR_BTN0;
   bf_sts_InSec3.STUP_INSEC3_STR_BTN1 = STUP_INSEC3_STR_BTN1;
   bf_sts_InSec3.STUP_INSEC3_STR_BTN2 = STUP_INSEC3_STR_BTN2;
   bf_sts_InSec3.STUP_INSEC3_STR_BTN3 = STUP_INSEC3_STR_BTN3;
   bf_sts_InSec3.STUP_INSEC3_STR_BTN4 = STUP_INSEC3_STR_BTN4;
   bf_sts_InSec3.STUP_INSEC3_STR_BTN5 = STUP_INSEC3_STR_BTN5;
   bf_sts_InSec3.STUP_INSEC3_STR_BTN6 = STUP_INSEC3_STR_BTN6;
   bf_sts_InSec3.STUP_INSEC3_STR_BTN7 = STUP_INSEC3_STR_BTN7;
   bf_sts_InSec3.STUP_INSEC3_STR_BTN8 = STUP_INSEC3_STR_BTN8;
   bf_sts_InSec3.STUP_INSEC3_STR_BTN9 = STUP_INSEC3_STR_BTN9;
   bf_sts_InSec3.STUP_INSEC3_STR_BTNBS = STUP_INSEC3_STR_BTNBS;
   bf_sts_InSec3.STUP_INSEC3_STR_BTNDONE = STUP_INSEC3_STR_BTNDONE;
   bf_sts_InSec3.STUP_INSEC3_STR_TTLSEC = STUP_INSEC3_STR_TTLSEC;
   bf_sts_InSec3.STUP_INSEC3_STR_MSGSEC = STUP_INSEC3_STR_MSGSEC;
   if(nCurrentMode == N_MODE_INSEC3)
   {
      fc_com_InSec3UpdSts();
   }
}
function objEventStsUpdInSec4Hdlr(STUP_INSEC4_BTN_0, STUP_INSEC4_BTN_1, STUP_INSEC4_BTN_2, STUP_INSEC4_BTN_3, STUP_INSEC4_BTN_4, STUP_INSEC4_BTN_5, STUP_INSEC4_BTN_6, STUP_INSEC4_BTN_7, STUP_INSEC4_BTN_8, STUP_INSEC4_BTN_9, STUP_INSEC4_BTN_BS, STUP_INSEC4_BTN_DONE, STUP_INSEC4_BTN_BACK, STUP_INSEC4_STS_CODE, STUP_INSEC4_STR_BTN0, STUP_INSEC4_STR_BTN1, STUP_INSEC4_STR_BTN2, STUP_INSEC4_STR_BTN3, STUP_INSEC4_STR_BTN4, STUP_INSEC4_STR_BTN5, STUP_INSEC4_STR_BTN6, STUP_INSEC4_STR_BTN7, STUP_INSEC4_STR_BTN8, STUP_INSEC4_STR_BTN9, STUP_INSEC4_STR_BTNBS, STUP_INSEC4_STR_BTNDONE, STUP_INSEC4_STR_TTLSEC, STUP_INSEC4_STR_MSGSEC)
{
   bf_sts_InSec4.STUP_INSEC4_BTN_0 = STUP_INSEC4_BTN_0;
   bf_sts_InSec4.STUP_INSEC4_BTN_1 = STUP_INSEC4_BTN_1;
   bf_sts_InSec4.STUP_INSEC4_BTN_2 = STUP_INSEC4_BTN_2;
   bf_sts_InSec4.STUP_INSEC4_BTN_3 = STUP_INSEC4_BTN_3;
   bf_sts_InSec4.STUP_INSEC4_BTN_4 = STUP_INSEC4_BTN_4;
   bf_sts_InSec4.STUP_INSEC4_BTN_5 = STUP_INSEC4_BTN_5;
   bf_sts_InSec4.STUP_INSEC4_BTN_6 = STUP_INSEC4_BTN_6;
   bf_sts_InSec4.STUP_INSEC4_BTN_7 = STUP_INSEC4_BTN_7;
   bf_sts_InSec4.STUP_INSEC4_BTN_8 = STUP_INSEC4_BTN_8;
   bf_sts_InSec4.STUP_INSEC4_BTN_9 = STUP_INSEC4_BTN_9;
   bf_sts_InSec4.STUP_INSEC4_BTN_BS = STUP_INSEC4_BTN_BS;
   bf_sts_InSec4.STUP_INSEC4_BTN_DONE = STUP_INSEC4_BTN_DONE;
   bf_sts_InSec4.STUP_INSEC4_BTN_BACK = STUP_INSEC4_BTN_BACK;
   bf_sts_InSec4.STUP_INSEC4_STS_CODE = STUP_INSEC4_STS_CODE;
   bf_sts_InSec4.STUP_INSEC4_STR_BTN0 = STUP_INSEC4_STR_BTN0;
   bf_sts_InSec4.STUP_INSEC4_STR_BTN1 = STUP_INSEC4_STR_BTN1;
   bf_sts_InSec4.STUP_INSEC4_STR_BTN2 = STUP_INSEC4_STR_BTN2;
   bf_sts_InSec4.STUP_INSEC4_STR_BTN3 = STUP_INSEC4_STR_BTN3;
   bf_sts_InSec4.STUP_INSEC4_STR_BTN4 = STUP_INSEC4_STR_BTN4;
   bf_sts_InSec4.STUP_INSEC4_STR_BTN5 = STUP_INSEC4_STR_BTN5;
   bf_sts_InSec4.STUP_INSEC4_STR_BTN6 = STUP_INSEC4_STR_BTN6;
   bf_sts_InSec4.STUP_INSEC4_STR_BTN7 = STUP_INSEC4_STR_BTN7;
   bf_sts_InSec4.STUP_INSEC4_STR_BTN8 = STUP_INSEC4_STR_BTN8;
   bf_sts_InSec4.STUP_INSEC4_STR_BTN9 = STUP_INSEC4_STR_BTN9;
   bf_sts_InSec4.STUP_INSEC4_STR_BTNBS = STUP_INSEC4_STR_BTNBS;
   bf_sts_InSec4.STUP_INSEC4_STR_BTNDONE = STUP_INSEC4_STR_BTNDONE;
   bf_sts_InSec4.STUP_INSEC4_STR_TTLSEC = STUP_INSEC4_STR_TTLSEC;
   bf_sts_InSec4.STUP_INSEC4_STR_MSGSEC = STUP_INSEC4_STR_MSGSEC;
   if(nCurrentMode == N_MODE_INSEC4)
   {
      fc_com_InSec4UpdSts();
   }
}
function objEventStsUpdInBltHdlr(STUP_INBLT_BTN_RD, STUP_INBLT_BTN_CP, STUP_INBLT_BTN_CPP, STUP_INBLT_BTN_DBS, STUP_INBLT_BTN_PS, STUP_INBLT_BTN_BCK, STUP_INBLT_STR_BTNRDL1, STUP_INBLT_STR_BTNRDL2, STUP_INBLT_STR_BTNRDL3, STUP_INBLT_STR_BTNCPL1, STUP_INBLT_STR_BTNCPL2, STUP_INBLT_STR_BTNCPL3, STUP_INBLT_STR_BTNCPPL1, STUP_INBLT_STR_BTNCPPL2, STUP_INBLT_STR_BTNCPPL3, STUP_INBLT_STR_BTNDBSL1, STUP_INBLT_STR_BTNDBSL2, STUP_INBLT_STR_BTNDBSL3, STUP_INBLT_STR_BTNPSL1, STUP_INBLT_STR_BTNPSL2, STUP_INBLT_STR_BTNPSL3, STUP_INBLT_STR_TTLBAS)
{
   bf_sts_InBlt.STUP_INBLT_BTN_RD = STUP_INBLT_BTN_RD;
   bf_sts_InBlt.STUP_INBLT_BTN_CP = STUP_INBLT_BTN_CP;
   bf_sts_InBlt.STUP_INBLT_BTN_CPP = STUP_INBLT_BTN_CPP;
   bf_sts_InBlt.STUP_INBLT_BTN_DBS = STUP_INBLT_BTN_DBS;
   bf_sts_InBlt.STUP_INBLT_BTN_PS = STUP_INBLT_BTN_PS;
   bf_sts_InBlt.STUP_INBLT_BTN_BCK = STUP_INBLT_BTN_BCK;
   bf_sts_InBlt.STUP_INBLT_STR_BTNRDL1 = STUP_INBLT_STR_BTNRDL1;
   bf_sts_InBlt.STUP_INBLT_STR_BTNRDL2 = STUP_INBLT_STR_BTNRDL2;
   bf_sts_InBlt.STUP_INBLT_STR_BTNRDL3 = STUP_INBLT_STR_BTNRDL3;
   bf_sts_InBlt.STUP_INBLT_STR_BTNCPL1 = STUP_INBLT_STR_BTNCPL1;
   bf_sts_InBlt.STUP_INBLT_STR_BTNCPL2 = STUP_INBLT_STR_BTNCPL2;
   bf_sts_InBlt.STUP_INBLT_STR_BTNCPL3 = STUP_INBLT_STR_BTNCPL3;
   bf_sts_InBlt.STUP_INBLT_STR_BTNCPPL1 = STUP_INBLT_STR_BTNCPPL1;
   bf_sts_InBlt.STUP_INBLT_STR_BTNCPPL2 = STUP_INBLT_STR_BTNCPPL2;
   bf_sts_InBlt.STUP_INBLT_STR_BTNCPPL3 = STUP_INBLT_STR_BTNCPPL3;
   bf_sts_InBlt.STUP_INBLT_STR_BTNDBSL1 = STUP_INBLT_STR_BTNDBSL1;
   bf_sts_InBlt.STUP_INBLT_STR_BTNDBSL2 = STUP_INBLT_STR_BTNDBSL2;
   bf_sts_InBlt.STUP_INBLT_STR_BTNDBSL3 = STUP_INBLT_STR_BTNDBSL3;
   bf_sts_InBlt.STUP_INBLT_STR_BTNPSL1 = STUP_INBLT_STR_BTNPSL1;
   bf_sts_InBlt.STUP_INBLT_STR_BTNPSL2 = STUP_INBLT_STR_BTNPSL2;
   bf_sts_InBlt.STUP_INBLT_STR_BTNPSL3 = STUP_INBLT_STR_BTNPSL3;
   bf_sts_InBlt.STUP_INBLT_STR_TTLBAS = STUP_INBLT_STR_TTLBAS;
   if(nCurrentMode == N_MODE_INBLT)
   {
      fc_com_InBltUpdSts();
   }
}
function objEventStsUpdInSdHdlr(STUP_INSD_STS_PBR, STUP_INSD_STS_STRCNT, STUP_INSD_STR_DSPEJT1, STUP_INSD_STR_DSPEJT2, STUP_INSD_STR_DSPEJT3, STUP_INSD_STR_DSPEJT4)
{
   bf_sts_InSd.STUP_INSD_STS_PBR = STUP_INSD_STS_PBR;
   bf_sts_InSd.STUP_INSD_STS_STRCNT = STUP_INSD_STS_STRCNT;
   bf_sts_InSd.STUP_INSD_STR_DSPEJT1 = STUP_INSD_STR_DSPEJT1;
   bf_sts_InSd.STUP_INSD_STR_DSPEJT2 = STUP_INSD_STR_DSPEJT2;
   bf_sts_InSd.STUP_INSD_STR_DSPEJT3 = STUP_INSD_STR_DSPEJT3;
   bf_sts_InSd.STUP_INSD_STR_DSPEJT4 = STUP_INSD_STR_DSPEJT4;
   if(nCurrentMode == N_MODE_INSD)
   {
      fc_com_InSdUpdSts();
   }
}
function objEventStsUpdInSetD1Hdlr(STUP_INSETD1_BTN_BACK, STUP_INSETD1_BTN_DEL, STUP_INSETD1_BTN_SETINI, STUP_INSETD1_BTN_LUP, STUP_INSETD1_BTN_LDN, STUP_INSETD1_BTN_GREEN, STUP_INSETD1_BTN_AMBER, STUP_INSETD1_BTN_BLUE, STUP_INSETD1_BTN_BLACK, STUP_INSETD1_BTN_OPNDT, STUP_INSETD1_BTN_OPNCM, STUP_INSETD1_BTN_DNHED, STUP_INSETD1_BTN_DNNON, STUP_INSETD1_BTN_DNDAY, STUP_INSETD1_BTN_DNNGT, STUP_INSETD1_BTN_VRC, STUP_INSETD1_STR_BTNDEL, STUP_INSETD1_STR_BTNSETINI, STUP_INSETD1_STR_BTNOPNDT, STUP_INSETD1_STR_BTNOPNCM, STUP_INSETD1_STR_BTNDNHED, STUP_INSETD1_STR_BTNDNNON, STUP_INSETD1_STR_BTNDNDAY, STUP_INSETD1_STR_BTNDNNGT, STUP_INSETD1_STR_BTNVRC, STUP_INSETD1_STR_TTLBAS, STUP_INSETD1_STR_DSPCOL, STUP_INSETD1_STR_DSPOPN, STUP_INSETD1_STR_DSPDN1, STUP_INSETD1_STR_DSPDN2, STUP_INSETD1_STR_DSPDN3, STUP_INSETD1_STR_DSPVRC1, STUP_INSETD1_STR_DSPVRC2, STUP_INSETD1_STR_DSPVRC3)
{
   bf_sts_InSetD1.STUP_INSETD1_BTN_BACK = STUP_INSETD1_BTN_BACK;
   bf_sts_InSetD1.STUP_INSETD1_BTN_DEL = STUP_INSETD1_BTN_DEL;
   bf_sts_InSetD1.STUP_INSETD1_BTN_SETINI = STUP_INSETD1_BTN_SETINI;
   bf_sts_InSetD1.STUP_INSETD1_BTN_LUP = STUP_INSETD1_BTN_LUP;
   bf_sts_InSetD1.STUP_INSETD1_BTN_LDN = STUP_INSETD1_BTN_LDN;
   bf_sts_InSetD1.STUP_INSETD1_BTN_GREEN = STUP_INSETD1_BTN_GREEN;
   bf_sts_InSetD1.STUP_INSETD1_BTN_AMBER = STUP_INSETD1_BTN_AMBER;
   bf_sts_InSetD1.STUP_INSETD1_BTN_BLUE = STUP_INSETD1_BTN_BLUE;
   bf_sts_InSetD1.STUP_INSETD1_BTN_BLACK = STUP_INSETD1_BTN_BLACK;
   bf_sts_InSetD1.STUP_INSETD1_BTN_OPNDT = STUP_INSETD1_BTN_OPNDT;
   bf_sts_InSetD1.STUP_INSETD1_BTN_OPNCM = STUP_INSETD1_BTN_OPNCM;
   bf_sts_InSetD1.STUP_INSETD1_BTN_DNHED = STUP_INSETD1_BTN_DNHED;
   bf_sts_InSetD1.STUP_INSETD1_BTN_DNNON = STUP_INSETD1_BTN_DNNON;
   bf_sts_InSetD1.STUP_INSETD1_BTN_DNDAY = STUP_INSETD1_BTN_DNDAY;
   bf_sts_InSetD1.STUP_INSETD1_BTN_DNNGT = STUP_INSETD1_BTN_DNNGT;
   bf_sts_InSetD1.STUP_INSETD1_BTN_VRC = STUP_INSETD1_BTN_VRC;
   bf_sts_InSetD1.STUP_INSETD1_STR_BTNDEL = STUP_INSETD1_STR_BTNDEL;
   bf_sts_InSetD1.STUP_INSETD1_STR_BTNSETINI = STUP_INSETD1_STR_BTNSETINI;
   bf_sts_InSetD1.STUP_INSETD1_STR_BTNOPNDT = STUP_INSETD1_STR_BTNOPNDT;
   bf_sts_InSetD1.STUP_INSETD1_STR_BTNOPNCM = STUP_INSETD1_STR_BTNOPNCM;
   bf_sts_InSetD1.STUP_INSETD1_STR_BTNDNHED = STUP_INSETD1_STR_BTNDNHED;
   bf_sts_InSetD1.STUP_INSETD1_STR_BTNDNNON = STUP_INSETD1_STR_BTNDNNON;
   bf_sts_InSetD1.STUP_INSETD1_STR_BTNDNDAY = STUP_INSETD1_STR_BTNDNDAY;
   bf_sts_InSetD1.STUP_INSETD1_STR_BTNDNNGT = STUP_INSETD1_STR_BTNDNNGT;
   bf_sts_InSetD1.STUP_INSETD1_STR_BTNVRC = STUP_INSETD1_STR_BTNVRC;
   bf_sts_InSetD1.STUP_INSETD1_STR_TTLBAS = STUP_INSETD1_STR_TTLBAS;
   bf_sts_InSetD1.STUP_INSETD1_STR_DSPCOL = STUP_INSETD1_STR_DSPCOL;
   bf_sts_InSetD1.STUP_INSETD1_STR_DSPOPN = STUP_INSETD1_STR_DSPOPN;
   bf_sts_InSetD1.STUP_INSETD1_STR_DSPDN1 = STUP_INSETD1_STR_DSPDN1;
   bf_sts_InSetD1.STUP_INSETD1_STR_DSPDN2 = STUP_INSETD1_STR_DSPDN2;
   bf_sts_InSetD1.STUP_INSETD1_STR_DSPDN3 = STUP_INSETD1_STR_DSPDN3;
   bf_sts_InSetD1.STUP_INSETD1_STR_DSPVRC1 = STUP_INSETD1_STR_DSPVRC1;
   bf_sts_InSetD1.STUP_INSETD1_STR_DSPVRC2 = STUP_INSETD1_STR_DSPVRC2;
   bf_sts_InSetD1.STUP_INSETD1_STR_DSPVRC3 = STUP_INSETD1_STR_DSPVRC3;
   if(nCurrentMode == N_MODE_INSETD1)
   {
      fc_com_InSetD1UpdSts();
   }
}
function objEventStsUpdInSetD2Hdlr(STUP_INSETD2_BTN_BACK, STUP_INSETD2_BTN_DEL, STUP_INSETD2_BTN_SETINI, STUP_INSETD2_BTN_LUP, STUP_INSETD2_BTN_LDN, STUP_INSETD2_BTN_OPEON, STUP_INSETD2_BTN_OPEOFF, STUP_INSETD2_STR_BTNDEL, STUP_INSETD2_STR_BTNSETINI, STUP_INSETD2_STR_BTNOPEON, STUP_INSETD2_STR_BTNOPEOFF, STUP_INSETD2_STR_TTLBAS, STUP_INSETD2_STR_DSPOPE)
{
   bf_sts_InSetD2.STUP_INSETD2_BTN_BACK = STUP_INSETD2_BTN_BACK;
   bf_sts_InSetD2.STUP_INSETD2_BTN_DEL = STUP_INSETD2_BTN_DEL;
   bf_sts_InSetD2.STUP_INSETD2_BTN_SETINI = STUP_INSETD2_BTN_SETINI;
   bf_sts_InSetD2.STUP_INSETD2_BTN_LUP = STUP_INSETD2_BTN_LUP;
   bf_sts_InSetD2.STUP_INSETD2_BTN_LDN = STUP_INSETD2_BTN_LDN;
   bf_sts_InSetD2.STUP_INSETD2_BTN_OPEON = STUP_INSETD2_BTN_OPEON;
   bf_sts_InSetD2.STUP_INSETD2_BTN_OPEOFF = STUP_INSETD2_BTN_OPEOFF;
   bf_sts_InSetD2.STUP_INSETD2_STR_BTNDEL = STUP_INSETD2_STR_BTNDEL;
   bf_sts_InSetD2.STUP_INSETD2_STR_BTNSETINI = STUP_INSETD2_STR_BTNSETINI;
   bf_sts_InSetD2.STUP_INSETD2_STR_BTNOPEON = STUP_INSETD2_STR_BTNOPEON;
   bf_sts_InSetD2.STUP_INSETD2_STR_BTNOPEOFF = STUP_INSETD2_STR_BTNOPEOFF;
   bf_sts_InSetD2.STUP_INSETD2_STR_TTLBAS = STUP_INSETD2_STR_TTLBAS;
   bf_sts_InSetD2.STUP_INSETD2_STR_DSPOPE = STUP_INSETD2_STR_DSPOPE;
   if(nCurrentMode == N_MODE_INSETD2)
   {
      fc_com_InSetD2UpdSts();
   }
}
function objEventStsUpdSec1Hdlr(STUP_SEC_BTN_0, STUP_SEC_BTN_1, STUP_SEC_BTN_2, STUP_SEC_BTN_3, STUP_SEC_BTN_4, STUP_SEC_BTN_5, STUP_SEC_BTN_6, STUP_SEC_BTN_7, STUP_SEC_BTN_8, STUP_SEC_BTN_9, STUP_SEC_BTN_BS, STUP_SEC_BTN_DONE, STUP_SEC_STS_CODE, STUP_SEC_STR_BTN0, STUP_SEC_STR_BTN1, STUP_SEC_STR_BTN2, STUP_SEC_STR_BTN3, STUP_SEC_STR_BTN4, STUP_SEC_STR_BTN5, STUP_SEC_STR_BTN6, STUP_SEC_STR_BTN7, STUP_SEC_STR_BTN8, STUP_SEC_STR_BTN9, STUP_SEC_STR_BTNBS, STUP_SEC_STR_BTNDONE, STUP_SEC_STR_TTL, STUP_SEC_STR_MSG)
{
   bf_sts_Sec1.STUP_SEC_BTN_0 = STUP_SEC_BTN_0;
   bf_sts_Sec1.STUP_SEC_BTN_1 = STUP_SEC_BTN_1;
   bf_sts_Sec1.STUP_SEC_BTN_2 = STUP_SEC_BTN_2;
   bf_sts_Sec1.STUP_SEC_BTN_3 = STUP_SEC_BTN_3;
   bf_sts_Sec1.STUP_SEC_BTN_4 = STUP_SEC_BTN_4;
   bf_sts_Sec1.STUP_SEC_BTN_5 = STUP_SEC_BTN_5;
   bf_sts_Sec1.STUP_SEC_BTN_6 = STUP_SEC_BTN_6;
   bf_sts_Sec1.STUP_SEC_BTN_7 = STUP_SEC_BTN_7;
   bf_sts_Sec1.STUP_SEC_BTN_8 = STUP_SEC_BTN_8;
   bf_sts_Sec1.STUP_SEC_BTN_9 = STUP_SEC_BTN_9;
   bf_sts_Sec1.STUP_SEC_BTN_BS = STUP_SEC_BTN_BS;
   bf_sts_Sec1.STUP_SEC_BTN_DONE = STUP_SEC_BTN_DONE;
   bf_sts_Sec1.STUP_SEC_STS_CODE = STUP_SEC_STS_CODE;
   bf_sts_Sec1.STUP_SEC_STR_BTN0 = STUP_SEC_STR_BTN0;
   bf_sts_Sec1.STUP_SEC_STR_BTN1 = STUP_SEC_STR_BTN1;
   bf_sts_Sec1.STUP_SEC_STR_BTN2 = STUP_SEC_STR_BTN2;
   bf_sts_Sec1.STUP_SEC_STR_BTN3 = STUP_SEC_STR_BTN3;
   bf_sts_Sec1.STUP_SEC_STR_BTN4 = STUP_SEC_STR_BTN4;
   bf_sts_Sec1.STUP_SEC_STR_BTN5 = STUP_SEC_STR_BTN5;
   bf_sts_Sec1.STUP_SEC_STR_BTN6 = STUP_SEC_STR_BTN6;
   bf_sts_Sec1.STUP_SEC_STR_BTN7 = STUP_SEC_STR_BTN7;
   bf_sts_Sec1.STUP_SEC_STR_BTN8 = STUP_SEC_STR_BTN8;
   bf_sts_Sec1.STUP_SEC_STR_BTN9 = STUP_SEC_STR_BTN9;
   bf_sts_Sec1.STUP_SEC_STR_BTNBS = STUP_SEC_STR_BTNBS;
   bf_sts_Sec1.STUP_SEC_STR_BTNDONE = STUP_SEC_STR_BTNDONE;
   bf_sts_Sec1.STUP_SEC_STR_TTL = STUP_SEC_STR_TTL;
   bf_sts_Sec1.STUP_SEC_STR_MSG = STUP_SEC_STR_MSG;
   if(nCurrentMode == N_MODE_SEC)
   {
      fc_com_Sec1UpdSts();
   }
}
function objEventStsUpdSec2Hdlr(STUP_MST_BTN_0, STUP_MST_BTN_1, STUP_MST_BTN_2, STUP_MST_BTN_3, STUP_MST_BTN_4, STUP_MST_BTN_5, STUP_MST_BTN_6, STUP_MST_BTN_7, STUP_MST_BTN_8, STUP_MST_BTN_9, STUP_MST_BTN_BS, STUP_MST_BTN_DONE, STUP_MST_STS_CODE, STUP_MST_STR_BTN0, STUP_MST_STR_BTN1, STUP_MST_STR_BTN2, STUP_MST_STR_BTN3, STUP_MST_STR_BTN4, STUP_MST_STR_BTN5, STUP_MST_STR_BTN6, STUP_MST_STR_BTN7, STUP_MST_STR_BTN8, STUP_MST_STR_BTN9, STUP_MST_STR_BTNBS, STUP_MST_STR_BTNDONE, STUP_MST_STR_TTL, STUP_MST_STR_MSG)
{
   bf_sts_Sec2.STUP_MST_BTN_0 = STUP_MST_BTN_0;
   bf_sts_Sec2.STUP_MST_BTN_1 = STUP_MST_BTN_1;
   bf_sts_Sec2.STUP_MST_BTN_2 = STUP_MST_BTN_2;
   bf_sts_Sec2.STUP_MST_BTN_3 = STUP_MST_BTN_3;
   bf_sts_Sec2.STUP_MST_BTN_4 = STUP_MST_BTN_4;
   bf_sts_Sec2.STUP_MST_BTN_5 = STUP_MST_BTN_5;
   bf_sts_Sec2.STUP_MST_BTN_6 = STUP_MST_BTN_6;
   bf_sts_Sec2.STUP_MST_BTN_7 = STUP_MST_BTN_7;
   bf_sts_Sec2.STUP_MST_BTN_8 = STUP_MST_BTN_8;
   bf_sts_Sec2.STUP_MST_BTN_9 = STUP_MST_BTN_9;
   bf_sts_Sec2.STUP_MST_BTN_BS = STUP_MST_BTN_BS;
   bf_sts_Sec2.STUP_MST_BTN_DONE = STUP_MST_BTN_DONE;
   bf_sts_Sec2.STUP_MST_STS_CODE = STUP_MST_STS_CODE;
   bf_sts_Sec2.STUP_MST_STR_BTN0 = STUP_MST_STR_BTN0;
   bf_sts_Sec2.STUP_MST_STR_BTN1 = STUP_MST_STR_BTN1;
   bf_sts_Sec2.STUP_MST_STR_BTN2 = STUP_MST_STR_BTN2;
   bf_sts_Sec2.STUP_MST_STR_BTN3 = STUP_MST_STR_BTN3;
   bf_sts_Sec2.STUP_MST_STR_BTN4 = STUP_MST_STR_BTN4;
   bf_sts_Sec2.STUP_MST_STR_BTN5 = STUP_MST_STR_BTN5;
   bf_sts_Sec2.STUP_MST_STR_BTN6 = STUP_MST_STR_BTN6;
   bf_sts_Sec2.STUP_MST_STR_BTN7 = STUP_MST_STR_BTN7;
   bf_sts_Sec2.STUP_MST_STR_BTN8 = STUP_MST_STR_BTN8;
   bf_sts_Sec2.STUP_MST_STR_BTN9 = STUP_MST_STR_BTN9;
   bf_sts_Sec2.STUP_MST_STR_BTNBS = STUP_MST_STR_BTNBS;
   bf_sts_Sec2.STUP_MST_STR_BTNDONE = STUP_MST_STR_BTNDONE;
   bf_sts_Sec2.STUP_MST_STR_TTL = STUP_MST_STR_TTL;
   bf_sts_Sec2.STUP_MST_STR_MSG = STUP_MST_STR_MSG;
   if(nCurrentMode == N_MODE_MST)
   {
      fc_com_Sec2UpdSts();
   }
}
function objEventStsUpdSec3Hdlr(STUP_NOSEC_STR_TTL, STUP_NOSEC_STR_MSG)
{
   bf_sts_Sec3.STUP_NOSEC_STR_TTL = STUP_NOSEC_STR_TTL;
   bf_sts_Sec3.STUP_NOSEC_STR_MSG = STUP_NOSEC_STR_MSG;
   if(nCurrentMode == N_MODE_NOSEC)
   {
      fc_com_Sec3UpdSts();
   }
}
function objEventStsUpdPicHdlr(STUP_PIC_BTN_DAY, STUP_PIC_BTN_NIGHT, STUP_PIC_BTN_OFF, STUP_PIC_BTN_END, STUP_PIC_BTN_CNTDN, STUP_PIC_BTN_CNTUP, STUP_PIC_BTN_BRTDN, STUP_PIC_BTN_BRTUP, STUP_PIC_BTN_COLR, STUP_PIC_BTN_COLG, STUP_PIC_BTN_TONDN, STUP_PIC_BTN_TONUP, STUP_PIC_STS_CNT, STUP_PIC_STS_BRT, STUP_PIC_STS_COL, STUP_PIC_STS_TON, STUP_PIC_STR_BTNDAY, STUP_PIC_STR_BTNNIGHT, STUP_PIC_STR_BTNOFF, STUP_PIC_STR_BTNEND, STUP_PIC_STR_BTNCOLR, STUP_PIC_STR_BTNCOLG, STUP_PIC_STR_TTLBAS, STUP_PIC_STR_DSPCNT, STUP_PIC_STR_DSPBRT, STUP_PIC_STR_DSPCOL, STUP_PIC_STR_DSPTON)
{
   bf_sts_AjPic.STUP_PIC_BTN_DAY = STUP_PIC_BTN_DAY;
   bf_sts_AjPic.STUP_PIC_BTN_NIGHT = STUP_PIC_BTN_NIGHT;
   bf_sts_AjPic.STUP_PIC_BTN_OFF = STUP_PIC_BTN_OFF;
   bf_sts_AjPic.STUP_PIC_BTN_END = STUP_PIC_BTN_END;
   bf_sts_AjPic.STUP_PIC_BTN_CNTDN = STUP_PIC_BTN_CNTDN;
   bf_sts_AjPic.STUP_PIC_BTN_CNTUP = STUP_PIC_BTN_CNTUP;
   bf_sts_AjPic.STUP_PIC_BTN_BRTDN = STUP_PIC_BTN_BRTDN;
   bf_sts_AjPic.STUP_PIC_BTN_BRTUP = STUP_PIC_BTN_BRTUP;
   bf_sts_AjPic.STUP_PIC_BTN_COLR = STUP_PIC_BTN_COLR;
   bf_sts_AjPic.STUP_PIC_BTN_COLG = STUP_PIC_BTN_COLG;
   bf_sts_AjPic.STUP_PIC_BTN_TONDN = STUP_PIC_BTN_TONDN;
   bf_sts_AjPic.STUP_PIC_BTN_TONUP = STUP_PIC_BTN_TONUP;
   bf_sts_AjPic.STUP_PIC_STS_CNT = STUP_PIC_STS_CNT;
   bf_sts_AjPic.STUP_PIC_STS_BRT = STUP_PIC_STS_BRT;
   bf_sts_AjPic.STUP_PIC_STS_COL = STUP_PIC_STS_COL;
   bf_sts_AjPic.STUP_PIC_STS_TON = STUP_PIC_STS_TON;
   bf_sts_AjPic.STUP_PIC_STR_BTNDAY = STUP_PIC_STR_BTNDAY;
   bf_sts_AjPic.STUP_PIC_STR_BTNNIGHT = STUP_PIC_STR_BTNNIGHT;
   bf_sts_AjPic.STUP_PIC_STR_BTNOFF = STUP_PIC_STR_BTNOFF;
   bf_sts_AjPic.STUP_PIC_STR_BTNEND = STUP_PIC_STR_BTNEND;
   bf_sts_AjPic.STUP_PIC_STR_BTNCOLR = STUP_PIC_STR_BTNCOLR;
   bf_sts_AjPic.STUP_PIC_STR_BTNCOLG = STUP_PIC_STR_BTNCOLG;
   bf_sts_AjPic.STUP_PIC_STR_TTLBAS = STUP_PIC_STR_TTLBAS;
   bf_sts_AjPic.STUP_PIC_STR_DSPCNT = STUP_PIC_STR_DSPCNT;
   bf_sts_AjPic.STUP_PIC_STR_DSPBRT = STUP_PIC_STR_DSPBRT;
   bf_sts_AjPic.STUP_PIC_STR_DSPCOL = STUP_PIC_STR_DSPCOL;
   bf_sts_AjPic.STUP_PIC_STR_DSPTON = STUP_PIC_STR_DSPTON;
   switch(_root.pic_last)
   {
      case PAJ_MOD_RGB:
         fc_com_PicRUpdSts();
         break;
      case PAJ_MOD_NTSC:
         fc_com_PicNUpdSts();
      default:
         return;
   }
}
function evtHdlrStsVtr(size_str, dmy1, dmy2, dmy3, dmy4, dmy5, dmy6, dmy7, dmy8, dmy9, dmy10)
{
   var _loc4_ = Number(size_str);
   fc_com_VtrBtnStat();
   if(_root.tsw_inp == null)
   {
      _root.nTvSize = size_str;
      _root.Vtr_setting_Mc.fc_mcp_VtrSetClrCol();
      switch(_root.nTvSize)
      {
         case VTR_SIZ_NOR:
            _root.Vtr_setting_Mc.fc_mcp_VtrNormChgCol(_global.nBtnSelect);
            return;
         case VTR_SIZ_WID:
            _root.Vtr_setting_Mc.fc_mcp_VtrWide1ChgCol(_global.nBtnSelect);
            return;
         case VTR_SIZ_ZOM:
            _root.Vtr_setting_Mc.fc_mcp_VtrWide2ChgCol(_global.nBtnSelect);
            return;
         default:
            return;
      }
   }
}
function fc_com_PicMain(mode, d_n)
{
   switch(mode)
   {
      case PAJ_MOD_RGB:
         fc_com_PicRgbMain(d_n);
         fc_com_PicRUpdSts();
         break;
      case PAJ_MOD_NTSC:
         fc_com_PicNtsMain(d_n);
         fc_com_PicNUpdSts();
         break;
      case PAJ_MOD_OFF:
      default:
         fc_com_PicOffMain();
   }
   _root.pic_last = mode;
   _root.last_d_n = d_n;
}
function fc_com_PicRgbMain(d_n)
{
   var _loc4_ = _root.last_d_n;
   switch(_root.pic_last)
   {
      case PAJ_MOD_RGB:
         if(d_n == DN_MOD_NDAY || d_n == DN_MOD_FNIT)
         {
            if(_loc4_ == DN_MOD_NNIT || _loc4_ == DN_MOD_FDAY)
            {
               _root.pic_mc.SkinChg_dn_mc.removeMovieClip();
               _root.pic_mc.btn_day_mc.removeMovieClip();
               _root.pic_mc.attachMovie("btn_ngt_mc","btn_ngt_mc",182);
               _root.pic_mc.btn_ngt_mc._x = 242;
               _root.pic_mc.btn_ngt_mc._y = 14;
               _root.pic_mc.btn_ngt_mc.btn_text.text = bf_Sts_AjPic.STUP_PIC_STR_NIGHT;
               fc_com_PicRSetHdlr();
               fc_com_PicRgbSkinChgBtnDayNight();
            }
            if(d_n == DN_MOD_NDAY)
            {
               _root.pic_mc.fc_mcp_PicRNgtChgCol(_global.nBtnNormal);
               _root.pic_mc.btn_ngt_mc.btn_text.textColor = 16777215;
            }
            else
            {
               _root.pic_mc.fc_mcp_PicRNgtChgCol(_global.nBtnSelect);
               _root.pic_mc.btn_ngt_mc.btn_text.textColor = 0;
            }
         }
         else
         {
            if(_loc4_ == DN_MOD_NDAY || _loc4_ == DN_MOD_FNIT)
            {
               _root.pic_mc.SkinChg_dn_mc.removeMovieClip();
               _root.pic_mc.btn_ngt_mc.removeMovieClip();
               _root.pic_mc.attachMovie("btn_day_mc","btn_day_mc",181);
               _root.pic_mc.btn_day_mc._x = 242;
               _root.pic_mc.btn_day_mc._y = 14;
               _root.pic_mc.btn_day_mc.btn_text.text = bf_Sts_AjPic.STUP_PIC_STR_DAY;
               fc_com_PicRSetHdlr();
               fc_com_PicRgbSkinChgBtnDayNight();
            }
            if(d_n == DN_MOD_NNIT)
            {
               _root.pic_mc.fc_mcp_PicRDayChgCol(_global.nBtnNormal);
               _root.pic_mc.btn_day_mc.btn_text.textColor = 0;
            }
            else
            {
               _root.pic_mc.fc_mcp_PicRDayChgCol(_global.nBtnSelect);
               _root.pic_mc.btn_day_mc.btn_text.textColor = 16777215;
            }
         }
         return;
      case PAJ_MOD_NTSC:
         fc_com_PicNDelHdlr();
         _root.pic_mc.SkinChg_dn_mc.removeMovieClip();
         _root.pic_mc.removeMovieClip();
         break;
      case PAJ_MOD_OFF:
   }
   _root.attachMovie("pic_rgb_mc","pic_mc",180);
   _root.bkm_mc.swapDepths(170);
   fc_com_PicRgbSkinChg();
   if(d_n == DN_MOD_NDAY || d_n == DN_MOD_FNIT)
   {
      _root.pic_mc.attachMovie("btn_ngt_mc","btn_ngt_mc",182);
      _root.pic_mc.btn_ngt_mc._x = 242;
      _root.pic_mc.btn_ngt_mc._y = 14;
      _root.pic_mc.btn_ngt_mc.btn_text.text = bf_Sts_AjPic.STUP_PIC_STR_NIGHT;
      fc_com_PicRgbSkinChgBtnDayNight();
   }
   else
   {
      _root.pic_mc.attachMovie("btn_day_mc","btn_day_mc",181);
      _root.pic_mc.btn_day_mc._x = 242;
      _root.pic_mc.btn_day_mc._y = 14;
      _root.pic_mc.btn_day_mc.btn_text.text = bf_Sts_AjPic.STUP_PIC_STR_DAY;
      fc_com_PicRgbSkinChgBtnDayNight();
   }
   fc_com_PicRSetHdlr();
   fc_com_PicRInit();
   if(d_n == DN_MOD_NDAY)
   {
      _root.pic_mc.fc_mcp_PicRNgtChgCol(_global.nBtnNormal);
      _root.pic_mc.btn_ngt_mc.btn_text.textColor = 0;
   }
   else if(d_n == DN_MOD_NNIT)
   {
      _root.pic_mc.fc_mcp_PicRDayChgCol(_global.nBtnNormal);
      _root.pic_mc.btn_day_mc.btn_text.textColor = 0;
   }
   else if(d_n == DN_MOD_FDAY)
   {
      _root.pic_mc.fc_mcp_PicRNgtChgCol(_global.nBtnSelect);
      _root.pic_mc.btn_ngt_mc.btn_text.textColor = 16777215;
   }
   else
   {
      _root.pic_mc.fc_mcp_PicRDayChgCol(_global.nBtnSelect);
      _root.pic_mc.btn_day_mc.btn_text.textColor = 16777215;
   }
   _root.avMult_mc.apiTDown();
   _root.mcAvFull.apiTDown();
}
function fc_com_PicNtsMain(d_n)
{
   var _loc4_ = _root.last_d_n;
   switch(_root.pic_last)
   {
      case PAJ_MOD_NTSC:
         if(d_n == DN_MOD_NDAY || d_n == DN_MOD_FNIT)
         {
            if(_loc4_ == DN_MOD_NNIT || _loc4_ == DN_MOD_FDAY)
            {
               _root.pic_mc.SkinChg_dn_mc.removeMovieClip();
               _root.pic_mc.btn_day_mc.removeMovieClip();
               _root.pic_mc.attachMovie("btn_ngt_mc","btn_ngt_mc",182);
               _root.pic_mc.btn_ngt_mc._x = 242;
               _root.pic_mc.btn_ngt_mc._y = 14;
               _root.pic_mc.btn_ngt_mc.btn_text.text = bf_Sts_AjPic.STUP_PIC_STR_NIGHT;
               fc_com_PicNSetHdlr();
               fc_com_PicNtsSkinChgBtnDayNight();
            }
            if(d_n == DN_MOD_NDAY)
            {
               _root.pic_mc.fc_mcp_PicNNgtChgCol(_global.nBtnNormal);
               _root.pic_mc.btn_ngt_mc.btn_text.textColor = 0;
            }
            else
            {
               _root.pic_mc.fc_mcp_PicNNgtChgCol(_global.nBtnSelect);
               _root.pic_mc.btn_ngt_mc.btn_text.textColor = 16777215;
            }
         }
         else
         {
            if(_loc4_ == DN_MOD_NDAY || _loc4_ == DN_MOD_FNIT)
            {
               _root.pic_mc.SkinChg_dn_mc.removeMovieClip();
               _root.pic_mc.btn_ngt_mc.removeMovieClip();
               _root.pic_mc.attachMovie("btn_day_mc","btn_day_mc",181);
               _root.pic_mc.btn_day_mc._x = 242;
               _root.pic_mc.btn_day_mc._y = 14;
               _root.pic_mc.btn_day_mc.btn_text.text = bf_Sts_AjPic.STUP_PIC_STR_DAY;
               fc_com_PicNSetHdlr();
               fc_com_PicNtsSkinChgBtnDayNight();
            }
            if(d_n == DN_MOD_NNIT)
            {
               _root.pic_mc.fc_mcp_PicNDayChgCol(_global.nBtnNormal);
               _root.pic_mc.btn_day_mc.btn_text.textColor = 0;
            }
            else
            {
               _root.pic_mc.fc_mcp_PicNDayChgCol(_global.nBtnSelect);
               _root.pic_mc.btn_day_mc.btn_text.textColor = 16777215;
            }
         }
         return;
      case PAJ_MOD_RGB:
         fc_com_PicRDelHdlr();
         _root.pic_mc.SkinChg_dn_mc.removeMovieClip();
         _root.pic_mc.removeMovieClip();
         break;
      case PAJ_MOD_OFF:
   }
   _root.attachMovie("pic_ntsc_mc","pic_mc",180);
   _root.bkm_mc.swapDepths(170);
   fc_com_PicNtsSkinChg();
   if(d_n == DN_MOD_NDAY || d_n == DN_MOD_FNIT)
   {
      _root.pic_mc.attachMovie("btn_ngt_mc","btn_ngt_mc",182);
      _root.pic_mc.btn_ngt_mc._x = 242;
      _root.pic_mc.btn_ngt_mc._y = 14;
      _root.pic_mc.btn_ngt_mc.btn_text.text = bf_Sts_AjPic.STUP_PIC_STR_NIGHT;
      fc_com_PicNtsSkinChgBtnDayNight();
   }
   else
   {
      _root.pic_mc.attachMovie("btn_day_mc","btn_day_mc",181);
      _root.pic_mc.btn_day_mc._x = 242;
      _root.pic_mc.btn_day_mc._y = 14;
      _root.pic_mc.btn_day_mc.btn_text.text = bf_Sts_AjPic.STUP_PIC_STR_DAY;
      fc_com_PicNtsSkinChgBtnDayNight();
   }
   fc_com_PicNSetHdlr();
   fc_com_PicNInit();
   if(d_n == DN_MOD_NDAY)
   {
      _root.pic_mc.fc_mcp_PicNNgtChgCol(_global.nBtnNormal);
      _root.pic_mc.btn_ngt_mc.btn_text.textColor = 0;
   }
   else if(d_n == DN_MOD_NNIT)
   {
      _root.pic_mc.fc_mcp_PicNDayChgCol(_global.nBtnNormal);
      _root.pic_mc.btn_day_mc.btn_text.textColor = 0;
   }
   else if(d_n == DN_MOD_FDAY)
   {
      _root.pic_mc.fc_mcp_PicNNgtChgCol(_global.nBtnSelect);
      _root.pic_mc.btn_ngt_mc.btn_text.textColor = 16777215;
   }
   else
   {
      _root.pic_mc.fc_mcp_PicNDayChgCol(_global.nBtnSelect);
      _root.pic_mc.btn_day_mc.btn_text.textColor = 16777215;
   }
   _root.avMult_mc.apiTDown();
   _root.mcAvFull.apiTDown();
}
function fc_com_PicOffMain()
{
   switch(_root.pic_last)
   {
      case PAJ_MOD_RGB:
         fc_com_PicRDelHdlr();
         _root.pic_mc.SkinChg_dn_mc.removeMovieClip();
         _root.pic_mc.removeMovieClip();
         _root.avMult_mc.apiTUp();
         _root.mcAvFull.apiTUp();
         fc_com_AudUpdSts();
         break;
      case PAJ_MOD_NTSC:
         fc_com_PicNDelHdlr();
         _root.pic_mc.SkinChg_dn_mc.removeMovieClip();
         _root.pic_mc.removeMovieClip();
         _root.avMult_mc.apiTUp();
         _root.mcAvFull.apiTUp();
         fc_com_AudUpdSts();
      case PAJ_MOD_OFF:
      default:
         return;
   }
}
function objEventVolCtlHdlr(strModeId, arg1, arg2, arg3)
{
   switch(strModeId)
   {
      case "0":
         setVolumeInfo(arg1,arg2);
         return;
      case "1":
         deleteVolumeInfo();
         return;
      default:
         return;
   }
}
function fc_com_BkmBckPress()
{
   MFExt.command(BID_BCKCAM_RETURN);
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.bkm_mc.bck_mc.tdn == ON)
   {
      return undefined;
   }
   _root.bkm_mc.bck_mc.gotoAndStop(_global.nBtnPress);
   _root.startBtnInterval(this,"fc_com_BkmBckRelease",clr);
   _root.tsw_inp = _root.bkm_mc.bck_mc;
}
function fc_com_BkmBckRelease()
{
   _root.RlsFlg = ON;
   _root.tsw_inp = null;
   if(_root.ScnLock == ON)
   {
      return undefined;
   }
   if(_root.bkm_mc.bck_mc.tdn == ON)
   {
      return undefined;
   }
   _root.bkm_mc.bck_mc.gotoAndStop(_global.nBtnNormal);
}
function stTweenNvMult(isGotoRight)
{
   var str;
   if(isGotoRight == false)
   {
      MFExt.command("11030000000000",0);
   }
   else
   {
      MFExt.command("11040000000000",0);
   }
   if(this.tweenCls != undefined)
   {
      this.tweenCls.stop();
   }
   if(isGotoRight == false)
   {
      on_anm = ON;
      this.mcAvFull._x = _root.N_FULLX_NV;
      this.tweenCls = new mx.transitions.Tween(_root.Av_Mult_Mc,"_x",_root.F_MULTANIME_EASETYPE,_root.N_MULTX_MULT,_root.N_MULTX_NV,_root.N_MULTANIME_TIME,true);
      _root.Av_Mult_Mc.Pat_AvDisp_132x50_Mc._x = 58;
      _root.Av_Mult_Mc.Pat_AvDisp2_132x50_Mc._x = -1000;
      this.nCurrentDispMode = _root.N_MODE_NV;
      this.tweenCls.onMotionFinished = function()
      {
         on_anm = OFF;
         if(_root.pic_req < 10)
         {
            str = "13030" + _root.pic_req.toString() + _root.mlt_req.toString() + "0" + "0000000";
         }
         else
         {
            str = "1303" + _root.pic_req.toString() + _root.mlt_req.toString() + "0" + "0000000";
         }
         MFExt.command(str,0);
      };
   }
   else
   {
      on_anm = ON;
      this.tweenCls = new mx.transitions.Tween(_root.Av_Mult_Mc,"_x",_root.F_MULTANIME_EASETYPE,_root.N_MULTX_NV,_root.N_MULTX_MULT,_root.N_MULTANIME_TIME,true);
      _root.Av_Mult_Mc.Pat_AvDisp_132x50_Mc._x = 58;
      _root.Av_Mult_Mc.Pat_AvDisp2_132x50_Mc._x = -1000;
      _root.nCurrentDispMode = _root.N_MODE_MULT;
      tweenCls.onMotionFinished = function()
      {
         on_anm = OFF;
         if(_root.pic_req < 10)
         {
            str = "13040" + _root.pic_req.toString() + _root.mlt_req.toString() + "0" + "000000";
         }
         else
         {
            str = "1304" + _root.pic_req.toString() + _root.mlt_req.toString() + "0" + "000000";
         }
         MFExt.command(str,0);
      };
   }
}
function stTweenAvMult(isGotoRight)
{
   var str;
   if(_root.nCurrentDispMode == _root.N_MODE_MULT)
   {
      MFExt.command("11010000000000",0);
   }
   else
   {
      MFExt.command("11020000000000",0);
   }
   if(this.tweenCls != undefined)
   {
      this.tweenCls.stop();
   }
   if(_root.nCurrentMode == _root.N_MODE_TV)
   {
      _root.mcAvFull.apiChgTvFrame(false);
   }
   else if(_root.nCurrentMode == N_MODE_VTR)
   {
      _root.mcAvFull.apiChgVtrFrame(false);
   }
   if(nCurrentMode == N_MODE_VTR)
   {
      _root.vtrFull_mc.vtrFrameBtn_mc.gotoAndStop(VTR_DSP_FRAME_BLK);
   }
   if(_root.nCurrentDispMode == _root.N_MODE_MULT)
   {
      on_anm = ON;
      this.mcAvFull._x = _root.N_FULLX_NV;
      this.tweenCls = new mx.transitions.Tween(_root.mcAvFull,"_x",_root.F_MULTANIME_EASETYPE,_root.N_FULLX_MULT,_root.N_FULLX_AV,_root.N_MULTANIME_TIME,true);
      _root.Av_Mult_Mc.Pat_AvDisp_132x50_Mc._x = -1000;
      _root.Av_Mult_Mc.Pat_AvDisp2_132x50_Mc._x = 58;
      _root.nCurrentDispMode = _root.N_MODE_AV;
      this.tweenCls.onMotionFinished = function()
      {
         on_anm = OFF;
         if(_root.nCurrentMode == N_MODE_TV)
         {
            _root.mcAvFull.apiChgTvFrame(true);
         }
         else if(_root.nCurrentMode == N_MODE_VTR)
         {
            _root.mcAvFull.apiChgVtrFrame(true);
         }
         if(nCurrentMode == N_MODE_VTR)
         {
            _root.vtrFull_mc.vtrFrameBtn_mc.gotoAndStop(VTR_DSP_FRAME_NML);
         }
         if(_root.pic_req < 10)
         {
            str = "13010" + _root.pic_req.toString() + _root.mlt_req.toString() + "0" + "0000000";
         }
         else
         {
            str = "1301" + _root.pic_req.toString() + _root.mlt_req.toString() + "0" + "0000000";
         }
         MFExt.command(str,0);
      };
   }
   else if(_root.nCurrentDispMode == _root.N_MODE_AV)
   {
      on_anm = ON;
      this.tweenCls = new mx.transitions.Tween(_root.mcAvFull,"_x",_root.F_MULTANIME_EASETYPE,_root.N_FULLX_AV,_root.N_FULLX_MULT,_root.N_MULTANIME_TIME,true);
      _root.nCurrentDispMode = _root.N_MODE_MULT;
      tweenCls.onMotionFinished = function()
      {
         on_anm = OFF;
         _root.mcAvFull._x = _root.N_FULLX_NV;
         _root.Av_Mult_Mc.Pat_AvDisp_132x50_Mc._x = 58;
         _root.Av_Mult_Mc.Pat_AvDisp2_132x50_Mc._x = -1000;
         if(nCurrentMode == N_MODE_VTR)
         {
            _root.vtrFull_mc.vtrFrameBtn_mc.gotoAndStop(VTR_DSP_FRAME_NML);
         }
         if(_root.pic_req < 10)
         {
            str = "13020" + _root.pic_req.toString() + _root.mlt_req.toString() + "0000000";
         }
         else
         {
            str = "1302" + _root.pic_req.toString() + _root.mlt_req.toString() + "00000000";
         }
         MFExt.command(str,0);
      };
   }
}
function objEventVolCtlHdlr(STUP_VOL_STS_LVL, STUP_VOL_STS_PER, STUP_VOL_STR_VOLMAX)
{
   var _loc4_;
   var _loc5_;
   bf_sts_vol.STUP_VOL_STS_PER = STUP_VOL_STS_PER;
   bf_sts_vol.STUP_VOL_STS_LVL = STUP_VOL_STS_LVL;
   if(Number(bf_sts_com.STUP_COM_MUTE) == STS_MUTE_ON)
   {
      return undefined;
   }
   clearInterval(_root.vol_mc.intervalId);
   _root.attachMovie("vol_mc","vol_mc",150);
   _root.vol_mc._x = 15;
   _root.vol_mc._y = 242;
   _root.vol_mc.volbar_mc._width = 360 * (Number(STUP_VOL_STS_PER) / 100);
   if(Number(STUP_VOL_STS_PER) != 100)
   {
      if(Number(STUP_VOL_STS_LVL.substr(0,1)) == 0)
      {
         _root.vol_mc.num1_mc.gotoAndStop(1);
      }
      else
      {
         _root.vol_mc.num1_mc.gotoAndStop(2 + Number(STUP_VOL_STS_LVL.substr(0,1)));
      }
      _root.vol_mc.num2_mc.gotoAndStop(2 + Number(STUP_VOL_STS_LVL.substr(1,2)));
      _root.vol_mc.num_text.text = "";
   }
   else
   {
      _root.vol_mc.num_text.text = STUP_VOL_STS_LVL;
      _root.vol_mc.num1_mc.gotoAndStop(1);
      _root.vol_mc.num2_mc.gotoAndStop(1);
   }
   _root.vol_mc.icon_mc.gotoAndStop(1);
   _root.vol_mc.intervalId = setInterval(fc_com_VolDel,2000);
}
function fc_com_DbgMain(mode)
{
   if(_root.last_dbg_mode != mode)
   {
      switch(_root.last_dbg_mode)
      {
         case M_DBG_MOD_OFF:
            _root.attachMovie("dbg_mc","dbg_mc",600);
            fc_com_DbgSetComHdlr();
            break;
         case M_DBG_MOD_PAGE1:
            fc_com_DbgDelPag1Hdlr();
            break;
         case M_DBG_MOD_PAGE2:
            fc_com_DbgDelPag2Hdlr();
            break;
         case M_DBG_MOD_PAGE3:
            fc_com_DbgDelPag3Hdlr();
            break;
         case M_DBG_MOD_PAGE4:
            fc_com_DbgDelPag4Hdlr();
      }
      switch(mode)
      {
         case M_DBG_MOD_OFF:
            _root.dbg_mc.removeMovieClip();
            break;
         case M_DBG_MOD_PAGE1:
            _root.dbg_mc.gotoAndStop(1);
            fc_com_DbgSetPag1Hdlr();
            break;
         case M_DBG_MOD_PAGE2:
            _root.dbg_mc.gotoAndStop(2);
            fc_com_DbgSetPag2Hdlr();
            break;
         case M_DBG_MOD_PAGE3:
            _root.dbg_mc.gotoAndStop(3);
            fc_com_DbgSetPag3Hdlr();
            break;
         case M_DBG_MOD_PAGE4:
            _root.dbg_mc.gotoAndStop(4);
            fc_com_DbgSetPag4Hdlr();
      }
   }
   _root.last_dbg_mode = mode;
}
function fc_com_VolDel()
{
   clearInterval(_root.vol_mc.intervalId);
   _root.vol_mc.removeMovieClip();
}
function fc_com_VoiMain(VrcMode, VdtMode)
{
   if(_root.last_VrcMode != VrcMode)
   {
      _root.last_VrcMode = VrcMode;
      if(_root.last_VrcMode != "1")
      {
         _root.Voi_All_Mc._x = -480;
      }
   }
}
function fc_com_VajMain(vajmod)
{
   if(vajmod != M_SND_MODE_OFF)
   {
      _root.Sound_Setting_Mc._y = 0;
      switch(vajmod)
      {
         case _root.M_SND_MODE_SOUND1:
            _root.Sound_Setting_Mc.gotoAndStop(SUD_SOUND1);
            fc_com_SoundSetSetHdlr();
            fc_com_SoundSetInit();
            fc_com_Sound1UpdBtn();
            break;
         case _root.M_SND_MODE_SOUND2:
            _root.Sound_Setting_Mc.gotoAndStop(SUD_SOUND2);
            fc_com_SoundSetSetHdlr();
            fc_com_SoundSetInit();
            fc_com_Sound2UpdBtn();
            break;
         case _root.M_SND_MODE_SOUND3:
            break;
         case _root.M_SND_MODE_SOUND4:
            _root.Sound_Setting_Mc.gotoAndStop(SUD_SOUND4);
            fc_com_SoundSetSetHdlr();
            fc_com_SoundSetInit();
            fc_com_Sound4UpdBtn();
            break;
         case _root.M_SND_MODE_SOUND5:
            _root.Sound_Setting_Mc.gotoAndStop(SUD_SOUND5);
            fc_com_SoundSetSetHdlr();
            fc_com_SoundSetInit();
            fc_com_Sound5UpdBtn();
            break;
         case _root.M_SND_MODE_SOUND6:
            _root.Sound_Setting_Mc.gotoAndStop(SUD_SOUND6);
            fc_com_SoundSetSetHdlr();
            fc_com_SoundSetInit();
            fc_com_Sound6UpdBtn();
            break;
         case _root.M_SND_MODE_OFF:
      }
   }
   else
   {
      _root.Sound_Setting_Mc._y = 272;
   }
}
function fc_com_ComSetTim(tim, ava, typ)
{
   var _loc2_;
   _loc2_ = _root.Av_Mult_Mc.time_mc;
   if(ava == SET_INF_CLK_ON)
   {
      N_TIME_POS_Y = N_TIME_DIS;
   }
   else
   {
      N_TIME_POS_Y = N_TIME_NON;
   }
   if(tim == "**:**")
   {
      _loc2_.hourHi_mc.gotoAndStop(12);
      _loc2_.hourLow_mc.gotoAndStop(12);
      _loc2_.minHi_mc.gotoAndStop(12);
      _loc2_.minLow_mc.gotoAndStop(12);
      _loc2_.prt_mc.gotoAndStop(2);
      _loc2_.amPm_mc.gotoAndStop(1);
   }
   else if(typ == M_SSU_CLK_12)
   {
      if(Number(tim.charCodeAt(0)) == 32)
      {
         if(Number(tim.charAt(1)) == 0)
         {
            _loc2_.amPm_mc.gotoAndStop(3);
            _loc2_.hourHi_mc.gotoAndStop(3);
            _loc2_.hourLow_mc.gotoAndStop(4);
         }
         else
         {
            _loc2_.amPm_mc.gotoAndStop(2);
            _loc2_.hourHi_mc.gotoAndStop(1);
            _loc2_.hourLow_mc.gotoAndStop(Number(tim.charAt(1)) + 2);
         }
      }
      else if(Number(tim.charAt(0)) == 1 && (Number(tim.charAt(1)) >= 0 && Number(tim.charAt(1)) <= 2))
      {
         _loc2_.amPm_mc.gotoAndStop(2);
         _loc2_.hourHi_mc.gotoAndStop(Number(tim.charAt(0)) + 2);
         _loc2_.hourLow_mc.gotoAndStop(Number(tim.charAt(1)) + 2);
      }
      else if(Number(tim.charAt(0)) == 1 && (Number(tim.charAt(1)) >= 3 && Number(tim.charAt(1)) <= 9))
      {
         _loc2_.amPm_mc.gotoAndStop(3);
         _loc2_.hourHi_mc.gotoAndStop(1);
         _loc2_.hourLow_mc.gotoAndStop(Number(tim.charAt(1)));
      }
      else if(Number(tim.charAt(0)) == 2 && (Number(tim.charAt(1)) == 0 || Number(tim.charAt(1)) == 1))
      {
         _loc2_.amPm_mc.gotoAndStop(3);
         _loc2_.hourHi_mc.gotoAndStop(1);
         _loc2_.hourLow_mc.gotoAndStop(Number(tim.charAt(1)) + 10);
      }
      else if(Number(tim.charAt(0)) == 2 && (Number(tim.charAt(1)) == 2 || Number(tim.charAt(1)) == 3))
      {
         _loc2_.amPm_mc.gotoAndStop(3);
         _loc2_.hourHi_mc.gotoAndStop(3);
         _loc2_.hourLow_mc.gotoAndStop(Number(tim.charAt(1)));
      }
      _loc2_.minHi_mc.gotoAndStop(Number(tim.charAt(3)) + 2);
      _loc2_.minLow_mc.gotoAndStop(Number(tim.charAt(4)) + 2);
      _loc2_.prt_mc.gotoAndStop(2);
   }
   else
   {
      if(Number(tim.charCodeAt(0)) == 32)
      {
         _loc2_.hourHi_mc.gotoAndStop(1);
      }
      else
      {
         _loc2_.hourHi_mc.gotoAndStop(Number(tim.charAt(0)) + 2);
      }
      _loc2_.hourLow_mc.gotoAndStop(Number(tim.charAt(1)) + 2);
      _loc2_.minHi_mc.gotoAndStop(Number(tim.charAt(3)) + 2);
      _loc2_.minLow_mc.gotoAndStop(Number(tim.charAt(4)) + 2);
      _loc2_.prt_mc.gotoAndStop(2);
      _loc2_.amPm_mc.gotoAndStop(1);
   }
}
function fc_com_DrwStatChk(STUP_COM_STATMOD, STUP_COM_STATINF1, STUP_COM_STATINF2, STUP_COM_STATECOD, STUP_COM_STATEINF1, STUP_COM_STATEINF2)
{
   var _loc2_;
   _loc2_ = M_SPC_CAU_OFF;
   if(Number(STUP_COM_STATMOD) != M_STAT_MOD_IDLE)
   {
      if(Number(STUP_COM_STATMOD) != Number(bf_com_LastMng.STUP_COM_STATMOD))
      {
         _root.attachMovie("spc_cau_mc","spc_cau_mc",800);
      }
      switch(Number(STUP_COM_STATMOD))
      {
         case M_STAT_MOD_INIT:
            _root.spc_cau_mc.gotoAndStop(M_SPC_CAU_BLK);
            break;
         case M_STAT_MOD_VERS:
            _root.spc_cau_mc.gotoAndStop(M_SPC_CAU_LIN2);
            _root.spc_cau_mc.txtbak_mc.txt1.text = "Program loading is necessary";
            _root.spc_cau_mc.txtbak_mc.txt2.text = "Please insert SD card";
            break;
         case M_STAT_MOD_VERN:
            _root.spc_cau_mc.gotoAndStop(M_SPC_CAU_BAR3);
            _root.spc_cau_mc.txtbak_mc.txt2.text = "Please do not turn the system off";
            _root.spc_cau_mc.txtbak_mc.txt3.text = "until the process is completed";
            switch(Number(STUP_COM_STATINF1))
            {
               case INI_STS_VERN_PWR:
                  _root.spc_cau_mc.txtbak_mc.txt1.text = "Installing... POWER";
                  break;
               case INI_STS_VERN_EBOOT:
                  _root.spc_cau_mc.txtbak_mc.txt1.text = "Installing... EBOOT";
                  break;
               case INI_STS_VERN_RG:
                  _root.spc_cau_mc.txtbak_mc.txt1.text = "Installing... RG";
                  break;
               case INI_STS_VERN_SNAPSHOT:
                  _root.spc_cau_mc.txtbak_mc.txt1.text = "Installing... SNAPSHOT";
                  break;
               case INI_STS_VERN_MAINOS:
                  _root.spc_cau_mc.txtbak_mc.txt1.text = "Installing... MAINOS";
                  break;
               case INI_STS_VERN_GPS:
                  _root.spc_cau_mc.txtbak_mc.txt1.text = "Installing... GPS";
                  break;
               case INI_STS_VERN_IPL:
                  _root.spc_cau_mc.txtbak_mc.txt1.text = "Installing... IPL";
            }
            if(STUP_COM_STATINF2 == "")
            {
               _root.spc_cau_mc.txtbak_mc.pbr_mc._width = 0;
            }
            else
            {
               _root.spc_cau_mc.txtbak_mc.pbr_mc._width = 376 * (Number(STUP_COM_STATINF2) / 100);
            }
            break;
         case M_STAT_MOD_VERE:
            if(Number(STUP_COM_STATINF1) == INI_STS_VERE_OK)
            {
               _root.spc_cau_mc.gotoAndStop(M_SPC_CAU_LIN3);
               _root.spc_cau_mc.txtbak_mc.txt1.text = "Version Up OK";
               _root.spc_cau_mc.txtbak_mc.txt2.text = "Please the engine switch on";
               _root.spc_cau_mc.txtbak_mc.txt3.text = "after the engine switch off.";
            }
            else
            {
               _root.spc_cau_mc.gotoAndStop(M_SPC_CAU_LIN5);
               _root.spc_cau_mc.txtbak_mc.txt1.text = "Version Up NG!";
               _root.spc_cau_mc.txtbak_mc.txt2.text = "Please Check the SD Card or Media";
               _root.spc_cau_mc.txtbak_mc.txt3.text = "ErrCode:" + STUP_COM_STATECOD;
               _root.spc_cau_mc.txtbak_mc.txt4.text = STUP_COM_STATEINF1;
               _root.spc_cau_mc.txtbak_mc.txt5.text = STUP_COM_STATEINF2;
            }
            break;
         case M_STAT_MOD_IAPL:
         case M_STAT_MOD_DAPL:
            break;
         default:
            _root.spc_cau_mc.gotoAndStop(M_SPC_CAU_BLK);
      }
      _loc2_ = M_SPC_CAU_ON;
   }
   else
   {
      if(Number(STUP_COM_STATMOD) != Number(bf_com_LastMng.STUP_COM_STATMOD))
      {
         _root.spc_cau_mc.removeMovieClip();
      }
      _loc2_ = M_SPC_CAU_OFF;
   }
   bf_com_LastMng.STUP_COM_STATMOD = STUP_COM_STATMOD;
   return _loc2_;
}
function fc_btn_NonPressHdlr()
{
   MFExt.command("00000",0);
}
function fc_com_DrwKeyBoardCursor(N_BLNK500_DISP)
{
   if(_root.nCurrentMode == _root.N_MODE_BL_MED)
   {
      _root.All_HfMed_Mc.und_line.gotoAndStop(N_BLNK500_DISP + 1);
   }
}
function fc_com_NsdMain(PicMode, MltMode, SdMount, SerNo_Str, SerNo_Num, Ecode_Str, Ecode_Num)
{
   if(PicMode == 19 && MltMode == 1 && SdMount == N_STS_SD_UNMOUNT)
   {
      if(_root.nsdFlg == OFF)
      {
         _root.Spl_Nsd_Mc._x = 0;
         _root.Spl_Nsd_Mc.serialStr_text.text = SerNo_Str;
         _root.Spl_Nsd_Mc.serial_text.text = SerNo_Num;
         _root.Spl_Nsd_Mc.ecodeStr_text.text = Ecode_Str;
         _root.Spl_Nsd_Mc.ecode_text.text = Ecode_Num;
         _root.Spl_Nsd_Mc.non_mc.onPress = fc_btn_NonPressHdlr;
         _root.nsdFlg = ON;
      }
   }
   else if(_root.nsdFlg == ON)
   {
      _root.Spl_Nsd_Mc._x = 480;
      _root.Spl_Nsd_Mc.serialStr_text.text = "";
      _root.Spl_Nsd_Mc.serial_text.text = "";
      _root.Spl_Nsd_Mc.ecodeStr_text.text = "";
      _root.Spl_Nsd_Mc.ecode_text.text = "";
      delete _root.Spl_Nsd_Mc.non_mc.onPress;
      _root.nsdFlg = OFF;
   }
}
function fc_com_DrwMuteVol(N_MUTE_STS, N_BLNK500_DISP)
{
   if(N_MUTE_STS == STS_MUTE_ON)
   {
      _root.attachMovie("volMute_mc","volMute_mc",160);
      _root.volMute_mc._x = 15;
      _root.volMute_mc._y = 242;
      _root.volMute_mc.volbar_mc._width = 360 * (Number(bf_sts_vol.STUP_VOL_STS_PER) / 100);
      if(N_BLNK500_DISP == ON)
      {
         if(Number(bf_sts_vol.STUP_VOL_STS_PER) != 100)
         {
            if(Number(bf_sts_vol.STUP_VOL_STS_LVL.substr(0,1)) == 0)
            {
               _root.volMute_mc.num1_mc.gotoAndStop(1);
            }
            else
            {
               _root.volMute_mc.num1_mc.gotoAndStop(2 + Number(bf_sts_vol.STUP_VOL_STS_LVL.substr(0,1)));
            }
            _root.volMute_mc.num2_mc.gotoAndStop(2 + Number(bf_sts_vol.STUP_VOL_STS_LVL.substr(1,2)));
         }
         else
         {
            _root.volMute_mc.num_text.text = bf_sts_vol.STUP_VOL_STS_LVL;
            _root.volMute_mc.num1_mc.gotoAndStop(1);
            _root.volMute_mc.num2_mc.gotoAndStop(1);
         }
      }
      else
      {
         _root.volMute_mc.num1_mc.gotoAndStop(1);
         _root.volMute_mc.num2_mc.gotoAndStop(1);
      }
   }
   else
   {
      _root.volMute_mc.removeMovieClip();
   }
}
function fc_com_DrwGraBarAnm(index, type)
{
   if(type == 0)
   {
      return undefined;
   }
   if(nCurrentMode == N_MODE_AGRTOP)
   {
      if(type == 1)
      {
         if(index < 11 && Number(bf_sts_AgrTop.STUP_AGRTOP_BTN_AGR) == DRW_BTNATR_TDN)
         {
            _root.Agree_All_Mc.gradationA_Mc.gotoAndStop(index + 1);
         }
         else
         {
            _root.Agree_All_Mc.gradationA_Mc.gotoAndStop(1);
         }
      }
      else if(index < 11 && Number(bf_sts_AgrTop.STUP_AGRTOP_BTN_AGR) == DRW_BTNATR_TDN)
      {
         _root.Agree_All_Mc.gradationB_Mc.gotoAndStop(index + 1);
      }
      else
      {
         _root.Agree_All_Mc.gradationB_Mc.gotoAndStop(1);
      }
   }
}
var listttl = new Array();
var objEventStsUpdCom = new Object();
objEventStsUpdCom.onEvent = objEventStsUpdComHdlr;
ExtendedEvents.fav_com_StsUpdCom.addListener(objEventStsUpdCom);
var objEventStsUpdAud = new Object();
objEventStsUpdAud.onEvent = objEventStsUpdAudHdlr;
ExtendedEvents.fav_com_StsUpdAud.addListener(objEventStsUpdAud);
var objEventStsUpdBkm = new Object();
objEventStsUpdBkm.onEvent = objEventStsUpdBkmHdlr;
ExtendedEvents.fav_com_StsUpdBkm.addListener(objEventStsUpdBkm);
var objEventStsUpdAlt = new Object();
objEventStsUpdAlt.onEvent = objEventStsUpdAltHdlr;
ExtendedEvents.fav_com_StsUpdAlt.addListener(objEventStsUpdAlt);
var objEventStsUpdMsg = new Object();
objEventStsUpdMsg.onEvent = objEventStsUpdMsgHdlr;
ExtendedEvents.fav_com_StsUpdMsg.addListener(objEventStsUpdMsg);
var objEventStsUpdAgrTop = new Object();
objEventStsUpdAgrTop.onEvent = objEventStsUpdAgrTopHdlr;
ExtendedEvents.fav_com_StsUpdAgrTop.addListener(objEventStsUpdAgrTop);
var objEventStsUpdAgrLna = new Object();
objEventStsUpdAgrLna.onEvent = objEventStsUpdAgrLnaHdlr;
ExtendedEvents.fav_com_StsUpdAgrLna.addListener(objEventStsUpdAgrLna);
var objEventStsUpdAgrLe1 = new Object();
objEventStsUpdAgrLe1.onEvent = objEventStsUpdAgrLe1Hdlr;
ExtendedEvents.fav_com_StsUpdAgrLe1.addListener(objEventStsUpdAgrLe1);
var objEventStsUpdAgrLe2 = new Object();
objEventStsUpdAgrLe2.onEvent = objEventStsUpdAgrLe2Hdlr;
ExtendedEvents.fav_com_StsUpdAgrLe2.addListener(objEventStsUpdAgrLe2);
var objEventStsUpdAgrSde = new Object();
objEventStsUpdAgrSde.onEvent = objEventStsUpdAgrSdeHdlr;
ExtendedEvents.fav_com_StsUpdAgrSde.addListener(objEventStsUpdAgrSde);
var objEventStsUpdAgrVup = new Object();
objEventStsUpdAgrVup.onEvent = objEventStsUpdAgrVupHdlr;
ExtendedEvents.fav_com_StsUpdAgrVup.addListener(objEventStsUpdAgrVup);
var objEventStsUpdAm = new Object();
objEventStsUpdAm.onEvent = objEventStsUpdAmHdlr;
ExtendedEvents.fav_com_StsUpdAm.addListener(objEventStsUpdAm);
var objEventStsUpdAmSet = new Object();
objEventStsUpdAmSet.onEvent = objEventStsUpdAmSetHdlr;
ExtendedEvents.fav_com_StsUpdAmSet.addListener(objEventStsUpdAmSet);
var objEventStsUpdFm = new Object();
objEventStsUpdFm.onEvent = objEventStsUpdFmHdlr;
ExtendedEvents.fav_com_StsUpdFm.addListener(objEventStsUpdFm);
var objEventStsUpdFmSet = new Object();
objEventStsUpdFmSet.onEvent = objEventStsUpdFmSetHdlr;
ExtendedEvents.fav_com_StsUpdFmSet.addListener(objEventStsUpdFmSet);
var objEventStsUpdFme = new Object();
objEventStsUpdFme.onEvent = objEventStsUpdFmeHdlr;
ExtendedEvents.fav_com_StsUpdFme.addListener(objEventStsUpdFme);
var objEventStsUpdFmeSet = new Object();
objEventStsUpdFmeSet.onEvent = objEventStsUpdFmeSetHdlr;
ExtendedEvents.fav_com_StsUpdFmeSet.addListener(objEventStsUpdFmeSet);
var objEventStsUpdCd = new Object();
objEventStsUpdCd.onEvent = objEventStsUpdCdHdlr;
ExtendedEvents.fav_com_StsUpdCd.addListener(objEventStsUpdCd);
var objEventStsUpdCdSet = new Object();
objEventStsUpdCdSet.onEvent = objEventStsUpdCdSetHdlr;
ExtendedEvents.fav_com_StsUpdCdpSet.addListener(objEventStsUpdCdSet);
var objEventStsUpdMp3 = new Object();
objEventStsUpdMp3.onEvent = objEventStsUpdMp3Hdlr;
ExtendedEvents.fav_com_StsUpdMp3.addListener(objEventStsUpdMp3);
var objEventStsUpdMp3Set = new Object();
objEventStsUpdMp3Set.onEvent = objEventStsUpdMp3SetHdlr;
ExtendedEvents.fav_com_StsUpdMp3Set.addListener(objEventStsUpdMp3Set);
var objEventStsUpdIpd = new Object();
objEventStsUpdIpd.onEvent = objEventStsUpdIpdHdlr;
ExtendedEvents.fav_com_StsUpdIpd.addListener(objEventStsUpdIpd);
var objEventStsUpdIpdSet = new Object();
objEventStsUpdIpdSet.onEvent = objEventStsUpdIpdSetHdlr;
ExtendedEvents.fav_com_StsUpdIpdSet.addListener(objEventStsUpdIpdSet);
var objEventStsUpdIpv = new Object();
objEventStsUpdIpv.onEvent = objEventStsUpdIpvHdlr;
ExtendedEvents.fav_com_StsUpdIpv.addListener(objEventStsUpdIpv);
var objEventStsUpdIpvSet1 = new Object();
objEventStsUpdIpvSet1.onEvent = objEventStsUpdIpvSet1Hdlr;
ExtendedEvents.fav_com_StsUpdIpvSet1.addListener(objEventStsUpdIpvSet1);
var objEventStsUpdIpvSet2 = new Object();
objEventStsUpdIpvSet2.onEvent = objEventStsUpdIpvSet2Hdlr;
ExtendedEvents.fav_com_StsUpdIpvSet2.addListener(objEventStsUpdIpvSet2);
var objEventStsUpdUsb = new Object();
objEventStsUpdUsb.onEvent = objEventStsUpdUsbHdlr;
ExtendedEvents.fav_com_StsUpdUsb.addListener(objEventStsUpdUsb);
var objEventStsUpdUsbSet = new Object();
objEventStsUpdUsbSet.onEvent = objEventStsUpdUsbSetHdlr;
ExtendedEvents.fav_com_StsUpdUsbSet.addListener(objEventStsUpdUsbSet);
var objEventStsUpdUsv = new Object();
objEventStsUpdUsv.onEvent = objEventStsUpdUsvHdlr;
ExtendedEvents.fav_com_StsUpdUsv.addListener(objEventStsUpdUsv);
var objEventStsUpdUsvSet1 = new Object();
objEventStsUpdUsvSet1.onEvent = objEventStsUpdUsvSet1Hdlr;
ExtendedEvents.fav_com_StsUpdUsvSet1.addListener(objEventStsUpdUsvSet1);
var objEventStsUpdUsvSet2 = new Object();
objEventStsUpdUsvSet2.onEvent = objEventStsUpdUsvSet2Hdlr;
ExtendedEvents.fav_com_StsUpdUsvSet2.addListener(objEventStsUpdUsvSet2);
var objEventStsUpdUsvSet3 = new Object();
objEventStsUpdUsvSet3.onEvent = objEventStsUpdUsvSet3Hdlr;
ExtendedEvents.fav_com_StsUpdUsvSet3.addListener(objEventStsUpdUsvSet3);
var objEventStsUpdUsvSet4 = new Object();
objEventStsUpdUsvSet4.onEvent = objEventStsUpdUsvSet4Hdlr;
ExtendedEvents.fav_com_StsUpdUsvSet4.addListener(objEventStsUpdUsvSet4);
var objEventStsUpdVtr = new Object();
objEventStsUpdVtr.onEvent = objEventStsUpdVtrHdlr;
ExtendedEvents.fav_com_StsUpdVtr.addListener(objEventStsUpdVtr);
var objEventStsUpdVtrSet1 = new Object();
objEventStsUpdVtrSet1.onEvent = objEventStsUpdVtrSet1Hdlr;
ExtendedEvents.fav_com_StsUpdVtrSet1.addListener(objEventStsUpdVtrSet1);
var objEventStsUpdVtrSet2 = new Object();
objEventStsUpdVtrSet2.onEvent = objEventStsUpdVtrSet2Hdlr;
ExtendedEvents.fav_com_StsUpdVtrSet2.addListener(objEventStsUpdVtrSet2);
var objEventStsUpdAux = new Object();
objEventStsUpdAux.onEvent = objEventStsUpdAuxHdlr;
ExtendedEvents.fav_com_StsUpdAux.addListener(objEventStsUpdAux);
var objEventStsUpdOff = new Object();
objEventStsUpdOff.onEvent = objEventStsUpdOffHdlr;
ExtendedEvents.fav_com_StsUpdOff.addListener(objEventStsUpdOff);
var objEventStsUpdSat = new Object();
objEventStsUpdSat.onEvent = objEventStsUpdSatHdlr;
ExtendedEvents.fav_com_StsUpdSat.addListener(objEventStsUpdSat);
var objEventStsUpdSatSet = new Object();
objEventStsUpdSatSet.onEvent = objEventStsUpdSatSetHdlr;
ExtendedEvents.fav_com_StsUpdSatSet.addListener(objEventStsUpdSatSet);
var objEventStsUpdBta = new Object();
objEventStsUpdBta.onEvent = objEventStsUpdBtaHdlr;
ExtendedEvents.fav_com_StsUpdBta.addListener(objEventStsUpdBta);
var objEventStsUpdBtaSet = new Object();
objEventStsUpdBtaSet.onEvent = objEventStsUpdBtaSetHdlr;
ExtendedEvents.fav_com_StsUpdBtaSet.addListener(objEventStsUpdBtaSet);
var objEventStsUpdPct = new Object();
objEventStsUpdPct.onEvent = objEventStsUpdPctHdlr;
ExtendedEvents.fav_com_StsUpdPicture.addListener(objEventStsUpdPct);
var objEventStsUpdHfDmn = new Object();
objEventStsUpdHfDmn.onEvent = objEventStsUpdHfDmnHdlr;
ExtendedEvents.fav_com_StsUpdHfDmn.addListener(objEventStsUpdHfDmn);
var objEventStsUpdHfDtl = new Object();
objEventStsUpdHfDtl.onEvent = objEventStsUpdHfDtlHdlr;
ExtendedEvents.fav_com_StsUpdHfDtl.addListener(objEventStsUpdHfDtl);
var objEventStsUpdHfDin = new Object();
objEventStsUpdHfDin.onEvent = objEventStsUpdHfDinHdlr;
ExtendedEvents.fav_com_StsUpdHfDin.addListener(objEventStsUpdHfDin);
var objEventStsUpdHfTel = new Object();
objEventStsUpdHfTel.onEvent = objEventStsUpdHfTelHdlr;
ExtendedEvents.fav_com_StsUpdHfTel.addListener(objEventStsUpdHfTel);
var objEventStsUpdHfCon = new Object();
objEventStsUpdHfCon.onEvent = objEventStsUpdHfConHdlr;
ExtendedEvents.fav_com_StsUpdHfCon.addListener(objEventStsUpdHfCon);
var objEventStsUpdHfPbl = new Object();
objEventStsUpdHfPbl.onEvent = objEventStsUpdHfPblHdlr;
ExtendedEvents.fav_com_StsUpdHfPbl.addListener(objEventStsUpdHfPbl);
var objEventStsUpdHfOdl = new Object();
objEventStsUpdHfOdl.onEvent = objEventStsUpdHfOdlHdlr;
ExtendedEvents.fav_com_StsUpdHfOdl.addListener(objEventStsUpdHfOdl);
var objEventStsUpdHfVol = new Object();
objEventStsUpdHfVol.onEvent = objEventStsUpdHfVolHdlr;
ExtendedEvents.fav_com_StsUpdHfVol.addListener(objEventStsUpdHfVol);
var objEventStsUpdHfPas = new Object();
objEventStsUpdHfPas.onEvent = objEventStsUpdHfPasHdlr;
ExtendedEvents.fav_com_StsUpdHfPas.addListener(objEventStsUpdHfPas);
var objEventStsUpdHfMed = new Object();
objEventStsUpdHfMed.onEvent = objEventStsUpdHfMedHdlr;
ExtendedEvents.fav_com_StsUpdHfMed.addListener(objEventStsUpdHfMed);
var objEventStsUpdHfr = new Object();
objEventStsUpdHfr.onEvent = objEventStsUpdHfrHdlr;
ExtendedEvents.fav_com_StsUpdHfr.addListener(objEventStsUpdHfr);
var objEventStsUpdHfDbs = new Object();
objEventStsUpdHfDbs.onEvent = objEventStsUpdDbsHdlr;
ExtendedEvents.fav_com_StsUpdHfDbs.addListener(objEventStsUpdHfDbs);
var objEventStsUpdHfHst = new Object();
objEventStsUpdHfHst.onEvent = objEventStsUpdHfHstHdlr;
ExtendedEvents.fav_com_StsUpdHfHst.addListener(objEventStsUpdHfHst);
var objEventStsUpdHfCnf = new Object();
objEventStsUpdHfCnf.onEvent = objEventStsUpdHfCnfHdlr;
ExtendedEvents.fav_com_StsUpdHfCnf.addListener(objEventStsUpdHfCnf);
var objEventStsUpdHfmVol = new Object();
objEventStsUpdHfmVol.onEvent = objEventStsUpdHfmVolHdlr;
ExtendedEvents.fav_com_StsUpdHfmVol.addListener(objEventStsUpdHfmVol);
var objEventStsUpdHms = new Object();
objEventStsUpdHms.onEvent = objEventStsUpdHmsHdlr;
ExtendedEvents.fav_com_StsUpdHms.addListener(objEventStsUpdHms);
var objEventStsUpdHfRly = new Object();
objEventStsUpdHfRly.onEvent = objEventStsUpdHfRlyHdlr;
ExtendedEvents.fav_com_StsUpdHfRly.addListener(objEventStsUpdHfRly);
var objEventStsUpdHfRcv = new Object();
objEventStsUpdHfRcv.onEvent = objEventStsUpdHfRcvHdlr;
ExtendedEvents.fav_com_StsUpdHfRcv.addListener(objEventStsUpdHfRcv);
var objEventStsUpdHfMsg = new Object();
objEventStsUpdHfMsg.onEvent = objEventStsUpdHfMsgHdlr;
ExtendedEvents.fav_com_StsUpdHfMsg.addListener(objEventStsUpdHfMsg);
var objEventStsUpdVoi = new Object();
objEventStsUpdVoi.onEvent = objEventStsUpdVoiHdlr;
ExtendedEvents.fav_com_StsUpdVoi.addListener(objEventStsUpdVoi);
var objEventStsUpdVtr = new Object();
objEventStsUpdVtr.onEvent = objEventStsUpdVtrHdlr;
ExtendedEvents.fav_com_StsUpdVtr.addListener(objEventStsUpdVtr);
var objEventCauCtl = new Object();
objEventCauCtl.onEvent = objEventCauCtlHdlr;
ExtendedEvents.fav_com_CauCtl.addListener(objEventCauCtl);
var objEventStsUpdKyk = new Object();
objEventStsUpdKyk.onEvent = objEventStsUpdKykHdlr;
ExtendedEvents.fav_com_StsUpdKyk.addListener(objEventStsUpdKyk);
var objEventStsUpdPic = new Object();
objEventStsUpdPic.onEvent = objEventStsUpdPicHdlr;
ExtendedEvents.fav_com_StsUpdPic.addListener(objEventStsUpdPic);
var objEventStsUpdSud = new Object();
objEventStsUpdSud.onEvent = objEventStsUpdSudHdlr;
ExtendedEvents.fav_com_StsUpdSud.addListener(objEventStsUpdSud);
var objEventStsUpdInTop = new Object();
objEventStsUpdInTop.onEvent = objEventStsUpdInTopHdlr;
ExtendedEvents.fav_com_StsUpdInTop.addListener(objEventStsUpdInTop);
var objEventStsUpdInSet1 = new Object();
objEventStsUpdInSet1.onEvent = objEventStsUpdInSet1Hdlr;
ExtendedEvents.fav_com_StsUpdInSet1.addListener(objEventStsUpdInSet1);
var objEventStsUpdInSet2 = new Object();
objEventStsUpdInSet2.onEvent = objEventStsUpdInSet2Hdlr;
ExtendedEvents.fav_com_StsUpdInSet2.addListener(objEventStsUpdInSet2);
var objEventStsUpdInTim = new Object();
objEventStsUpdInTim.onEvent = objEventStsUpdInTimHdlr;
ExtendedEvents.fav_com_StsUpdInTim.addListener(objEventStsUpdInTim);
var objEventStsUpdInDx1 = new Object();
objEventStsUpdInDx1.onEvent = objEventStsUpdInDx1Hdlr;
ExtendedEvents.fav_com_StsUpdInDx1.addListener(objEventStsUpdInDx1);
var objEventStsUpdInDx2 = new Object();
objEventStsUpdInDx2.onEvent = objEventStsUpdInDx2Hdlr;
ExtendedEvents.fav_com_StsUpdInDx2.addListener(objEventStsUpdInDx2);
var objEventStsUpdInDx3 = new Object();
objEventStsUpdInDx3.onEvent = objEventStsUpdInDx3Hdlr;
ExtendedEvents.fav_com_StsUpdInDx3.addListener(objEventStsUpdInDx3);
var objEventStsUpdInDx4 = new Object();
objEventStsUpdInDx4.onEvent = objEventStsUpdInDx4Hdlr;
ExtendedEvents.fav_com_StsUpdInDx4.addListener(objEventStsUpdInDx4);
var objEventStsUpdInChk = new Object();
objEventStsUpdInChk.onEvent = objEventStsUpdInChkHdlr;
ExtendedEvents.fav_com_StsUpdInChk.addListener(objEventStsUpdInChk);
var objEventStsUpdInVer = new Object();
objEventStsUpdInVer.onEvent = objEventStsUpdInVerHdlr;
ExtendedEvents.fav_com_StsUpdInVer.addListener(objEventStsUpdInVer);
var objEventStsUpdInVrc = new Object();
objEventStsUpdInVrc.onEvent = objEventStsUpdInVrcHdlr;
ExtendedEvents.fav_com_StsUpdInVrc.addListener(objEventStsUpdInVrc);
var objEventStsUpdInTzn = new Object();
objEventStsUpdInTzn.onEvent = objEventStsUpdInTznHdlr;
ExtendedEvents.fav_com_StsUpdInTzn.addListener(objEventStsUpdInTzn);
var objEventStsUpdInDel = new Object();
objEventStsUpdInDel.onEvent = objEventStsUpdInDelHdlr;
ExtendedEvents.fav_com_StsUpdInDel.addListener(objEventStsUpdInDel);
var objEventStsUpdInLna = new Object();
objEventStsUpdInLna.onEvent = objEventStsUpdInLnaHdlr;
ExtendedEvents.fav_com_StsUpdInLna.addListener(objEventStsUpdInLna);
var objEventStsUpdInLe1 = new Object();
objEventStsUpdInLe1.onEvent = objEventStsUpdInLe1Hdlr;
ExtendedEvents.fav_com_StsUpdInLe1.addListener(objEventStsUpdInLe1);
var objEventStsUpdInLe2 = new Object();
objEventStsUpdInLe2.onEvent = objEventStsUpdInLe2Hdlr;
ExtendedEvents.fav_com_StsUpdInLe2.addListener(objEventStsUpdInLe2);
var objEventStsUpdInLe3 = new Object();
objEventStsUpdInLe3.onEvent = objEventStsUpdInLe3Hdlr;
ExtendedEvents.fav_com_StsUpdInLe3.addListener(objEventStsUpdInLe3);
var objEventStsUpdInSec1 = new Object();
objEventStsUpdInSec1.onEvent = objEventStsUpdInSec1Hdlr;
ExtendedEvents.fav_com_StsUpdInSec1.addListener(objEventStsUpdInSec1);
var objEventStsUpdInSec2 = new Object();
objEventStsUpdInSec2.onEvent = objEventStsUpdInSec2Hdlr;
ExtendedEvents.fav_com_StsUpdInSec2.addListener(objEventStsUpdInSec2);
var objEventStsUpdInSec3 = new Object();
objEventStsUpdInSec3.onEvent = objEventStsUpdInSec3Hdlr;
ExtendedEvents.fav_com_StsUpdInSec3.addListener(objEventStsUpdInSec3);
var objEventStsUpdInSec4 = new Object();
objEventStsUpdInSec4.onEvent = objEventStsUpdInSec4Hdlr;
ExtendedEvents.fav_com_StsUpdInSec4.addListener(objEventStsUpdInSec4);
var objEventStsUpdInBlt = new Object();
objEventStsUpdInBlt.onEvent = objEventStsUpdInBltHdlr;
ExtendedEvents.fav_com_StsUpdInBlt.addListener(objEventStsUpdInBlt);
var objEventStsUpdInSd = new Object();
objEventStsUpdInSd.onEvent = objEventStsUpdInSdHdlr;
ExtendedEvents.fav_com_StsUpdInSd.addListener(objEventStsUpdInSd);
var objEventStsUpdInSetD1 = new Object();
objEventStsUpdInSetD1.onEvent = objEventStsUpdInSetD1Hdlr;
ExtendedEvents.fav_com_StsUpdInSetD1.addListener(objEventStsUpdInSetD1);
var objEventStsUpdInSetD2 = new Object();
objEventStsUpdInSetD2.onEvent = objEventStsUpdInSetD2Hdlr;
ExtendedEvents.fav_com_StsUpdInSetD2.addListener(objEventStsUpdInSetD2);
var objEventStsUpdSec1 = new Object();
objEventStsUpdSec1.onEvent = objEventStsUpdSec1Hdlr;
ExtendedEvents.fav_com_StsUpdSec1.addListener(objEventStsUpdSec1);
var objEventStsUpdSec2 = new Object();
objEventStsUpdSec2.onEvent = objEventStsUpdSec2Hdlr;
ExtendedEvents.fav_com_StsUpdSec2.addListener(objEventStsUpdSec2);
var objEventStsUpdSec3 = new Object();
objEventStsUpdSec3.onEvent = objEventStsUpdSec3Hdlr;
ExtendedEvents.fav_com_StsUpdSec3.addListener(objEventStsUpdSec3);
var objEventVolCtl = new Object();
objEventVolCtl.onEvent = objEventVolCtlHdlr;
ExtendedEvents.fav_com_VolCtl.addListener(objEventVolCtl);
var objEventStsUpdLoadMovie = new Object();
objEventStsUpdLoadMovie.onEvent = objEventStsUpdLoadMovieHdlr;
ExtendedEvents.fav_com_StsUpdLoadMovie.addListener(objEventStsUpdLoadMovie);
_root.nvBack_mc.onPress = function()
{
   _root.evtHdlrStsCom("15","","","","","","","","","","","");
};
_root.Av_Mult_Mc.time_mc.back_mc.onPress = function()
{
   MFExt.command("00003",0);
};
var VolName_fmt = new TextFormat();
VolName_fmt.font = "Tahoma";
VolName_fmt.bold = true;
VolName_fmt.color = 16777215;
VolName_fmt.size = 14;
VolName_fmt.align = "left";
onEnterFrame = function()
{
   _root.Av_Mult_Mc._x = Math.floor(_root.Av_Mult_Mc._x);
   _root.mcAvFull._x = Math.floor(_root.mcAvFull._x);
};
