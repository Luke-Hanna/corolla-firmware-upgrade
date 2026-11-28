function fc_mcp_Mp3SetCloseChgCol(col)
{
   this.btn_close_mc.gotoAndStop(col);
}
function fc_mcp_Mp3SetRptFldChgCol(col)
{
   this.btn_rpt_folder.gotoAndStop(col);
   if(this.btn_rpt_folder._currentframe == _global.nBtnSelect)
   {
      this.btn_rpt_folder.btn_text.textColor = 0;
   }
   else
   {
      this.btn_rpt_folder.btn_text.textColor = 4294967295;
   }
}
function fc_mcp_Mp3SetRptSngChgCol(col)
{
   this.btn_rpt_song.gotoAndStop(col);
   if(this.btn_rpt_song._currentframe == _global.nBtnSelect)
   {
      this.btn_rpt_song.btn_text.textColor = 0;
   }
   else
   {
      this.btn_rpt_song.btn_text.textColor = 4294967295;
   }
}
function fc_mcp_Mp3SetRptOffChgCol(col)
{
   this.btn_rpt_off.gotoAndStop(col);
   if(this.btn_rpt_off._currentframe == _global.nBtnSelect)
   {
      this.btn_rpt_off.btn_text.textColor = 0;
   }
   else
   {
      this.btn_rpt_off.btn_text.textColor = 4294967295;
   }
}
function fc_mcp_Mp3SetRandMedChgCol(col)
{
   this.btn_rand_media.gotoAndStop(col);
   if(this.btn_rand_media._currentframe == _global.nBtnSelect)
   {
      this.btn_rand_media.btn_text.textColor = 0;
   }
   else
   {
      this.btn_rand_media.btn_text.textColor = 4294967295;
   }
}
function fc_mcp_Mp3SetRandFldChgCol(col)
{
   this.btn_rand_folder.gotoAndStop(col);
   if(this.btn_rand_folder._currentframe == _global.nBtnSelect)
   {
      this.btn_rand_folder.btn_text.textColor = 0;
   }
   else
   {
      this.btn_rand_folder.btn_text.textColor = 4294967295;
   }
}
function fc_mcp_Mp3SetRandOffChgCol(col)
{
   this.btn_rand_off.gotoAndStop(col);
   if(this.btn_rand_folder._currentframe == _global.nBtnSelect)
   {
      this.btn_rand_off.btn_text.textColor = 0;
   }
   else
   {
      this.btn_rand_off.btn_text.textColor = 4294967295;
   }
}
var bf_mcp_Mp3SetTxt18BL = new TextFormat();
bf_mcp_Mp3SetTxt18BL.font = "Tahoma";
bf_mcp_Mp3SetTxt18BL.size = 18;
bf_mcp_Mp3SetTxt18BL.bold = true;
bf_mcp_Mp3SetTxt18BL.align = "left";
bf_mcp_Mp3SetTxt18BL.color = 16777215;
var bf_mcp_Mp3SetTxt14BL = new TextFormat();
bf_mcp_Mp3SetTxt14BL.font = "Tahoma";
bf_mcp_Mp3SetTxt14BL.size = 14;
bf_mcp_Mp3SetTxt14BL.bold = true;
bf_mcp_Mp3SetTxt14BL.align = "left";
bf_mcp_Mp3SetTxt14BL.color = 16777215;
var bf_mcp_Mp3SetBtn14BC = new TextFormat();
bf_mcp_Mp3SetBtn14BC.font = "Tahoma";
bf_mcp_Mp3SetBtn14BC.size = 14;
bf_mcp_Mp3SetBtn14BC.bold = true;
bf_mcp_Mp3SetBtn14BC.align = "center";
bf_mcp_Mp3SetBtn14BC.color = 16777215;
if(Number(rpt_str) == _root.N_MP3_RPTOFF)
{
   _root.Mp3_Setting_Mc.btn_rpt_off.gotoAndStop(_global.nBtnSelect);
   _root.Mp3_Setting_Mc.btn_rpt_off.btn_text.textColor = 0;
}
else
{
   _root.Mp3_Setting_Mc.btn_rpt_off.gotoAndStop(_global.nBtnNormal);
   _root.Mp3_Setting_Mc.btn_rpt_off.btn_text.textColor = 4294967295;
}
if(Number(rpt_str) == _root.N_MP3_RPTSNG)
{
   _root.Mp3_Setting_Mc.btn_rpt_song.gotoAndStop(_global.nBtnSelect);
   _root.Mp3_Setting_Mc.btn_rpt_song.btn_text.textColor = 0;
}
else
{
   _root.Mp3_Setting_Mc.btn_rpt_song.gotoAndStop(_global.nBtnNormal);
   _root.Mp3_Setting_Mc.btn_rpt_song.btn_text.textColor = 4294967295;
}
if(Number(rpt_str) == _root.N_MP3_RPTFLD)
{
   _root.Mp3_Setting_Mc.btn_rpt_folder.gotoAndStop(_global.nBtnSelect);
   _root.Mp3_Setting_Mc.btn_rpt_folder.btn_text.textColor = 0;
}
else
{
   _root.Mp3_Setting_Mc.btn_rpt_folder.gotoAndStop(_global.nBtnNormal);
   _root.Mp3_Setting_Mc.btn_rpt_folder.btn_text.textColor = 4294967295;
}
if(Number(rand_str) == _root.N_MP3_RANDOFF)
{
   _root.Mp3_Setting_Mc.btn_rand_off.gotoAndStop(_global.nBtnSelect);
   _root.Mp3_Setting_Mc.btn_rand_off.btn_text.textColor = 0;
}
else
{
   _root.Mp3_Setting_Mc.btn_rand_off.gotoAndStop(_global.nBtnNormal);
   _root.Mp3_Setting_Mc.btn_rand_off.btn_text.textColor = 4294967295;
}
if(Number(rand_str) == _root.N_MP3_RANDFLD)
{
   _root.Mp3_Setting_Mc.btn_rand_folder.gotoAndStop(_global.nBtnSelect);
   _root.Mp3_Setting_Mc.btn_rand_folder.btn_text.textColor = 0;
}
else
{
   _root.Mp3_Setting_Mc.btn_rand_folder.gotoAndStop(_global.nBtnNormal);
   _root.Mp3_Setting_Mc.btn_rand_folder.btn_text.textColor = 4294967295;
}
if(Number(rand_str) == _root.N_MP3_RANDMED)
{
   _root.Mp3_Setting_Mc.btn_rand_media.gotoAndStop(_global.nBtnSelect);
   _root.Mp3_Setting_Mc.btn_rand_media.btn_text.textColor = 0;
}
else
{
   _root.Mp3_Setting_Mc.btn_rand_media.gotoAndStop(_global.nBtnNormal);
   _root.Mp3_Setting_Mc.btn_rand_media.btn_text.textColor = 4294967295;
}
