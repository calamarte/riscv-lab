.global _start

.data
    buffer: .space 16
    result: .byte 0, 10         # resultado + newline

.text
_start:
    # Leer entrada
    li a7, 63
    li a0, 0
    la a1, buffer
    li a2, 16
    ecall

    # Parsear
    la t0, buffer
    lbu t1, 0(t0)          # primer digito ASCII
    lbu t2, 1(t0)          # operador
    lbu t3, 2(t0)          # segundo digito ASCII

    addi t1, t1, -48       # ASCII a numero
    addi t3, t3, -48

    # Switch operador
    li t4, 43              # '+'
    beq t2, t4, op_add
    li t4, 45              # '-'
    beq t2, t4, op_sub
    li t4, 38              # '&'
    beq t2, t4, op_and
    j salir                # operador no reconocido

op_add:
    add t5, t1, t3
    j imprimir
op_sub:
    sub t5, t1, t3
    j imprimir
op_and:
    and t5, t1, t3
    j imprimir

imprimir:
    # Convertir resultado a ASCII
    addi t5, t5, 48
    la t0, result
    sb t5, 0(t0)

    # Write
    li a7, 64
    li a0, 1
    la a1, result
    li a2, 2               # digito + newline
    ecall

salir:
    li a0, 0
    li a7, 93
    ecall
