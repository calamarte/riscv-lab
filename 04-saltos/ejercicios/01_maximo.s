# =============================================================================
# Ejercicio 01: Maximo de dos numeros
# =============================================================================
#
# Objetivo: Usar branches para tomar decisiones.
#
# Tarea:
#   Dados dos numeros en t0 y t1, pon el mayor en a0.
#
# Verificar:
#   make run-01_maximo
#   => Exit code: 42
#
# Instrucciones nuevas: bge (o blt), j
# =============================================================================

.global _start

.text
_start:
    li t0, 42
    li t1, 17

    # --- TU CODIGO AQUI ---
    # Si t0 >= t1, a0 = t0. Si no, a0 = t1.


    li a7, 93
    ecall
