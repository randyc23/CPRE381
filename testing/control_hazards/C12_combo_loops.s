# C12 (combination): nested loops (bne/blt), early exit with beq, a do-while
# counting down with bge, and an unsigned loop with bltu.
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

    li    t0, 0
    li    s2, 0
OUTER: li t1, 0
INNER: add s2, s2, t1
    addi  t1, t1, 1
    blt   t1, a5, INNER
    addi  t0, t0, 1
    bne   t0, a5, OUTER
    li    t2, 0
L2: addi  t2, t2, 1
    beq   t2, a3, EXIT
    j     L2
EXIT: li  t3, 4
    li    s3, 0
L3: add   s3, s3, t3
    addi  t3, t3, -1
    bge   t3, zero, L3
    li    t4, 0
L4: addi  t4, t4, 1
    bltu  t4, a5, L4
    sw    s2, 0(s1)
    sw    t2, 4(s1)
    sw    s3, 8(s1)
    sw    t4, 12(s1)
    wfi
