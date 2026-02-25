.global _start

.text
_start:
    li a0, -5
    li a1, 3
    li a2, -8
    jal suma_abs

    li a7, 93
    ecall

abs:
    bgez a0, abs_pos
    neg a0, a0
abs_pos:
    ret

suma_abs:
    # Prologo
    addi sp, sp, -16
    sw ra, 12(sp)
    sw s0, 8(sp)
    sw s1, 4(sp)
    sw s2, 0(sp)

    # Guardar args en saved registers
    mv s1, a1           # s1 = 3
    mv s2, a2           # s2 = -8

    # abs(a0) -- a0 ya es -5
    jal abs
    mv s0, a0           # s0 = 5

    # abs(s1)
    mv a0, s1
    jal abs
    add s0, s0, a0      # s0 = 5 + 3 = 8

    # abs(s2)
    mv a0, s2
    jal abs
    add a0, s0, a0      # a0 = 8 + 8 = 16

    # Epilogo
    lw ra, 12(sp)
    lw s0, 8(sp)
    lw s1, 4(sp)
    lw s2, 0(sp)
    addi sp, sp, 16
    ret
