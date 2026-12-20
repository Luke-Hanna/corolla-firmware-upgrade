// ============================================================================
//  Start
// ============================================================================

// The stock movie announces its version first thing; the native side may use
// it to know the movie is running, so send the same.
MFExt.command("SWF Version Start");
MFExt.command("XX.0300 11/03/10 0:00");
MFExt.command("SWF Version End");

R_build_shell();
N_load();
R_show("MUSIC");
E_start();

var T_lastSecond = 0;
setInterval(function ()
{
   U_flash_tick();
   Q_tick();
   W_tick();
   AG_tick();
   var now = getTimer();
   if (now - T_lastSecond >= 1000)    // ages (data freshness, volume OSD) change with time
   {
      T_lastSecond = now;
      S.dirty = true;
   }
   if (S.dirty) R_update();
}, 100);

