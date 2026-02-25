# 09 - Recursion

## Conceptos

Una funcion recursiva es una funcion que se llama a si misma. En RISC-V,
esto requiere un manejo cuidadoso del **stack** porque cada llamada necesita
preservar su propio contexto (argumentos, variables locales, return address).

## Stack frame recursivo

Cada llamada recursiva crea su propio **stack frame**:

```
|          ...         |
| ra de llamada 3      |  <- sp en llamada 3
| args de llamada 3    |
|----------------------|
| ra de llamada 2      |  <- sp en llamada 2
| args de llamada 2    |
|----------------------|
| ra de llamada 1      |  <- sp en llamada 1
| args de llamada 1    |
|----------------------|
```

## Patron: funcion recursiva

```c
// C
int factorial(int n) {
    if (n <= 1) return 1;    // caso base
    return n * factorial(n-1); // caso recursivo
}
```

```asm
factorial:
    # Caso base: n <= 1
    li t0, 1
    ble a0, t0, base

    # Caso recursivo: guardar contexto
    addi sp, sp, -16
    sw ra, 12(sp)
    sw s0, 8(sp)

    mv s0, a0              # guardar n en s0
    addi a0, a0, -1        # a0 = n-1
    jal factorial           # factorial(n-1), resultado en a0

    # a0 = factorial(n-1), s0 = n
    # Aqui necesitarias multiplicar s0 * a0
    # (simplificado, en RV32I base necesitas bucle de sumas)

    lw ra, 12(sp)
    lw s0, 8(sp)
    addi sp, sp, 16
    ret

base:
    li a0, 1
    ret
```

## Regla de oro

**Cada funcion que llama a otra** (incluyendo a si misma) **debe**:
1. Guardar `ra` en el stack
2. Guardar cualquier `s` register que use
3. Restaurar todo antes de `ret`

## Depuracion de recursion

Si tu programa se cuelga o da segfault, probablemente:
- Olvidaste guardar/restaurar `ra`
- El caso base nunca se alcanza (recursion infinita -> stack overflow)
- No restauras `sp` correctamente

## Ejercicios

| # | Archivo | Descripcion |
|---|---------|-------------|
| 1 | `01_factorial_rec.s` | Factorial recursivo |
| 2 | `02_fibonacci_rec.s` | Fibonacci recursivo (doble recursion) |
| 3 | `03_potencia.s` | Calcular a^n recursivamente |
| 4 | `04_busqueda_binaria.s` | Busqueda binaria recursiva |
