.global _start

.data
    datos: .word 23, 7, 89, 45, 12, 56
    n:     .word 6

.text
_start:
    la a0, datos
    la t0, n
    lw a1, 0(t0)
    li a2, 45
    jal buscar

    li a7, 93
    ecall

buscar:
    li t0, 0             # i = 0
    mv t1, a0            # ptr = &array[0]

loop:
    bge t0, a1, not_found
    lw t2, 0(t1)        # t2 = array[i]
    beq t2, a2, found   # if (t2 == valor_buscado)
    addi t1, t1, 4      # ptr++
    addi t0, t0, 1      # i++
    j loop

found:
    mv a0, t0            # return i
    ret

not_found:
    li a0, -1            # return -1
    ret
