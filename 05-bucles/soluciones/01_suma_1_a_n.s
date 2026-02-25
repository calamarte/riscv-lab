.global _start

.text
_start:
    li t0, 10           # N
    li t1, 1            # i = 1
    li a0, 0            # sum = 0

loop:
    bgt t1, t0, fin     # while (i <= N)
    add a0, a0, t1      # sum += i
    addi t1, t1, 1      # i++
    j loop

fin:
    li a7, 93
    ecall
