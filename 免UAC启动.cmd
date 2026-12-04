@echo off
setlocal
set TASK=PetitPlanetFPSUnlocker
schtasks /Query /TN "%TASK%" >nul 2>&1
if errorlevel 1 (
  echo First run: installing no-UAC scheduled task ^(one admin prompt^)...
  powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0install-task.ps1"
)
schtasks /Run /TN "%TASK%" >nul 2>&1
if errorlevel 1 (
  echo Failed to start. Run PetitPlanetFPS.exe directly instead.
  pause
)
