# =============================================================================
# Ejercicio 03: Swap de registros
# =============================================================================
#
# Objetivo: Intercambiar valores entre registros usando un temporal.
#
# Tarea:
#   1. Carga 10 en t0 y 20 en t1
#   2. Intercambia los valores (t0 debe quedar con 20 y t1 con 10)
#   3. Pon el valor de t0 en a0 para verificar
#
# Pista: Necesitas un tercer registro como auxiliar (por ejemplo t2).
#
# Verificar:
#   make run-03_swap
#   => Exit code: 20
#
# Instrucciones nuevas: mv
# =============================================================================

.global _start

.text
_start:
    li t0, 10
    li t1, 20

    # --- TU CODIGO AQUI: intercambia t0 y t1 ---


    # Verificar: t0 debe valer 20
    mv a0, t0
    li a7, 93
    ecall
