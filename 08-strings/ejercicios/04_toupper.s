# =============================================================================
# Ejercicio 04: toupper (in-place)
# =============================================================================
#
# Objetivo: Modificar caracteres de un string basandose en rango ASCII.
#
# Tarea:
#   Convierte todas las letras minusculas del string a mayusculas, in-place.
#   Los caracteres que no son letras minusculas se dejan igual.
#
#   Recuerda: 'a'=97, 'z'=122, 'A'=65. Diferencia = 32.
#   Para convertir: c_upper = c_lower - 32
#
#   Despues de convertir, imprime el resultado por stdout con write syscall.
#
# Verificar:
#   make run-04_toupper
#   => Imprime: HOLA MUNDO 123!
#   => Exit code: 0
#
# =============================================================================

.global _start

.data
    texto: .string "Hola Mundo 123!"
    len = . - texto - 1          # longitud sin el null

.text
_start:
    la a0, texto

    # --- TU CODIGO AQUI ---
    # 1. Recorre el string byte a byte
    # 2. Si el byte esta entre 'a' (97) y 'z' (122), resta 32
    # 3. Guarda el byte modificado en la misma posicion


    # Imprimir resultado
    li a7, 64           # write
    li a0, 1            # stdout
    la a1, texto
    li a2, len
    ecall

    # Salir
    li a0, 0
    li a7, 93
    ecall
