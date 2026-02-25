# 08 - Strings

## Conceptos

Las cadenas de texto en ensamblador son arrays de bytes terminados en un
byte nulo (0x00), igual que en C. Cada caracter ocupa 1 byte (ASCII).

## Datos utiles

```asm
.data
    msg: .string "Hola"     # 'H','o','l','a', 0  (5 bytes, incluye el null)
    msg2: .asciz "Mundo"    # Igual que .string
    raw: .ascii "NoNull"    # SIN terminador null
```

## Codigos ASCII utiles

| Rango | Caracteres |
|-------|-----------|
| 0x30-0x39 | '0' - '9' |
| 0x41-0x5A | 'A' - 'Z' |
| 0x61-0x7A | 'a' - 'z' |
| 0x20 | espacio |
| 0x00 | null (terminador) |

Diferencia entre mayuscula y minuscula: `'a' - 'A' = 0x20 = 32`

## Patron: recorrer una string

```asm
    la t0, string        # puntero al inicio
loop:
    lbu t1, 0(t0)        # cargar byte actual (unsigned)
    beqz t1, end         # si es null, fin de cadena
    # procesar t1...
    addi t0, t0, 1       # siguiente byte
    j loop
end:
```

> Usamos **lbu** (load byte unsigned) para strings, ya que los caracteres
> ASCII son valores 0-127 y no queremos sign extension.

## Imprimir por pantalla (syscall write)

```asm
    li a7, 64            # syscall write
    li a0, 1             # fd = 1 (stdout)
    la a1, msg           # buffer = direccion del string
    li a2, 4             # len = numero de bytes a escribir
    ecall
```

## Ejercicios

| # | Archivo | Descripcion |
|---|---------|-------------|
| 1 | `01_strlen.s` | Calcular la longitud de un string |
| 2 | `02_strcpy.s` | Copiar un string a otro buffer |
| 3 | `03_strcmp.s` | Comparar dos strings |
| 4 | `04_toupper.s` | Convertir minusculas a mayusculas |
