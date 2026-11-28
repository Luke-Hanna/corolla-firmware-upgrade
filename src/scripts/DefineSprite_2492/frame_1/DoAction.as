function fc_mcp_Mp3RptRandStsSet(rpt_sts, rand_sts)
{
   switch(rpt_sts)
   {
      case _root.N_MP3_RPTSNG:
         _root.Mp3_All_Mc.ind_rpt_mc.gotoAndStop(2);
         break;
      case _root.N_MP3_RPTFLD:
         _root.Mp3_All_Mc.ind_rpt_mc.gotoAndStop(4);
         break;
      case _root.N_MP3_RPTOFF:
      default:
         _root.Mp3_All_Mc.ind_rpt_mc.gotoAndStop(1);
   }
   switch(rand_sts)
   {
      case _root.N_MP3_RANDFLD:
         _root.Mp3_All_Mc.ind_rand_mc.gotoAndStop(4);
         return;
      case _root.N_MP3_RANDMED:
         _root.Mp3_All_Mc.ind_rand_mc.gotoAndStop(2);
         return;
      case _root.N_MP3_RANDOFF:
      default:
         _root.Mp3_All_Mc.ind_rand_mc.gotoAndStop(1);
         return;
   }
}
function fc_mcp_Mp3FileFolderNameStsSet(sts, filename, foldername)
{
   if(sts == _root.N_STS_CD_CSTS_PLAY || sts == _root.N_STS_CD_CSTS_FAST)
   {
      if(filename == "0")
      {
         _root.Mp3_All_Mc.mp3_file.text = "";
      }
      else
      {
         _root.Mp3_All_Mc.mp3_file.text = filename;
      }
   }
   else
   {
      _root.Mp3_All_Mc.mp3_file.text = "";
   }
   if(foldername == "0")
   {
      _root.Mp3_All_Mc.mp3_folder.text = "";
   }
   else
   {
      _root.Mp3_All_Mc.mp3_folder.text = foldername;
   }
}
function fc_mcp_Mp3SetLstTtl(ttl_ary, trk_ary)
{
   var _loc3_;
   _loc3_ = 0;
   while(_loc3_ < 6)
   {
      if(trk_ary[_loc3_] == _root.N_MP3_DBM_FOLDER)
      {
         this.bf_mcp_Mp3Lst[_loc3_].list_txt.text = ttl_ary[_loc3_];
         this.bf_mcp_Mp3Folder[_loc3_].gotoAndStop(2);
         this.bf_mcp_Mp3Lst[_loc3_].tdn = OFF;
      }
      else if(trk_ary[_loc3_] == _root.N_MP3_DBM_FILE)
      {
         this.bf_mcp_Mp3Lst[_loc3_].list_txt.text = ttl_ary[_loc3_];
         this.bf_mcp_Mp3Lst[_loc3_].list_txt._x = 5;
         this.bf_mcp_Mp3Folder[_loc3_].gotoAndStop(1);
         this.bf_mcp_Mp3Lst[_loc3_].tdn = OFF;
      }
      _loc3_ = _loc3_ + 1;
   }
}
function fc_mcp_Mp3SetLstBar(listcnt, listpos)
{
   var _loc2_ = new Object();
   _loc2_ = _root.fc_com_GetScrBarInf(_root.DRW_ESBR_L6,listcnt,listpos);
   _root.Mp3_All_Mc.ind_scrlbar_mc.gotoAndStop(2);
   _root.Mp3_All_Mc.ind_scrlbar_mc._height = _loc2_.siz;
   _root.Mp3_All_Mc.ind_scrlbar_mc._y = _loc2_.ofs + 95;
}
var bf_mcp_Mp3Lst = new Array(this.btn_lst0_mc,this.btn_lst1_mc,this.btn_lst2_mc,this.btn_lst3_mc,this.btn_lst4_mc,this.btn_lst5_mc);
var bf_mcp_Mp3Folder = new Array(this.ind_floder0,this.ind_floder1,this.ind_floder2,this.ind_floder3,this.ind_floder4,this.ind_floder5);
var bf_mcp_mp3AllTxt16BL = new TextFormat();
bf_mcp_mp3AllTxt16BL.font = "Tahoma";
bf_mcp_mp3AllTxt16BL.size = 16;
bf_mcp_mp3AllTxt16BL.bold = true;
bf_mcp_mp3AllTxt16BL.align = "left";
bf_mcp_mp3AllTxt16BL.color = 16777215;
