[BITS 16]
[ORG 0x7C00]

start:
    cli
    xor ax, ax
    mov ds, ax
    mov es, ax
    mov ss, ax
    mov sp, 0x7C00
    sti

    mov si, msg
    call print_string

    mov dl, 0x80
    mov ax, 0x0201
    mov bx, 0x8000
    mov cx, 0x0002
    mov dh, 0
    int 0x13
    jc hang

    jmp 0x0000:0x8000

print_string:
    lodsb
    or al, al
    jz done
    mov ah, 0x0E
    mov bx, 0x0007
    int 0x10
    jmp print_string

done:
    ret

hang:
    hlt
    jmp hang

msg db 'Lykari v0.1', 0x0D, 0x0A, 0

times 510-($-$$) db 0
dw 0xAA55