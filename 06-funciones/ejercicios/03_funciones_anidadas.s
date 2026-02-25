# =============================================================================
# Ejercicio 03: Funciones anidadas
# =============================================================================
#
# Objetivo: Guardar ra en el stack cuando una funcion llama a otra.
#
# Tarea:
#   Implementa 'distancia' que calcule |a - b| llamando a 'abs'.
#   distancia(a0=10, a1=25) => |10-25| = |-15| = 15
#
#   'distancia' debe:
#   1. Guardar ra en el stack (porque va a llamar a abs, que sobreescribe ra)
#   2. Calcular a - b
#   3. Llamar a abs
#   4. Restaurar ra del stack
#   5. Retornar
#
# Verificar:
#   make run-03_funciones_anidadas
#   => Exit code: 15
#
# Instrucciones: addi sp, sw ra, lw ra
# =============================================================================

.global _start

.text
_start:
    li a0, 10
    li a1, 25
    jal distancia

    li a7, 93
    ecall

# Funcion abs (ya implementada)
abs:
    bgez a0, abs_pos
    neg a0, a0
abs_pos:
    ret

# --- IMPLEMENTA ESTA FUNCION ---
distancia:
    # 1. Prologo: guardar ra en el stack
    # 2. Calcular a0 = a0 - a1
    # 3. Llamar a abs
    # 4. Epilogo: restaurar ra
    # 5. ret

    ret
