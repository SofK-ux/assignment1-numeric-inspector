section .data
   byte_value    db 0x2A               ; 1 byte
   word_value    dw 0x1234             ; 2 bytes
   dword_value   dd 0x12345678         ; 4 bytes
   qword_value   dq 0x1122334455667788 ; 8 bytes
   first_number  dq 125                ; 8 bytes
   second_number dq 8                  ; 8 bytes
   signed_number dq -37                ; 8 bytes
MULTIPLIER equ 3

section .bss
   byte_stored  resq 1
   word_stored  resq 1
   dword_stored resq 1
   qword_stored resq 1
   num1_stored  resq 1
   num2_stored  resq 1

section .text
global main
main:
    mov rbp, rsp; for correct debugging
    movzx rax, byte [byte_value]
    movzx rbx, word [word_value]
    mov rcx, [dword_value]
    mov rdx, [qword_value]
    mov rsi, [first_number]
    mov rdi, [second_number]
    mov [byte_stored], rax
    mov [word_stored], rbx
    mov [dword_stored], rcx
    mov [qword_stored], rdx
    mov [num1_stored], rsi
    mov [num2_stored], rdi
    xor rax, rax
    ret