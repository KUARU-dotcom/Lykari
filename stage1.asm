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

    mov ax, 0x1000
    mov es, ax
    xor bx, bx

    mov dl, 0x00
    mov ah, 0x02
    mov al, 32
    mov ch, 0
    mov cl, 2
    mov dh, 0
    int 0x13
    jc disk_error

    jmp 0x1000:0x0000

print_string:
    lodsb
    or al, al
    jz .done
    mov ah, 0x0E
    mov bx, 0x0007
    int 0x10
    jmp print_string
.done:
    ret

disk_error:
    mov si, err_msg
    call print_string
    jmp $

msg db 'Lykari v0.2', 0x0D, 0x0A, 0
err_msg db 'Disk error!', 0

times 510-($-$$) db 0
dw 0xAA55
