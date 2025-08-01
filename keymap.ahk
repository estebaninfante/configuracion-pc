SetTitleMatchMode(2)
InstallMouseHook()

; Remapea Caps Lock para que funcione como Alt
CapsLock::Alt

; Remapea la tecla Enter
Enter::Send("{Enter}")

^Enter::
{
    Send("^`r")
}


<^>!ç::Send("{Esc}")  ; AltGr + ç envía Escape
<^>!'::Send("{Esc}")  ; AltGr + ´ envía Escape



; Combinacion
Enter & a::Send("{Left}")
Enter & o::Send("{Left}") ; 'o' como flecha izquierda
Enter & e::Send("{Down}")
Enter & q::Send("{Down}")
Enter & u::Send("{Right}")
Enter & ñ::Send("{Up}") ; 'ñ' como flecha arriba

; A + U = Flecha izquierda
^!+a::Send("{Left}")

; A + U = Flecha derecha
^!+u::Send("{Right}")

; A + O = Flecha arriba
^!+o::Send("{Up}")

; A + E = Flecha abajo
^!+e::Send("{Down}")

return

; Botón lateral izquierdo - Copiar (Ctrl+C)
XButton1::
{
    Send("^c") ; Envía el comando Ctrl+C
    return
}

; Botón lateral derecho - Pegar (Ctrl+V)
XButton2::
{
    Send("^v") ; Envía el comando Ctrl+V
    return
}

MButton::
{
    Send("{LWin down}h{LWin up}")  ; Simula la combinación Windows + H
}
