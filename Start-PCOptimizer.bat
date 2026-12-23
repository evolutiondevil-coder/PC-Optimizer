@echo off
rem ------------------------------------------------------------------
rem  PC Optimizer launcher
rem  Starts PCOptimizer.ps1 - the script asks for administrator
rem  rights (UAC) by itself.
rem ------------------------------------------------------------------
cd /d "%~dp0"
if not exist "%~dp0PCOptimizer.ps1" (
    echo.
    echo  PCOptimizer.ps1 was not found next to this file.
    echo  Extract the whole ZIP archive first, then run this file again.
    echo  [Parvo razarhiviray celiya ZIP fayl, sled tova pusni otnovo.]
    echo.
    pause
    exit /b 1
)
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0PCOptimizer.ps1" %*
if errorlevel 1 pause
