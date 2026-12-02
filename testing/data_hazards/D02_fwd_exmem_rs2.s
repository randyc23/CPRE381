# D02: EX/MEM -> EX forwarding on rs2 (ForwardB = 10), distance 1.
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
    add   t1, a1, t0
    sub   t2, a1, t1
    and   t3, a4, t2
    or    t4, a3, t3
    sll   t5, a2, t4
    slt   t6, a0, t5
    sltu  s2, a3, t6
    xor   s3, a4, s2
    srl   s4, a3, s3
    addi  s5, zero, 1
    addi  s6, zero, 2
    addi  s7, zero, 3
    sw    t2, 0(s1)
    sw    t5, 4(s1)
    sw    s3, 8(s1)
    sw    s4, 12(s1)
    wfi
