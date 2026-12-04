@echo off
setlocal
set TASK=PetitPlanetFPSUnlocker
schtasks /Query /TN "%TASK%" >nul 2>&1
if errorlevel 1 (
  echo 首次使用：安装免 UAC 启动任务（只会弹一次 UAC）...
  powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0install-task.ps1"
)
schtasks /Run /TN "%TASK%" >nul 2>&1
if errorlevel 1 (
  echo 启动失败，请确认已安装任务，或直接运行 PetitPlanetFPS.exe（会弹 UAC）。
  pause
)
