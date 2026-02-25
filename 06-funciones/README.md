# 06 - Funciones y stack

## Conceptos

Las funciones en RISC-V usan las instrucciones `jal` (jump and link) y
`jalr` (jump and link register) para llamar y retornar. El **stack** se
usa para guardar registros que necesitamos preservar.

## Instrucciones de este modulo

```asm
jal ra, funcion     # Salta a 'funcion' y guarda la direccion de retorno en ra
                    # Forma corta: jal funcion

jalr zero, 0(ra)    # Salta a la direccion en ra (retorno)
                    # Forma corta: ret
```

Pseudo-instrucciones:
```asm
call funcion        # Equivale a: auipc ra, ... + jalr ra, ...  (long range)
ret                 # Equivale a: jalr zero, 0(ra)
```

## Calling convention (convencion de llamada)

Cuando llamas a una funcion, hay reglas sobre que registros puedes usar:

| Registros | Nombre | Rol |
|-----------|--------|-----|
| a0-a1 | Argumentos / retorno | Pasar args y devolver valores |
| a2-a7 | Argumentos | Mas argumentos |
| t0-t6 | Temporales | La funcion puede destruirlos (caller-saved) |
| s0-s11 | Saved | La funcion DEBE preservarlos (callee-saved) |
| ra | Return address | La funcion DEBE preservarlo si hace sub-llamadas |
| sp | Stack pointer | Siempre debe estar alineado a 16 bytes |

**Regla clave**: Si tu funcion modifica `ra` o registros `s0-s11`,
debe guardarlos en el stack al inicio y restaurarlos al final.

## El stack

El stack crece hacia abajo (direcciones menores). `sp` apunta al tope.

### Funcion hoja (leaf function) - no llama a otras funciones

```asm
mi_funcion:
    # No necesita guardar nada, puede usar t0-t6 libremente
    add a0, a0, a1      # resultado = arg0 + arg1
    ret
```

### Funcion que llama a otras funciones

```asm
mi_funcion:
    # Prologo: reservar espacio y guardar registros
    addi sp, sp, -16     # reservar 16 bytes (alineado a 16)
    sw ra, 12(sp)        # guardar return address
    sw s0, 8(sp)         # guardar s0 si lo usamos

    # Cuerpo
    mv s0, a0            # guardar argumento en s0 (se preserva)
    call otra_funcion    # esto sobreescribe ra
    add a0, a0, s0       # usar resultado + argumento guardado

    # Epilogo: restaurar registros y liberar espacio
    lw ra, 12(sp)        # restaurar ra
    lw s0, 8(sp)         # restaurar s0
    addi sp, sp, 16      # liberar espacio
    ret

# Visualizacion del stack:
#
#   Antes        Despues prologo     Despues epilogo
#   sp ->  |   | sp+12 -> | ra   |  sp ->  |   |
#          |   | sp+8  -> | s0   |         |   |
#          |   | sp+4  -> | ---- |         |   |
#          |   | sp    -> | ---- |         |   |
```

## Ejercicios

| # | Archivo | Descripcion |
|---|---------|-------------|
| 1 | `01_funcion_suma.s` | Funcion hoja que suma dos numeros |
| 2 | `02_valor_absoluto.s` | Funcion con branch que calcula abs(n) |
| 3 | `03_funciones_anidadas.s` | Funcion que llama a otra funcion |
| 4 | `04_multiples_args.s` | Funcion con 4 argumentos y uso de saved regs |
