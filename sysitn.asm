; .intel_syntax noprefix

%macro YARIC 3
    mov rax, %1
    mov rbx, %2
    mov rcx, %3
    
    {nf} imul rax, rcx
    sub rax, rbx
%endmacro

%macro EXIT 0
    mov rax, 60
    xor rdi, rdi
    syscall
%endmacro

section .text
global _start

_start:
    YARIC 4, 1, 3
    EXIT