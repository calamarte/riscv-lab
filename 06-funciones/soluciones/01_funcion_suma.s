.global _start

.text
_start:
    li a0, 12
    li a1, 18
    jal sumar

    li a7, 93
    ecall

sumar:
    add a0, a0, a1
    ret
