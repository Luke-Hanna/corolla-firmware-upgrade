stop();
switch(nCurrentMode)
{
   case N_MODE_IPF:
      fc_com_FdsIpvSetHdlr();
      fc_com_FdsIpvUpdSts();
      break;
   case N_MODE_USF:
      fc_com_FdsUsvSetHdlr();
      fc_com_FdsUsvUpdSts();
      break;
   case N_MODE_VTF:
      fc_com_FdsVtrSetHdlr();
      fc_com_FdsVtrUpdSts();
}
