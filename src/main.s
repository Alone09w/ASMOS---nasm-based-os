bits 16
org 0x7E00

stage2_start:
    sti

    call reset_hc
    call clear_screen

    mov si, benvenuto
    call print_line

    call shell          ; chiamo la shell (ring0_shell.s)

    jmp $

benvenuto db '[KERNEL] - Stage2 loaded', 0
echo db '[KERNEL] - reading shell', 0

%include "write_utils.s"
%include "keyboard.s"
%include "ring0_shell.s"