#Requires AutoHotkey v2.0
#SingleInstance Force
Persistent

; MagicBridge — iPad Magic Keyboard mapping for Moonlight + Sunshine.
; Tested scan codes on one iPad Magic Keyboard setup:
;   Globe (iPadOS Modifier Keys: Globe -> Caps Lock) SC03A -> Left Ctrl
;   Physical Control                                      SC01D -> Left Windows
;   Left Command                                          SC15B -> Left Alt
;   Option                                                SC038 -> native Left Alt
;   Right Command                                         SC15C -> Korean/English toggle (VK15)
;
; The physical Caps Lock key may also become Ctrl while streaming.
; Physical keyboards connected directly to the Windows host are affected too.
;
; Change this path if Sunshine is installed in a non-default location.
global SunshineLog := "C:\Program Files\Sunshine\config\sunshine.log"
global StreamingActive := false

SetTimer(UpdateStreamingState, 1000)
UpdateStreamingState()

UpdateStreamingState() {
    global SunshineLog, StreamingActive

    if !FileExist(SunshineLog) {
        SetStreamingState(false)
        return
    }

    try {
        logText := FileRead(SunshineLog, "UTF-8")
    } catch {
        SetStreamingState(false)
        return
    }

    connectedPos := InStr(logText, "CLIENT CONNECTED", false, -1)
    disconnectedPos := InStr(logText, "CLIENT DISCONNECTED", false, -1)
    SetStreamingState(connectedPos > 0 && connectedPos > disconnectedPos)
}

SetStreamingState(newState) {
    global StreamingActive
    if (newState = StreamingActive)
        return

    StreamingActive := newState
    TrayTip("MagicBridge", StreamingActive
        ? "Sunshine stream active — custom keyboard mapping enabled."
        : "Sunshine stream ended — normal keyboard behavior restored.", 3)
}

#HotIf StreamingActive
SC03A::LCtrl
SC01D::LWin
SC15B::LAlt
SC15C::Send "{vk15}"
#HotIf
