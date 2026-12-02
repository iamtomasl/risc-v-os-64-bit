    .text

// noreturn void kernel_main(void)
//   s0 = pointer into the message
    .global kernel_main
kernel_main:
    la s0, .Lhello
.Lkernel_main_print:
    // void putchar(char ch)
    lbu a0, 0(s0)
    beqz a0, .Lkernel_main_halt
    call putchar
    addi s0, s0, 1
    j .Lkernel_main_print

.Lkernel_main_halt:
    wfi
    j .Lkernel_main_halt

    .section .rodata

.Lhello:
    .asciz "\nHello, world!\n"
    
