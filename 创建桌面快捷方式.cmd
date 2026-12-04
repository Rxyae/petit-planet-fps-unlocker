@echo off
setlocal
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0create-shortcut.ps1"
if errorlevel 1 (
  echo Failed to create shortcut.
  pause
)
