$ErrorActionPreference = 'Stop'

$sourceDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$installDir = Join-Path $env:USERPROFILE 'Documents\MagicBridge'
$startupDir = [Environment]::GetFolderPath('Startup')
$shortcutPath = Join-Path $startupDir 'MagicBridge.lnk'

$ahkCandidates = @(
    (Join-Path $env:ProgramFiles 'AutoHotkey\v2\AutoHotkey64.exe'),
    (Join-Path $env:ProgramFiles 'AutoHotkey\v2\AutoHotkey.exe'),
    (Join-Path $env:ProgramFiles 'AutoHotkey\AutoHotkey.exe'),
    (Join-Path $env:ProgramFiles 'AutoHotkey\UX\AutoHotkeyUX.exe')
)
$ahkExe = $ahkCandidates | Where-Object { Test-Path $_ } | Select-Object -First 1

if (-not $ahkExe) {
    Write-Host 'AutoHotkey v2 was not found.' -ForegroundColor Yellow
    Write-Host 'Install AutoHotkey v2 from https://www.autohotkey.com/ and run Install.ps1 again.'
    exit 1
}

$sunshineLog = 'C:\Program Files\Sunshine\config\sunshine.log'
if (-not (Test-Path $sunshineLog)) {
    Write-Warning "Default Sunshine log was not found at: $sunshineLog"
    Write-Warning 'After installation, edit SunshineLog in MagicBridge.ahk to match your Sunshine log path.'
}

New-Item -ItemType Directory -Path $installDir -Force | Out-Null
Copy-Item (Join-Path $sourceDir 'MagicBridge.ahk') $installDir -Force
Copy-Item (Join-Path $sourceDir 'KeyDiagnostic.ahk') $installDir -Force

$ws = New-Object -ComObject WScript.Shell
$shortcut = $ws.CreateShortcut($shortcutPath)
$shortcut.TargetPath = $ahkExe
$shortcut.Arguments = '"' + (Join-Path $installDir 'MagicBridge.ahk') + '"'
$shortcut.WorkingDirectory = $installDir
$shortcut.Description = 'MagicBridge — iPad Magic Keyboard mapping for Sunshine streaming'
$shortcut.Save()

Write-Host ''
Write-Host 'MagicBridge installed.' -ForegroundColor Green
Write-Host "Files: $installDir"
Write-Host "Startup shortcut: $shortcutPath"
Write-Host 'The mapper will start at the next Windows sign-in.'
Write-Host 'To start it now, launch MagicBridge.ahk from the install folder.'
Write-Host ''
Write-Host 'iPad setting required: Settings > General > Keyboard > Hardware Keyboard > Modifier Keys > Globe = Caps Lock'
