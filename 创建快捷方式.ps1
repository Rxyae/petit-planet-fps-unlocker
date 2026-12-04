<#
在桌面创建「Petit Planet FPS」快捷方式。
快捷方式调用 免UAC启动.cmd（任务没装会自动装），图标用星布谷地图标。
#>
$ErrorActionPreference = 'Stop'
$dir = $PSScriptRoot
$desktop = [Environment]::GetFolderPath('Desktop')
$lnkPath = Join-Path $desktop 'Petit Planet FPS.lnk'

$ico = Join-Path $dir 'app.ico'
if (-not (Test-Path -LiteralPath $ico)) { $ico = Join-Path $dir 'PetitPlanetFPS.exe' }

$cmdPath = Join-Path $dir '免UAC启动.cmd'
if (-not (Test-Path -LiteralPath $cmdPath)) { $cmdPath = Join-Path $dir '启动.cmd' }

$ws = New-Object -ComObject WScript.Shell
$sc = $ws.CreateShortcut($lnkPath)
$sc.TargetPath = Join-Path $env:WINDIR 'System32\cmd.exe'
$sc.Arguments = '/c ""' + $cmdPath + '""'
$sc.WorkingDirectory = $dir
$sc.IconLocation = $ico + ',0'
$sc.WindowStyle = 7
$sc.Description = 'Petit Planet FPS Unlocker'
$sc.Save()

if (Test-Path -LiteralPath $lnkPath) {
  Write-Host "已创建: $lnkPath" -ForegroundColor Green
} else {
  Write-Host "创建失败" -ForegroundColor Red
}
Start-Sleep -Seconds 2
