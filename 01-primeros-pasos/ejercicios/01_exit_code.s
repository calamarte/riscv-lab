# =============================================================================
# Ejercicio 01: Exit code
# =============================================================================
#
# Objetivo: Familiarizarte con la estructura basica de un programa RISC-V.
#
# Tarea:
#   El programa debe terminar con exit code 7.
#   Usa 'li' para cargar el valor y 'ecall' para la syscall exit.
#
# Verificar:
#   make run-01_exit_code
#   => Exit code: 7
#
# Instrucciones nuevas: li, ecall
# =============================================================================

.global _start

.text
_start:
    # --- TU CODIGO AQUI ---


    # Salir (syscall exit = 93)
    li a7, 93
    ecall
