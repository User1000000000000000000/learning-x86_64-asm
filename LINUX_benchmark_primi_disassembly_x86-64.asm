; NOTA: disassemblato con gcc_strict -S -O3 -march=native -fno-stack-protector -masm=intel LINUX_benchmark_primi.c -o LINUX_benchmark_primi_assembly.asm	
	
	.file	"LINUX_benchmark_primi.c"
	.intel_syntax noprefix
	.text
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	"main"
	.type	"main", @function
"main":
.LFB3:
	.cfi_startproc
	push	r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	push	r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	movabs	r14, 2951479051793528259
	push	r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	push	r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	lea	r12, "buffer_primi_char"[rip+2097102]
	push	rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	xor	ebp, ebp
	push	rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	lea	rbx, "DIGITS_100"[rip]
	sub	rsp, 120
	.cfi_def_cfa_offset 176
	lea	rdi, 48[rsp]
	call	"primesieve_init"@PLT
	.p2align 4,,10
	.p2align 3
.L21:
	mov	r11, QWORD PTR 48[rsp]
	lea	r13, "buffer_primi_char"[rip]
	movabs	r15, 999999999999
.L20:
	inc	r11
	mov	QWORD PTR 48[rsp], r11
	cmp	r11, QWORD PTR 56[rsp]
	jnb	.L59
.L2:
	mov	rax, QWORD PTR 80[rsp]
	mov	rcx, QWORD PTR [rax+r11*8]
	cmp	rcx, 99
	jbe	.L60
	mov	rdx, rcx
	mov	r8, rcx
	shr	rdx, 2
	mov	rax, rdx
	mul	r14
	mov	rdi, rdx
	shr	rdi, 2
	imul	rax, rdi, 100
	sub	r8, rax
	mov	eax, ebp
	lea	esi, [r8+r8]
	lea	r9d, 1[rsi]
	mov	al, BYTE PTR [rbx+r9]
	mov	ah, BYTE PTR [rbx+rsi]
	mov	WORD PTR 16[rsp], ax
	cmp	rcx, 9999
	jbe	.L6
	shr	rdx, 4
	mov	rax, rdx
	mul	r14
	mov	r8, rdx
	shr	r8, 2
	imul	rax, r8, 100
	sub	rdi, rax
	mov	eax, ebp
	add	edi, edi
	lea	r9d, 1[rdi]
	mov	al, BYTE PTR [rbx+r9]
	mov	ah, BYTE PTR [rbx+rdi]
	mov	WORD PTR 18[rsp], ax
	cmp	rcx, 999999
	jbe	.L7
	shr	rdx, 4
	mov	rax, rdx
	mul	r14
	mov	rdi, rdx
	shr	rdi, 2
	imul	rax, rdi, 100
	sub	r8, rax
	mov	eax, ebp
	lea	esi, [r8+r8]
	lea	r9d, 1[rsi]
	mov	al, BYTE PTR [rbx+r9]
	mov	ah, BYTE PTR [rbx+rsi]
	mov	WORD PTR 20[rsp], ax
	cmp	rcx, 99999999
	jbe	.L8
	shr	rdx, 4
	mov	rax, rdx
	mul	r14
	mov	r8, rdx
	shr	r8, 2
	imul	rax, r8, 100
	sub	rdi, rax
	mov	eax, ebp
	add	edi, edi
	lea	r9d, 1[rdi]
	mov	al, BYTE PTR [rbx+r9]
	mov	ah, BYTE PTR [rbx+rdi]
	mov	WORD PTR 22[rsp], ax
	movabs	rax, 9999999999
	cmp	rax, rcx
	jnb	.L9
	shr	rdx, 4
	mov	rax, rdx
	mul	r14
	mov	rdi, rdx
	shr	rdi, 2
	imul	rax, rdi, 100
	sub	r8, rax
	mov	eax, ebp
	lea	esi, [r8+r8]
	lea	r9d, 1[rsi]
	mov	al, BYTE PTR [rbx+r9]
	mov	ah, BYTE PTR [rbx+rsi]
	mov	WORD PTR 24[rsp], ax
	cmp	r15, rcx
	jnb	.L10
	shr	rdx, 4
	mov	rax, rdx
	mul	r14
	mov	r8, rdx
	shr	r8, 2
	imul	rax, r8, 100
	sub	rdi, rax
	mov	eax, ebp
	add	edi, edi
	lea	r9d, 1[rdi]
	mov	al, BYTE PTR [rbx+r9]
	mov	ah, BYTE PTR [rbx+rdi]
	mov	WORD PTR 26[rsp], ax
	movabs	rax, 99999999999999
	cmp	rax, rcx
	jnb	.L11
	shr	rdx, 4
	mov	r9d, ebp
	mov	rax, rdx
	mul	r14
	mov	rax, rdx
	mov	QWORD PTR 8[rsp], rdx
	shr	rax, 2
	imul	rdi, rax, 100
	sub	r8, rdi
	mov	rdi, rax
	lea	esi, [r8+r8]
	movabs	r8, 9999999999999999
	lea	r10d, 1[rsi]
	mov	r9b, BYTE PTR [rbx+r10]
	mov	edx, r9d
	mov	dh, BYTE PTR [rbx+rsi]
	mov	WORD PTR 28[rsp], dx
	cmp	r8, rcx
	jnb	.L12
	mov	rdx, QWORD PTR 8[rsp]
	shr	rdx, 4
	mov	rax, rdx
	mul	r14
	mov	rax, rdi
	mov	rsi, rdx
	shr	rdx, 2
	imul	r8, rdx, 100
	mov	r9, rdx
	mov	rdi, rdx
	sub	rax, r8
	mov	r8d, ebp
	add	eax, eax
	lea	r10d, 1[rax]
	mov	r8b, BYTE PTR [rbx+r10]
	mov	edx, r8d
	mov	dh, BYTE PTR [rbx+rax]
	movabs	rax, 999999999999999999
	mov	WORD PTR 30[rsp], dx
	cmp	rax, rcx
	jnb	.L13
	shr	rsi, 4
	mov	rax, rsi
	mul	r14
	mov	rax, r9
	mov	rsi, rdx
	shr	rsi, 2
	imul	r8, rsi, 100
	mov	rdi, rsi
	sub	rax, r8
	mov	r8d, ebp
	add	eax, eax
	lea	r9d, 1[rax]
	mov	r8b, BYTE PTR [rbx+r9]
	mov	edx, r8d
	mov	dh, BYTE PTR [rbx+rax]
	movabs	rax, -8446744073709551617
	mov	WORD PTR 32[rsp], dx
	cmp	rax, rcx
	jb	.L25
	lea	edx, 48[rsi]
	mov	ecx, 18
	mov	BYTE PTR 34[rsp], dl
	mov	edx, 19
.L15:
	mov	eax, edx
	lea	rdi, 16[r13]
	sub	edx, 16
	vmovdqu	xmm0, XMMWORD PTR [rsp+rax]
	vpshufb	xmm0, xmm0, XMMWORD PTR .LC1[rip]
	vmovdqu	XMMWORD PTR 0[r13], xmm0
.L22:
	lea	eax, -1[rdx]
	lea	r9, 1[rdi]
	movzx	eax, BYTE PTR 16[rsp+rax]
	mov	BYTE PTR [rdi], al
	mov	eax, ecx
	cmp	edx, 1
	je	.L57
.L17:
	lea	ecx, -2[rdx]
	movzx	ecx, BYTE PTR 16[rsp+rcx]
	mov	BYTE PTR [r9], cl
	cmp	edx, 2
	je	.L5
	lea	ecx, -3[rdx]
	movzx	ecx, BYTE PTR 16[rsp+rcx]
	mov	BYTE PTR 2[rdi], cl
	cmp	edx, 3
	je	.L5
	lea	ecx, -4[rdx]
	movzx	ecx, BYTE PTR 16[rsp+rcx]
	mov	BYTE PTR 3[rdi], cl
	cmp	edx, 4
	je	.L5
	lea	ecx, -5[rdx]
	movzx	ecx, BYTE PTR 16[rsp+rcx]
	mov	BYTE PTR 4[rdi], cl
	cmp	edx, 5
	je	.L5
	lea	ecx, -6[rdx]
	movzx	ecx, BYTE PTR 16[rsp+rcx]
	mov	BYTE PTR 5[rdi], cl
	cmp	edx, 6
	je	.L5
	movzx	edx, BYTE PTR 16[rsp]
	mov	BYTE PTR 6[rdi], dl
.L5:
	add	rax, r13
	lea	r13, 2[rax]
	mov	BYTE PTR 1[rax], 10
	cmp	r13, r12
	jb	.L20
	mov	rdx, r13
	lea	rax, "buffer_primi_char"[rip]
	mov	edi, 1
	sub	rdx, rax
	mov	rsi, rax
	call	"write"@PLT
	jmp	.L21
	.p2align 4,,10
	.p2align 3
.L57:
	mov	eax, ecx
	jmp	.L5
	.p2align 4,,10
	.p2align 3
.L25:
	mov	edx, 19
	mov	ecx, 18
.L14:
	lea	eax, [rdi+rdi]
	lea	edi, 1[rax]
	movzx	eax, BYTE PTR [rbx+rax]
	movzx	r8d, BYTE PTR [rbx+rdi]
	lea	edi, 2[rcx]
	mov	BYTE PTR 16[rsp+rdx], al
	mov	eax, ecx
	mov	BYTE PTR 16[rsp+rax], r8b
	mov	eax, edi
	vmovdqu	xmm0, XMMWORD PTR [rsp+rax]
	vpshufb	xmm0, xmm0, XMMWORD PTR .LC1[rip]
	vmovdqu	XMMWORD PTR 0[r13], xmm0
	cmp	edi, 16
	je	.L61
	lea	eax, -15[rcx]
	lea	rdi, 16[r13]
	movzx	eax, BYTE PTR 16[rsp+rax]
	lea	edx, -14[rcx]
	lea	r9, 17[r13]
	mov	BYTE PTR 16[r13], al
	lea	eax, 1[rcx]
	jmp	.L17
	.p2align 4,,10
	.p2align 3
.L60:
	cmp	rcx, 9
	ja	.L24
	lea	eax, 48[rcx]
	mov	BYTE PTR 16[rsp], al
	mov	BYTE PTR 0[r13], al
	xor	eax, eax
	jmp	.L5
	.p2align 4,,10
	.p2align 3
.L59:
	lea	rdi, 48[rsp]
	call	"primesieve_generate_next_primes"@PLT
	mov	r11, QWORD PTR 48[rsp]
	jmp	.L2
	.p2align 4,,10
	.p2align 3
.L6:
	cmp	rcx, 999
	ja	.L33
	add	edi, 48
	lea	r9, 1[r13]
	mov	edx, 3
	mov	eax, 2
	mov	BYTE PTR 18[rsp], dil
	mov	BYTE PTR 0[r13], dil
	mov	rdi, r13
	jmp	.L17
.L7:
	cmp	rcx, 99999
	ja	.L32
	add	r8d, 48
	lea	r9, 1[r13]
	mov	rdi, r13
	mov	edx, 5
	mov	BYTE PTR 20[rsp], r8b
	mov	eax, 4
	mov	BYTE PTR 0[r13], r8b
	jmp	.L17
.L8:
	cmp	rcx, 9999999
	ja	.L31
	add	edi, 48
	lea	r9, 1[r13]
	mov	edx, 7
	mov	eax, 6
	mov	BYTE PTR 22[rsp], dil
	mov	BYTE PTR 0[r13], dil
	mov	rdi, r13
	jmp	.L17
.L9:
	cmp	rcx, 999999999
	ja	.L30
	add	r8d, 48
	mov	ecx, 8
	mov	eax, 9
	mov	edi, 9
	mov	BYTE PTR 24[rsp], r8b
	mov	edx, 9
	.p2align 4,,10
	.p2align 3
.L16:
	vmovq	xmm0, QWORD PTR 8[rsp+rax]
	vpshufb	xmm0, xmm0, XMMWORD PTR .LC0[rip]
	vmovq	QWORD PTR 0[r13], xmm0
	cmp	edi, 8
	je	.L57
	sub	edx, 8
	lea	rdi, 8[r13]
	jmp	.L22
.L10:
	movabs	rax, 99999999999
	cmp	rax, rcx
	jb	.L29
	add	edi, 48
	mov	ecx, 10
	mov	eax, 11
	mov	edx, 11
	mov	BYTE PTR 26[rsp], dil
	mov	edi, 11
	jmp	.L16
.L61:
	mov	eax, 15
	jmp	.L5
.L11:
	movabs	rax, 9999999999999
	cmp	rax, rcx
	jb	.L28
	add	r8d, 48
	mov	ecx, 12
	mov	eax, 13
	mov	edi, 13
	mov	BYTE PTR 28[rsp], r8b
	mov	edx, 13
	jmp	.L16
.L24:
	mov	edi, 1
	xor	r8d, r8d
	.p2align 4,,10
	.p2align 3
.L4:
	lea	eax, [rcx+rcx]
	lea	edx, 1[rax]
	movzx	eax, BYTE PTR [rbx+rax]
	movzx	ecx, BYTE PTR [rbx+rdx]
	lea	edx, 2[r8]
	mov	BYTE PTR 16[rsp+rdi], al
	mov	eax, r8d
	mov	BYTE PTR 16[rsp+rax], cl
	lea	ecx, 1[r8]
	cmp	ecx, 6
	jbe	.L62
	mov	eax, edx
	mov	edi, edx
	jmp	.L16
.L33:
	mov	rcx, rdi
	mov	r8d, 2
	mov	edi, 3
	jmp	.L4
.L12:
	movabs	rdx, 999999999999999
	cmp	rdx, rcx
	jb	.L27
	add	eax, 48
	mov	ecx, 14
	mov	edi, 15
	mov	edx, 15
	mov	BYTE PTR 30[rsp], al
	mov	eax, 15
	jmp	.L16
.L32:
	mov	rcx, r8
	mov	edi, 5
	mov	r8d, 4
	jmp	.L4
.L13:
	movabs	rax, 99999999999999999
	cmp	rax, rcx
	jb	.L26
	add	r9d, 48
	mov	ecx, 16
	mov	edx, 17
	mov	BYTE PTR 32[rsp], r9b
	jmp	.L15
.L31:
	mov	rcx, rdi
	mov	r8d, 6
	mov	edi, 7
	jmp	.L4
.L30:
	mov	rcx, r8
	mov	edi, 9
	mov	r8d, 8
	jmp	.L4
.L29:
	mov	rcx, rdi
	mov	r8d, 10
	mov	edi, 11
	jmp	.L4
.L28:
	mov	rcx, r8
	mov	edi, 13
	mov	r8d, 12
	jmp	.L4
.L27:
	mov	edx, 15
	mov	ecx, 14
	jmp	.L14
.L26:
	mov	edx, 17
	mov	ecx, 16
	jmp	.L14
.L62:
	mov	eax, ecx
	lea	r9, 1[r13]
	mov	rdi, r13
	movzx	ecx, BYTE PTR 16[rsp+rax]
	mov	BYTE PTR 0[r13], cl
	jmp	.L17
	.cfi_endproc
.LFE3:
	.size	"main", .-"main"
	.globl	"DIGITS_100"
	.section	.rodata
	.align 32
	.type	"DIGITS_100", @object
	.size	"DIGITS_100", 200
"DIGITS_100":
	.ascii	"000102030405060708091011121314151617181920212223242526272829"
	.ascii	"303132333435363738394041424344454647484950515253545556575859"
	.ascii	"606162636465666768697071727374757677787980818283848586878889"
	.ascii	"90919293949596979899"
	.local	"buffer_primi_char"
	.comm	"buffer_primi_char",2097152,32
	.section	.rodata.cst16,"aM",@progbits,16
	.align 16
.LC0:
	.byte	7
	.byte	6
	.byte	5
	.byte	4
	.byte	3
	.byte	2
	.byte	1
	.byte	0
	.byte	-128
	.byte	-128
	.byte	-128
	.byte	-128
	.byte	-128
	.byte	-128
	.byte	-128
	.byte	-128
	.align 16
.LC1:
	.byte	15
	.byte	14
	.byte	13
	.byte	12
	.byte	11
	.byte	10
	.byte	9
	.byte	8
	.byte	7
	.byte	6
	.byte	5
	.byte	4
	.byte	3
	.byte	2
	.byte	1
	.byte	0
	.ident	"GCC: (GNU) 16.2.1 20260810"
	.section	.note.GNU-stack,"",@progbits
