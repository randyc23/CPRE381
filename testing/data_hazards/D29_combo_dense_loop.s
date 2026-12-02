# D29 (combination): running prefix sum over buf in a loop. Every iteration
# uses EX/MEM and MEM/WB forwarding, a load-use stall, store base and data
# forwarding and a forwarded branch operand; ends with a ForwardM store.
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

    li    t0, 0
    li    t1, 6
    li    t2, 0
LOOP: slli t3, t0, 2
    add   t4, s0, t3
    lw    t5, 0(t4)
    add   t2, t2, t5
    add   t6, s1, t3
    sw    t2, 0(t6)
    addi  t0, t0, 1
    blt   t0, t1, LOOP
    lw    s2, 20(s1)
    sw    s2, 32(s1)
    wfi
