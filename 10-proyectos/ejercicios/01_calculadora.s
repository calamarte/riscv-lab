# =============================================================================
# Proyecto 01: Calculadora
# =============================================================================
#
# Objetivo: Programa interactivo que lee entrada por stdin.
#
# Tarea:
#   Lee una linea de stdin con formato: "N op M\n"
#   Donde N y M son numeros de 1 digito (0-9) y op es +, - o &.
#   Ejemplos de entrada: "3+5", "9-2", "7&3"
#
#   Imprime el resultado como un digito por stdout.
#
# Ejemplo:
#   echo "3+5" | make run-01_calculadora
#   => Imprime: 8
#
# Componentes que necesitas:
#   - read syscall para leer la entrada
#   - Parsear los bytes: primer digito, operador, segundo digito
#   - Switch sobre el operador
#   - Convertir resultado a ASCII y write syscall
#
# =============================================================================

.global _start

.data
    buffer: .space 16
    result: .space 4

.text
_start:
    # 1. Leer entrada
    li a7, 63
    li a0, 0
    la a1, buffer
    li a2, 16
    ecall

    # --- TU CODIGO AQUI ---
    # 2. Parsear: buffer[0] = primer digito, buffer[1] = operador, buffer[2] = segundo digito
    # 3. Convertir digitos ASCII a numeros (restar '0' = 48)
    # 4. Ejecutar la operacion
    # 5. Convertir resultado a ASCII (sumar '0')
    # 6. Imprimir con write syscall


    # Salir
    li a0, 0
    li a7, 93
    ecall
