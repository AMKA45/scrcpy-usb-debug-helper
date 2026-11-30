#Requires AutoHotkey v2.0
#SingleInstance Force

; ============================================================
; scrcpy OTG USB-debugging helper
; Hotkeys: F1 notification shade | F2 Settings gear
;          F3 search "USB debugging" | F4 tap Build number x7
; All coordinates are relative to the scrcpy window.
; ============================================================

; ---------- CONFIG: edit these ----------
WinName        := "V2146"          ; scrcpy window title
ShadeStartX    := 300              ; F1: drag start (top edge)
ShadeStartY    := 5
ShadeEndX      := 300              ; F1: drag end
ShadeEndY      := 600
GearX          := 600              ; F2: Settings gear
GearY          := 150
SearchBarX     := 300              ; F3: Settings search bar
SearchBarY     := 120
BuildNumX      := 300              ; F4: "Build number" row
BuildNumY      := 400
BuildTaps      := 7                ; F4: number of taps
TapDelay       := 500              ; F4: ms between taps
SearchText     := "USB debugging"  ; F3: text to type
DragSpeed      := 10               ; 0 (fast) - 100 (slow)
; ----------------------------------------

CoordMode "Mouse", "Window"

Focus() {
    if !WinExist(WinName) {
        MsgBox "scrcpy window '" WinName "' not found."
        return false
    }
    WinActivate WinName
    WinWaitActive WinName, , 2
    return true
}

Done() {
    SoundBeep 1000, 150
}

F1:: {
    if !Focus()
        return
    MouseClickDrag "Left", ShadeStartX, ShadeStartY, ShadeEndX, ShadeEndY, DragSpeed
    Done()
}

F2:: {
    if !Focus()
        return
    Click GearX, GearY
    Done()
}

F3:: {
    if !Focus()
        return
    Click SearchBarX, SearchBarY
    Sleep 500
    SendText SearchText
    Sleep 300
    Send "{Enter}"
    Done()
}

F4:: {
    if !Focus()
        return
    Loop BuildTaps {
        Click BuildNumX, BuildNumY
        Sleep TapDelay
    }
    Done()
}
