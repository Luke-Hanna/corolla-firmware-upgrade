function fc_mcp_BtaSchChgCol(col)
{
   this.btn_search_mc.gotoAndStop(col);
}
function fc_mcp_BtaTrkChgCol(col)
{
   this.btn_tracks_mc.gotoAndStop(col);
}
function fc_mcp_BtaSetChgCol(col)
{
   this.btn_setting_mc.gotoAndStop(col);
}
function fc_mcp_BtaAbmScrChgCol(col)
{
   this.btn_AbmScr_mc.gotoAndStop(col);
}
function fc_mcp_BtaTtlScrChgCol(col)
{
   this.btn_TtlScr_mc.gotoAndStop(col);
}
function fc_mcp_BtaArtScrChgCol(col)
{
   this.btn_ArtScr_mc.gotoAndStop(col);
}
function fc_mcp_BtaLst0ChgCol(col)
{
   this.btn_lst0_mc.gotoAndStop(col);
}
function fc_mcp_BtaLst1ChgCol(col)
{
   this.btn_lst1_mc.gotoAndStop(col);
}
function fc_mcp_BtaLst2ChgCol(col)
{
   this.btn_lst2_mc.gotoAndStop(col);
}
function fc_mcp_BtaLst3ChgCol(col)
{
   this.btn_lst3_mc.gotoAndStop(col);
}
function fc_mcp_BtaLst4ChgCol(col)
{
   this.btn_lst4_mc.gotoAndStop(col);
}
function fc_mcp_BtaLst5ChgCol(col)
{
   this.btn_lst5_mc.gotoAndStop(col);
}
function fc_mcp_BtaBackChgCol(col)
{
   this.btn_back_mc.gotoAndStop(col);
}
function fc_mcp_BtaLstUpChgCol(col)
{
   this.btn_lstup_mc.gotoAndStop(col);
}
function fc_mcp_BtaLstDnChgCol(col)
{
   this.btn_lstdn_mc.gotoAndStop(col);
}
function fc_mcp_BtaAllTimSet(atr_tim, plyhour, plymin, plysec, allhour, allmin, allsec)
{
   var _loc3_;
   var _loc13_;
   var _loc5_;
   var _loc4_;
   if(Number(atr_tim) == _root.DRW_STSATR_CLR)
   {
      this.ind_timebar_mc.gotoAndStop(1);
      this.ind_timebase_mc.gotoAndStop(1);
      this.ind_playhour_mc.gotoAndStop(1);
      this.ind_playmin_mc.gotoAndStop(1);
      this.ind_playsec_mc.gotoAndStop(1);
      this.ind_allhour_mc.gotoAndStop(1);
      this.ind_allmin_mc.gotoAndStop(1);
      this.ind_allsec_mc.gotoAndStop(1);
      this.plyhour1_mc.gotoAndStop(1);
      this.plyhour2_mc.gotoAndStop(1);
      this.plymin1_mc.gotoAndStop(1);
      this.plymin2_mc.gotoAndStop(1);
      this.plysec1_mc.gotoAndStop(1);
      this.plysec2_mc.gotoAndStop(1);
      this.allhour1_mc.gotoAndStop(1);
      this.allhour2_mc.gotoAndStop(1);
      this.allmin1_mc.gotoAndStop(1);
      this.allmin2_mc.gotoAndStop(1);
      this.allsec1_mc.gotoAndStop(1);
      this.allsec2_mc.gotoAndStop(1);
      return undefined;
   }
   this.ind_timebar_mc.gotoAndStop(2);
   this.ind_timebase_mc.gotoAndStop(2);
   if(Number(plyhour) == 0)
   {
      this.ind_playhour_mc.gotoAndStop(1);
      this.plyhour1_mc.gotoAndStop(1);
      this.plyhour2_mc.gotoAndStop(1);
   }
   else
   {
      _loc3_ = Number(plyhour);
      _loc5_ = _loc3_ / 10 >> 0;
      _loc4_ = _loc3_ % 10 >> 0;
      this.ind_playhour_mc.gotoAndStop(2);
      if(_loc3_ >= 10)
      {
         this.plyhour1_mc.gotoAndStop(_loc5_ + 2);
         this.plyhour2_mc.gotoAndStop(_loc4_ + 2);
      }
      else
      {
         this.plyhour1_mc.gotoAndStop(1);
         this.plyhour2_mc.gotoAndStop(_loc4_ + 2);
      }
   }
   _loc3_ = Number(plymin);
   _loc5_ = _loc3_ / 10 >> 0;
   _loc4_ = _loc3_ % 10 >> 0;
   this.ind_playmin_mc.gotoAndStop(2);
   if(_loc3_ >= 10)
   {
      this.plymin1_mc.gotoAndStop(_loc5_ + 2);
      this.plymin2_mc.gotoAndStop(_loc4_ + 2);
   }
   else
   {
      this.plymin1_mc.gotoAndStop(1);
      this.plymin2_mc.gotoAndStop(_loc4_ + 2);
   }
   _loc3_ = Number(plysec);
   _loc5_ = _loc3_ / 10 >> 0;
   _loc4_ = _loc3_ % 10 >> 0;
   this.ind_playsec_mc.gotoAndStop(2);
   if(_loc3_ >= 10)
   {
      this.plysec1_mc.gotoAndStop(_loc5_ + 2);
      this.plysec2_mc.gotoAndStop(_loc4_ + 2);
   }
   else
   {
      this.plysec1_mc.gotoAndStop(2);
      this.plysec2_mc.gotoAndStop(_loc4_ + 2);
   }
   if(Number(allhour) == 0)
   {
      this.ind_allhour_mc.gotoAndStop(1);
      this.allhour1_mc.gotoAndStop(1);
      this.allhour2_mc.gotoAndStop(1);
   }
   else
   {
      _loc3_ = Number(allhour);
      _loc5_ = _loc3_ / 10 >> 0;
      _loc4_ = _loc3_ % 10 >> 0;
      this.ind_allhour_mc.gotoAndStop(2);
      if(_loc3_ >= 10)
      {
         this.allhour1_mc.gotoAndStop(_loc5_ + 2);
         this.allhour2_mc.gotoAndStop(_loc4_ + 2);
      }
      else
      {
         this.allhour1_mc.gotoAndStop(1);
         this.allhour2_mc.gotoAndStop(_loc4_ + 2);
      }
   }
   _loc3_ = Number(allmin);
   _loc5_ = _loc3_ / 10 >> 0;
   _loc4_ = _loc3_ % 10 >> 0;
   this.ind_allmin_mc.gotoAndStop(2);
   if(_loc3_ >= 10)
   {
      this.allmin1_mc.gotoAndStop(_loc5_ + 2);
      this.allmin2_mc.gotoAndStop(_loc4_ + 2);
   }
   else
   {
      this.allmin1_mc.gotoAndStop(1);
      this.allmin2_mc.gotoAndStop(_loc4_ + 2);
   }
   _loc3_ = Number(allsec);
   _loc5_ = _loc3_ / 10 >> 0;
   _loc4_ = _loc3_ % 10 >> 0;
   this.ind_allsec_mc.gotoAndStop(2);
   if(_loc3_ >= 10)
   {
      this.allsec1_mc.gotoAndStop(_loc5_ + 2);
      this.allsec2_mc.gotoAndStop(_loc4_ + 2);
   }
   else
   {
      this.allsec1_mc.gotoAndStop(2);
      this.allsec2_mc.gotoAndStop(_loc4_ + 2);
   }
   if(Number(allhour) * 3600 + Number(allmin) * 60 + Number(allsec) == 0)
   {
      this.ind_timebar_mc.gotoAndStop(1);
   }
   per = (Number(plyhour) * 3600 + Number(plymin) * 60 + Number(plysec)) / (Number(allhour) * 3600 + Number(allmin) * 60 + Number(allsec));
   if(per > 1 || per < 0)
   {
      this.ind_timebar_mc.gotoAndStop(1);
   }
   else
   {
      this.ind_timebar_mc.gotoAndStop(2);
      this.ind_timebar_mc._width = per * 262;
   }
   if(Number(plyhour) == 0)
   {
      this.plymin1_mc._x = 207;
      this.plymin2_mc._x = 216;
      this.plysec1_mc._x = 231;
      this.plysec2_mc._x = 240;
      this.ind_playmin_mc._x = 225;
      this.ind_playsec_mc._x = 251;
   }
   else
   {
      this.plyhour1_mc._x = 207;
      this.plyhour2_mc._x = 216;
      this.plymin1_mc._x = 231;
      this.plymin2_mc._x = 240;
      this.plysec1_mc._x = 255;
      this.plysec2_mc._x = 264;
      this.ind_playhour_mc._x = 225;
      this.ind_playmin_mc._x = 251;
      this.ind_playsec_mc._x = 276;
   }
}
function fc_mcp_BtaTrkDevSet(atr_trk, trkno, trkall, trkname, rpt, rand)
{
   var _loc5_;
   var _loc3_;
   var _loc4_;
   var _loc6_;
   this.device_text.text = trkname;
   this.ind_rpt_mc.gotoAndStop(Number(rpt));
   this.ind_rand_mc.gotoAndStop(Number(rand));
   if(_root.nCurrentDispMode == _root.N_MODE_AV && Number(atr_trk) == _root.DRW_STSATR_OFF)
   {
      _loc5_ = Number(trkno);
      _loc3_ = _loc5_ / 100 >> 0;
      _loc4_ = (_loc5_ - _loc3_ * 100) / 10 >> 0;
      _loc6_ = _loc5_ - _loc3_ * 100 - _loc4_ * 10 >> 0;
      if(_loc3_ == 0)
      {
         _root.Av_Mult_Mc.bta_trk1_mc.gotoAndStop(1);
      }
      else
      {
         _root.Av_Mult_Mc.bta_trk1_mc.gotoAndStop(_loc3_ + 2);
      }
      if(_loc4_ == 0)
      {
         _root.Av_Mult_Mc.bta_trk2_mc.gotoAndStop(1);
      }
      else
      {
         _root.Av_Mult_Mc.bta_trk2_mc.gotoAndStop(_loc4_ + 2);
      }
      _root.Av_Mult_Mc.bta_trk3_mc.gotoAndStop(_loc6_ + 2);
      _root.Av_Mult_Mc.bta_alltrk1_mc.gotoAndStop(1);
      _root.Av_Mult_Mc.bta_alltrk2_mc.gotoAndStop(1);
      _root.Av_Mult_Mc.bta_alltrk3_mc.gotoAndStop(1);
      _root.Av_Mult_Mc.bta_slash_mc.gotoAndStop(1);
   }
   else
   {
      _root.Av_Mult_Mc.bta_trk1_mc.gotoAndStop(1);
      _root.Av_Mult_Mc.bta_trk2_mc.gotoAndStop(1);
      _root.Av_Mult_Mc.bta_trk3_mc.gotoAndStop(1);
      _root.Av_Mult_Mc.bta_alltrk1_mc.gotoAndStop(1);
      _root.Av_Mult_Mc.bta_alltrk2_mc.gotoAndStop(1);
      _root.Av_Mult_Mc.bta_alltrk3_mc.gotoAndStop(1);
      _root.Av_Mult_Mc.bta_slash_mc.gotoAndStop(1);
   }
}
function fc_mcp_BtaLstInfSet(scrsiz, scrofs, listbar, mode, lstttl, lsttyp, lstbtn, lstno)
{
   var _loc4_;
   var _loc17_;
   var _loc5_;
   var _loc6_ = [0,18,26,35,43,52];
   var _loc8_ = [224,204,196,187,179,170];
   var _loc7_ = [5,24,32,41,49,58];
   _loc4_ = 0;
   while(_loc4_ < 6)
   {
      this.bf_mcp_BtaLst[_loc4_].list_txt.text = lstttl[_loc4_];
      if(mode == _root.S_DRW_DSPBAS_BTA_NOWLST)
      {
         this.bf_mcp_BtaLst[_loc4_].num_txt.text = lstno[_loc4_];
      }
      else
      {
         this.bf_mcp_BtaLst[_loc4_].num_txt.text = "";
      }
      if(lsttyp[_loc4_] == _root.N_AUD_TYP_INF_FOLDER)
      {
         this.bf_mcp_BtafoldIcon[_loc4_].gotoAndStop(2);
         this.bf_mcp_BtaLst[_loc4_].list_txt._x = 30;
         this.bf_mcp_BtaLst[_loc4_].list_txt._width = 198;
         this.bf_mcp_BtaLst[_loc4_].num_txt.text = "";
      }
      else
      {
         this.bf_mcp_BtafoldIcon[_loc4_].gotoAndStop(1);
         if(mode == _root.S_DRW_DSPBAS_BTA_NOWLST)
         {
            _loc5_ = lstno[_loc4_].length;
            if(_loc5_ > 5)
            {
               _loc5_ = 5;
            }
            this.bf_mcp_BtaLst[_loc4_].num_txt._width = _loc6_[_loc5_];
            this.bf_mcp_BtaLst[_loc4_].list_txt._width = _loc8_[_loc5_];
            this.bf_mcp_BtaLst[_loc4_].list_txt._x = _loc7_[_loc5_];
         }
         else
         {
            this.bf_mcp_BtaLst[_loc4_].num_txt._width = _loc6_[0];
            this.bf_mcp_BtaLst[_loc4_].list_txt._width = _loc8_[0];
            this.bf_mcp_BtaLst[_loc4_].list_txt._x = _loc7_[0];
         }
      }
      if(_root.tsw_inp == this.bf_mcp_BtaLst[_loc4_])
      {
         this.bf_mcp_BtaLst[_loc4_].gotoAndStop(_global.nBtnPress);
      }
      else
      {
         switch(Number(lstbtn[_loc4_]))
         {
            case _root.DRW_BTNATR_SEL:
               this.bf_mcp_BtaLst[_loc4_].gotoAndStop(_global.nBtnSelect);
               break;
            case _root.DRW_BTNATR_TDN:
               this.bf_mcp_BtaLst[_loc4_].gotoAndStop(_global.nBtnTdown);
               break;
            case _root.DRW_BTNATR_NML:
            default:
               this.bf_mcp_BtaLst[_loc4_].gotoAndStop(_global.nBtnNormal);
         }
      }
      _loc4_ = _loc4_ + 1;
   }
   if(Number(listbar) == _root.DRW_STSATR_CLR)
   {
      this.ind_listbar_mc._x = 500;
      this.ind_listbase_mc._x = 500;
      return undefined;
   }
   this.ind_listbar_mc._x = 456;
   this.ind_listbase_mc._x = 454;
   this.ind_listbar_mc._height = Number(scrsiz);
   this.ind_listbar_mc._y = Number(scrofs) + 95;
}
function fc_mcp_BtaPlyTtlSet(atr_abm, atr_ttl, atr_art, abm, trk, art)
{
   if(Number(atr_abm) == _root.DRW_STSATR_OFF)
   {
      this.ind_disc_mc.gotoAndStop(2);
   }
   else
   {
      this.ind_disc_mc.gotoAndStop(1);
   }
   if(Number(atr_ttl) == _root.DRW_STSATR_OFF)
   {
      this.ind_track_mc.gotoAndStop(2);
   }
   else
   {
      this.ind_track_mc.gotoAndStop(1);
   }
   if(Number(atr_art) == _root.DRW_STSATR_OFF)
   {
      this.ind_artist_mc.gotoAndStop(2);
   }
   else
   {
      this.ind_artist_mc.gotoAndStop(1);
   }
}
function fc_mcp_BtaConSet(con_sts, con_str)
{
   if(Number(con_sts) == _root.DRW_STSATR_OFF)
   {
      this.connIcon_mc.gotoAndStop(2);
      this.con_text.text = con_str;
   }
   else
   {
      this.connIcon_mc.gotoAndStop(1);
      this.con_text.text = "";
   }
}
var bf_mcp_AllNum14R = new TextFormat();
bf_mcp_AllNum14R.font = "Tahoma";
bf_mcp_AllNum14R.size = 14;
bf_mcp_AllNum14R.bold = false;
bf_mcp_AllNum14R.color = 16777215;
var bf_mcp_AllLstSel = new TextFormat();
bf_mcp_AllLstSel.font = "Tahoma";
bf_mcp_AllLstSel.size = 16;
bf_mcp_AllLstSel.bold = true;
bf_mcp_AllLstSel.align = "left";
bf_mcp_AllLstSel.color = 0;
var bf_mcp_AllLstNml = new TextFormat();
bf_mcp_AllLstNml.font = "Tahoma";
bf_mcp_AllLstNml.size = 16;
bf_mcp_AllLstNml.bold = true;
bf_mcp_AllLstNml.align = "left";
bf_mcp_AllLstNml.color = 16777215;
var bf_mcp_AllLstTdn = new TextFormat();
bf_mcp_AllLstTdn.font = "Tahoma";
bf_mcp_AllLstTdn.size = 16;
bf_mcp_AllLstTdn.bold = true;
bf_mcp_AllLstTdn.align = "left";
bf_mcp_AllLstTdn.color = 1265973;
var bf_mcp_BtaLst = new Array(this.btn_lst0_mc,this.btn_lst1_mc,this.btn_lst2_mc,this.btn_lst3_mc,this.btn_lst4_mc,this.btn_lst5_mc);
var bf_mcp_BtafoldIcon = new Array(this.ind_folder1_mc,this.ind_folder2_mc,this.ind_folder3_mc,this.ind_folder4_mc,this.ind_folder5_mc,this.ind_folder6_mc);
