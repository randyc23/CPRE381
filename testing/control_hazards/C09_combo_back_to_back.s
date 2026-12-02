# C09 (combination): control instructions back to back. A taken branch whose
# wrong-path slots hold a jal and a taken branch (must not redirect), a jump whose
# target is a taken branch, two not-taken branches then a taken one, a branch
# to the next instruction, and a chain of taken branches.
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

    li    a1, 6
    beq   zero, zero, T1
    jal   ra, BAD
    beq   zero, zero, BAD
T1: jal   ra, T2
    addi  s11, s11, 1
T2: beq   a0, a0, T3
    addi  s11, s11, 1
    addi  s11, s11, 1
T3: bne   a0, a0, BAD
    beq   a0, a1, BAD
    blt   a0, a1, T4
    addi  s11, s11, 1
T4: beq   zero, zero, T5
T5: bne   a0, a1, T6
    addi  s11, s11, 1
T6: bge   a1, a0, T7
    j     BAD
T7: sw    s11, 0(s1)
    sw    ra, 4(s1)
    j     END
BAD: addi s11, s11, 100
    sw    s11, 8(s1)
END: wfi
