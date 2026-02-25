.global _start

.text
_start:
    li t0, 10           # N
    li t1, 0            # prev = F(0)
    li t2, 1            # curr = F(1)
    li t3, 0            # i = 0

    beqz t0, es_cero    # caso especial: F(0) = 0

loop:
    addi t3, t3, 1
    bge t3, t0, done    # while (i < N)
    add t4, t1, t2      # next = prev + curr
    mv t1, t2           # prev = curr
    mv t2, t4           # curr = next
    j loop

done:
    mv a0, t2           # a0 = F(N)
    j fin

es_cero:
    li a0, 0

fin:
    li a7, 93
    ecall
