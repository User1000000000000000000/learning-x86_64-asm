; GENERATO con gcc_strict -S -masm=intel -O1 array_c.c -o array_c_x86-64_O1.asm

	.file	"array_c.c"
	.intel_syntax noprefix
	.text
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC0:
	.string	"valore: %d\n"
	.text
	.globl	"main"
	.type	"main", @function
"main":
.LFB11:
	.cfi_startproc
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	push	rbx
	.cfi_def_cfa_offset 24
	.cfi_offset 3, -24
	sub	rsp, 8
	.cfi_def_cfa_offset 32
	mov	ebx, 11
	lea	rbp, .LC0[rip]
.L2:
	mov	esi, 0
	mov	rdi, rbp
	mov	eax, 0
	call	"printf"@PLT
	sub	ebx, 1
	jne	.L2
	mov	eax, 0
	add	rsp, 8
	.cfi_def_cfa_offset 24
	pop	rbx
	.cfi_def_cfa_offset 16
	pop	rbp
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE11:
	.size	"main", .-"main"
	.ident	"GCC: (GNU) 16.2.1 20260810"
	.section	.note.GNU-stack,"",@progbits
