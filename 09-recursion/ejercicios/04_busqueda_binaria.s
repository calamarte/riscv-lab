# =============================================================================
# Ejercicio 04: Busqueda binaria recursiva
# =============================================================================
#
# Objetivo: Recursion con logica de particion.
#
# Tarea:
#   Implementa busqueda binaria recursiva en un array ORDENADO.
#     a0 = puntero al array
#     a1 = indice izquierdo (low)
#     a2 = indice derecho (high)
#     a3 = valor buscado
#   Devuelve:
#     Indice del elemento en a0, o -1 si no se encuentra.
#
#   Algoritmo:
#     if low > high: return -1
#     mid = (low + high) / 2   (usa shift right para dividir entre 2)
#     if array[mid] == target: return mid
#     if array[mid] > target: buscar en [low, mid-1]
#     else: buscar en [mid+1, high]
#
# Verificar:
#   make run-04_busqueda_binaria
#   => Exit code: 4  (el 45 esta en indice 4)
#
# =============================================================================

.global _start

.data
    datos: .word 3, 7, 12, 23, 45, 56, 67, 89
    n:     .word 8

.text
_start:
    la a0, datos
    li a1, 0            # low
    li a2, 7            # high (N-1)
    li a3, 45           # buscar 45
    jal bsearch

    li a7, 93
    ecall

# --- IMPLEMENTA ESTA FUNCION ---
bsearch:
    # a0 = array, a1 = low, a2 = high, a3 = target
    # Devolver indice en a0 o -1

    ret
