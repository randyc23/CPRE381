# D17: load-use stalls for I-type ALU consumers (rs1).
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
    addi  t1, t0, 1
    lw    t2, 8(s0)
    slli  t3, t2, 3
    lw    t4, 4(s0)
    andi  t5, t4, 0x0F0
    lw    t6, 12(s0)
    slti  s2, t6, 5
    lw    s3, 20(s0)
    xori  s4, s3, -1
    lw    s5, 16(s0)
    srai  s6, s5, 4
    lw    s7, 4(s0)
    sltiu s8, s7, 3
    addi  s9, zero, 1
    addi  s10, zero, 2
    addi  a5, zero, 3
    sw    t1, 0(s1)
    sw    t3, 4(s1)
    sw    t5, 8(s1)
    sw    s2, 12(s1)
    sw    s4, 16(s1)
    sw    s6, 20(s1)
    sw    s8, 24(s1)
    wfi
