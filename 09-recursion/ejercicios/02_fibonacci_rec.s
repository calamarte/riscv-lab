# =============================================================================
# Ejercicio 02: Fibonacci recursivo
# =============================================================================
#
# Objetivo: Recursion doble (una funcion que se llama a si misma DOS veces).
#
# Tarea:
#   Implementa fib(n) recursivamente.
#   fib(0) = 0
#   fib(1) = 1
#   fib(n) = fib(n-1) + fib(n-2)
#
#   Nota: Este es MUY ineficiente (O(2^n)) pero es un buen ejercicio
#   para practicar manejo del stack con doble recursion.
#
#   Para la doble recursion necesitas guardar el resultado de fib(n-1)
#   en un saved register antes de llamar a fib(n-2).
#
# Verificar:
#   make run-02_fibonacci_rec
#   => Exit code: 55  (fib(10) = 55)
#
# =============================================================================

.global _start

.text
_start:
    li a0, 10
    jal fib

    li a7, 93
    ecall

# --- IMPLEMENTA ESTA FUNCION ---
fib:
    # Caso base: fib(0) = 0, fib(1) = 1
    # Caso recursivo:
    #   1. Guardar ra, s0, s1 en stack
    #   2. s0 = n
    #   3. fib(n-1) -> guardar resultado en s1
    #   4. fib(n-2) -> a0 = fib(n-2)
    #   5. a0 = s1 + a0
    #   6. Restaurar y retornar

    ret
