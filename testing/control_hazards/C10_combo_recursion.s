# C10 (combination): recursive calls. sum(10) and fib(7) with a stack in memory:
# jal/ret nesting, ret right after reloading ra, load-use stalls inside calls.
.data
stack:  .space 512
stack_top:
out:    .space 16
.text
main:
    la    sp, stack_top
    la    s1, out
    li    a0, 10
    jal   ra, SUM
    sw    a0, 0(s1)
    li    a0, 7
    jal   ra, FIB
    sw    a0, 4(s1)
    j     END
SUM: addi sp, sp, -8
    sw    ra, 4(sp)
    sw    a0, 0(sp)
    bne   a0, zero, SUM_REC
    li    a0, 0
    addi  sp, sp, 8
    ret
SUM_REC: addi a0, a0, -1
    jal   ra, SUM
    lw    t1, 0(sp)
    add   a0, a0, t1
    lw    ra, 4(sp)
    addi  sp, sp, 8
    ret
FIB: li   t0, 2
    blt   a0, t0, FIB_BASE
    addi  sp, sp, -12
    sw    ra, 8(sp)
    sw    a0, 4(sp)
    addi  a0, a0, -1
    jal   ra, FIB
    sw    a0, 0(sp)
    lw    a0, 4(sp)
    addi  a0, a0, -2
    jal   ra, FIB
    lw    t1, 0(sp)
    add   a0, a0, t1
    lw    ra, 8(sp)
    addi  sp, sp, 12
    ret
FIB_BASE: ret
END: wfi
