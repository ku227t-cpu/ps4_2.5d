@echo off
setlocal
cd /d "%~dp0"
if not exist "Builds\PSIV25D_complete\PSIV25D.exe" (
  echo Build missing. See README.md for build instructions.
  pause
  exit /b 1
)
if not exist "Logs" mkdir "Logs"
start "" "%~dp0Builds\PSIV25D_complete\PSIV25D.exe" -force-d3d11 -screen-width 1600 -screen-height 900 -screen-fullscreen 0 -logFile "%~dp0Logs\interactive_player.log"
