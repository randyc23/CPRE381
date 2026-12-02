# D18: load-use stalls when a loaded pointer is the base address of the next
# load or store (rs1 used in EX for the address).
.data
buf:    .word 0x11223344, -22, 33, 0x7FFFFFFF, 0x80000000, 0x000000FF, 0xFFFF8001, 5
out:    .space 64
ptrs:   .word out, buf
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

    la    s2, ptrs
    addi  s8, zero, 1
    addi  s9, zero, 2
    lw    t0, 0(s2)
    sw    a0, 0(t0)
    lw    t1, 4(s2)
    lw    t2, 8(t1)
    lw    t3, 0(s2)
    sb    a4, 5(t3)
    lw    t4, 0(s2)
    lw    t5, 4(t4)
    addi  s5, zero, 1
    addi  s6, zero, 2
    addi  s7, zero, 3
    sw    t2, 8(s1)
    sw    t5, 12(s1)
    wfi
