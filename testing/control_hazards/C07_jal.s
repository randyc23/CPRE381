# C07: jal forward with link, j (rd = x0) forward, jal backward, jal into t1,
# and jal to the very next instruction (offset +4: the flushed slot is the correct path).
.data
out:    .space 64
.text
main:
    la    s1, out
    li    s11, 0
    li    a0, 5
    li    a1, 5
    li    a2, -6
    li    a3, 7
    li    a4, 1
    li    a5, 3
    li    a6, 2
    li    t6, 0

    jal   ra, F1
    addi  s11, s11, 1
    sw    s11, 40(s1)
F1: sw    ra, 0(s1)
    j     F2
    addi  s11, s11, 1
    addi  s11, s11, 1
B1: addi  t0, t0, 1
    jal   t1, F3
    addi  s11, s11, 1
F2: li    t0, 0
    jal   x0, B1
    addi  s11, s11, 1
    addi  s11, s11, 1
F3: sw    t1, 4(s1)
    sw    t0, 8(s1)
    jal   s2, F4
F4: sw    s2, 12(s1)
    sw    s11, 16(s1)
    wfi
