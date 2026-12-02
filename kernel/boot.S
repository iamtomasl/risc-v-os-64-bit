    .section .text.boot, "ax"

// noreturn void boot(u64 hartid, void *dtb)
    .global boot
boot:
    la sp, __stack_top

    // clear .bss
    la t0, __bss
    la t1, __bss_end
.Lboot_clear_bss:
    bgeu t0, t1, .Lboot_halt
    sd zero, 0(t0)
    addi t0, t0, 8
    j .Lboot_clear_bss

.Lboot_halt:
    wfi
    j .Lboot_halt
    
