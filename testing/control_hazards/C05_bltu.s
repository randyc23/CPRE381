# C05: bltu. Forward cases: bltu a0(5), a2(-6 (0xFFFFFFFA)) -> taken, bltu a2(-6 (0xFFFFFFFA)), a0(5) -> not taken, bltu a0(5), a1(5) -> not taken, bltu a0(5), a3(7) -> taken, bltu zero(0), a0(5) -> taken.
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
    bltu  a0, a2, T1
    addi  s11, s11, 1
    sw    s11, 36(s1)
T1: addi  t0, zero, 1
    bltu  a2, a0, BAD
    addi  t0, zero, 2
    bltu  a0, a1, BAD
    addi  t0, zero, 3
    bltu  a0, a3, T4
    addi  s11, s11, 1
    sw    s11, 48(s1)
T4: addi  t0, zero, 4
    bltu  zero, a0, T5
    addi  s11, s11, 1
    sw    s11, 52(s1)
T5: addi  t0, zero, 5
LOOP: addi t6, t6, 1
    bltu  t6, a5, LOOP
    sw    t0, 0(s1)
    sw    t6, 4(s1)
    sw    s11, 8(s1)
    j     END
BAD: addi s11, s11, 100
    sw    s11, 12(s1)
END: wfi
