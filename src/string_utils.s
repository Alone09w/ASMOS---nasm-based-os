strcmp:
    push si
    push di
.ciclo:
    mov al, [si]
    mov bl, [di]
    cmp al, bl
    jne .diverso
    test al, al
    jz .uguale
    inc si
    inc di
    jmp .ciclo
.uguale:
    pop di
    pop si
    xor ax, ax
    ret
.diverso:
    pop di
    pop si
    mov ax, 1
    ret