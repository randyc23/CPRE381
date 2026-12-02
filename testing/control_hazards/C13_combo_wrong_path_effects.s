# C13 (combination): every kind of side effect on a wrong path must be squashed:
# a store, a wfi (would halt early), a load-use pair, a jal and a taken branch.
# The value read back from out must be 0 (the wrong-path store never happened).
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

    beq   zero, zero, T1
    sw    a0, 0(s1)
    wfi
T1: jal   x0, T2
    lw    t0, 0(s0)
    add   t1, t0, t0
T2: bne   a0, a1, T3
    jal   ra, BAD
    beq   zero, zero, BAD
T3: la    t2, T4
    jalr  x0, 0(t2)
    addi  s11, s11, 1
    sw    s11, 0(s1)
T4: lw    t3, 0(s1)
    sw    t3, 8(s1)
    sw    s11, 4(s1)
    j     END
BAD: addi s11, s11, 100
    sw    s11, 12(s1)
END: wfi
