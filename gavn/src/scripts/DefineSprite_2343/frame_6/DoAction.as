function apiTDown()
{
   this.btn_cd_TrackU_mc.gotoAndStop(_global.nBtnTdown);
   this.btn_cd_TrackD_mc.gotoAndStop(_global.nBtnTdown);
}
function apiTUp()
{
   this.btn_cd_TrackU_mc.gotoAndStop(_global.nBtnNormal);
   this.btn_cd_TrackD_mc.gotoAndStop(_global.nBtnNormal);
}
function fc_mcp_CdTrackUpChgCol(col)
{
   this.btn_cd_TrackU_mc.gotoAndStop(col);
}
function fc_mcp_CdTrackDnChgCol(col)
{
   this.btn_cd_TrackD_mc.gotoAndStop(col);
}
function fc_mcp_CdpTrkNumSet(sts, trkNo, allTrkNum)
{
   if(sts == _root.N_STS_CD_CSTS_PLAY || sts == _root.N_STS_CD_CSTS_FAST)
   {
      this.cd_trackNum.text = trkNo;
      this.cd_all_trackNum.text = allTrkNum;
      this.cd_slash.gotoAndStop(2);
   }
   else
   {
      this.cd_trackNum.text = "";
      this.cd_all_trackNum.text = "";
      this.cd_slash.gotoAndStop(1);
   }
}
function fc_mcp_CdpPlyTimSet(sts, min, sec, flg)
{
   if(sts == _root.N_STS_CD_CSTS_PLAY || sts == _root.N_STS_CD_CSTS_FAST)
   {
      this.cd_plymin_text.text = min;
      this.cd_plysec_text.text = sec;
      this.cd_plymin_mc.gotoAndStop(2);
      this.cd_plysec_mc.gotoAndStop(2);
   }
   else
   {
      this.cd_plymin_text.text = "";
      this.cd_plysec_text.text = "";
      this.cd_plymin_mc.gotoAndStop(1);
      this.cd_plysec_mc.gotoAndStop(1);
   }
}
stop();
var bf_mcp_CdMltNum14BR = new TextFormat();
bf_mcp_CdMltNum14BR.font = "Tahoma";
bf_mcp_CdMltNum14BR.size = 14;
bf_mcp_CdMltNum14BR.bold = true;
bf_mcp_CdMltNum14BR.align = "right";
bf_mcp_CdMltNum14BR.color = 16777215;
var bf_mcp_CdMltNum14BL = new TextFormat();
bf_mcp_CdMltNum14BL.font = "Tahoma";
bf_mcp_CdMltNum14BL.size = 14;
bf_mcp_CdMltNum14BL.bold = true;
bf_mcp_CdMltNum14BL.align = "left";
bf_mcp_CdMltNum14BL.color = 16777215;
var bf_mcp_CdMltNum16BR = new TextFormat();
bf_mcp_CdMltNum16BR.font = "Tahoma";
bf_mcp_CdMltNum16BR.size = 16;
bf_mcp_CdMltNum16BR.bold = true;
bf_mcp_CdMltNum16BR.align = "right";
bf_mcp_CdMltNum16BR.color = 16777215;
