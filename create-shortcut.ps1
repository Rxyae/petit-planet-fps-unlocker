<#
Create a desktop shortcut "Petit Planet FPS" that launches 免UAC启动.cmd
(which installs the scheduled task on first run).
#>
$ErrorActionPreference = 'Stop'
$dir = $PSScriptRoot
$desktop = [Environment]::GetFolderPath('Desktop')
$lnkPath = Join-Path $desktop 'Petit Planet FPS.lnk'

$ico = Join-Path $dir 'app.ico'
if (-not (Test-Path -LiteralPath $ico)) { $ico = Join-Path $dir 'PetitPlanetFPS.exe' }

$cmdPath = Join-Path $dir '免UAC启动.cmd'
if (-not (Test-Path -LiteralPath $cmdPath)) { $cmdPath = Join-Path $dir 'start.cmd' }

try {
    $ws = New-Object -ComObject WScript.Shell
    $sc = $ws.CreateShortcut($lnkPath)
    $sc.TargetPath = Join-Path $env:WINDIR 'System32\cmd.exe'
    $sc.Arguments = '/c ""' + $cmdPath + '""'
    $sc.WorkingDirectory = $dir
    $sc.IconLocation = $ico + ',0'
    $sc.WindowStyle = 7
    $sc.Description = 'Petit Planet FPS Unlocker'
    $sc.Save()
    Write-Host "Created: $lnkPath" -ForegroundColor Green
} catch {
    Write-Host "Error: $($_.Exception.Message)" -ForegroundColor Red
    exit 1
}

Start-Sleep -Seconds 2
