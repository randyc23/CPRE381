# C01: beq. Forward cases: beq a0(5), a1(5) -> taken, beq a0(5), a2(-6 (0xFFFFFFFA)) -> not taken, beq a2(-6 (0xFFFFFFFA)), a2(-6 (0xFFFFFFFA)) -> taken, beq a0(5), a3(7) -> not taken, beq zero(0), zero(0) -> taken.
# Then a backward loop that is taken twice and falls through once.
# Taken branches are followed by wrong-path instructions (addi s11 and a store) that must be squashed;
# not-taken branches point at BAD, which would add 100 to s11.
.data
out:    .space 64
.text
main:
    la    s1, out
    li    s11, 0
    li    a0, 5
    li    a1, 5
    li    a2, -6
    li    a3, 7
    li    a4, 1
    li    a5, 3
    li    a6, 2
    li    t6, 0
    beq   a0, a1, T1
    addi  s11, s11, 1
    sw    s11, 36(s1)
T1: addi  t0, zero, 1
    beq   a0, a2, BAD
    addi  t0, zero, 2
    beq   a2, a2, T3
    addi  s11, s11, 1
    sw    s11, 44(s1)
T3: addi  t0, zero, 3
    beq   a0, a3, BAD
    addi  t0, zero, 4
    beq   zero, zero, T5
    addi  s11, s11, 1
    sw    s11, 52(s1)
T5: addi  t0, zero, 5
LOOP: addi t6, t6, 1
    slti  t5, t6, 3
    beq   t5, a4, LOOP
    sw    t0, 0(s1)
    sw    t6, 4(s1)
    sw    s11, 8(s1)
    j     END
BAD: addi s11, s11, 100
    sw    s11, 12(s1)
END: wfi
