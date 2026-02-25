# =============================================================================
# Ejercicio 03: Potencia recursiva
# =============================================================================
#
# Objetivo: Recursion con dos parametros.
#
# Tarea:
#   Implementa potencia(base, exp) que calcule base^exp.
#   potencia(a, 0) = 1
#   potencia(a, n) = a * potencia(a, n-1)
#
#   Usa la funcion 'multiplicar' proporcionada.
#   potencia(3, 4) = 81
#
# Verificar:
#   make run-03_potencia
#   => Exit code: 81
#
# =============================================================================

.global _start

.text
_start:
    li a0, 3            # base
    li a1, 4            # exponente
    jal potencia

    li a7, 93
    ecall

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
potencia:
    # a0 = base, a1 = exponente
    # Caso base: exp == 0 -> return 1
    # Caso recursivo: return base * potencia(base, exp-1)

    ret
