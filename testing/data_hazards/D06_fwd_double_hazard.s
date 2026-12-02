# D06: double data hazard. EX/MEM and MEM/WB both write the register the
# instruction in EX reads; the EX/MEM (most recent) value must win, on rs1, rs2 and both.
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

    addi  t0, zero, 1
    add   t0, t0, a0
    add   t0, t0, a1
    add   t0, t0, a2
    addi  t1, zero, 2
    add   t1, a0, t1
    add   t1, a1, t1
    add   t1, a2, t1
    addi  t2, zero, 1
    add   t2, t2, t2
    add   t2, t2, t2
    add   t2, t2, t2
    addi  s5, zero, 1
    addi  s6, zero, 2
    addi  s7, zero, 3
    sw    t0, 0(s1)
    sw    t1, 4(s1)
    sw    t2, 8(s1)
    wfi
