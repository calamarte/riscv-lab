> [!WARNING]
> **Este proyecto ha sido "vibe coded"** — generado casi en su totalidad con asistencia de IA (Claude).
> El contenido puede contener errores, imprecisiones o malas practicas. Revisalo con espiritu critico.

# Curso RISC-V Assembly (RV32I)

Curso guiado de programacion en ensamblador RISC-V (base entera de 32 bits).
Toolchain: GNU cross-compiler + QEMU user-mode.

## Estructura

| Modulo | Tema | Instrucciones clave |
|--------|------|---------------------|
| 00 | Setup del entorno | - |
| 01 | Primeros pasos: registros y aritmetica basica | `li`, `mv`, `add`, `addi`, `sub` |
| 02 | Logica y shifts | `and`, `or`, `xor`, `sll`, `srl`, `sra` |
| 03 | Memoria: load/store | `lw`, `sw`, `lb`, `sb`, `.data` |
| 04 | Saltos y decisiones | `beq`, `bne`, `blt`, `bge`, `j` |
| 05 | Bucles | Patrones for/while con branches |
| 06 | Funciones y stack | `jal`, `jalr`, `sp`, calling convention |
| 07 | Arrays | Recorrido, busqueda, ordenamiento |
| 08 | Strings | Operaciones con cadenas de caracteres |
| 09 | Recursion | Funciones recursivas, gestion del stack |
| 10 | Proyectos finales | Ejercicios integradores |

## Como trabajar

Cada modulo tiene:
- `README.md` con la teoria y conceptos nuevos
- `ejercicios/` con archivos `.s` que contienen el enunciado y esqueleto
- `soluciones/` con la solucion completa

## Compilar y ejecutar

Desde cualquier directorio de ejercicios o soluciones:

```bash
# Ensamblar
riscv64-linux-gnu-as -march=rv32i -mabi=ilp32 -o programa.o programa.s

# Enlazar
riscv64-linux-gnu-ld -m elf32lriscv -o programa programa.o

# Ejecutar
qemu-riscv32 ./programa

# Ver exit code (forma rapida de verificar resultados)
echo $?
```

O usa el Makefile incluido:

```bash
make run-programa    # ensambla, enlaza y ejecuta
make clean           # limpia archivos generados
```

## Convencion de verificacion

En los primeros modulos usamos el **exit code** del programa para verificar
resultados (`echo $?` tras ejecutar). Mas adelante usaremos `write` syscall
para imprimir por pantalla.
