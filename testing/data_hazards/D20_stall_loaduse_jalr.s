# D20: load-use stall when jalr jumps through a register just loaded from memory.
.data
buf:    .word 0x11223344, -22, 33, 0x7FFFFFFF, 0x80000000, 0x000000FF, 0xFFFF8001, 5
out:    .space 64
targets: .word J1, J2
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

    la    s2, targets
    addi  s8, zero, 1
    addi  s9, zero, 2
    lw    t0, 0(s2)
    jalr  ra, 0(t0)
    addi  s11, s11, 1
    addi  s11, s11, 1
J1: lw    t1, 4(s2)
    jalr  x0, 0(t1)
    addi  s11, s11, 1
J2: sw    ra, 0(s1)
    sw    s11, 4(s1)
    wfi
