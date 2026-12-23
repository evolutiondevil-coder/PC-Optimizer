@echo off
rem ------------------------------------------------------------------
rem  PC Optimizer - save log
rem  Collects the logs into one ZIP file on the Desktop.
rem  Works even while the program window is frozen.
rem  Nothing is sent anywhere.
rem ------------------------------------------------------------------
cd /d "%~dp0"
if not exist "%~dp0PCOptimizer.ps1" (
    echo.
    echo  PCOptimizer.ps1 was not found next to this file.
    echo  [Parvo razarhiviray celiya ZIP fayl, sled tova pusni otnovo.]
    echo.
    pause
    exit /b 1
)
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0PCOptimizer.ps1" -SaveLog
if errorlevel 1 pause
