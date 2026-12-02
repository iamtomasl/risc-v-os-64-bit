#include "sbi.h"

    .text

// struct sbiret { i64 error; i64 value; }
// struct sbiret sbi_call(i64 arg0, i64 arg1, i64 arg2, i64 arg3, i64 arg4, i64 arg5, i64 fid, i64 eid)
    .global sbi_call
sbi_call:
    ecall
    ret

// void putchar(char ch)
    .global putchar
putchar:
    addi sp, sp, -16
    sd ra, 8(sp)

    // struct sbiret sbi_call(i64 arg0, i64 arg1, i64 arg2, i64 arg3, i64 arg4, i64 arg5, i64 fid, i64 eid)
    li a1, 0
    li a2, 0
    li a3, 0
    li a4, 0
    li a5, 0
    li a6, SBI_DBCN_WRITE_BYTE
    li a7, SBI_EXT_DBCN
    call sbi_call

    ld ra, 8(sp)
    addi sp, sp, 16
    ret
    
