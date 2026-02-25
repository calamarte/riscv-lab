.global _start

.data
    datos: .word 1, 2, 3, 4, 5
    n:     .word 5

.text
_start:
    la t0, datos         # left = &datos[0]
    la t5, n
    lw t5, 0(t5)         # N = 5

    # right = &datos[N-1] = base + (N-1)*4
    addi t5, t5, -1      # N-1
    slli t5, t5, 2       # (N-1)*4
    add t1, t0, t5       # right = base + (N-1)*4

loop:
    bge t0, t1, done     # while (left < right)

    # swap *left, *right
    lw t2, 0(t0)         # t2 = *left
    lw t3, 0(t1)         # t3 = *right
    sw t3, 0(t0)         # *left = t3
    sw t2, 0(t1)         # *right = t2

    addi t0, t0, 4       # left++
    addi t1, t1, -4      # right--
    j loop

done:
    la t0, datos
    lw a0, 0(t0)         # a0 = datos[0] = 5

    li a7, 93
    ecall
