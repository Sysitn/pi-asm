; .intel_syntax noprefix

%ifdef WINDOWS
extern ExitProcess
%endif

%macro YARIC 3
    mov rax, %1
    mov rbx, %2
    mov rcx, %3
    
    {nf} imul rax, rcx
    sub rax, rbx
%endmacro

%macro EXIT 0
%ifdef LINUX
    mov rax, 60
    xor rdi, rdi
    syscall
%elifdef WINDOWS
    sub rsp, 32
    xor ecx, ecx
    call ExitProcess
%endif
%endmacro

section .text
global _start

_start:
    YARIC 4, 1, 3
    EXIT