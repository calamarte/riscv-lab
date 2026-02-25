# =============================================================================
# Ejercicio 01: strlen
# =============================================================================
#
# Objetivo: Recorrer un string contando caracteres.
#
# Tarea:
#   Implementa 'strlen' que recibe un puntero a string en a0
#   y devuelve su longitud (sin contar el null) en a0.
#
# Verificar:
#   make run-01_strlen
#   => Exit code: 11  (longitud de "Hola Mundo!")
#
# =============================================================================

.global _start

.data
    texto: .string "Hola Mundo!"

.text
_start:
    la a0, texto
    jal strlen

    li a7, 93
    ecall

# --- IMPLEMENTA ESTA FUNCION ---
strlen:
    # a0 = puntero al string
    # Devolver longitud en a0

    ret
