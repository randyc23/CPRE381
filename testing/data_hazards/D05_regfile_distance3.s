# D05: distance 3, no forwarding. The register file writes on the falling
# edge, so ID reads the value WB writes in the same cycle (ForwardA/B = 00).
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

    addi  t0, a0, 5
    addi  s8, zero, 1
    addi  s9, zero, 2
    add   t1, t0, a1
    addi  s8, zero, 3
    addi  s9, zero, 4
    sub   t2, a1, t1
    addi  s8, zero, 5
    addi  s9, zero, 6
    and   t3, t2, t1
    addi  s5, zero, 1
    addi  s6, zero, 2
    addi  s7, zero, 3
    sw    t1, 0(s1)
    sw    t2, 4(s1)
    sw    t3, 8(s1)
    wfi
