# D26 (combination): ALU-computed address + load + store of the loaded value:
# ForwardA (MEM/WB) on the store base and ForwardM on the store data in the same store.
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

    addi  t0, s1, 8
    lw    t1, 0(s0)
    sw    t1, 0(t0)
    addi  t2, s1, 12
    lw    t3, 4(s0)
    sw    t3, 0(t2)
    add   t4, s1, zero
    lw    t5, 8(s0)
    sw    t5, 4(t4)
    addi  s5, zero, 1
    addi  s6, zero, 2
    lw    t6, 8(s1)
    lw    s2, 12(s1)
    lw    s3, 4(s1)
    wfi
