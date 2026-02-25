# 00 - Setup del entorno

## Instalar herramientas en Arch Linux

```bash
# Cross-compiler y binutils para RISC-V
sudo pacman -S riscv64-linux-gnu-gcc riscv64-linux-gnu-binutils

# QEMU user-mode (permite ejecutar binarios RISC-V en tu maquina)
sudo pacman -S qemu-user
```

> Nota: Usamos el toolchain de 64 bits pero con los flags `-march=rv32i -mabi=ilp32`
> para generar codigo de 32 bits. El assembler y linker lo soportan sin problema.

## Verificar la instalacion

```bash
# Debe mostrar la version del assembler
riscv64-linux-gnu-as --version

# Debe mostrar la version del linker
riscv64-linux-gnu-ld --version

# Debe mostrar la version de QEMU
qemu-riscv32 --version
```

## Test rapido

Ensambla y ejecuta el programa de prueba:

```bash
cd 00-setup
riscv64-linux-gnu-as -march=rv32i -mabi=ilp32 -o test.o test.s
riscv64-linux-gnu-ld -m elf32lriscv -o test test.o
qemu-riscv32 ./test
echo $?
# Debe imprimir: 42
```

Si ves `42`, tu entorno esta listo.

## Como funciona (resumen rapido)

1. **`as`** (assembler): convierte tu codigo `.s` en un archivo objeto `.o`
2. **`ld`** (linker): convierte el `.o` en un ejecutable ELF
3. **`qemu-riscv32`**: emula un procesador RISC-V 32 bits y ejecuta el binario

## QEMU user-mode y syscalls

QEMU user-mode intercepta las llamadas al sistema (syscalls) de tu programa
y las traduce a syscalls de Linux nativas. Usaremos estas syscalls:

| Syscall | Numero (a7) | Argumentos | Descripcion |
|---------|-------------|------------|-------------|
| `exit`  | 93          | a0 = codigo | Termina el programa |
| `write` | 64          | a0 = fd, a1 = buffer, a2 = len | Escribe en un file descriptor |
| `read`  | 63          | a0 = fd, a1 = buffer, a2 = len | Lee de un file descriptor |

Para hacer una syscall en RISC-V:
1. Cargar el numero de syscall en `a7`
2. Cargar los argumentos en `a0`, `a1`, `a2`...
3. Ejecutar `ecall`
