# D24 (combination): rs1 and rs2 forwarded from different stages in the same
# cycle (EX/MEM + MEM/WB both ways), then store data and a load back.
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
    addi  t1, a1, 2
    add   t2, t0, t1
    add   t3, t2, t1
    sub   t4, t2, t3
    sw    t4, 0(s1)
    lw    t5, 0(s1)
    addi  s8, zero, 1
    add   t6, t5, t4
    addi  s5, zero, 1
    addi  s6, zero, 2
    addi  s7, zero, 3
    sw    t3, 4(s1)
    sw    t6, 8(s1)
    wfi
