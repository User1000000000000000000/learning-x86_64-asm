	.file	"puntatori_c.c"
	.intel_syntax noprefix
	.text
	.globl	"array_non_inizializzato"
	.bss
	.align 32
	.type	"array_non_inizializzato", @object
	.size	"array_non_inizializzato", 400
"array_non_inizializzato":
	.zero	400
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
	.text
	.globl	"scrivi_array"
	.type	"scrivi_array", @function
"scrivi_array":
.LFB0:
	.cfi_startproc
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	mov	QWORD PTR -24[rbp], rdi
	mov	DWORD PTR -28[rbp], esi
	mov	DWORD PTR -4[rbp], 0
	jmp	.L2
.L3:
	mov	eax, DWORD PTR -4[rbp]
	lea	edx, [rax+rax]
	mov	rax, QWORD PTR -24[rbp]
	mov	DWORD PTR [rax], edx
	add	QWORD PTR -24[rbp], 4
	add	DWORD PTR -4[rbp], 1
.L2:
	mov	eax, DWORD PTR -4[rbp]
	cmp	eax, DWORD PTR -28[rbp]
	jl	.L3
	nop
	nop
	pop	rbp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE0:
	.size	"scrivi_array", .-"scrivi_array"
	.globl	"azzera_array"
	.type	"azzera_array", @function
"azzera_array":
.LFB1:
	.cfi_startproc
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	mov	QWORD PTR -24[rbp], rdi
	mov	DWORD PTR -28[rbp], esi
	mov	DWORD PTR -4[rbp], 0
	jmp	.L5
.L6:
	mov	rax, QWORD PTR -24[rbp]
	mov	DWORD PTR [rax], 0
	add	QWORD PTR -24[rbp], 4
	add	DWORD PTR -4[rbp], 1
.L5:
	mov	eax, DWORD PTR -4[rbp]
	cmp	eax, DWORD PTR -28[rbp]
	jl	.L6
	nop
	nop
	pop	rbp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE1:
	.size	"azzera_array", .-"azzera_array"
	.section	.rodata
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
	.align 8
.LC15:
	.string	"sizeof(**pointer_2_char): %ld\n"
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
	.align 8
.LC24:
	.string	"sizeof(**pointer_3_char): %ld\n"
	.align 8
.LC25:
	.string	"sizeof(***pointer_3_char): %ld\n"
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
	.align 8
.LC52:
	.string	"sizeof(***pointer_3_int): %ld\n"
.LC53:
	.string	"sizeof(&pointer_3_int): %ld\n"
.LC54:
	.string	"array_int_globale[i]:%d\n"
	.align 8
.LC55:
	.string	"array_int_globale[i] modificato:%d\n"
	.align 8
.LC56:
	.string	"array_non_inizializzato[i] modificato: %d\n"
.LC57:
	.string	"array_int_locale[i]:%d\n"
	.align 8
.LC58:
	.string	"array_int_locale[i] modificato: %d\n"
	.align 8
.LC59:
	.string	"array_int_globale[i] azzerato: "
.LC60:
	.string	"%d"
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
.LFB2:
	.cfi_startproc
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	sub	rsp, 160
	mov	rax, QWORD PTR fs:40
	mov	QWORD PTR -8[rbp], rax
	xor	eax, eax
	mov	BYTE PTR -157[rbp], 97
	lea	rax, -157[rbp]
	mov	QWORD PTR -120[rbp], rax
	lea	rax, -120[rbp]
	mov	QWORD PTR -112[rbp], rax
	lea	rax, -112[rbp]
	mov	QWORD PTR -104[rbp], rax
	movzx	eax, BYTE PTR -157[rbp]
	movsx	eax, al
	lea	rdx, .LC0[rip]
	mov	esi, eax
	mov	rdi, rdx
	mov	eax, 0
	call	"printf"@PLT
	lea	rax, .LC1[rip]
	mov	esi, 1
	mov	rdi, rax
	mov	eax, 0
	call	"printf"@PLT
	lea	rax, -157[rbp]
	lea	rdx, .LC2[rip]
	mov	rsi, rax
	mov	rdi, rdx
	mov	eax, 0
	call	"printf"@PLT
	mov	rax, QWORD PTR -120[rbp]
	lea	rdx, .LC3[rip]
	mov	rsi, rax
	mov	rdi, rdx
	mov	eax, 0
	call	"printf"@PLT
	mov	rax, QWORD PTR -120[rbp]
	movzx	eax, BYTE PTR [rax]
	movsx	eax, al
	lea	rdx, .LC4[rip]
	mov	esi, eax
	mov	rdi, rdx
	mov	eax, 0
	call	"printf"@PLT
	lea	rax, -120[rbp]
	lea	rdx, .LC5[rip]
	mov	rsi, rax
	mov	rdi, rdx
	mov	eax, 0
	call	"printf"@PLT
	lea	rax, .LC6[rip]
	mov	esi, 8
	mov	rdi, rax
	mov	eax, 0
	call	"printf"@PLT
	lea	rax, .LC7[rip]
	mov	esi, 1
	mov	rdi, rax
	mov	eax, 0
	call	"printf"@PLT
	lea	rax, .LC8[rip]
	mov	esi, 8
	mov	rdi, rax
	mov	eax, 0
	call	"printf"@PLT
	mov	rax, QWORD PTR -112[rbp]
	lea	rdx, .LC9[rip]
	mov	rsi, rax
	mov	rdi, rdx
	mov	eax, 0
	call	"printf"@PLT
	mov	rax, QWORD PTR -112[rbp]
	mov	rax, QWORD PTR [rax]
	lea	rdx, .LC10[rip]
	mov	rsi, rax
	mov	rdi, rdx
	mov	eax, 0
	call	"printf"@PLT
	mov	rax, QWORD PTR -112[rbp]
	mov	rax, QWORD PTR [rax]
	movzx	eax, BYTE PTR [rax]
	movsx	eax, al
	lea	rdx, .LC11[rip]
	mov	esi, eax
	mov	rdi, rdx
	mov	eax, 0
	call	"printf"@PLT
	lea	rax, -112[rbp]
	lea	rdx, .LC12[rip]
	mov	rsi, rax
	mov	rdi, rdx
	mov	eax, 0
	call	"printf"@PLT
	lea	rax, .LC13[rip]
	mov	esi, 8
	mov	rdi, rax
	mov	eax, 0
	call	"printf"@PLT
	lea	rax, .LC14[rip]
	mov	esi, 8
	mov	rdi, rax
	mov	eax, 0
	call	"printf"@PLT
	lea	rax, .LC15[rip]
	mov	esi, 1
	mov	rdi, rax
	mov	eax, 0
	call	"printf"@PLT
	lea	rax, .LC16[rip]
	mov	esi, 8
	mov	rdi, rax
	mov	eax, 0
	call	"printf"@PLT
	mov	rax, QWORD PTR -104[rbp]
	lea	rdx, .LC17[rip]
	mov	rsi, rax
	mov	rdi, rdx
	mov	eax, 0
	call	"printf"@PLT
	mov	rax, QWORD PTR -104[rbp]
	mov	rax, QWORD PTR [rax]
	lea	rdx, .LC18[rip]
	mov	rsi, rax
	mov	rdi, rdx
	mov	eax, 0
	call	"printf"@PLT
	mov	rax, QWORD PTR -104[rbp]
	mov	rax, QWORD PTR [rax]
	mov	rax, QWORD PTR [rax]
	lea	rdx, .LC19[rip]
	mov	rsi, rax
	mov	rdi, rdx
	mov	eax, 0
	call	"printf"@PLT
	mov	rax, QWORD PTR -104[rbp]
	mov	rax, QWORD PTR [rax]
	mov	rax, QWORD PTR [rax]
	movzx	eax, BYTE PTR [rax]
	movsx	eax, al
	lea	rdx, .LC20[rip]
	mov	esi, eax
	mov	rdi, rdx
	mov	eax, 0
	call	"printf"@PLT
	lea	rax, -104[rbp]
	lea	rdx, .LC21[rip]
	mov	rsi, rax
	mov	rdi, rdx
	mov	eax, 0
	call	"printf"@PLT
	lea	rax, .LC22[rip]
	mov	esi, 8
	mov	rdi, rax
	mov	eax, 0
	call	"printf"@PLT
	lea	rax, .LC23[rip]
	mov	esi, 8
	mov	rdi, rax
	mov	eax, 0
	call	"printf"@PLT
	lea	rax, .LC24[rip]
	mov	esi, 8
	mov	rdi, rax
	mov	eax, 0
	call	"printf"@PLT
	lea	rax, .LC25[rip]
	mov	esi, 1
	mov	rdi, rax
	mov	eax, 0
	call	"printf"@PLT
	lea	rax, .LC26[rip]
	mov	esi, 8
	mov	rdi, rax
	mov	eax, 0
	call	"printf"@PLT
	mov	edi, 10
	call	"putchar"@PLT
	mov	DWORD PTR -156[rbp], 12345
	lea	rax, -156[rbp]
	mov	QWORD PTR -96[rbp], rax
	lea	rax, -96[rbp]
	mov	QWORD PTR -88[rbp], rax
	lea	rax, -88[rbp]
	mov	QWORD PTR -80[rbp], rax
	mov	eax, DWORD PTR -156[rbp]
	lea	rdx, .LC27[rip]
	mov	esi, eax
	mov	rdi, rdx
	mov	eax, 0
	call	"printf"@PLT
	lea	rax, .LC28[rip]
	mov	esi, 4
	mov	rdi, rax
	mov	eax, 0
	call	"printf"@PLT
	lea	rax, -156[rbp]
	lea	rdx, .LC29[rip]
	mov	rsi, rax
	mov	rdi, rdx
	mov	eax, 0
	call	"printf"@PLT
	mov	rax, QWORD PTR -96[rbp]
	lea	rdx, .LC30[rip]
	mov	rsi, rax
	mov	rdi, rdx
	mov	eax, 0
	call	"printf"@PLT
	mov	rax, QWORD PTR -96[rbp]
	mov	eax, DWORD PTR [rax]
	lea	rdx, .LC31[rip]
	mov	esi, eax
	mov	rdi, rdx
	mov	eax, 0
	call	"printf"@PLT
	lea	rax, -96[rbp]
	lea	rdx, .LC32[rip]
	mov	rsi, rax
	mov	rdi, rdx
	mov	eax, 0
	call	"printf"@PLT
	lea	rax, .LC33[rip]
	mov	esi, 8
	mov	rdi, rax
	mov	eax, 0
	call	"printf"@PLT
	lea	rax, .LC34[rip]
	mov	esi, 4
	mov	rdi, rax
	mov	eax, 0
	call	"printf"@PLT
	lea	rax, .LC35[rip]
	mov	esi, 8
	mov	rdi, rax
	mov	eax, 0
	call	"printf"@PLT
	mov	rax, QWORD PTR -88[rbp]
	lea	rdx, .LC36[rip]
	mov	rsi, rax
	mov	rdi, rdx
	mov	eax, 0
	call	"printf"@PLT
	mov	rax, QWORD PTR -88[rbp]
	mov	rax, QWORD PTR [rax]
	lea	rdx, .LC37[rip]
	mov	rsi, rax
	mov	rdi, rdx
	mov	eax, 0
	call	"printf"@PLT
	mov	rax, QWORD PTR -88[rbp]
	mov	rax, QWORD PTR [rax]
	mov	eax, DWORD PTR [rax]
	lea	rdx, .LC38[rip]
	mov	esi, eax
	mov	rdi, rdx
	mov	eax, 0
	call	"printf"@PLT
	lea	rax, -88[rbp]
	lea	rdx, .LC39[rip]
	mov	rsi, rax
	mov	rdi, rdx
	mov	eax, 0
	call	"printf"@PLT
	lea	rax, .LC40[rip]
	mov	esi, 8
	mov	rdi, rax
	mov	eax, 0
	call	"printf"@PLT
	lea	rax, .LC41[rip]
	mov	esi, 8
	mov	rdi, rax
	mov	eax, 0
	call	"printf"@PLT
	lea	rax, .LC42[rip]
	mov	esi, 4
	mov	rdi, rax
	mov	eax, 0
	call	"printf"@PLT
	lea	rax, .LC43[rip]
	mov	esi, 8
	mov	rdi, rax
	mov	eax, 0
	call	"printf"@PLT
	mov	rax, QWORD PTR -80[rbp]
	lea	rdx, .LC44[rip]
	mov	rsi, rax
	mov	rdi, rdx
	mov	eax, 0
	call	"printf"@PLT
	mov	rax, QWORD PTR -80[rbp]
	mov	rax, QWORD PTR [rax]
	lea	rdx, .LC45[rip]
	mov	rsi, rax
	mov	rdi, rdx
	mov	eax, 0
	call	"printf"@PLT
	mov	rax, QWORD PTR -80[rbp]
	mov	rax, QWORD PTR [rax]
	mov	rax, QWORD PTR [rax]
	lea	rdx, .LC46[rip]
	mov	rsi, rax
	mov	rdi, rdx
	mov	eax, 0
	call	"printf"@PLT
	mov	rax, QWORD PTR -80[rbp]
	mov	rax, QWORD PTR [rax]
	mov	rax, QWORD PTR [rax]
	mov	eax, DWORD PTR [rax]
	lea	rdx, .LC47[rip]
	mov	esi, eax
	mov	rdi, rdx
	mov	eax, 0
	call	"printf"@PLT
	lea	rax, -80[rbp]
	lea	rdx, .LC48[rip]
	mov	rsi, rax
	mov	rdi, rdx
	mov	eax, 0
	call	"printf"@PLT
	lea	rax, .LC49[rip]
	mov	esi, 8
	mov	rdi, rax
	mov	eax, 0
	call	"printf"@PLT
	lea	rax, .LC50[rip]
	mov	esi, 8
	mov	rdi, rax
	mov	eax, 0
	call	"printf"@PLT
	lea	rax, .LC51[rip]
	mov	esi, 8
	mov	rdi, rax
	mov	eax, 0
	call	"printf"@PLT
	lea	rax, .LC52[rip]
	mov	esi, 4
	mov	rdi, rax
	mov	eax, 0
	call	"printf"@PLT
	lea	rax, .LC53[rip]
	mov	esi, 8
	mov	rdi, rax
	mov	eax, 0
	call	"printf"@PLT
	mov	edi, 10
	call	"putchar"@PLT
	mov	DWORD PTR -152[rbp], 0
	jmp	.L8
.L9:
	mov	eax, DWORD PTR -152[rbp]
	cdqe
	lea	rdx, 0[0+rax*4]
	lea	rax, "array_int_globale"[rip]
	mov	eax, DWORD PTR [rdx+rax]
	lea	rdx, .LC54[rip]
	mov	esi, eax
	mov	rdi, rdx
	mov	eax, 0
	call	"printf"@PLT
	add	DWORD PTR -152[rbp], 1
.L8:
	cmp	DWORD PTR -152[rbp], 10
	jle	.L9
	mov	edi, 10
	call	"putchar"@PLT
	lea	rax, "array_int_globale"[rip]
	mov	QWORD PTR -72[rbp], rax
	mov	rax, QWORD PTR -72[rbp]
	mov	esi, 11
	mov	rdi, rax
	call	"scrivi_array"
	mov	DWORD PTR -148[rbp], 0
	jmp	.L10
.L11:
	mov	eax, DWORD PTR -148[rbp]
	cdqe
	lea	rdx, 0[0+rax*4]
	lea	rax, "array_int_globale"[rip]
	mov	eax, DWORD PTR [rdx+rax]
	lea	rdx, .LC55[rip]
	mov	esi, eax
	mov	rdi, rdx
	mov	eax, 0
	call	"printf"@PLT
	add	DWORD PTR -148[rbp], 1
.L10:
	cmp	DWORD PTR -148[rbp], 10
	jle	.L11
	mov	edi, 10
	call	"putchar"@PLT
	lea	rax, "array_non_inizializzato"[rip]
	mov	QWORD PTR -72[rbp], rax
	mov	rax, QWORD PTR -72[rbp]
	mov	esi, 100
	mov	rdi, rax
	call	"scrivi_array"
	mov	DWORD PTR -144[rbp], 0
	jmp	.L12
.L13:
	mov	eax, DWORD PTR -144[rbp]
	cdqe
	lea	rdx, 0[0+rax*4]
	lea	rax, "array_non_inizializzato"[rip]
	mov	eax, DWORD PTR [rdx+rax]
	lea	rdx, .LC56[rip]
	mov	esi, eax
	mov	rdi, rdx
	mov	eax, 0
	call	"printf"@PLT
	add	DWORD PTR -144[rbp], 1
.L12:
	cmp	DWORD PTR -144[rbp], 99
	jle	.L13
	mov	edi, 10
	call	"putchar"@PLT
	mov	DWORD PTR -64[rbp], 10
	mov	DWORD PTR -60[rbp], 9
	mov	DWORD PTR -56[rbp], 8
	mov	DWORD PTR -52[rbp], 7
	mov	DWORD PTR -48[rbp], 6
	mov	DWORD PTR -44[rbp], 5
	mov	DWORD PTR -40[rbp], 4
	mov	DWORD PTR -36[rbp], 3
	mov	DWORD PTR -32[rbp], 2
	mov	DWORD PTR -28[rbp], 1
	mov	DWORD PTR -24[rbp], 0
	mov	DWORD PTR -140[rbp], 0
	jmp	.L14
.L15:
	mov	eax, DWORD PTR -140[rbp]
	cdqe
	mov	eax, DWORD PTR -64[rbp+rax*4]
	lea	rdx, .LC57[rip]
	mov	esi, eax
	mov	rdi, rdx
	mov	eax, 0
	call	"printf"@PLT
	add	DWORD PTR -140[rbp], 1
.L14:
	cmp	DWORD PTR -140[rbp], 10
	jle	.L15
	mov	edi, 10
	call	"putchar"@PLT
	lea	rax, -64[rbp]
	mov	QWORD PTR -72[rbp], rax
	mov	rax, QWORD PTR -72[rbp]
	mov	esi, 11
	mov	rdi, rax
	call	"scrivi_array"
	mov	DWORD PTR -136[rbp], 0
	jmp	.L16
.L17:
	mov	eax, DWORD PTR -136[rbp]
	cdqe
	mov	eax, DWORD PTR -64[rbp+rax*4]
	lea	rdx, .LC58[rip]
	mov	esi, eax
	mov	rdi, rdx
	mov	eax, 0
	call	"printf"@PLT
	add	DWORD PTR -136[rbp], 1
.L16:
	cmp	DWORD PTR -136[rbp], 10
	jle	.L17
	mov	edi, 10
	call	"putchar"@PLT
	lea	rax, "array_int_globale"[rip]
	mov	QWORD PTR -72[rbp], rax
	mov	rax, QWORD PTR -72[rbp]
	mov	esi, 11
	mov	rdi, rax
	call	"azzera_array"
	lea	rax, "array_non_inizializzato"[rip]
	mov	QWORD PTR -72[rbp], rax
	mov	rax, QWORD PTR -72[rbp]
	mov	esi, 100
	mov	rdi, rax
	call	"azzera_array"
	lea	rax, -64[rbp]
	mov	QWORD PTR -72[rbp], rax
	mov	rax, QWORD PTR -72[rbp]
	mov	esi, 11
	mov	rdi, rax
	call	"azzera_array"
	lea	rax, .LC59[rip]
	mov	rdi, rax
	mov	eax, 0
	call	"printf"@PLT
	mov	DWORD PTR -132[rbp], 0
	jmp	.L18
.L19:
	mov	eax, DWORD PTR -132[rbp]
	cdqe
	lea	rdx, 0[0+rax*4]
	lea	rax, "array_int_globale"[rip]
	mov	eax, DWORD PTR [rdx+rax]
	lea	rdx, .LC60[rip]
	mov	esi, eax
	mov	rdi, rdx
	mov	eax, 0
	call	"printf"@PLT
	add	DWORD PTR -132[rbp], 1
.L18:
	cmp	DWORD PTR -132[rbp], 10
	jle	.L19
	mov	edi, 10
	call	"putchar"@PLT
	lea	rax, .LC61[rip]
	mov	rdi, rax
	mov	eax, 0
	call	"printf"@PLT
	mov	DWORD PTR -128[rbp], 0
	jmp	.L20
.L21:
	mov	eax, DWORD PTR -128[rbp]
	cdqe
	lea	rdx, 0[0+rax*4]
	lea	rax, "array_non_inizializzato"[rip]
	mov	eax, DWORD PTR [rdx+rax]
	lea	rdx, .LC60[rip]
	mov	esi, eax
	mov	rdi, rdx
	mov	eax, 0
	call	"printf"@PLT
	add	DWORD PTR -128[rbp], 1
.L20:
	cmp	DWORD PTR -128[rbp], 99
	jle	.L21
	mov	edi, 10
	call	"putchar"@PLT
	lea	rax, .LC62[rip]
	mov	rdi, rax
	mov	eax, 0
	call	"printf"@PLT
	mov	DWORD PTR -124[rbp], 0
	jmp	.L22
.L23:
	mov	eax, DWORD PTR -124[rbp]
	cdqe
	mov	eax, DWORD PTR -64[rbp+rax*4]
	lea	rdx, .LC60[rip]
	mov	esi, eax
	mov	rdi, rdx
	mov	eax, 0
	call	"printf"@PLT
	add	DWORD PTR -124[rbp], 1
.L22:
	cmp	DWORD PTR -124[rbp], 10
	jle	.L23
	mov	eax, 0
	mov	rdx, QWORD PTR -8[rbp]
	sub	rdx, QWORD PTR fs:40
	je	.L25
	call	"__stack_chk_fail"@PLT
.L25:
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE2:
	.size	"main", .-"main"
	.ident	"GCC: (GNU) 16.2.1 20260810"
	.section	.note.GNU-stack,"",@progbits
