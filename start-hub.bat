@echo off
setlocal EnableExtensions
title Website Test Hub

REM Prefer a neighboring, valid Dnl24x/Desktop Git checkout.
for %%I in ("%~dp0..\Desktop") do set "PROJECT=%%~fI"
call :validate_project
if not errorlevel 1 goto launch

echo.
echo The neighboring folder does not look like a Desktop project folder.
echo Select your local Wippix Desktop project folder (the one containing index.html).
echo The Hub always downloads updates from Dnl24x/Desktop; this folder is only the local target.
echo.

:choose_project
set "PROJECT="
for /f "usebackq delims=" %%P in (`powershell -NoProfile -STA -Command "Add-Type -AssemblyName System.Windows.Forms; $d=New-Object System.Windows.Forms.FolderBrowserDialog; $d.Description='Select the local Dnl24x/Desktop Git repository folder (contains index.html and .git)'; $d.ShowNewFolderButton=$false; if($d.ShowDialog() -eq 'OK'){[Console]::Write($d.SelectedPath)}"`) do set "PROJECT=%%P"
if not defined PROJECT (
  echo No folder selected. Website Test Hub was not started.
  pause
  exit /b 1
)
call :validate_project
if errorlevel 1 (
  echo.
  echo That folder is not the Dnl24x/Desktop Git repository on the main branch.
  echo Please select the actual Git checkout, not a downloaded ZIP folder.
  goto choose_project
)
goto launch

:validate_project
REM The Hub's GitHub source is fixed to Dnl24x/Desktop in server.py.
REM Accept the chosen local Desktop folder regardless of its folder name,
REM remote URL format, branch name, or detached/worktree state.
if not exist "%PROJECT%\index.html" exit /b 1
exit /b 0

:launch
echo.
echo Starting Website Test Hub with:
echo %PROJECT%
python "%~dp0server.py" "%PROJECT%"
if errorlevel 1 (
  echo.
  echo Could not start the hub. Check that Python and Git are installed.
  pause
)
