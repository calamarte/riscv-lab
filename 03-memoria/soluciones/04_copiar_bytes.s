.global _start

.data
    origen:  .byte 0x41, 0x42, 0x43, 0x44
    destino: .byte 0, 0, 0, 0

.text
_start:
    la t0, origen
    la t1, destino

    lbu t2, 0(t0)
    sb  t2, 0(t1)

    lbu t2, 1(t0)
    sb  t2, 1(t1)

    lbu t2, 2(t0)
    sb  t2, 2(t1)

    lbu t2, 3(t0)
    sb  t2, 3(t1)

    # Verificar: cargar primer byte de destino
    lbu a0, 0(t1)       # a0 = 0x41 = 65

    li a7, 93
    ecall
