# D22: cases that must NOT stall after a load (expect LOADUSE = 0):
# store data (ForwardM), an I-type immediate whose bits look like the loaded rd,
# lui/auipc/jal (no source registers, bits [19:15] chosen to equal rd), rd = x0, independent.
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
    lw    t1, 4(s0)
    addi  t2, a0, 6
    lw    t3, 8(s0)
    lui   s2, 0xE0
    lw    t4, 12(s0)
    auipc s3, 0xE8
    lw    t5, 16(s0)
    jal   ra, N1
    addi  s11, s11, 1
N1: lw    zero, 0(s0)
    add   t6, zero, zero
    lw    s4, 20(s0)
    add   s5, a0, a1
    addi  s6, zero, 1
    addi  s7, zero, 2
    addi  s8, zero, 3
    sw    t1, 4(s1)
    sw    t2, 8(s1)
    sw    t5, 12(s1)
    sw    s4, 16(s1)
    sw    s11, 20(s1)
    wfi
