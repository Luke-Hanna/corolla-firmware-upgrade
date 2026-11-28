@echo off
setlocal
cd /d "%~dp0"
if not exist "%~dp0sim_menus.swf" (
  echo sim_menus.swf not found next to this file.
  pause
  exit /b 1
)
if exist "%~dp0flashplayer_win.exe" (
  start "" "%~dp0flashplayer_win.exe" "%~dp0sim_menus.swf"
  exit /b 0
)
if exist "%~dp0ruffle_win\ruffle.exe" (
  start "" "%~dp0ruffle_win\ruffle.exe" "%~dp0sim_menus.swf" --width 480 --height 272
  exit /b 0
)
echo Neither flashplayer_win.exe nor ruffle_win\ruffle.exe found.
pause
