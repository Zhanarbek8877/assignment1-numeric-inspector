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
    ; Part B: Uninitialized variables to store loaded values (8 bytes each)
    stored_byte     resq 1
    stored_word     resq 1
    stored_dword    resq 1
    stored_qword    resq 1
    stored_first    resq 1
    stored_second   resq 1

    ; Part C: Uninitialized variables for arithmetic results (8 bytes each)
    sum_result      resq 1
    diff_result     resq 1
    prod_result     resq 1
    div_quotient    resq 1
    div_remainder   resq 1
    signed_result   resq 1

section .text
    global main

main:
    
    ; --- Part B, Task 1: Load values from memory into 64-bit registers ---
    movzx rax, byte [byte_value]    ; Zero-extend 8-bit value into 64-bit RAX
    movzx rbx, word [word_value]    ; Zero-extend 16-bit value into 64-bit RBX
    mov   ecx, [dword_value]        ; Load 32-bit value into ECX (zero-extends RCX)
    mov   rdx, [qword_value]        ; Load 64-bit value into RDX
    mov   rsi, [first_number]       ; Load first_number (125) into RSI
    mov   rdi, [second_number]      ; Load second_number (8) into RDI

    ; --- Part B, Task 2: Store loaded register values into .bss memory ---
    mov [stored_byte],   rax
    mov [stored_word],   rbx
    mov [stored_dword],  rcx
    mov [stored_qword],  rdx
    mov [stored_first],  rsi
    mov [stored_second], rdi

    ; --- Part C: Basic Arithmetic Operations ---
    ; 1. Addition: 125 + 8 = 133
    mov rax, [first_number]
    add rax, [second_number]
    mov [sum_result], rax

    ; 2. Subtraction: 125 - 8 = 117
    mov rax, [first_number]
    sub rax, [second_number]
    mov [diff_result], rax

    ; 3. Multiplication: 125 * 8 = 1000
    mov  rax, [first_number]
    imul rax, [second_number]
    mov  [prod_result], rax

    ; 4. Unsigned Division: 125 / 8 -> Quotient: 15, Remainder: 5
    xor rdx, rdx                    ; Clear RDX to prepare 128-bit dividend RDX:RAX
    mov rax, [first_number]         ; Dividend = 125
    mov rbx, [second_number]        ; Divisor  = 8
    div rbx                         ; RAX = quotient (15), RDX = remainder (5)
    mov [div_quotient],  rax
    mov [div_remainder], rdx

    ; 5. Signed Arithmetic: -37 + 8 = -29
    mov rax, [signed_number]
    add rax, [second_number]
    mov [signed_result], rax

    xor eax, eax                    ; Return 0 (exit status)
    ret