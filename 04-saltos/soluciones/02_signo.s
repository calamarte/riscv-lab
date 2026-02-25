.global _start

.text
_start:
    li t0, -5

    bltz t0, negativo
    bgtz t0, positivo
    # t0 == 0
    li a0, 0
    j fin
negativo:
    li a0, -1
    j fin
positivo:
    li a0, 1
fin:
    li a7, 93
    ecall
