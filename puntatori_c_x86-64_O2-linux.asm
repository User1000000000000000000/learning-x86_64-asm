	.file	"puntatori_c.c"
	.intel_syntax noprefix
	.text
	.p2align 4
	.globl	"scrivi_array"
	.type	"scrivi_array", @function
"scrivi_array":
.LFB11:
	.cfi_startproc
	test	esi, esi
	jle	.L1
	mov	esi, esi
	xor	eax, eax
	lea	rdx, [rdi+rsi*4]
	.p2align 4
	.p2align 4
	.p2align 3
.L3:
	mov	DWORD PTR [rdi], eax
	add	rdi, 4
	add	eax, 2
	cmp	rdi, rdx
	jne	.L3
.L1:
	ret
	.cfi_endproc
.LFE11:
	.size	"scrivi_array", .-"scrivi_array"
	.p2align 4
	.globl	"azzera_array"
	.type	"azzera_array", @function
"azzera_array":
.LFB12:
	.cfi_startproc
	test	esi, esi
	jle	.L6
	mov	esi, esi
	lea	rdx, 0[0+rsi*4]
	xor	esi, esi
	jmp	"memset"@PLT
	.p2align 4,,10
	.p2align 3
.L6:
	ret
	.cfi_endproc
.LFE12:
	.size	"azzera_array", .-"azzera_array"
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC2:
	.string	"char_char: %c\n"
.LC3:
	.string	"sizeof(char_char): %ld\n"
.LC4:
	.string	"&char_char: %p\n"
.LC5:
	.string	"pointer_char: %p\n"
.LC6:
	.string	"*pointer_char: %c\n"
.LC7:
	.string	"&pointer_char: %p\n"
.LC8:
	.string	"sizeof(pointer_char): %ld\n"
.LC9:
	.string	"sizeof(*pointer_char): %ld\n"
.LC10:
	.string	"sizeof(&pointer_char): %ld\n"
.LC11:
	.string	"pointer_2_char: %p\n"
.LC12:
	.string	"*pointer_2_char: %p\n"
.LC13:
	.string	"**pointer_2_char: %c\n"
.LC14:
	.string	"&pointer_2_char: %p\n"
.LC15:
	.string	"sizeof(pointer_2_char): %ld\n"
.LC16:
	.string	"sizeof(*pointer_2_char): %ld\n"
	.section	.rodata.str1.8,"aMS",@progbits,1
	.align 8
.LC17:
	.string	"sizeof(**pointer_2_char): %ld\n"
	.section	.rodata.str1.1
.LC18:
	.string	"sizeof(&pointer_2_char): %ld\n"
.LC19:
	.string	"pointer_3_char: %p\n"
.LC20:
	.string	"*pointer_3_char: %p\n"
.LC21:
	.string	"**pointer_3_char: %p\n"
.LC22:
	.string	"***pointer_3_char: %c\n"
.LC23:
	.string	"&pointer_3_char: %p\n"
.LC24:
	.string	"sizeof(pointer_3_char): %ld\n"
.LC25:
	.string	"sizeof(*pointer_3_char): %ld\n"
	.section	.rodata.str1.8
	.align 8
.LC26:
	.string	"sizeof(**pointer_3_char): %ld\n"
	.align 8
.LC27:
	.string	"sizeof(***pointer_3_char): %ld\n"
	.section	.rodata.str1.1
.LC28:
	.string	"sizeof(&pointer_3_char): %ld\n"
.LC29:
	.string	"int_int: %d\n"
.LC30:
	.string	"sizeof(int_int): %ld\n"
.LC31:
	.string	"&int_int): %p\n"
.LC32:
	.string	"pointer_int: %p\n"
.LC33:
	.string	"*pointer_int: %d\n"
.LC34:
	.string	"&pointer_int: %p\n"
.LC35:
	.string	"sizeof(pointer_int): %ld\n"
.LC36:
	.string	"sizeof(*pointer_int): %ld\n"
.LC37:
	.string	"sizeof(&pointer_int): %ld\n"
.LC38:
	.string	"pointer_2_int: %p\n"
.LC39:
	.string	"*pointer_2_int: %p\n"
.LC40:
	.string	"**pointer_2_int: %d\n"
.LC41:
	.string	"&pointer_2_int: %p\n"
.LC42:
	.string	"sizeof(pointer_2_int): %ld\n"
.LC43:
	.string	"sizeof(*pointer_2_int): %ld\n"
.LC44:
	.string	"sizeof(**pointer_2_int): %ld\n"
.LC45:
	.string	"sizeof(&pointer_2_int): %ld\n"
.LC46:
	.string	"pointer_3_int: %p\n"
.LC47:
	.string	"*pointer_3_int: %p\n"
.LC48:
	.string	"**pointer_3_int: %p\n"
.LC49:
	.string	"***pointer_3_int: %d\n"
.LC50:
	.string	"&pointer_3_int: %p\n"
.LC51:
	.string	"sizeof(pointer_3_int): %ld\n"
.LC52:
	.string	"sizeof(*pointer_3_int): %ld\n"
.LC53:
	.string	"sizeof(**pointer_3_int): %ld\n"
	.section	.rodata.str1.8
	.align 8
.LC54:
	.string	"sizeof(***pointer_3_int): %ld\n"
	.section	.rodata.str1.1
.LC55:
	.string	"sizeof(&pointer_3_int): %ld\n"
.LC56:
	.string	"array_int_globale[i]:%d\n"
	.section	.rodata.str1.8
	.align 8
.LC58:
	.string	"array_int_globale[i] modificato:%d\n"
	.align 8
.LC60:
	.string	"array_non_inizializzato[i] modificato: %d\n"
	.section	.rodata.str1.1
.LC64:
	.string	"array_int_locale[i]:%d\n"
	.section	.rodata.str1.8
	.align 8
.LC65:
	.string	"array_int_locale[i] modificato: %d\n"
	.align 8
.LC66:
	.string	"array_int_globale[i] azzerato: "
	.section	.rodata.str1.1
.LC67:
	.string	"%d"
	.section	.rodata.str1.8
	.align 8
.LC68:
	.string	"array_non_inizializzato[i] azzerato: "
	.align 8
.LC69:
	.string	"array_int_locale[i] azzerato: "
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	"main"
	.type	"main", @function
"main":
.LFB13:
	.cfi_startproc
	push	r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	mov	esi, 97
	lea	rdi, .LC2[rip]
	push	r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	push	r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	push	r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	push	rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	push	rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	sub	rsp, 136
	.cfi_def_cfa_offset 192
	mov	rax, QWORD PTR fs:40
	mov	QWORD PTR 120[rsp], rax
	xor	eax, eax
	lea	r12, 11[rsp]
	lea	rbp, 16[rsp]
	mov	BYTE PTR 11[rsp], 97
	lea	rbx, 24[rsp]
	mov	QWORD PTR 16[rsp], r12
	mov	QWORD PTR 24[rsp], rbp
	mov	QWORD PTR 32[rsp], rbx
	call	"printf"@PLT
	mov	esi, 1
	lea	rdi, .LC3[rip]
	xor	eax, eax
	call	"printf"@PLT
	mov	rsi, r12
	lea	rdi, .LC4[rip]
	xor	eax, eax
	call	"printf"@PLT
	mov	rsi, QWORD PTR 16[rsp]
	xor	eax, eax
	lea	rdi, .LC5[rip]
	lea	r12, 12[rsp]
	call	"printf"@PLT
	mov	rax, QWORD PTR 16[rsp]
	lea	rdi, .LC6[rip]
	movsx	esi, BYTE PTR [rax]
	xor	eax, eax
	call	"printf"@PLT
	mov	rsi, rbp
	lea	rdi, .LC7[rip]
	xor	eax, eax
	call	"printf"@PLT
	mov	esi, 8
	xor	eax, eax
	lea	rdi, .LC8[rip]
	call	"printf"@PLT
	mov	esi, 1
	xor	eax, eax
	lea	rdi, .LC9[rip]
	call	"printf"@PLT
	mov	esi, 8
	xor	eax, eax
	lea	rdi, .LC10[rip]
	call	"printf"@PLT
	mov	rsi, QWORD PTR 24[rsp]
	xor	eax, eax
	lea	rdi, .LC11[rip]
	lea	rbp, 40[rsp]
	call	"printf"@PLT
	mov	rax, QWORD PTR 24[rsp]
	lea	rdi, .LC12[rip]
	mov	rsi, QWORD PTR [rax]
	xor	eax, eax
	call	"printf"@PLT
	mov	rax, QWORD PTR 24[rsp]
	lea	rdi, .LC13[rip]
	mov	rax, QWORD PTR [rax]
	movsx	esi, BYTE PTR [rax]
	xor	eax, eax
	call	"printf"@PLT
	mov	rsi, rbx
	lea	rdi, .LC14[rip]
	xor	eax, eax
	call	"printf"@PLT
	mov	esi, 8
	xor	eax, eax
	lea	rdi, .LC15[rip]
	call	"printf"@PLT
	mov	esi, 8
	xor	eax, eax
	lea	rdi, .LC16[rip]
	call	"printf"@PLT
	mov	esi, 1
	xor	eax, eax
	lea	rdi, .LC17[rip]
	call	"printf"@PLT
	mov	esi, 8
	xor	eax, eax
	lea	rdi, .LC18[rip]
	call	"printf"@PLT
	mov	rsi, QWORD PTR 32[rsp]
	xor	eax, eax
	lea	rdi, .LC19[rip]
	lea	rbx, 48[rsp]
	call	"printf"@PLT
	mov	rax, QWORD PTR 32[rsp]
	lea	rdi, .LC20[rip]
	mov	rsi, QWORD PTR [rax]
	xor	eax, eax
	call	"printf"@PLT
	mov	rax, QWORD PTR 32[rsp]
	lea	rdi, .LC21[rip]
	mov	rax, QWORD PTR [rax]
	mov	rsi, QWORD PTR [rax]
	xor	eax, eax
	call	"printf"@PLT
	mov	rax, QWORD PTR 32[rsp]
	lea	rdi, .LC22[rip]
	mov	rax, QWORD PTR [rax]
	mov	rax, QWORD PTR [rax]
	movsx	esi, BYTE PTR [rax]
	xor	eax, eax
	call	"printf"@PLT
	lea	rsi, 32[rsp]
	lea	rdi, .LC23[rip]
	xor	eax, eax
	call	"printf"@PLT
	mov	esi, 8
	lea	rdi, .LC24[rip]
	xor	eax, eax
	call	"printf"@PLT
	mov	esi, 8
	lea	rdi, .LC25[rip]
	xor	eax, eax
	call	"printf"@PLT
	mov	esi, 8
	lea	rdi, .LC26[rip]
	xor	eax, eax
	call	"printf"@PLT
	mov	esi, 1
	lea	rdi, .LC27[rip]
	xor	eax, eax
	call	"printf"@PLT
	mov	esi, 8
	lea	rdi, .LC28[rip]
	xor	eax, eax
	call	"printf"@PLT
	mov	edi, 10
	call	"putchar"@PLT
	mov	esi, 12345
	xor	eax, eax
	lea	rdi, .LC29[rip]
	mov	QWORD PTR 40[rsp], r12
	mov	QWORD PTR 56[rsp], rbx
	mov	DWORD PTR 12[rsp], 12345
	mov	QWORD PTR 48[rsp], rbp
	call	"printf"@PLT
	mov	esi, 4
	lea	rdi, .LC30[rip]
	xor	eax, eax
	call	"printf"@PLT
	mov	rsi, r12
	lea	rdi, .LC31[rip]
	xor	eax, eax
	call	"printf"@PLT
	mov	rsi, QWORD PTR 40[rsp]
	xor	eax, eax
	lea	rdi, .LC32[rip]
	lea	r12, "array_int_globale"[rip]
	call	"printf"@PLT
	mov	rax, QWORD PTR 40[rsp]
	lea	r13, 44[r12]
	lea	rdi, .LC33[rip]
	mov	esi, DWORD PTR [rax]
	xor	eax, eax
	call	"printf"@PLT
	mov	rsi, rbp
	lea	rdi, .LC34[rip]
	xor	eax, eax
	call	"printf"@PLT
	mov	esi, 8
	lea	rdi, .LC35[rip]
	xor	eax, eax
	call	"printf"@PLT
	mov	esi, 4
	lea	rdi, .LC36[rip]
	xor	eax, eax
	call	"printf"@PLT
	mov	esi, 8
	lea	rdi, .LC37[rip]
	xor	eax, eax
	call	"printf"@PLT
	mov	rsi, QWORD PTR 48[rsp]
	lea	rdi, .LC38[rip]
	xor	eax, eax
	call	"printf"@PLT
	mov	rax, QWORD PTR 48[rsp]
	lea	rdi, .LC39[rip]
	mov	rsi, QWORD PTR [rax]
	xor	eax, eax
	call	"printf"@PLT
	mov	rax, QWORD PTR 48[rsp]
	lea	rdi, .LC40[rip]
	mov	rax, QWORD PTR [rax]
	mov	esi, DWORD PTR [rax]
	xor	eax, eax
	call	"printf"@PLT
	mov	rsi, rbx
	lea	rdi, .LC41[rip]
	xor	eax, eax
	call	"printf"@PLT
	mov	esi, 8
	xor	eax, eax
	mov	rbx, r12
	lea	rdi, .LC42[rip]
	call	"printf"@PLT
	mov	esi, 8
	lea	rdi, .LC43[rip]
	xor	eax, eax
	call	"printf"@PLT
	mov	esi, 4
	lea	rdi, .LC44[rip]
	xor	eax, eax
	call	"printf"@PLT
	mov	esi, 8
	lea	rdi, .LC45[rip]
	xor	eax, eax
	call	"printf"@PLT
	mov	rsi, QWORD PTR 56[rsp]
	lea	rdi, .LC46[rip]
	xor	eax, eax
	call	"printf"@PLT
	mov	rax, QWORD PTR 56[rsp]
	lea	rdi, .LC47[rip]
	mov	rsi, QWORD PTR [rax]
	xor	eax, eax
	call	"printf"@PLT
	mov	rax, QWORD PTR 56[rsp]
	lea	rdi, .LC48[rip]
	mov	rax, QWORD PTR [rax]
	mov	rsi, QWORD PTR [rax]
	xor	eax, eax
	call	"printf"@PLT
	mov	rax, QWORD PTR 56[rsp]
	lea	rdi, .LC49[rip]
	mov	rax, QWORD PTR [rax]
	mov	rax, QWORD PTR [rax]
	mov	esi, DWORD PTR [rax]
	xor	eax, eax
	call	"printf"@PLT
	lea	rsi, 56[rsp]
	lea	rdi, .LC50[rip]
	xor	eax, eax
	call	"printf"@PLT
	mov	esi, 8
	lea	rdi, .LC51[rip]
	xor	eax, eax
	call	"printf"@PLT
	mov	esi, 8
	lea	rdi, .LC52[rip]
	xor	eax, eax
	call	"printf"@PLT
	mov	esi, 8
	lea	rdi, .LC53[rip]
	xor	eax, eax
	call	"printf"@PLT
	mov	esi, 4
	lea	rdi, .LC54[rip]
	xor	eax, eax
	call	"printf"@PLT
	mov	esi, 8
	lea	rdi, .LC55[rip]
	xor	eax, eax
	call	"printf"@PLT
	mov	edi, 10
	call	"putchar"@PLT
	.p2align 4
	.p2align 3
.L9:
	mov	esi, DWORD PTR [rbx]
	lea	rdi, .LC56[rip]
	xor	eax, eax
	add	rbx, 4
	call	"printf"@PLT
	cmp	r13, rbx
	jne	.L9
	mov	edi, 10
	call	"putchar"@PLT
	lea	rdx, "array_int_globale"[rip+40]
	movq	xmm0, QWORD PTR .LC0[rip]
	lea	rax, -40[rdx]
.L10:
	movdqa	xmm1, xmm0
	add	rax, 8
	movq	xmm3, QWORD PTR .LC57[rip]
	pslld	xmm1, 1
	movq	QWORD PTR -8[rax], xmm1
	paddd	xmm0, xmm3
	cmp	rax, rdx
	jne	.L10
	mov	DWORD PTR "array_int_globale"[rip+40], 20
	lea	rbx, "array_int_globale"[rip]
	.p2align 4
	.p2align 3
.L11:
	mov	esi, DWORD PTR [rbx]
	lea	rdi, .LC58[rip]
	xor	eax, eax
	add	rbx, 4
	call	"printf"@PLT
	cmp	rbx, r13
	jne	.L11
	mov	edi, 10
	lea	rbx, "array_non_inizializzato"[rip]
	call	"putchar"@PLT
	mov	ecx, 4
	movdqa	xmm0, XMMWORD PTR .LC1[rip]
	mov	rax, rbx
	movd	xmm2, ecx
	lea	rbp, 400[rbx]
	pshufd	xmm2, xmm2, 0
	.p2align 5
	.p2align 4
	.p2align 3
.L12:
	movdqa	xmm1, xmm0
	add	rax, 16
	paddd	xmm0, xmm2
	pslld	xmm1, 1
	movaps	XMMWORD PTR -16[rax], xmm1
	cmp	rax, rbp
	jne	.L12
	lea	r14, "array_non_inizializzato"[rip]
	.p2align 4
	.p2align 3
.L13:
	mov	esi, DWORD PTR [r14]
	lea	rdi, .LC60[rip]
	xor	eax, eax
	add	r14, 4
	call	"printf"@PLT
	cmp	r14, rbp
	jne	.L13
	mov	edi, 10
	lea	r15, 64[rsp]
	call	"putchar"@PLT
	movdqa	xmm0, XMMWORD PTR .LC61[rip]
	mov	DWORD PTR 104[rsp], 0
	mov	r14, r15
	movabs	rax, 4294967298
	movaps	XMMWORD PTR 64[rsp], xmm0
	movdqa	xmm0, XMMWORD PTR .LC62[rip]
	mov	QWORD PTR 96[rsp], rax
	movaps	XMMWORD PTR 80[rsp], xmm0
	.p2align 4
	.p2align 3
.L14:
	mov	esi, DWORD PTR [r14]
	lea	rdi, .LC64[rip]
	xor	eax, eax
	add	r14, 4
	call	"printf"@PLT
	lea	rax, 108[rsp]
	cmp	rax, r14
	jne	.L14
	mov	edi, 10
	call	"putchar"@PLT
	lea	rcx, 40[r15]
	mov	rax, r15
	movq	xmm0, QWORD PTR .LC0[rip]
.L15:
	movdqa	xmm1, xmm0
	add	rax, 8
	movq	xmm4, QWORD PTR .LC57[rip]
	pslld	xmm1, 1
	movq	QWORD PTR -8[rax], xmm1
	paddd	xmm0, xmm4
	cmp	rcx, rax
	jne	.L15
	mov	DWORD PTR 104[rsp], 20
	.p2align 4
	.p2align 3
.L16:
	mov	esi, DWORD PTR [r15]
	lea	rdi, .LC65[rip]
	xor	eax, eax
	add	r15, 4
	call	"printf"@PLT
	lea	rax, 108[rsp]
	cmp	rax, r15
	jne	.L16
	mov	edi, 10
	call	"putchar"@PLT
	pxor	xmm0, xmm0
	mov	edx, 400
	xor	esi, esi
	lea	rdi, "array_non_inizializzato"[rip]
	movaps	XMMWORD PTR "array_int_globale"[rip+16], xmm0
	movaps	XMMWORD PTR "array_int_globale"[rip], xmm0
	movups	XMMWORD PTR "array_int_globale"[rip+28], xmm0
	call	"memset"@PLT
	lea	rdi, .LC66[rip]
	xor	eax, eax
	call	"printf"@PLT
	.p2align 4
	.p2align 3
.L17:
	mov	esi, DWORD PTR [r12]
	lea	rdi, .LC67[rip]
	xor	eax, eax
	add	r12, 4
	call	"printf"@PLT
	cmp	r12, r13
	jne	.L17
	mov	edi, 10
	call	"putchar"@PLT
	lea	rdi, .LC68[rip]
	xor	eax, eax
	call	"printf"@PLT
	.p2align 4
	.p2align 3
.L18:
	mov	esi, DWORD PTR [rbx]
	lea	rdi, .LC67[rip]
	xor	eax, eax
	add	rbx, 4
	call	"printf"@PLT
	cmp	rbx, rbp
	jne	.L18
	mov	edi, 10
	mov	ebx, 11
	call	"putchar"@PLT
	lea	rdi, .LC69[rip]
	xor	eax, eax
	call	"printf"@PLT
	.p2align 4
	.p2align 3
.L19:
	xor	esi, esi
	xor	eax, eax
	lea	rdi, .LC67[rip]
	call	"printf"@PLT
	sub	ebx, 1
	jne	.L19
	mov	rax, QWORD PTR 120[rsp]
	sub	rax, QWORD PTR fs:40
	jne	.L33
	add	rsp, 136
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	xor	eax, eax
	pop	rbx
	.cfi_def_cfa_offset 48
	pop	rbp
	.cfi_def_cfa_offset 40
	pop	r12
	.cfi_def_cfa_offset 32
	pop	r13
	.cfi_def_cfa_offset 24
	pop	r14
	.cfi_def_cfa_offset 16
	pop	r15
	.cfi_def_cfa_offset 8
	ret
.L33:
	.cfi_restore_state
	call	"__stack_chk_fail"@PLT
	.cfi_endproc
.LFE13:
	.size	"main", .-"main"
	.globl	"array_int_globale"
	.data
	.align 32
	.type	"array_int_globale", @object
	.size	"array_int_globale", 44
"array_int_globale":
	.long	0
	.long	1
	.long	2
	.long	3
	.long	4
	.long	5
	.long	6
	.long	7
	.long	8
	.long	9
	.long	10
	.globl	"array_non_inizializzato"
	.bss
	.align 32
	.type	"array_non_inizializzato", @object
	.size	"array_non_inizializzato", 400
"array_non_inizializzato":
	.zero	400
	.set	.LC0,.LC1
	.section	.rodata.cst16,"aM",@progbits,16
	.align 16
.LC1:
	.long	0
	.long	1
	.long	2
	.long	3
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC57:
	.long	2
	.long	2
	.section	.rodata.cst16
	.align 16
.LC61:
	.long	10
	.long	9
	.long	8
	.long	7
	.align 16
.LC62:
	.long	6
	.long	5
	.long	4
	.long	3
	.ident	"GCC: (GNU) 16.2.1 20260810"
	.section	.note.GNU-stack,"",@progbits
