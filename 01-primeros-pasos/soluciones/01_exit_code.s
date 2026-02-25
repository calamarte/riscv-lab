.global _start

.text
_start:
    li a0, 7        # exit code = 7
    li a7, 93       # syscall exit
    ecall
