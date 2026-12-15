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
   
   sum          resq 1
   subs         resq 1
   mult         resq 1
   quot         resq 1
   rem          resq 1
   signed_op    resq 1

section .text
global main
main:
    mov rbp, rsp
    movzx rax, byte [byte_value]
    movzx rbx, word [word_value]
    mov ecx, [dword_value]
    mov rdx, [qword_value]
    mov rsi, [first_number]
    mov rdi, [second_number]
    mov [byte_stored], rax
    mov [word_stored], rbx
    mov [dword_stored], ecx
    mov [qword_stored], rdx
    mov [num1_stored], rsi
    mov [num2_stored], rdi
    
    add rsi, rdi             ; addition
    mov [sum], rsi
    mov rbx, [first_number]  ; subtraction
    sub rbx, rdi
    mov [subs], rbx
    mov rcx, [first_number]  ; multiplication
    imul rcx, rdi
    mov [mult], rcx
    xor rdx, rdx             ; unsigned division
    mov rax, [first_number]
    div rdi
    mov [quot], rax
    mov [rem], rdx
    mov rax, [signed_number] ; signed operation
    add rax, rdi
    mov [signed_op], rax
    
    xor rax, rax
    ret