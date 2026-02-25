# =============================================================================
# Ejercicio 03: Clamp (limitar valor)
# =============================================================================
#
# Objetivo: Combinar multiples condiciones.
#
# Tarea:
#   Dado un valor en t0, limitalo entre min=10 y max=50.
#   - Si t0 < 10:  a0 = 10
#   - Si t0 > 50:  a0 = 50
#   - Si no:       a0 = t0
#
# Verificar:
#   make run-03_clamp
#   Con t0 = 5   => Exit code: 10
#   Con t0 = 30  => Exit code: 30
#   Con t0 = 99  => Exit code: 50
#
# Instrucciones: blt, bgt (pseudo), j
# =============================================================================

.global _start

.text
_start:
    li t0, 5            # Cambia para probar otros valores
    li t1, 10           # min
    li t2, 50           # max

    # --- TU CODIGO AQUI ---


    li a7, 93
    ecall
