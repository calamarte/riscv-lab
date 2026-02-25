.global _start

.data
    datos: .word 3, 7, 12, 23, 45, 56, 67, 89
    n:     .word 8

.text
_start:
    la a0, datos
    li a1, 0            # low
    li a2, 7            # high
    li a3, 45           # target
    jal bsearch

    li a7, 93
    ecall

bsearch:
    # Caso base: low > high
    bgt a1, a2, not_found

    # Prologo
    addi sp, sp, -16
    sw ra, 12(sp)
    sw s0, 8(sp)
    sw s1, 4(sp)
    sw s2, 0(sp)

    mv s0, a0           # s0 = array
    mv s1, a3           # s1 = target

    # mid = (low + high) / 2
    add t0, a1, a2      # t0 = low + high
    srli t0, t0, 1      # t0 = mid = (low + high) / 2

    # Calcular &array[mid]
    slli t1, t0, 2      # t1 = mid * 4
    add t1, s0, t1      # t1 = &array[mid]
    lw t2, 0(t1)        # t2 = array[mid]

    mv s2, t0           # s2 = mid

    beq t2, s1, found   # if array[mid] == target

    blt t2, s1, search_right

    # array[mid] > target: buscar en [low, mid-1]
    mv a0, s0
    # a1 ya tiene low
    addi a2, s2, -1     # high = mid - 1
    mv a3, s1
    jal bsearch
    j epilogo

search_right:
    # array[mid] < target: buscar en [mid+1, high]
    mv a0, s0
    addi a1, s2, 1      # low = mid + 1
    # a2 ya tiene high
    mv a3, s1
    jal bsearch
    j epilogo

found:
    mv a0, s2           # return mid

epilogo:
    lw ra, 12(sp)
    lw s0, 8(sp)
    lw s1, 4(sp)
    lw s2, 0(sp)
    addi sp, sp, 16
    ret

not_found:
    li a0, -1
    ret
