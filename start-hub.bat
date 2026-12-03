@echo off
setlocal
REM Prefer a Desktop checkout beside this hub; ask for the right folder otherwise.
for %%I in ("%~dp0..\Desktop") do set "PROJECT=%%~fI"
if exist "%PROJECT%\index.html" goto launch
set "PROJECT="
echo Paste the folder that contains the Wippix Desktop index.html file.
set /p "PROJECT=Desktop project folder (without surrounding quotes): "
for %%I in ("%PROJECT%") do set "PROJECT=%%~fI"
if not exist "%PROJECT%\index.html" (
  echo The selected folder does not contain index.html.
  pause
  exit /b 1
)
:launch
python "%~dp0server.py" "%PROJECT%"
if errorlevel 1 (
  echo.
  echo Could not start the hub. Check that Python is installed and the Desktop folder is available.
  pause
)
