; cancello lo schermo
clear_screen:
    mov ax, 0x0003
    int 0x10
    ret

; riposiziono in alto a sx il cursore hardware
reset_hc:
    mov ah, 0x02
    mov bh, 0x00
    mov dh, 0x00
    mov dl, 0x00
    int 0x10
    ret

print_string:
    lodsb
    or al, al
    jz .done
    mov ah, 0x0E
    mov bh, 0x00
    int 0x10
    jmp print_string
.done:
    ret


print_line:
    call print_string
    mov bh, 0
    mov ah, 0x0E
    mov al, 0x0D
    int 0x10
    mov al, 0x0A
    int 0x10
    ret