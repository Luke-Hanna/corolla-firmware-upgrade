function fc_mcp_SelectMultMode()
{
   switch(_root.nCurrentMode)
   {
      case _root.N_MODE_FM:
      case _root.N_MODE_SETFM:
         _root.Av_Mult_Mc.gotoAndStop(MLT_FRAME_FM);
         return;
      case _root.N_MODE_FME:
      case _root.N_MODE_SETFME:
         _root.Av_Mult_Mc.gotoAndStop(MLT_FRAME_FME);
         return;
      case _root.N_MODE_AM:
      case _root.N_MODE_SETAM:
         _root.Av_Mult_Mc.gotoAndStop(MLT_FRAME_AM);
         return;
      case _root.N_MODE_CD:
      case _root.N_MODE_SETCD:
         _root.Av_Mult_Mc.gotoAndStop(MLT_FRAME_CD);
         return;
      case _root.N_MODE_MP3:
      case _root.N_MODE_SETMP3:
         _root.Av_Mult_Mc.gotoAndStop(MLT_FRAME_MP3);
         return;
      case _root.N_MODE_USB:
      case _root.N_MODE_SETUSB:
         _root.Av_Mult_Mc.gotoAndStop(MLT_FRAME_USB);
         return;
      case _root.N_MODE_USV:
      case _root.N_MODE_SETUSB:
         _root.Av_Mult_Mc.gotoAndStop(MLT_FRAME_USV);
         return;
      case _root.N_MODE_IPD:
      case _root.N_MODE_SETIPD:
         _root.Av_Mult_Mc.gotoAndStop(MLT_FRAME_IPD);
         return;
      case _root.N_MODE_IPV:
      case _root.N_MODE_SETIPV1:
      case _root.N_MODE_SETIPV2:
         _root.Av_Mult_Mc.gotoAndStop(MLT_FRAME_IPV);
         return;
      case _root.N_MODE_VTR:
      case _root.N_MODE_AUX:
      case _root.N_MODE_SETVTR:
         _root.Av_Mult_Mc.gotoAndStop(MLT_FRAME_EXT);
         return;
      case _root.N_MODE_XM:
      case _root.N_MODE_SETXM:
         _root.Av_Mult_Mc.gotoAndStop(MLT_FRAME_XM);
         return;
      case _root.N_MODE_BTA:
      case _root.N_MODE_SETBTA:
         _root.Av_Mult_Mc.gotoAndStop(MLT_FRAME_BTA);
         return;
      case _root.N_MODE_AUOFF:
         _root.Av_Mult_Mc.gotoAndStop(MLT_FRAME_AUOFF);
         return;
      case _root.N_MODE_BL_TEL:
         _root.Av_Mult_Mc.gotoAndStop(MLT_FRAME_HFSPL);
         return;
      case _root.N_MODE_BL_DMN:
      case _root.N_MODE_BL_DIN:
      case _root.N_MODE_BL_CNF:
      case _root.N_MODE_BL_VOL:
      case _root.N_MODE_BL_HFR:
      case _root.N_MODE_BL_PAS:
         _root.Av_Mult_Mc.gotoAndStop(MLT_FRAME_HF);
         return;
      case _root.N_MODE_BL_ODL:
      case _root.N_MODE_BL_PBL:
      case _root.N_MODE_BL_HSL:
         _root.Av_Mult_Mc.gotoAndStop(MLT_FRAME_TAB);
         return;
      case _root.N_MODE_INF1:
      case _root.N_MODE_INF2:
      case _root.N_MODE_BL_CON:
      case _root.N_MODE_BL_MED:
      case _root.N_MODE_BL_RLY:
      case _root.N_MODE_BL_RCV:
      case _root.N_MODE_BL_MVOL:
      case _root.N_MODE_BL_MSET:
      case _root.N_MODE_BL_MSGRD:
      default:
         _root.Av_Mult_Mc.gotoAndStop(MLT_FRAME_NONE);
         return;
   }
}
var MLT_FRAME_FM = "Fm";
var MLT_FRAME_FME = "Fm Europe";
var MLT_FRAME_AM = "Am";
var MLT_FRAME_CD = "Cd";
var MLT_FRAME_MP3 = "Mp3";
var MLT_FRAME_USB = "Usb";
var MLT_FRAME_USV = "Usb Video";
var MLT_FRAME_IPD = "iPod";
var MLT_FRAME_IPV = "iPod Video";
var MLT_FRAME_EXT = "External";
var MLT_FRAME_XM = "Xm";
var MLT_FRAME_BTA = "Bluetooth Audio";
var MLT_FRAME_AUOFF = "Audio Off";
var MLT_FRAME_HF = "Bluetooth Handsfree";
var MLT_FRAME_HFSPL = "Bluetooth Handsfree Split";
var MLT_FRAME_TAB = "Bluetooth Tab";
var MLT_FRAME_NONE = "None";
