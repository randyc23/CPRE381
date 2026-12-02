# D25 (combination): linked-list walk. Each loaded pointer is the next load's
# base (stall), the loaded value feeds an add (stall), and the loop branch
# depends on a load (stall) and is taken backward.
.data
buf:    .word 0x11223344, -22, 33, 0x7FFFFFFF, 0x80000000, 0x000000FF, 0xFFFF8001, 5
out:    .space 64
list:   .word n1, 5
n1:     .word n2, 7
n2:     .word 0, 9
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

    la    t0, list
    li    s2, 0
LOOP: lw  t1, 4(t0)
    add   s2, s2, t1
    lw    t0, 0(t0)
    bne   t0, zero, LOOP
    sw    s2, 0(s1)
    wfi
