# Test de verificacion del entorno
# Resultado esperado: exit code 42

.global _start

.text
_start:
    li a0, 42       # exit code = 42
    li a7, 93       # syscall exit
    ecall
