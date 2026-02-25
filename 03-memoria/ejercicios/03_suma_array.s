# =============================================================================
# Ejercicio 03: Suma de un array
# =============================================================================
#
# Objetivo: Recorrer un array en memoria y sumar sus elementos.
#
# Tarea:
#   Suma todos los elementos del array 'numeros' (5 elementos).
#   Guarda el resultado en a0.
#
#   Pista: Cada word ocupa 4 bytes, asi que para avanzar al siguiente
#   elemento usa offset+4: lw t0, 0(t1), lw t0, 4(t1), lw t0, 8(t1)...
#
#   Puedes hacerlo desenrollado (sin bucle) ya que aun no hemos visto bucles.
#
# Verificar:
#   make run-03_suma_array
#   => Exit code: 15  (1+2+3+4+5)
#
# Instrucciones: la, lw con offsets
# =============================================================================

.global _start

.data
    numeros: .word 1, 2, 3, 4, 5

.text
_start:
    # --- TU CODIGO AQUI ---


    li a7, 93
    ecall
