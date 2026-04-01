NASM = nasm
QEMU = qemu-system-x86_64

all: floppy.img

floppy.img: stage1.bin stage2.bin
	dd if=/dev/zero of=floppy.img bs=512 count=2880 2>/dev/null
	dd if=stage1.bin of=floppy.img bs=512 count=1 conv=notrunc 2>/dev/null
	dd if=stage2.bin of=floppy.img bs=512 seek=1 conv=notrunc 2>/dev/null

stage1.bin: stage1.asm
	$(NASM) -f bin stage1.asm -o stage1.bin

stage2.bin: stage2.asm
	$(NASM) -f bin stage2.asm -o stage2.bin

run: floppy.img
	$(QEMU) -fda floppy.img

clean:
	rm -f stage1.bin stage2.bin floppy.img

.PHONY: all run clean
