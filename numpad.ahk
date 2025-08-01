; Use LAlt as the activation key
LAlt::ToggleLayer()
return

; Layer state
LayerActive := false

ToggleLayer() {
    global LayerActive, MonitorWidth, MonitorHeight, XPos, YPos

    LayerActive := !LayerActive

    if (LayerActive) {
        ; Get screen dimensions
        SysGet, MonitorWidth, 78
        SysGet, MonitorHeight, 79

        ; Calculate position for the ToolTip
        XPos := (MonitorWidth // 2)
        YPos := MonitorHeight - 180  ; Position a bit above the bottom

        ; Display a ToolTip without stealing focus
        ToolTip, NUMPAD ACTIVO, XPos, YPos

        ; Assign hotkeys when the layer is active
        Hotkey, m, Send1, On UseErrorLevel
        Hotkey, w, Send2, On UseErrorLevel
        Hotkey, v, Send3, On UseErrorLevel
        Hotkey, h, Send4, On UseErrorLevel
        Hotkey, t, Send5, On UseErrorLevel
        Hotkey, n, Send6, On UseErrorLevel
        Hotkey, g, Send7, On UseErrorLevel
        Hotkey, c, Send8, On UseErrorLevel
        Hotkey, r, Send9, On UseErrorLevel
        Hotkey, s, Send0, On UseErrorLevel

        ; Basic operations
        Hotkey, a, SendAdd, On UseErrorLevel  ; Addition
        Hotkey, o, SendSub, On UseErrorLevel  ; Subtraction
        Hotkey, e, SendMul, On UseErrorLevel  ; Multiplication
        Hotkey, u, SendDiv, On UseErrorLevel  ; Division
        Hotkey, d, SendEqual, On UseErrorLevel ; Equals
    } else {
        ; Remove the ToolTip if the layer is deactivated before 2 seconds
        ToolTip

        ; Disable the hotkeys
        Hotkey, m, Off
        Hotkey, w, Off
        Hotkey, v, Off
        Hotkey, h, Off
        Hotkey, t, Off
        Hotkey, n, Off
        Hotkey, g, Off
        Hotkey, c, Off
        Hotkey, r, Off
        Hotkey, s, Off

        ; Disable basic operations
        Hotkey, a, Off
        Hotkey, o, Off
        Hotkey, e, Off
        Hotkey, u, Off
        Hotkey, d, Off
    }
}

RemoveToolTip:
    ToolTip
return

; Functions to send the corresponding numbers
Send1:
    Send, 1
    return

Send2:
    Send, 2
    return

Send3:
    Send, 3
    return

Send4:
    Send, 4
    return

Send5:
    Send, 5
    return

Send6:
    Send, 6
    return

Send7:
    Send, 7
    return

Send8:
    Send, 8
    return

Send9:
    Send, 9
    return

Send0:
    Send, 0
    return

; Functions to send the operations
SendAdd:
    Send, {+}
    return

SendSub:
    Send, -
    return

SendMul:
    Send, *
    return

SendDiv:
    Send, /
    return

SendEqual:
    Send, =
    return
