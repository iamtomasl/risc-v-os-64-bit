#!/bin/bash
set -xue

QEMU=qemu-system-riscv64
CC=clang
ASFLAGS="--target=riscv64-unknown-elf -march=rv64ima_zicsr -mabi=lp64 -g -nostdlib -ffreestanding -fuse-ld=lld -Iinclude"

$CC $ASFLAGS -Wl,-Tkernel.ld -Wl,-Map=kernel.map -o kernel.elf \
    kernel/boot.S kernel/sbi.S kernel/uart.S kernel/main.S

QEMU_DEBUG=()
if [[ "${1:-}" == debug ]]; then
    QEMU_DEBUG=(-s -S)
fi

$QEMU -machine virt -bios default -nographic -serial mon:stdio --no-reboot \
    -kernel kernel.elf "${QEMU_DEBUG[@]}"
    
