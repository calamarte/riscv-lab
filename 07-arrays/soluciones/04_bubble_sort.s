.global _start

.data
    datos: .word 23, 7, 89, 45, 12, 56, 3, 67
    n:     .word 8

.text
_start:
    la s0, datos
    la t0, n
    lw s1, 0(t0)        # N = 8

    # Bubble sort
    li t0, 0             # i = 0
outer:
    addi t6, s1, -1      # N-1
    bge t0, t6, sorted   # for i = 0 to N-2

    li t1, 0             # j = 0
    sub t6, t6, t0       # limit = N-1-i

inner:
    bge t1, t6, next_i   # for j = 0 to N-2-i

    # Calcular &array[j]
    slli t2, t1, 2       # j * 4
    add t2, s0, t2       # &array[j]

    lw t3, 0(t2)         # array[j]
    lw t4, 4(t2)         # array[j+1]

    ble t3, t4, no_swap  # if array[j] > array[j+1]
    # swap
    sw t4, 0(t2)
    sw t3, 4(t2)

no_swap:
    addi t1, t1, 1       # j++
    j inner

next_i:
    addi t0, t0, 1       # i++
    j outer

sorted:
    lw a0, 0(s0)         # a0 = datos[0] = 3

    li a7, 93
    ecall
