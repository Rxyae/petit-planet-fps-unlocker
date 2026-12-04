$ErrorActionPreference = 'Stop'
$dir = $PSScriptRoot
$exe = Join-Path $dir 'PetitPlanetFPS.exe'
$vbs = Join-Path $dir 'launch.vbs'
$desktop = [Environment]::GetFolderPath('Desktop')
$lnk = Join-Path $desktop 'Petit Planet FPS.lnk'

if (-not (Test-Path -LiteralPath $exe)) { throw "PetitPlanetFPS.exe not found" }
if (-not (Test-Path -LiteralPath $vbs)) { throw "launch.vbs not found" }

$ws = New-Object -ComObject WScript.Shell
$sc = $ws.CreateShortcut($lnk)
$sc.TargetPath = Join-Path $env:WINDIR 'System32\wscript.exe'
$sc.Arguments = '"' + $vbs + '"'
$sc.WorkingDirectory = $dir
$sc.IconLocation = $exe
$sc.WindowStyle = 1
$sc.Description = 'Petit Planet FPS Unlocker'
$sc.Save()

Write-Host "Created: $lnk"
