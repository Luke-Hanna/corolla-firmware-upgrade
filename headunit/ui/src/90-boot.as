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

// Start-up splash with the firmware version: 3 s, then a short fade. Gone at
// once if a full-screen page (reverse camera, update, caution) needs the screen.
var BOOT = _root.createEmptyMovieClip("boot", 60);
U_vgrad(BOOT, 0, 0, W, H, C_BG2, C_BG);
U_circle(BOOT, W / 2, 84, 34, C_ACC_D);
U_icon(BOOT, "nav", W / 2, 84, 16, C_ACC, C_ACC_D);
U_text(BOOT, "name", 0, 128, W, 40, "SOEKUL", 30, C_TXT, true, "center");
U_text(BOOT, "ver", 0, 170, W, 26, "version " + SOEKUL_RELEASE, 17, C_ACC, true, "center");
U_text(BOOT, "sub", 0, 198, W, 20, "program " + SOEKUL_PROGRAM + "   \u00b7   " + SOEKUL_DATE, 11, C_DIM, false, "center");
var BOOT_at = getTimer();
function BOOT_tick()
{
   if (BOOT == undefined) return;
   var age = getTimer() - BOOT_at;
   if (R.takeover != "" || age > 3400)
   {
      BOOT.removeMovieClip();
      BOOT = undefined;
      return;
   }
   if (age > 3000) BOOT._alpha = Math.round(100 * (3400 - age) / 400);
}

var T_lastSecond = 0;
setInterval(function ()
{
   U_flash_tick();
   Q_tick();
   W_tick();
   AG_tick();
   BOOT_tick();
   RD_tick();
   NS_tick();
   var now = getTimer();
   if (now - T_lastSecond >= 1000)    // ages (data freshness, volume OSD) change with time
   {
      T_lastSecond = now;
      S.dirty = true;
   }
   if (S.dirty) R_update();
}, 100);

