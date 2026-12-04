@echo off
setlocal
set "DIR=%~dp0"
set "DIR=%DIR:~0,-1%"
set "EXE=%DIR%\PetitPlanetFPS.exe"
set "ICO=%DIR%\icon.ico"
set "TASK=PetitPlanetFPSUnlocker"

if not exist "%EXE%" (
  echo PetitPlanetFPS.exe not found.
  pause
  exit /b 1
)

rem ---- 1) self-elevate ----
net session >nul 2>&1
if errorlevel 1 (
  echo Requesting administrator...
  powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
  exit /b
)

rem ---- 2) register scheduled task ----
schtasks /Create /TN "%TASK%" /TR "\"%EXE%\"" /SC ONCE /ST 00:00 /RL HIGHEST /IT /F >nul 2>&1
if errorlevel 1 (
  echo [WARN] Failed to register scheduled task.
) else (
  echo [OK] Scheduled task registered.
)

rem ---- 3) create desktop shortcut (inline PowerShell, no extra script file) ----
powershell -NoProfile -ExecutionPolicy Bypass -Command "$d=[Environment]::GetFolderPath('Desktop'); $p=Join-Path $d 'Petit Planet FPS.lnk'; $ws=New-Object -ComObject WScript.Shell; $sc=$ws.CreateShortcut($p); $sc.TargetPath=$env:WINDIR+'\System32\schtasks.exe'; $sc.Arguments='/run /tn '+[char]34+'%TASK%'+[char]34; $sc.WorkingDirectory='%DIR%'; $sc.IconLocation='%ICO%,0'; $sc.WindowStyle=7; $sc.Description='Petit Planet FPS Unlocker'; $sc.Save()"
if errorlevel 1 (
  echo [WARN] Failed to create desktop shortcut.
) else (
  echo [OK] Desktop shortcut created.
)

rem ---- 4) start once ----
schtasks /Run /TN "%TASK%" >nul 2>&1
echo.
echo Done. Use the desktop shortcut from now on.
pause
