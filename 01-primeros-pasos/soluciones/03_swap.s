.global _start

.text
_start:
    li t0, 10
    li t1, 20

    # Swap usando registro auxiliar
    mv t2, t0       # t2 = t0 (backup)
    mv t0, t1       # t0 = t1
    mv t1, t2       # t1 = t2 (valor original de t0)

    mv a0, t0       # a0 = 20
    li a7, 93
    ecall
