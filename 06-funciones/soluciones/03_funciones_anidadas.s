.global _start

.text
_start:
    li a0, 10
    li a1, 25
    jal distancia

    li a7, 93
    ecall

abs:
    bgez a0, abs_pos
    neg a0, a0
abs_pos:
    ret

distancia:
    # Prologo
    addi sp, sp, -16
    sw ra, 12(sp)

    # a0 = a0 - a1 = 10 - 25 = -15
    sub a0, a0, a1

    # Llamar a abs(-15)
    jal abs             # a0 = 15

    # Epilogo
    lw ra, 12(sp)
    addi sp, sp, 16
    ret
