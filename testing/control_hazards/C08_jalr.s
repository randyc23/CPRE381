# C08: jalr as call/return (ret), indirect call, odd target (bit 0 cleared),
# computed jump-table target, and rd == rs1 (target uses the old value).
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

    jal   ra, FUNC1
    sw    a0, 0(s1)
    la    t0, FUNC2
    jalr  ra, 0(t0)
    sw    a0, 4(s1)
    la    t1, T3
    jalr  x0, 1(t1)
    addi  s11, s11, 1
    addi  s11, s11, 1
T3: la    t2, TABLE
    li    t3, 2
    slli  t3, t3, 2
    add   t2, t2, t3
    jalr  x0, 0(t2)
    addi  s11, s11, 1
TABLE: j  CASE0
    j     CASE1
    j     CASE2
CASE0: addi s11, s11, 10
    j     DONE
CASE1: addi s11, s11, 20
    j     DONE
CASE2: li t4, 42
    j     DONE
DONE: la  t5, R1
    jalr  t5, 0(t5)
    addi  s11, s11, 1
R1: sw    t5, 8(s1)
    sw    t4, 12(s1)
    sw    s11, 16(s1)
    j     END
FUNC1: li a0, 111
    ret
    addi  s11, s11, 1
FUNC2: li a0, 222
    jalr  x0, 0(ra)
    addi  s11, s11, 1
END: wfi
