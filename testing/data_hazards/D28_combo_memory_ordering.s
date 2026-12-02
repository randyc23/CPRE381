# D28 (combination): store then load of the same address, partial stores
# followed by full loads, and a store of just-loaded data (ForwardM) read back.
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

    sw    a0, 0(s1)
    lw    t0, 0(s1)
    add   t1, t0, t0
    sb    a4, 1(s1)
    lw    t2, 0(s1)
    sh    a3, 2(s1)
    lhu   t3, 2(s1)
    lw    t4, 0(s1)
    sw    t4, 4(s1)
    lw    t5, 4(s1)
    sub   t6, t5, t4
    addi  s5, zero, 1
    addi  s6, zero, 2
    addi  s7, zero, 3
    sw    t1, 8(s1)
    sw    t2, 12(s1)
    sw    t3, 16(s1)
    sw    t6, 20(s1)
    wfi
