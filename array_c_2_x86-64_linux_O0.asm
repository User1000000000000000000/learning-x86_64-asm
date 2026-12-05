;GENERATO CON gcc_strict -S -masm=intel array_c_2.c -o array_c_2_x86-64_linux_O0.asm

	.file	"array_c_2.c"
	.intel_syntax noprefix
	.text
	.section	.rodata
.LC0:
	.string	"indirizzo iniziale: %p\n"
.LC1:
	.string	"indirizzi: %p\n"
	.text
	.globl	"main"
	.type	"main", @function
"main":
.LFB0:
	.cfi_startproc
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	sub	rsp, 64
	mov	rax, QWORD PTR fs:40
	mov	QWORD PTR -8[rbp], rax
	xor	eax, eax
	pxor	xmm0, xmm0
	movaps	XMMWORD PTR -48[rbp], xmm0
	movaps	XMMWORD PTR -32[rbp], xmm0
	movq	QWORD PTR -16[rbp], xmm0
	lea	rax, -48[rbp]
	lea	rdx, .LC0[rip]
	mov	rsi, rax
	mov	rdi, rdx
	mov	eax, 0
	call	"printf"@PLT
	mov	DWORD PTR -52[rbp], 0
	jmp	.L2
.L3:
	lea	rax, -48[rbp]
	mov	edx, DWORD PTR -52[rbp]
	movsxd	rdx, edx
	sal	rdx, 2
	add	rdx, rax
	lea	rax, .LC1[rip]
	mov	rsi, rdx
	mov	rdi, rax
	mov	eax, 0
	call	"printf"@PLT
	add	DWORD PTR -52[rbp], 1
.L2:
	cmp	DWORD PTR -52[rbp], 10
	jle	.L3
	mov	eax, 0
	mov	rdx, QWORD PTR -8[rbp]
	sub	rdx, QWORD PTR fs:40
	je	.L5
	call	"__stack_chk_fail"@PLT
.L5:
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE0:
	.size	"main", .-"main"
	.ident	"GCC: (GNU) 16.2.1 20260810"
	.section	.note.GNU-stack,"",@progbits
