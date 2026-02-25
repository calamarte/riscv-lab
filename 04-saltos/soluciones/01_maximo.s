.global _start

.text
_start:
    li t0, 42
    li t1, 17

    bge t0, t1, t0_mayor  # if t0 >= t1, t0 es mayor
    mv a0, t1              # else: a0 = t1
    j fin
t0_mayor:
    mv a0, t0              # a0 = t0
fin:
    li a7, 93
    ecall
