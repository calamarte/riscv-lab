# =============================================================================
# Ejercicio 01: Funcion hoja - suma
# =============================================================================
#
# Objetivo: Crear tu primera funcion con jal/ret.
#
# Tarea:
#   Implementa la funcion 'sumar' que reciba dos argumentos (a0, a1)
#   y devuelva su suma en a0.
#
#   Como es una "leaf function" (no llama a otras funciones), no necesitas
#   tocar el stack.
#
# Verificar:
#   make run-01_funcion_suma
#   => Exit code: 30
#
# Instrucciones nuevas: jal, ret (jalr zero, 0(ra))
# =============================================================================

.global _start

.text
_start:
    li a0, 12
    li a1, 18
    jal sumar           # llamar a sumar(12, 18), resultado en a0

    # a0 ya tiene el resultado
    li a7, 93
    ecall

# --- IMPLEMENTA ESTA FUNCION ---
sumar:
    # a0 = primer argumento
    # a1 = segundo argumento
    # Devolver a0 + a1 en a0

    ret
