.global _start

.text
_start:
    li t0, 0x12345678

    srli a0, t0, 8      # Desplazar 8 bits a la derecha -> 0x00123456
    andi a0, a0, 0xFF   # Aislar byte bajo -> 0x56 = 86

    li a7, 93
    ecall
