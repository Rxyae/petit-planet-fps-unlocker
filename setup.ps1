$ErrorActionPreference = 'Stop'
$TaskName = 'PetitPlanetFPSUnlocker'
$dir = $PSScriptRoot
$exe = Join-Path $dir 'PetitPlanetFPS.exe'

function Test-Admin {
  $id = [Security.Principal.WindowsIdentity]::GetCurrent()
  (New-Object Security.Principal.WindowsPrincipal($id)).IsInRole(
    [Security.Principal.WindowsBuiltInRole]::Administrator)
}

if (-not (Test-Admin)) {
  Start-Process powershell -Verb RunAs -ArgumentList @('-NoProfile','-ExecutionPolicy','Bypass','-File',"`"$PSCommandPath`"")
  exit
}

if (-not (Test-Path -LiteralPath $exe)) { throw "PetitPlanetFPS.exe not found" }

# 1) 注册计划任务（最高权限、当前用户交互式）
$action = New-ScheduledTaskAction -Execute $exe -WorkingDirectory $dir
$principal = New-ScheduledTaskPrincipal -UserId "$env:USERDOMAIN\$env:USERNAME" -LogonType Interactive -RunLevel Highest
$settings = New-ScheduledTaskSettingsSet -AllowStartIfOnBatteries -DontStopIfGoingOnBatteries -ExecutionTimeLimit ([TimeSpan]::Zero) -MultipleInstances IgnoreNew
Register-ScheduledTask -TaskName $TaskName -Action $action -Principal $principal -Settings $settings -Force | Out-Null

# 2) 桌面快捷方式：直接调 schtasks，最小化窗口，不需要 VBS
$lnk = Join-Path ([Environment]::GetFolderPath('Desktop')) 'Petit Planet FPS.lnk'
$ws = New-Object -ComObject WScript.Shell
$sc = $ws.CreateShortcut($lnk)
$sc.TargetPath = Join-Path $env:WINDIR 'System32\schtasks.exe'
$sc.Arguments = '/run /tn "' + $TaskName + '"'
$sc.WorkingDirectory = $dir
$icoPath = Join-Path $dir 'icon.ico'
if (Test-Path -LiteralPath $icoPath) { $sc.IconLocation = $icoPath + ',0' }
else { $sc.IconLocation = $exe + ',0' }
$sc.WindowStyle = 7
$sc.Description = 'Petit Planet FPS Unlocker'
$sc.Save()

Write-Host "OK: task registered, desktop shortcut created."
Start-Sleep -Seconds 2
