section .data
test_val dq 10
section .bss
test_res resq 1






section .text
global main
main:
    mov rax, [test_val]
    mov [test_res], rax
    xor rax, rax
    ret