bits 16
org 0x7C00

%ifndef SECONDO_STADIO
%define SECONDO_STADIO 4
%endif

; label solo per organizzare
start:
    cli

    xor ax, ax      ; azzero ax con xor

    mov ds, ax      ; azzero ds (segmento dei dati)
    mov ss, ax      ; azzero ss (segmento dello stack)
    mov es, ax      ; azzero es (destinazione per le op su stringhe)

    ; lo posiziono sotto il punto di boot, perchè va a ridursi e non voglio che
    ; cresca andando verso il "kernel"
    mov sp, 0x7C00

    sti
    cld

    mov [numero_disco], dl  ; salvo il numero del disco prima che venga sovrascritto

    call clear_screen   ; chiamo la subroutine per pulire

    ; chiamo la subroutine
    mov si, msg
    call print_string

    ; carico il secondo stadio dal disco con int 0x13 (LBA)
    mov ah, 0x42
    mov dl, [numero_disco]
    mov si, pacchetto
    int 0x13
    jc errore_disco

    jmp 0x0000:0x7E00

errore_disco:
    mov si, msg_errore
    call print_string
    cli
    hlt

numero_disco db 0
msg db '[BOOT] - Loading stage 2', 0
msg_errore db '[BOOT] - Disk error', 0

; Disk Address Packet per la lettura LBA
pacchetto:
    db 0x10             ; dimensione del pacchetto
    db 0                ; riservato
    dw SECONDO_STADIO   ; numero di settori da leggere
    dw 0x7E00           ; offset del buffer
    dw 0                ; segmento del buffer
    dq 1                ; primo settore LBA da leggere

%include "write_utils.s"

; padding e magic number
times 510 - ($ - $$) db 0
dw 0xAA55