@echo off
chcp 65001 >nul
title OpenHuman Portable

:: Resolve USB drive root (where this .bat lives)
set "OH_ROOT=%~dp0"

:: Redirect all user data to USB drive
set "OPENHUMAN_WORKSPACE=%OH_ROOT%data"

:: Ensure data directory exists
if not exist "%OH_ROOT%data" mkdir "%OH_ROOT%data"

:: Optional: set log level
:: set OPENHUMAN_VERBOSE=1

echo.
echo   OpenHuman Portable
echo   Data: %OPENHUMAN_WORKSPACE%
echo.

:: Launch
start "" "%OH_ROOT%bin\OpenHuman.exe"

:: Wait briefly for splash, then exit
timeout /t 2 >nul
exit
