.global _start

.data
    texto: .string "Hola Mundo 123!"
    len = . - texto - 1

.text
_start:
    la t0, texto

loop:
    lbu t1, 0(t0)
    beqz t1, print       # fin de cadena

    # Comprobar si es minuscula: 'a' (97) <= t1 <= 'z' (122)
    li t2, 97
    blt t1, t2, skip     # < 'a', no convertir
    li t2, 122
    bgt t1, t2, skip     # > 'z', no convertir

    addi t1, t1, -32     # convertir a mayuscula
    sb t1, 0(t0)         # guardar

skip:
    addi t0, t0, 1
    j loop

print:
    li a7, 64
    li a0, 1
    la a1, texto
    li a2, len
    ecall

    li a0, 0
    li a7, 93
    ecall
