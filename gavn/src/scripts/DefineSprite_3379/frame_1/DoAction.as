function fc_mcp_HfpTranserBtnChgCol(col)
{
   this.btn_transfer_mc.gotoAndStop(col);
}
function fc_mcp_HfpDialToneBtnChgCol(col)
{
   this.btn_dialTone_mc.gotoAndStop(col);
}
function fc_mcp_HfTelAllUpdSts(ttl, telname, hour, min, sec, tkind, ticon, tname, tnumber, atrtime)
{
   var _loc2_;
   var _loc9_;
   var _loc4_;
   var _loc3_;
   _root.All_HfTel_Mc.phoneName_text.text = telname;
   _root.All_HfTel_Mc.phoneIcon_mc.gotoAndStop(Number(ticon) + 1);
   _root.All_HfTel_Mc.phoneNumber_text.text = tnumber;
   if(atrtime == _root.DRW_STSATR_CLR)
   {
      _root.Av_Mult_Mc.tel_hour1_mc.gotoAndStop(1);
      _root.Av_Mult_Mc.tel_hour2_mc.gotoAndStop(1);
      _root.Av_Mult_Mc.tel_min1_mc.gotoAndStop(1);
      _root.Av_Mult_Mc.tel_min2_mc.gotoAndStop(1);
      _root.Av_Mult_Mc.tel_sec1_mc.gotoAndStop(1);
      _root.Av_Mult_Mc.tel_sec2_mc.gotoAndStop(1);
      _root.Av_Mult_Mc.hour_mc.gotoAndStop(1);
      _root.Av_Mult_Mc.min_mc.gotoAndStop(1);
      return undefined;
   }
   if(Number(hour) == 0)
   {
      _root.Av_Mult_Mc.tel_hour1_mc.gotoAndStop(1);
      _root.Av_Mult_Mc.tel_hour2_mc.gotoAndStop(1);
      _root.Av_Mult_Mc.hour_mc.gotoAndStop(1);
   }
   else
   {
      _loc2_ = Number(hour);
      _loc4_ = _loc2_ / 10 >> 0;
      _loc3_ = _loc2_ % 10 >> 0;
      _root.Av_Mult_Mc.hour_mc.gotoAndStop(2);
      if(_loc2_ >= 10)
      {
         _root.Av_Mult_Mc.tel_hour1_mc.gotoAndStop(_loc4_ + 2);
         _root.Av_Mult_Mc.tel_hour2_mc.gotoAndStop(_loc3_ + 2);
      }
      else
      {
         _root.Av_Mult_Mc.tel_hour1_mc.gotoAndStop(1);
         _root.Av_Mult_Mc.tel_hour2_mc.gotoAndStop(_loc3_ + 2);
      }
   }
   _loc2_ = Number(min);
   _loc4_ = _loc2_ / 10 >> 0;
   _loc3_ = _loc2_ % 10 >> 0;
   _root.Av_Mult_Mc.min_mc.gotoAndStop(2);
   if(_loc2_ >= 10)
   {
      _root.Av_Mult_Mc.tel_min1_mc.gotoAndStop(_loc4_ + 2);
      _root.Av_Mult_Mc.tel_min2_mc.gotoAndStop(_loc3_ + 2);
   }
   else if(Number(hour) == 0)
   {
      _root.Av_Mult_Mc.tel_min1_mc.gotoAndStop(1);
      _root.Av_Mult_Mc.tel_min2_mc.gotoAndStop(_loc3_ + 2);
   }
   else
   {
      _root.Av_Mult_Mc.tel_min1_mc.gotoAndStop(2);
      _root.Av_Mult_Mc.tel_min2_mc.gotoAndStop(_loc3_ + 2);
   }
   _loc2_ = Number(sec);
   _loc4_ = _loc2_ / 10 >> 0;
   _loc3_ = _loc2_ % 10 >> 0;
   if(_loc2_ >= 10)
   {
      _root.Av_Mult_Mc.tel_sec1_mc.gotoAndStop(_loc4_ + 2);
      _root.Av_Mult_Mc.tel_sec2_mc.gotoAndStop(_loc3_ + 2);
   }
   else
   {
      _root.Av_Mult_Mc.tel_sec1_mc.gotoAndStop(2);
      _root.Av_Mult_Mc.tel_sec2_mc.gotoAndStop(_loc3_ + 2);
   }
}
var text14BCFnt = new TextFormat();
text14BCFnt.bold = true;
text14BCFnt.font = "Tahoma";
text14BCFnt.size = 14;
text14BCFnt.align = "center";
text14BCFnt.color = 16777215;
var text16BLFnt = new TextFormat();
text16BLFnt.bold = true;
text16BLFnt.font = "Tahoma";
text16BLFnt.size = 16;
text16BLFnt.align = "left";
text16BLFnt.color = 16777215;
