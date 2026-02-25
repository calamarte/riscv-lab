# =============================================================================
# Ejercicio 04: Expresion aritmetica
# =============================================================================
#
# Objetivo: Combinar varias operaciones aritmeticas.
#
# Tarea:
#   Calcula la expresion:  resultado = (a + b) - (c + d)
#   Donde: a=30, b=20, c=15, d=5
#
#   Resultado esperado: (30+20) - (15+5) = 50 - 20 = 30
#
# Pista: Usa registros temporales para los resultados parciales.
#
# Verificar:
#   make run-04_expresion
#   => Exit code: 30
#
# Instrucciones: li, add, sub
# =============================================================================

.global _start

.text
_start:
    # --- TU CODIGO AQUI ---


    # El resultado debe estar en a0
    li a7, 93
    ecall
