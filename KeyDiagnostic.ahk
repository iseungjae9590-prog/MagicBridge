#Requires AutoHotkey v2.0
#SingleInstance Force
Persistent

InstallKeybdHook()

; Open KeyHistory automatically. No function-row key is required.
SetTimer(ShowKeyHistory, -1500)

ShowKeyHistory() {
    KeyHistory()
}
