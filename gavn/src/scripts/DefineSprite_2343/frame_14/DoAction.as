function fc_mcp_BtaPauseChgCol(col)
{
   this.btn_bta_pause_mc.gotoAndStop(col);
}
function fc_mcp_BtaPlayChgCol(col)
{
   this.btn_bta_play_mc.gotoAndStop(col);
}
function fc_mcp_BtaTrkDnChgCol(col)
{
   this.btn_bta_trkdn_mc.gotoAndStop(col);
}
function fc_mcp_BtaTrkUpChgCol(col)
{
   this.btn_bta_trkup_mc.gotoAndStop(col);
}
function fc_mcp_BtaAbmDnChgCol(col)
{
   this.btn_bta_abmdn_mc.gotoAndStop(col);
}
function fc_mcp_BtaAbmUpChgCol(col)
{
   this.btn_bta_abmup_mc.gotoAndStop(col);
}
function fc_mcp_BtaBtInfSet(atr_bt, atr_batt, batt, btl)
{
   if(Number(atr_bt) == _root.DRW_STSATR_OFF)
   {
      this.ind_bta_bt_mc.gotoAndStop(Number(btl));
   }
   else
   {
      this.ind_bta_bt_mc.gotoAndStop(1);
   }
   if(_root.nCurrentDispMode == _root.N_MODE_MULT)
   {
      if(_root.bf_sts_Bta.STUP_BTA_STS_CURMOD == _root.S_DRW_DSPBAS_BTA_NON)
      {
         this.ind_bta_battery_mc.gotoAndStop(1);
      }
      else if(Number(atr_batt) == _root.DRW_STSATR_OFF)
      {
         this.ind_bta_battery_mc.gotoAndStop(Number(batt));
      }
      else
      {
         this.ind_bta_battery_mc.gotoAndStop(1);
      }
   }
   else if(Number(atr_batt) == _root.DRW_STSATR_OFF)
   {
      this.ind_bta_battery_mc.gotoAndStop(Number(batt));
   }
   else
   {
      this.ind_bta_battery_mc.gotoAndStop(1);
   }
}
function fc_mcp_BtaPlyTimSet(atr_tim, plyhour, plymin, plysec)
{
   var _loc3_;
   var _loc8_;
   var _loc5_;
   var _loc4_;
   if(Number(atr_tim) == _root.DRW_STSATR_CLR || _root.bf_sts_Bta.STUP_BTA_STS_CURMOD == _root.S_DRW_DSPBAS_BTA_NON)
   {
      this.bta_plyhour1_mc.gotoAndStop(1);
      this.bta_plyhour2_mc.gotoAndStop(1);
      this.bta_plymin1_mc.gotoAndStop(1);
      this.bta_plymin2_mc.gotoAndStop(1);
      this.bta_plysec1_mc.gotoAndStop(1);
      this.bta_plysec2_mc.gotoAndStop(1);
      this.ind_bta_hour_mc.gotoAndStop(1);
      this.ind_bta_min_mc.gotoAndStop(1);
      this.ind_bta_sec_mc.gotoAndStop(1);
      return undefined;
   }
   if(Number(plyhour) == 0)
   {
      this.ind_bta_hour_mc.gotoAndStop(1);
      this.bta_plyhour1_mc.gotoAndStop(1);
      this.bta_plyhour2_mc.gotoAndStop(1);
   }
   else
   {
      _loc3_ = Number(plyhour);
      _loc5_ = _loc3_ / 10 >> 0;
      _loc4_ = _loc3_ % 10 >> 0;
      this.ind_bta_hour_mc.gotoAndStop(2);
      if(_loc3_ >= 10)
      {
         this.bta_plyhour1_mc.gotoAndStop(_loc5_ + 2);
         this.bta_plyhour2_mc.gotoAndStop(_loc4_ + 2);
      }
      else
      {
         this.bta_plyhour1_mc.gotoAndStop(1);
         this.bta_plyhour2_mc.gotoAndStop(_loc4_ + 2);
      }
   }
   _loc3_ = Number(plymin);
   _loc5_ = _loc3_ / 10 >> 0;
   _loc4_ = _loc3_ % 10 >> 0;
   this.ind_bta_min_mc.gotoAndStop(2);
   if(_loc3_ >= 10)
   {
      this.bta_plymin1_mc.gotoAndStop(_loc5_ + 2);
      this.bta_plymin2_mc.gotoAndStop(_loc4_ + 2);
   }
   else
   {
      this.bta_plymin1_mc.gotoAndStop(1);
      this.bta_plymin2_mc.gotoAndStop(_loc4_ + 2);
   }
   _loc3_ = Number(plysec);
   _loc5_ = _loc3_ / 10 >> 0;
   _loc4_ = _loc3_ % 10 >> 0;
   if(_loc3_ >= 10)
   {
      this.bta_plysec1_mc.gotoAndStop(_loc5_ + 2);
      this.bta_plysec2_mc.gotoAndStop(_loc4_ + 2);
   }
   else
   {
      this.bta_plysec1_mc.gotoAndStop(2);
      this.bta_plysec2_mc.gotoAndStop(_loc4_ + 2);
   }
   this.ind_bta_sec_mc.gotoAndStop(2);
}
function fc_mcp_BtaSpltTtlSet(trk_name, conn, noconn)
{
   var _loc0_;
   if(_root.nCurrentDispMode == _root.N_MODE_MULT)
   {
      if(_root.bf_sts_Bta.STUP_BTA_STS_CURMOD == _root.S_DRW_DSPBAS_BTA_NON)
      {
         this.bta_splttl_name_text.text = "";
         if((_loc0_ = Number(_root.bf_sts_com.STUP_COM_DSPLNG)) !== _root.M_SET_LNG_SLO)
         {
            this.bta_noconnect_textmc.gotoAndStop(1);
            this.bta_noconnect_text.text = noconn;
         }
         else
         {
            this.bta_noconnect_textmc.gotoAndStop(2);
            this.bta_noconnect_text.text = "";
         }
      }
      else if(_root.bf_sts_Bta.STUP_BTA_STS_CURMOD == _root.S_DRW_DSPBAS_BTA_CON)
      {
         this.bta_splttl_name_text.text = conn;
         this.bta_noconnect_text.text = "";
      }
      else
      {
         this.bta_splttl_name_text.text = trk_name;
         this.bta_noconnect_text.text = "";
      }
   }
   else
   {
      this.bta_splttl_name_text.text = "";
      this.bta_noconnect_text.text = "";
   }
}
var bf_mcp_MltNum14B = new TextFormat();
bf_mcp_MltNum14B.font = "Tahoma";
bf_mcp_MltNum14B.size = 14;
bf_mcp_MltNum14B.bold = true;
bf_mcp_MltNum14B.color = 16777215;
stop();
