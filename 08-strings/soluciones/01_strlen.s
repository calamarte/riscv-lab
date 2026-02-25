.global _start

.data
    texto: .string "Hola Mundo!"

.text
_start:
    la a0, texto
    jal strlen

    li a7, 93
    ecall

strlen:
    mv t0, a0           # puntero actual
    li a0, 0            # contador = 0

loop:
    lbu t1, 0(t0)       # cargar byte
    beqz t1, done       # si null, fin
    addi a0, a0, 1      # contador++
    addi t0, t0, 1      # ptr++
    j loop

done:
    ret
