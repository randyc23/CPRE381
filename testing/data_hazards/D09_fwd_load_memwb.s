# D09: load data forwarded from MEM/WB at distance 2 (no stall needed), rs1 and rs2.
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

    lw    t0, 0(s0)
    addi  s8, zero, 1
    add   t1, t0, a1
    lw    t2, 4(s0)
    addi  s9, zero, 2
    sub   t3, a1, t2
    lw    t4, 12(s0)
    addi  s10, zero, 3
    addi  t5, t4, 1
    lw    t6, 8(s0)
    addi  s8, zero, 4
    and   s2, a4, t6
    addi  s5, zero, 1
    addi  s6, zero, 2
    addi  s7, zero, 3
    sw    t1, 0(s1)
    sw    t3, 4(s1)
    sw    t5, 8(s1)
    sw    s2, 12(s1)
    wfi
