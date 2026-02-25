# =============================================================================
# Ejercicio 04: Clasificar un numero
# =============================================================================
#
# Objetivo: Implementar multiples rangos con branches encadenados.
#
# Tarea:
#   Dado un numero N en t0 (0-100), clasifica en categorias:
#     - N < 25:   a0 = 1  (bajo)
#     - N < 50:   a0 = 2  (medio-bajo)
#     - N < 75:   a0 = 3  (medio-alto)
#     - N >= 75:  a0 = 4  (alto)
#
# Verificar:
#   make run-04_clasificar
#   Con t0 = 10  => Exit code: 1
#   Con t0 = 35  => Exit code: 2
#   Con t0 = 60  => Exit code: 3
#   Con t0 = 80  => Exit code: 4
#
# Instrucciones: slti + bnez, o cadena de blt
# =============================================================================

.global _start

.text
_start:
    li t0, 60           # Cambia para probar

    # --- TU CODIGO AQUI ---


    li a7, 93
    ecall
