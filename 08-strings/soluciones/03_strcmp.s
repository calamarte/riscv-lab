.global _start

.data
    str1: .string "RISCV"
    str2: .string "RISCV"

.text
_start:
    la a0, str1
    la a1, str2
    jal strcmp

    li a7, 93
    ecall

strcmp:
    mv t0, a0           # ptr1
    mv t1, a1           # ptr2

loop:
    lbu t2, 0(t0)       # c1
    lbu t3, 0(t1)       # c2
    bne t2, t3, diff    # si c1 != c2, salir con diferencia
    beqz t2, equal      # si c1 == 0 (y c2 tambien), son iguales
    addi t0, t0, 1
    addi t1, t1, 1
    j loop

diff:
    sub a0, t2, t3      # return c1 - c2
    ret

equal:
    li a0, 0             # return 0
    ret
