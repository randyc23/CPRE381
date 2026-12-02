# D27 (combination): double hazards where one producer is a load:
# older ALU + newer load (stall, then MEM/WB load value must win) and
# older load + newer ALU (EX/MEM ALU value must win over MEM/WB load).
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

    add   t0, a0, a1
    lw    t0, 0(s0)
    add   t1, t0, a2
    lw    t2, 4(s0)
    addi  t2, a0, 1
    add   t3, t2, t2
    addi  t4, a0, 1
    lw    t4, 8(s0)
    add   t5, t4, t4
    addi  s5, zero, 1
    addi  s6, zero, 2
    addi  s7, zero, 3
    sw    t1, 0(s1)
    sw    t3, 4(s1)
    sw    t5, 8(s1)
    wfi
