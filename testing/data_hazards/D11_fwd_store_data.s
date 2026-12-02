# D11: store data (rs2) produced by an ALU instruction, forwarded in EX
# (ForwardB) at distance 1 and 2, for sw, sh and sb, then read back.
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

    addi  t0, a0, 1
    sw    t0, 0(s1)
    addi  t1, a1, 2
    addi  s8, zero, 1
    sw    t1, 4(s1)
    addi  t2, a3, 3
    sh    t2, 8(s1)
    addi  t3, a4, 0x100
    sb    t3, 13(s1)
    addi  t4, a2, 7
    addi  s9, zero, 2
    addi  s10, zero, 3
    sw    t4, 16(s1)
    lw    t5, 8(s1)
    lw    t6, 12(s1)
    wfi
