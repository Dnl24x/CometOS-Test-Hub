@echo off
setlocal
REM CHANGE THIS to the folder that contains CometOS index.html
set "PROJECT=C:\Users\YOURNAME\Downloads\CometOS-Desktop\CometOS-Desktop-main"
py "%~dp0server.py" "%PROJECT%"
if errorlevel 1 (
  echo.
  echo Could not start the hub. Check that Python is installed and PROJECT points to your CometOS folder.
  pause
)
