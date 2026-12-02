# D23 (combination): load-use stall followed by EX/MEM and MEM/WB forwarding
# of the stalled instruction's result, and back-to-back load-use pairs.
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
    add   t1, t0, a0
    add   t2, t1, t0
    sub   t3, t2, t1
    lw    t4, 4(s0)
    lw    t5, 8(s0)
    add   t6, t4, t5
    sub   s2, t6, t4
    xor   s3, s2, t6
    addi  s5, zero, 1
    addi  s6, zero, 2
    addi  s7, zero, 3
    sw    t3, 0(s1)
    sw    s3, 4(s1)
    wfi
