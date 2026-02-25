.global _start

.text
_start:
    li t0, 25       # a = 25
    li t1, 17       # b = 17
    add a0, t0, t1  # a0 = 25 + 17 = 42

    li a7, 93
    ecall
