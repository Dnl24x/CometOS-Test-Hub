@echo off
setlocal
REM CometOS project folder on this PC
set "PROJECT=C:\Users\vmiha\Downloads\TEST HUB AND COMETOS DESKTOP\CometOS-Desktop-main"
python "%~dp0server.py" "%PROJECT%"
if errorlevel 1 (
  echo.
  echo Could not start the hub. Check that Python is installed and PROJECT points to your CometOS folder.
  pause
)
