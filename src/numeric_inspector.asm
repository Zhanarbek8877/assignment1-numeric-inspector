; Numeric Data Inspector
; Architecture: x86-64 (NASM Intel syntax)

MULTIPLIER equ 3                    ; Constant multiplier

section .data
    ; Part A: Data Declaration and Representation
    byte_value      db 0x2A                 ; 1 byte  (8 bits)  = 42 decimal
    word_value      dw 0x1234               ; 2 bytes (16 bits) = 4660 decimal
    dword_value     dd 0x12345678           ; 4 bytes (32 bits) = 305419896 decimal
    qword_value     dq 0x1122334455667788   ; 8 bytes (64 bits)

    first_number    dq 125                  ; 8 bytes (64 bits)
    second_number   dq 8                    ; 8 bytes (64 bits)
    signed_number   dq -37                  ; 8 bytes (64 bits, two's complement)

section .bss
    ; Reserved space for Part B and Part C

section .text
    global main

main:
    xor eax, eax                    ; Return 0 (exit status)
    ret