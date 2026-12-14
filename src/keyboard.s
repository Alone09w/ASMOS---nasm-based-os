readkbd:
    push bp
    mov bp, sp
    sub sp, 64

    mov di, sp
    xor cx, cx

.readloop:
    xor ah, ah
    int 0x16

    cmp al, 0x0D
    je .done

    cmp al, 0x08
    je .backspace

    cmp al, 0x20
    jb .readloop
    cmp al, 0x7E
    ja .readloop

    cmp cx, 63
    jae .readloop

    mov [di], al
    inc di
    inc cx

    mov bh, 0
    mov ah, 0x0E
    int 0x10
    jmp .readloop

.backspace:
    test cx, cx
    jz .readloop

    dec di
    dec cx

    mov bh, 0
    mov ah, 0x0E
    mov al, 0x08
    int 0x10
    mov al, ' '
    int 0x10
    mov al, 0x08
    int 0x10
    jmp .readloop

.done:
    mov byte [di], 0

    mov bh, 0
    mov ah, 0x0E
    mov al, 0x0D
    int 0x10
    mov al, 0x0A
    int 0x10

    mov si, sp
    mov sp, bp
    pop bp
    ret