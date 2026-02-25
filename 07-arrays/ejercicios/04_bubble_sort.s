# =============================================================================
# Ejercicio 04: Bubble sort
# =============================================================================
#
# Objetivo: Implementar un algoritmo de ordenamiento.
#
# Tarea:
#   Ordena el array 'datos' de menor a mayor usando bubble sort.
#
#   Algoritmo:
#     for i = 0 to N-2:
#       for j = 0 to N-2-i:
#         if array[j] > array[j+1]:
#           swap(array[j], array[j+1])
#
#   Al final, pon datos[0] en a0 para verificar.
#
# Pista: Este es el ejercicio mas complejo del modulo. Necesitas dos
#        bucles anidados y acceso a memoria con offsets calculados.
#
# Verificar:
#   make run-04_bubble_sort
#   => Exit code: 3  (el menor elemento)
#
# =============================================================================

.global _start

.data
    datos: .word 23, 7, 89, 45, 12, 56, 3, 67
    n:     .word 8

.text
_start:
    la s0, datos
    la t0, n
    lw s1, 0(t0)        # N = 8

    # --- TU CODIGO AQUI ---
    # Ordena datos[] con bubble sort


    # Verificar: datos[0] debe ser el menor
    lw a0, 0(s0)

    li a7, 93
    ecall
