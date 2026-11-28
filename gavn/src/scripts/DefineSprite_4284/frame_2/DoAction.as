function fc_mcp_SoundEQ1ChgCol(col)
{
   this.bnt_EQ1_mc.gotoAndStop(col);
}
function fc_mcp_SoundEQ2ChgCol(col)
{
   this.bnt_EQ2_mc.gotoAndStop(col);
}
function fc_mcp_SoundEQ3ChgCol(col)
{
   this.bnt_EQ3_mc.gotoAndStop(col);
}
function fc_mcp_SoundEQ4ChgCol(col)
{
   this.bnt_EQ4_mc.gotoAndStop(col);
}
function fc_mcp_SoundEQ5ChgCol(col)
{
   this.bnt_EQ5_mc.gotoAndStop(col);
}
function fc_mcp_SoundFlatChgCol(col)
{
   this.bnt_flat_mc.gotoAndStop(col);
}
function fc_mcp_SoundSs63ChgCol(col)
{
   this.btn_ss63_mc.gotoAndStop(col);
}
function fc_mcp_SoundSs125ChgCol(col)
{
   this.btn_ss125_mc.gotoAndStop(col);
}
function fc_mcp_SoundSs250ChgCol(col)
{
   this.btn_ss250_mc.gotoAndStop(col);
}
function fc_mcp_SoundSs500ChgCol(col)
{
   this.btn_ss500_mc.gotoAndStop(col);
}
function fc_mcp_SoundSs1kChgCol(col)
{
   this.btn_ss1k_mc.gotoAndStop(col);
}
function fc_mcp_SoundSs4kChgCol(col)
{
   this.btn_ss4k_mc.gotoAndStop(col);
}
function fc_mcp_SoundSs12kChgCol(col)
{
   this.btn_ss12k_mc.gotoAndStop(col);
}
function fc_mcp_SoundLevelUChgCol(col)
{
   this.bnt_levelU_mc.gotoAndStop(col);
}
function fc_mcp_SoundLevelDChgCol(col)
{
   this.bnt_levelD_mc.gotoAndStop(col);
}
function fc_mcp_EqBandChgDsp(EqBand0_str, EqBand1_str, EqBand2_str, EqBand3_str, EqBand4_str, EqBand5_str, EqBand6_str)
{
   this.EQ63_mc.gotoAndStop(Number(EqBand0_str));
   this.EQ125_mc.gotoAndStop(Number(EqBand1_str));
   this.EQ250_mc.gotoAndStop(Number(EqBand2_str));
   this.EQ500_mc.gotoAndStop(Number(EqBand3_str));
   this.EQ1k_mc.gotoAndStop(Number(EqBand4_str));
   this.EQ4k_mc.gotoAndStop(Number(EqBand5_str));
   this.EQ12k_mc.gotoAndStop(Number(EqBand6_str));
}
stop();
