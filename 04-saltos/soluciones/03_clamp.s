.global _start

.text
_start:
    li t0, 5
    li t1, 10           # min
    li t2, 50           # max

    blt t0, t1, usar_min    # if t0 < min
    blt t2, t0, usar_max    # if max < t0 (es decir, t0 > max)
    mv a0, t0               # else: valor esta en rango
    j fin
usar_min:
    mv a0, t1
    j fin
usar_max:
    mv a0, t2
fin:
    li a7, 93
    ecall
