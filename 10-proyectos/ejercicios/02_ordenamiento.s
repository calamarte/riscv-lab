# =============================================================================
# Proyecto 02: Leer, ordenar e imprimir numeros
# =============================================================================
#
# Objetivo: Combinar I/O, arrays y ordenamiento.
#
# Tarea:
#   1. Lee una linea de stdin con digitos separados por espacios
#      Ejemplo: "5 2 8 1 3"
#   2. Parsea los digitos y guardalos en un array
#   3. Ordena el array (bubble sort u otro algoritmo)
#   4. Imprime los numeros ordenados separados por espacios
#
# Ejemplo:
#   echo "5 2 8 1 3" | make run-02_ordenamiento
#   => Imprime: 1 2 3 5 8
#
# Componentes:
#   - Parseo de string a numeros
#   - Algoritmo de ordenamiento (reutiliza del modulo 07)
#   - Conversion de numeros a string para imprimir
#
# =============================================================================

.global _start

.data
    input:  .space 64
    array:  .space 40           # max 10 words
    output: .space 64
    space:  .string " "
    newline: .string "\n"

.text
_start:
    # --- TU CODIGO AQUI ---


    li a0, 0
    li a7, 93
    ecall
