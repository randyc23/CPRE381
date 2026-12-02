# D07: writes to x0 must never be forwarded (EX/MEM, MEM/WB and a load into x0).
.data
buf:    .word 0x11223344, -22, 33, 0x7FFFFFFF, 0x80000000, 0x000000FF, 0xFFFF8001, 5
out:    .space 64

.text
main:
    la    s0, buf
    la    s1, out
    li    a0, 10
    li    a1, 20
    li    a2, 3
    li    a3, -4
    li    a4, 0x55
    li    s11, 0

    addi  zero, a0, 7
    add   t0, zero, a1
    addi  zero, a1, 9
    addi  s8, zero, 1
    add   t1, a2, zero
    lw    zero, 0(s0)
    add   t2, zero, zero
    or    t3, zero, a4
    addi  s5, zero, 1
    addi  s6, zero, 2
    addi  s7, zero, 3
    sw    t0, 0(s1)
    sw    t1, 4(s1)
    sw    t2, 8(s1)
    sw    t3, 12(s1)
    wfi
