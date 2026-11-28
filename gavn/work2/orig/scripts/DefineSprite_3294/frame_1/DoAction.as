function SelectAllMode(Mode)
{
   switch(Mode)
   {
      case 1:
         this.gotoAndStop("XM_TOP");
         return;
      case 2:
         this.gotoAndStop("XM_RADIO");
         return;
      case 3:
         this.gotoAndStop("XM_TEXT");
         return;
      case 4:
         this.gotoAndStop("XM_PRESET");
         return;
      case 5:
         this.gotoAndStop("XM_CHANNEL");
         return;
      case 6:
         this.gotoAndStop("XM_DIRECT");
         return;
      case 7:
         this.gotoAndStop("XM_CATEGORY");
         return;
      case 8:
         this.gotoAndStop("XM_CATE_BIG");
         return;
      default:
         return;
   }
}
