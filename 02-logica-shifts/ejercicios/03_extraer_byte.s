# =============================================================================
# Ejercicio 03: Extraer un byte de un word
# =============================================================================
#
# Objetivo: Combinar shifts y AND para aislar bytes.
#
# Tarea:
#   Dado el valor 0x12345678 en t0, extrae el segundo byte (0x56)
#   y dejalo en a0.
#
#   Layout de bytes (little-endian en registro):
#     Byte 3  Byte 2  Byte 1  Byte 0
#     0x12    0x34    0x56    0x78
#
#   Pista: Desplaza a la derecha para mover el byte deseado a la posicion
#          baja, luego usa AND con 0xFF para aislar solo ese byte.
#
# Verificar:
#   make run-03_extraer_byte
#   => Exit code: 86  (0x56 = 86 decimal)
#
# Instrucciones: srli, andi
# =============================================================================

.global _start

.text
_start:
    li t0, 0x12345678

    # --- TU CODIGO AQUI ---
    # Extrae byte 1 (0x56) y dejalo en a0


    li a7, 93
    ecall
