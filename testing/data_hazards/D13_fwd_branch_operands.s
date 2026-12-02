# D13: branch compare operands forwarded from EX/MEM and MEM/WB on rs1 and rs2,
# taken and not taken. Wrong-path instructions add to s11, which must stay 0.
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

    addi  t0, a0, 0
    beq   t0, a0, B1
    addi  s11, s11, 1
    addi  s11, s11, 1
B1: addi  t1, zero, 20
    bne   a1, t1, BAD
    addi  t2, zero, 3
    addi  s8, zero, 1
    blt   t2, a2, BAD
    addi  t3, zero, -4
    addi  s9, zero, 2
    bge   a0, t3, B2
    addi  s11, s11, 1
    addi  s11, s11, 1
B2: addi  t4, a3, 0
    addi  t5, zero, 1
    bltu  t5, t4, B3
    addi  s11, s11, 1
B3: sw    s11, 0(s1)
    j     END
BAD: addi s11, s11, 100
    sw    s11, 4(s1)
END: wfi
