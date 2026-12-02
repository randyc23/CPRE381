# D12: load followed immediately by a store of the loaded value (ForwardM:
# MEM/WB -> MEM store data). No stall. Covers sw, sh and sb, then reads back.
# Also a load whose value is stored two instructions later (ForwardB = 01 in EX).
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
    sw    t0, 0(s1)
    lh    t1, 24(s0)
    sh    t1, 4(s1)
    lbu   t2, 20(s0)
    sb    t2, 9(s1)
    lb    t3, 20(s0)
    sw    t3, 12(s1)
    lw    t4, 16(s0)
    sw    t4, 16(s1)
    lw    s8, 28(s0)
    addi  s9, zero, 1
    sw    s8, 20(s1)
    addi  s5, zero, 1
    lw    t5, 0(s1)
    lw    t6, 4(s1)
    lw    s2, 8(s1)
    lw    s3, 12(s1)
    lw    s4, 16(s1)
    lw    s10, 20(s1)
    wfi
