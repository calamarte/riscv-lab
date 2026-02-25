.global _start

.data
    origen:  .string "Hola"
    destino: .space 16

.text
_start:
    la a0, destino       # dst
    la a1, origen        # src

copy_loop:
    lbu t0, 0(a1)       # t0 = *src
    sb t0, 0(a0)        # *dst = t0
    beqz t0, copy_done  # si null, hemos terminado
    addi a0, a0, 1      # dst++
    addi a1, a1, 1      # src++
    j copy_loop

copy_done:
    la t0, destino
    lbu a0, 0(t0)       # 'H' = 72

    li a7, 93
    ecall
