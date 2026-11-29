; PRECISAMO CHE QUESTO È x86_64 intel syntax e abi linux

section .data
    msg db "Hello, World!", 10      ; Stringa seguita dal carattere newline (ASCII 10)
    len equ $ - msg                 ; Calcola automaticamente la lunghezza della stringa

section .text
    global _start                   ; Punto di ingresso per il linker

_start:
    ; Syscall write(stdout, msg, len)
    mov rax, 1                      ; ID syscall 1 = sys_write
    mov rdi, 1                      ; File descriptor 1 = stdout
    lea rsi, [rel msg]              ; Indirizzo della stringa
    mov rdx, len                    ; Numero di byte da scrivere
    syscall                         ; Invoca il kernel

    ; Syscall exit(0)
    mov rax, 60                     ; ID syscall 60 = sys_exit
    xor rdi, rdi                    ; Codice di uscita 0 (equivale a mov rdi, 0)
    syscall                         ; Invoca il kernel