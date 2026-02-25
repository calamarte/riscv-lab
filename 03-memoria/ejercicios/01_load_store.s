# =============================================================================
# Ejercicio 01: Load y Store basico
# =============================================================================
#
# Objetivo: Practicar acceso basico a memoria con lw/sw.
#
# Tarea:
#   1. Carga el valor de 'num_a' en un registro
#   2. Carga el valor de 'num_b' en otro registro
#   3. Sumalos
#   4. Guarda el resultado en 'resultado'
#   5. Vuelve a cargar 'resultado' en a0 para verificar
#
# Verificar:
#   make run-01_load_store
#   => Exit code: 55
#
# Instrucciones nuevas: la, lw, sw
# =============================================================================

.global _start

.data
    num_a:     .word 30
    num_b:     .word 25
    resultado: .word 0

.text
_start:
    # --- TU CODIGO AQUI ---


    li a7, 93
    ecall
