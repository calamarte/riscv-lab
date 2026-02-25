# 07 - Arrays

## Conceptos

Un array en memoria es una secuencia contigua de elementos del mismo tamanio.
Para recorrerlo necesitas:
- La **direccion base** (inicio del array)
- El **tamanio** (numero de elementos o direccion final)
- El **stride** (tamanio de cada elemento: 4 para words, 1 para bytes)

## Patron: recorrer un array con indice

```asm
    la s0, array         # base address
    li s1, 0             # i = 0
    li s2, N             # numero de elementos

loop:
    bge s1, s2, end      # while (i < N)

    slli t0, s1, 2       # t0 = i * 4 (offset en bytes para words)
    add t0, s0, t0       # t0 = &array[i]
    lw t1, 0(t0)         # t1 = array[i]

    # procesar t1...

    addi s1, s1, 1       # i++
    j loop
end:
```

## Patron: recorrer con puntero (mas eficiente)

```asm
    la t0, array         # puntero actual
    la t1, array_end     # limite (o calcula: base + N*4)

loop:
    bge t0, t1, end      # while (ptr < end)
    lw t2, 0(t0)         # cargar elemento actual
    # procesar t2...
    addi t0, t0, 4       # ptr += 4 (avanzar al siguiente word)
    j loop
end:
```

## Acceso por indice vs puntero

- **Indice**: Mas claro, necesitas calcular `base + i*stride` en cada iteracion
- **Puntero**: Mas eficiente, solo `ptr += stride` en cada iteracion

## Ejercicios

| # | Archivo | Descripcion |
|---|---------|-------------|
| 1 | `01_maximo_array.s` | Encontrar el maximo de un array |
| 2 | `02_invertir_array.s` | Invertir un array in-place |
| 3 | `03_busqueda_lineal.s` | Buscar un elemento en un array |
| 4 | `04_bubble_sort.s` | Ordenar un array con bubble sort |
