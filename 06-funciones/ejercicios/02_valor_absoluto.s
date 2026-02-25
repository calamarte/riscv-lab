# =============================================================================
# Ejercicio 02: Valor absoluto
# =============================================================================
#
# Objetivo: Funcion con logica condicional.
#
# Tarea:
#   Implementa la funcion 'abs' que devuelva el valor absoluto de a0.
#   - Si a0 >= 0, devolver a0
#   - Si a0 < 0, devolver -a0
#
#   Pista: Para negar un numero: sub a0, zero, a0  (o la pseudo: neg a0, a0)
#
# Verificar:
#   make run-02_valor_absoluto
#   => Exit code: 15  (abs(-15) = 15)
#
# Instrucciones nuevas: neg (pseudo: sub rd, zero, rs)
# =============================================================================

.global _start

.text
_start:
    li a0, -15
    jal abs

    li a7, 93
    ecall

# --- IMPLEMENTA ESTA FUNCION ---
abs:
    # Devolver |a0| en a0

    ret
