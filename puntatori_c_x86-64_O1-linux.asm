	.file	"puntatori_c.c"
	.intel_syntax noprefix
	.text
	.globl	"scrivi_array"
	.type	"scrivi_array", @function
"scrivi_array":
.LFB11:
	.cfi_startproc
	test	esi, esi
	jle	.L1
	movsxd	rsi, esi
	lea	rdx, [rdi+rsi*4]
	mov	eax, 0
	.p2align 4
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
	.globl	"azzera_array"
	.type	"azzera_array", @function
"azzera_array":
.LFB12:
	.cfi_startproc
	test	esi, esi
	jle	.L5
	movsxd	rsi, esi
	lea	rax, [rdi+rsi*4]
	.p2align 4
.L7:
	mov	DWORD PTR [rdi], 0
	add	rdi, 4
	cmp	rdi, rax
	jne	.L7
.L5:
	ret
	.cfi_endproc
.LFE12:
	.size	"azzera_array", .-"azzera_array"
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC0:
	.string	"char_char: %c\n"
.LC1:
	.string	"sizeof(char_char): %ld\n"
.LC2:
	.string	"&char_char: %p\n"
.LC3:
	.string	"pointer_char: %p\n"
.LC4:
	.string	"*pointer_char: %c\n"
.LC5:
	.string	"&pointer_char: %p\n"
.LC6:
	.string	"sizeof(pointer_char): %ld\n"
.LC7:
	.string	"sizeof(*pointer_char): %ld\n"
.LC8:
	.string	"sizeof(&pointer_char): %ld\n"
.LC9:
	.string	"pointer_2_char: %p\n"
.LC10:
	.string	"*pointer_2_char: %p\n"
.LC11:
	.string	"**pointer_2_char: %c\n"
.LC12:
	.string	"&pointer_2_char: %p\n"
.LC13:
	.string	"sizeof(pointer_2_char): %ld\n"
.LC14:
	.string	"sizeof(*pointer_2_char): %ld\n"
	.section	.rodata.str1.8,"aMS",@progbits,1
	.align 8
.LC15:
	.string	"sizeof(**pointer_2_char): %ld\n"
	.section	.rodata.str1.1
.LC16:
	.string	"sizeof(&pointer_2_char): %ld\n"
.LC17:
	.string	"pointer_3_char: %p\n"
.LC18:
	.string	"*pointer_3_char: %p\n"
.LC19:
	.string	"**pointer_3_char: %p\n"
.LC20:
	.string	"***pointer_3_char: %c\n"
.LC21:
	.string	"&pointer_3_char: %p\n"
.LC22:
	.string	"sizeof(pointer_3_char): %ld\n"
.LC23:
	.string	"sizeof(*pointer_3_char): %ld\n"
	.section	.rodata.str1.8
	.align 8
.LC24:
	.string	"sizeof(**pointer_3_char): %ld\n"
	.align 8
.LC25:
	.string	"sizeof(***pointer_3_char): %ld\n"
	.section	.rodata.str1.1
.LC26:
	.string	"sizeof(&pointer_3_char): %ld\n"
.LC27:
	.string	"int_int: %d\n"
.LC28:
	.string	"sizeof(int_int): %ld\n"
.LC29:
	.string	"&int_int): %p\n"
.LC30:
	.string	"pointer_int: %p\n"
.LC31:
	.string	"*pointer_int: %d\n"
.LC32:
	.string	"&pointer_int: %p\n"
.LC33:
	.string	"sizeof(pointer_int): %ld\n"
.LC34:
	.string	"sizeof(*pointer_int): %ld\n"
.LC35:
	.string	"sizeof(&pointer_int): %ld\n"
.LC36:
	.string	"pointer_2_int: %p\n"
.LC37:
	.string	"*pointer_2_int: %p\n"
.LC38:
	.string	"**pointer_2_int: %d\n"
.LC39:
	.string	"&pointer_2_int: %p\n"
.LC40:
	.string	"sizeof(pointer_2_int): %ld\n"
.LC41:
	.string	"sizeof(*pointer_2_int): %ld\n"
.LC42:
	.string	"sizeof(**pointer_2_int): %ld\n"
.LC43:
	.string	"sizeof(&pointer_2_int): %ld\n"
.LC44:
	.string	"pointer_3_int: %p\n"
.LC45:
	.string	"*pointer_3_int: %p\n"
.LC46:
	.string	"**pointer_3_int: %p\n"
.LC47:
	.string	"***pointer_3_int: %d\n"
.LC48:
	.string	"&pointer_3_int: %p\n"
.LC49:
	.string	"sizeof(pointer_3_int): %ld\n"
.LC50:
	.string	"sizeof(*pointer_3_int): %ld\n"
.LC51:
	.string	"sizeof(**pointer_3_int): %ld\n"
	.section	.rodata.str1.8
	.align 8
.LC52:
	.string	"sizeof(***pointer_3_int): %ld\n"
	.section	.rodata.str1.1
.LC53:
	.string	"sizeof(&pointer_3_int): %ld\n"
.LC54:
	.string	"array_int_globale[i]:%d\n"
	.section	.rodata.str1.8
	.align 8
.LC55:
	.string	"array_int_globale[i] modificato:%d\n"
	.align 8
.LC56:
	.string	"array_non_inizializzato[i] modificato: %d\n"
	.section	.rodata.str1.1
.LC57:
	.string	"array_int_locale[i]:%d\n"
	.section	.rodata.str1.8
	.align 8
.LC58:
	.string	"array_int_locale[i] modificato: %d\n"
	.align 8
.LC59:
	.string	"array_int_globale[i] azzerato: "
	.section	.rodata.str1.1
.LC60:
	.string	"%d"
	.section	.rodata.str1.8
	.align 8
.LC61:
	.string	"array_non_inizializzato[i] azzerato: "
	.align 8
.LC62:
	.string	"array_int_locale[i] azzerato: "
	.text
	.globl	"main"
	.type	"main", @function
"main":
.LFB13:
	.cfi_startproc
	push	r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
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
	mov	BYTE PTR 11[rsp], 97
	lea	r12, 11[rsp]
	mov	QWORD PTR 16[rsp], r12
	lea	rbp, 16[rsp]
	mov	QWORD PTR 24[rsp], rbp
	lea	rbx, 24[rsp]
	mov	QWORD PTR 32[rsp], rbx
	mov	esi, 97
	lea	rdi, .LC0[rip]
	call	"printf"@PLT
	mov	esi, 1
	lea	rdi, .LC1[rip]
	mov	eax, 0
	call	"printf"@PLT
	mov	rsi, r12
	lea	rdi, .LC2[rip]
	mov	eax, 0
	call	"printf"@PLT
	mov	rsi, QWORD PTR 16[rsp]
	lea	rdi, .LC3[rip]
	mov	eax, 0
	call	"printf"@PLT
	mov	rax, QWORD PTR 16[rsp]
	movsx	esi, BYTE PTR [rax]
	lea	rdi, .LC4[rip]
	mov	eax, 0
	call	"printf"@PLT
	mov	rsi, rbp
	lea	rdi, .LC5[rip]
	mov	eax, 0
	call	"printf"@PLT
	mov	esi, 8
	lea	rdi, .LC6[rip]
	mov	eax, 0
	call	"printf"@PLT
	mov	esi, 1
	lea	rdi, .LC7[rip]
	mov	eax, 0
	call	"printf"@PLT
	mov	esi, 8
	lea	rdi, .LC8[rip]
	mov	eax, 0
	call	"printf"@PLT
	mov	rsi, QWORD PTR 24[rsp]
	lea	rdi, .LC9[rip]
	mov	eax, 0
	call	"printf"@PLT
	mov	rax, QWORD PTR 24[rsp]
	mov	rsi, QWORD PTR [rax]
	lea	rdi, .LC10[rip]
	mov	eax, 0
	call	"printf"@PLT
	mov	rax, QWORD PTR 24[rsp]
	mov	rax, QWORD PTR [rax]
	movsx	esi, BYTE PTR [rax]
	lea	rdi, .LC11[rip]
	mov	eax, 0
	call	"printf"@PLT
	mov	rsi, rbx
	lea	rdi, .LC12[rip]
	mov	eax, 0
	call	"printf"@PLT
	mov	esi, 8
	lea	rdi, .LC13[rip]
	mov	eax, 0
	call	"printf"@PLT
	mov	esi, 8
	lea	rdi, .LC14[rip]
	mov	eax, 0
	call	"printf"@PLT
	mov	esi, 1
	lea	rdi, .LC15[rip]
	mov	eax, 0
	call	"printf"@PLT
	mov	esi, 8
	lea	rdi, .LC16[rip]
	mov	eax, 0
	call	"printf"@PLT
	mov	rsi, QWORD PTR 32[rsp]
	lea	rdi, .LC17[rip]
	mov	eax, 0
	call	"printf"@PLT
	mov	rax, QWORD PTR 32[rsp]
	mov	rsi, QWORD PTR [rax]
	lea	rdi, .LC18[rip]
	mov	eax, 0
	call	"printf"@PLT
	mov	rax, QWORD PTR 32[rsp]
	mov	rax, QWORD PTR [rax]
	mov	rsi, QWORD PTR [rax]
	lea	rdi, .LC19[rip]
	mov	eax, 0
	call	"printf"@PLT
	mov	rax, QWORD PTR 32[rsp]
	mov	rax, QWORD PTR [rax]
	mov	rax, QWORD PTR [rax]
	movsx	esi, BYTE PTR [rax]
	lea	rdi, .LC20[rip]
	mov	eax, 0
	call	"printf"@PLT
	lea	rsi, 32[rsp]
	lea	rdi, .LC21[rip]
	mov	eax, 0
	call	"printf"@PLT
	mov	esi, 8
	lea	rdi, .LC22[rip]
	mov	eax, 0
	call	"printf"@PLT
	mov	esi, 8
	lea	rdi, .LC23[rip]
	mov	eax, 0
	call	"printf"@PLT
	mov	esi, 8
	lea	rdi, .LC24[rip]
	mov	eax, 0
	call	"printf"@PLT
	mov	esi, 1
	lea	rdi, .LC25[rip]
	mov	eax, 0
	call	"printf"@PLT
	mov	esi, 8
	lea	rdi, .LC26[rip]
	mov	eax, 0
	call	"printf"@PLT
	mov	edi, 10
	call	"putchar"@PLT
	mov	DWORD PTR 12[rsp], 12345
	lea	r12, 12[rsp]
	mov	QWORD PTR 40[rsp], r12
	lea	rbp, 40[rsp]
	mov	QWORD PTR 48[rsp], rbp
	lea	rbx, 48[rsp]
	mov	QWORD PTR 56[rsp], rbx
	mov	esi, 12345
	lea	rdi, .LC27[rip]
	mov	eax, 0
	call	"printf"@PLT
	mov	esi, 4
	lea	rdi, .LC28[rip]
	mov	eax, 0
	call	"printf"@PLT
	mov	rsi, r12
	lea	rdi, .LC29[rip]
	mov	eax, 0
	call	"printf"@PLT
	mov	rsi, QWORD PTR 40[rsp]
	lea	rdi, .LC30[rip]
	mov	eax, 0
	call	"printf"@PLT
	mov	rax, QWORD PTR 40[rsp]
	mov	esi, DWORD PTR [rax]
	lea	rdi, .LC31[rip]
	mov	eax, 0
	call	"printf"@PLT
	mov	rsi, rbp
	lea	rdi, .LC32[rip]
	mov	eax, 0
	call	"printf"@PLT
	mov	esi, 8
	lea	rdi, .LC33[rip]
	mov	eax, 0
	call	"printf"@PLT
	mov	esi, 4
	lea	rdi, .LC34[rip]
	mov	eax, 0
	call	"printf"@PLT
	mov	esi, 8
	lea	rdi, .LC35[rip]
	mov	eax, 0
	call	"printf"@PLT
	mov	rsi, QWORD PTR 48[rsp]
	lea	rdi, .LC36[rip]
	mov	eax, 0
	call	"printf"@PLT
	mov	rax, QWORD PTR 48[rsp]
	mov	rsi, QWORD PTR [rax]
	lea	rdi, .LC37[rip]
	mov	eax, 0
	call	"printf"@PLT
	mov	rax, QWORD PTR 48[rsp]
	mov	rax, QWORD PTR [rax]
	mov	esi, DWORD PTR [rax]
	lea	rdi, .LC38[rip]
	mov	eax, 0
	call	"printf"@PLT
	mov	rsi, rbx
	lea	rdi, .LC39[rip]
	mov	eax, 0
	call	"printf"@PLT
	mov	esi, 8
	lea	rdi, .LC40[rip]
	mov	eax, 0
	call	"printf"@PLT
	mov	esi, 8
	lea	rdi, .LC41[rip]
	mov	eax, 0
	call	"printf"@PLT
	mov	esi, 4
	lea	rdi, .LC42[rip]
	mov	eax, 0
	call	"printf"@PLT
	mov	esi, 8
	lea	rdi, .LC43[rip]
	mov	eax, 0
	call	"printf"@PLT
	mov	rsi, QWORD PTR 56[rsp]
	lea	rdi, .LC44[rip]
	mov	eax, 0
	call	"printf"@PLT
	mov	rax, QWORD PTR 56[rsp]
	mov	rsi, QWORD PTR [rax]
	lea	rdi, .LC45[rip]
	mov	eax, 0
	call	"printf"@PLT
	mov	rax, QWORD PTR 56[rsp]
	mov	rax, QWORD PTR [rax]
	mov	rsi, QWORD PTR [rax]
	lea	rdi, .LC46[rip]
	mov	eax, 0
	call	"printf"@PLT
	mov	rax, QWORD PTR 56[rsp]
	mov	rax, QWORD PTR [rax]
	mov	rax, QWORD PTR [rax]
	mov	esi, DWORD PTR [rax]
	lea	rdi, .LC47[rip]
	mov	eax, 0
	call	"printf"@PLT
	lea	rsi, 56[rsp]
	lea	rdi, .LC48[rip]
	mov	eax, 0
	call	"printf"@PLT
	mov	esi, 8
	lea	rdi, .LC49[rip]
	mov	eax, 0
	call	"printf"@PLT
	mov	esi, 8
	lea	rdi, .LC50[rip]
	mov	eax, 0
	call	"printf"@PLT
	mov	esi, 8
	lea	rdi, .LC51[rip]
	mov	eax, 0
	call	"printf"@PLT
	mov	esi, 4
	lea	rdi, .LC52[rip]
	mov	eax, 0
	call	"printf"@PLT
	mov	esi, 8
	lea	rdi, .LC53[rip]
	mov	eax, 0
	call	"printf"@PLT
	mov	edi, 10
	call	"putchar"@PLT
	lea	r12, "array_int_globale"[rip]
	lea	r15, 44[r12]
	mov	rbx, r12
	lea	rbp, .LC54[rip]
.L10:
	mov	esi, DWORD PTR [rbx]
	mov	rdi, rbp
	mov	eax, 0
	call	"printf"@PLT
	add	rbx, 4
	cmp	rbx, r15
	jne	.L10
	mov	edi, 10
	call	"putchar"@PLT
	mov	esi, 11
	lea	rdi, "array_int_globale"[rip]
	call	"scrivi_array"
	mov	rbx, r12
	lea	rbp, .LC55[rip]
.L11:
	mov	esi, DWORD PTR [rbx]
	mov	rdi, rbp
	mov	eax, 0
	call	"printf"@PLT
	add	rbx, 4
	cmp	rbx, r15
	jne	.L11
	mov	edi, 10
	call	"putchar"@PLT
	lea	r13, "array_non_inizializzato"[rip]
	mov	esi, 100
	mov	rdi, r13
	call	"scrivi_array"
	mov	rbx, r13
	lea	rbp, 400[r13]
	lea	r14, .LC56[rip]
.L12:
	mov	esi, DWORD PTR 0[r13]
	mov	rdi, r14
	mov	eax, 0
	call	"printf"@PLT
	add	r13, 4
	cmp	r13, rbp
	jne	.L12
	mov	edi, 10
	call	"putchar"@PLT
	mov	DWORD PTR 64[rsp], 10
	mov	DWORD PTR 68[rsp], 9
	mov	DWORD PTR 72[rsp], 8
	mov	DWORD PTR 76[rsp], 7
	mov	DWORD PTR 80[rsp], 6
	mov	DWORD PTR 84[rsp], 5
	mov	DWORD PTR 88[rsp], 4
	mov	DWORD PTR 92[rsp], 3
	mov	DWORD PTR 96[rsp], 2
	mov	DWORD PTR 100[rsp], 1
	mov	DWORD PTR 104[rsp], 0
	lea	r13, 64[rsp]
	mov	r14, r13
.L13:
	mov	esi, DWORD PTR [r14]
	lea	rdi, .LC57[rip]
	mov	eax, 0
	call	"printf"@PLT
	add	r14, 4
	lea	rax, 108[rsp]
	cmp	r14, rax
	jne	.L13
	mov	edi, 10
	call	"putchar"@PLT
	lea	rdi, 64[rsp]
	mov	esi, 11
	call	"scrivi_array"
	mov	r14, r13
.L14:
	mov	esi, DWORD PTR [r14]
	lea	rdi, .LC58[rip]
	mov	eax, 0
	call	"printf"@PLT
	add	r14, 4
	lea	rax, 108[rsp]
	cmp	r14, rax
	jne	.L14
	mov	edi, 10
	call	"putchar"@PLT
	mov	esi, 11
	lea	rdi, "array_int_globale"[rip]
	call	"azzera_array"
	mov	esi, 100
	lea	rdi, "array_non_inizializzato"[rip]
	call	"azzera_array"
	lea	rdi, 64[rsp]
	mov	esi, 11
	call	"azzera_array"
	lea	rdi, .LC59[rip]
	mov	eax, 0
	call	"printf"@PLT
	lea	r14, .LC60[rip]
.L15:
	mov	esi, DWORD PTR [r12]
	mov	rdi, r14
	mov	eax, 0
	call	"printf"@PLT
	add	r12, 4
	cmp	r12, r15
	jne	.L15
	mov	edi, 10
	call	"putchar"@PLT
	lea	rdi, .LC61[rip]
	mov	eax, 0
	call	"printf"@PLT
	lea	r12, .LC60[rip]
.L16:
	mov	esi, DWORD PTR [rbx]
	mov	rdi, r12
	mov	eax, 0
	call	"printf"@PLT
	add	rbx, 4
	cmp	rbx, rbp
	jne	.L16
	mov	edi, 10
	call	"putchar"@PLT
	lea	rdi, .LC62[rip]
	mov	eax, 0
	call	"printf"@PLT
	lea	rbx, .LC60[rip]
.L17:
	mov	esi, DWORD PTR 0[r13]
	mov	rdi, rbx
	mov	eax, 0
	call	"printf"@PLT
	add	r13, 4
	lea	rax, 108[rsp]
	cmp	r13, rax
	jne	.L17
	mov	rax, QWORD PTR 120[rsp]
	sub	rax, QWORD PTR fs:40
	jne	.L28
	mov	eax, 0
	add	rsp, 136
	.cfi_remember_state
	.cfi_def_cfa_offset 56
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
.L28:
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
	.ident	"GCC: (GNU) 16.2.1 20260810"
	.section	.note.GNU-stack,"",@progbits
