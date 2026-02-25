# =============================================================================
# Ejercicio 02: Invertir array in-place
# =============================================================================
#
# Objetivo: Modificar un array usando dos punteros (inicio y fin).
#
# Tarea:
#   Invierte el array 'datos' in-place.
#   [1, 2, 3, 4, 5] -> [5, 4, 3, 2, 1]
#
#   Algoritmo:
#     left = &array[0], right = &array[N-1]
#     while (left < right):
#         swap(*left, *right)
#         left += 4, right -= 4
#
#   Al final, pon datos[0] en a0 para verificar.
#
# Verificar:
#   make run-02_invertir_array
#   => Exit code: 5
#
# =============================================================================

.global _start

.data
    datos: .word 1, 2, 3, 4, 5
    n:     .word 5

.text
_start:
    la a0, datos
    la t0, n
    lw a1, 0(t0)

    # --- TU CODIGO AQUI ---
    # Invierte el array in-place


    # Verificar: datos[0] debe ser 5
    la t0, datos
    lw a0, 0(t0)

    li a7, 93
    ecall
