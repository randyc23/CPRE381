# D15: jal / jalr link value (PC+4) used by the first instruction at the target.
# Because taken jumps flush two slots, the link is always 3+ cycles old there,
# so the EX/MEM link forward (s_fwd_MEM = PC+4) is never needed; the register file supplies it.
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

    jal   ra, F1
    addi  s11, s11, 1
    addi  s11, s11, 1
F1: addi  t0, ra, 0
    add   t1, ra, ra
    la    t2, F2
    jalr  s2, 0(t2)
    addi  s11, s11, 1
F2: sub   t3, s2, t0
    sw    t0, 0(s1)
    sw    t1, 4(s1)
    sw    t3, 8(s1)
    sw    s11, 12(s1)
    wfi
