# 03 - Memoria: load y store

## Conceptos

Hasta ahora solo hemos trabajado con registros. Pero los programas reales
necesitan acceder a **memoria** para almacenar datos que no caben en 32
registros.

RISC-V es una arquitectura **load/store**: las operaciones aritmeticas SOLO
trabajan con registros. Para operar con datos en memoria, primero hay que
cargarlos en un registro, operar, y luego guardar el resultado.

## Secciones del programa

```asm
.data                       # Seccion de datos inicializados
    mi_var: .word 42        # Variable de 32 bits (word) con valor 42

.text                       # Seccion de codigo
.global _start
_start:
    # ...
```

### Directivas de datos

```asm
.byte   0x41               # 1 byte
.half   0x1234              # 2 bytes (halfword)
.word   0x12345678          # 4 bytes (word, tamanio natural en RV32)
.string "Hola"             # Cadena terminada en null
.space  100                 # Reservar 100 bytes sin inicializar
```

## Instrucciones load/store

### Load (memoria -> registro)

```asm
lw  t0, 0(t1)    # Load Word:     t0 = mem[t1 + 0]  (4 bytes)
lh  t0, 0(t1)    # Load Halfword: t0 = mem[t1 + 0]  (2 bytes, sign-extend)
lhu t0, 0(t1)    # Load Halfword Unsigned (2 bytes, zero-extend)
lb  t0, 0(t1)    # Load Byte:     t0 = mem[t1 + 0]  (1 byte, sign-extend)
lbu t0, 0(t1)    # Load Byte Unsigned (1 byte, zero-extend)
```

### Store (registro -> memoria)

```asm
sw  t0, 0(t1)    # Store Word:     mem[t1 + 0] = t0  (4 bytes)
sh  t0, 0(t1)    # Store Halfword: mem[t1 + 0] = t0  (2 bytes bajos)
sb  t0, 0(t1)    # Store Byte:     mem[t1 + 0] = t0  (1 byte bajo)
```

### Formato de direccionamiento

`offset(base_register)` -- la direccion efectiva es `base_register + offset`.

```asm
lw t0, 0(t1)     # Direccion = t1 + 0
lw t0, 4(t1)     # Direccion = t1 + 4  (siguiente word)
lw t0, 8(t1)     # Direccion = t1 + 8  (dos words mas adelante)
```

### Cargar direcciones con `la`

```asm
la t0, mi_var    # Load Address: t0 = direccion de mi_var (pseudo-instruccion)
lw t1, 0(t0)     # Cargar el valor almacenado en mi_var
```

## Alineamiento

Los accesos a `word` deben estar alineados a 4 bytes, y `halfword` a 2 bytes.
Accesos no alineados causan excepcion en RISC-V estandar.

## Ejercicios

| # | Archivo | Descripcion |
|---|---------|-------------|
| 1 | `01_load_store.s` | Guardar y cargar un valor en memoria |
| 2 | `02_swap_memoria.s` | Intercambiar dos valores en memoria |
| 3 | `03_suma_array.s` | Sumar los elementos de un array |
| 4 | `04_copiar_bytes.s` | Copiar un array de bytes |
