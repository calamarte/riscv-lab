# =============================================================================
# Ejercicio 04: Copiar bytes
# =============================================================================
#
# Objetivo: Usar lb/sb para copiar datos byte a byte.
#
# Tarea:
#   Copia los 4 bytes de 'origen' a 'destino'.
#   Al final carga el primer byte de 'destino' en a0 para verificar.
#
# Verificar:
#   make run-04_copiar_bytes
#   => Exit code: 65  (0x41 = 'A')
#
# Instrucciones nuevas: lb (o lbu), sb
# =============================================================================

.global _start

.data
    origen:  .byte 0x41, 0x42, 0x43, 0x44   # 'A', 'B', 'C', 'D'
    destino: .byte 0, 0, 0, 0

.text
_start:
    # --- TU CODIGO AQUI ---


    li a7, 93
    ecall
