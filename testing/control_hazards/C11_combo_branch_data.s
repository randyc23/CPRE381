# C11 (combination): control + data hazards together. Branch on a loaded value
# (stall then branch), branch on an ALU result at distance 1, jalr through a loaded
# pointer, and a target instruction that uses a value produced just before the jump.
.data
buf:    .word 0x11223344, -22, 33, 0x7FFFFFFF, 0x80000000, 0x000000FF, 0xFFFF8001, 5
out:    .space 64
jt:     .word J1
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

    li    a5, 5
    lw    t0, 28(s0)
    beq   t0, a5, B1
    addi  s11, s11, 1
    addi  s11, s11, 1
B1: addi  t1, a0, 1
    bne   t1, a1, B2
    addi  s11, s11, 1
B2: la    s2, jt
    lw    t2, 0(s2)
    jalr  ra, 0(t2)
    addi  s11, s11, 1
    addi  s11, s11, 1
J1: addi  t4, a0, 3
    beq   zero, zero, B3
    addi  t4, t4, 100
    addi  s11, s11, 1
B3: add   t5, t4, t4
    li    t6, 0
L1: addi  t6, t6, 1
    blt   t6, a2, L1
    sw    t5, 0(s1)
    sw    t6, 4(s1)
    sw    ra, 8(s1)
    sw    s11, 12(s1)
    wfi
