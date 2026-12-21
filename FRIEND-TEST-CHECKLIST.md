# MagicBridge v1.0.0 — Friend Test Checklist

## Before starting
- [ ] Windows 10/11 PC with Sunshine installed
- [ ] Moonlight client successfully connects to the PC
- [ ] AutoHotkey v2 installed
- [ ] iPad Magic Keyboard connected
- [ ] iPadOS: Settings → General → Keyboard → Hardware Keyboard → Modifier Keys → Globe = Caps Lock

## Install
- [ ] Extract `MagicBridge-Windows.zip`
- [ ] Run `Install.ps1` in PowerShell
- [ ] Confirm `%USERPROFILE%\Documents\MagicBridge` exists
- [ ] Confirm Startup shortcut `MagicBridge.lnk` exists
- [ ] Launch `MagicBridge.ahk` once manually or sign out/in

## Functional tests (while Moonlight is connected)
- [ ] Globe + C copies selected text
- [ ] Globe + V pastes
- [ ] Globe + A selects all
- [ ] Physical Control opens Windows Start
- [ ] Option + Tab switches Windows apps
- [ ] Left Command behaves as Alt
- [ ] Right Command toggles Korean/English
- [ ] Normal Escape still works
- [ ] No unexpected Copilot or iPadOS Control Center shortcut is triggered

## Session lifecycle
- [ ] Disconnect Moonlight; confirm normal keyboard behavior returns
- [ ] Reconnect Moonlight; confirm mapping activates again
- [ ] Restart Windows; confirm mapper starts at sign-in

## Known limitations to report
- Physical Caps Lock may behave as Ctrl during a Sunshine session.
- A physical keyboard connected directly to the Windows host is subject to the same remaps while streaming.
- Different iPadOS/keyboard/client combinations may expose different scan codes.
- If Sunshine uses a non-default log path, update `SunshineLog` in `MagicBridge.ahk`.

## Report results
For each failed item, include:
- iPad model and iPadOS version
- Magic Keyboard model
- Windows version
- Sunshine and Moonlight versions
- A screenshot or copy of KeyHistory showing the relevant key events (do not include personal or sensitive data)
