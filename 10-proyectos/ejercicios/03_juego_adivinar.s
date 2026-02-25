# =============================================================================
# Proyecto 03: Juego de adivinar el numero
# =============================================================================
#
# Objetivo: Programa interactivo con bucle de juego.
#
# Tarea:
#   El programa tiene un numero secreto (hardcoded, p.ej. 42).
#   En cada ronda:
#   1. Imprime un prompt "? "
#   2. Lee un numero de 1-2 digitos de stdin
#   3. Si es mayor que el secreto, imprime ">\n" (muy alto)
#   4. Si es menor, imprime "<\n" (muy bajo)
#   5. Si es igual, imprime "!\n" (correcto) y termina
#
# Ejemplo de sesion (stdin/stdout):
#   ? 50
#   >
#   ? 25
#   <
#   ? 42
#   !
#
# Componentes:
#   - Bucle de juego principal
#   - Parseo de numero multi-digito de stdin
#   - Comparaciones y output condicional
#
# Nota: Este es el proyecto mas completo. Necesitas:
#   - Funcion para leer un numero (read + parse)
#   - Funcion para imprimir un string (write)
#   - Logica del juego con bucle
#
# =============================================================================

.global _start

.data
    secreto:  .word 42
    prompt:   .string "? "
    mayor:    .string ">\n"
    menor:    .string "<\n"
    correcto: .string "!\n"
    buffer:   .space 16

.text
_start:
    # --- TU CODIGO AQUI ---


    li a0, 0
    li a7, 93
    ecall
