.global _start

.text
_start:
    li t0, 7
    andi a0, t0, 1      # a0 = bit 0 de t0 (1 si impar, 0 si par)

    li a7, 93
    ecall
