shell:
    ; stampo il prompt
    mov si, promptshell
    call print_string

    call readkbd
    mov bx, si

    mov si, bx
    mov di, echo_kw
    call strcmp
    je .echo

    mov si, bx
    mov di, exit_kw
    call strcmp
    je .exit

    mov si, bx
    mov di, clear_kw
    call strcmp
    je .clear

    jmp shell

.echo:
    mov si, bx
    call print_line
    jmp shell

.clear:
    call clear_screen
    jmp shell

.exit:
    mov si, fineshell
    call print_line
    ret

; utils
fineshell   db '[KERNEL] - End of reading', 0
promptshell db '> ', 0

; keywords
echo_kw     db 'echo', 0
exit_kw     db 'exit', 0
clear_kw    db 'clear', 0

%include "string_utils.s"