.global _start

.text
_start:
    li a0, 10
    jal fib

    li a7, 93
    ecall

fib:
    # Caso base: fib(0) = 0
    beqz a0, fib_zero
    # Caso base: fib(1) = 1
    li t0, 1
    beq a0, t0, fib_one

    # Caso recursivo
    addi sp, sp, -16
    sw ra, 12(sp)
    sw s0, 8(sp)
    sw s1, 4(sp)

    mv s0, a0           # s0 = n

    addi a0, s0, -1     # a0 = n-1
    jal fib              # fib(n-1)
    mv s1, a0           # s1 = fib(n-1)

    addi a0, s0, -2     # a0 = n-2
    jal fib              # fib(n-2)

    add a0, s1, a0      # a0 = fib(n-1) + fib(n-2)

    lw ra, 12(sp)
    lw s0, 8(sp)
    lw s1, 4(sp)
    addi sp, sp, 16
    ret

fib_zero:
    li a0, 0
    ret

fib_one:
    li a0, 1
    ret
