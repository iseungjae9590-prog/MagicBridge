# MagicBridge

**Use an iPad Magic Keyboard as a Windows-style keyboard over Moonlight + Sunshine.**

MagicBridge is a small AutoHotkey v2 utility that remaps selected iPad Magic Keyboard modifier keys on a Windows host while a Sunshine streaming session is active.

> Status: **v1.0.0 — initial public release**. The key layout below was validated on one iPad Magic Keyboard + Moonlight + Sunshine + Windows 11 setup. Other iPadOS versions, keyboard models, Moonlight clients, and Sunshine installations may deliver different scan codes or modifier behavior.

## Target layout

| iPad Magic Keyboard key | Windows result |
|---|---|
| Globe 🌐 | Ctrl |
| Control | Windows key |
| Option ⌥ | Alt (native) |
| Left Command ⌘ | Alt |
| Right Command ⌘ | Korean/English toggle |

Option + Tab therefore works as Windows Alt + Tab.

## Requirements

- Windows 10/11
- Sunshine host and Moonlight client already working
- iPad with a hardware keyboard (the tested setup used Magic Keyboard)
- [AutoHotkey v2](https://www.autohotkey.com/) installed on Windows

Desktop Commander is **not required**. It was only used during development to create and launch files remotely.

## One-time iPadOS setting

On the iPad, open:

**Settings → General → Keyboard → Hardware Keyboard → Modifier Keys**

Set **Globe → Caps Lock**.

This is important: iPadOS may reserve Globe shortcuts (for example, Globe + C) before the key reaches Moonlight. Using Caps Lock as an intermediate key lets the Windows host distinguish it from the physical Control key.

## Install

1. Install AutoHotkey **v2** on the Windows PC.
2. Download this repository (Code → Download ZIP) and extract it.
3. Right-click `Install.ps1` → **Run with PowerShell**, or run it from a PowerShell window:
   ```powershell
   Set-ExecutionPolicy -Scope Process Bypass
   .\Install.ps1
   ```
4. The installer copies the mapper and diagnostic script to:
   `%USERPROFILE%\Documents\MagicBridge`
5. It creates a shortcut in the current user's Startup folder. The mapper starts automatically at the next Windows sign-in; you can also launch it immediately from the installed folder.

The installer looks for the default Sunshine log at:
`C:\Program Files\Sunshine\config\sunshine.log`

If Sunshine is installed elsewhere, edit `SunshineLog` near the top of `MagicBridge.ahk` before launching.

## Test

While connected through Moonlight:

- Globe + C → copy
- Globe + V → paste
- Control alone → Windows Start menu
- Option + Tab → switch between Windows apps
- Right Command → Korean/English toggle

The diagnostic utility opens AutoHotkey KeyHistory automatically. Use it to inspect the actual scan codes if your keyboard behaves differently.

## Important limitations

- The tested Globe mapping uses the iPadOS **Globe → Caps Lock** modifier setting. The physical Caps Lock key may also behave as Ctrl while the mapper is active.
- The tested physical Control key is remapped to the Windows key. This affects any physical keyboard attached to the Windows PC during an active Sunshine session too.
- Left Command and Option both produce Alt by design.
- iPadOS can intercept some system shortcuts before they reach Moonlight. Host-side AutoHotkey cannot remap a shortcut that never reaches Windows.
- The script detects Sunshine sessions by reading the Sunshine log's `CLIENT CONNECTED` and `CLIENT DISCONNECTED` entries. Verify the log path for your Sunshine installation.
- This is a community utility, not an official Moonlight, Sunshine, Apple, or Microsoft product.

## Uninstall

Run `Uninstall.ps1` from the extracted package. It removes the Startup shortcut and the installed MagicBridge folder. It does not uninstall AutoHotkey, Moonlight, or Sunshine.

## Files

- `MagicBridge.ahk` — main key mapper
- `KeyDiagnostic.ahk` — opens KeyHistory for scan-code diagnosis
- `Install.ps1` — installs files and Startup shortcut
- `Uninstall.ps1` — removes MagicBridge files and shortcut

## Create a GitHub Release

A GitHub Actions workflow packages the six distribution files into `MagicBridge-Windows.zip` and publishes a GitHub Release.

To publish the first test release:

1. Open the repository's [Actions tab](../../actions/workflows/release.yml).
2. Select **Build and publish MagicBridge**.
3. Select **Run workflow** on the `main` branch.
4. Keep the release tag as `v1.0.0` and run the workflow.
5. When the run succeeds, share the generated release from the [Releases page](../../releases).

The workflow can also publish automatically when a `v*` tag is pushed.

## License

MIT. See [LICENSE](LICENSE).
