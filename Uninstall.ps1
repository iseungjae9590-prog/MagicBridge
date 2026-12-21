$ErrorActionPreference = 'Stop'

$installDir = Join-Path $env:USERPROFILE 'Documents\MagicBridge'
$startupDir = [Environment]::GetFolderPath('Startup')
$shortcutPath = Join-Path $startupDir 'MagicBridge.lnk'

Get-CimInstance Win32_Process -Filter "Name='AutoHotkey64.exe'" -ErrorAction SilentlyContinue |
    Where-Object { $_.CommandLine -like '*MagicBridge.ahk*' } |
    ForEach-Object { Stop-Process -Id $_.ProcessId -Force -ErrorAction SilentlyContinue }

Get-CimInstance Win32_Process -Filter "Name='AutoHotkey.exe'" -ErrorAction SilentlyContinue |
    Where-Object { $_.CommandLine -like '*MagicBridge.ahk*' } |
    ForEach-Object { Stop-Process -Id $_.ProcessId -Force -ErrorAction SilentlyContinue }

if (Test-Path $shortcutPath) {
    Remove-Item $shortcutPath -Force
}
if (Test-Path $installDir) {
    Remove-Item $installDir -Recurse -Force
}

Write-Host 'MagicBridge has been removed.' -ForegroundColor Green
Write-Host 'AutoHotkey, Moonlight, Sunshine, and iPad modifier-key settings were not changed.'
Write-Host 'If desired, restore Globe to its original iPadOS modifier-key assignment manually.'
