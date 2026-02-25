.global _start

.data
    numeros: .word 1, 2, 3, 4, 5

.text
_start:
    la t0, numeros
    li a0, 0             # acumulador

    lw t1, 0(t0)         # numeros[0] = 1
    add a0, a0, t1

    lw t1, 4(t0)         # numeros[1] = 2
    add a0, a0, t1

    lw t1, 8(t0)         # numeros[2] = 3
    add a0, a0, t1

    lw t1, 12(t0)        # numeros[3] = 4
    add a0, a0, t1

    lw t1, 16(t0)        # numeros[4] = 5
    add a0, a0, t1       # a0 = 15

    li a7, 93
    ecall
