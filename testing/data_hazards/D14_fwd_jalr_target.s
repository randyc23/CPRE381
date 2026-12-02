# D14: jalr base register (rs1) forwarded from EX/MEM and MEM/WB, with offsets.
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

    la    t0, T1
    jalr  ra, 0(t0)
    addi  s11, s11, 1
    addi  s11, s11, 1
T1: la    t1, T2
    addi  s8, zero, 1
    jalr  x0, 0(t1)
    addi  s11, s11, 1
T2: la    t2, T3
    jalr  t3, 4(t2)
    addi  s11, s11, 1
T3: addi  s11, s11, 50
    sw    ra, 0(s1)
    sw    t3, 4(s1)
    sw    s11, 8(s1)
    wfi
