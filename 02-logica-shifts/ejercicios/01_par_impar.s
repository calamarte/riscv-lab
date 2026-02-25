# =============================================================================
# Ejercicio 01: Par o impar
# =============================================================================
#
# Objetivo: Usar AND para comprobar el bit menos significativo.
#
# Tarea:
#   Dado un numero en t0, determina si es par o impar.
#   - Si es par:   a0 = 0
#   - Si es impar: a0 = 1
#
# Pista: El bit 0 de un numero indica si es par (0) o impar (1).
#        Usa AND con mascara 1 para extraer ese bit.
#
# Verificar:
#   make run-01_par_impar
#   Con t0=7 => Exit code: 1 (impar)
#   Con t0=42 => Exit code: 0 (par)
#
# Instrucciones nuevas: andi
# =============================================================================

.global _start

.text
_start:
    li t0, 7            # Prueba con 7 (impar) -- cambia a 42 para probar par

    # --- TU CODIGO AQUI ---


    li a7, 93
    ecall
