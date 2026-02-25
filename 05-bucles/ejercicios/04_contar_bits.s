# =============================================================================
# Ejercicio 04: Contar bits a 1 (popcount)
# =============================================================================
#
# Objetivo: Combinar bucles con operaciones de bits.
#
# Tarea:
#   Dado un numero en t0, cuenta cuantos bits estan a 1.
#   t0 = 0b11011010 = 218 -> tiene 5 bits a 1
#
# Pista: En cada iteracion, extrae el bit menos significativo (AND con 1),
#        sumalo al contador, y desplaza el numero a la derecha (SRL).
#        Repite hasta que el numero sea 0.
#
# Verificar:
#   make run-04_contar_bits
#   => Exit code: 5
#
# Instrucciones: andi, srli, bucle
# =============================================================================

.global _start

.text
_start:
    li t0, 218          # 0b11011010 -> 5 bits a 1

    # --- TU CODIGO AQUI ---
    # Numero de bits a 1 en a0


    li a7, 93
    ecall
