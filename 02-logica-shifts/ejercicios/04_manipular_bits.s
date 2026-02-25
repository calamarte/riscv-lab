# =============================================================================
# Ejercicio 04: Manipulacion de bits
# =============================================================================
#
# Objetivo: Practicar set, clear y toggle de bits individuales.
#
# Tarea:
#   Partiendo de t0 = 0b00001010 (10 decimal):
#
#   1. SET bit 0    -> t0 debe valer 0b00001011 (11)
#   2. CLEAR bit 1  -> t0 debe valer 0b00001001 (9)
#   3. TOGGLE bit 3 -> t0 debe valer 0b00000001 (1)
#
#   Deja el resultado final en a0.
#
# Pistas:
#   SET bit N:    OR con (1 << N)
#   CLEAR bit N:  AND con NOT(1 << N)  -- o usa una mascara invertida
#   TOGGLE bit N: XOR con (1 << N)
#
# Verificar:
#   make run-04_manipular_bits
#   => Exit code: 1
#
# Instrucciones: ori, andi, xori (o sus versiones con registro)
# =============================================================================

.global _start

.text
_start:
    li t0, 0b00001010   # valor inicial = 10

    # --- TU CODIGO AQUI ---
    # 1. SET bit 0
    # 2. CLEAR bit 1
    # 3. TOGGLE bit 3
    # Resultado final en a0


    li a7, 93
    ecall
