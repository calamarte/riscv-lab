.global _start

.text
_start:
    li t0, 5

    slli t1, t0, 3      # t1 = t0 * 8 = 40
    slli t2, t0, 1      # t2 = t0 * 2 = 10
    add a0, t1, t2      # a0 = 40 + 10 = 50

    li a7, 93
    ecall
