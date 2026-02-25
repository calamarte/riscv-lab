.global _start

.text
_start:
    li t0, 218          # numero
    li a0, 0            # contador de bits

loop:
    beqz t0, fin        # while (numero != 0)
    andi t1, t0, 1      # t1 = bit menos significativo
    add a0, a0, t1      # contador += bit
    srli t0, t0, 1      # numero >>= 1
    j loop

fin:
    li a7, 93
    ecall
