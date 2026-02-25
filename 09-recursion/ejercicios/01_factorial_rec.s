# =============================================================================
# Ejercicio 01: Factorial recursivo
# =============================================================================
#
# Objetivo: Tu primera funcion recursiva.
#
# Tarea:
#   Implementa factorial(n) recursivamente.
#   factorial(0) = 1
#   factorial(n) = n * factorial(n-1)
#
#   Como no tenemos MUL, incluimos una funcion auxiliar 'multiplicar'
#   que ya esta implementada. Usala con:
#     mv a0, <primer_operando>
#     mv a1, <segundo_operando>
#     jal multiplicar
#     # resultado en a0
#
# Verificar:
#   make run-01_factorial_rec
#   => Exit code: 120  (5! = 120)
#
# =============================================================================

.global _start

.text
_start:
    li a0, 5
    jal factorial

    li a7, 93
    ecall

# Funcion auxiliar: a0 = a0 * a1 (ya implementada)
multiplicar:
    mv t0, a0
    li a0, 0
mul_loop:
    beqz a1, mul_done
    add a0, a0, t0
    addi a1, a1, -1
    j mul_loop
mul_done:
    ret

# --- IMPLEMENTA ESTA FUNCION ---
factorial:
    # Caso base: si a0 <= 1, devolver 1
    # Caso recursivo:
    #   1. Guardar ra y s0 en stack
    #   2. Guardar n en s0
    #   3. Llamar a factorial(n-1)
    #   4. Llamar a multiplicar(n, factorial(n-1))
    #   5. Restaurar y retornar

    ret
