.global _start

.text
_start:
    li t0, 0b00001010   # 10

    ori  t0, t0, 0x1    # SET bit 0   -> 0b00001011 = 11
    andi t0, t0, -3     # CLEAR bit 1 -> AND con ~(1<<1) = ...11111101 = -3 -> 0b00001001 = 9
    xori t0, t0, 0x8    # TOGGLE bit 3 -> XOR con 1<<3 -> 0b00000001 = 1

    mv a0, t0
    li a7, 93
    ecall
