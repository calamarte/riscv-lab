# =============================================================================
# Ejercicio 04: Multiples argumentos
# =============================================================================
#
# Objetivo: Usar saved registers para preservar valores entre llamadas.
#
# Tarea:
#   Implementa 'suma_abs' que calcule |a| + |b| + |c|.
#   Recibe tres argumentos en a0, a1, a2.
#
#   El problema: cada llamada a abs sobreescribe a0. Necesitas guardar
#   los resultados parciales en registros s0-s11 (que se preservan entre
#   llamadas) y guardarlos/restaurarlos del stack.
#
#   suma_abs(-5, 3, -8) = 5 + 3 + 8 = 16
#
# Verificar:
#   make run-04_multiples_args
#   => Exit code: 16
#
# Instrucciones: uso de s0, s1, stack frame completo
# =============================================================================

.global _start

.text
_start:
    li a0, -5
    li a1, 3
    li a2, -8
    jal suma_abs

    li a7, 93
    ecall

abs:
    bgez a0, abs_pos
    neg a0, a0
abs_pos:
    ret

# --- IMPLEMENTA ESTA FUNCION ---
suma_abs:
    # Prologo: guardar ra, s0, s1, s2 en el stack
    #   addi sp, sp, -16
    #   sw ra, 12(sp)
    #   sw s0, 8(sp)
    #   sw s1, 4(sp)
    #   sw s2, 0(sp)
    #
    # Guardar a1, a2 en saved registers antes de llamar a abs(a0)
    # Llamar a abs(a0), guardar resultado
    # Llamar a abs(a1_original), guardar resultado
    # Llamar a abs(a2_original), sumar todo
    #
    # Epilogo: restaurar ra, s0, s1, s2 y liberar stack

    ret
