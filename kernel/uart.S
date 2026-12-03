#include "uart.h"

    .text

// void putchar(char ch)
    .global putchar
putchar:
    li t0, UART_BASE
.Lputchar_wait:
    lbu t1, UART_LSR(t0)
    andi t1, t1, UART_LSR_THRE
    beqz t1, .Lputchar_wait
    sb a0, UART_THR(t0)
    ret
    
