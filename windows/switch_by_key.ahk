#Requires AutoHotkey v2.0
#SingleInstance Force

; F16/F17/F18 move the mouse to host 1/2/3. The keyboard firmware sends the key
; and then changes its own Bluetooth profile. Keep hidapitester.exe in this folder.

; MX Master 3S over Bluetooth. For a Bolt receiver use "046D:C548", "0xFF00", "0x0001"
; and the slot of the mouse on the receiver (0x01 to 0x06) as INDEX.
VIDPID := "046D:B034"
USAGE_PAGE := "0xFF43"
USAGE := "0x0202"
INDEX := "0x00"

F16::MoveMouseToHost(0)
F17::MoveMouseToHost(1)
F18::MoveMouseToHost(2)

MoveMouseToHost(host) {
    Run('"' A_ScriptDir '\hidapitester.exe" --vidpid ' VIDPID ' --usagePage ' USAGE_PAGE ' --usage ' USAGE
        . ' --open --length 20 --send-output 0x11,' INDEX ',0x0A,0x1E,0x0' host, , "Hide")
}
