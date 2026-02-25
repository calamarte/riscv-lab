# =============================================================================
# Ejercicio 02: Funcion signo
# =============================================================================
#
# Objetivo: Implementar un if-elif-else con multiples branches.
#
# Tarea:
#   Dado un numero en t0, calcula la funcion signo:
#     - Si t0 < 0:  a0 = -1
#     - Si t0 == 0: a0 = 0
#     - Si t0 > 0:  a0 = 1
#
#   Prueba con t0 = -5 (exit code sera 255 porque -1 mod 256 = 255)
#
# Verificar:
#   make run-02_signo
#   Con t0 = -5  => Exit code: 255  (-1 como unsigned byte)
#   Con t0 = 0   => Exit code: 0
#   Con t0 = 10  => Exit code: 1
#
# Instrucciones: bltz, bgtz, beqz, j
# =============================================================================

.global _start

.text
_start:
    li t0, -5           # Cambia este valor para probar

    # --- TU CODIGO AQUI ---


    li a7, 93
    ecall
