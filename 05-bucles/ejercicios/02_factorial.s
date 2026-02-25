# =============================================================================
# Ejercicio 02: Factorial
# =============================================================================
#
# Objetivo: Bucle con multiplicacion simulada.
#
# Tarea:
#   Calcula N! (factorial de N) donde N=5.
#   5! = 5 * 4 * 3 * 2 * 1 = 120
#
#   Como RV32I no tiene MUL, necesitas implementar la multiplicacion
#   con un bucle de sumas: a * b = a + a + a + ... (b veces)
#
# Pista: Haz un bucle externo para el factorial y un bucle interno
#        para la multiplicacion.
#
# Verificar:
#   make run-02_factorial
#   => Exit code: 120
#
# Instrucciones: bucles anidados
# =============================================================================

.global _start

.text
_start:
    li t0, 5            # N = 5

    # --- TU CODIGO AQUI ---
    # Resultado en a0


    li a7, 93
    ecall
