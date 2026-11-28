function AcSourceBtnAllClear(page)
{
   var _loc2_ = 0;
   while(_loc2_ <= AvSourceBlockNum)
   {
      if(_root.AvSource[_loc2_] != null)
      {
         _root.AvSource[_loc2_].removeMovieClip();
      }
      _loc2_ = _loc2_ + 1;
   }
}
function BtnSoundChgCol(col)
{
}
var AvSourceBlockNum = 5;
var AvSource_Position_Y = new Array(AvSourceBlockNum);
AvSource_Position_Y[0] = 0;
AvSource_Position_Y[1] = 39;
AvSource_Position_Y[2] = 78;
AvSource_Position_Y[3] = 117;
AvSource_Position_Y[4] = 156;
var isFlag = false;
var bf_mcp_MltComBtn14BC = new TextFormat();
bf_mcp_MltComBtn14BC.font = "Tahoma";
bf_mcp_MltComBtn14BC.size = 14;
bf_mcp_MltComBtn14BC.bold = true;
bf_mcp_MltComBtn14BC.align = "center";
bf_mcp_MltComBtn14BC.color = 16777215;
