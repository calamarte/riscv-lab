.global _start

.data
    input:   .space 64
    array:   .space 40
    outchar: .byte 0
    space:   .byte 32           # ' '
    newline: .byte 10           # '\n'

.text
_start:
    # Leer entrada
    li a7, 63
    li a0, 0
    la a1, input
    li a2, 64
    ecall
    mv s0, a0               # s0 = bytes leidos

    # Parsear digitos (ignorar espacios y newlines)
    la t0, input             # puntero a input
    la t1, array             # puntero a array
    li s1, 0                 # contador de elementos
    add s2, t0, s0           # fin del input

parse_loop:
    bge t0, s2, parse_done
    lbu t2, 0(t0)
    addi t0, t0, 1

    # Comprobar si es digito: '0' (48) <= t2 <= '9' (57)
    li t3, 48
    blt t2, t3, parse_loop
    li t3, 57
    bgt t2, t3, parse_loop

    # Es un digito
    addi t2, t2, -48         # ASCII a numero
    sw t2, 0(t1)             # guardar en array
    addi t1, t1, 4
    addi s1, s1, 1
    j parse_loop

parse_done:
    # Bubble sort
    la s3, array
    li t0, 0                 # i = 0

outer:
    addi t6, s1, -1
    bge t0, t6, print_array

    li t1, 0                 # j = 0
    sub t6, t6, t0           # limit = N-1-i

inner:
    bge t1, t6, next_i

    slli t2, t1, 2
    add t2, s3, t2           # &array[j]
    lw t3, 0(t2)             # array[j]
    lw t4, 4(t2)             # array[j+1]

    ble t3, t4, no_swap
    sw t4, 0(t2)
    sw t3, 4(t2)
no_swap:
    addi t1, t1, 1
    j inner

next_i:
    addi t0, t0, 1
    j outer

print_array:
    la s3, array
    li s4, 0                 # i = 0

print_loop:
    bge s4, s1, print_nl

    # Convertir numero a ASCII
    slli t0, s4, 2
    add t0, s3, t0
    lw t1, 0(t0)
    addi t1, t1, 48
    la t2, outchar
    sb t1, 0(t2)

    # Imprimir digito
    li a7, 64
    li a0, 1
    la a1, outchar
    li a2, 1
    ecall

    # Imprimir espacio (si no es el ultimo)
    addi t0, s4, 1
    bge t0, s1, skip_space

    li a7, 64
    li a0, 1
    la a1, space
    li a2, 1
    ecall

skip_space:
    addi s4, s4, 1
    j print_loop

print_nl:
    li a7, 64
    li a0, 1
    la a1, newline
    li a2, 1
    ecall

    li a0, 0
    li a7, 93
    ecall
