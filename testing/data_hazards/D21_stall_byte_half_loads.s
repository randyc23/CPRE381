# D21: load-use stalls with lb, lbu, lh, lhu so the sign/zero-extended value
# (after GLOAD) is what gets forwarded.
.data
buf:    .word 0x11223344, -22, 33, 0x7FFFFFFF, 0x80000000, 0x000000FF, 0xFFFF8001, 5
out:    .space 64
bh:     .word 0x80FF7F01, 0xFFFF8000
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

    la    s2, bh
    addi  s8, zero, 1
    addi  s9, zero, 2
    lb    t0, 1(s2)
    addi  t1, t0, 1
    lb    t2, 2(s2)
    add   t3, t2, a0
    lbu   t4, 3(s2)
    sub   t5, a0, t4
    lh    t6, 4(s2)
    srai  s3, t6, 4
    lhu   s4, 4(s2)
    or    s5, s4, a4
    lhu   s6, 2(s2)
    sltu  s7, a0, s6
    addi  a5, zero, 1
    addi  a6, zero, 2
    addi  a7, zero, 3
    sw    t1, 0(s1)
    sw    t3, 4(s1)
    sw    t5, 8(s1)
    sw    s3, 12(s1)
    sw    s5, 16(s1)
    sw    s7, 20(s1)
    wfi
