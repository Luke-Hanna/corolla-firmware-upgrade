function fc_mcp_Mp3TrkNumSet(sts, trkNo, allTrkNum)
{
   if(sts != _root.N_STS_CD_CSTS_PLAY && sts != _root.N_STS_CD_CSTS_FAST)
   {
      this.mp3_fileno.text = "";
      this.mp3_filesum.text = "";
      this.mp3_slash_mc.gotoAndStop(1);
      bf_mcp_mp3MltNum14B.align = "right";
      return undefined;
   }
   this.mp3_fileno.text = trkNo;
   bf_mcp_mp3MltNum14B.align = "right";
   this.mp3_filesum.text = allTrkNum;
   bf_mcp_mp3MltNum14B.align = "right";
   this.mp3_slash_mc.gotoAndStop(2);
}
function fc_mcp_Mp3PlyTimSet(sts, hour, min, sec)
{
   if(sts != _root.N_STS_CD_CSTS_PLAY && sts != _root.N_STS_CD_CSTS_FAST)
   {
      this.mp3_playhour.text = "";
      this.mp3_playmin.text = "";
      this.mp3_playsec.text = "";
      this.mp3_hour_mc.gotoAndStop(1);
      this.mp3_min_mc.gotoAndStop(1);
      this.mp3_sec_mc.gotoAndStop(1);
      bf_mcp_mp3MltNum16B.align = "right";
      return undefined;
   }
   this.mp3_playhour.text = hour;
   bf_mcp_mp3MltNum16B.align = "right";
   this.mp3_playmin.text = min;
   this.mp3_playsec.text = sec;
   this.mp3_hour_mc.gotoAndStop(2);
   this.mp3_min_mc.gotoAndStop(2);
   this.mp3_sec_mc.gotoAndStop(2);
}
function fc_mcp_apiTDown()
{
   this.btn_mp3_trkdn_mc.gotoAndStop(_global.nBtnTdown);
   this.btn_mp3_trkup_mc.gotoAndStop(_global.nBtnTdown);
   this.btn_mp3_flddn_mc.gotoAndStop(_global.nBtnTdown);
   this.btn_mp3_fldup_mc.gotoAndStop(_global.nBtnTdown);
}
function fc_mcp_apiTUp()
{
   this.btn_mp3_trkdn_mc.gotoAndStop(_global.nBtnNormal);
   this.btn_mp3_trkup_mc.gotoAndStop(_global.nBtnNormal);
   this.btn_mp3_flddn_mc.gotoAndStop(_global.nBtnNormal);
   this.btn_mp3_fldup_mc.gotoAndStop(_global.nBtnNormal);
}
function fc_mcp_Mp3TrkDnChgCol(col)
{
   this.btn_mp3_trkdn_mc.gotoAndStop(col);
}
function fc_mcp_Mp3TrkUpChgCol(col)
{
   this.btn_mp3_trkup_mc.gotoAndStop(col);
}
function fc_mcp_Mp3FldDnChgCol(col)
{
   this.btn_mp3_flddn_mc.gotoAndStop(col);
}
function fc_mcp_Mp3FldUpChgCol(col)
{
   this.btn_mp3_fldup_mc.gotoAndStop(col);
}
var bf_mcp_mp3MltTxt12BL = new TextFormat();
bf_mcp_mp3MltTxt12BL.font = "Tahoma";
bf_mcp_mp3MltTxt12BL.size = 12;
bf_mcp_mp3MltTxt12BL.bold = true;
bf_mcp_mp3MltTxt12BL.align = "left";
bf_mcp_mp3MltTxt12BL.color = 16777215;
var bf_mcp_mp3MltNum14B = new TextFormat();
bf_mcp_mp3MltNum14B.font = "Tahoma";
bf_mcp_mp3MltNum14B.size = 12;
bf_mcp_mp3MltNum14B.bold = true;
bf_mcp_mp3MltNum14B.color = 16777215;
var bf_mcp_mp3MltNum16B = new TextFormat();
bf_mcp_mp3MltNum16B.font = "Tahoma";
bf_mcp_mp3MltNum16B.size = 12;
bf_mcp_mp3MltNum16B.bold = true;
bf_mcp_mp3MltNum16B.align = "left";
bf_mcp_mp3MltNum16B.color = 16777215;
stop();
bf_mcp_mp3MltNum14B.align = "right";
bf_mcp_mp3MltNum14B.align = "right";
bf_mcp_mp3MltNum16B.align = "right";
bf_mcp_mp3MltNum16B.align = "right";
bf_mcp_mp3MltNum16B.align = "right";
