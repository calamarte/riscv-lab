.global _start

.data
    var_x: .word 10
    var_y: .word 20

.text
_start:
    la t0, var_x
    la t1, var_y

    lw t2, 0(t0)        # t2 = var_x = 10
    lw t3, 0(t1)        # t3 = var_y = 20

    sw t3, 0(t0)        # var_x = 20
    sw t2, 0(t1)        # var_y = 10

    lw a0, 0(t0)        # a0 = var_x = 20

    li a7, 93
    ecall
