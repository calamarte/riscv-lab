.global _start

.text
_start:
    li t0, 5            # N = 5
    li a0, 1            # resultado = 1 (acumulador del factorial)
    li t1, 2            # factor actual (empezamos en 2, ya que 1! = 1)

factorial_loop:
    bgt t1, t0, fin     # while (factor <= N)

    # Multiplicar: a0 = a0 * t1 (con bucle de sumas)
    mv t2, a0           # t2 = valor a multiplicar (a0 original)
    li a0, 0            # a0 = 0 (acumulador de la multiplicacion)
    mv t3, t1           # t3 = contador (multiplicar t2 veces t1)

mul_loop:
    beqz t3, mul_done   # while (t3 > 0)
    add a0, a0, t2      # a0 += t2
    addi t3, t3, -1     # t3--
    j mul_loop

mul_done:
    addi t1, t1, 1      # factor++
    j factorial_loop

fin:
    li a7, 93
    ecall
