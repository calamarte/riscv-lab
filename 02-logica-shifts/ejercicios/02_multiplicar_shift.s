# =============================================================================
# Ejercicio 02: Multiplicar con shifts
# =============================================================================
#
# Objetivo: Usar shift left para multiplicar sin instruccion MUL.
#
# Tarea:
#   RV32I base NO tiene instruccion de multiplicacion (eso es la extension M).
#   Calcula t0 * 10 usando solo shifts y sumas.
#
#   Pista: 10 = 8 + 2 = (1 << 3) + (1 << 1)
#   Asi que: t0 * 10 = (t0 << 3) + (t0 << 1)
#
#   Usa t0 = 5, resultado esperado = 50
#
# Verificar:
#   make run-02_multiplicar_shift
#   => Exit code: 50
#
# Instrucciones nuevas: slli
# =============================================================================

.global _start

.text
_start:
    li t0, 5

    # --- TU CODIGO AQUI ---
    # Calcula t0 * 10 y deja el resultado en a0


    li a7, 93
    ecall
