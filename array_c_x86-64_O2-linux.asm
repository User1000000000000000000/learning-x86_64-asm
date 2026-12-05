;GENERATO con gcc_strict -S -masm=intel -O2 array_c.c -o array_c_x86-64_O2.asm

	.file	"array_c.c"
	.intel_syntax noprefix
	.text
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC0:
	.string	"valore: %d\n"
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	"main"
	.type	"main", @function
"main":
.LFB11:
	.cfi_startproc
	push	rbx
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	mov	ebx, 11
	.p2align 4
	.p2align 3
.L2:
	xor	esi, esi
	xor	eax, eax
	lea	rdi, .LC0[rip]
	call	"printf"@PLT
	sub	ebx, 1
	jne	.L2
	xor	eax, eax
	pop	rbx
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE11:
	.size	"main", .-"main"
	.ident	"GCC: (GNU) 16.2.1 20260810"
	.section	.note.GNU-stack,"",@progbits
