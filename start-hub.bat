@echo off
setlocal EnableExtensions
title Website Test Hub

REM Prefer a neighboring, valid Dnl24x/Desktop Git checkout.
for %%I in ("%~dp0..\Desktop") do set "PROJECT=%%~fI"
call :validate_project
if not errorlevel 1 goto launch

echo.
echo The old project folder is not a valid Dnl24x/Desktop Git checkout.
echo Select the actual repository folder (the one containing .git and index.html).
echo Do not select a ZIP extraction such as CometOS-Desktop-main.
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
if not exist "%PROJECT%\index.html" exit /b 1
git -C "%PROJECT%" rev-parse --show-toplevel >nul 2>nul
if errorlevel 1 exit /b 1
for /f "delims=" %%R in ('git -C "%PROJECT%" remote get-url origin 2^>nul') do set "REMOTE=%%R"
if not defined REMOTE exit /b 1
echo "%REMOTE%" | findstr /i /r /c:"github.com[:/]Dnl24x/Desktop\(.git\)\?$" >nul
if errorlevel 1 exit /b 1
for /f "delims=" %%B in ('git -C "%PROJECT%" branch --show-current 2^>nul') do set "PROJECT_BRANCH=%%B"
if /i not "%PROJECT_BRANCH%"=="main" exit /b 1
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
