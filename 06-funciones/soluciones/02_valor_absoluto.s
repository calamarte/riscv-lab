.global _start

.text
_start:
    li a0, -15
    jal abs

    li a7, 93
    ecall

abs:
    bgez a0, positivo
    neg a0, a0          # a0 = -a0
positivo:
    ret
