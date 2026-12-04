@echo off
setlocal
set "EXE=%~dp0PetitPlanetFPS.exe"
set "DIR=%~dp0"
set "ICO=%~dp0PetitPlanetFPS.exe"
if not exist "%EXE%" (
  echo PetitPlanetFPS.exe not found next to this script.
  pause
  exit /b 1
)
powershell -NoProfile -ExecutionPolicy Bypass -Command "$d=[Environment]::GetFolderPath('Desktop'); $p=Join-Path $d 'Petit Planet FPS.lnk'; $ws=New-Object -ComObject WScript.Shell; $sc=$ws.CreateShortcut($p); $sc.TargetPath='%EXE%'; $sc.Arguments=''; $sc.WorkingDirectory='%DIR%'; $sc.IconLocation='%ICO%'; $sc.WindowStyle=1; $sc.Description='Petit Planet FPS Unlocker'; $sc.Save()"
if errorlevel 1 (
  echo Failed to create shortcut.
  pause
  exit /b 1
)
echo Shortcut created on Desktop: Petit Planet FPS
