# D10: load and store base addresses (rs1) forwarded from EX/MEM and MEM/WB.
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

    addi  t0, s1, 4
    sw    a0, 0(t0)
    addi  t1, s1, 8
    addi  s8, zero, 1
    sw    a1, 0(t1)
    addi  t2, s1, 4
    lw    t3, 0(t2)
    addi  t4, s1, 8
    addi  s9, zero, 2
    lw    t5, 0(t4)
    addi  s10, zero, 3
    addi  s8, zero, 4
    add   t6, t3, t5
    sw    t6, 12(s1)
    wfi
