; BITS 64 non è necessario ma allora dobbiamo specificare nasm -f elf64
global _start

section .text
_start:
    mov al, 60      ; syscall exit (numero 60 su x86_64) - 2 byte
    xor edi, edi    ; codice di uscita 0 - 2 byte
    syscall         ; invoca il kernel - 2 byte

; se non metti istruzioni il kernel si incazza perchè non ha nulla da leggere e cose strane possono accadere