;GENERATO CON gcc_strict -S -masm=intel -O2 array_c_2.c -o array_c_2_x86-64_linux_O2.asm

	.file	"array_c_2.c"
	.intel_syntax noprefix
	.text
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC0:
	.string	"indirizzo iniziale: %p\n"
.LC1:
	.string	"indirizzi: %p\n"
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	"main"
	.type	"main", @function
"main":
.LFB11:
	.cfi_startproc
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	pxor	xmm0, xmm0
	lea	rdi, .LC0[rip]
	push	rbx
	.cfi_def_cfa_offset 24
	.cfi_offset 3, -24
	sub	rsp, 56
	.cfi_def_cfa_offset 80
	mov	rax, QWORD PTR fs:40
	mov	QWORD PTR 40[rsp], rax
	xor	eax, eax
	mov	rsi, rsp
	movaps	XMMWORD PTR [rsp], xmm0
	mov	rbx, rsp
	mov	QWORD PTR 32[rsp], 0
	lea	rbp, 44[rsp]
	movaps	XMMWORD PTR 16[rsp], xmm0
	call	"printf"@PLT
	.p2align 4
	.p2align 3
.L2:
	mov	rsi, rbx
	lea	rdi, .LC1[rip]
	xor	eax, eax
	add	rbx, 4
	call	"printf"@PLT
	cmp	rbx, rbp
	jne	.L2
	mov	rax, QWORD PTR 40[rsp]
	sub	rax, QWORD PTR fs:40
	jne	.L7
	add	rsp, 56
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	xor	eax, eax
	pop	rbx
	.cfi_def_cfa_offset 16
	pop	rbp
	.cfi_def_cfa_offset 8
	ret
.L7:
	.cfi_restore_state
	call	"__stack_chk_fail"@PLT
	.cfi_endproc
.LFE11:
	.size	"main", .-"main"
	.ident	"GCC: (GNU) 16.2.1 20260810"
	.section	.note.GNU-stack,"",@progbits
