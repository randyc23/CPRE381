# D01: EX/MEM -> EX forwarding on rs1 (ForwardA = 10), distance 1.
# Each instruction uses the previous result as rs1; rs2 is an old register.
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
    add   t1, t0, a1
    addi  t2, t1, -1
    slli  t3, t2, 2
    sub   t4, t3, a2
    xor   t5, t4, a4
    slt   t6, t5, a1
    or    s2, t6, a3
    sltu  s3, s2, a0
    sra   s4, s3, a2
    addi  s5, zero, 1
    addi  s6, zero, 2
    addi  s7, zero, 3
    sw    t1, 0(s1)
    sw    t5, 4(s1)
    sw    s2, 8(s1)
    sw    s4, 12(s1)
    wfi
