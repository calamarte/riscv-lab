# 04 - Saltos y decisiones

## Conceptos

Los **branches** (saltos condicionales) son el equivalente a `if/else` en
lenguajes de alto nivel. Permiten cambiar el flujo de ejecucion basandose
en comparaciones entre registros.

## Instrucciones de este modulo

### Branches (saltos condicionales)

```asm
beq t0, t1, etiqueta   # Branch if Equal:          salta si t0 == t1
bne t0, t1, etiqueta   # Branch if Not Equal:      salta si t0 != t1
blt t0, t1, etiqueta   # Branch if Less Than:      salta si t0 < t1  (signed)
bge t0, t1, etiqueta   # Branch if Greater/Equal:  salta si t0 >= t1 (signed)
bltu t0, t1, etiqueta  # Branch if Less Than (Unsigned)
bgeu t0, t1, etiqueta  # Branch if Greater/Equal (Unsigned)
```

### Salto incondicional

```asm
j etiqueta              # Jump: salta siempre (pseudo: jal zero, etiqueta)
```

### Pseudo-instrucciones de comparacion

```asm
beqz t0, etiqueta       # Branch if t0 == 0  (pseudo: beq t0, zero, etiqueta)
bnez t0, etiqueta       # Branch if t0 != 0
blez t0, etiqueta       # Branch if t0 <= 0  (pseudo: bge zero, t0, etiqueta)
bgez t0, etiqueta       # Branch if t0 >= 0
bltz t0, etiqueta       # Branch if t0 < 0
bgtz t0, etiqueta       # Branch if t0 > 0
```

### Set Less Than (comparacion sin salto)

```asm
slt  t2, t0, t1        # t2 = 1 si t0 < t1, sino t2 = 0  (signed)
slti t2, t0, 10        # t2 = 1 si t0 < 10, sino t2 = 0  (signed, immediate)
sltu t2, t0, t1        # Igual pero unsigned
```

## Patron: if-else

```c
// C
if (a > b) {
    result = a;
} else {
    result = b;
}
```

```asm
# RISC-V
    bge t1, t0, else    # if b >= a, salta a else (invierte la condicion)
    mv a0, t0           # result = a
    j endif
else:
    mv a0, t1           # result = b
endif:
    # continua...
```

> **Truco**: En RISC-V se invierte la condicion del branch. Si quieres
> ejecutar codigo cuando `a > b`, saltas cuando `b >= a` (la condicion opuesta).

## Patron: if - elif - else

```asm
    bltz t0, negativo    # if t0 < 0
    bgtz t0, positivo    # elif t0 > 0
    # else: t0 == 0
    li a0, 0
    j fin
negativo:
    li a0, -1
    j fin
positivo:
    li a0, 1
fin:
```

## Ejercicios

| # | Archivo | Descripcion |
|---|---------|-------------|
| 1 | `01_maximo.s` | Encontrar el maximo de dos numeros |
| 2 | `02_signo.s` | Funcion signo: devolver -1, 0 o 1 |
| 3 | `03_clamp.s` | Limitar un valor entre min y max |
| 4 | `04_clasificar.s` | Clasificar un numero en categorias |
