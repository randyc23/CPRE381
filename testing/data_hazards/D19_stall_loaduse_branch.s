# D19: load-use stalls for branch operands (rs1 and rs2), every branch type,
# taken and not taken.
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

    lw    t0, 8(s0)
    beq   t0, a0, BAD
    lw    t1, 8(s0)
    bne   a0, t1, B1
    addi  s11, s11, 1
    addi  s11, s11, 1
B1: lw    t2, 4(s0)
    blt   t2, zero, B2
    addi  s11, s11, 1
    addi  s11, s11, 1
B2: lw    t3, 4(s0)
    bltu  t3, a0, BAD
    lw    t4, 12(s0)
    bge   t4, a1, B3
    addi  s11, s11, 1
B3: lw    t5, 16(s0)
    bgeu  t5, t4, B4
    addi  s11, s11, 1
B4: sw    s11, 0(s1)
    j     END
BAD: addi s11, s11, 100
    sw    s11, 4(s1)
END: wfi
