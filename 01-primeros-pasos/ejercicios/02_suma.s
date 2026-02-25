# =============================================================================
# Ejercicio 02: Suma
# =============================================================================
#
# Objetivo: Usar registros y la instruccion 'add'.
#
# Tarea:
#   1. Carga el valor 25 en t0
#   2. Carga el valor 17 en t1
#   3. Suma t0 + t1 y guarda el resultado en a0
#   4. Sal del programa (a0 ya contiene el exit code)
#
# Verificar:
#   make run-02_suma
#   => Exit code: 42
#
# Instrucciones nuevas: add
# =============================================================================

.global _start

.text
_start:
    # --- TU CODIGO AQUI ---


    # Salir
    li a7, 93
    ecall
