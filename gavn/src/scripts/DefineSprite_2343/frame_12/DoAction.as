function fc_mcp_TrkUpBtnChgCol(col)
{
   this.btn_ipodTrkUp_mc.gotoAndStop(col);
}
function fc_mcp_ShuffleBtnChgCol(col)
{
   this.btn_shufflesongs_mc.gotoAndStop(col);
}
function fc_mcp_TrkDnBtnChgCol(col)
{
   this.btn_ipodTrkDn_mc.gotoAndStop(col);
}
function fc_mcp_PauseBtnChgCol(col)
{
   this.btn_pause_mc.gotoAndStop(col);
}
function fc_mcp_PlayBtnChgCol(col)
{
   this.btn_play_mc.gotoAndStop(col);
}
function fc_mcp_IpdPlyTimSet(hour_str, min_str, sec_str)
{
   this.hour_text.text = hour_str;
   this.min_text.text = min_str;
   this.sec_text.text = sec_str;
}
function fc_mcp_IpdTrkNumSet(trackNo_str, totalNo_str)
{
   this.trackNo_text.text = trackNo_str;
   this.totalNo_text.text = totalNo_str;
}
var text16BLFnt = new TextFormat();
text16BLFnt.bold = true;
text16BLFnt.font = "Tahoma";
text14BLFnt.color = 16777215;
text16BLFnt.size = 16;
text16BLFnt.align = "Left";
var text14BLFnt = new TextFormat();
text14BLFnt.bold = false;
text14BLFnt.font = "Tahoma";
text14BLFnt.color = 16777215;
text14BLFnt.size = 14;
text14BLFnt.align = "left";
