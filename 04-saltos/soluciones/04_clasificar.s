.global _start

.text
_start:
    li t0, 60

    li t1, 25
    blt t0, t1, bajo        # if t0 < 25

    li t1, 50
    blt t0, t1, medio_bajo  # if t0 < 50

    li t1, 75
    blt t0, t1, medio_alto  # if t0 < 75

    # t0 >= 75
    li a0, 4
    j fin
bajo:
    li a0, 1
    j fin
medio_bajo:
    li a0, 2
    j fin
medio_alto:
    li a0, 3
fin:
    li a7, 93
    ecall
