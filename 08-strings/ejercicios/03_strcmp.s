# =============================================================================
# Ejercicio 03: strcmp
# =============================================================================
#
# Objetivo: Comparar dos strings caracter a caracter.
#
# Tarea:
#   Implementa 'strcmp' que compara dos strings:
#     a0 = puntero a string 1
#     a1 = puntero a string 2
#   Devuelve en a0:
#     0  si son iguales
#     <0 si s1 < s2 (primer caracter diferente es menor en s1)
#     >0 si s1 > s2
#
# Verificar:
#   make run-03_strcmp
#   => Exit code: 0  (las dos cadenas son iguales)
#
# =============================================================================

.global _start

.data
    str1: .string "RISCV"
    str2: .string "RISCV"

.text
_start:
    la a0, str1
    la a1, str2
    jal strcmp

    li a7, 93
    ecall

# --- IMPLEMENTA ESTA FUNCION ---
strcmp:
    # Compara byte a byte hasta encontrar diferencia o null

    ret
