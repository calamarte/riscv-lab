.global _start

.data
    secreto:  .word 42
    prompt:   .string "? "
    mayor:    .string ">\n"
    menor:    .string "<\n"
    correcto: .string "!\n"
    buffer:   .space 16

.text
_start:
    la t0, secreto
    lw s0, 0(t0)            # s0 = numero secreto

game_loop:
    # Imprimir prompt "? "
    li a7, 64
    li a0, 1
    la a1, prompt
    li a2, 2
    ecall

    # Leer entrada
    li a7, 63
    li a0, 0
    la a1, buffer
    li a2, 16
    ecall
    mv s1, a0               # s1 = bytes leidos

    # Parsear numero (puede ser 1 o 2 digitos)
    la t0, buffer
    li s2, 0                 # numero = 0

parse:
    lbu t1, 0(t0)
    li t2, 48               # '0'
    blt t1, t2, parse_done
    li t2, 57               # '9'
    bgt t1, t2, parse_done

    # numero = numero * 10 + digito
    # numero * 10 = numero * 8 + numero * 2
    slli t2, s2, 3           # * 8
    slli t3, s2, 1           # * 2
    add s2, t2, t3           # * 10

    addi t1, t1, -48         # ASCII a numero
    add s2, s2, t1           # + digito

    addi t0, t0, 1
    j parse

parse_done:
    # Comparar con secreto
    beq s2, s0, acierto
    bgt s2, s0, muy_alto

    # Muy bajo
    li a7, 64
    li a0, 1
    la a1, menor
    li a2, 2
    ecall
    j game_loop

muy_alto:
    li a7, 64
    li a0, 1
    la a1, mayor
    li a2, 2
    ecall
    j game_loop

acierto:
    li a7, 64
    li a0, 1
    la a1, correcto
    li a2, 2
    ecall

    li a0, 0
    li a7, 93
    ecall
