# 02 - Operaciones logicas y shifts

## Conceptos

Las operaciones **logicas** (bitwise) trabajan bit a bit sobre los registros.
Los **shifts** desplazan los bits a izquierda o derecha.

## Instrucciones de este modulo

### Logicas (bitwise)

```asm
and t2, t0, t1    # t2 = t0 AND t1  (bit a bit)
andi t2, t0, 0xF  # t2 = t0 AND 0xF (con inmediato de 12 bits)

or  t2, t0, t1    # t2 = t0 OR t1
ori t2, t0, 0x3   # t2 = t0 OR 0x3

xor t2, t0, t1    # t2 = t0 XOR t1
xori t2, t0, -1   # t2 = NOT t0 (XOR con todos los bits a 1)
```

Pseudo-instruccion:
```asm
not t2, t0        # t2 = ~t0  (pseudo: xori t2, t0, -1)
```

### Shifts (desplazamientos)

```asm
sll  t2, t0, t1   # Shift Left Logical:  t2 = t0 << t1
slli t2, t0, 3    # Shift Left Logical Immediate: t2 = t0 << 3

srl  t2, t0, t1   # Shift Right Logical:  t2 = t0 >> t1 (rellena con 0)
srli t2, t0, 4    # Shift Right Logical Immediate

sra  t2, t0, t1   # Shift Right Arithmetic: t2 = t0 >> t1 (preserva signo)
srai t2, t0, 4    # Shift Right Arithmetic Immediate
```

### Diferencia entre SRL y SRA

```
Valor:     0b11110000_00000000_00000000_00001100  (-268435444 en signed)

SRL >> 4:  0b00001111_00000000_00000000_00000000  (rellena con 0)
SRA >> 4:  0b11111111_00000000_00000000_00000000  (rellena con bit de signo)
```

- **SRL**: para numeros sin signo (unsigned)
- **SRA**: para numeros con signo (signed), preserva el signo

### Truco: multiplicar/dividir por potencias de 2

```asm
slli t0, t0, 1    # t0 *= 2
slli t0, t0, 3    # t0 *= 8
srli t0, t0, 2    # t0 /= 4  (unsigned)
```

### Mascaras comunes

```asm
andi t0, t0, 1    # Extraer bit 0 (par/impar)
andi t0, t0, 0xFF # Extraer byte bajo (bits 7:0)
```

## Ejercicios

| # | Archivo | Descripcion |
|---|---------|-------------|
| 1 | `01_par_impar.s` | Determinar si un numero es par o impar |
| 2 | `02_multiplicar_shift.s` | Multiplicar usando shifts |
| 3 | `03_extraer_byte.s` | Extraer un byte especifico de un word |
| 4 | `04_manipular_bits.s` | Set, clear y toggle de bits |
