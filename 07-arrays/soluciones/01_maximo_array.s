.global _start

.data
    datos: .word 23, 7, 89, 45, 12, 56, 3, 67
    n:     .word 8

.text
_start:
    la a0, datos
    la t0, n
    lw a1, 0(t0)
    jal array_max

    li a7, 93
    ecall

array_max:
    lw t0, 0(a0)        # max = array[0]
    li t1, 1             # i = 1
    addi a0, a0, 4       # avanzar puntero al segundo elemento

loop:
    bge t1, a1, done     # while (i < N)
    lw t2, 0(a0)         # t2 = array[i]
    ble t2, t0, skip     # if (t2 > max)
    mv t0, t2            #   max = t2
skip:
    addi a0, a0, 4       # ptr++
    addi t1, t1, 1       # i++
    j loop

done:
    mv a0, t0            # return max
    ret
