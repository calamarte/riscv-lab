.global _start

.text
_start:
    li a0, 5
    jal factorial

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

factorial:
    # Caso base
    li t0, 1
    ble a0, t0, fact_base

    # Prologo
    addi sp, sp, -16
    sw ra, 12(sp)
    sw s0, 8(sp)

    mv s0, a0           # s0 = n
    addi a0, a0, -1     # a0 = n-1
    jal factorial        # a0 = factorial(n-1)

    # multiplicar: a0 = s0 * a0
    mv a1, a0           # a1 = factorial(n-1)
    mv a0, s0           # a0 = n
    jal multiplicar     # a0 = n * factorial(n-1)

    # Epilogo
    lw ra, 12(sp)
    lw s0, 8(sp)
    addi sp, sp, 16
    ret

fact_base:
    li a0, 1
    ret
