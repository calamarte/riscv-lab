# 01 - Primeros pasos: registros y aritmetica basica

## Registros de RV32I

RISC-V tiene **32 registros de proposito general**, cada uno de 32 bits:

| Registro | ABI name | Uso | Preservado? |
|----------|----------|-----|-------------|
| x0       | zero     | Siempre vale 0 (hardwired) | - |
| x1       | ra       | Return address | No |
| x2       | sp       | Stack pointer | Si |
| x3       | gp       | Global pointer | - |
| x4       | tp       | Thread pointer | - |
| x5-x7    | t0-t2    | Temporales | No |
| x8       | s0/fp    | Saved register / frame pointer | Si |
| x9       | s1       | Saved register | Si |
| x10-x11  | a0-a1    | Argumentos / valores de retorno | No |
| x12-x17  | a2-a7    | Argumentos de funcion | No |
| x18-x27  | s2-s11   | Saved registers | Si |
| x28-x31  | t3-t6    | Temporales | No |

Por ahora lo importante:
- **a0-a7**: para pasar argumentos (y a0 para devolver valores)
- **t0-t6**: temporales, puedes usarlos libremente
- **zero**: siempre vale 0, util para comparaciones y operaciones

## Instrucciones de este modulo

### Cargar valores inmediatos (pseudo-instrucciones)

```asm
li t0, 100      # Load Immediate: t0 = 100
li t1, -5       # Tambien valores negativos
```

`li` es una **pseudo-instruccion**: el assembler la convierte en una o mas
instrucciones reales (addi, lui...) segun el valor.

### Copiar entre registros

```asm
mv t1, t0       # Move: t1 = t0  (pseudo: addi t1, t0, 0)
```

### Aritmetica basica

```asm
add t2, t0, t1   # t2 = t0 + t1
addi t2, t0, 10  # t2 = t0 + 10  (Add Immediate, maximo 12 bits: -2048 a 2047)
sub t2, t0, t1   # t2 = t0 - t1
```

> **Importante**: NO existe `subi`. Para restar un inmediato, usa `addi` con
> valor negativo: `addi t0, t0, -5`

### Terminar el programa

```asm
li a0, 0        # exit code
li a7, 93       # syscall number para exit
ecall           # ejecutar syscall
```

## Estructura de un programa

```asm
.global _start      # exponer _start al linker (entry point)

.text                # seccion de codigo
_start:
    # tu codigo aqui

    # salir
    li a0, 0
    li a7, 93
    ecall
```

## Ejercicios

| # | Archivo | Descripcion |
|---|---------|-------------|
| 1 | `01_exit_code.s` | Terminar con un exit code especifico |
| 2 | `02_suma.s` | Sumar dos numeros |
| 3 | `03_swap.s` | Intercambiar valores de dos registros |
| 4 | `04_expresion.s` | Evaluar una expresion aritmetica |
