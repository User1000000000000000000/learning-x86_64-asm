;GENERATO CON gcc_strict -S -masm=intel -O1 array_c_2.c -o array_c_2_x86-64_linux_O1.asm

	.file	"array_c_2.c"
	.intel_syntax noprefix
	.text
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC0:
	.string	"indirizzo iniziale: %p\n"
.LC1:
	.string	"indirizzi: %p\n"
	.text
	.globl	"main"
	.type	"main", @function
"main":
.LFB11:
	.cfi_startproc
	push	r12
	.cfi_def_cfa_offset 16
	.cfi_offset 12, -16
	push	rbp
	.cfi_def_cfa_offset 24
	.cfi_offset 6, -24
	push	rbx
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	sub	rsp, 48
	.cfi_def_cfa_offset 80
	mov	rax, QWORD PTR fs:40
	mov	QWORD PTR 40[rsp], rax
	xor	eax, eax
	pxor	xmm0, xmm0
	movaps	XMMWORD PTR [rsp], xmm0
	movaps	XMMWORD PTR 16[rsp], xmm0
	mov	QWORD PTR 32[rsp], 0
	mov	rbx, rsp
	mov	rsi, rsp
	lea	rdi, .LC0[rip]
	call	"printf"@PLT
	lea	r12, 44[rsp]
	lea	rbp, .LC1[rip]
.L2:
	mov	rsi, rbx
	mov	rdi, rbp
	mov	eax, 0
	call	"printf"@PLT
	add	rbx, 4
	cmp	rbx, r12
	jne	.L2
	mov	rax, QWORD PTR 40[rsp]
	sub	rax, QWORD PTR fs:40
	jne	.L6
	mov	eax, 0
	add	rsp, 48
	.cfi_remember_state
	.cfi_def_cfa_offset 32
	pop	rbx
	.cfi_def_cfa_offset 24
	pop	rbp
	.cfi_def_cfa_offset 16
	pop	r12
	.cfi_def_cfa_offset 8
	ret
.L6:
	.cfi_restore_state
	call	"__stack_chk_fail"@PLT
	.cfi_endproc
.LFE11:
	.size	"main", .-"main"
	.ident	"GCC: (GNU) 16.2.1 20260810"
	.section	.note.GNU-stack,"",@progbits
