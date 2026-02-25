.global _start

.text
_start:
    li a0, 3
    li a1, 4
    jal potencia

    li a7, 93
    ecall

multiplicar:
    mv t0, a0
    li a0, 0
mul_loop:
    beqz a1, mul_done
    add a0, a0, t0
    addi a1, a1, -1
    j mul_loop
mul_done:
    ret

potencia:
    # Caso base: exp == 0 -> return 1
    beqz a1, pot_base

    # Prologo
    addi sp, sp, -16
    sw ra, 12(sp)
    sw s0, 8(sp)
    sw s1, 4(sp)

    mv s0, a0           # s0 = base
    mv s1, a1           # s1 = exp

    mv a0, s0           # a0 = base
    addi a1, s1, -1     # a1 = exp - 1
    jal potencia         # a0 = potencia(base, exp-1)

    mv a1, a0           # a1 = potencia(base, exp-1)
    mv a0, s0           # a0 = base
    jal multiplicar     # a0 = base * potencia(base, exp-1)

    lw ra, 12(sp)
    lw s0, 8(sp)
    lw s1, 4(sp)
    addi sp, sp, 16
    ret

pot_base:
    li a0, 1
    ret
