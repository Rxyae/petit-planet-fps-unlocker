@echo off
setlocal
cd /d "%~dp0"
set CSC=C:\Windows\Microsoft.NET\Framework64\v4.0.30319\csc.exe
if not exist "%CSC%" (
  echo 找不到 csc.exe
  pause
  exit /b 1
)
"%CSC%" /nologo /target:winexe /platform:x64 /codepage:65001 ^
  /win32manifest:app.manifest /win32icon:app.ico ^
  /out:PetitPlanetFPS.exe src\FpsUnlocker.cs /r:System.Windows.Forms.dll /r:System.Drawing.dll
if errorlevel 1 (
  echo 编译失败（如果 exe 正在运行，先关掉它）
  pause
  exit /b 1
)
echo 编译成功: PetitPlanetFPS.exe
pause
