# =============================================================================
# Ejercicio 03: Busqueda lineal
# =============================================================================
#
# Objetivo: Buscar un elemento y devolver su indice.
#
# Tarea:
#   Implementa 'buscar' que recibe:
#     a0 = puntero al array
#     a1 = numero de elementos
#     a2 = valor a buscar
#   Devuelve en a0:
#     - El indice del elemento si lo encuentra (0-based)
#     - -1 si no lo encuentra (exit code sera 255)
#
# Verificar:
#   make run-03_busqueda_lineal
#   => Exit code: 3  (el 45 esta en el indice 3)
#
# =============================================================================

.global _start

.data
    datos: .word 23, 7, 89, 45, 12, 56
    n:     .word 6

.text
_start:
    la a0, datos
    la t0, n
    lw a1, 0(t0)
    li a2, 45           # buscar el 45
    jal buscar

    li a7, 93
    ecall

# --- IMPLEMENTA ESTA FUNCION ---
buscar:
    # a0 = puntero, a1 = N, a2 = valor buscado
    # Devolver indice en a0, o -1

    ret
