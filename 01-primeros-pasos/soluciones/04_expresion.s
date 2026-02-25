.global _start

.text
_start:
    li t0, 30           # a = 30
    li t1, 20           # b = 20
    li t2, 15           # c = 15
    li t3, 5            # d = 5

    add t4, t0, t1      # t4 = a + b = 50
    add t5, t2, t3      # t5 = c + d = 20
    sub a0, t4, t5      # a0 = 50 - 20 = 30

    li a7, 93
    ecall
