<#
安装/更新「免 UAC 启动」计划任务。
原理：计划任务以 Highest 权限运行，通过 schtasks 触发时不会弹 UAC，
      这样每次启动工具（以及它拉起的游戏）都不用再点「是」。
只在安装/更新任务时需要一次管理员权限。
#>
$ErrorActionPreference = 'Stop'
$TaskName = 'PetitPlanetFPSUnlocker'

function Test-Admin {
  $id = [Security.Principal.WindowsIdentity]::GetCurrent()
  (New-Object Security.Principal.WindowsPrincipal($id)).IsInRole(
    [Security.Principal.WindowsBuiltInRole]::Administrator)
}

if (-not (Test-Admin)) {
  Write-Host '需要管理员权限来创建计划任务，正在提权...' -ForegroundColor Yellow
  Start-Process powershell -Verb RunAs -ArgumentList @('-NoProfile','-ExecutionPolicy','Bypass','-File',"`"$PSCommandPath`"")
  exit
}

$exe = Join-Path $PSScriptRoot 'PetitPlanetFPS.exe'
if (-not (Test-Path -LiteralPath $exe)) { $exe = Join-Path $PSScriptRoot 'PetitPlanetFPS_v4.exe' }
if (-not (Test-Path -LiteralPath $exe)) { throw "找不到 PetitPlanetFPS.exe" }

Write-Host "可执行文件: $exe"

$action = New-ScheduledTaskAction -Execute $exe -Argument '--tray' -WorkingDirectory $PSScriptRoot
$principal = New-ScheduledTaskPrincipal -UserId "$env:USERDOMAIN\$env:USERNAME" -LogonType Interactive -RunLevel Highest
$settings = New-ScheduledTaskSettingsSet -AllowStartIfOnBatteries -DontStopIfGoingOnBatteries -ExecutionTimeLimit ([TimeSpan]::Zero) -MultipleInstances IgnoreNew

Register-ScheduledTask -TaskName $TaskName -Action $action -Principal $principal -Settings $settings -Force | Out-Null
Write-Host "计划任务 [$TaskName] 已创建/更新。" -ForegroundColor Green
Write-Host ''
Write-Host '以后双击「免UAC启动.cmd」（或给它建个桌面快捷方式）即可，不再弹 UAC。' -ForegroundColor Green
Start-Sleep -Seconds 2
