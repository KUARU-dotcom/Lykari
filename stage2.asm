[BITS 16]
[ORG 0x1000]

start:
    call enable_a20
    lgdt [gdt_desc]
    mov eax, cr0
    or al, 1
    mov cr0, eax
    jmp 0x08:protected_mode

enable_a20:
    in al, 0x92
    or al, 2
    out 0x92, al
    ret

[BITS 32]

protected_mode:
    mov ax, 0x10
    mov ds, ax
    mov es, ax
    mov fs, ax
    mov gs, ax
    mov ss, ax
    mov esp, 0x90000

    mov edi, msg32
    call print_string32
    jmp $

print_string32:
    mov edx, 0xB8000
    xor ecx, ecx
.loop:
    mov al, [edi + ecx]
    or al, al
    jz .done
    mov [edx], al
    mov byte [edx + 1], 0x07
    add edx, 2
    inc ecx
    jmp .loop
.done:
    ret

gdt:
    dq 0
    dq 0x00CF9A000000FFFF
    dq 0x00CF92000000FFFF

gdt_desc:
    dw $ - gdt - 1
    dd gdt

msg32 db 'Protected mode OK', 0