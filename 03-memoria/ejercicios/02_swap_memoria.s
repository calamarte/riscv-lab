# =============================================================================
# Ejercicio 02: Swap en memoria
# =============================================================================
#
# Objetivo: Intercambiar dos valores almacenados en memoria.
#
# Tarea:
#   Intercambia los valores de 'var_x' y 'var_y' en memoria.
#   Al final, var_x debe contener 20 y var_y debe contener 10.
#   Pon el nuevo valor de var_x en a0 para verificar.
#
# Verificar:
#   make run-02_swap_memoria
#   => Exit code: 20
#
# Instrucciones: la, lw, sw
# =============================================================================

.global _start

.data
    var_x: .word 10
    var_y: .word 20

.text
_start:
    # --- TU CODIGO AQUI ---


    li a7, 93
    ecall
