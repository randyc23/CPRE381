# D08: lui and auipc results forwarded from EX/MEM and MEM/WB.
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

    lui   t0, 0x12345
    addi  t1, t0, 0x678
    auipc t2, 0
    addi  t3, t2, 16
    lui   t4, 0xFFFFF
    addi  s8, zero, 1
    or    t5, t4, a4
    auipc t6, 1
    addi  s9, zero, 2
    sub   s2, t6, t2
    addi  s5, zero, 1
    addi  s6, zero, 2
    addi  s7, zero, 3
    sw    t1, 0(s1)
    sw    t3, 4(s1)
    sw    t5, 8(s1)
    sw    s2, 12(s1)
    wfi
