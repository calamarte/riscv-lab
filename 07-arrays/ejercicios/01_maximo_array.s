# =============================================================================
# Ejercicio 01: Maximo de un array
# =============================================================================
#
# Objetivo: Recorrer un array buscando el valor maximo.
#
# Tarea:
#   Implementa la funcion 'array_max' que recibe:
#     a0 = direccion del array
#     a1 = numero de elementos
#   Y devuelve el maximo en a0.
#
# Verificar:
#   make run-01_maximo_array
#   => Exit code: 89
#
# =============================================================================

.global _start

.data
    datos: .word 23, 7, 89, 45, 12, 56, 3, 67
    n:     .word 8

.text
_start:
    la a0, datos
    la t0, n
    lw a1, 0(t0)
    jal array_max

    li a7, 93
    ecall

# --- IMPLEMENTA ESTA FUNCION ---
array_max:
    # a0 = puntero al array
    # a1 = numero de elementos
    # Devolver el maximo en a0

    ret
