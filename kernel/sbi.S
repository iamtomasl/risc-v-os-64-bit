    .text

// struct sbiret { i64 error; i64 value; }
// struct sbiret sbi_call(i64 arg0, i64 arg1, i64 arg2, i64 arg3, i64 arg4, i64 arg5, i64 fid, i64 eid)
    .global sbi_call
sbi_call:
    ecall
    ret

