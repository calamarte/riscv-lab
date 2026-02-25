# =============================================================================
# Ejercicio 03: Fibonacci
# =============================================================================
#
# Objetivo: Bucle con dos variables de estado.
#
# Tarea:
#   Calcula el N-esimo numero de Fibonacci (N=10, contando desde 0).
#   F(0)=0, F(1)=1, F(2)=1, F(3)=2, F(4)=3, F(5)=5, ...
#   F(10) = 55
#
# Pista: Mantén dos registros (prev y curr) y en cada iteracion:
#        next = prev + curr; prev = curr; curr = next;
#
# Verificar:
#   make run-03_fibonacci
#   => Exit code: 55
#
# =============================================================================

.global _start

.text
_start:
    li t0, 10           # N = 10

    # --- TU CODIGO AQUI ---
    # F(N) en a0


    li a7, 93
    ecall
