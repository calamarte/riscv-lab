# 10 - Proyectos finales

## Objetivo

Estos proyectos combinan todo lo aprendido en los modulos anteriores.
Cada uno requiere multiples conceptos: memoria, funciones, bucles, strings,
y gestion del stack.

## Syscalls utiles (recordatorio)

```asm
# Leer de stdin
li a7, 63           # read
li a0, 0            # fd = stdin
la a1, buffer       # buffer donde guardar
li a2, 100          # max bytes a leer
ecall               # a0 = bytes leidos

# Escribir a stdout
li a7, 64           # write
li a0, 1            # fd = stdout
la a1, msg          # buffer
li a2, 10           # bytes a escribir
ecall

# Salir
li a7, 93           # exit
li a0, 0            # exit code
ecall
```

## Convertir numero a string (itoa)

Para imprimir numeros, necesitas convertirlos a caracteres ASCII.
Algoritmo basico:
1. Dividir el numero entre 10 repetidamente
2. El residuo de cada division es un digito (0-9)
3. Sumar '0' (48) al residuo para obtener el caracter ASCII
4. Los digitos salen en orden inverso, asi que hay que invertir

> Nota: Sin instruccion DIV, puedes usar restas sucesivas para dividir.

## Leer un numero de stdin

1. Leer bytes con `read` syscall
2. Recorrer el buffer byte a byte
3. Para cada digito ASCII: acumulador = acumulador * 10 + (byte - '0')

## Proyectos

| # | Archivo | Descripcion |
|---|---------|-------------|
| 1 | `01_calculadora.s` | Calculadora interactiva (lee operacion por stdin) |
| 2 | `02_ordenamiento.s` | Lee numeros, los ordena e imprime ordenados |
| 3 | `03_juego_adivinar.s` | Juego de adivinar un numero (mayor/menor) |
