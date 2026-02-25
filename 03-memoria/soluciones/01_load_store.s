.global _start

.data
    num_a:     .word 30
    num_b:     .word 25
    resultado: .word 0

.text
_start:
    la t0, num_a
    lw t1, 0(t0)        # t1 = 30

    la t0, num_b
    lw t2, 0(t0)        # t2 = 25

    add t3, t1, t2      # t3 = 55

    la t0, resultado
    sw t3, 0(t0)        # mem[resultado] = 55

    lw a0, 0(t0)        # a0 = 55

    li a7, 93
    ecall
