# 05 - Bucles

## Conceptos

Un bucle en ensamblador es simplemente un salto hacia atras. Combinando las
instrucciones de branch del modulo anterior con etiquetas, podemos crear
cualquier tipo de bucle (for, while, do-while).

## Patron: while loop

```c
// C
int i = 0;
int sum = 0;
while (i < 10) {
    sum += i;
    i++;
}
```

```asm
    li t0, 0            # i = 0
    li t1, 0            # sum = 0
    li t2, 10           # limite
loop:
    bge t0, t2, end     # while (i < 10): salir si i >= 10
    add t1, t1, t0      # sum += i
    addi t0, t0, 1      # i++
    j loop              # volver al inicio
end:
    mv a0, t1           # resultado en a0
```

## Patron: do-while loop

```asm
    li t0, 1            # i = 1
loop:
    # cuerpo del bucle
    addi t0, t0, 1      # i++
    blt t0, t2, loop    # repetir mientras i < limite
```

La diferencia: do-while siempre ejecuta el cuerpo al menos una vez.

## Patron: for loop (contar hacia atras)

A veces es mas eficiente contar hacia atras (se ahorra un registro para el limite):

```asm
    li t0, 10           # i = 10
loop:
    beqz t0, end        # salir cuando i == 0
    # cuerpo del bucle
    addi t0, t0, -1     # i--
    j loop
end:
```

## Patron: recorrer un array

```asm
    la t0, array        # puntero al inicio
    la t1, array_end    # puntero al final (o usa un contador)
loop:
    bge t0, t1, end     # si puntero >= fin, salir
    lw t2, 0(t0)        # cargar elemento actual
    # procesar t2...
    addi t0, t0, 4      # avanzar al siguiente word
    j loop
end:
```

## Ejercicios

| # | Archivo | Descripcion |
|---|---------|-------------|
| 1 | `01_suma_1_a_n.s` | Sumar los numeros del 1 al N |
| 2 | `02_factorial.s` | Calcular N! con un bucle |
| 3 | `03_fibonacci.s` | Calcular el N-esimo numero de Fibonacci |
| 4 | `04_contar_bits.s` | Contar los bits a 1 de un numero |
