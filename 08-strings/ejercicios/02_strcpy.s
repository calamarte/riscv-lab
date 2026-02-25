# =============================================================================
# Ejercicio 02: strcpy
# =============================================================================
#
# Objetivo: Copiar bytes uno a uno hasta el terminador null.
#
# Tarea:
#   Copia el string 'origen' al buffer 'destino'.
#   Debe incluir el terminador null.
#   Pon el primer byte de 'destino' en a0 para verificar.
#
# Verificar:
#   make run-02_strcpy
#   => Exit code: 72  (0x48 = 'H')
#
# =============================================================================

.global _start

.data
    origen:  .string "Hola"
    destino: .space 16

.text
_start:
    la a0, destino
    la a1, origen

    # --- TU CODIGO AQUI ---
    # Copia desde a1 hacia a0, byte a byte, hasta copiar el null


    # Verificar
    la t0, destino
    lbu a0, 0(t0)       # 'H' = 72

    li a7, 93
    ecall
