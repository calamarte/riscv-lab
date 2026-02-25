# =============================================================================
# Ejercicio 01: Suma de 1 a N
# =============================================================================
#
# Objetivo: Implementar tu primer bucle.
#
# Tarea:
#   Calcula la suma de todos los numeros del 1 al N (N=10).
#   1 + 2 + 3 + ... + 10 = 55
#
# Verificar:
#   make run-01_suma_1_a_n
#   => Exit code: 55
#
# Patron: while loop con contador
# =============================================================================

.global _start

.text
_start:
    li t0, 10           # N = 10

    # --- TU CODIGO AQUI ---
    # Resultado en a0


    li a7, 93
    ecall
