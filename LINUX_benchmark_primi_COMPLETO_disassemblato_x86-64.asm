#g++ -O3 -march=native -flto -std=c++17 -I/home/user1/Scrivania/ASSEMBLY/REPOSITORY_UTILI/primesieve/include -I/home/user1/Scrivania/ASSEMBLY/REPOSITORY_UTILI/primesieve/src -c /home/user1/Scrivania/ASSEMBLY/REPOSITORY_UTILI/primesieve/src/*.cpp /home/user1/Scrivania/ASSEMBLY/REPOSITORY_UTILI/primesieve/src/arch/x86/*.cpp

#gcc -std=c23 -O3 -march=native -flto -I/home/user1/Scrivania/ASSEMBLY/REPOSITORY_UTILI/primesieve/include -c /home/user1/Scrivania/ASSEMBLY/x86_64/linux/LINUX_benchmark_primi.c -o main.o

#g++ -O3 -march=native -flto -flto-partition=one -save-temps *.o -lm -o COMPLETO

#NOTA BENE, DISASSEMBLATO COMPLETO (INCLUDENDO DIPENDENZE PRIMESIEVE) CON I COMANDI SOPRA

#Sto usando "#" perchè questa è la sintassi AT&T

#riassemblato con as (gnu assembler) e linkato con le librerie dinamiche necessarie

	.file	"<artificial>"
	.text
#APP
	.globl _ZSt21ios_base_library_initv
	.globl _ZSt21ios_base_library_initv
	.globl _ZSt21ios_base_library_initv
	.globl _ZSt21ios_base_library_initv
#NO_APP
	.align 2
	.p2align 4
	.type	_ZN10primesieve4Erat8preSieveEv, @function
_ZN10primesieve4Erat8preSieveEv:
.LFB0:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	andq	$-32, %rsp
	addq	$-128, %rsp
	.cfi_offset 15, -24
	.cfi_offset 14, -32
	.cfi_offset 13, -40
	.cfi_offset 12, -48
	.cfi_offset 3, -56
	movq	%fs:40, %r8
	movq	%r8, 120(%rsp)
	movq	16(%rdi), %r8
	movq	32(%rdi), %rax
	movq	40(%rdi), %rbx
	subq	%rax, %rbx
	movq	%rax, 64(%rsp)
	movq	%rbx, 104(%rsp)
	je	.L2
	movabsq	$6764735155361362961, %rax
	movq	%r8, %r13
	movabsq	$-8608480567731124087, %rsi
	movq	%r8, %rcx
	mulq	%r8
	shrq	%rcx
	movq	%r8, %r12
	movq	%r8, %rbx
	movq	%r8, 96(%rsp)
	xorl	%r14d, %r14d
	xorl	%r15d, %r15d
	movq	%rdi, 88(%rsp)
	shrq	$16, %rdx
	imulq	$178710, %rdx, %rdx
	subq	%rdx, %r13
	movq	%r13, %rax
	mulq	%rsi
	movabsq	$6219714048539533749, %rax
	movq	%rdx, %r13
	mulq	%rcx
	shrq	$4, %r13
	shrq	$15, %rdx
	imulq	$194370, %rdx, %rdx
	subq	%rdx, %r12
	movq	%r12, %rax
	mulq	%rsi
	movabsq	$-5871450792234239037, %rax
	movq	%rdx, %r12
	mulq	%rcx
	shrq	$4, %r12
	shrq	$16, %rdx
	imulq	$192270, %rdx, %rdx
	subq	%rdx, %rbx
	movq	%rbx, %rax
	mulq	%rsi
	movabsq	$6029855950993212503, %rax
	movq	%rdx, %rbx
	mulq	%r8
	movq	%r8, %rax
	shrq	$4, %rbx
	shrq	$16, %rdx
	imulq	$200490, %rdx, %rdx
	subq	%rdx, %rax
	mulq	%rsi
	shrq	$4, %rdx
	.p2align 4,,10
	.p2align 3
.L7:
	movq	104(%rsp), %rsi
	movl	$5957, %eax
	subq	%r13, %rax
	subq	%r14, %rsi
	cmpq	%rax, %rsi
	cmova	%rax, %rsi
	movl	$6479, %eax
	subq	%r12, %rax
	cmpq	%rax, %rsi
	cmova	%rax, %rsi
	movl	$6409, %eax
	subq	%rbx, %rax
	cmpq	%rax, %rsi
	cmova	%rax, %rsi
	movl	$6683, %eax
	subq	%rdx, %rax
	cmpq	%rax, %rsi
	cmova	%rax, %rsi
	movq	64(%rsp), %rax
	leaq	(%rax,%r14), %rdi
	leaq	_ZN12_GLOBAL__N_1L14preSieveTable3E(%rip), %rax
	leaq	(%rax,%rdx), %r8
	leaq	_ZN12_GLOBAL__N_1L14preSieveTable2E(%rip), %rax
	leaq	(%rax,%rbx), %r9
	leaq	_ZN12_GLOBAL__N_1L14preSieveTable1E(%rip), %rax
	leaq	(%rax,%r12), %r10
	leaq	_ZN12_GLOBAL__N_1L14preSieveTable0E(%rip), %rax
	leaq	(%rax,%r13), %r11
	movq	%rsi, %rax
	andq	$-32, %rax
	je	.L3
	xorl	%ecx, %ecx
	.p2align 6
	.p2align 4,,10
	.p2align 3
.L4:
	vmovdqu	(%r8,%rcx), %ymm0
	vmovdqu	(%r10,%rcx), %ymm1
	vpand	(%r9,%rcx), %ymm0, %ymm0
	vpand	(%r11,%rcx), %ymm1, %ymm1
	vpand	%ymm1, %ymm0, %ymm0
	vmovdqu	%ymm0, (%rdi,%rcx)
	addq	$32, %rcx
	cmpq	%rax, %rcx
	jb	.L4
	decq	%rax
	andq	$-32, %rax
	addq	$32, %rax
.L3:
	cmpq	%rsi, %rax
	jnb	.L5
	.p2align 5
	.p2align 4,,10
	.p2align 3
.L6:
	movzbl	(%r11,%rax), %ecx
	andb	(%r10,%rax), %cl
	andb	(%r9,%rax), %cl
	andb	(%r8,%rax), %cl
	movb	%cl, (%rdi,%rax)
	incq	%rax
	cmpq	%rax, %rsi
	jne	.L6
.L5:
	addq	%rsi, %r13
	addq	%rsi, %r12
	addq	%rsi, %rbx
	addq	%rsi, %rdx
	addq	%rsi, %r14
	cmpq	$5956, %r13
	cmova	%r15, %r13
	cmpq	$6478, %r12
	cmova	%r15, %r12
	cmpq	$6408, %rbx
	cmova	%r15, %rbx
	cmpq	$6682, %rdx
	cmova	%r15, %rdx
	cmpq	104(%rsp), %r14
	jb	.L7
	movq	88(%rsp), %rdi
	movq	96(%rsp), %r8
	movl	$4, %ecx
	xorl	%r14d, %r14d
	movq	%rdi, 8(%rsp)
.L13:
	leaq	_ZN12_GLOBAL__N_1L18preSieveTableSizesE(%rip), %rax
	xorl	%edx, %edx
	movq	%r8, 24(%rsp)
	xorl	%r15d, %r15d
	movq	(%rax,%rcx,8), %rax
	movq	%rcx, 16(%rsp)
	imulq	$30, %rax, %rsi
	movq	%rax, 96(%rsp)
	movq	%r8, %rax
	divq	%rsi
	movabsq	$-8608480567731124087, %rax
	mulq	%rdx
	leaq	8+_ZN12_GLOBAL__N_1L18preSieveTableSizesE(%rip), %rax
	movq	(%rax,%rcx,8), %rax
	imulq	$30, %rax, %rsi
	shrq	$4, %rdx
	movq	%rax, 88(%rsp)
	movq	%r8, %rax
	movq	%rdx, %r13
	xorl	%edx, %edx
	divq	%rsi
	movabsq	$-8608480567731124087, %rax
	mulq	%rdx
	leaq	16+_ZN12_GLOBAL__N_1L18preSieveTableSizesE(%rip), %rax
	movq	(%rax,%rcx,8), %rax
	imulq	$30, %rax, %rsi
	shrq	$4, %rdx
	movq	%rax, 80(%rsp)
	movq	%r8, %rax
	movq	%rdx, %r12
	xorl	%edx, %edx
	divq	%rsi
	movabsq	$-8608480567731124087, %rax
	mulq	%rdx
	leaq	24+_ZN12_GLOBAL__N_1L18preSieveTableSizesE(%rip), %rax
	movq	(%rax,%rcx,8), %rax
	imulq	$30, %rax, %rsi
	movq	%rdx, %rbx
	movq	%rax, 72(%rsp)
	xorl	%edx, %edx
	movq	%r8, %rax
	shrq	$4, %rbx
	divq	%rsi
	movabsq	$-8608480567731124087, %rax
	mulq	%rdx
	leaq	24+_ZN12_GLOBAL__N_1L14preSieveTablesE(%rip), %rax
	movq	(%rax,%rcx,8), %rax
	movq	%rax, 56(%rsp)
	leaq	16+_ZN12_GLOBAL__N_1L14preSieveTablesE(%rip), %rax
	shrq	$4, %rdx
	movq	(%rax,%rcx,8), %rax
	movq	%rax, 48(%rsp)
	leaq	8+_ZN12_GLOBAL__N_1L14preSieveTablesE(%rip), %rax
	movq	(%rax,%rcx,8), %rax
	movq	%rax, 40(%rsp)
	leaq	_ZN12_GLOBAL__N_1L14preSieveTablesE(%rip), %rax
	movq	(%rax,%rcx,8), %rax
	movq	%rax, 32(%rsp)
	.p2align 4,,10
	.p2align 3
.L12:
	movq	104(%rsp), %rax
	movq	96(%rsp), %rcx
	movq	80(%rsp), %rdi
	subq	%r15, %rax
	subq	%r13, %rcx
	cmpq	%rcx, %rax
	cmovbe	%rax, %rcx
	movq	88(%rsp), %rax
	subq	%r12, %rax
	cmpq	%rax, %rcx
	cmovbe	%rcx, %rax
	subq	%rbx, %rdi
	cmpq	%rdi, %rax
	cmovbe	%rax, %rdi
	movq	72(%rsp), %rax
	subq	%rdx, %rax
	cmpq	%rax, %rdi
	cmova	%rax, %rdi
	movq	64(%rsp), %rax
	leaq	(%rax,%r15), %rsi
	movq	56(%rsp), %rax
	leaq	(%rax,%rdx), %r8
	movq	48(%rsp), %rax
	leaq	(%rax,%rbx), %r9
	movq	40(%rsp), %rax
	leaq	(%rax,%r12), %r10
	movq	32(%rsp), %rax
	leaq	(%rax,%r13), %r11
	movq	%rdi, %rax
	andq	$-32, %rax
	je	.L8
	xorl	%ecx, %ecx
	.p2align 6
	.p2align 4,,10
	.p2align 3
.L9:
	vmovdqu	(%r8,%rcx), %ymm0
	vmovdqu	(%r10,%rcx), %ymm1
	vpand	(%r9,%rcx), %ymm0, %ymm0
	vpand	(%r11,%rcx), %ymm1, %ymm1
	vpand	(%rsi,%rcx), %ymm0, %ymm0
	vpand	%ymm1, %ymm0, %ymm0
	vmovdqu	%ymm0, (%rsi,%rcx)
	addq	$32, %rcx
	cmpq	%rax, %rcx
	jb	.L9
	decq	%rax
	andq	$-32, %rax
	addq	$32, %rax
.L8:
	cmpq	%rdi, %rax
	jnb	.L10
	.p2align 5
	.p2align 4,,10
	.p2align 3
.L11:
	movzbl	(%rsi,%rax), %ecx
	andb	(%r11,%rax), %cl
	andb	(%r10,%rax), %cl
	andb	(%r9,%rax), %cl
	andb	(%r8,%rax), %cl
	movb	%cl, (%rsi,%rax)
	incq	%rax
	cmpq	%rax, %rdi
	jne	.L11
.L10:
	addq	%rdi, %r13
	addq	%rdi, %r12
	addq	%rdi, %rbx
	addq	%rdi, %rdx
	addq	%rdi, %r15
	cmpq	96(%rsp), %r13
	cmovnb	%r14, %r13
	cmpq	88(%rsp), %r12
	cmovnb	%r14, %r12
	cmpq	80(%rsp), %rbx
	cmovnb	%r14, %rbx
	cmpq	72(%rsp), %rdx
	cmovnb	%r14, %rdx
	cmpq	104(%rsp), %r15
	jb	.L12
	movq	16(%rsp), %rcx
	movq	24(%rsp), %r8
	addq	$4, %rcx
	cmpq	$16, %rcx
	jne	.L13
	movq	8(%rsp), %rdi
	vzeroupper
.L2:
	cmpq	$163, %r8
	ja	.L14
	movabsq	$-8608480567731124087, %rax
	movl	$8, %ecx
	mulq	%r8
	movabsq	$-243495803912982529, %rax
	movq	%rax, 112(%rsp)
	shrq	$4, %rdx
	subq	%rdx, %rcx
	leaq	112(%rsp,%rdx), %rdx
	cmpl	$8, %ecx
	jb	.L46
	movq	(%rdx), %rax
	movq	64(%rsp), %rbx
	movq	%rax, (%rbx)
	movl	%ecx, %eax
	movq	-8(%rdx,%rax), %rsi
	movq	%rsi, -8(%rbx,%rax)
	leaq	8(%rbx), %rsi
	movq	%rbx, %rax
	andq	$-8, %rsi
	subq	%rsi, %rax
	addl	%eax, %ecx
	subq	%rax, %rdx
	andl	$-8, %ecx
	cmpl	$8, %ecx
	jb	.L14
	andl	$-8, %ecx
	xorl	%eax, %eax
.L19:
	movl	%eax, %r8d
	addl	$8, %eax
	movq	(%rdx,%r8), %r9
	movq	%r9, (%rsi,%r8)
	cmpl	%ecx, %eax
	jb	.L19
.L14:
	movq	(%rdi), %rax
	cmpq	16(%rdi), %rax
	jb	.L1
	leaq	-7(%rax), %rcx
	movabsq	$-8608480567731124087, %rax
	movq	32(%rdi), %rsi
	mulq	%rcx
	movq	%rcx, %rax
	shrq	$4, %rdx
	imulq	$30, %rdx, %rdx
	subq	%rdx, %rax
	leaq	_ZN12_GLOBAL__N_1L12unsetSmallerE(%rip), %rdx
	movzbl	7(%rdx,%rax), %eax
	andb	%al, (%rsi)
.L1:
	movq	120(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L47
	leaq	-40(%rbp), %rsp
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	.cfi_remember_state
	.cfi_def_cfa 7, 8
	ret
.L46:
	.cfi_restore_state
	testb	$4, %cl
	jne	.L48
	testl	%ecx, %ecx
	je	.L14
	movzbl	(%rdx), %eax
	movq	64(%rsp), %rbx
	movb	%al, (%rbx)
	testb	$2, %cl
	je	.L14
	movl	%ecx, %ecx
	movq	64(%rsp), %rbx
	movzwl	-2(%rdx,%rcx), %eax
	movw	%ax, -2(%rbx,%rcx)
	jmp	.L14
.L48:
	movl	(%rdx), %eax
	movq	64(%rsp), %rbx
	movl	%ecx, %ecx
	movl	%eax, (%rbx)
	movl	-4(%rdx,%rcx), %eax
	movl	%eax, -4(%rbx,%rcx)
	jmp	.L14
.L47:
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE0:
	.size	_ZN10primesieve4Erat8preSieveEv, .-_ZN10primesieve4Erat8preSieveEv
	.align 2
	.p2align 4
	.type	_ZN10primesieve10EratMedium8crossOffEPhmRNS_6BucketE, @function
_ZN10primesieve10EratMedium8crossOffEPhmRNS_6BucketE:
.LFB5:
	.cfi_startproc
	subq	$48, %rsp
	.cfi_def_cfa_offset 56
	addq	$16, %rdx
	movq	-16(%rdx), %rax
	movq	%rsi, -48(%rsp)
	movq	%rax, -8(%rsp)
	cmpq	%rdx, %rax
	je	.L64
	movq	%rbx, (%rsp)
	movq	%rbp, 8(%rsp)
	movq	%r13, 24(%rsp)
	movq	%r14, 32(%rsp)
	movq	%r15, 40(%rsp)
	movq	%rdx, -32(%rsp)
	movq	%r12, 16(%rsp)
	.cfi_offset 3, -56
	.cfi_offset 6, -48
	.cfi_offset 13, -32
	.cfi_offset 14, -24
	.cfi_offset 15, -16
	.cfi_offset 12, -40
	movq	%rdi, %r12
	.p2align 4,,10
	.p2align 3
.L61:
	movq	-32(%rsp), %rbx
	movl	4(%rbx), %eax
	movl	(%rbx), %ebx
	movl	%ebx, %edi
	movl	%ebx, %ecx
	movl	%ebx, -12(%rsp)
	shrl	$23, %edi
	andl	$8388607, %ecx
	movl	%edi, %r14d
	movl	%edi, -16(%rsp)
	leaq	_ZN12_GLOBAL__N_1L7wheel30E.lto_priv.0(%rip), %rdi
	movq	%r14, %r9
	movq	%r14, -24(%rsp)
	salq	$5, %r9
	addq	%rdi, %r9
	movzbl	1(%r9), %esi
	movzbl	9(%r9), %edx
	movzbl	5(%r9), %edi
	movzbl	6(%r9), %r8d
	imulq	%rax, %rsi
	addq	%rcx, %rdx
	movzbl	15(%r9), %r10d
	imulq	%rax, %rdi
	imulq	%rax, %r8
	addq	%rcx, %r10
	leaq	(%rsi,%rdx), %rbp
	movzbl	2(%r9), %esi
	movzbl	10(%r9), %edx
	imulq	%rax, %rsi
	addq	%rcx, %rdx
	leaq	(%rsi,%rdx), %rbx
	movzbl	3(%r9), %esi
	movzbl	11(%r9), %edx
	imulq	%rax, %rsi
	addq	%rcx, %rdx
	leaq	(%rsi,%rdx), %r11
	movzbl	4(%r9), %esi
	movzbl	12(%r9), %edx
	imulq	%rax, %rsi
	addq	%rcx, %rdx
	addq	%rdx, %rsi
	movzbl	13(%r9), %edx
	addq	%rcx, %rdx
	addq	%rdx, %rdi
	movzbl	14(%r9), %edx
	addq	%rcx, %rdx
	addq	%rdx, %r8
	movzbl	7(%r9), %edx
	imulq	%rax, %rdx
	addq	%r10, %rdx
	cmpq	-48(%rsp), %rdx
	jnb	.L51
	imulq	$30, %rax, %rax
	leaq	_ZN12_GLOBAL__N_1L14wheel30ResidueE(%rip), %r15
	movzbl	18(%r9), %r13d
	movzbl	(%r15,%r14), %r10d
	movzbl	16(%r9), %r15d
	movzbl	17(%r9), %r14d
	addq	%r10, %rax
	movzbl	19(%r9), %r10d
	movb	%r10b, -36(%rsp)
	movzbl	20(%r9), %r10d
	movb	%r10b, -35(%rsp)
	movzbl	21(%r9), %r10d
	movb	%r10b, -34(%rsp)
	movzbl	22(%r9), %r10d
	movzbl	23(%r9), %r9d
	movb	%r9b, -33(%rsp)
	.p2align 4,,10
	.p2align 3
.L52:
	andb	%r15b, (%r12,%rcx)
	movzbl	-36(%rsp), %r9d
	addq	%rax, %rcx
	andb	%r14b, (%r12,%rbp)
	addq	%rax, %rbp
	andb	%r13b, (%r12,%rbx)
	addq	%rax, %rbx
	andb	%r9b, (%r12,%r11)
	movzbl	-35(%rsp), %r9d
	addq	%rax, %r11
	andb	%r9b, (%r12,%rsi)
	movzbl	-34(%rsp), %r9d
	addq	%rax, %rsi
	andb	%r9b, (%r12,%rdi)
	movzbl	-33(%rsp), %r9d
	addq	%rax, %rdi
	andb	%r10b, (%r12,%r8)
	addq	%rax, %r8
	andb	%r9b, (%r12,%rdx)
	addq	%rax, %rdx
	cmpq	-48(%rsp), %rdx
	jb	.L52
.L51:
	cmpq	-48(%rsp), %rcx
	jnb	.L66
	movq	-24(%rsp), %rax
	leaq	_ZN12_GLOBAL__N_1L7wheel30E.lto_priv.0(%rip), %r15
	salq	$5, %rax
	addq	%r15, %rax
	movzbl	16(%rax), %r9d
	andb	%r9b, (%r12,%rcx)
	movl	-16(%rsp), %r9d
	andl	$56, %r9d
	cmpq	-48(%rsp), %rbp
	jnb	.L67
	movzbl	17(%rax), %ecx
	andb	%cl, (%r12,%rbp)
	cmpq	-48(%rsp), %rbx
	jnb	.L68
	movzbl	18(%rax), %ecx
	andb	%cl, (%r12,%rbx)
	movq	-48(%rsp), %rbx
	cmpq	%rbx, %r11
	jnb	.L69
	movzbl	19(%rax), %ecx
	andb	%cl, (%r12,%r11)
	cmpq	%rbx, %rsi
	jnb	.L70
	movzbl	20(%rax), %ecx
	andb	%cl, (%r12,%rsi)
	movq	-48(%rsp), %rsi
	cmpq	%rsi, %rdi
	jnb	.L71
	movzbl	21(%rax), %ecx
	andb	%cl, (%r12,%rdi)
	movq	-48(%rsp), %rdi
	cmpq	%rdi, %r8
	jnb	.L72
	movzbl	22(%rax), %eax
	subq	-48(%rsp), %rdx
	andb	%al, (%r12,%r8)
	movq	-24(%rsp), %rax
	addq	$7, %rax
	andl	$7, %eax
	orl	%eax, %r9d
	sall	$23, %r9d
	movl	%r9d, %ecx
	orl	%edx, %ecx
	jmp	.L54
	.p2align 4,,10
	.p2align 3
.L66:
	movl	-12(%rsp), %eax
	subq	-48(%rsp), %rcx
	andl	$528482304, %eax
	orl	%eax, %ecx
.L54:
	movq	-32(%rsp), %rax
	movl	%ecx, (%rax)
	addq	$8, %rax
	movq	%rax, -32(%rsp)
	cmpq	%rax, -8(%rsp)
	jne	.L61
	movq	(%rsp), %rbx
	.cfi_restore 3
	movq	8(%rsp), %rbp
	.cfi_restore 6
	movq	16(%rsp), %r12
	.cfi_restore 12
	movq	24(%rsp), %r13
	.cfi_restore 13
	movq	32(%rsp), %r14
	.cfi_restore 14
	movq	40(%rsp), %r15
	.cfi_restore 15
.L64:
	addq	$48, %rsp
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L67:
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	.cfi_offset 6, -48
	.cfi_offset 12, -40
	.cfi_offset 13, -32
	.cfi_offset 14, -24
	.cfi_offset 15, -16
	movq	-24(%rsp), %rcx
	movq	%rbp, %rax
	subq	-48(%rsp), %rax
	incq	%rcx
	andl	$7, %ecx
	orl	%r9d, %ecx
	sall	$23, %ecx
	orl	%eax, %ecx
	jmp	.L54
	.p2align 4,,10
	.p2align 3
.L68:
	movq	-24(%rsp), %rcx
	movq	%rbx, %rax
	subq	-48(%rsp), %rax
	addq	$2, %rcx
	andl	$7, %ecx
	orl	%r9d, %ecx
	sall	$23, %ecx
	orl	%eax, %ecx
	jmp	.L54
	.p2align 4,,10
	.p2align 3
.L69:
	movq	-24(%rsp), %rcx
	movq	%r11, %rax
	subq	%rbx, %rax
	addq	$3, %rcx
	andl	$7, %ecx
	orl	%r9d, %ecx
	sall	$23, %ecx
	orl	%eax, %ecx
	jmp	.L54
.L70:
	movq	-24(%rsp), %rcx
	subq	%rbx, %rsi
	addq	$4, %rcx
	andl	$7, %ecx
	orl	%r9d, %ecx
	sall	$23, %ecx
	orl	%esi, %ecx
	jmp	.L54
.L72:
	movq	-24(%rsp), %rcx
	subq	%rdi, %r8
	addq	$6, %rcx
	andl	$7, %ecx
	orl	%r9d, %ecx
	sall	$23, %ecx
	orl	%r8d, %ecx
	jmp	.L54
.L71:
	movq	-24(%rsp), %rcx
	subq	%rsi, %rdi
	addq	$5, %rcx
	andl	$7, %ecx
	orl	%r9d, %ecx
	sall	$23, %ecx
	orl	%edi, %ecx
	jmp	.L54
	.cfi_endproc
.LFE5:
	.size	_ZN10primesieve10EratMedium8crossOffEPhmRNS_6BucketE, .-_ZN10primesieve10EratMedium8crossOffEPhmRNS_6BucketE
	.p2align 4
	.type	_ZN12_GLOBAL__N_1L15crossOffAlignedILm0EEEvPhmRN10primesieve6BucketE.lto_priv.0, @function
_ZN12_GLOBAL__N_1L15crossOffAlignedILm0EEEvPhmRN10primesieve6BucketE.lto_priv.0:
.LFB6:
	.cfi_startproc
	subq	$24, %rsp
	.cfi_def_cfa_offset 32
	movq	%rbp, 8(%rsp)
	.cfi_offset 6, -24
	movq	(%rdx), %rbp
	movq	%rbx, (%rsp)
	.cfi_offset 3, -32
	leaq	16(%rdx), %rbx
	cmpq	%rbx, %rbp
	je	.L80
	movq	%r12, 16(%rsp)
	.cfi_offset 12, -16
	movq	%rsi, %r11
	.p2align 4,,10
	.p2align 3
.L77:
	movl	(%rbx), %edx
	andl	$8388607, %edx
	cmpq	%r11, %rdx
	jnb	.L75
	movl	4(%rbx), %r12d
	imulq	$30, %r12, %rsi
	leaq	(%r12,%r12,4), %rax
	movq	%r12, %rcx
	movq	%r12, %r8
	leaq	(%rdx,%rax,2), %rax
	salq	$4, %rcx
	leaq	(%r12,%r12,2), %r10
	negq	%r8
	leaq	(%r12,%r12,8), %r9
	addq	%rdi, %rax
	addq	%rdi, %rcx
	addq	$7, %rsi
	.p2align 6
	.p2align 4,,10
	.p2align 3
.L76:
	andb	$-2, (%rdi,%rdx)
	andb	$-17, 1(%rax,%r8,4)
	andb	$-9, 2(%rax)
	andb	$127, 2(%rax,%r12,2)
	andb	$-65, 3(%rcx,%rdx)
	addq	%rsi, %rdx
	andb	$-5, 4(%rax,%r12,8)
	andb	$-3, 5(%rax,%r10,4)
	andb	$-33, 6(%rax,%r9,2)
	addq	%rsi, %rax
	cmpq	%r11, %rdx
	jb	.L76
.L75:
	subq	%r11, %rdx
	addq	$8, %rbx
	movl	%edx, -8(%rbx)
	cmpq	%rbx, %rbp
	jne	.L77
	movq	16(%rsp), %r12
	.cfi_restore 12
.L80:
	movq	(%rsp), %rbx
	movq	8(%rsp), %rbp
	addq	$24, %rsp
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE6:
	.size	_ZN12_GLOBAL__N_1L15crossOffAlignedILm0EEEvPhmRN10primesieve6BucketE.lto_priv.0, .-_ZN12_GLOBAL__N_1L15crossOffAlignedILm0EEEvPhmRN10primesieve6BucketE.lto_priv.0
	.set	_ZN12_GLOBAL__N_1L15crossOffAlignedILm0EEEvPhmRN10primesieve6BucketE.lto_priv.1,_ZN12_GLOBAL__N_1L15crossOffAlignedILm0EEEvPhmRN10primesieve6BucketE.lto_priv.0
	.p2align 4
	.type	_ZN12_GLOBAL__N_1L15crossOffAlignedILm1EEEvPhmRN10primesieve6BucketE.lto_priv.0, @function
_ZN12_GLOBAL__N_1L15crossOffAlignedILm1EEEvPhmRN10primesieve6BucketE.lto_priv.0:
.LFB7:
	.cfi_startproc
	subq	$24, %rsp
	.cfi_def_cfa_offset 32
	movq	%rbp, 8(%rsp)
	.cfi_offset 6, -24
	movq	(%rdx), %rbp
	movq	%rbx, (%rsp)
	.cfi_offset 3, -32
	leaq	16(%rdx), %rbx
	cmpq	%rbx, %rbp
	je	.L89
	movq	%r12, 16(%rsp)
	.cfi_offset 12, -16
	movq	%rsi, %r11
	.p2align 4,,10
	.p2align 3
.L86:
	movl	(%rbx), %edx
	andl	$8388607, %edx
	cmpq	%r11, %rdx
	jnb	.L84
	movl	4(%rbx), %r12d
	imulq	$30, %r12, %rsi
	leaq	(%r12,%r12,4), %rax
	movq	%r12, %rcx
	movq	%r12, %r8
	leaq	(%rdx,%rax,2), %rax
	salq	$4, %rcx
	leaq	(%r12,%r12,2), %r10
	negq	%r8
	leaq	(%r12,%r12,8), %r9
	addq	%rdi, %rax
	addq	%rdi, %rcx
	addq	$11, %rsi
	.p2align 6
	.p2align 4,,10
	.p2align 3
.L85:
	andb	$-3, (%rdi,%rdx)
	andb	$-9, 2(%rax,%r8,4)
	andb	$127, 3(%rax)
	andb	$-33, 4(%rax,%r12,2)
	andb	$-2, 6(%rcx,%rdx)
	addq	%rsi, %rdx
	andb	$-65, 6(%rax,%r12,8)
	andb	$-5, 8(%rax,%r10,4)
	andb	$-17, 10(%rax,%r9,2)
	addq	%rsi, %rax
	cmpq	%r11, %rdx
	jb	.L85
.L84:
	subq	%r11, %rdx
	addq	$8, %rbx
	movl	%edx, -8(%rbx)
	cmpq	%rbx, %rbp
	jne	.L86
	movq	16(%rsp), %r12
	.cfi_restore 12
.L89:
	movq	(%rsp), %rbx
	movq	8(%rsp), %rbp
	addq	$24, %rsp
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE7:
	.size	_ZN12_GLOBAL__N_1L15crossOffAlignedILm1EEEvPhmRN10primesieve6BucketE.lto_priv.0, .-_ZN12_GLOBAL__N_1L15crossOffAlignedILm1EEEvPhmRN10primesieve6BucketE.lto_priv.0
	.set	_ZN12_GLOBAL__N_1L15crossOffAlignedILm1EEEvPhmRN10primesieve6BucketE.lto_priv.1,_ZN12_GLOBAL__N_1L15crossOffAlignedILm1EEEvPhmRN10primesieve6BucketE.lto_priv.0
	.p2align 4
	.type	_ZN12_GLOBAL__N_1L15crossOffAlignedILm2EEEvPhmRN10primesieve6BucketE.lto_priv.0, @function
_ZN12_GLOBAL__N_1L15crossOffAlignedILm2EEEvPhmRN10primesieve6BucketE.lto_priv.0:
.LFB8:
	.cfi_startproc
	subq	$24, %rsp
	.cfi_def_cfa_offset 32
	movq	%rbp, 8(%rsp)
	.cfi_offset 6, -24
	movq	(%rdx), %rbp
	movq	%rbx, (%rsp)
	.cfi_offset 3, -32
	leaq	16(%rdx), %rbx
	cmpq	%rbx, %rbp
	je	.L98
	movq	%r12, 16(%rsp)
	.cfi_offset 12, -16
	movq	%rsi, %r11
	.p2align 4,,10
	.p2align 3
.L95:
	movl	(%rbx), %edx
	andl	$8388607, %edx
	cmpq	%r11, %rdx
	jnb	.L93
	movl	4(%rbx), %r12d
	imulq	$30, %r12, %rsi
	leaq	(%r12,%r12,4), %rax
	movq	%r12, %rcx
	movq	%r12, %r8
	leaq	(%rdx,%rax,2), %rax
	salq	$4, %rcx
	leaq	(%r12,%r12,2), %r10
	negq	%r8
	leaq	(%r12,%r12,8), %r9
	addq	%rdi, %rax
	addq	%rdi, %rcx
	addq	$13, %rsi
	.p2align 6
	.p2align 4,,10
	.p2align 3
.L94:
	andb	$-5, (%rdi,%rdx)
	andb	$127, 2(%rax,%r8,4)
	andb	$-33, 4(%rax)
	andb	$-17, 5(%rax,%r12,2)
	andb	$-3, 7(%rcx,%rdx)
	addq	%rsi, %rdx
	andb	$-2, 8(%rax,%r12,8)
	andb	$-65, 9(%rax,%r10,4)
	andb	$-9, 12(%rax,%r9,2)
	addq	%rsi, %rax
	cmpq	%r11, %rdx
	jb	.L94
.L93:
	subq	%r11, %rdx
	addq	$8, %rbx
	movl	%edx, -8(%rbx)
	cmpq	%rbx, %rbp
	jne	.L95
	movq	16(%rsp), %r12
	.cfi_restore 12
.L98:
	movq	(%rsp), %rbx
	movq	8(%rsp), %rbp
	addq	$24, %rsp
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE8:
	.size	_ZN12_GLOBAL__N_1L15crossOffAlignedILm2EEEvPhmRN10primesieve6BucketE.lto_priv.0, .-_ZN12_GLOBAL__N_1L15crossOffAlignedILm2EEEvPhmRN10primesieve6BucketE.lto_priv.0
	.set	_ZN12_GLOBAL__N_1L15crossOffAlignedILm2EEEvPhmRN10primesieve6BucketE.lto_priv.1,_ZN12_GLOBAL__N_1L15crossOffAlignedILm2EEEvPhmRN10primesieve6BucketE.lto_priv.0
	.p2align 4
	.type	_ZN12_GLOBAL__N_1L15crossOffAlignedILm3EEEvPhmRN10primesieve6BucketE.lto_priv.0, @function
_ZN12_GLOBAL__N_1L15crossOffAlignedILm3EEEvPhmRN10primesieve6BucketE.lto_priv.0:
.LFB9:
	.cfi_startproc
	subq	$24, %rsp
	.cfi_def_cfa_offset 32
	movq	%rbp, 8(%rsp)
	.cfi_offset 6, -24
	movq	(%rdx), %rbp
	movq	%rbx, (%rsp)
	.cfi_offset 3, -32
	leaq	16(%rdx), %rbx
	cmpq	%rbx, %rbp
	je	.L107
	movq	%r12, 16(%rsp)
	.cfi_offset 12, -16
	movq	%rsi, %r11
	.p2align 4,,10
	.p2align 3
.L104:
	movl	(%rbx), %edx
	andl	$8388607, %edx
	cmpq	%r11, %rdx
	jnb	.L102
	movl	4(%rbx), %r12d
	imulq	$30, %r12, %rsi
	leaq	(%r12,%r12,4), %rax
	movq	%r12, %rcx
	movq	%r12, %r8
	leaq	(%rdx,%rax,2), %rax
	salq	$4, %rcx
	leaq	(%r12,%r12,2), %r10
	negq	%r8
	leaq	(%r12,%r12,8), %r9
	addq	%rdi, %rax
	addq	%rdi, %rcx
	addq	$17, %rsi
	.p2align 6
	.p2align 4,,10
	.p2align 3
.L103:
	andb	$-9, (%rdi,%rdx)
	andb	$-65, 3(%rax,%r8,4)
	andb	$-2, 6(%rax)
	andb	$-3, 7(%rax,%r12,2)
	andb	$-17, 9(%rcx,%rdx)
	addq	%rsi, %rdx
	andb	$-33, 10(%rax,%r12,8)
	andb	$127, 12(%rax,%r10,4)
	andb	$-5, 16(%rax,%r9,2)
	addq	%rsi, %rax
	cmpq	%r11, %rdx
	jb	.L103
.L102:
	subq	%r11, %rdx
	addq	$8, %rbx
	movl	%edx, -8(%rbx)
	cmpq	%rbx, %rbp
	jne	.L104
	movq	16(%rsp), %r12
	.cfi_restore 12
.L107:
	movq	(%rsp), %rbx
	movq	8(%rsp), %rbp
	addq	$24, %rsp
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE9:
	.size	_ZN12_GLOBAL__N_1L15crossOffAlignedILm3EEEvPhmRN10primesieve6BucketE.lto_priv.0, .-_ZN12_GLOBAL__N_1L15crossOffAlignedILm3EEEvPhmRN10primesieve6BucketE.lto_priv.0
	.set	_ZN12_GLOBAL__N_1L15crossOffAlignedILm3EEEvPhmRN10primesieve6BucketE.lto_priv.1,_ZN12_GLOBAL__N_1L15crossOffAlignedILm3EEEvPhmRN10primesieve6BucketE.lto_priv.0
	.p2align 4
	.type	_ZN12_GLOBAL__N_1L15crossOffAlignedILm4EEEvPhmRN10primesieve6BucketE.lto_priv.0, @function
_ZN12_GLOBAL__N_1L15crossOffAlignedILm4EEEvPhmRN10primesieve6BucketE.lto_priv.0:
.LFB10:
	.cfi_startproc
	subq	$24, %rsp
	.cfi_def_cfa_offset 32
	movq	%rbp, 8(%rsp)
	.cfi_offset 6, -24
	movq	(%rdx), %rbp
	movq	%rbx, (%rsp)
	.cfi_offset 3, -32
	leaq	16(%rdx), %rbx
	cmpq	%rbx, %rbp
	je	.L116
	movq	%r12, 16(%rsp)
	.cfi_offset 12, -16
	movq	%rsi, %r11
	.p2align 4,,10
	.p2align 3
.L113:
	movl	(%rbx), %edx
	andl	$8388607, %edx
	cmpq	%r11, %rdx
	jnb	.L111
	movl	4(%rbx), %r12d
	imulq	$30, %r12, %rsi
	leaq	(%r12,%r12,4), %rax
	movq	%r12, %rcx
	movq	%r12, %r8
	leaq	(%rdx,%rax,2), %rax
	salq	$4, %rcx
	leaq	(%r12,%r12,2), %r10
	negq	%r8
	leaq	(%r12,%r12,8), %r9
	addq	%rdi, %rax
	addq	%rdi, %rcx
	addq	$19, %rsi
	.p2align 6
	.p2align 4,,10
	.p2align 3
.L112:
	andb	$-17, (%rdi,%rdx)
	andb	$-5, 4(%rax,%r8,4)
	andb	$-65, 6(%rax)
	andb	$-2, 8(%rax,%r12,2)
	andb	$-33, 10(%rcx,%rdx)
	addq	%rsi, %rdx
	andb	$127, 11(%rax,%r12,8)
	andb	$-9, 14(%rax,%r10,4)
	andb	$-3, 18(%rax,%r9,2)
	addq	%rsi, %rax
	cmpq	%r11, %rdx
	jb	.L112
.L111:
	subq	%r11, %rdx
	addq	$8, %rbx
	movl	%edx, -8(%rbx)
	cmpq	%rbx, %rbp
	jne	.L113
	movq	16(%rsp), %r12
	.cfi_restore 12
.L116:
	movq	(%rsp), %rbx
	movq	8(%rsp), %rbp
	addq	$24, %rsp
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE10:
	.size	_ZN12_GLOBAL__N_1L15crossOffAlignedILm4EEEvPhmRN10primesieve6BucketE.lto_priv.0, .-_ZN12_GLOBAL__N_1L15crossOffAlignedILm4EEEvPhmRN10primesieve6BucketE.lto_priv.0
	.set	_ZN12_GLOBAL__N_1L15crossOffAlignedILm4EEEvPhmRN10primesieve6BucketE.lto_priv.1,_ZN12_GLOBAL__N_1L15crossOffAlignedILm4EEEvPhmRN10primesieve6BucketE.lto_priv.0
	.p2align 4
	.type	_ZN12_GLOBAL__N_1L15crossOffAlignedILm5EEEvPhmRN10primesieve6BucketE.lto_priv.0, @function
_ZN12_GLOBAL__N_1L15crossOffAlignedILm5EEEvPhmRN10primesieve6BucketE.lto_priv.0:
.LFB11:
	.cfi_startproc
	subq	$24, %rsp
	.cfi_def_cfa_offset 32
	movq	%rbp, 8(%rsp)
	.cfi_offset 6, -24
	movq	(%rdx), %rbp
	movq	%rbx, (%rsp)
	.cfi_offset 3, -32
	leaq	16(%rdx), %rbx
	cmpq	%rbx, %rbp
	je	.L125
	movq	%r12, 16(%rsp)
	.cfi_offset 12, -16
	movq	%rsi, %r11
	.p2align 4,,10
	.p2align 3
.L122:
	movl	(%rbx), %edx
	andl	$8388607, %edx
	cmpq	%r11, %rdx
	jnb	.L120
	movl	4(%rbx), %r12d
	imulq	$30, %r12, %rsi
	leaq	(%r12,%r12,4), %rax
	movq	%r12, %rcx
	movq	%r12, %r8
	leaq	(%rdx,%rax,2), %rax
	salq	$4, %rcx
	leaq	(%r12,%r12,2), %r10
	negq	%r8
	leaq	(%r12,%r12,8), %r9
	addq	%rdi, %rax
	addq	%rdi, %rcx
	addq	$23, %rsi
	.p2align 6
	.p2align 4,,10
	.p2align 3
.L121:
	andb	$-33, (%rdi,%rdx)
	andb	$-3, 5(%rax,%r8,4)
	andb	$-5, 8(%rax)
	andb	$-65, 9(%rax,%r12,2)
	andb	$127, 12(%rcx,%rdx)
	addq	%rsi, %rdx
	andb	$-9, 14(%rax,%r12,8)
	andb	$-17, 17(%rax,%r10,4)
	andb	$-2, 22(%rax,%r9,2)
	addq	%rsi, %rax
	cmpq	%r11, %rdx
	jb	.L121
.L120:
	subq	%r11, %rdx
	addq	$8, %rbx
	movl	%edx, -8(%rbx)
	cmpq	%rbx, %rbp
	jne	.L122
	movq	16(%rsp), %r12
	.cfi_restore 12
.L125:
	movq	(%rsp), %rbx
	movq	8(%rsp), %rbp
	addq	$24, %rsp
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE11:
	.size	_ZN12_GLOBAL__N_1L15crossOffAlignedILm5EEEvPhmRN10primesieve6BucketE.lto_priv.0, .-_ZN12_GLOBAL__N_1L15crossOffAlignedILm5EEEvPhmRN10primesieve6BucketE.lto_priv.0
	.set	_ZN12_GLOBAL__N_1L15crossOffAlignedILm5EEEvPhmRN10primesieve6BucketE.lto_priv.1,_ZN12_GLOBAL__N_1L15crossOffAlignedILm5EEEvPhmRN10primesieve6BucketE.lto_priv.0
	.p2align 4
	.type	_ZN12_GLOBAL__N_1L15crossOffAlignedILm6EEEvPhmRN10primesieve6BucketE.lto_priv.0, @function
_ZN12_GLOBAL__N_1L15crossOffAlignedILm6EEEvPhmRN10primesieve6BucketE.lto_priv.0:
.LFB12:
	.cfi_startproc
	subq	$24, %rsp
	.cfi_def_cfa_offset 32
	movq	%rbp, 8(%rsp)
	.cfi_offset 6, -24
	movq	(%rdx), %rbp
	movq	%rbx, (%rsp)
	.cfi_offset 3, -32
	leaq	16(%rdx), %rbx
	cmpq	%rbx, %rbp
	je	.L134
	movq	%r12, 16(%rsp)
	.cfi_offset 12, -16
	movq	%rsi, %r11
	.p2align 4,,10
	.p2align 3
.L131:
	movl	(%rbx), %edx
	andl	$8388607, %edx
	cmpq	%r11, %rdx
	jnb	.L129
	movl	4(%rbx), %r12d
	imulq	$30, %r12, %rsi
	leaq	(%r12,%r12,4), %rax
	movq	%r12, %rcx
	movq	%r12, %r10
	leaq	(%rdx,%rax,2), %rax
	salq	$4, %rcx
	leaq	(%r12,%r12,2), %r9
	negq	%r10
	addq	%rdi, %rax
	addq	%rdi, %rcx
	leaq	(%r12,%r12,8), %r8
	addq	$29, %rsi
	.p2align 6
	.p2align 4,,10
	.p2align 3
.L130:
	andb	$-65, (%rdi,%rdx)
	andb	$-33, 6(%rax,%r10,4)
	andb	$-17, 10(%rax)
	andb	$-9, 12(%rax,%r12,2)
	andb	$-5, 16(%rcx,%rdx)
	addq	%rsi, %rdx
	andb	$-3, 18(%rax,%r12,8)
	andb	$-2, 22(%rax,%r9,4)
	andb	$127, 27(%rax,%r8,2)
	addq	%rsi, %rax
	cmpq	%r11, %rdx
	jb	.L130
.L129:
	subq	%r11, %rdx
	addq	$8, %rbx
	movl	%edx, -8(%rbx)
	cmpq	%rbx, %rbp
	jne	.L131
	movq	16(%rsp), %r12
	.cfi_restore 12
.L134:
	movq	(%rsp), %rbx
	movq	8(%rsp), %rbp
	addq	$24, %rsp
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE12:
	.size	_ZN12_GLOBAL__N_1L15crossOffAlignedILm6EEEvPhmRN10primesieve6BucketE.lto_priv.0, .-_ZN12_GLOBAL__N_1L15crossOffAlignedILm6EEEvPhmRN10primesieve6BucketE.lto_priv.0
	.set	_ZN12_GLOBAL__N_1L15crossOffAlignedILm6EEEvPhmRN10primesieve6BucketE.lto_priv.1,_ZN12_GLOBAL__N_1L15crossOffAlignedILm6EEEvPhmRN10primesieve6BucketE.lto_priv.0
	.p2align 4
	.type	_ZN12_GLOBAL__N_1L15crossOffAlignedILm7EEEvPhmRN10primesieve6BucketE.lto_priv.0, @function
_ZN12_GLOBAL__N_1L15crossOffAlignedILm7EEEvPhmRN10primesieve6BucketE.lto_priv.0:
.LFB13:
	.cfi_startproc
	subq	$24, %rsp
	.cfi_def_cfa_offset 32
	movq	%rbp, 8(%rsp)
	.cfi_offset 6, -24
	movq	(%rdx), %rbp
	movq	%rbx, (%rsp)
	.cfi_offset 3, -32
	leaq	16(%rdx), %rbx
	cmpq	%rbx, %rbp
	je	.L143
	movq	%r12, 16(%rsp)
	.cfi_offset 12, -16
	movq	%rsi, %r11
	.p2align 4,,10
	.p2align 3
.L140:
	movl	(%rbx), %edx
	andl	$8388607, %edx
	cmpq	%r11, %rdx
	jnb	.L138
	movl	4(%rbx), %r12d
	imulq	$30, %r12, %rsi
	leaq	(%r12,%r12,4), %rax
	movq	%r12, %rcx
	movq	%r12, %r8
	leaq	(%rdx,%rax,2), %rax
	salq	$4, %rcx
	leaq	(%r12,%r12,2), %r10
	negq	%r8
	leaq	(%r12,%r12,8), %r9
	addq	%rdi, %rax
	addq	%rdi, %rcx
	incq	%rsi
	.p2align 6
	.p2align 4,,10
	.p2align 3
.L139:
	andb	$127, (%rdi,%rdx)
	andb	$-2, 1(%rax,%r8,4)
	andb	$-3, 1(%rax)
	andb	$-5, 1(%rax,%r12,2)
	andb	$-9, 1(%rcx,%rdx)
	addq	%rsi, %rdx
	andb	$-17, 1(%rax,%r12,8)
	andb	$-33, 1(%rax,%r10,4)
	andb	$-65, 1(%rax,%r9,2)
	addq	%rsi, %rax
	cmpq	%r11, %rdx
	jb	.L139
.L138:
	subq	%r11, %rdx
	addq	$8, %rbx
	movl	%edx, -8(%rbx)
	cmpq	%rbx, %rbp
	jne	.L140
	movq	16(%rsp), %r12
	.cfi_restore 12
.L143:
	movq	(%rsp), %rbx
	movq	8(%rsp), %rbp
	addq	$24, %rsp
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE13:
	.size	_ZN12_GLOBAL__N_1L15crossOffAlignedILm7EEEvPhmRN10primesieve6BucketE.lto_priv.0, .-_ZN12_GLOBAL__N_1L15crossOffAlignedILm7EEEvPhmRN10primesieve6BucketE.lto_priv.0
	.set	_ZN12_GLOBAL__N_1L15crossOffAlignedILm7EEEvPhmRN10primesieve6BucketE.lto_priv.1,_ZN12_GLOBAL__N_1L15crossOffAlignedILm7EEEvPhmRN10primesieve6BucketE.lto_priv.0
	.align 2
	.p2align 4
	.type	_ZN10primesieve10EratMediumD2Ev, @function
_ZN10primesieve10EratMediumD2Ev:
.LFB14:
	.cfi_startproc
	ret
	.cfi_endproc
.LFE14:
	.size	_ZN10primesieve10EratMediumD2Ev, .-_ZN10primesieve10EratMediumD2Ev
	.set	_ZN10primesieve10EratMediumD1Ev,_ZN10primesieve10EratMediumD2Ev
	.align 2
	.p2align 4
	.type	_ZN10primesieve9EratSmallD2Ev, @function
_ZN10primesieve9EratSmallD2Ev:
.LFB15:
	.cfi_startproc
	ret
	.cfi_endproc
.LFE15:
	.size	_ZN10primesieve9EratSmallD2Ev, .-_ZN10primesieve9EratSmallD2Ev
	.set	_ZN10primesieve9EratSmallD1Ev,_ZN10primesieve9EratSmallD2Ev
	.section	.text.startup,"ax",@progbits
	.align 2
	.p2align 4
	.type	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE22__resize_and_overwriteIZNS_9to_stringEmEUlPcmE_EEvmT_, @function
_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE22__resize_and_overwriteIZNS_9to_stringEmEUlPcmE_EEvmT_:
.LFB16:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	pushq	%r13
	pushq	%r12
	.cfi_offset 13, -24
	.cfi_offset 12, -32
	movq	%rsi, %r12
	pushq	%rbx
	.cfi_offset 3, -40
	movq	%rdi, %rbx
	subq	$232, %rsp
	movq	%fs:40, %r13
	movq	%r13, 216(%rsp)
	movq	%rdx, %r13
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7reserveEm@PLT
	vmovdqa	.LC0(%rip), %ymm0
	movq	(%rbx), %rdi
	vmovdqu	%ymm0, (%rsp)
	vmovdqa	.LC1(%rip), %ymm0
	vmovdqu	%ymm0, 32(%rsp)
	vmovdqa	.LC2(%rip), %ymm0
	movq	%r13, %rcx
	vmovdqu	%ymm0, 64(%rsp)
	vmovdqa	.LC3(%rip), %ymm0
	vmovdqu	%ymm0, 96(%rsp)
	vmovdqa	.LC4(%rip), %ymm0
	vmovdqu	%ymm0, 128(%rsp)
	vmovdqa	.LC5(%rip), %ymm0
	vmovdqu	%ymm0, 160(%rsp)
	vmovdqa	.LC6(%rip), %xmm0
	vmovdqu	%xmm0, 185(%rsp)
	cmpq	$99, %r13
	jbe	.L148
	leal	-1(%r12), %esi
	movabsq	$2951479051793528259, %r9
	.p2align 4,,10
	.p2align 3
.L149:
	movq	%rcx, %rdx
	shrq	$2, %rdx
	movq	%rdx, %rax
	mulq	%r9
	movq	%rcx, %rax
	shrq	$2, %rdx
	imulq	$100, %rdx, %r8
	subq	%r8, %rax
	movq	%rcx, %r8
	movq	%rdx, %rcx
	movl	%esi, %edx
	movzbl	1(%rsp,%rax,2), %r10d
	movzbl	(%rsp,%rax,2), %eax
	movb	%r10b, (%rdi,%rdx)
	leal	-1(%rsi), %edx
	subl	$2, %esi
	movb	%al, (%rdi,%rdx)
	cmpq	$9999, %r8
	ja	.L149
.L148:
	leal	48(%rcx), %eax
	cmpq	$9, %rcx
	jbe	.L151
	movzbl	1(%rsp,%rcx,2), %eax
	movb	%al, 1(%rdi)
	movzbl	(%rsp,%rcx,2), %eax
.L151:
	movb	%al, (%rdi)
	movq	(%rbx), %rax
	movb	$0, (%rax,%r12)
	movq	%r12, 8(%rbx)
	movq	216(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L156
	vzeroupper
	addq	$232, %rsp
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%rbp
	.cfi_remember_state
	.cfi_def_cfa 7, 8
	ret
.L156:
	.cfi_restore_state
	vzeroupper
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE16:
	.size	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE22__resize_and_overwriteIZNS_9to_stringEmEUlPcmE_EEvmT_, .-_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE22__resize_and_overwriteIZNS_9to_stringEmEUlPcmE_EEvmT_
	.text
	.align 2
	.p2align 4
	.type	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_.isra.0, @function
_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_.isra.0:
.LFB19:
	.cfi_startproc
	pushq	%r12
	.cfi_def_cfa_offset 16
	.cfi_offset 12, -16
	pushq	%rbp
	.cfi_def_cfa_offset 24
	.cfi_offset 6, -24
	leaq	16(%rdi), %rbp
	pushq	%rbx
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	movq	%rdi, %rbx
	subq	$32, %rsp
	.cfi_def_cfa_offset 64
	movq	%fs:40, %r12
	movq	%r12, 24(%rsp)
	movq	%rsi, %r12
	movq	%rbp, (%rdi)
	movq	%rsi, %rdi
	call	strlen@PLT
	movq	%rax, 16(%rsp)
	movq	%rax, %rcx
	cmpq	$15, %rax
	ja	.L168
	cmpq	$1, %rax
	jne	.L160
	movzbl	(%r12), %eax
	movb	%al, 16(%rbx)
.L161:
	movq	16(%rsp), %rax
	movq	(%rbx), %rdx
	movb	$0, (%rdx,%rax)
	movq	%rax, 8(%rbx)
	movq	24(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L169
	addq	$32, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 32
	popq	%rbx
	.cfi_def_cfa_offset 24
	popq	%rbp
	.cfi_def_cfa_offset 16
	popq	%r12
	.cfi_def_cfa_offset 8
	ret
.L160:
	.cfi_restore_state
	testq	%rax, %rax
	je	.L161
	jmp	.L159
.L168:
	leaq	16(%rsp), %rsi
	xorl	%edx, %edx
	movq	%rbx, %rdi
	movq	%rax, 8(%rsp)
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERmm@PLT
	movq	8(%rsp), %rcx
	movq	%rax, (%rbx)
	movq	%rax, %rbp
	movq	16(%rsp), %rax
	movq	%rax, 16(%rbx)
.L159:
	movq	%rcx, %rdx
	movq	%r12, %rsi
	movq	%rbp, %rdi
	call	memcpy@PLT
	jmp	.L161
.L169:
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE19:
	.size	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_.isra.0, .-_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_.isra.0
	.align 2
	.p2align 4
	.type	_ZN10primesieve16primesieve_errorD2Ev, @function
_ZN10primesieve16primesieve_errorD2Ev:
.LFB23:
	.cfi_startproc
	leaq	16+_ZTVN10primesieve16primesieve_errorE(%rip), %rax
	movq	%rax, (%rdi)
	jmp	_ZNSt13runtime_errorD2Ev@PLT
	.cfi_endproc
.LFE23:
	.size	_ZN10primesieve16primesieve_errorD2Ev, .-_ZN10primesieve16primesieve_errorD2Ev
	.set	_ZN10primesieve16primesieve_errorD1Ev,_ZN10primesieve16primesieve_errorD2Ev
	.align 2
	.p2align 4
	.type	_ZN10primesieve16primesieve_errorD0Ev, @function
_ZN10primesieve16primesieve_errorD0Ev:
.LFB24:
	.cfi_startproc
	leaq	16+_ZTVN10primesieve16primesieve_errorE(%rip), %rax
	subq	$24, %rsp
	.cfi_def_cfa_offset 32
	movq	%rax, (%rdi)
	movq	%rdi, 8(%rsp)
	call	_ZNSt13runtime_errorD2Ev@PLT
	movq	8(%rsp), %rdi
	movl	$16, %esi
	addq	$24, %rsp
	.cfi_def_cfa_offset 8
	jmp	_ZdlPvm@PLT
	.cfi_endproc
.LFE24:
	.size	_ZN10primesieve16primesieve_errorD0Ev, .-_ZN10primesieve16primesieve_errorD0Ev
	.align 2
	.p2align 4
	.type	_ZNSt8_Rb_treeImSt4pairIKmmESt10_Select1stIS2_ESt4lessImESaIS2_EE8_M_eraseEPSt13_Rb_tree_nodeIS2_E.isra.0, @function
_ZNSt8_Rb_treeImSt4pairIKmmESt10_Select1stIS2_ESt4lessImESaIS2_EE8_M_eraseEPSt13_Rb_tree_nodeIS2_E.isra.0:
.LFB26:
	.cfi_startproc
	subq	$88, %rsp
	.cfi_def_cfa_offset 96
	movq	%rdi, 24(%rsp)
	testq	%rdi, %rdi
	je	.L228
	movq	%rbx, 40(%rsp)
	.cfi_offset 3, -56
.L191:
	movq	24(%rsp), %rax
	movq	24(%rax), %rax
	movq	%rax, 8(%rsp)
	testq	%rax, %rax
	je	.L175
	movq	%rbp, 48(%rsp)
	movq	%r12, 56(%rsp)
	movq	%r13, 64(%rsp)
	movq	%r14, 72(%rsp)
	movq	%r15, 80(%rsp)
	.cfi_offset 6, -48
	.cfi_offset 12, -40
	.cfi_offset 13, -32
	.cfi_offset 14, -24
	.cfi_offset 15, -16
.L190:
	movq	8(%rsp), %rax
	movq	24(%rax), %rax
	movq	%rax, 16(%rsp)
	testq	%rax, %rax
	je	.L176
.L189:
	movq	16(%rsp), %rax
	movq	24(%rax), %r15
	testq	%r15, %r15
	je	.L177
.L188:
	movq	24(%r15), %r13
	testq	%r13, %r13
	je	.L178
.L187:
	movq	24(%r13), %r12
	testq	%r12, %r12
	je	.L179
.L186:
	movq	24(%r12), %rbp
	testq	%rbp, %rbp
	je	.L180
.L185:
	movq	24(%rbp), %rbx
	testq	%rbx, %rbx
	je	.L181
.L184:
	movq	24(%rbx), %r14
	testq	%r14, %r14
	je	.L182
.L183:
	movq	24(%r14), %rdi
	call	_ZNSt8_Rb_treeImSt4pairIKmmESt10_Select1stIS2_ESt4lessImESaIS2_EE8_M_eraseEPSt13_Rb_tree_nodeIS2_E.isra.0
	movq	%r14, %rdi
	movq	16(%r14), %r14
	movl	$48, %esi
	call	_ZdlPvm@PLT
	testq	%r14, %r14
	jne	.L183
.L182:
	movq	16(%rbx), %r14
	movl	$48, %esi
	movq	%rbx, %rdi
	call	_ZdlPvm@PLT
	testq	%r14, %r14
	je	.L181
	movq	%r14, %rbx
	jmp	.L184
	.p2align 4,,10
	.p2align 3
.L181:
	movq	16(%rbp), %rbx
	movl	$48, %esi
	movq	%rbp, %rdi
	call	_ZdlPvm@PLT
	testq	%rbx, %rbx
	je	.L180
	movq	%rbx, %rbp
	jmp	.L185
	.p2align 4,,10
	.p2align 3
.L180:
	movq	16(%r12), %rbx
	movl	$48, %esi
	movq	%r12, %rdi
	call	_ZdlPvm@PLT
	testq	%rbx, %rbx
	je	.L179
	movq	%rbx, %r12
	jmp	.L186
.L179:
	movq	16(%r13), %rbx
	movl	$48, %esi
	movq	%r13, %rdi
	call	_ZdlPvm@PLT
	testq	%rbx, %rbx
	je	.L178
	movq	%rbx, %r13
	jmp	.L187
.L178:
	movq	16(%r15), %rbx
	movl	$48, %esi
	movq	%r15, %rdi
	call	_ZdlPvm@PLT
	testq	%rbx, %rbx
	je	.L177
	movq	%rbx, %r15
	jmp	.L188
.L177:
	movq	16(%rsp), %rdi
	movl	$48, %esi
	movq	16(%rdi), %rbx
	call	_ZdlPvm@PLT
	testq	%rbx, %rbx
	je	.L176
	movq	%rbx, 16(%rsp)
	jmp	.L189
.L176:
	movq	8(%rsp), %rdi
	movl	$48, %esi
	movq	16(%rdi), %rbx
	call	_ZdlPvm@PLT
	testq	%rbx, %rbx
	je	.L232
	movq	%rbx, 8(%rsp)
	jmp	.L190
.L232:
	movq	48(%rsp), %rbp
	.cfi_restore 6
	movq	56(%rsp), %r12
	.cfi_restore 12
	movq	64(%rsp), %r13
	.cfi_restore 13
	movq	72(%rsp), %r14
	.cfi_restore 14
	movq	80(%rsp), %r15
	.cfi_restore 15
.L175:
	movq	24(%rsp), %rdi
	movl	$48, %esi
	movq	16(%rdi), %rbx
	call	_ZdlPvm@PLT
	testq	%rbx, %rbx
	je	.L233
	movq	%rbx, 24(%rsp)
	jmp	.L191
.L233:
	movq	40(%rsp), %rbx
	.cfi_restore 3
.L228:
	addq	$88, %rsp
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE26:
	.size	_ZNSt8_Rb_treeImSt4pairIKmmESt10_Select1stIS2_ESt4lessImESaIS2_EE8_M_eraseEPSt13_Rb_tree_nodeIS2_E.isra.0, .-_ZNSt8_Rb_treeImSt4pairIKmmESt10_Select1stIS2_ESt4lessImESaIS2_EE8_M_eraseEPSt13_Rb_tree_nodeIS2_E.isra.0
	.align 2
	.p2align 4
	.type	_ZN10primesieve7EratBigD2Ev, @function
_ZN10primesieve7EratBigD2Ev:
.LFB28:
	.cfi_startproc
	movq	%rdi, %rax
	movq	48(%rdi), %rdi
	testq	%rdi, %rdi
	je	.L236
	movq	64(%rax), %rsi
	subq	%rdi, %rsi
	jmp	_ZdlPvm@PLT
	.p2align 4,,10
	.p2align 3
.L236:
	ret
	.cfi_endproc
.LFE28:
	.size	_ZN10primesieve7EratBigD2Ev, .-_ZN10primesieve7EratBigD2Ev
	.set	_ZN10primesieve7EratBigD1Ev,_ZN10primesieve7EratBigD2Ev
	.align 2
	.p2align 4
	.type	_ZN10primesieve7EratBigD0Ev, @function
_ZN10primesieve7EratBigD0Ev:
.LFB29:
	.cfi_startproc
	pushq	%rbx
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	movq	%rdi, %rbx
	movq	48(%rdi), %rdi
	testq	%rdi, %rdi
	je	.L238
	movq	64(%rbx), %rsi
	subq	%rdi, %rsi
	call	_ZdlPvm@PLT
.L238:
	movq	%rbx, %rdi
	movl	$72, %esi
	popq	%rbx
	.cfi_def_cfa_offset 8
	jmp	_ZdlPvm@PLT
	.cfi_endproc
.LFE29:
	.size	_ZN10primesieve7EratBigD0Ev, .-_ZN10primesieve7EratBigD0Ev
	.align 2
	.p2align 4
	.type	_ZN10primesieve10EratMediumD0Ev, @function
_ZN10primesieve10EratMediumD0Ev:
.LFB30:
	.cfi_startproc
	movl	$128, %esi
	jmp	_ZdlPvm@PLT
	.cfi_endproc
.LFE30:
	.size	_ZN10primesieve10EratMediumD0Ev, .-_ZN10primesieve10EratMediumD0Ev
	.align 2
	.p2align 4
	.type	_ZN10primesieve9EratSmallD0Ev, @function
_ZN10primesieve9EratSmallD0Ev:
.LFB31:
	.cfi_startproc
	movl	$120, %esi
	jmp	_ZdlPvm@PLT
	.cfi_endproc
.LFE31:
	.size	_ZN10primesieve9EratSmallD0Ev, .-_ZN10primesieve9EratSmallD0Ev
	.section	.text.unlikely,"ax",@progbits
	.align 2
	.type	_ZN10primesieve6VectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS6_EED2Ev, @function
_ZN10primesieve6VectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS6_EED2Ev:
.LFB32:
	.cfi_startproc
	pushq	%r12
	.cfi_def_cfa_offset 16
	.cfi_offset 12, -16
	pushq	%rbp
	.cfi_def_cfa_offset 24
	.cfi_offset 6, -24
	movq	%rdi, %rbp
	pushq	%rbx
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	movq	8(%rdi), %rbx
	movq	(%rdi), %r12
	cmpq	%r12, %rbx
	je	.L246
.L248:
	subq	$32, %rbx
	movq	(%rbx), %rdi
	leaq	16(%rbx), %rax
	cmpq	%rax, %rdi
	je	.L247
	movq	16(%rbx), %rax
	leaq	1(%rax), %rsi
	call	_ZdlPvm@PLT
.L247:
	cmpq	%rbx, %r12
	jne	.L248
.L246:
	movq	0(%rbp), %rdi
	testq	%rdi, %rdi
	je	.L251
	movq	16(%rbp), %rsi
	popq	%rbx
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	popq	%rbp
	.cfi_def_cfa_offset 16
	subq	%rdi, %rsi
	popq	%r12
	.cfi_def_cfa_offset 8
	jmp	_ZdlPvm@PLT
.L251:
	.cfi_restore_state
	popq	%rbx
	.cfi_def_cfa_offset 24
	popq	%rbp
	.cfi_def_cfa_offset 16
	popq	%r12
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE32:
	.size	_ZN10primesieve6VectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS6_EED2Ev, .-_ZN10primesieve6VectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS6_EED2Ev
	.set	_ZN10primesieve6VectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS6_EED1Ev,_ZN10primesieve6VectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS6_EED2Ev
	.text
	.align 2
	.p2align 4
	.type	_ZN10primesieve7CpuInfoD2Ev, @function
_ZN10primesieve7CpuInfoD2Ev:
.LFB37:
	.cfi_startproc
	movq	72(%rdi), %rax
	leaq	88(%rdi), %rdx
	cmpq	%rdx, %rax
	je	.L255
	movq	88(%rdi), %rsi
	movq	%rax, %rdi
	incq	%rsi
	jmp	_ZdlPvm@PLT
	.p2align 4,,10
	.p2align 3
.L255:
	ret
	.cfi_endproc
.LFE37:
	.size	_ZN10primesieve7CpuInfoD2Ev, .-_ZN10primesieve7CpuInfoD2Ev
	.set	_ZN10primesieve7CpuInfoD1Ev,_ZN10primesieve7CpuInfoD2Ev
	.align 2
	.p2align 4
	.type	_ZN10primesieve6VectorImSaImEE23emplace_back_reallocateIJmEEEvDpOT_, @function
_ZN10primesieve6VectorImSaImEE23emplace_back_reallocateIJmEEEvDpOT_:
.LFB38:
	.cfi_startproc
	pushq	%r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	pushq	%r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	pushq	%r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	pushq	%r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	pushq	%rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	pushq	%rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	subq	$24, %rsp
	.cfi_def_cfa_offset 80
	movq	(%rdi), %r15
	movq	16(%rdi), %r12
	subq	%r15, %r12
	movq	%r12, %rax
	sarq	$3, %rax
	addq	%rax, %rax
	movq	%rax, %rcx
	shrq	$60, %rcx
	jne	.L265
	movq	8(%rdi), %r13
	movl	$2, %edx
	movq	%rdi, %r14
	movq	%rsi, 8(%rsp)
	subq	%r15, %r13
	cmpq	%rdx, %rax
	cmovb	%rdx, %rax
	leaq	0(,%rax,8), %rbx
	movq	%rbx, %rdi
	call	_Znwm@PLT
	movq	8(%rsp), %rsi
	movq	%rax, %rbp
	movq	(%rsi), %rax
	movq	%rax, 0(%rbp,%r13)
	testq	%r15, %r15
	je	.L259
	testq	%r13, %r13
	jle	.L260
	movq	%r13, %rdx
	movq	%r15, %rsi
	movq	%rbp, %rdi
	call	memcpy@PLT
.L260:
	movq	%r12, %rsi
	movq	%r15, %rdi
	call	_ZdlPvm@PLT
.L259:
	movq	%rbp, (%r14)
	leaq	8(%rbp,%r13), %rax
	addq	%rbx, %rbp
	movq	%rax, 8(%r14)
	movq	%rbp, 16(%r14)
	addq	$24, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	popq	%rbx
	.cfi_def_cfa_offset 48
	popq	%rbp
	.cfi_def_cfa_offset 40
	popq	%r12
	.cfi_def_cfa_offset 32
	popq	%r13
	.cfi_def_cfa_offset 24
	popq	%r14
	.cfi_def_cfa_offset 16
	popq	%r15
	.cfi_def_cfa_offset 8
	ret
.L265:
	.cfi_restore_state
	shrq	$61, %rax
	je	.L258
	call	_ZSt28__throw_bad_array_new_lengthv@PLT
.L258:
	call	_ZSt17__throw_bad_allocv@PLT
	.cfi_endproc
.LFE38:
	.size	_ZN10primesieve6VectorImSaImEE23emplace_back_reallocateIJmEEEvDpOT_, .-_ZN10primesieve6VectorImSaImEE23emplace_back_reallocateIJmEEEvDpOT_
	.section	.rodata.str1.8,"aMS",@progbits,1
	.align 8
.LC7:
	.string	"MemoryPool: failed to align memory!"
	.align 8
.LC8:
	.string	"MemoryPool: insufficient buckets allocated!"
	.section	.text.unlikely
	.align 2
.LCOLDB9:
	.text
.LHOTB9:
	.align 2
	.p2align 4
	.type	_ZN10primesieve10MemoryPool9addBucketERPNS_12SievingPrimeE, @function
_ZN10primesieve10MemoryPool9addBucketERPNS_12SievingPrimeE:
.LFB41:
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gcc_personality_v0
	.cfi_lsda 0x1b,.LLSDA41
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rdi, %rcx
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	andq	$-32, %rsp
	addq	$-128, %rsp
	.cfi_offset 15, -24
	.cfi_offset 14, -32
	.cfi_offset 13, -40
	.cfi_offset 12, -48
	.cfi_offset 3, -56
	movq	%fs:40, %r8
	movq	%r8, 120(%rsp)
	movq	%rsi, %r8
	movq	(%rdi), %rsi
	testq	%rsi, %rsi
	je	.L358
.L267:
	movq	8(%rsi), %rax
	movq	(%r8), %rdx
	movq	%rax, (%rcx)
	movq	$0, 8(%rsi)
	testq	%rdx, %rdx
	je	.L312
	leaq	-1(%rdx), %rax
	andq	$-8192, %rax
	movq	%rdx, (%rax)
	movq	%rax, 8(%rsi)
.L312:
	addq	$16, %rsi
	movq	%rsi, (%r8)
	movq	120(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L351
	leaq	-40(%rbp), %rsp
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	.cfi_remember_state
	.cfi_def_cfa 7, 8
	ret
	.p2align 4,,10
	.p2align 3
.L358:
	.cfi_restore_state
	movq	32(%rdi), %r9
	movq	24(%rdi), %r10
	movq	40(%rdi), %rsi
	movq	%r9, %r11
	subq	%r10, %r11
	cmpq	%r10, %rsi
	je	.L359
.L268:
	xorl	%eax, %eax
	cmpq	$48, %r11
	movl	$3, %edi
	sete	%al
	shrx	%rdi, 16(%rcx), %rdx
	leaq	10(%rax,%rax), %rax
	cmpq	%rax, %rdx
	cmovb	%rax, %rdx
	movl	$2048, %eax
	incq	%rdx
	cmpq	%rax, %rdx
	cmova	%rax, %rdx
	movq	%rdx, 8(%rcx)
	salq	$13, %rdx
	cmpq	%r9, %rsi
	je	.L280
	movq	%rdx, %rdi
	movq	%r8, 48(%rsp)
	movq	%rcx, 56(%rsp)
	movq	%r9, 64(%rsp)
	movq	%rdx, 72(%rsp)
.LEHB0:
	call	_Znwm@PLT
	movq	72(%rsp), %rdx
	movq	64(%rsp), %r9
	movq	56(%rsp), %rcx
	movq	48(%rsp), %r8
	leaq	(%rax,%rdx), %rsi
	movq	%rax, (%r9)
	addq	$24, %r9
	movq	%rsi, -8(%r9)
	movq	%rsi, -16(%r9)
	movq	%r9, 32(%rcx)
.L281:
	leaq	8191(%rax), %r9
	leaq	-8192(%rdx), %rdi
	andq	$-8192, %r9
	movq	%r9, %rsi
	subq	%rax, %rsi
	cmpq	%rsi, %rdi
	jb	.L300
	addq	%rax, %rdx
	movq	%r9, %rsi
	subq	%r9, %rdx
	testq	%r9, %r9
	je	.L300
	shrq	$13, %rdx
	addq	%rdx, 16(%rcx)
	movq	%rdx, 8(%rcx)
	cmpq	$7, %rdx
	jbe	.L303
	leaq	-1(%rdx), %r10
	salq	$13, %rdx
	leaq	8192(%r9), %rax
	addq	%r9, %rdx
	.p2align 5
	.p2align 4,,10
	.p2align 3
.L304:
	leaq	-8176(%rax), %rdi
	movq	%rax, -8184(%rax)
	addq	$8192, %rax
	movq	%rdi, -16384(%rax)
	cmpq	%rax, %rdx
	jne	.L304
	movq	%r10, %rax
	salq	$13, %rax
	addq	%rax, %r9
	leaq	16(%r9), %rax
	movq	$0, 8(%r9)
	movq	%rax, (%r9)
	jmp	.L267
	.p2align 4,,10
	.p2align 3
.L359:
	movq	%rdi, 56(%rsp)
	movl	$1536, %edi
	movq	%r8, 48(%rsp)
	movq	%r11, 64(%rsp)
	movq	%r10, 72(%rsp)
	movq	%r9, 40(%rsp)
	call	_Znwm@PLT
	movq	56(%rsp), %rcx
	movq	64(%rsp), %r11
	movq	72(%rsp), %r10
	movq	%rax, %rdi
	movq	48(%rsp), %r8
	movq	%rax, 24(%rcx)
	leaq	1536(%rdi), %rsi
	leaq	(%rax,%r11), %rax
	testq	%r10, %r10
	movq	%rax, 32(%rcx)
	movq	%rsi, 40(%rcx)
	je	.L314
	testq	%r11, %r11
	movq	40(%rsp), %r9
	je	.L269
	sarq	$3, %r11
	movabsq	$-6148914691236517205, %rax
	imulq	%rax, %r11
	cmpq	$1, %r11
	je	.L316
	leaq	95(%r10), %rax
	subq	%rdi, %rax
	cmpq	$190, %rax
	jbe	.L316
	leaq	-1(%r11), %rax
	movq	%r11, %rbx
	movq	%rax, %r14
	cmpq	$2, %rax
	jbe	.L317
	movq	%r11, %rax
	movq	%rdi, %rdx
	vpxor	%xmm0, %xmm0, %xmm0
	xorl	%esi, %esi
	shrq	$2, %rax
	movq	%rax, %rbx
	movq	%r10, %rax
	.p2align 6
	.p2align 4,,10
	.p2align 3
.L272:
	vmovdqu	32(%rax), %ymm2
	vmovdqu	64(%rax), %ymm1
	incq	%rsi
	vmovdqu	%ymm0, 32(%rax)
	vmovdqu	(%rax), %ymm3
	vmovdqu	%ymm0, 64(%rax)
	addq	$96, %rdx
	addq	$96, %rax
	vmovdqu	%ymm2, -64(%rdx)
	vmovdqu	%ymm3, -96(%rdx)
	vmovdqu	%ymm1, -32(%rdx)
	vmovdqu	%ymm0, -96(%rax)
	cmpq	%rsi, %rbx
	jne	.L272
	leaq	0(,%rbx,4), %rdx
	cmpq	%rdx, %r11
	je	.L344
	leaq	(%rbx,%rbx,2), %rax
	salq	$5, %rax
	leaq	(%rdi,%rax), %r15
	addq	%r10, %rax
	cmpq	%rdx, %r14
	je	.L345
	subq	%rdx, %r11
	movq	%r11, %rbx
	vzeroupper
.L271:
	leaq	(%rdx,%rdx,2), %rdx
	movq	%rbx, %r11
	salq	$3, %rdx
	shrq	%r11
	leaq	(%r10,%rdx), %rsi
	vmovdqu	32(%rsi), %xmm0
	vmovdqu	16(%rsi), %xmm1
	vmovdqu	(%rsi), %xmm2
	vmovdqu	%xmm0, 32(%rdi,%rdx)
	vpxor	%xmm0, %xmm0, %xmm0
	vmovdqu	%xmm2, (%rdi,%rdx)
	vmovdqu	%xmm1, 16(%rdi,%rdx)
	movq	%rbx, %rdx
	andq	$-2, %rdx
	andl	$1, %ebx
	vmovdqu	%xmm0, (%rsi)
	vmovdqu	%xmm0, 16(%rsi)
	vmovdqu	%xmm0, 32(%rsi)
	je	.L269
	addq	%r11, %rdx
	salq	$4, %rdx
	addq	%rdx, %r15
	addq	%rdx, %rax
.L273:
	movq	16(%rax), %rdx
	vmovdqu	(%rax), %xmm0
	movq	$0, 16(%rax)
	movq	%rdx, 16(%r15)
	vmovdqu	%xmm0, (%r15)
	vpxor	%xmm0, %xmm0, %xmm0
	vmovdqu	%xmm0, (%rax)
	.p2align 4,,10
	.p2align 3
.L269:
	cmpq	%r9, %r10
	je	.L275
.L278:
	movq	-24(%r9), %rdi
	subq	$24, %r9
	testq	%rdi, %rdi
	je	.L269
	movq	16(%r9), %rsi
	movq	%r8, 48(%rsp)
	movq	%rcx, 56(%rsp)
	subq	%rdi, %rsi
	movq	%r10, 64(%rsp)
	movq	%r9, 72(%rsp)
	call	_ZdlPvm@PLT
	movq	72(%rsp), %r9
	movq	64(%rsp), %r10
	movq	56(%rsp), %rcx
	movq	48(%rsp), %r8
	cmpq	%r9, %r10
	jne	.L278
.L275:
	xorl	%esi, %esi
	movq	%r10, %rdi
	movq	%r8, 64(%rsp)
	movq	%rcx, 72(%rsp)
	call	_ZdlPvm@PLT
	movq	72(%rsp), %rcx
	movq	64(%rsp), %r8
	movq	32(%rcx), %r9
	movq	24(%rcx), %r10
	movq	40(%rcx), %rsi
	movq	%r9, %r11
	subq	%r10, %r11
	jmp	.L268
	.p2align 4,,10
	.p2align 3
.L280:
	subq	%r10, %rsi
	movq	%rsi, %rax
	movq	%rsi, 24(%rsp)
	movabsq	$-6148914691236517205, %rsi
	sarq	$3, %rax
	imulq	%rsi, %rax
	movabsq	$384307168202282325, %rsi
	addq	%rax, %rax
	cmpq	%rax, %rsi
	jb	.L360
	movl	$1, %esi
	testq	%rax, %rax
	movq	%r11, 64(%rsp)
	cmove	%rsi, %rax
	movq	%r8, 32(%rsp)
	movq	%rcx, 40(%rsp)
	leaq	(%rax,%rax,2), %rax
	movq	%r9, 16(%rsp)
	leaq	0(,%rax,8), %rdi
	movq	%r10, 48(%rsp)
	leaq	0(,%rax,8), %r13
	movq	%rdx, 72(%rsp)
	call	_Znwm@PLT
.LEHE0:
	movq	64(%rsp), %r11
	movq	72(%rsp), %rdi
	movq	%rax, %r14
	movq	%rax, %r15
	leaq	(%rax,%r11), %rsi
	movq	%r11, 56(%rsp)
	movq	%rsi, 64(%rsp)
.LEHB1:
	call	_Znwm@PLT
.LEHE1:
	movq	64(%rsp), %rsi
	movq	72(%rsp), %rdx
	movq	48(%rsp), %r10
	movq	56(%rsp), %r11
	movq	40(%rsp), %rcx
	movq	32(%rsp), %r8
	movq	%rax, (%rsi)
	addq	%rdx, %rax
	testq	%r10, %r10
	movq	%rax, 16(%rsi)
	movq	%rax, 8(%rsi)
	je	.L286
	testq	%r11, %r11
	movq	16(%rsp), %r9
	je	.L287
	movq	%r11, %rsi
	movabsq	$-6148914691236517205, %rax
	sarq	$3, %rsi
	imulq	%rax, %rsi
	movq	%rsi, %rbx
	movq	%rsi, %r12
	cmpq	$1, %rsi
	je	.L320
	leaq	95(%r10), %rax
	subq	%r14, %rax
	cmpq	$190, %rax
	jbe	.L320
	leaq	-1(%rsi), %rax
	movq	%rsi, %rdi
	movq	%rax, 72(%rsp)
	cmpq	$2, %rax
	jbe	.L321
	shrq	$2, %rbx
	movq	%r10, %rax
	movq	%r14, %rsi
	xorl	%edi, %edi
	vpxor	%xmm0, %xmm0, %xmm0
	.p2align 6
	.p2align 4,,10
	.p2align 3
.L290:
	vmovdqu	32(%rax), %ymm2
	vmovdqu	64(%rax), %ymm1
	incq	%rdi
	vmovdqu	%ymm0, 32(%rax)
	vmovdqu	(%rax), %ymm3
	vmovdqu	%ymm0, 64(%rax)
	addq	$96, %rsi
	addq	$96, %rax
	vmovdqu	%ymm2, -64(%rsi)
	vmovdqu	%ymm3, -96(%rsi)
	vmovdqu	%ymm1, -32(%rsi)
	vmovdqu	%ymm0, -96(%rax)
	cmpq	%rdi, %rbx
	jne	.L290
	leaq	0(,%rbx,4), %rsi
	movq	%rbx, %rax
	movq	%r12, %rbx
	cmpq	%r12, %rsi
	je	.L346
	leaq	(%rax,%rax,2), %rax
	salq	$5, %rax
	leaq	(%r15,%rax), %r12
	addq	%r10, %rax
	cmpq	72(%rsp), %rsi
	je	.L347
	subq	%rsi, %rbx
	movq	%rbx, %rdi
	vzeroupper
.L289:
	leaq	(%rsi,%rsi,2), %rsi
	movq	%rdi, %r14
	movq	%rdi, %rbx
	salq	$3, %rsi
	shrq	%rbx
	leaq	(%r10,%rsi), %rdi
	vmovdqu	32(%rdi), %xmm0
	vmovdqu	16(%rdi), %xmm1
	vmovdqu	(%rdi), %xmm2
	vmovdqu	%xmm0, 32(%r15,%rsi)
	vpxor	%xmm0, %xmm0, %xmm0
	vmovdqu	%xmm2, (%r15,%rsi)
	vmovdqu	%xmm1, 16(%r15,%rsi)
	movq	%r14, %rsi
	andq	$-2, %rsi
	andl	$1, %r14d
	vmovdqu	%xmm0, (%rdi)
	vmovdqu	%xmm0, 16(%rdi)
	vmovdqu	%xmm0, 32(%rdi)
	je	.L287
	addq	%rbx, %rsi
	salq	$4, %rsi
	addq	%rsi, %r12
	addq	%rsi, %rax
.L291:
	movq	16(%rax), %rsi
	vmovdqu	(%rax), %xmm0
	movq	$0, 16(%rax)
	movq	%rsi, 16(%r12)
	vmovdqu	%xmm0, (%r12)
	vpxor	%xmm0, %xmm0, %xmm0
	vmovdqu	%xmm0, (%rax)
.L287:
	cmpq	%r9, %r10
	je	.L293
	.p2align 4,,10
	.p2align 3
.L297:
	movq	-24(%r9), %rdi
	subq	$24, %r9
	testq	%rdi, %rdi
	je	.L294
	movq	16(%r9), %rsi
	movq	%r8, 32(%rsp)
	movq	%rcx, 40(%rsp)
	subq	%rdi, %rsi
	movq	%r11, 48(%rsp)
	movq	%r10, 56(%rsp)
	movq	%rdx, 64(%rsp)
	movq	%r9, 72(%rsp)
	call	_ZdlPvm@PLT
	movq	72(%rsp), %r9
	movq	56(%rsp), %r10
	movq	64(%rsp), %rdx
	movq	48(%rsp), %r11
	cmpq	%r9, %r10
	movq	40(%rsp), %rcx
	movq	32(%rsp), %r8
	jne	.L297
.L296:
	movq	24(%rcx), %r9
.L293:
	movq	24(%rsp), %rsi
	movq	%r9, %rdi
	movq	%r8, 48(%rsp)
	movq	%rcx, 56(%rsp)
	movq	%r11, 64(%rsp)
	movq	%rdx, 72(%rsp)
	call	_ZdlPvm@PLT
	movq	48(%rsp), %r8
	movq	56(%rsp), %rcx
	movq	64(%rsp), %r11
	movq	72(%rsp), %rdx
.L286:
	leaq	24(%r15,%r11), %rax
	leaq	(%r15,%r13), %rsi
	movq	%r15, 24(%rcx)
	movq	%rax, 32(%rcx)
	movq	-24(%rax), %rax
	movq	%rsi, 40(%rcx)
	jmp	.L281
	.p2align 4,,10
	.p2align 3
.L294:
	cmpq	%r9, %r10
	jne	.L297
	jmp	.L296
.L314:
	movq	%rdi, %r10
	movq	%rax, %r9
	jmp	.L268
.L316:
	movq	%r10, %rax
	xorl	%edx, %edx
	vpxor	%xmm1, %xmm1, %xmm1
	.p2align 6
	.p2align 4,,10
	.p2align 3
.L274:
	vmovdqu	(%rax), %xmm0
	movq	16(%rax), %rsi
	incq	%rdx
	addq	$24, %rax
	addq	$24, %rdi
	vmovdqu	%xmm1, -24(%rax)
	vmovdqu	%xmm0, -24(%rdi)
	movq	%rsi, -8(%rdi)
	movq	$0, -8(%rax)
	cmpq	%r11, %rdx
	jb	.L274
	jmp	.L269
.L344:
	vzeroupper
	jmp	.L269
.L320:
	movq	%r10, %rax
	movq	%r15, %rsi
	vpxor	%xmm0, %xmm0, %xmm0
	xorl	%edi, %edi
	.p2align 6
	.p2align 4,,10
	.p2align 3
.L292:
	vmovdqu	(%rax), %xmm1
	movq	16(%rax), %rbx
	incq	%rdi
	addq	$24, %rax
	addq	$24, %rsi
	vmovdqu	%xmm0, -24(%rax)
	vmovdqu	%xmm1, -24(%rsi)
	movq	%rbx, -8(%rsi)
	movq	$0, -8(%rax)
	cmpq	%r12, %rdi
	jb	.L292
	jmp	.L287
.L360:
	movabsq	$768614336404564650, %rdx
	cmpq	%rax, %rdx
	jnb	.L283
	movq	120(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L351
.LEHB2:
	call	_ZSt28__throw_bad_array_new_lengthv@PLT
.L346:
	vzeroupper
	jmp	.L287
.L317:
	movq	%r10, %rax
	movq	%rdi, %r15
	xorl	%edx, %edx
	jmp	.L271
.L345:
	vzeroupper
	jmp	.L273
.L321:
	movq	%r14, %r12
	movq	%r10, %rax
	xorl	%esi, %esi
	jmp	.L289
.L283:
	movq	120(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L351
	call	_ZSt17__throw_bad_allocv@PLT
.LEHE2:
.L347:
	vzeroupper
	jmp	.L291
.L351:
	call	__stack_chk_fail@PLT
.L324:
	movq	%rax, %rbx
	jmp	.L298
	.section	.gcc_except_table,"a",@progbits
.LLSDA41:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE41-.LLSDACSB41
.LLSDACSB41:
	.uleb128 .LEHB0-.LFB41
	.uleb128 .LEHE0-.LEHB0
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB1-.LFB41
	.uleb128 .LEHE1-.LEHB1
	.uleb128 .L324-.LFB41
	.uleb128 0
	.uleb128 .LEHB2-.LFB41
	.uleb128 .LEHE2-.LEHB2
	.uleb128 0
	.uleb128 0
.LLSDACSE41:
	.text
	.cfi_endproc
	.section	.text.unlikely
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gcc_personality_v0
	.cfi_lsda 0x1b,.LLSDAC41
	.type	_ZN10primesieve10MemoryPool9addBucketERPNS_12SievingPrimeE.cold, @function
_ZN10primesieve10MemoryPool9addBucketERPNS_12SievingPrimeE.cold:
.LFSB41:
.L303:
	.cfi_def_cfa 6, 16
	.cfi_offset 3, -56
	.cfi_offset 6, -16
	.cfi_offset 12, -48
	.cfi_offset 13, -40
	.cfi_offset 14, -32
	.cfi_offset 15, -24
	movl	$16, %edi
	call	__cxa_allocate_exception@PLT
	leaq	.LC8(%rip), %rsi
	leaq	80(%rsp), %rdi
	movq	%rax, %r14
.LEHB3:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_.isra.0
.LEHE3:
	leaq	80(%rsp), %rsi
	movq	%r14, %rdi
.LEHB4:
	call	_ZNSt13runtime_errorC2ERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE@PLT
.LEHE4:
.L354:
	leaq	16+_ZTVN10primesieve16primesieve_errorE(%rip), %rbx
	leaq	80(%rsp), %rdi
	movq	%rbx, (%r14)
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv@PLT
	movq	120(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L353
	leaq	_ZN10primesieve16primesieve_errorD1Ev(%rip), %rdx
	leaq	_ZTIN10primesieve16primesieve_errorE(%rip), %rsi
	movq	%r14, %rdi
.LEHB5:
	call	__cxa_throw@PLT
.LEHE5:
.L300:
	movl	$16, %edi
	call	__cxa_allocate_exception@PLT
	leaq	.LC7(%rip), %rsi
	leaq	80(%rsp), %rdi
	movq	%rax, %r14
.LEHB6:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_.isra.0
.LEHE6:
	leaq	80(%rsp), %rsi
	movq	%r14, %rdi
.LEHB7:
	call	_ZNSt13runtime_errorC2ERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE@PLT
.LEHE7:
	jmp	.L354
.L298:
	movq	%r13, %rsi
	movq	%r15, %rdi
	vzeroupper
	call	_ZdlPvm@PLT
	movq	120(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L353
	movq	%rbx, %rdi
.LEHB8:
	call	_Unwind_Resume@PLT
.L323:
.L357:
	movq	%rax, 72(%rsp)
	leaq	80(%rsp), %rdi
	vzeroupper
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv@PLT
	movq	72(%rsp), %rax
	jmp	.L310
.L322:
.L356:
	vzeroupper
.L310:
	movq	%r14, %rdi
	movq	%rax, 72(%rsp)
	call	__cxa_free_exception@PLT
	movq	120(%rsp), %rdx
	subq	%fs:40, %rdx
	jne	.L353
	movq	72(%rsp), %rdi
	call	_Unwind_Resume@PLT
.LEHE8:
.L353:
	call	__stack_chk_fail@PLT
.L326:
	jmp	.L357
.L325:
	jmp	.L356
	.cfi_endproc
.LFE41:
	.section	.gcc_except_table
.LLSDAC41:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSEC41-.LLSDACSBC41
.LLSDACSBC41:
	.uleb128 .LEHB3-.LCOLDB9
	.uleb128 .LEHE3-.LEHB3
	.uleb128 .L325-.LCOLDB9
	.uleb128 0
	.uleb128 .LEHB4-.LCOLDB9
	.uleb128 .LEHE4-.LEHB4
	.uleb128 .L326-.LCOLDB9
	.uleb128 0
	.uleb128 .LEHB5-.LCOLDB9
	.uleb128 .LEHE5-.LEHB5
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB6-.LCOLDB9
	.uleb128 .LEHE6-.LEHB6
	.uleb128 .L322-.LCOLDB9
	.uleb128 0
	.uleb128 .LEHB7-.LCOLDB9
	.uleb128 .LEHE7-.LEHB7
	.uleb128 .L323-.LCOLDB9
	.uleb128 0
	.uleb128 .LEHB8-.LCOLDB9
	.uleb128 .LEHE8-.LEHB8
	.uleb128 0
	.uleb128 0
.LLSDACSEC41:
	.section	.text.unlikely
	.text
	.size	_ZN10primesieve10MemoryPool9addBucketERPNS_12SievingPrimeE, .-_ZN10primesieve10MemoryPool9addBucketERPNS_12SievingPrimeE
	.section	.text.unlikely
	.size	_ZN10primesieve10MemoryPool9addBucketERPNS_12SievingPrimeE.cold, .-_ZN10primesieve10MemoryPool9addBucketERPNS_12SievingPrimeE.cold
.LCOLDE9:
	.text
.LHOTE9:
	.align 2
	.p2align 4
	.type	_ZN10primesieve7EratBig17storeSievingPrimeEmmm, @function
_ZN10primesieve7EratBig17storeSievingPrimeEmmm:
.LFB53:
	.cfi_startproc
	subq	$104, %rsp
	.cfi_def_cfa_offset 112
	movabsq	$-8608480567731124087, %rax
	movq	%rdx, 16(%rsp)
	mulq	%rsi
	movl	$1, %eax
	movq	%rbx, 56(%rsp)
	.cfi_offset 3, -56
	movq	56(%rdi), %rbx
	movq	%r13, 80(%rsp)
	.cfi_offset 13, -32
	movq	24(%rdi), %r13
	shrq	$4, %rdx
	movq	%r12, 72(%rsp)
	movq	%rcx, 24(%rsp)
	.cfi_offset 12, -40
	movq	%rdx, %r12
	movq	48(%rdi), %rcx
	leaq	(%rdx,%rdx,4), %rdx
	shlx	%r13, %rax, %rax
	leaq	9(%rax,%rdx,2), %r9
	movq	32(%rdi), %rax
	movq	%rbx, %rdx
	subq	%rcx, %rdx
	movq	%r15, 96(%rsp)
	shrx	%r13, %r9, %r9
	.cfi_offset 15, -16
	leaq	1(%r9), %r15
	movq	%rax, 8(%rsp)
	movq	%rdx, %rax
	sarq	$3, %rax
	movq	%r14, 88(%rsp)
	.cfi_offset 14, -24
	movq	%rdi, %r14
	cmpq	%r15, %rax
	jnb	.L362
	movq	%rbp, 64(%rsp)
	.cfi_offset 6, -48
	movq	64(%rdi), %rbp
	.p2align 6
	.p2align 4,,10
	.p2align 3
.L369:
	cmpq	%rbp, %rbx
	je	.L363
	movq	$0, (%rbx)
	addq	$8, %rbx
	movq	%rbx, 56(%r14)
.L364:
	movq	%rbx, %rdx
	subq	%rcx, %rdx
	movq	%rdx, %rax
	sarq	$3, %rax
	cmpq	%r15, %rax
	jb	.L369
	movq	64(%rsp), %rbp
	.cfi_restore 6
.L362:
	movq	16(%rsp), %rax
	movq	8(%rsp), %r15
	shrx	%r13, %rax, %r13
	leaq	(%rcx,%r13,8), %rsi
	andq	%rax, %r15
	testw	$8191, (%rsi)
	je	.L379
.L370:
	movl	24(%rsp), %r14d
	movq	(%rsi), %rax
	movq	56(%rsp), %rbx
	movq	80(%rsp), %r13
	sall	$23, %r14d
	leaq	8(%rax), %rdx
	orl	%r15d, %r14d
	movq	%rdx, (%rsi)
	movq	96(%rsp), %r15
	movl	%r14d, (%rax)
	movq	88(%rsp), %r14
	movl	%r12d, 4(%rax)
	movq	72(%rsp), %r12
	addq	$104, %rsp
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L363:
	.cfi_def_cfa_offset 112
	.cfi_offset 6, -48
	subq	%rcx, %rbx
	movq	%rbx, %rbp
	sarq	$3, %rbp
	addq	%rbp, %rbp
	movq	%rbp, %rax
	shrq	$60, %rax
	jne	.L380
	movl	$2, %eax
	movq	%rcx, 40(%rsp)
	cmpq	%rax, %rbp
	movq	%rdx, 32(%rsp)
	cmovb	%rax, %rbp
	salq	$3, %rbp
	movq	%rbp, %rdi
	call	_Znwm@PLT
	movq	32(%rsp), %rdx
	movq	40(%rsp), %rcx
	movq	%rax, %r10
	movq	$0, (%rax,%rdx)
	testq	%rcx, %rcx
	je	.L367
	testq	%rdx, %rdx
	je	.L368
	movq	%rcx, %rsi
	movq	%rax, %rdi
	movq	%rdx, 40(%rsp)
	movq	%rcx, 32(%rsp)
	call	memcpy@PLT
	movq	40(%rsp), %rdx
	movq	32(%rsp), %rcx
	movq	%rax, %r10
.L368:
	movq	%rbx, %rsi
	movq	%rcx, %rdi
	movq	%r10, 40(%rsp)
	movq	%rdx, 32(%rsp)
	call	_ZdlPvm@PLT
	movq	40(%rsp), %r10
	movq	32(%rsp), %rdx
.L367:
	leaq	8(%r10,%rdx), %rbx
	addq	%r10, %rbp
	movq	%r10, 48(%r14)
	movq	%r10, %rcx
	movq	%rbx, 56(%r14)
	movq	%rbp, 64(%r14)
	jmp	.L364
	.p2align 4,,10
	.p2align 3
.L379:
	.cfi_restore 6
	movq	40(%r14), %rdi
	call	_ZN10primesieve10MemoryPool9addBucketERPNS_12SievingPrimeE
	leaq	0(,%r13,8), %rsi
	addq	48(%r14), %rsi
	jmp	.L370
.L380:
	.cfi_offset 6, -48
	shrq	$61, %rbp
	je	.L366
	call	_ZSt28__throw_bad_array_new_lengthv@PLT
.L366:
	call	_ZSt17__throw_bad_allocv@PLT
	.cfi_endproc
.LFE53:
	.size	_ZN10primesieve7EratBig17storeSievingPrimeEmmm, .-_ZN10primesieve7EratBig17storeSievingPrimeEmmm
	.align 2
	.p2align 4
	.type	_ZN10primesieve7EratBig8crossOffEPhPNS_12SievingPrimeES3_, @function
_ZN10primesieve7EratBig8crossOffEPhPNS_12SievingPrimeES3_:
.LFB56:
	.cfi_startproc
	cmpq	%rcx, %rdx
	je	.L388
	pushq	%r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	movq	%rcx, %r15
	pushq	%r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	movq	%rsi, %r14
	pushq	%r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	pushq	%r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	leaq	_ZN12_GLOBAL__N_1L8wheel210E(%rip), %r12
	pushq	%rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	pushq	%rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	movq	%rdx, %rbx
	subq	$56, %rsp
	.cfi_def_cfa_offset 112
	movq	40(%rdi), %rax
	movq	48(%rdi), %r8
	movq	32(%rdi), %rcx
	movl	24(%rdi), %ebp
	movq	%rax, 40(%rsp)
	.p2align 4,,10
	.p2align 3
.L385:
	movl	(%rbx), %esi
	movl	4(%rbx), %edi
	movq	%rcx, %r10
	movl	%esi, %r9d
	shrl	$23, %esi
	movq	%rdi, %r13
	movzbl	(%r12,%rsi,8), %eax
	andl	$8388607, %r9d
	andb	%al, (%r14,%r9)
	movzbl	1(%r12,%rsi,8), %eax
	imulq	%rdi, %rax
	movzbl	2(%r12,%rsi,8), %edi
	addq	%r9, %rdi
	movl	4(%r12,%rsi,8), %r9d
	addq	%rdi, %rax
	andq	%rax, %r10
	shrx	%rbp, %rax, %rax
	leaq	(%r8,%rax,8), %rsi
	movq	(%rsi), %rax
	testl	$8191, %eax
	je	.L391
	sall	$23, %r9d
	leaq	8(%rax), %rdi
	addq	$8, %rbx
	orl	%r10d, %r9d
	movq	%rdi, (%rsi)
	vmovd	%r9d, %xmm1
	vpinsrd	$1, %r13d, %xmm1, %xmm0
	vmovq	%xmm0, (%rax)
	cmpq	%rbx, %r15
	jne	.L385
	addq	$56, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	popq	%rbx
	.cfi_def_cfa_offset 48
	popq	%rbp
	.cfi_def_cfa_offset 40
	popq	%r12
	.cfi_def_cfa_offset 32
	popq	%r13
	.cfi_def_cfa_offset 24
	popq	%r14
	.cfi_def_cfa_offset 16
	popq	%r15
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L391:
	.cfi_restore_state
	movq	40(%rsp), %rdi
	movq	%r8, 32(%rsp)
	addq	$8, %rbx
	movq	%rcx, 16(%rsp)
	movl	%r9d, 12(%rsp)
	movq	%rsi, (%rsp)
	movq	%r10, 24(%rsp)
	call	_ZN10primesieve10MemoryPool9addBucketERPNS_12SievingPrimeE
	movl	12(%rsp), %r9d
	movq	(%rsp), %rsi
	movq	16(%rsp), %rcx
	movq	32(%rsp), %r8
	sall	$23, %r9d
	movq	(%rsi), %rax
	orl	24(%rsp), %r9d
	cmpq	%rbx, %r15
	vmovd	%r9d, %xmm2
	leaq	8(%rax), %rdi
	vpinsrd	$1, %r13d, %xmm2, %xmm0
	movq	%rdi, (%rsi)
	vmovq	%xmm0, (%rax)
	jne	.L385
	addq	$56, %rsp
	.cfi_def_cfa_offset 56
	popq	%rbx
	.cfi_def_cfa_offset 48
	popq	%rbp
	.cfi_def_cfa_offset 40
	popq	%r12
	.cfi_def_cfa_offset 32
	popq	%r13
	.cfi_def_cfa_offset 24
	popq	%r14
	.cfi_def_cfa_offset 16
	popq	%r15
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L388:
	.cfi_restore 3
	.cfi_restore 6
	.cfi_restore 12
	.cfi_restore 13
	.cfi_restore 14
	.cfi_restore 15
	ret
	.cfi_endproc
.LFE56:
	.size	_ZN10primesieve7EratBig8crossOffEPhPNS_12SievingPrimeES3_, .-_ZN10primesieve7EratBig8crossOffEPhPNS_12SievingPrimeES3_
	.align 2
	.p2align 4
	.type	_ZN10primesieve10EratMedium17storeSievingPrimeEmmm, @function
_ZN10primesieve10EratMedium17storeSievingPrimeEmmm:
.LFB57:
	.cfi_startproc
	movabsq	$-8608480567731124087, %rax
	movq	%rdx, %r8
	subq	$40, %rsp
	.cfi_def_cfa_offset 48
	movb	$1, 32(%rdi)
	mulq	%rsi
	shrq	$4, %rdx
	cmpq	%rsi, 24(%rdi)
	jb	.L393
	movq	56(%rdi), %rax
	leaq	56(%rdi), %rsi
	testl	$8191, %eax
	je	.L397
.L395:
	sall	$23, %ecx
	leaq	8(%rax), %rdi
	orl	%r8d, %ecx
	movq	%rdi, (%rsi)
	movl	%ecx, (%rax)
	movl	%edx, 4(%rax)
	addq	$40, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L393:
	.cfi_restore_state
	movq	48(%rdi), %rax
	leaq	48(%rdi), %rsi
	testl	$8191, %eax
	jne	.L395
.L397:
	movq	40(%rdi), %rdi
	movq	%rcx, 24(%rsp)
	movq	%r8, 16(%rsp)
	movq	%rdx, 8(%rsp)
	movq	%rsi, (%rsp)
	call	_ZN10primesieve10MemoryPool9addBucketERPNS_12SievingPrimeE
	movq	(%rsp), %rsi
	movq	24(%rsp), %rcx
	movq	16(%rsp), %r8
	movq	8(%rsp), %rdx
	movq	(%rsi), %rax
	jmp	.L395
	.cfi_endproc
.LFE57:
	.size	_ZN10primesieve10EratMedium17storeSievingPrimeEmmm, .-_ZN10primesieve10EratMedium17storeSievingPrimeEmmm
	.align 2
	.p2align 4
	.type	_ZN10primesieve10EratMedium8crossOffERNS_6VectorImSaImEEE.isra.0, @function
_ZN10primesieve10EratMedium8crossOffERNS_6VectorImSaImEEE.isra.0:
.LFB60:
	.cfi_startproc
	pushq	%r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	subq	%rsi, %rdx
	pushq	%r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	movq	%rdi, %r14
	pushq	%r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	movq	%rdx, %r13
	pushq	%r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	pushq	%rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	pushq	%rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	movq	%rsi, %rbx
	subq	$40, %rsp
	.cfi_def_cfa_offset 96
	movq	56(%rdi), %r15
	testq	%r15, %r15
	je	.L399
	movq	40(%rdi), %rax
	leaq	-1(%r15), %rdx
	movq	%r15, %r12
	andq	$-8192, %rdx
	movq	%r15, (%rdx)
	movq	%rdx, %rbp
	movq	%rax, 16(%rsp)
	movq	$0, 56(%rdi)
	.p2align 4,,10
	.p2align 3
.L407:
	leaq	16(%rbp), %rax
	movq	%rax, 24(%rsp)
	cmpq	%r12, %rax
	je	.L400
	movq	%rax, %r15
	.p2align 4,,10
	.p2align 3
.L406:
	movl	(%r15), %eax
	movl	4(%r15), %esi
	movl	%eax, %ecx
	andl	$8388607, %eax
	shrl	$23, %ecx
	movl	%ecx, %edi
	cmpq	%r13, %rax
	jnb	.L427
	andl	$7, %ecx
	je	.L427
	movq	%rdi, %rdx
	leaq	_ZN12_GLOBAL__N_1L7wheel30E.lto_priv.0(%rip), %r11
	movl	%esi, %r8d
	movl	%ecx, %ecx
	salq	$5, %rdx
	addq	%r11, %rdx
	movzbl	16(%rdx), %r9d
	movzbl	1(%rdx), %r10d
	andb	%r9b, (%rbx,%rax)
	imulq	%r8, %r10
	movzbl	9(%rdx), %r9d
	addq	%rax, %r9
	addq	%r10, %r9
	movzbl	17(%rdx), %r10d
	andb	%r10b, (%rbx,%r9)
	movzbl	2(%rdx), %r10d
	movzbl	10(%rdx), %r9d
	imulq	%r8, %r10
	addq	%rax, %r9
	addq	%r10, %r9
	movzbl	18(%rdx), %r10d
	andb	%r10b, (%rbx,%r9)
	movzbl	3(%rdx), %r10d
	movzbl	11(%rdx), %r9d
	imulq	%r8, %r10
	addq	%rax, %r9
	addq	%r10, %r9
	movzbl	19(%rdx), %r10d
	andb	%r10b, (%rbx,%r9)
	movzbl	4(%rdx), %r10d
	movzbl	12(%rdx), %r9d
	imulq	%r8, %r10
	addq	%rax, %r9
	addq	%r10, %r9
	movzbl	20(%rdx), %r10d
	andb	%r10b, (%rbx,%r9)
	movzbl	5(%rdx), %r10d
	movzbl	13(%rdx), %r9d
	imulq	%r8, %r10
	addq	%rax, %r9
	addq	%r10, %r9
	movzbl	21(%rdx), %r10d
	andb	%r10b, (%rbx,%r9)
	movzbl	6(%rdx), %r10d
	movzbl	14(%rdx), %r9d
	imulq	%r8, %r10
	addq	%rax, %r9
	addq	%r10, %r9
	movzbl	22(%rdx), %r10d
	subq	%rcx, %rdx
	andb	%r10b, (%rbx,%r9)
	movq	%rdx, %r9
	movzbl	8(%rdx), %edx
	imulq	%rdx, %r8
	movzbl	16(%r9), %edx
	addq	%rdx, %rax
	movq	%rdi, %rdx
	addq	%r8, %rax
	subq	%rcx, %rdx
	cmpq	%r13, %rax
	jnb	.L487
.L402:
	movq	%rdi, %rcx
	vmovd	%eax, %xmm0
	andl	$504, %edi
	shrq	$3, %rcx
	leaq	64(%r14,%rdi), %rdx
	vpinsrd	$1, %esi, %xmm0, %xmm0
	movq	64(%r14,%rcx,8), %rcx
	testl	$8191, %ecx
	je	.L488
.L404:
	movq	(%rdx), %rax
	addq	$8, %r15
	leaq	8(%rax), %rcx
	movq	%rcx, (%rdx)
	vmovq	%xmm0, (%rax)
	cmpq	%r15, %r12
	jne	.L406
.L400:
	movq	16(%rsp), %rsi
	vmovq	24(%rsp), %xmm1
	movq	8(%rbp), %rax
	vpinsrq	$1, (%rsi), %xmm1, %xmm0
	vmovdqu	%xmm0, 0(%rbp)
	movq	%rbp, (%rsi)
	testq	%rax, %rax
	je	.L399
	movq	(%rax), %r12
	movq	%rax, %rbp
	jmp	.L407
	.p2align 4,,10
	.p2align 3
.L427:
	movq	%rdi, %rdx
	cmpq	%r13, %rax
	jb	.L402
.L487:
	sall	$23, %edx
	subq	%r13, %rax
	movq	56(%r14), %rcx
	orl	%eax, %edx
	vmovd	%edx, %xmm0
	leaq	56(%r14), %rdx
	vpinsrd	$1, %esi, %xmm0, %xmm0
	testl	$8191, %ecx
	jne	.L404
.L488:
	movq	16(%rsp), %rdi
	movq	%rdx, %rsi
	movq	%rdx, (%rsp)
	addq	$8, %r15
	vmovq	%xmm0, 8(%rsp)
	call	_ZN10primesieve10MemoryPool9addBucketERPNS_12SievingPrimeE
	movq	(%rsp), %rdx
	vmovq	8(%rsp), %xmm0
	movq	(%rdx), %rax
	leaq	8(%rax), %rcx
	movq	%rcx, (%rdx)
	vmovq	%xmm0, (%rax)
	cmpq	%r15, %r12
	jne	.L406
	jmp	.L400
	.p2align 4,,10
	.p2align 3
.L399:
	xorl	%r12d, %r12d
.L422:
	movq	64(%r14,%r12,8), %rax
	testq	%rax, %rax
	jne	.L489
.L408:
	incq	%r12
	cmpq	$7, %r12
	jne	.L422
.L418:
	movq	120(%r14), %rax
	testq	%rax, %rax
	jne	.L490
.L423:
	movq	48(%r14), %rax
	testq	%rax, %rax
	je	.L484
	leaq	-1(%rax), %rbp
	andq	$-8192, %rbp
	movq	%rax, 0(%rbp)
	.p2align 4,,10
	.p2align 3
.L426:
	movq	%rbp, %rdx
	movq	%r13, %rsi
	movq	%rbx, %rdi
	call	_ZN10primesieve10EratMedium8crossOffEPhmRNS_6BucketE
	movq	8(%rbp), %rbp
	testq	%rbp, %rbp
	jne	.L426
.L484:
	addq	$40, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	popq	%rbx
	.cfi_def_cfa_offset 48
	popq	%rbp
	.cfi_def_cfa_offset 40
	popq	%r12
	.cfi_def_cfa_offset 32
	popq	%r13
	.cfi_def_cfa_offset 24
	popq	%r14
	.cfi_def_cfa_offset 16
	popq	%r15
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L489:
	.cfi_restore_state
	leaq	-1(%rax), %rbp
	andq	$-8192, %rbp
	movq	%rax, 0(%rbp)
	cmpq	$1, %r12
	je	.L409
	cmpq	$2, %r12
	je	.L410
	cmpq	$5, %r12
	je	.L411
	cmpq	$6, %r12
	je	.L412
.L491:
	cmpq	$3, %r12
	je	.L414
	cmpq	$4, %r12
	je	.L415
	movq	%rbp, %rdx
	movq	%r13, %rsi
	movq	%rbx, %rdi
	call	_ZN12_GLOBAL__N_1L15crossOffAlignedILm0EEEvPhmRN10primesieve6BucketE.lto_priv.0
	movq	8(%rbp), %rbp
	testq	%rbp, %rbp
	je	.L408
	cmpq	$6, %r12
	jne	.L491
	.p2align 4,,10
	.p2align 3
.L412:
	movq	%rbp, %rdx
	movq	%r13, %rsi
	movq	%rbx, %rdi
	call	_ZN12_GLOBAL__N_1L15crossOffAlignedILm6EEEvPhmRN10primesieve6BucketE.lto_priv.0
	movq	8(%rbp), %rbp
	testq	%rbp, %rbp
	jne	.L412
	jmp	.L418
	.p2align 4,,10
	.p2align 3
.L409:
	movq	%rbp, %rdx
	movq	%r13, %rsi
	movq	%rbx, %rdi
	call	_ZN12_GLOBAL__N_1L15crossOffAlignedILm1EEEvPhmRN10primesieve6BucketE.lto_priv.0
	movq	8(%rbp), %rbp
	testq	%rbp, %rbp
	jne	.L409
.L420:
	incq	%r12
	jmp	.L422
	.p2align 4,,10
	.p2align 3
.L410:
	movq	%rbp, %rdx
	movq	%r13, %rsi
	movq	%rbx, %rdi
	call	_ZN12_GLOBAL__N_1L15crossOffAlignedILm2EEEvPhmRN10primesieve6BucketE.lto_priv.0
	movq	8(%rbp), %rbp
	testq	%rbp, %rbp
	jne	.L410
	jmp	.L420
	.p2align 4,,10
	.p2align 3
.L411:
	movq	%rbp, %rdx
	movq	%r13, %rsi
	movq	%rbx, %rdi
	call	_ZN12_GLOBAL__N_1L15crossOffAlignedILm5EEEvPhmRN10primesieve6BucketE.lto_priv.0
	movq	8(%rbp), %rbp
	testq	%rbp, %rbp
	jne	.L411
	movl	$6, %r12d
	jmp	.L422
	.p2align 4,,10
	.p2align 3
.L415:
	movq	%rbp, %rdx
	movq	%r13, %rsi
	movq	%rbx, %rdi
	call	_ZN12_GLOBAL__N_1L15crossOffAlignedILm4EEEvPhmRN10primesieve6BucketE.lto_priv.0
	movq	8(%rbp), %rbp
	testq	%rbp, %rbp
	jne	.L415
	jmp	.L420
	.p2align 4,,10
	.p2align 3
.L414:
	movq	%rbp, %rdx
	movq	%r13, %rsi
	movq	%rbx, %rdi
	call	_ZN12_GLOBAL__N_1L15crossOffAlignedILm3EEEvPhmRN10primesieve6BucketE.lto_priv.0
	movq	8(%rbp), %rbp
	testq	%rbp, %rbp
	jne	.L414
	jmp	.L420
	.p2align 4,,10
	.p2align 3
.L490:
	leaq	-1(%rax), %rbp
	andq	$-8192, %rbp
	movq	%rax, 0(%rbp)
.L424:
	movq	%rbp, %rdx
	movq	%r13, %rsi
	movq	%rbx, %rdi
	call	_ZN12_GLOBAL__N_1L15crossOffAlignedILm7EEEvPhmRN10primesieve6BucketE.lto_priv.0
	movq	8(%rbp), %rbp
	testq	%rbp, %rbp
	jne	.L424
	jmp	.L423
	.cfi_endproc
.LFE60:
	.size	_ZN10primesieve10EratMedium8crossOffERNS_6VectorImSaImEEE.isra.0, .-_ZN10primesieve10EratMedium8crossOffERNS_6VectorImSaImEEE.isra.0
	.align 2
	.p2align 4
	.type	_ZN10primesieve9EratSmall17storeSievingPrimeEmmm, @function
_ZN10primesieve9EratSmall17storeSievingPrimeEmmm:
.LFB63:
	.cfi_startproc
	movabsq	$-8608480567731124087, %rax
	subq	$40, %rsp
	.cfi_def_cfa_offset 48
	movq	%rdx, %r9
	movb	$1, 32(%rdi)
	mulq	%rsi
	movq	48(%rdi), %rax
	movq	%rdi, %r8
	shrq	$4, %rdx
	testl	$8191, %eax
	je	.L495
.L493:
	sall	$23, %ecx
	leaq	8(%rax), %rsi
	orl	%r9d, %ecx
	movq	%rsi, 48(%r8)
	movl	%ecx, (%rax)
	movl	%edx, 4(%rax)
	addq	$40, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L495:
	.cfi_restore_state
	leaq	48(%rdi), %rsi
	movq	40(%rdi), %rdi
	movq	%rcx, 24(%rsp)
	movq	%r9, 16(%rsp)
	movq	%rdx, 8(%rsp)
	movq	%r8, (%rsp)
	call	_ZN10primesieve10MemoryPool9addBucketERPNS_12SievingPrimeE
	movq	(%rsp), %r8
	movq	24(%rsp), %rcx
	movq	16(%rsp), %r9
	movq	8(%rsp), %rdx
	movq	48(%r8), %rax
	jmp	.L493
	.cfi_endproc
.LFE63:
	.size	_ZN10primesieve9EratSmall17storeSievingPrimeEmmm, .-_ZN10primesieve9EratSmall17storeSievingPrimeEmmm
	.align 2
	.p2align 4
	.type	_ZN10primesieve9EratSmall8crossOffERNS_6VectorImSaImEEE.isra.0, @function
_ZN10primesieve9EratSmall8crossOffERNS_6VectorImSaImEEE.isra.0:
.LFB66:
	.cfi_startproc
	pushq	%r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	subq	%rsi, %rdx
	pushq	%r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	movq	%rdi, %r14
	pushq	%r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	movq	%rdx, %r13
	pushq	%r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	pushq	%rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	pushq	%rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	movq	%rsi, %rbx
	subq	$40, %rsp
	.cfi_def_cfa_offset 96
	movq	48(%rdi), %r15
	testq	%r15, %r15
	je	.L497
	movq	40(%rdi), %rax
	leaq	-1(%r15), %rdx
	movq	%r15, %r12
	andq	$-8192, %rdx
	movq	%r15, (%rdx)
	movq	%rdx, %rbp
	movq	%rax, 16(%rsp)
	movq	$0, 48(%rdi)
	.p2align 4,,10
	.p2align 3
.L505:
	leaq	16(%rbp), %rax
	movq	%rax, 24(%rsp)
	cmpq	%r12, %rax
	je	.L498
	movq	%rax, %r15
	.p2align 4,,10
	.p2align 3
.L504:
	movl	(%r15), %eax
	movl	4(%r15), %esi
	movl	%eax, %ecx
	andl	$8388607, %eax
	shrl	$23, %ecx
	movl	%ecx, %edi
	cmpq	%r13, %rax
	jnb	.L525
	andl	$7, %ecx
	je	.L525
	movq	%rdi, %rdx
	leaq	_ZN12_GLOBAL__N_1L7wheel30E.lto_priv.1(%rip), %r11
	movl	%esi, %r8d
	movl	%ecx, %ecx
	salq	$5, %rdx
	addq	%r11, %rdx
	movzbl	16(%rdx), %r9d
	movzbl	1(%rdx), %r10d
	andb	%r9b, (%rbx,%rax)
	imulq	%r8, %r10
	movzbl	9(%rdx), %r9d
	addq	%rax, %r9
	addq	%r10, %r9
	movzbl	17(%rdx), %r10d
	andb	%r10b, (%rbx,%r9)
	movzbl	2(%rdx), %r10d
	movzbl	10(%rdx), %r9d
	imulq	%r8, %r10
	addq	%rax, %r9
	addq	%r10, %r9
	movzbl	18(%rdx), %r10d
	andb	%r10b, (%rbx,%r9)
	movzbl	3(%rdx), %r10d
	movzbl	11(%rdx), %r9d
	imulq	%r8, %r10
	addq	%rax, %r9
	addq	%r10, %r9
	movzbl	19(%rdx), %r10d
	andb	%r10b, (%rbx,%r9)
	movzbl	4(%rdx), %r10d
	movzbl	12(%rdx), %r9d
	imulq	%r8, %r10
	addq	%rax, %r9
	addq	%r10, %r9
	movzbl	20(%rdx), %r10d
	andb	%r10b, (%rbx,%r9)
	movzbl	5(%rdx), %r10d
	movzbl	13(%rdx), %r9d
	imulq	%r8, %r10
	addq	%rax, %r9
	addq	%r10, %r9
	movzbl	21(%rdx), %r10d
	andb	%r10b, (%rbx,%r9)
	movzbl	6(%rdx), %r10d
	movzbl	14(%rdx), %r9d
	imulq	%r8, %r10
	addq	%rax, %r9
	addq	%r10, %r9
	movzbl	22(%rdx), %r10d
	subq	%rcx, %rdx
	andb	%r10b, (%rbx,%r9)
	movq	%rdx, %r9
	movzbl	8(%rdx), %edx
	imulq	%rdx, %r8
	movzbl	16(%r9), %edx
	addq	%rdx, %rax
	movq	%rdi, %rdx
	addq	%r8, %rax
	subq	%rcx, %rdx
	cmpq	%r13, %rax
	jnb	.L584
.L500:
	movq	%rdi, %rcx
	vmovd	%eax, %xmm0
	andl	$504, %edi
	shrq	$3, %rcx
	leaq	56(%r14,%rdi), %rdx
	vpinsrd	$1, %esi, %xmm0, %xmm0
	movq	56(%r14,%rcx,8), %rcx
	testl	$8191, %ecx
	je	.L585
.L502:
	movq	(%rdx), %rax
	addq	$8, %r15
	leaq	8(%rax), %rcx
	movq	%rcx, (%rdx)
	vmovq	%xmm0, (%rax)
	cmpq	%r15, %r12
	jne	.L504
.L498:
	movq	16(%rsp), %rsi
	vmovq	24(%rsp), %xmm1
	movq	8(%rbp), %rax
	vpinsrq	$1, (%rsi), %xmm1, %xmm0
	vmovdqu	%xmm0, 0(%rbp)
	movq	%rbp, (%rsi)
	testq	%rax, %rax
	je	.L497
	movq	(%rax), %r12
	movq	%rax, %rbp
	jmp	.L505
	.p2align 4,,10
	.p2align 3
.L525:
	movq	%rdi, %rdx
	cmpq	%r13, %rax
	jb	.L500
.L584:
	sall	$23, %edx
	subq	%r13, %rax
	movq	48(%r14), %rcx
	orl	%eax, %edx
	vmovd	%edx, %xmm0
	leaq	48(%r14), %rdx
	vpinsrd	$1, %esi, %xmm0, %xmm0
	testl	$8191, %ecx
	jne	.L502
.L585:
	movq	16(%rsp), %rdi
	movq	%rdx, %rsi
	movq	%rdx, (%rsp)
	addq	$8, %r15
	vmovq	%xmm0, 8(%rsp)
	call	_ZN10primesieve10MemoryPool9addBucketERPNS_12SievingPrimeE
	movq	(%rsp), %rdx
	vmovq	8(%rsp), %xmm0
	movq	(%rdx), %rax
	leaq	8(%rax), %rcx
	movq	%rcx, (%rdx)
	vmovq	%xmm0, (%rax)
	cmpq	%r15, %r12
	jne	.L504
	jmp	.L498
.L497:
	testq	%r13, %r13
	je	.L581
	movq	%rbx, (%rsp)
	movq	24(%r14), %rax
	xorl	%r15d, %r15d
	jmp	.L524
	.p2align 4,,10
	.p2align 3
.L507:
	incq	%rbx
	cmpq	$7, %rbx
	jne	.L521
.L517:
	movq	112(%r14), %rax
	testq	%rax, %rax
	jne	.L586
	movq	24(%r14), %rax
	addq	%rax, %r15
	cmpq	%r13, %r15
	jnb	.L581
.L524:
	movq	%r13, %rdx
	movq	(%rsp), %rsi
	subq	%r15, %rdx
	cmpq	%rax, %rdx
	leaq	(%rsi,%r15), %rdi
	cmovbe	%rdx, %rax
	xorl	%ebx, %ebx
	movq	%rax, %r12
.L521:
	movq	56(%r14,%rbx,8), %rdx
	testq	%rdx, %rdx
	je	.L507
	leaq	-1(%rdx), %rbp
	andq	$-8192, %rbp
	movq	%rdx, 0(%rbp)
	cmpq	$1, %rbx
	je	.L508
	cmpq	$2, %rbx
	je	.L509
	cmpq	$5, %rbx
	je	.L510
	cmpq	$6, %rbx
	je	.L511
.L587:
	cmpq	$3, %rbx
	je	.L513
	cmpq	$4, %rbx
	je	.L514
	movq	%rbp, %rdx
	movq	%r12, %rsi
	call	_ZN12_GLOBAL__N_1L15crossOffAlignedILm0EEEvPhmRN10primesieve6BucketE.lto_priv.1
	movq	8(%rbp), %rbp
	testq	%rbp, %rbp
	je	.L507
	cmpq	$6, %rbx
	jne	.L587
	.p2align 4,,10
	.p2align 3
.L511:
	movq	%rbp, %rdx
	movq	%r12, %rsi
	call	_ZN12_GLOBAL__N_1L15crossOffAlignedILm6EEEvPhmRN10primesieve6BucketE.lto_priv.1
	movq	8(%rbp), %rbp
	testq	%rbp, %rbp
	jne	.L511
	jmp	.L517
	.p2align 4,,10
	.p2align 3
.L508:
	movq	%rbp, %rdx
	movq	%r12, %rsi
	call	_ZN12_GLOBAL__N_1L15crossOffAlignedILm1EEEvPhmRN10primesieve6BucketE.lto_priv.1
	movq	8(%rbp), %rbp
	testq	%rbp, %rbp
	jne	.L508
.L519:
	incq	%rbx
	jmp	.L521
	.p2align 4,,10
	.p2align 3
.L509:
	movq	%rbp, %rdx
	movq	%r12, %rsi
	call	_ZN12_GLOBAL__N_1L15crossOffAlignedILm2EEEvPhmRN10primesieve6BucketE.lto_priv.1
	movq	8(%rbp), %rbp
	testq	%rbp, %rbp
	jne	.L509
	jmp	.L519
	.p2align 4,,10
	.p2align 3
.L514:
	movq	%rbp, %rdx
	movq	%r12, %rsi
	call	_ZN12_GLOBAL__N_1L15crossOffAlignedILm4EEEvPhmRN10primesieve6BucketE.lto_priv.1
	movq	8(%rbp), %rbp
	testq	%rbp, %rbp
	jne	.L514
	jmp	.L519
	.p2align 4,,10
	.p2align 3
.L510:
	movq	%rbp, %rdx
	movq	%r12, %rsi
	call	_ZN12_GLOBAL__N_1L15crossOffAlignedILm5EEEvPhmRN10primesieve6BucketE.lto_priv.1
	movq	8(%rbp), %rbp
	testq	%rbp, %rbp
	jne	.L510
	movl	$6, %ebx
	jmp	.L521
	.p2align 4,,10
	.p2align 3
.L513:
	movq	%rbp, %rdx
	movq	%r12, %rsi
	call	_ZN12_GLOBAL__N_1L15crossOffAlignedILm3EEEvPhmRN10primesieve6BucketE.lto_priv.1
	movq	8(%rbp), %rbp
	testq	%rbp, %rbp
	jne	.L513
	jmp	.L519
	.p2align 4,,10
	.p2align 3
.L586:
	leaq	-1(%rax), %rbp
	andq	$-8192, %rbp
	movq	%rax, 0(%rbp)
.L523:
	movq	%rbp, %rdx
	movq	%r12, %rsi
	call	_ZN12_GLOBAL__N_1L15crossOffAlignedILm7EEEvPhmRN10primesieve6BucketE.lto_priv.1
	movq	8(%rbp), %rbp
	testq	%rbp, %rbp
	jne	.L523
	movq	24(%r14), %rax
	addq	%rax, %r15
	cmpq	%r13, %r15
	jb	.L524
.L581:
	addq	$40, %rsp
	.cfi_def_cfa_offset 56
	popq	%rbx
	.cfi_def_cfa_offset 48
	popq	%rbp
	.cfi_def_cfa_offset 40
	popq	%r12
	.cfi_def_cfa_offset 32
	popq	%r13
	.cfi_def_cfa_offset 24
	popq	%r14
	.cfi_def_cfa_offset 16
	popq	%r15
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE66:
	.size	_ZN10primesieve9EratSmall8crossOffERNS_6VectorImSaImEEE.isra.0, .-_ZN10primesieve9EratSmall8crossOffERNS_6VectorImSaImEEE.isra.0
	.align 2
	.p2align 4
	.type	_ZN10primesieve4Erat14initAlgorithmsEmRNS_10MemoryPoolE, @function
_ZN10primesieve4Erat14initAlgorithmsEmRNS_10MemoryPoolE:
.LFB68:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsi, %rcx
	vxorps	%xmm0, %xmm0, %xmm0
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	pushq	%r15
	pushq	%r14
	pushq	%r13
	.cfi_offset 15, -24
	.cfi_offset 14, -32
	.cfi_offset 13, -40
	movq	%rdi, %r13
	pushq	%r12
	pushq	%rbx
	andq	$-32, %rsp
	subq	$64, %rsp
	.cfi_offset 12, -48
	.cfi_offset 3, -56
	movq	8(%rdi), %rsi
	movq	%rdx, 56(%rsp)
	testq	%rsi, %rsi
	js	.L589
	vcvtsi2sdq	%rsi, %xmm0, %xmm1
.L590:
	vsqrtsd	%xmm1, %xmm1, %xmm1
	vmovsd	.LC10(%rip), %xmm2
	vcomisd	%xmm2, %xmm1
	jnb	.L591
	vcvttsd2siq	%xmm1, %rbx
.L592:
	movl	$4294967295, %eax
	cmpq	%rax, %rbx
	cmova	%rax, %rbx
	movq	%rbx, %rax
	imulq	%rbx, %rax
	cmpq	%rax, %rsi
	jb	.L594
	movq	%rsi, %rdx
	leaq	(%rbx,%rbx), %rdi
	subq	%rax, %rdx
	cmpq	%rdx, %rdi
	jb	.L596
.L595:
	movq	16+_ZN10primesieve7cpuInfoE(%rip), %rax
	movl	$8388608, %edx
	movl	$32768, %r14d
	cmpq	%rdx, %rax
	leaq	-4096(%rax), %rdi
	cmova	%rdx, %rax
	movl	$16384, %edx
	cmpq	%rdx, %rax
	cmovb	%rdx, %rax
	addq	$7, %rax
	andq	$-8, %rax
	cmpq	$1073737728, %rdi
	cmovbe	%rax, %r14
	addq	$7, %rcx
	andq	$-8, %rcx
	cmpq	%r14, %rcx
	movq	%r14, %r12
	cmovbe	%rcx, %r12
	testq	%rbx, %rbx
	js	.L598
	vcvtsi2sdq	%rbx, %xmm0, %xmm1
.L599:
	vaddsd	%xmm1, %xmm1, %xmm1
	vcomisd	%xmm2, %xmm1
	jnb	.L600
	vcvttsd2siq	%xmm1, %rdi
.L601:
	cmpq	%rdi, %r12
	jnb	.L602
	movq	%rdi, %rax
	xorl	%edx, %edx
	divq	%r12
	subq	%rdx, %rdi
.L602:
	cmpq	%rdi, %rcx
	movl	$8388608, %eax
	vmovsd	.LC11(%rip), %xmm3
	cmova	%rdi, %rcx
	cmpq	%r12, %rdi
	cmovnb	%rcx, %r12
	cmpq	%rax, %r12
	cmova	%rax, %r12
	movl	$16384, %eax
	cmpq	%rax, %r12
	cmovb	%rax, %r12
	vcvtsi2sdq	%r12, %xmm0, %xmm1
	vmulsd	%xmm3, %xmm1, %xmm1
	vcomisd	%xmm2, %xmm1
	jnb	.L604
	vcvttsd2siq	%xmm1, %r8
.L605:
	cmpq	%rbx, %r8
	jb	.L606
	cmpq	%r14, %r12
	movq	%r14, %rax
	cmovbe	%r12, %rax
.L607:
	vcvtsi2sdq	%rax, %xmm0, %xmm0
	vcomisd	%xmm2, %xmm0
	jnb	.L610
	vcvttsd2siq	%xmm0, %rax
.L611:
	cmpq	%r12, %rax
	movq	0(%r13), %r9
	movq	%r8, %rcx
	cmova	%r12, %rax
	cmpq	%r8, %rbx
	leaq	-7(%r9), %rdi
	cmovbe	%rbx, %rcx
	movq	%rax, %r10
	movabsq	$-8608480567731124087, %rax
	mulq	%rdi
	movq	%r9, %rax
	movq	%rcx, 64(%r13)
	shrq	$4, %rdx
	imulq	$30, %rdx, %rdx
	subq	%rdx, %rdi
	imulq	$30, %r12, %rdx
	addq	$7, %rdi
	subq	%rdi, %rax
	addq	$6, %rdx
	movq	%rax, 16(%r13)
	movq	%rdx, %r11
	notq	%r11
	cmpq	%r11, %rax
	jb	.L649
	movq	%rsi, %rax
	movl	$1, %r11d
.L612:
	cmpq	%r10, %rbx
	movq	%rax, 24(%r13)
	movq	%r12, %r15
	movq	%r10, %rax
	cmovbe	%rbx, %rax
	shrq	%r15
	movabsq	$-8608480567731124087, %r10
	cmpq	%rcx, %r15
	cmova	%rcx, %r15
	movq	%rax, 56(%r13)
	cmpq	%r15, %rax
	cmovb	%r15, %rax
	imulq	$28, %rax, %rdx
	leaq	29(%rdx), %rax
	mulq	%r10
	shrq	$4, %rdx
	leaq	7(%rdx), %rcx
	shrq	$3, %rcx
	salq	$3, %rcx
	movq	%rcx, 72(%r13)
	cmpq	%rbx, %r8
	jb	.L613
	testb	%r11b, %r11b
	jne	.L650
.L613:
	movq	32(%r13), %r8
	movq	48(%r13), %r9
	addq	%r12, %rcx
	movq	40(%r13), %rdx
	shrq	$3, %rcx
	subq	%r8, %r9
	movq	%r9, %rax
	subq	%r8, %rdx
	sarq	$3, %rax
	cmpq	%rcx, %rax
	jb	.L651
.L614:
	movq	%rdx, %rax
	shrq	$3, %r12
	sarq	$3, %rax
	cmpq	%r12, %rax
	jb	.L652
	cmpq	%rax, %r12
	jnb	.L619
.L647:
	leaq	(%r8,%r12,8), %rax
	movq	%rax, 40(%r13)
.L619:
	movq	56(%r13), %rdx
	cmpq	$163, %rbx
	ja	.L653
.L620:
	movq	64(%r13), %rax
	cmpq	%rbx, %rdx
	jb	.L654
.L621:
	cmpq	%rbx, %rax
	jb	.L655
.L645:
	leaq	-40(%rbp), %rsp
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	.cfi_remember_state
	.cfi_def_cfa 7, 8
	ret
	.p2align 5
	.p2align 4,,10
	.p2align 3
.L594:
	.cfi_restore_state
	decq	%rbx
	movq	%rbx, %rax
	imulq	%rbx, %rax
	cmpq	%rax, %rsi
	jnb	.L595
	decq	%rbx
	movq	%rbx, %rax
	imulq	%rbx, %rax
	cmpq	%rax, %rsi
	jb	.L594
	jmp	.L595
	.p2align 5
	.p2align 4,,10
	.p2align 3
.L596:
	incq	%rbx
	movq	%rsi, %rax
	movq	%rbx, %rdx
	imulq	%rbx, %rdx
	subq	%rdx, %rax
	leaq	(%rbx,%rbx), %rdx
	cmpq	%rax, %rdx
	jb	.L596
	jmp	.L595
	.p2align 4,,10
	.p2align 3
.L610:
	vsubsd	%xmm2, %xmm0, %xmm0
	vcvttsd2siq	%xmm0, %rax
	btcq	$63, %rax
	jmp	.L611
	.p2align 4,,10
	.p2align 3
.L606:
	movl	$1, %eax
	lzcntq	%r12, %r12
	notl	%r12d
	shlx	%r12, %rax, %r12
	vcvtsi2sdq	%r12, %xmm0, %xmm1
	vmulsd	%xmm3, %xmm1, %xmm1
	cmpq	%r14, %r12
	movq	%r14, %rax
	cmovbe	%r12, %rax
	vcomisd	%xmm2, %xmm1
	jb	.L656
	vsubsd	%xmm2, %xmm1, %xmm1
	vcvttsd2siq	%xmm1, %r8
	btcq	$63, %r8
	jmp	.L607
	.p2align 4,,10
	.p2align 3
.L604:
	vsubsd	%xmm2, %xmm1, %xmm1
	vcvttsd2siq	%xmm1, %r8
	btcq	$63, %r8
	jmp	.L605
	.p2align 4,,10
	.p2align 3
.L600:
	vsubsd	%xmm2, %xmm1, %xmm1
	vcvttsd2siq	%xmm1, %rdi
	btcq	$63, %rdi
	jmp	.L601
	.p2align 4,,10
	.p2align 3
.L591:
	vsubsd	%xmm2, %xmm1, %xmm1
	vcvttsd2siq	%xmm1, %rbx
	btcq	$63, %rbx
	jmp	.L592
	.p2align 4,,10
	.p2align 3
.L652:
	movq	48(%r13), %rcx
	subq	%r8, %rcx
	movq	%rcx, %rax
	sarq	$3, %rax
	cmpq	%r12, %rax
	jnb	.L647
	movl	$2, %esi
	addq	%rax, %rax
	movq	%rdx, 32(%rsp)
	cmpq	%rsi, %r12
	movq	%r8, 40(%rsp)
	cmovnb	%r12, %rsi
	movq	%rcx, 24(%rsp)
	cmpq	%rsi, %rax
	cmovb	%rsi, %rax
	leaq	0(,%rax,8), %rsi
	movq	%rsi, %rdi
	movq	%rsi, 48(%rsp)
	call	_Znwm@PLT
	movq	32(%rsp), %rdx
	movq	48(%rsp), %rsi
	movq	40(%rsp), %r8
	movq	%rax, 32(%r13)
	leaq	(%rax,%rdx), %rdi
	addq	%rax, %rsi
	movq	%rdi, 40(%r13)
	movq	%rsi, 48(%r13)
	testq	%r8, %r8
	je	.L629
	testq	%rdx, %rdx
	movq	24(%rsp), %rcx
	je	.L618
	movq	%r8, %rsi
	movq	%rax, %rdi
	movq	%rcx, 40(%rsp)
	movq	%r8, 48(%rsp)
	call	memcpy@PLT
	movq	40(%rsp), %rcx
	movq	48(%rsp), %r8
.L618:
	movq	%r8, %rdi
	movq	%rcx, %rsi
	call	_ZdlPvm@PLT
	movq	32(%r13), %r8
	jmp	.L647
	.p2align 4,,10
	.p2align 3
.L650:
	subq	$7, %rsi
	movq	%rsi, %rax
	subq	%r9, %rax
	addq	%rax, %rdi
	movq	%rsi, %rax
	mulq	%r10
	shrq	$4, %rdx
	imulq	$30, %rdx, %rdx
	subq	%rdx, %rsi
	subq	%rsi, %rdi
	movq	%rdi, %rax
	mulq	%r10
	shrq	$7, %rdx
	leaq	8(,%rdx,8), %r12
	jmp	.L613
	.p2align 4,,10
	.p2align 3
.L656:
	vcvttsd2siq	%xmm1, %r8
	jmp	.L607
	.p2align 4,,10
	.p2align 3
.L649:
	addq	%rdx, %rax
	cmpq	%rsi, %rax
	setnb	%r11b
	cmpq	%rax, %rsi
	cmovbe	%rsi, %rax
	jmp	.L612
	.p2align 4,,10
	.p2align 3
.L598:
	movq	%rbx, %rax
	movq	%rbx, %rdx
	shrq	%rax
	andl	$1, %edx
	orq	%rdx, %rax
	vcvtsi2sdq	%rax, %xmm0, %xmm1
	vaddsd	%xmm1, %xmm1, %xmm1
	jmp	.L599
	.p2align 4,,10
	.p2align 3
.L589:
	movq	%rsi, %rax
	movq	%rsi, %rdx
	shrq	%rax
	andl	$1, %edx
	orq	%rdx, %rax
	vcvtsi2sdq	%rax, %xmm0, %xmm1
	vaddsd	%xmm1, %xmm1, %xmm1
	jmp	.L590
	.p2align 4,,10
	.p2align 3
.L651:
	movl	$2, %esi
	addq	%rax, %rax
	movq	%rdx, 32(%rsp)
	cmpq	%rsi, %rax
	movq	%r8, 40(%rsp)
	cmovb	%rsi, %rax
	movq	%r9, 24(%rsp)
	cmpq	%rcx, %rax
	cmovb	%rcx, %rax
	leaq	0(,%rax,8), %rcx
	movq	%rcx, %rdi
	movq	%rcx, 48(%rsp)
	call	_Znwm@PLT
	movq	32(%rsp), %rdx
	movq	48(%rsp), %rcx
	movq	40(%rsp), %r8
	movq	%rax, 32(%r13)
	leaq	(%rax,%rdx), %rsi
	addq	%rax, %rcx
	movq	%rsi, 40(%r13)
	movq	%rcx, 48(%r13)
	testq	%r8, %r8
	je	.L628
	testq	%rdx, %rdx
	movq	24(%rsp), %r9
	jle	.L615
	movq	%r8, %rsi
	movq	%rax, %rdi
	movq	%r9, 40(%rsp)
	movq	%r8, 48(%rsp)
	call	memcpy@PLT
	movq	40(%rsp), %r9
	movq	48(%rsp), %r8
.L615:
	movq	%r8, %rdi
	movq	%r9, %rsi
	call	_ZdlPvm@PLT
	movq	32(%r13), %r8
	movq	40(%r13), %rdx
	subq	%r8, %rdx
	jmp	.L614
	.p2align 4,,10
	.p2align 3
.L655:
	movq	40(%r13), %rax
	movl	$1, %edx
	movl	$63, %esi
	movq	256(%r13), %r14
	movq	272(%r13), %r12
	vmovq	8(%r13), %xmm0
	subq	32(%r13), %rax
	cmovne	%rax, %rdx
	leaq	-1(%rax), %rcx
	movq	56(%rsp), %rax
	subq	%r14, %r12
	vpinsrq	$1, %rbx, %xmm0, %xmm0
	movq	%rax, 248(%r13)
	movabsq	$-8608480567731124087, %rax
	lzcntq	%rdx, %rdx
	subq	%rdx, %rsi
	mulq	%rbx
	vmovq	%rsi, %xmm4
	vpinsrq	$1, %rcx, %xmm4, %xmm1
	vinserti128	$0x1, %xmm1, %ymm0, %ymm0
	shrq	$4, %rdx
	vmovdqu	%ymm0, 216(%r13)
	leaq	5(%rdx,%rdx,4), %rax
	leaq	(%rcx,%rax,2), %rdx
	movq	%r12, %rax
	shrx	%rsi, %rdx, %rdx
	sarq	$3, %rax
	incq	%rdx
	cmpq	%rdx, %rax
	jb	.L657
	vzeroupper
	leaq	-40(%rbp), %rsp
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	.cfi_remember_state
	.cfi_def_cfa 7, 8
	ret
	.p2align 4,,10
	.p2align 3
.L654:
	.cfi_restore_state
	vmovq	8(%r13), %xmm0
	movq	56(%rsp), %rdi
	movq	%r15, 304(%r13)
	vpinsrq	$1, %rax, %xmm0, %xmm0
	movq	%rdi, 320(%r13)
	vmovdqu	%xmm0, 288(%r13)
	jmp	.L621
	.p2align 4,,10
	.p2align 3
.L653:
	vmovq	8(%r13), %xmm0
	movq	56(%rsp), %rax
	movq	%r14, 112(%r13)
	vpinsrq	$1, %rdx, %xmm0, %xmm0
	movq	%rax, 128(%r13)
	vmovdqu	%xmm0, 96(%r13)
	jmp	.L620
	.p2align 4,,10
	.p2align 3
.L657:
	addq	%rax, %rax
	movl	$2, %ecx
	cmpq	%rcx, %rax
	cmovb	%rcx, %rax
	cmpq	%rdx, %rax
	cmovb	%rdx, %rax
	movq	%rax, %rdi
	shrq	$60, %rdi
	jne	.L658
	movq	264(%r13), %r15
	leaq	0(,%rax,8), %rbx
	movq	%rbx, %rdi
	subq	%r14, %r15
	vzeroupper
	call	_Znwm@PLT
	movq	%rax, %rdi
	movq	%rax, 256(%r13)
	leaq	(%rax,%r15), %rax
	movq	%rax, 264(%r13)
	leaq	(%rdi,%rbx), %rax
	movq	%rax, 272(%r13)
	testq	%r14, %r14
	je	.L645
	testq	%r15, %r15
	jle	.L625
	movq	%r15, %rdx
	movq	%r14, %rsi
	call	memcpy@PLT
.L625:
	leaq	-40(%rbp), %rsp
	movq	%r12, %rsi
	movq	%r14, %rdi
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	.cfi_remember_state
	.cfi_def_cfa 7, 8
	jmp	_ZdlPvm@PLT
	.p2align 4,,10
	.p2align 3
.L628:
	.cfi_restore_state
	movq	%rax, %r8
	jmp	.L614
	.p2align 4,,10
	.p2align 3
.L629:
	movq	%rax, %r8
	jmp	.L647
.L658:
	shrq	$61, %rax
	je	.L624
	vzeroupper
	call	_ZSt28__throw_bad_array_new_lengthv@PLT
.L624:
	vzeroupper
	call	_ZSt17__throw_bad_allocv@PLT
	.cfi_endproc
.LFE68:
	.size	_ZN10primesieve4Erat14initAlgorithmsEmRNS_10MemoryPoolE, .-_ZN10primesieve4Erat14initAlgorithmsEmRNS_10MemoryPoolE
	.align 2
	.p2align 4
	.type	_ZN10primesieve7EratBig8crossOffERNS_6VectorImSaImEEE.isra.0, @function
_ZN10primesieve7EratBig8crossOffERNS_6VectorImSaImEEE.isra.0:
.LFB84:
	.cfi_startproc
	subq	$40, %rsp
	.cfi_def_cfa_offset 48
	movq	%r12, 24(%rsp)
	.cfi_offset 12, -24
	movq	%rdi, %r12
	movq	48(%rdi), %rdi
	movq	(%rdi), %rax
	testq	%rax, %rax
	je	.L660
	movq	%rbx, 8(%rsp)
	movq	%rbp, 16(%rsp)
	movq	%r13, 32(%rsp)
	.cfi_offset 3, -40
	.cfi_offset 6, -32
	.cfi_offset 13, -16
	movq	%rsi, %r13
	.p2align 4,,10
	.p2align 3
.L662:
	leaq	-1(%rax), %rbx
	andq	$-8192, %rbx
	movq	%rax, (%rbx)
	movq	$0, (%rdi)
	.p2align 4,,10
	.p2align 3
.L661:
	leaq	16(%rbx), %rbp
	movq	(%rbx), %rcx
	movq	%r13, %rsi
	movq	%r12, %rdi
	movq	%rbp, %rdx
	call	_ZN10primesieve7EratBig8crossOffEPhPNS_12SievingPrimeES3_
	movq	40(%r12), %rax
	vmovq	%rbp, %xmm1
	movq	%rbx, %rdx
	movq	8(%rbx), %rbx
	vpinsrq	$1, (%rax), %xmm1, %xmm0
	vmovdqu	%xmm0, (%rdx)
	movq	%rdx, (%rax)
	testq	%rbx, %rbx
	jne	.L661
	movq	48(%r12), %rdi
	movq	(%rdi), %rax
	testq	%rax, %rax
	jne	.L662
	movq	8(%rsp), %rbx
	.cfi_restore 3
	movq	16(%rsp), %rbp
	.cfi_restore 6
	movq	32(%rsp), %r13
	.cfi_restore 13
.L660:
	movq	56(%r12), %rax
	leaq	8(%rdi), %rsi
	movq	%rax, %rdx
	subq	%rsi, %rdx
	cmpq	$8, %rdx
	jle	.L663
	call	memmove@PLT
	movq	56(%r12), %rax
.L664:
	movq	$0, -8(%rax)
	movq	24(%rsp), %r12
	addq	$40, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
.L663:
	.cfi_restore_state
	jne	.L664
	movq	8(%rdi), %rdx
	movq	%rdx, (%rdi)
	jmp	.L664
	.cfi_endproc
.LFE84:
	.size	_ZN10primesieve7EratBig8crossOffERNS_6VectorImSaImEEE.isra.0, .-_ZN10primesieve7EratBig8crossOffERNS_6VectorImSaImEEE.isra.0
	.align 2
	.p2align 4
	.type	_ZN10primesieve4Erat12sieveSegmentEv, @function
_ZN10primesieve4Erat12sieveSegmentEv:
.LFB87:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	.cfi_offset 14, -24
	.cfi_offset 13, -32
	.cfi_offset 12, -40
	.cfi_offset 3, -48
	movq	%rdi, %rbx
	andq	$-32, %rsp
	subq	$64, %rsp
	movq	8(%rdi), %rcx
	cmpq	%rcx, 24(%rdi)
	jnb	.L674
	call	_ZN10primesieve4Erat8preSieveEv
	movq	40(%rbx), %rdi
	movq	32(%rbx), %r12
	movl	$3, %eax
	movq	80(%rbx), %rcx
	shrx	%rax, 72(%rbx), %rdx
	movq	%rdi, %r13
	subq	%r12, %r13
	testq	%rcx, %rcx
	je	.L675
	movq	%r13, %rsi
	sarq	$3, %rsi
	cmpq	%rdx, %rsi
	cmova	%rdx, %rsi
	testq	%rsi, %rsi
	je	.L675
	andq	$-8, %rcx
	cmpq	$1, %rsi
	je	.L676
	leaq	24(%rcx), %rax
	cmpq	$16, %rax
	jbe	.L676
	leaq	-1(%rsi), %rax
	cmpq	$2, %rax
	jbe	.L706
	movq	%rsi, %r9
	addq	%r12, %rcx
	xorl	%eax, %eax
	shrq	$2, %r9
	movq	%r9, %r8
	salq	$5, %r8
	.p2align 5
	.p2align 4,,10
	.p2align 3
.L678:
	vmovdqu	(%r12,%rax), %ymm0
	vpand	(%rcx,%rax), %ymm0, %ymm0
	vmovdqu	%ymm0, (%r12,%rax)
	addq	$32, %rax
	cmpq	%r8, %rax
	jne	.L678
	leaq	0(,%r9,4), %rax
	cmpq	%rax, %rsi
	je	.L752
	subq	%rax, %rsi
	cmpq	$1, %rsi
	je	.L757
	vzeroupper
.L677:
	leaq	0(,%rax,8), %r9
	movq	%rsi, %r8
	vmovdqu	(%r12,%r9), %xmm0
	andq	$-2, %r8
	andl	$1, %esi
	vpand	(%rcx,%r9), %xmm0, %xmm0
	vmovdqu	%xmm0, (%r12,%r9)
	je	.L675
	addq	%r8, %rax
.L679:
	movq	(%rcx,%rax,8), %rcx
	andq	%rcx, (%r12,%rax,8)
	.p2align 4,,10
	.p2align 3
.L675:
	testq	%rdx, %rdx
	je	.L681
	salq	$3, %rdx
	movl	$255, %esi
	call	memset@PLT
	movq	%rax, %rdi
.L681:
	cmpb	$0, 120(%rbx)
	movq	%r13, 80(%rbx)
	jne	.L758
	cmpb	$0, 312(%rbx)
	jne	.L759
.L683:
	movq	264(%rbx), %rax
	cmpq	%rax, 256(%rbx)
	je	.L684
.L764:
	movq	32(%rbx), %rsi
	leaq	208(%rbx), %rdi
	call	_ZN10primesieve7EratBig8crossOffERNS_6VectorImSaImEEE.isra.0
.L684:
	movq	40(%rbx), %rax
	movq	16(%rbx), %rdi
	movq	$-1, %rcx
	subq	32(%rbx), %rax
	imulq	$30, %rax, %rax
	movq	%rax, %rsi
	leaq	(%rdi,%rax), %rdx
	notq	%rsi
	cmpq	%rsi, %rdi
	cmovnb	%rcx, %rdx
	movq	%rdx, 16(%rbx)
	movq	24(%rbx), %rdx
	addq	%rdx, %rax
	cmpq	%rsi, %rdx
	movq	8(%rbx), %rdx
	cmovnb	%rcx, %rax
	cmpq	%rax, %rdx
	cmova	%rax, %rdx
	movq	%rdx, 24(%rbx)
	leaq	-32(%rbp), %rsp
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%rbp
	.cfi_remember_state
	.cfi_def_cfa 7, 8
	ret
	.p2align 4,,10
	.p2align 3
.L674:
	.cfi_restore_state
	leaq	-7(%rcx), %r13
	movabsq	$-8608480567731124087, %rsi
	subq	16(%rdi), %rcx
	movq	32(%rdi), %r8
	movq	%r13, %rax
	mulq	%rsi
	shrq	$4, %rdx
	imulq	$30, %rdx, %rdx
	subq	%rdx, %r13
	leaq	7(%r13), %rax
	subq	%rax, %rcx
	movq	%rcx, %rax
	mulq	%rsi
	movq	%rdx, %r14
	shrq	$7, %rdx
	leaq	1(%rdx), %rcx
	movq	40(%rdi), %rdx
	shrq	$4, %r14
	leaq	1(%r14), %r12
	subq	%r8, %rdx
	movq	%rdx, %rax
	sarq	$3, %rax
	cmpq	%rcx, %rax
	jnb	.L688
	movq	48(%rdi), %r9
	subq	%r8, %r9
	movq	%r9, %rax
	sarq	$3, %rax
	cmpq	%rcx, %rax
	jb	.L760
.L756:
	leaq	(%r8,%rcx,8), %rax
	movq	%rax, 40(%rbx)
.L691:
	movq	%rbx, %rdi
	call	_ZN10primesieve4Erat8preSieveEv
	movl	$3, %eax
	movq	40(%rbx), %rdi
	movq	32(%rbx), %r8
	shrx	%rax, 72(%rbx), %rdx
	movq	80(%rbx), %rax
	movq	%rdi, %r9
	subq	%r8, %r9
	testq	%rax, %rax
	je	.L692
	movq	%r9, %rsi
	sarq	$3, %rsi
	cmpq	%rdx, %rsi
	cmova	%rdx, %rsi
	testq	%rsi, %rsi
	je	.L692
	andq	$-8, %rax
	movq	%rax, %r10
	cmpq	$1, %rsi
	je	.L693
	leaq	24(%rax), %rax
	cmpq	$16, %rax
	jbe	.L693
	leaq	-1(%rsi), %rax
	cmpq	$2, %rax
	jbe	.L710
	movq	%rsi, %r11
	leaq	(%r8,%r10), %rax
	xorl	%ecx, %ecx
	shrq	$2, %r11
	movq	%r11, %r10
	salq	$5, %r10
	.p2align 5
	.p2align 4,,10
	.p2align 3
.L695:
	vmovdqu	(%rax,%rcx), %ymm0
	vpand	(%r8,%rcx), %ymm0, %ymm0
	vmovdqu	%ymm0, (%r8,%rcx)
	addq	$32, %rcx
	cmpq	%rcx, %r10
	jne	.L695
	leaq	0(,%r11,4), %rcx
	cmpq	%rcx, %rsi
	je	.L692
	subq	%rcx, %rsi
	cmpq	$1, %rsi
	je	.L696
.L694:
	leaq	0(,%rcx,8), %r11
	movq	%rsi, %r10
	vmovdqu	(%r8,%r11), %xmm0
	andq	$-2, %r10
	andl	$1, %esi
	vpand	(%rax,%r11), %xmm0, %xmm0
	vmovdqu	%xmm0, (%r8,%r11)
	je	.L692
	addq	%r10, %rcx
.L696:
	movq	(%rax,%rcx,8), %rax
	andq	%rax, (%r8,%rcx,8)
	.p2align 4,,10
	.p2align 3
.L692:
	testq	%rdx, %rdx
	je	.L698
	movq	%r9, 48(%rsp)
	salq	$3, %rdx
	movl	$255, %esi
	movq	%r8, 56(%rsp)
	vzeroupper
	call	memset@PLT
	movq	48(%rsp), %r9
	movq	56(%rsp), %r8
	movq	%rax, %rdi
.L698:
	cmpb	$0, 120(%rbx)
	movq	%r9, 80(%rbx)
	jne	.L761
	cmpb	$0, 312(%rbx)
	jne	.L762
.L700:
	movq	264(%rbx), %rax
	cmpq	%rax, 256(%rbx)
	je	.L701
	movq	32(%rbx), %rsi
	leaq	208(%rbx), %rdi
	vzeroupper
	call	_ZN10primesieve7EratBig8crossOffERNS_6VectorImSaImEEE.isra.0
.L701:
	leaq	_ZN12_GLOBAL__N_1L11unsetLargerE(%rip), %rax
	movq	32(%rbx), %rdx
	movzbl	7(%rax,%r13), %eax
	andb	%al, (%rdx,%r14)
	testb	$7, %r12b
	je	.L702
	vmovq	%r12, %xmm5
	vpbroadcastq	.LC24(%rip), %ymm12
	vpbroadcastq	.LC25(%rip), %ymm3
	leaq	(%rdx,%r12), %rcx
	vpbroadcastq	%xmm5, %ymm2
	vpbroadcastq	.LC26(%rip), %ymm11
	vpbroadcastq	.LC27(%rip), %ymm10
	xorl	%eax, %eax
	vpaddq	.LC12(%rip), %ymm2, %ymm2
	vpbroadcastq	.LC28(%rip), %ymm9
	vpxor	%xmm4, %xmm4, %xmm4
	vpbroadcastq	.LC29(%rip), %ymm8
	vpbroadcastq	.LC30(%rip), %ymm7
	vpbroadcastq	.LC31(%rip), %ymm6
	vpbroadcastq	.LC32(%rip), %ymm5
	jmp	.L704
	.p2align 4,,10
	.p2align 3
.L763:
	vpxor	%xmm0, %xmm0, %xmm0
	vmovdqu	%ymm0, (%rcx,%rax)
	vpbroadcastq	.LC33(%rip), %ymm0
	addq	$32, %rax
	vpaddq	%ymm0, %ymm2, %ymm2
.L704:
	vpaddq	%ymm12, %ymm2, %ymm0
	vpaddq	%ymm11, %ymm2, %ymm1
	vpand	%ymm3, %ymm0, %ymm0
	vpand	%ymm3, %ymm1, %ymm1
	vpaddq	%ymm7, %ymm2, %ymm14
	vpcmpeqq	%ymm4, %ymm1, %ymm1
	vpcmpeqq	%ymm4, %ymm0, %ymm0
	vpand	%ymm3, %ymm14, %ymm14
	vpcmpeqq	%ymm4, %ymm14, %ymm14
	vpor	%ymm1, %ymm0, %ymm0
	vpaddq	%ymm10, %ymm2, %ymm1
	vpand	%ymm3, %ymm1, %ymm1
	vpcmpeqq	%ymm4, %ymm1, %ymm1
	vpor	%ymm1, %ymm0, %ymm0
	vpaddq	%ymm9, %ymm2, %ymm1
	vpand	%ymm3, %ymm1, %ymm1
	vpcmpeqq	%ymm4, %ymm1, %ymm1
	vpor	%ymm1, %ymm0, %ymm0
	vpaddq	%ymm8, %ymm2, %ymm1
	vpand	%ymm3, %ymm1, %ymm1
	vpcmpeqq	%ymm4, %ymm1, %ymm1
	vpor	%ymm14, %ymm1, %ymm1
	vpaddq	%ymm6, %ymm2, %ymm14
	vpand	%ymm3, %ymm14, %ymm14
	vpcmpeqq	%ymm4, %ymm14, %ymm14
	vpor	%ymm14, %ymm1, %ymm1
	vpaddq	%ymm5, %ymm2, %ymm14
	vpand	%ymm3, %ymm14, %ymm14
	vpcmpeqq	%ymm4, %ymm14, %ymm14
	vpor	%ymm14, %ymm1, %ymm1
	vpor	%ymm1, %ymm0, %ymm0
	vptest	%ymm0, %ymm0
	je	.L763
	addq	%r12, %rax
	.p2align 4
	.p2align 4,,10
	.p2align 3
.L705:
	movb	$0, (%rdx,%rax)
	incq	%rax
	testb	$7, %al
	jne	.L705
.L702:
	movq	8(%rbx), %rax
	movq	%rax, 16(%rbx)
	vzeroupper
	leaq	-32(%rbp), %rsp
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%rbp
	.cfi_remember_state
	.cfi_def_cfa 7, 8
	ret
	.p2align 4,,10
	.p2align 3
.L688:
	.cfi_restore_state
	cmpq	%rax, %rcx
	jnb	.L691
	jmp	.L756
	.p2align 4,,10
	.p2align 3
.L758:
	movq	%rdi, %rdx
	movq	%r12, %rsi
	leaq	88(%rbx), %rdi
	call	_ZN10primesieve9EratSmall8crossOffERNS_6VectorImSaImEEE.isra.0
	cmpb	$0, 312(%rbx)
	je	.L683
.L759:
	movq	40(%rbx), %rdx
	movq	32(%rbx), %rsi
	leaq	280(%rbx), %rdi
	call	_ZN10primesieve10EratMedium8crossOffERNS_6VectorImSaImEEE.isra.0
	movq	264(%rbx), %rax
	cmpq	%rax, 256(%rbx)
	jne	.L764
	jmp	.L684
	.p2align 4,,10
	.p2align 3
.L760:
	movl	$2, %esi
	addq	%rax, %rax
	movq	%rdx, 32(%rsp)
	cmpq	%rsi, %rax
	movq	%r8, 40(%rsp)
	cmovb	%rsi, %rax
	movq	%rcx, 48(%rsp)
	movq	%r9, 24(%rsp)
	cmpq	%rcx, %rax
	cmovb	%rcx, %rax
	leaq	0(,%rax,8), %rsi
	movq	%rsi, %rdi
	movq	%rsi, 56(%rsp)
	call	_Znwm@PLT
	movq	32(%rsp), %rdx
	movq	56(%rsp), %rsi
	movq	40(%rsp), %r8
	movq	48(%rsp), %rcx
	movq	%rax, 32(%rbx)
	addq	%rax, %rsi
	leaq	(%rax,%rdx), %rdi
	testq	%r8, %r8
	movq	%rdi, 40(%rbx)
	movq	%rsi, 48(%rbx)
	je	.L709
	testq	%rdx, %rdx
	movq	24(%rsp), %r9
	je	.L690
	movq	%r8, %rsi
	movq	%rax, %rdi
	movq	%r9, 40(%rsp)
	movq	%r8, 56(%rsp)
	call	memcpy@PLT
	movq	40(%rsp), %r9
	movq	48(%rsp), %rcx
	movq	56(%rsp), %r8
.L690:
	movq	%r8, %rdi
	movq	%r9, %rsi
	movq	%rcx, 56(%rsp)
	call	_ZdlPvm@PLT
	movq	32(%rbx), %r8
	movq	56(%rsp), %rcx
	jmp	.L756
	.p2align 4,,10
	.p2align 3
.L761:
	movq	%rdi, %rdx
	movq	%r8, %rsi
	leaq	88(%rbx), %rdi
	vzeroupper
	call	_ZN10primesieve9EratSmall8crossOffERNS_6VectorImSaImEEE.isra.0
	cmpb	$0, 312(%rbx)
	je	.L700
.L762:
	movq	40(%rbx), %rdx
	movq	32(%rbx), %rsi
	leaq	280(%rbx), %rdi
	vzeroupper
	call	_ZN10primesieve10EratMedium8crossOffERNS_6VectorImSaImEEE.isra.0
	jmp	.L700
	.p2align 4,,10
	.p2align 3
.L676:
	movq	%r12, %rax
	leaq	(%r12,%rsi,8), %r8
	.p2align 4
	.p2align 4,,10
	.p2align 3
.L680:
	movq	(%rax,%rcx), %rsi
	andq	%rsi, (%rax)
	addq	$8, %rax
	cmpq	%r8, %rax
	jne	.L680
	jmp	.L675
	.p2align 4,,10
	.p2align 3
.L693:
	movq	%r8, %rax
	leaq	(%r8,%rsi,8), %rsi
	.p2align 4
	.p2align 4,,10
	.p2align 3
.L697:
	movq	(%rax,%r10), %rcx
	andq	%rcx, (%rax)
	addq	$8, %rax
	cmpq	%rsi, %rax
	jne	.L697
	jmp	.L692
	.p2align 4,,10
	.p2align 3
.L752:
	vzeroupper
	jmp	.L675
.L709:
	movq	%rax, %r8
	jmp	.L756
.L706:
	xorl	%eax, %eax
	addq	%r12, %rcx
	jmp	.L677
.L710:
	xorl	%ecx, %ecx
	leaq	(%r8,%r10), %rax
	jmp	.L694
.L757:
	vzeroupper
	jmp	.L679
	.cfi_endproc
.LFE87:
	.size	_ZN10primesieve4Erat12sieveSegmentEv, .-_ZN10primesieve4Erat12sieveSegmentEv
	.p2align 4
	.type	_ZN12_GLOBAL__N_1L18sieveWordsToPrimesEPKmmmPmmS2_, @function
_ZN12_GLOBAL__N_1L18sieveWordsToPrimesEPKmmmPmmS2_:
.LFB92:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rcx, %rax
	vpxor	%xmm8, %xmm8, %xmm8
	leaq	_ZN12_GLOBAL__N_1L13byteBitValuesE(%rip), %rcx
	movl	$48, %r11d
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	pushq	%r15
	.cfi_offset 15, -24
	movl	$8, %r15d
	pushq	%r14
	.cfi_offset 14, -32
	movl	$16, %r14d
	pushq	%r13
	.cfi_offset 13, -40
	movl	$24, %r13d
	pushq	%r12
	.cfi_offset 12, -48
	movl	$32, %r12d
	pushq	%rbx
	.cfi_offset 3, -56
	movl	$13762770, %ebx
	vmovd	%ebx, %xmm7
	movl	$11796660, %ebx
	vmovd	%ebx, %xmm6
	movl	$9830550, %ebx
	vpbroadcastd	%xmm7, %xmm7
	andq	$-32, %rsp
	vmovd	%ebx, %xmm5
	vpbroadcastd	%xmm6, %xmm6
	movl	$7864440, %ebx
	subq	$2144, %rsp
	vmovd	%ebx, %xmm4
	vpbroadcastd	%xmm5, %xmm5
	movl	$5898330, %ebx
	movq	%rdi, 48(%rsp)
	vmovd	%ebx, %xmm3
	movl	$3932220, %ebx
	xorl	%edi, %edi
	movq	%rsi, 56(%rsp)
	vmovd	%ebx, %xmm2
	movl	$1966110, %ebx
	vpbroadcastd	%xmm4, %xmm4
	movq	%r8, 40(%rsp)
	vmovd	%ebx, %xmm1
	movl	$15728880, %ebx
	vpbroadcastd	%xmm3, %xmm3
	vmovd	%ebx, %xmm0
	vpbroadcastd	%xmm2, %xmm2
	vpbroadcastd	%xmm1, %xmm1
	vpbroadcastd	%xmm0, %xmm0
	movq	%fs:40, %rsi
	movq	%rsi, 2136(%rsp)
	xorl	%esi, %esi
	movq	%rdx, 32(%rsp)
	movq	%rax, 24(%rsp)
	movq	%r9, 16(%rsp)
	.p2align 4,,10
	.p2align 3
.L767:
	movq	48(%rsp), %rax
	movq	40(%rsp), %rdx
	xorl	%r10d, %r10d
	movq	(%rax,%rdi,8), %rax
	subq	%rsi, %rdx
	popcntq	%rax, %r10
	cmpq	%r10, %rdx
	jb	.L773
	movzbl	%al, %r8d
	movzbl	%ah, %ebx
	leaq	64(%rsp,%rsi,2), %rdx
	incq	%rdi
	salq	$4, %r8
	movq	%rbx, %r9
	movl	$40, %ebx
	addq	%r10, %rsi
	vpaddw	(%rcx,%r8), %xmm8, %xmm9
	salq	$4, %r9
	bzhi	%r15, %rax, %r8
	popcntq	%r8, %r8
	vpaddw	%xmm8, %xmm0, %xmm8
	vmovdqu	%xmm9, (%rdx)
	vpaddw	(%rcx,%r9), %xmm1, %xmm9
	movq	%rax, %r9
	vpaddw	%xmm1, %xmm0, %xmm1
	shrq	$12, %r9
	andl	$4080, %r9d
	vmovdqu	%xmm9, (%rdx,%r8,2)
	bzhi	%r14, %rax, %r8
	popcntq	%r8, %r8
	vpaddw	(%rcx,%r9), %xmm2, %xmm9
	movq	%rax, %r9
	vpaddw	%xmm2, %xmm0, %xmm2
	shrq	$20, %r9
	andl	$4080, %r9d
	vmovdqu	%xmm9, (%rdx,%r8,2)
	bzhi	%r13, %rax, %r8
	popcntq	%r8, %r8
	vpaddw	(%rcx,%r9), %xmm3, %xmm9
	movq	%rax, %r9
	vpaddw	%xmm3, %xmm0, %xmm3
	shrq	$28, %r9
	andl	$4080, %r9d
	vmovdqu	%xmm9, (%rdx,%r8,2)
	bzhi	%r12, %rax, %r8
	popcntq	%r8, %r8
	vpaddw	(%rcx,%r9), %xmm4, %xmm9
	movq	%rax, %r9
	vpaddw	%xmm4, %xmm0, %xmm4
	shrq	$36, %r9
	andl	$4080, %r9d
	vmovdqu	%xmm9, (%rdx,%r8,2)
	bzhi	%rbx, %rax, %r8
	popcntq	%r8, %r8
	vpaddw	(%rcx,%r9), %xmm5, %xmm9
	movq	%rax, %r9
	vpaddw	%xmm5, %xmm0, %xmm5
	shrq	$44, %r9
	andl	$4080, %r9d
	vmovdqu	%xmm9, (%rdx,%r8,2)
	bzhi	%r11, %rax, %r8
	popcntq	%r8, %r8
	vpaddw	(%rcx,%r9), %xmm6, %xmm9
	vpaddw	%xmm6, %xmm0, %xmm6
	vmovdqu	%xmm9, (%rdx,%r8,2)
	movl	$56, %r8d
	bzhi	%r8, %rax, %r8
	shrq	$56, %rax
	popcntq	%r8, %r8
	salq	$4, %rax
	vpaddw	(%rcx,%rax), %xmm7, %xmm9
	vpaddw	%xmm7, %xmm0, %xmm7
	vmovdqu	%xmm9, (%rdx,%r8,2)
	cmpq	%rdi, 56(%rsp)
	jne	.L767
	movq	32(%rsp), %r10
	movq	24(%rsp), %rax
	movq	16(%rsp), %r9
	cmpq	$3, %rsi
	jbe	.L774
.L780:
	leaq	-4(%rsi), %rdi
	vmovq	%r10, %xmm2
	leaq	64(%rsp), %rdx
	movq	%rax, %rcx
	movq	%rdi, %r8
	vpbroadcastq	%xmm2, %ymm1
	shrq	$2, %r8
	leaq	72(%rsp,%r8,8), %r8
	.p2align 5
	.p2align 4,,10
	.p2align 3
.L769:
	vpmovzxwq	(%rdx), %ymm0
	addq	$8, %rdx
	addq	$32, %rcx
	vpaddq	%ymm1, %ymm0, %ymm0
	vmovdqu	%ymm0, -32(%rcx)
	cmpq	%r8, %rdx
	jne	.L769
	andq	$-4, %rdi
	leaq	4(%rdi), %rdx
	vzeroupper
.L768:
	cmpq	%rsi, %rdx
	jnb	.L770
	leaq	64(%rsp), %rdi
.L771:
	movzwl	(%rdi,%rdx,2), %ecx
	addq	%r10, %rcx
	movq	%rcx, (%rax,%rdx,8)
	incq	%rdx
	cmpq	%rsi, %rdx
	jne	.L771
.L770:
	movq	%rsi, (%r9)
	movq	2136(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L779
	movq	56(%rsp), %rax
	leaq	-40(%rbp), %rsp
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	.cfi_remember_state
	.cfi_def_cfa 7, 8
	ret
	.p2align 4,,10
	.p2align 3
.L773:
	.cfi_restore_state
	movq	32(%rsp), %r10
	movq	24(%rsp), %rax
	movq	%rdi, 56(%rsp)
	movq	16(%rsp), %r9
	cmpq	$3, %rsi
	ja	.L780
.L774:
	xorl	%edx, %edx
	jmp	.L768
.L779:
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE92:
	.size	_ZN12_GLOBAL__N_1L18sieveWordsToPrimesEPKmmmPmmS2_, .-_ZN12_GLOBAL__N_1L18sieveWordsToPrimesEPKmmmPmmS2_
	.align 2
	.p2align 4
	.type	_ZN10primesieve13SievingPrimes4fillEv, @function
_ZN10primesieve13SievingPrimes4fillEv:
.LFB93:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	.cfi_offset 15, -24
	.cfi_offset 14, -32
	.cfi_offset 13, -40
	.cfi_offset 12, -48
	.cfi_offset 3, -56
	movq	%rdi, %rbx
	andq	$-32, %rsp
	subq	$32, %rsp
	movq	32(%rdi), %r11
	movq	40(%rdi), %r10
	movq	440(%rdi), %r8
	subq	%r11, %r10
	sarq	$3, %r10
	cmpq	%r10, %r8
	jnb	.L814
.L782:
	movq	424(%rbx), %r9
	xorl	%edx, %edx
	leaq	_ZN10primesieve9bitValuesE(%rip), %rcx
.L806:
	movq	(%r11,%r8,8), %rax
	vmovq	%r9, %xmm3
	xorl	%edi, %edi
	vpbroadcastq	%xmm3, %ymm2
	popcntq	%rax, %rdi
	addq	%rdx, %rdi
	.p2align 4,,10
	.p2align 3
.L804:
#APP
# 44 "/home/user1/Scrivania/ASSEMBLY/REPOSITORY_UTILI/primesieve/include/primesieve/ctz.hpp" 1
	tzcnt %rax, %r12
# 0 "" 2
#NO_APP
	blsr	%rax, %rax
	vmovq	(%rcx,%r12,8), %xmm0
#APP
# 44 "/home/user1/Scrivania/ASSEMBLY/REPOSITORY_UTILI/primesieve/include/primesieve/ctz.hpp" 1
	tzcnt %rax, %rsi
# 0 "" 2
#NO_APP
	blsr	%rax, %rax
	vpinsrq	$1, (%rcx,%rsi,8), %xmm0, %xmm0
#APP
# 44 "/home/user1/Scrivania/ASSEMBLY/REPOSITORY_UTILI/primesieve/include/primesieve/ctz.hpp" 1
	tzcnt %rax, %r14
# 0 "" 2
#NO_APP
	vmovq	(%rcx,%r14,8), %xmm1
	blsr	%rax, %rax
#APP
# 44 "/home/user1/Scrivania/ASSEMBLY/REPOSITORY_UTILI/primesieve/include/primesieve/ctz.hpp" 1
	tzcnt %rax, %r13
# 0 "" 2
#NO_APP
	vpinsrq	$1, (%rcx,%r13,8), %xmm1, %xmm1
	blsr	%rax, %rax
	vinserti128	$0x1, %xmm1, %ymm0, %ymm0
	vpaddq	%ymm2, %ymm0, %ymm0
	vmovdqu	%ymm0, 448(%rbx,%rdx,8)
	addq	$4, %rdx
	cmpq	%rdi, %rdx
	jb	.L804
	incq	%r8
	addq	$240, %r9
	movq	%r8, 440(%rbx)
	cmpq	$64, %rdi
	jbe	.L815
.L805:
	movq	%r9, 424(%rbx)
	movq	$0, 408(%rbx)
	movq	%rdi, 416(%rbx)
	vzeroupper
	leaq	-40(%rbp), %rsp
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	.cfi_remember_state
	.cfi_def_cfa 7, 8
	ret
	.p2align 4,,10
	.p2align 3
.L815:
	.cfi_restore_state
	cmpq	%r10, %r8
	jnb	.L805
	movq	%rdi, %rdx
	jmp	.L806
.L814:
	movq	8(%rdi), %rax
	cmpq	%rax, 16(%rdi)
	jnb	.L783
	movq	432(%rdi), %rsi
	movq	24(%rdi), %r15
	movq	$0, 440(%rdi)
	movq	%rsi, %rax
	imulq	%rsi, %rax
	cmpq	%rax, %r15
	jb	.L784
	.p2align 4,,10
	.p2align 3
.L802:
	movq	1472(%rbx), %rax
	cmpb	$0, (%rax,%rsi)
	je	.L786
	movq	16(%rbx), %rax
	xorl	%edx, %edx
	movq	%rsi, %r10
	leaq	6(%rax), %r8
	movq	%r8, %rax
	divq	%rsi
	incq	%rax
	cmpq	%rsi, %rax
	cmovb	%rsi, %rax
	imulq	%rax, %r10
	movq	%rax, %rcx
	cmpq	%r8, %r10
	setb	%al
	cmpq	%rsi, 64(%rbx)
	jb	.L816
	cmpq	%rsi, 56(%rbx)
	jnb	.L789
	movq	288(%rbx), %rdi
	cmpq	%r10, %rdi
	jb	.L786
	testb	%al, %al
	jne	.L786
	movq	%rcx, %rax
	movabsq	$-8608480567731124087, %r9
	subq	%r10, %rdi
	mulq	%r9
	movq	%rcx, %rax
	shrq	$4, %rdx
	imulq	$30, %rdx, %rdx
	subq	%rdx, %rax
	leaq	_ZN10primesieve11wheel30InitE(%rip), %rdx
	leaq	(%rdx,%rax,2), %rcx
	movzbl	(%rcx), %eax
	imulq	%rsi, %rax
	cmpq	%rax, %rdi
	jb	.L786
	movq	%r10, %rdx
	movzbl	1(%rcx), %r13d
	leaq	280(%rbx), %rdi
	subq	%r8, %rdx
	addq	%rdx, %rax
	mulq	%r9
	movq	%rsi, %rax
	shrq	$4, %rdx
	movq	%rdx, %r12
	mulq	%r9
	shrq	$4, %rdx
	imulq	$30, %rdx, %rax
	movq	%rdx, %r14
	movq	%rsi, %rdx
	subq	%rax, %rdx
	leaq	_ZN10primesieve5WheelILi30ELi8ELi6EXadL_ZNS_11wheel30InitEEEE13wheelOffsets_E(%rip), %rax
	addq	(%rax,%rdx,8), %r13
	movq	280(%rbx), %rax
	leaq	_ZN10primesieve9EratSmall17storeSievingPrimeEmmm(%rip), %rdx
	movq	16(%rax), %rax
	cmpq	%rdx, %rax
	je	.L817
	leaq	_ZN10primesieve10EratMedium17storeSievingPrimeEmmm(%rip), %rdx
	cmpq	%rdx, %rax
	jne	.L800
	movb	$1, 312(%rbx)
	cmpq	%rsi, 304(%rbx)
	jb	.L793
	movq	336(%rbx), %rax
	leaq	336(%rbx), %rdx
.L794:
	testl	$8191, %eax
	je	.L818
.L799:
	leaq	8(%rax), %rcx
	movq	432(%rbx), %rsi
	movq	%rcx, (%rdx)
	movl	%r13d, %edx
	sall	$23, %edx
	movl	%r14d, 4(%rax)
	orl	%r12d, %edx
	movl	%edx, (%rax)
	.p2align 4,,10
	.p2align 3
.L786:
	addq	$2, %rsi
	movq	%rsi, %rax
	movq	%rsi, 432(%rbx)
	imulq	%rsi, %rax
	cmpq	%rax, %r15
	jnb	.L802
.L784:
	movq	%rbx, %rdi
	call	_ZN10primesieve4Erat12sieveSegmentEv
	movq	32(%rbx), %r11
	movq	40(%rbx), %r10
	movq	440(%rbx), %r8
	subq	%r11, %r10
	sarq	$3, %r10
	jmp	.L782
.L783:
	movq	$-1, 448(%rdi)
	vmovdqa	.LC50(%rip), %xmm0
	vmovdqu	%xmm0, 408(%rdi)
	leaq	-40(%rbp), %rsp
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	.cfi_remember_state
	.cfi_def_cfa 7, 8
	ret
.L789:
	.cfi_restore_state
	movq	96(%rbx), %rdi
	cmpq	%r10, %rdi
	jb	.L786
	testb	%al, %al
	jne	.L786
	movq	%rcx, %rax
	movabsq	$-8608480567731124087, %r9
	subq	%r10, %rdi
	mulq	%r9
	movq	%rcx, %rax
	shrq	$4, %rdx
	imulq	$30, %rdx, %rdx
	subq	%rdx, %rax
	leaq	_ZN10primesieve11wheel30InitE(%rip), %rdx
	leaq	(%rdx,%rax,2), %rcx
	movzbl	(%rcx), %eax
	imulq	%rsi, %rax
	cmpq	%rax, %rdi
	jb	.L786
	movq	%r10, %rdx
	movzbl	1(%rcx), %r13d
	leaq	88(%rbx), %rdi
	subq	%r8, %rdx
	addq	%rdx, %rax
	mulq	%r9
	movq	%rsi, %rax
	shrq	$4, %rdx
	movq	%rdx, %r12
	mulq	%r9
	shrq	$4, %rdx
	imulq	$30, %rdx, %rax
	movq	%rdx, %r14
	movq	%rsi, %rdx
	subq	%rax, %rdx
	leaq	_ZN10primesieve5WheelILi30ELi8ELi6EXadL_ZNS_11wheel30InitEEEE13wheelOffsets_E(%rip), %rax
	addq	(%rax,%rdx,8), %r13
	movq	88(%rbx), %rax
	leaq	_ZN10primesieve10EratMedium17storeSievingPrimeEmmm(%rip), %rdx
	movq	16(%rax), %rax
	cmpq	%rdx, %rax
	je	.L819
	leaq	_ZN10primesieve9EratSmall17storeSievingPrimeEmmm(%rip), %rdx
	cmpq	%rdx, %rax
	je	.L820
.L800:
	movq	%r13, %rcx
	movq	%r12, %rdx
	call	*%rax
	movq	432(%rbx), %rsi
	jmp	.L786
.L816:
	movq	216(%rbx), %rdi
	cmpq	%r10, %rdi
	jb	.L786
	testb	%al, %al
	jne	.L786
	movabsq	$5621864860559101445, %rax
	subq	%r10, %rdi
	mulq	%rcx
	movq	%rcx, %rax
	shrq	$6, %rdx
	imulq	$210, %rdx, %rdx
	subq	%rdx, %rax
	leaq	_ZN10primesieve12wheel210InitE(%rip), %rdx
	leaq	(%rdx,%rax,2), %r9
	movzbl	(%r9), %ecx
	imulq	%rsi, %rcx
	cmpq	%rcx, %rdi
	jb	.L786
	movq	%rsi, %rax
	movabsq	$-8608480567731124087, %r11
	movzbl	1(%r9), %r9d
	leaq	208(%rbx), %rdi
	mulq	%r11
	movq	%rdx, %rax
	movq	%rsi, %rdx
	shrq	$4, %rax
	imulq	$30, %rax, %rax
	subq	%rax, %rdx
	leaq	_ZN10primesieve5WheelILi210ELi48ELi10EXadL_ZNS_12wheel210InitEEEE13wheelOffsets_E(%rip), %rax
	addq	(%rax,%rdx,8), %r9
	movq	%r10, %rdx
	subq	%r8, %rdx
	leaq	(%rdx,%rcx), %rax
	movq	%r9, %rcx
	mulq	%r11
	movq	208(%rbx), %rax
	shrq	$4, %rdx
	call	*16(%rax)
	movq	432(%rbx), %rsi
	jmp	.L786
.L819:
	movb	$1, 120(%rbx)
	cmpq	%rsi, 112(%rbx)
	jb	.L797
	movq	144(%rbx), %rax
	leaq	144(%rbx), %rdx
.L798:
	testl	$8191, %eax
	jne	.L799
	movq	128(%rbx), %rdi
.L813:
	movq	%rdx, %rsi
	movq	%rdx, 24(%rsp)
	call	_ZN10primesieve10MemoryPool9addBucketERPNS_12SievingPrimeE
	movq	24(%rsp), %rdx
	movq	(%rdx), %rax
	jmp	.L799
.L817:
	movq	328(%rbx), %rax
	movb	$1, 312(%rbx)
	testl	$8191, %eax
	je	.L821
.L791:
	leaq	8(%rax), %rdx
	movq	%rdx, 328(%rbx)
.L812:
	movl	%r13d, %edx
	movl	%r14d, 4(%rax)
	sall	$23, %edx
	orl	%r12d, %edx
	movl	%edx, (%rax)
	jmp	.L786
.L820:
	movq	136(%rbx), %rax
	movb	$1, 120(%rbx)
	testl	$8191, %eax
	je	.L822
.L801:
	leaq	8(%rax), %rdx
	movq	%rdx, 136(%rbx)
	jmp	.L812
.L793:
	movq	328(%rbx), %rax
	leaq	328(%rbx), %rdx
	jmp	.L794
.L797:
	movq	136(%rbx), %rax
	leaq	136(%rbx), %rdx
	jmp	.L798
.L822:
	movq	128(%rbx), %rdi
	leaq	136(%rbx), %rsi
	call	_ZN10primesieve10MemoryPool9addBucketERPNS_12SievingPrimeE
	movq	136(%rbx), %rax
	movq	432(%rbx), %rsi
	jmp	.L801
.L818:
	movq	320(%rbx), %rdi
	jmp	.L813
.L821:
	movq	320(%rbx), %rdi
	leaq	328(%rbx), %rsi
	call	_ZN10primesieve10MemoryPool9addBucketERPNS_12SievingPrimeE
	movq	328(%rbx), %rax
	movq	432(%rbx), %rsi
	jmp	.L791
	.cfi_endproc
.LFE93:
	.size	_ZN10primesieve13SievingPrimes4fillEv, .-_ZN10primesieve13SievingPrimes4fillEv
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC57:
	.string	"cannot generate primes > 2^64"
.LC58:
	.string	"primesieve_iterator: "
	.section	.text.unlikely
.LCOLDB62:
	.text
.LHOTB62:
	.p2align 4
	.type	primesieve_generate_next_primes, @function
primesieve_generate_next_primes:
.LFB99:
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDA99
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	vxorps	%xmm4, %xmm4, %xmm4
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	subq	$136, %rsp
	.cfi_offset 15, -24
	.cfi_offset 14, -32
	.cfi_offset 13, -40
	.cfi_offset 12, -48
	.cfi_offset 3, -56
	movq	%rdi, -144(%rbp)
	vmovaps	%xmm4, -176(%rbp)
	movq	%fs:40, %rax
	movq	%rax, -56(%rbp)
	movq	40(%rdi), %rax
	movq	%rax, -136(%rbp)
	testq	%rax, %rax
	je	.L824
	movq	24(%rax), %rbx
	testq	%rbx, %rbx
	je	.L825
	movq	40(%rbx), %rax
	movq	32(%rbx), %r9
.L827:
	movq	-144(%rbp), %rsi
	movq	$0, 8(%rsi)
	.p2align 4,,10
	.p2align 3
.L968:
	subq	%r9, %rax
	movq	432(%rbx), %r15
	sarq	$3, %rax
	movq	%rax, %rdx
	cmpq	%rax, %r15
	jnb	.L1125
	xorl	%r12d, %r12d
	movq	416(%rbx), %r14
	vzeroupper
.L956:
	movq	-136(%rbp), %rax
	movq	%rbx, -152(%rbp)
	movq	%rdx, %r13
	movq	%r9, -128(%rbp)
	movq	32(%rax), %rsi
	movq	40(%rax), %rax
	subq	%rsi, %rax
	movq	%rsi, %rcx
	sarq	$3, %rax
	movq	%rax, -120(%rbp)
	movq	%r15, %rax
	movq	%r12, %r15
	movq	%rax, %r12
	jmp	.L965
	.p2align 4,,10
	.p2align 3
.L1126:
	cmpq	%r13, %r12
	jnb	.L1108
	movq	-136(%rbp), %rax
	movq	32(%rax), %rcx
.L965:
	movq	%r13, %rbx
	movl	$256, %eax
	movq	-120(%rbp), %r8
	leaq	(%rcx,%r15,8), %rcx
	subq	%r12, %rbx
	movq	%r14, %rdx
	leaq	-104(%rbp), %r9
	cmpq	%rax, %rbx
	cmova	%rax, %rbx
	movq	-128(%rbp), %rax
	subq	%r15, %r8
	leaq	(%rax,%r12,8), %rdi
	movl	$1024, %eax
	movq	%rbx, %rsi
	cmpq	%rax, %r8
	cmova	%rax, %r8
	call	_ZN12_GLOBAL__N_1L18sieveWordsToPrimesEPKmmmPmmS2_
	addq	-104(%rbp), %r15
	imulq	$240, %rax, %rcx
	addq	%rax, %r12
	addq	%rcx, %r14
	cmpq	%rbx, %rax
	jnb	.L1126
.L1108:
	movq	%r12, %rax
	movq	-152(%rbp), %rbx
	movq	%r15, %r12
	movq	%rax, %r15
.L957:
	movq	-144(%rbp), %rax
	movq	%r14, 416(%rbx)
	movq	%r15, 432(%rbx)
	movq	%r12, 8(%rax)
	testq	%r12, %r12
	jne	.L967
	movq	40(%rbx), %rax
	movq	32(%rbx), %r9
	jmp	.L968
	.p2align 4,,10
	.p2align 3
.L1125:
	cmpb	$0, 408(%rbx)
	je	.L1127
.L843:
	movq	8(%rbx), %r13
.L888:
	movq	16(%rbx), %rdx
	cmpq	%r13, %rdx
	jb	.L1128
	cmpq	$-1, %r13
	je	.L1100
	movq	-136(%rbp), %rax
	movq	-144(%rbp), %rsi
	movq	32(%rax), %rax
	cmpq	$0, 8(%rsi)
	movq	$0, (%rsi)
	movq	%rax, 32(%rsi)
	je	.L1129
	vzeroupper
.L823:
	movq	-56(%rbp), %rax
	subq	%fs:40, %rax
	jne	.L1130
	addq	$136, %rsp
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	.cfi_remember_state
	.cfi_def_cfa 7, 8
	ret
	.p2align 4,,10
	.p2align 3
.L1127:
	.cfi_restore_state
	movq	(%rbx), %r14
	movq	8(%rbx), %r13
	cmpq	$719, %r14
	ja	.L844
	xorl	%r12d, %r12d
	cmpq	$1, %r14
	jbe	.L845
	leaq	_ZN12_GLOBAL__N_1L7primePiE(%rip), %rax
	movzbl	-1(%rax,%r14), %r12d
.L845:
	movl	$128, %edx
	cmpq	$718, %r13
	ja	.L846
	leaq	_ZN12_GLOBAL__N_1L7primePiE(%rip), %rax
	movzbl	(%rax,%r13), %edx
.L846:
	movq	-144(%rbp), %rax
	subq	%r12, %rdx
	movq	%rdx, %r13
	movq	%rdx, 8(%rax)
	movq	8(%rbx), %r14
	cmpq	$720, %r14
	ja	.L847
	movq	-136(%rbp), %rax
	movq	32(%rax), %r14
	movq	40(%rax), %rax
	movq	%rax, -120(%rbp)
	subq	%r14, %rax
	sarq	$3, %rax
	cmpq	%rdx, %rax
	jb	.L848
.L1116:
	leaq	0(,%r13,8), %rdx
.L849:
	leaq	_ZN12_GLOBAL__N_1L11smallPrimesE(%rip), %rax
	leaq	(%rax,%r12,8), %rsi
	cmpq	$8, %rdx
	jle	.L874
	movq	%r14, %rdi
	vzeroupper
	call	memmove@PLT
	movq	(%rbx), %r14
	movq	8(%rbx), %r13
	jmp	.L875
.L1128:
	movq	24(%rbx), %rax
	testq	%rax, %rax
	js	.L926
	vmovapd	-176(%rbp), %xmm6
	vcvtsi2sdq	%rax, %xmm6, %xmm0
.L927:
	vsqrtsd	%xmm0, %xmm0, %xmm0
	vmovsd	.LC10(%rip), %xmm1
	vcomisd	%xmm1, %xmm0
	jnb	.L928
	vcvttsd2siq	%xmm0, %r14
.L929:
	movl	$4294967295, %ecx
	cmpq	%rcx, %r14
	cmova	%rcx, %r14
	movq	%r14, %rcx
	imulq	%r14, %rcx
	cmpq	%rcx, %rax
	jb	.L931
	movq	%rax, %rsi
	leaq	(%r14,%r14), %rdi
	subq	%rcx, %rsi
	cmpq	%rsi, %rdi
	jb	.L933
.L932:
	movq	424(%rbx), %r13
	movq	$0, 432(%rbx)
	movq	%rdx, 416(%rbx)
	testq	%r13, %r13
	jne	.L1109
	leaq	488(%rbx), %r13
	vzeroupper
	jmp	.L935
	.p2align 4,,10
	.p2align 3
.L936:
	movq	%r13, %rdi
.LEHB9:
	call	_ZN10primesieve13SievingPrimes4fillEv
.L935:
	movq	896(%rbx), %rax
	cmpq	904(%rbx), %rax
	jnb	.L936
	leaq	1(%rax), %rdx
	movq	%rdx, 896(%rbx)
	movq	936(%rbx,%rax,8), %r13
	movq	%r13, 424(%rbx)
.L934:
	cmpq	%r13, %r14
	jb	.L955
	movabsq	$-8608480567731124087, %r15
	leaq	_ZN10primesieve11wheel30InitE(%rip), %r12
	.p2align 4,,10
	.p2align 3
.L954:
	movq	16(%rbx), %rax
	xorl	%edx, %edx
	movq	%r13, %r8
	leaq	6(%rax), %rsi
	movq	%rsi, %rax
	divq	%r13
	incq	%rax
	cmpq	%r13, %rax
	cmovb	%r13, %rax
	imulq	%rax, %r8
	movq	%rax, %rcx
	cmpq	%rsi, %r8
	setb	%al
	cmpq	%r13, 64(%rbx)
	jb	.L1131
	cmpq	%r13, 56(%rbx)
	jnb	.L939
	movq	288(%rbx), %rdi
	cmpq	%r8, %rdi
	jb	.L938
	testb	%al, %al
	jne	.L938
	movq	%rcx, %rax
	subq	%r8, %rdi
	mulq	%r15
	movq	%rcx, %rax
	shrq	$4, %rdx
	imulq	$30, %rdx, %rdx
	subq	%rdx, %rax
	leaq	(%r12,%rax,2), %rcx
	movzbl	(%rcx), %eax
	imulq	%r13, %rax
	cmpq	%rax, %rdi
	jb	.L938
	movq	%r8, %rdx
	movzbl	1(%rcx), %ecx
	leaq	280(%rbx), %rdi
	subq	%rsi, %rdx
	addq	%rdx, %rax
	mulq	%r15
	movq	%r13, %rax
	shrq	$4, %rdx
	movq	%rdx, -120(%rbp)
	mulq	%r15
	shrq	$4, %rdx
	imulq	$30, %rdx, %rax
	movq	%r13, %rdx
	subq	%rax, %rdx
	leaq	_ZN10primesieve5WheelILi30ELi8ELi6EXadL_ZNS_11wheel30InitEEEE13wheelOffsets_E(%rip), %rax
	addq	(%rax,%rdx,8), %rcx
	movq	280(%rbx), %rax
	leaq	_ZN10primesieve9EratSmall17storeSievingPrimeEmmm(%rip), %rdx
	movq	%rcx, -128(%rbp)
	movq	16(%rax), %rax
	cmpq	%rdx, %rax
	je	.L1132
	leaq	_ZN10primesieve10EratMedium17storeSievingPrimeEmmm(%rip), %rdx
	cmpq	%rdx, %rax
	jne	.L948
	movb	$1, 312(%rbx)
	cmpq	%r13, 304(%rbx)
	jnb	.L1133
	movq	328(%rbx), %rcx
	leaq	328(%rbx), %rax
	movq	%rax, -152(%rbp)
	testl	$8191, %ecx
	je	.L1134
.L951:
	movq	-152(%rbp), %rsi
	leaq	8(%rcx), %rax
	movq	%rax, (%rsi)
.L1119:
	movl	-128(%rbp), %eax
	sall	$23, %eax
	orl	-120(%rbp), %eax
	movl	%eax, (%rcx)
	movabsq	$-8608480567731124087, %rax
	mulq	%r13
	shrq	$4, %rdx
	movl	%edx, 4(%rcx)
	jmp	.L938
	.p2align 5
	.p2align 4,,10
	.p2align 3
.L931:
	decq	%r14
	movq	%r14, %rcx
	imulq	%r14, %rcx
	cmpq	%rcx, %rax
	jnb	.L932
	decq	%r14
	movq	%r14, %rcx
	imulq	%r14, %rcx
	cmpq	%rcx, %rax
	jb	.L931
	jmp	.L932
	.p2align 5
	.p2align 4,,10
	.p2align 3
.L933:
	incq	%r14
	movq	%rax, %rcx
	movq	%r14, %rsi
	imulq	%r14, %rsi
	subq	%rsi, %rcx
	leaq	(%r14,%r14), %rsi
	cmpq	%rcx, %rsi
	jb	.L933
	jmp	.L932
	.p2align 4,,10
	.p2align 3
.L939:
	movq	96(%rbx), %rdi
	cmpq	%r8, %rdi
	jb	.L938
	testb	%al, %al
	jne	.L938
	movq	%rcx, %rax
	subq	%r8, %rdi
	mulq	%r15
	movq	%rcx, %rax
	shrq	$4, %rdx
	imulq	$30, %rdx, %rdx
	subq	%rdx, %rax
	leaq	(%r12,%rax,2), %rcx
	movzbl	(%rcx), %eax
	imulq	%r13, %rax
	cmpq	%rax, %rdi
	jb	.L938
	movq	%r8, %rdx
	movzbl	1(%rcx), %ecx
	leaq	88(%rbx), %rdi
	subq	%rsi, %rdx
	addq	%rdx, %rax
	mulq	%r15
	movq	%r13, %rax
	shrq	$4, %rdx
	movq	%rdx, -120(%rbp)
	mulq	%r15
	shrq	$4, %rdx
	imulq	$30, %rdx, %rax
	movq	%r13, %rdx
	subq	%rax, %rdx
	leaq	_ZN10primesieve5WheelILi30ELi8ELi6EXadL_ZNS_11wheel30InitEEEE13wheelOffsets_E(%rip), %rax
	addq	(%rax,%rdx,8), %rcx
	movq	88(%rbx), %rax
	leaq	_ZN10primesieve9EratSmall17storeSievingPrimeEmmm(%rip), %rdx
	movq	%rcx, -128(%rbp)
	movq	16(%rax), %rax
	cmpq	%rdx, %rax
	je	.L1135
	leaq	_ZN10primesieve10EratMedium17storeSievingPrimeEmmm(%rip), %rdx
	cmpq	%rdx, %rax
	je	.L1136
.L948:
	movq	-120(%rbp), %rdx
	movq	%r13, %rsi
	call	*%rax
	.p2align 4,,10
	.p2align 3
.L938:
	leaq	488(%rbx), %r13
	jmp	.L952
	.p2align 4,,10
	.p2align 3
.L953:
	movq	%r13, %rdi
	call	_ZN10primesieve13SievingPrimes4fillEv
.L952:
	movq	896(%rbx), %rax
	cmpq	904(%rbx), %rax
	jnb	.L953
	leaq	1(%rax), %rdx
	movq	%rdx, 896(%rbx)
	movq	936(%rbx,%rax,8), %r13
	movq	%r13, 424(%rbx)
	cmpq	%r13, %r14
	jnb	.L954
.L955:
	movq	%rbx, %rdi
	call	_ZN10primesieve4Erat12sieveSegmentEv
	movq	-144(%rbp), %rax
	movq	32(%rbx), %r9
	movq	432(%rbx), %r15
	movq	416(%rbx), %r14
	movq	8(%rax), %r12
	movq	40(%rbx), %rax
	subq	%r9, %rax
	sarq	$3, %rax
	movq	%rax, %rdx
	cmpq	%rax, %r15
	jb	.L956
	jmp	.L957
	.p2align 4,,10
	.p2align 3
.L1131:
	movq	216(%rbx), %rdi
	cmpq	%r8, %rdi
	jb	.L938
	testb	%al, %al
	jne	.L938
	movabsq	$5621864860559101445, %rax
	subq	%r8, %rdi
	mulq	%rcx
	movq	%rcx, %rax
	shrq	$6, %rdx
	imulq	$210, %rdx, %rdx
	subq	%rdx, %rax
	leaq	_ZN10primesieve12wheel210InitE(%rip), %rdx
	leaq	(%rdx,%rax,2), %r9
	movzbl	(%r9), %ecx
	imulq	%r13, %rcx
	cmpq	%rcx, %rdi
	jb	.L938
	movabsq	$-8608480567731124087, %r10
	movq	%r13, %rax
	movzbl	1(%r9), %r9d
	leaq	208(%rbx), %rdi
	mulq	%r10
	shrq	$4, %rdx
	imulq	$30, %rdx, %rax
	movq	%r13, %rdx
	subq	%rax, %rdx
	leaq	_ZN10primesieve5WheelILi210ELi48ELi10EXadL_ZNS_12wheel210InitEEEE13wheelOffsets_E(%rip), %rax
	addq	(%rax,%rdx,8), %r9
	movq	%r8, %rdx
	subq	%rsi, %rdx
	movq	%r13, %rsi
	leaq	(%rdx,%rcx), %rax
	movq	%r9, %rcx
	mulq	%r10
	movq	208(%rbx), %rax
	shrq	$4, %rdx
	call	*16(%rax)
	jmp	.L938
.L844:
	cmpq	%r14, %r13
	jnb	.L1137
.L877:
	movl	$64, %r12d
.L884:
	movq	-136(%rbp), %rax
	movq	32(%rax), %r15
	movq	40(%rax), %rax
	movq	%rax, -120(%rbp)
	subq	%r15, %rax
	sarq	$3, %rax
	cmpq	%r12, %rax
	jb	.L1138
.L875:
	movl	$721, %eax
	movb	$1, 408(%rbx)
	cmpq	%rax, %r14
	cmovnb	%r14, %rax
	movq	%rax, %rsi
	cmpq	%rax, %r13
	jb	.L888
	cmpq	$-1, %r14
	je	.L888
	movq	16+_ZN10primesieve7cpuInfoE(%rip), %rcx
	movl	$262144, %r15d
	leaq	-4096(%rcx), %rax
	cmpq	$1073737728, %rax
	jbe	.L1139
.L889:
	movq	%rsi, (%rbx)
	leaq	440(%rbx), %r12
	movq	%r15, %rsi
	movq	%rbx, %rdi
	movq	%r12, %rdx
	vzeroupper
	call	_ZN10primesieve4Erat14initAlgorithmsEmRNS_10MemoryPoolE
	movq	8(%rbx), %r13
	testq	%r13, %r13
	js	.L896
	vmovapd	-176(%rbp), %xmm3
	vcvtsi2sdq	%r13, %xmm3, %xmm0
.L897:
	vsqrtsd	%xmm0, %xmm0, %xmm0
	vmovsd	.LC10(%rip), %xmm5
	vmovsd	%xmm5, -120(%rbp)
	vcomisd	%xmm5, %xmm0
	jnb	.L898
	vcvttsd2siq	%xmm0, %r14
.L899:
	movl	$4294967295, %eax
	cmpq	%rax, %r14
	cmova	%rax, %r14
	movq	%r14, %rax
	imulq	%r14, %rax
	cmpq	%rax, %r13
	jb	.L901
	movq	%r13, %rdx
	leaq	(%r14,%r14), %rcx
	subq	%rax, %rdx
	cmpq	%rdx, %rcx
	jb	.L903
.L902:
	cmpq	$164, %r14
	jbe	.L1140
	movq	$165, 488(%rbx)
	leaq	488(%rbx), %rdi
	movq	%r12, %rdx
	movq	%r15, %rsi
	movq	%r14, 496(%rbx)
	call	_ZN10primesieve4Erat14initAlgorithmsEmRNS_10MemoryPoolE
	movq	504(%rbx), %rax
	movq	$165, 920(%rbx)
	movq	%rax, 912(%rbx)
	cmpq	$27224, %r14
	jbe	.L843
	movq	496(%rbx), %rax
	testq	%rax, %rax
	js	.L906
	vmovapd	-176(%rbp), %xmm7
	vcvtsi2sdq	%rax, %xmm7, %xmm0
.L907:
	vsqrtsd	%xmm0, %xmm0, %xmm0
	vcomisd	-120(%rbp), %xmm0
	jnb	.L908
	vcvttsd2siq	%xmm0, %r13
.L909:
	movl	$4294967295, %edx
	cmpq	%rdx, %r13
	cmova	%rdx, %r13
	movq	%r13, %rdx
	imulq	%r13, %rdx
	cmpq	%rdx, %rax
	jb	.L911
	movq	%rax, %rcx
	leaq	(%r13,%r13), %rsi
	leaq	1(%r13), %r12
	subq	%rdx, %rcx
	cmpq	%rcx, %rsi
	jb	.L913
.L912:
	movq	1968(%rbx), %rax
	movq	1960(%rbx), %r14
	movq	%rax, %rsi
	subq	%r14, %rsi
	movq	%rsi, -120(%rbp)
	cmpq	%r12, %rsi
	jnb	.L914
	movq	1976(%rbx), %rax
	subq	%r14, %rax
	movq	%rax, -128(%rbp)
	cmpq	%r12, %rax
	jb	.L1141
.L915:
	leaq	(%r14,%r12), %rax
	movq	%rax, 1968(%rbx)
.L919:
	subq	%r14, %rax
	movl	$1, %esi
	movq	%r14, %rdi
	movq	%rax, %rdx
	call	memset@PLT
.L921:
	movl	$9, %eax
	movl	$3, %edx
	cmpq	$8, %r13
	ja	.L922
	jmp	.L843
	.p2align 5
	.p2align 4,,10
	.p2align 3
.L923:
	addq	$2, %rdx
	movq	%rdx, %rax
	imulq	%rdx, %rax
	cmpq	%rax, %r13
	jb	.L843
.L922:
	cmpb	$0, (%r14,%rdx)
	je	.L923
	cmpq	%rax, %r13
	jb	.L923
	leaq	(%rdx,%rdx), %rcx
	.p2align 4
	.p2align 4,,10
	.p2align 3
.L924:
	movb	$0, (%r14,%rax)
	addq	%rcx, %rax
	cmpq	%rax, %r13
	jnb	.L924
	jmp	.L923
.L967:
	movq	%rax, %rsi
	movq	-136(%rbp), %rax
	movq	32(%rax), %rax
	movq	$0, (%rsi)
	movq	%rax, 32(%rsi)
	jmp	.L823
.L1109:
	vzeroupper
	jmp	.L934
.L928:
	vsubsd	%xmm1, %xmm0, %xmm0
	vcvttsd2siq	%xmm0, %r14
	btcq	$63, %r14
	jmp	.L929
	.p2align 5
	.p2align 4,,10
	.p2align 3
.L901:
	decq	%r14
	movq	%r14, %rax
	imulq	%r14, %rax
	cmpq	%rax, %r13
	jnb	.L902
	decq	%r14
	movq	%r14, %rax
	imulq	%r14, %rax
	cmpq	%rax, %r13
	jb	.L901
	jmp	.L902
.L903:
	incq	%r14
	movq	%r13, %rax
	movq	%r14, %rdx
	imulq	%r14, %rdx
	subq	%rdx, %rax
	leaq	(%r14,%r14), %rdx
	cmpq	%rax, %rdx
	jb	.L903
	jmp	.L902
.L1137:
	testq	%r13, %r13
	js	.L878
	vmovapd	-176(%rbp), %xmm4
	vcvtsi2sdq	%r13, %xmm4, %xmm0
.L879:
	vzeroupper
	call	log@PLT
	movq	%r13, %rax
	vmovapd	%xmm0, %xmm1
	subq	%r14, %rax
	js	.L880
	vmovapd	-176(%rbp), %xmm7
	vcvtsi2sdq	%rax, %xmm7, %xmm0
.L881:
	vsubsd	.LC54(%rip), %xmm1, %xmm1
	vdivsd	%xmm1, %xmm0, %xmm0
	vaddsd	.LC55(%rip), %xmm0, %xmm0
	vcomisd	.LC56(%rip), %xmm0
	ja	.L877
	vmovsd	.LC10(%rip), %xmm1
	vcomisd	%xmm1, %xmm0
	jnb	.L885
	vcvttsd2siq	%xmm0, %rax
.L886:
	cmpq	$-65, %rax
	ja	.L877
	leaq	64(%rax), %r12
	movl	$1024, %eax
	cmpq	%rax, %r12
	cmova	%rax, %r12
	jmp	.L884
.L847:
	leaq	64(%rdx), %r15
	movq	(%rbx), %rdx
	movl	$64, %eax
	cmpq	%rdx, %r14
	jb	.L855
	testq	%r14, %r14
	js	.L856
	vmovapd	-176(%rbp), %xmm6
	vcvtsi2sdq	%r14, %xmm6, %xmm0
.L857:
	movq	%rdx, -120(%rbp)
	vzeroupper
	call	log@PLT
	vmovapd	%xmm0, %xmm1
	subq	-120(%rbp), %r14
	js	.L858
	vmovapd	-176(%rbp), %xmm2
	vcvtsi2sdq	%r14, %xmm2, %xmm0
.L859:
	vsubsd	.LC54(%rip), %xmm1, %xmm1
	vdivsd	%xmm1, %xmm0, %xmm0
	vaddsd	.LC55(%rip), %xmm0, %xmm0
	vcomisd	.LC56(%rip), %xmm0
	ja	.L1142
	vmovsd	.LC10(%rip), %xmm1
	vcomisd	%xmm1, %xmm0
	jnb	.L864
	vcvttsd2siq	%xmm0, %rax
.L865:
	addq	$64, %rax
.L855:
	movl	$1024, %edx
	cmpq	%rdx, %rax
	cmovbe	%rax, %rdx
	cmpq	%r15, %rax
	cmovnb	%rdx, %r15
.L867:
	cmpq	%r15, %r13
	cmovnb	%r13, %r15
.L863:
	movq	-136(%rbp), %rax
	movq	32(%rax), %r14
	movq	40(%rax), %rax
	movq	%rax, -120(%rbp)
	subq	%r14, %rax
	sarq	$3, %rax
	cmpq	%r15, %rax
	jnb	.L1116
	movq	-136(%rbp), %rax
	movq	%r14, 40(%rax)
	movq	48(%rax), %rax
	movq	%rax, -120(%rbp)
	subq	%r14, %rax
	movq	%rax, -128(%rbp)
	sarq	$3, %rax
	cmpq	%r15, %rax
	jb	.L1143
.L869:
	movq	-136(%rbp), %rsi
	leaq	(%r14,%r15,8), %rax
	movq	%rax, 40(%rsi)
	jmp	.L1116
.L1136:
	movb	$1, 120(%rbx)
	cmpq	%r13, 112(%rbx)
	jnb	.L1144
	leaq	136(%rbx), %rax
	movq	136(%rbx), %rcx
	movq	%rax, -152(%rbp)
.L950:
	testl	$8191, %ecx
	jne	.L951
	movq	128(%rbx), %rdi
	movq	-152(%rbp), %rsi
	call	_ZN10primesieve10MemoryPool9addBucketERPNS_12SievingPrimeE
.L1122:
	movq	-152(%rbp), %rax
	movq	(%rax), %rcx
	jmp	.L951
.L824:
	movl	$2040, %edi
	call	_Znwm@PLT
	movq	-144(%rbp), %rdx
	movq	%rax, %rsi
	movq	%rax, -136(%rbp)
	vpxor	%xmm0, %xmm0, %xmm0
	movq	$0, 8(%rsi)
	movq	16(%rdx), %rax
	movb	$1, 16(%rsi)
	movq	%rsi, 40(%rdx)
	movq	%rax, (%rsi)
	vmovdqu	%ymm0, 24(%rsi)
.L825:
	movq	-136(%rbp), %rsi
	movq	-144(%rbp), %rax
	cmpb	$0, 16(%rsi)
	movq	24(%rax), %rbx
	movq	(%rsi), %rax
	je	.L1145
.L828:
	movq	-144(%rbp), %rsi
	movq	%rax, 16(%rsi)
	movq	-136(%rbp), %rsi
	movb	$0, 16(%rsi)
	movq	8(%rsi), %rsi
	leaq	0(,%rsi,4), %rdx
	testq	%rax, %rax
	js	.L829
	vmovapd	-176(%rbp), %xmm6
	vcvtsi2sdq	%rax, %xmm6, %xmm0
.L830:
	vsqrtsd	%xmm0, %xmm0, %xmm0
	vmovsd	.LC10(%rip), %xmm7
	vmovsd	%xmm7, -120(%rbp)
	vcomisd	%xmm7, %xmm0
	jnb	.L831
	vcvttsd2siq	%xmm0, %rax
.L832:
	movl	$719, %ecx
	movq	-136(%rbp), %rsi
	cmpq	%rcx, %rax
	cmovb	%rcx, %rax
	movabsq	$1152921504606846976, %rcx
	cmpq	%rcx, %rdx
	cmovbe	%rdx, %rcx
	cmpq	%rax, %rdx
	cmovnb	%rcx, %rax
	movq	%rax, 8(%rsi)
	movq	-144(%rbp), %rsi
	movq	16(%rsi), %rdx
	cmpq	$-1, %rbx
	je	.L834
	cmpq	%rdx, %rbx
	jnb	.L1146
.L834:
	movq	%rax, %rcx
	notq	%rcx
	cmpq	%rcx, %rdx
	jnb	.L841
	addq	%rdx, %rax
.L840:
	movq	-136(%rbp), %rsi
	movq	-144(%rbp), %rdx
	vpxor	%xmm2, %xmm2, %xmm2
	vpxor	%xmm1, %xmm1, %xmm1
	leaq	16+_ZTVN10primesieve10EratMediumE(%rip), %rdi
	xorl	%r9d, %r9d
	movq	%rax, (%rsi)
	leaq	56(%rsi), %rbx
	vmovq	16(%rdx), %xmm0
	movq	$0, 104(%rsi)
	leaq	16+_ZTVN10primesieve7EratBigE(%rip), %rdx
	vmovdqu	%ymm2, 112(%rsi)
	vpinsrq	$1, %rax, %xmm0, %xmm0
	movq	%rsi, %rax
	vmovdqu	%xmm0, 56(%rsi)
	vmovdqa	.LC52(%rip), %xmm0
	vmovdqu	%xmm0, 72(%rsi)
	vpxor	%xmm0, %xmm0, %xmm0
	vmovdqu	%xmm0, 88(%rsi)
	leaq	16+_ZTVN10primesieve9EratSmallE(%rip), %rsi
	movq	%rsi, 144(%rax)
	movq	$0, 168(%rax)
	movb	$0, 176(%rax)
	movq	%rdx, 264(%rax)
	movq	%rdi, 336(%rax)
	movq	$0, 360(%rax)
	movb	$0, 368(%rax)
	movq	$0, 392(%rax)
	movb	$0, 464(%rax)
	movq	$-1, 488(%rax)
	movq	$0, 496(%rax)
	vmovdqu	%xmm0, 152(%rax)
	vmovdqu	%xmm0, 184(%rax)
	vmovdqu	%ymm1, 200(%rax)
	vmovdqu	%ymm1, 232(%rax)
	vmovdqu	%ymm2, 272(%rax)
	vmovdqu	%ymm2, 304(%rax)
	vmovdqu	%xmm0, 344(%rax)
	vmovdqu	%xmm0, 376(%rax)
	vmovdqu	%ymm1, 400(%rax)
	vmovdqu	%ymm1, 432(%rax)
	vmovdqu	%xmm0, 472(%rax)
	vmovdqu	%xmm0, 504(%rax)
	vmovdqa	.LC53(%rip), %ymm3
	movq	$0, 536(%rax)
	movq	$0, 592(%rax)
	movq	%rsi, 632(%rax)
	movq	$0, 656(%rax)
	movb	$0, 664(%rax)
	movq	%rdx, 752(%rax)
	movq	%rdi, 824(%rax)
	movq	$0, 848(%rax)
	movb	$0, 856(%rax)
	movq	$0, 880(%rax)
	movq	$-1, 984(%rax)
	movq	$0, 2032(%rax)
	movq	%rbx, 24(%rax)
	vmovdqu	%xmm0, 520(%rax)
	vmovdqu	%ymm3, 544(%rax)
	vmovdqu	%xmm0, 576(%rax)
	vmovdqu	%ymm2, 600(%rax)
	vmovdqu	%xmm0, 640(%rax)
	vmovdqu	%xmm0, 672(%rax)
	vmovdqu	%ymm1, 688(%rax)
	vmovdqu	%ymm1, 720(%rax)
	vmovdqu	%ymm2, 760(%rax)
	vmovdqu	%ymm2, 792(%rax)
	vmovdqu	%xmm0, 832(%rax)
	vmovdqu	%xmm0, 864(%rax)
	vmovdqu	%ymm1, 888(%rax)
	vmovdqu	%ymm1, 920(%rax)
	vmovdqu	%ymm2, 952(%rax)
	vmovdqu	%xmm0, 2016(%rax)
	xorl	%eax, %eax
	jmp	.L827
.L926:
	movq	%rax, %rcx
	movq	%rax, %rsi
	vmovapd	-176(%rbp), %xmm3
	shrq	%rcx
	andl	$1, %esi
	orq	%rsi, %rcx
	vcvtsi2sdq	%rcx, %xmm3, %xmm0
	vaddsd	%xmm0, %xmm0, %xmm0
	jmp	.L927
.L1138:
	movq	-136(%rbp), %rax
	movq	%r15, 40(%rax)
	movq	48(%rax), %rax
	subq	%r15, %rax
	movq	%rax, -120(%rbp)
	sarq	$3, %rax
	cmpq	%r12, %rax
	jb	.L1147
.L887:
	movq	-136(%rbp), %rsi
	leaq	(%r15,%r12,8), %rax
	movq	%rax, 40(%rsi)
	jmp	.L875
.L898:
	vsubsd	-120(%rbp), %xmm0, %xmm0
	vcvttsd2siq	%xmm0, %r14
	btcq	$63, %r14
	jmp	.L899
.L1145:
	addq	$1, %rax
	movq	$-1, %rdx
	cmovc	%rdx, %rax
	jmp	.L828
.L1133:
	movq	336(%rbx), %rcx
	leaq	336(%rbx), %rax
	movq	%rax, -152(%rbp)
	testl	$8191, %ecx
	jne	.L951
.L1134:
	movq	320(%rbx), %rdi
	movq	-152(%rbp), %rsi
	call	_ZN10primesieve10MemoryPool9addBucketERPNS_12SievingPrimeE
	jmp	.L1122
.L1144:
	leaq	144(%rbx), %rax
	movq	144(%rbx), %rcx
	movq	%rax, -152(%rbp)
	jmp	.L950
.L829:
	movq	%rax, %rcx
	vmovapd	-176(%rbp), %xmm3
	andl	$1, %eax
	shrq	%rcx
	orq	%rax, %rcx
	vcvtsi2sdq	%rcx, %xmm3, %xmm0
	vaddsd	%xmm0, %xmm0, %xmm0
	jmp	.L830
.L911:
	movq	%r13, %r12
	decq	%r13
	movq	%r13, %rdx
	imulq	%r13, %rdx
	cmpq	%rdx, %rax
	jb	.L911
	jmp	.L912
.L913:
	movq	%r13, %rsi
	incq	%r13
	movq	%rax, %rdx
	movq	%r13, %rcx
	imulq	%r13, %rcx
	subq	%rcx, %rdx
	leaq	(%r13,%r13), %rcx
	cmpq	%rdx, %rcx
	jb	.L913
	leaq	2(%rsi), %r12
	jmp	.L912
.L885:
	vsubsd	%xmm1, %xmm0, %xmm0
	vcvttsd2siq	%xmm0, %rax
	btcq	$63, %rax
	jmp	.L886
.L856:
	movq	%r14, %rax
	movq	%r14, %rcx
	vmovapd	-176(%rbp), %xmm7
	shrq	%rax
	andl	$1, %ecx
	orq	%rcx, %rax
	vcvtsi2sdq	%rax, %xmm7, %xmm0
	vaddsd	%xmm0, %xmm0, %xmm0
	jmp	.L857
.L1132:
	movq	328(%rbx), %rcx
	movb	$1, 312(%rbx)
	testl	$8191, %ecx
	je	.L1148
.L941:
	leaq	8(%rcx), %rax
	movq	%rax, 328(%rbx)
	jmp	.L1119
.L1135:
	movq	136(%rbx), %rcx
	movb	$1, 120(%rbx)
	testl	$8191, %ecx
	je	.L1149
.L947:
	leaq	8(%rcx), %rax
	movq	%rax, 136(%rbx)
	jmp	.L1119
.L880:
	movq	%rax, %rdx
	vmovapd	-176(%rbp), %xmm2
	andl	$1, %eax
	shrq	%rdx
	orq	%rax, %rdx
	vcvtsi2sdq	%rdx, %xmm2, %xmm0
	vaddsd	%xmm0, %xmm0, %xmm0
	jmp	.L881
.L878:
	movq	%r13, %rax
	movq	%r13, %rdx
	vmovapd	-176(%rbp), %xmm6
	shrq	%rax
	andl	$1, %edx
	orq	%rdx, %rax
	vcvtsi2sdq	%rax, %xmm6, %xmm0
	vaddsd	%xmm0, %xmm0, %xmm0
	jmp	.L879
.L896:
	movq	%r13, %rax
	movq	%r13, %rdx
	vmovapd	-176(%rbp), %xmm4
	shrq	%rax
	andl	$1, %edx
	orq	%rdx, %rax
	vcvtsi2sdq	%rax, %xmm4, %xmm0
	vaddsd	%xmm0, %xmm0, %xmm0
	jmp	.L897
.L831:
	vsubsd	-120(%rbp), %xmm0, %xmm0
	vcvttsd2siq	%xmm0, %rax
	btcq	$63, %rax
	jmp	.L832
.L1146:
	testq	%rbx, %rbx
	js	.L835
	vmovapd	-176(%rbp), %xmm3
	vcvtsi2sdq	%rbx, %xmm3, %xmm0
.L836:
	vmaxsd	.LC51(%rip), %xmm0, %xmm0
	vzeroupper
	call	log@PLT
	vmulsd	%xmm0, %xmm0, %xmm0
	vcomisd	-120(%rbp), %xmm0
	jnb	.L837
	vcvttsd2siq	%xmm0, %rax
.L838:
	movq	%rax, %rdx
	addq	%rbx, %rax
	notq	%rdx
	cmpq	%rdx, %rbx
	jb	.L840
.L841:
	movq	$-1, %rax
	jmp	.L840
.L848:
	movq	-136(%rbp), %rax
	movq	%r14, 40(%rax)
	movq	48(%rax), %rax
	subq	%r14, %rax
	movq	%rax, -120(%rbp)
	sarq	$3, %rax
	cmpq	%rdx, %rax
	jb	.L1150
.L850:
	movq	-136(%rbp), %rsi
	leaq	0(,%r13,8), %rdx
	leaq	(%r14,%rdx), %rax
	movq	%rax, 40(%rsi)
	jmp	.L849
	.p2align 4,,10
	.p2align 3
.L1129:
	movq	-136(%rbp), %rax
	movq	24(%rax), %rbx
	testq	%rbx, %rbx
	je	.L825
	movq	1960(%rbx), %rdi
	testq	%rdi, %rdi
	je	.L971
	movq	1976(%rbx), %rsi
	subq	%rdi, %rsi
	vzeroupper
	call	_ZdlPvm@PLT
.L971:
	movq	744(%rbx), %rdi
	testq	%rdi, %rdi
	je	.L972
	movq	760(%rbx), %rsi
	subq	%rdi, %rsi
	vzeroupper
	call	_ZdlPvm@PLT
.L972:
	movq	520(%rbx), %rdi
	testq	%rdi, %rdi
	je	.L973
	movq	536(%rbx), %rsi
	subq	%rdi, %rsi
	vzeroupper
	call	_ZdlPvm@PLT
.L973:
	movq	472(%rbx), %r13
	movq	464(%rbx), %r14
	cmpq	%r14, %r13
	je	.L974
.L978:
	movq	-24(%r13), %rdi
	subq	$24, %r13
	testq	%rdi, %rdi
	je	.L975
	movq	16(%r13), %rsi
	subq	%rdi, %rsi
	vzeroupper
	call	_ZdlPvm@PLT
	cmpq	%r13, %r14
	jne	.L978
.L977:
	movq	464(%rbx), %r14
.L974:
	testq	%r14, %r14
	je	.L979
	movq	480(%rbx), %rsi
	movq	%r14, %rdi
	subq	%r14, %rsi
	vzeroupper
	call	_ZdlPvm@PLT
.L979:
	movq	256(%rbx), %rdi
	testq	%rdi, %rdi
	je	.L980
	movq	272(%rbx), %rsi
	subq	%rdi, %rsi
	vzeroupper
	call	_ZdlPvm@PLT
.L980:
	movq	32(%rbx), %rdi
	testq	%rdi, %rdi
	je	.L981
	movq	48(%rbx), %rsi
	subq	%rdi, %rsi
	vzeroupper
	call	_ZdlPvm@PLT
.L981:
	movq	-136(%rbp), %rax
	movq	$0, 24(%rax)
	jmp	.L825
.L975:
	cmpq	%r13, %r14
	jne	.L978
	jmp	.L977
.L874:
	jne	.L1117
	movq	(%rsi), %rax
	movq	%rax, (%r14)
.L1117:
	movq	(%rbx), %r14
	movq	8(%rbx), %r13
	jmp	.L875
.L858:
	movq	%r14, %rax
	vmovapd	-176(%rbp), %xmm3
	andl	$1, %r14d
	shrq	%rax
	orq	%r14, %rax
	vcvtsi2sdq	%rax, %xmm3, %xmm0
	vaddsd	%xmm0, %xmm0, %xmm0
	jmp	.L859
.L1148:
	movq	320(%rbx), %rdi
	leaq	328(%rbx), %rsi
	call	_ZN10primesieve10MemoryPool9addBucketERPNS_12SievingPrimeE
	movq	328(%rbx), %rcx
	jmp	.L941
.L1142:
	cmpq	$-65, %r13
	jbe	.L867
	movq	%r13, %r15
	jmp	.L863
.L914:
	cmpq	-120(%rbp), %r12
	jnb	.L920
	leaq	(%r14,%r12), %rax
	movq	%rax, 1968(%rbx)
.L920:
	cmpq	%rax, %r14
	jne	.L919
	jmp	.L921
.L864:
	vsubsd	%xmm1, %xmm0, %xmm0
	vcvttsd2siq	%xmm0, %rax
	btcq	$63, %rax
	jmp	.L865
.L908:
	vsubsd	-120(%rbp), %xmm0, %xmm0
	vcvttsd2siq	%xmm0, %r13
	btcq	$63, %r13
	jmp	.L909
.L1149:
	movq	128(%rbx), %rdi
	leaq	136(%rbx), %rsi
	call	_ZN10primesieve10MemoryPool9addBucketERPNS_12SievingPrimeE
	movq	136(%rbx), %rcx
	jmp	.L947
.L906:
	movq	%rax, %rdx
	movq	%rax, %rcx
	vmovapd	-176(%rbp), %xmm2
	shrq	%rdx
	andl	$1, %ecx
	orq	%rcx, %rdx
	vcvtsi2sdq	%rdx, %xmm2, %xmm0
	vaddsd	%xmm0, %xmm0, %xmm0
	jmp	.L907
.L1139:
	movq	24+_ZN10primesieve7cpuInfoE(%rip), %rdx
	movabsq	$1099511623680, %rdi
	shrq	$10, %rcx
	leaq	-4096(%rdx), %rax
	cmpq	%rax, %rdi
	jnb	.L1151
	movl	$8192, %eax
.L1118:
	cmpq	%rax, %rcx
	cmova	%rax, %rcx
	movl	$16, %eax
	cmpq	%rax, %rcx
	cmovb	%rax, %rcx
	salq	$10, %rcx
	movq	%rcx, %r15
	jmp	.L889
.L1151:
	movq	56+_ZN10primesieve7cpuInfoE(%rip), %rdi
	shrq	$10, %rdx
	leaq	-1(%rdi), %rax
	cmpq	$1048575, %rax
	jbe	.L1152
.L891:
	leaq	-1(%rdx), %rax
	movl	$1, %edx
	lzcntq	%rax, %rax
	notl	%eax
	shlx	%rax, %rdx, %rax
	cmpq	%rcx, %rax
	movl	$8192, %edx
	cmovb	%rcx, %rax
	salq	$3, %rcx
	cmpq	%rdx, %rcx
	cmova	%rdx, %rcx
	movl	$16, %edx
	cmpq	%rcx, %rax
	cmova	%rcx, %rax
	cmpq	%rdx, %rax
	cmovb	%rdx, %rax
	salq	$10, %rax
	movq	%rax, %r15
	jmp	.L889
.L1147:
	movl	$2, %edx
	addq	%rax, %rax
	cmpq	%rdx, %rax
	cmovb	%rdx, %rax
	cmpq	%r12, %rax
	cmovb	%r12, %rax
	salq	$3, %rax
	movq	%rax, -128(%rbp)
	movq	%rax, %rdi
	vzeroupper
	call	_Znwm@PLT
	movq	-136(%rbp), %rsi
	movq	%rax, %rdx
	movq	%rax, 32(%rsi)
	movq	-128(%rbp), %rax
	addq	%rdx, %rax
	movq	%rax, 48(%rsi)
	testq	%r15, %r15
	je	.L1010
	movq	-120(%rbp), %rsi
	movq	%r15, %rdi
	call	_ZdlPvm@PLT
	movq	-136(%rbp), %rsi
	movq	(%rbx), %r14
	movq	8(%rbx), %r13
	movq	32(%rsi), %r15
	jmp	.L887
.L835:
	movq	%rbx, %rax
	movq	%rbx, %rdx
	vmovapd	-176(%rbp), %xmm6
	shrq	%rax
	andl	$1, %edx
	orq	%rdx, %rax
	vcvtsi2sdq	%rax, %xmm6, %xmm0
	vaddsd	%xmm0, %xmm0, %xmm0
	jmp	.L836
.L1141:
	leaq	(%rax,%rax), %r15
	movl	$16, %eax
	cmpq	%rax, %r15
	cmovb	%rax, %r15
	cmpq	%r12, %r15
	cmovb	%r12, %r15
	testq	%r15, %r15
	js	.L1153
	movq	%r15, %rdi
	call	_Znwm@PLT
	movq	-120(%rbp), %rsi
	addq	%rax, %r15
	movq	%rax, 1960(%rbx)
	movq	%r15, 1976(%rbx)
	leaq	(%rax,%rsi), %rdx
	movq	%rdx, 1968(%rbx)
	testq	%r14, %r14
	je	.L1013
	testq	%rsi, %rsi
	jle	.L918
	movq	%rsi, %rdx
	movq	%rax, %rdi
	movq	%r14, %rsi
	call	memcpy@PLT
.L918:
	movq	-128(%rbp), %rsi
	movq	%r14, %rdi
	call	_ZdlPvm@PLT
	movq	1960(%rbx), %r14
	jmp	.L915
.L1152:
	cmpq	$1, %rdi
	je	.L1154
	movq	%rdx, %rax
	xorl	%edx, %edx
	divq	%rdi
	movq	%rax, %rdx
	cmpq	$2, %rdi
	je	.L1155
	movq	%rcx, %rax
	cmpq	$1, %rdx
	ja	.L893
.L895:
	salq	$4, %rcx
	movl	$8192, %edx
	cmpq	%rdx, %rcx
	cmova	%rdx, %rcx
	jmp	.L1118
.L1140:
	movq	504(%rbx), %rax
	movq	$165, 920(%rbx)
	movq	%rax, 912(%rbx)
	jmp	.L888
.L837:
	vsubsd	-120(%rbp), %xmm0, %xmm0
	vcvttsd2siq	%xmm0, %rax
	btcq	$63, %rax
	jmp	.L838
.L1143:
	addq	%rax, %rax
	movl	$2, %edx
	cmpq	%rdx, %rax
	cmovb	%rdx, %rax
	cmpq	%r15, %rax
	cmovb	%r15, %rax
	movq	%rax, %rsi
	shrq	$60, %rsi
	jne	.L1156
	salq	$3, %rax
	movq	%rax, -120(%rbp)
	movq	%rax, %rdi
	vzeroupper
	call	_Znwm@PLT
	movq	-120(%rbp), %rdx
	movq	-136(%rbp), %rsi
	addq	%rax, %rdx
	movq	%rax, 32(%rsi)
	movq	%rdx, 48(%rsi)
	testq	%r14, %r14
	je	.L1009
	movq	-128(%rbp), %rsi
	movq	%r14, %rdi
	call	_ZdlPvm@PLT
	movq	-136(%rbp), %rsi
	movq	32(%rsi), %r14
	jmp	.L869
.L1150:
	addq	%rax, %rax
	movl	$2, %edx
	cmpq	%rdx, %rax
	cmovb	%rdx, %rax
	cmpq	%r13, %rax
	cmovb	%r13, %rax
	movq	%rax, %rsi
	shrq	$60, %rsi
	jne	.L1157
	leaq	0(,%rax,8), %r15
	movq	%r15, %rdi
	vzeroupper
	call	_Znwm@PLT
	movq	-136(%rbp), %rsi
	addq	%rax, %r15
	movq	%rax, 32(%rsi)
	movq	%r15, 48(%rsi)
	testq	%r14, %r14
	je	.L1007
	movq	-120(%rbp), %rsi
	movq	%r14, %rdi
	call	_ZdlPvm@PLT
	movq	-136(%rbp), %rsi
	movq	32(%rsi), %r14
	jmp	.L850
.L1154:
	movq	64+_ZN10primesieve7cpuInfoE(%rip), %rax
	subq	$2, %rax
	cmpq	$1048574, %rax
	ja	.L891
.L893:
	leaq	-1(%rdx), %rax
	movl	$1, %edx
	lzcntq	%rax, %rax
	notl	%eax
	shlx	%rax, %rdx, %rax
	cmpq	%rcx, %rax
	cmovb	%rcx, %rax
	jmp	.L895
.L1010:
	movq	%rdx, %r15
	jmp	.L887
.L1013:
	movq	%rax, %r14
	jmp	.L915
.L1153:
	movq	-56(%rbp), %rax
	subq	%fs:40, %rax
	jne	.L1158
	call	_ZSt17__throw_bad_allocv@PLT
.L1155:
	lzcntq	%rax, %rax
	movl	%eax, %edx
	movl	$1, %eax
	notl	%edx
	shlx	%rdx, %rax, %rax
	cmpq	%rcx, %rax
	cmovb	%rcx, %rax
	jmp	.L895
.L1158:
	call	__stack_chk_fail@PLT
.L1130:
	call	__stack_chk_fail@PLT
	.p2align 4,,10
	.p2align 3
.L1009:
	movq	%rax, %r14
	jmp	.L869
.L1156:
	shrq	$61, %rax
	je	.L871
	movq	-56(%rbp), %rax
	subq	%fs:40, %rax
	jne	.L1159
	vzeroupper
	call	_ZSt28__throw_bad_array_new_lengthv@PLT
.L1007:
	movq	%rax, %r14
	jmp	.L850
.L1157:
	shrq	$61, %rax
	je	.L852
	movq	-56(%rbp), %rax
	subq	%fs:40, %rax
	jne	.L1160
	vzeroupper
	call	_ZSt28__throw_bad_array_new_lengthv@PLT
.L1159:
	vzeroupper
	call	__stack_chk_fail@PLT
	.p2align 4,,10
	.p2align 3
.L871:
	movq	-56(%rbp), %rax
	subq	%fs:40, %rax
	jne	.L1161
	vzeroupper
	call	_ZSt17__throw_bad_allocv@PLT
.L1160:
	vzeroupper
	call	__stack_chk_fail@PLT
	.p2align 4,,10
	.p2align 3
.L852:
	movq	-56(%rbp), %rax
	subq	%fs:40, %rax
	jne	.L1162
	vzeroupper
	call	_ZSt17__throw_bad_allocv@PLT
.LEHE9:
.L1161:
	vzeroupper
	call	__stack_chk_fail@PLT
.L1162:
	vzeroupper
	call	__stack_chk_fail@PLT
.L1015:
.L1099:
	movq	%rax, %rdi
	movq	%rdx, %r13
	vzeroupper
	jmp	.L962
	.section	.gcc_except_table
	.align 4
.LLSDA99:
	.byte	0xff
	.byte	0x9b
	.uleb128 .LLSDATT99-.LLSDATTD99
.LLSDATTD99:
	.byte	0x1
	.uleb128 .LLSDACSE99-.LLSDACSB99
.LLSDACSB99:
	.uleb128 .LEHB9-.LFB99
	.uleb128 .LEHE9-.LEHB9
	.uleb128 .L1015-.LFB99
	.uleb128 0x1
.LLSDACSE99:
	.byte	0x1
	.byte	0
	.byte	0
	.byte	0x7d
	.align 4
	.long	DW.ref._ZTISt9exception-.
.LLSDATT99:
	.text
	.cfi_endproc
	.section	.text.unlikely
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDAC99
	.type	primesieve_generate_next_primes.cold, @function
primesieve_generate_next_primes.cold:
.LFSB99:
.L1100:
	.cfi_def_cfa 6, 16
	.cfi_offset 3, -56
	.cfi_offset 6, -16
	.cfi_offset 12, -48
	.cfi_offset 13, -40
	.cfi_offset 14, -32
	.cfi_offset 15, -24
	movl	$16, %edi
	vzeroupper
	call	__cxa_allocate_exception@PLT
	leaq	.LC57(%rip), %rsi
	leaq	-96(%rbp), %rdi
	movq	%rax, %r12
.LEHB10:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_.isra.0
.LEHE10:
	leaq	-96(%rbp), %rsi
	movq	%r12, %rdi
.LEHB11:
	call	_ZNSt13runtime_errorC2ERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE@PLT
.LEHE11:
	leaq	16+_ZTVN10primesieve16primesieve_errorE(%rip), %rax
	leaq	-96(%rbp), %rdi
	movq	%rax, (%r12)
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv@PLT
	movq	-56(%rbp), %rax
	subq	%fs:40, %rax
	jne	.L1163
	leaq	_ZN10primesieve16primesieve_errorD1Ev(%rip), %rdx
	leaq	_ZTIN10primesieve16primesieve_errorE(%rip), %rsi
	movq	%r12, %rdi
.LEHB12:
	call	__cxa_throw@PLT
.LEHE12:
.L1163:
	call	__stack_chk_fail@PLT
.L1018:
	leaq	-96(%rbp), %rdi
	movq	%rax, %rbx
	movq	%rdx, %r13
	vzeroupper
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv@PLT
.L961:
	movq	%r12, %rdi
	call	__cxa_free_exception@PLT
	movq	%rbx, %rdi
.L962:
	decq	%r13
	jne	.L1164
	call	__cxa_begin_catch@PLT
	movl	$21, %edx
	leaq	.LC58(%rip), %rsi
	leaq	_ZSt4cerr(%rip), %rdi
	movq	%rax, %rbx
.LEHB13:
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@PLT
	movq	(%rbx), %rax
	movq	%rbx, %rdi
	call	*16(%rax)
	leaq	_ZSt4cerr(%rip), %rdi
	movq	%rax, %rsi
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc@PLT
	movq	%rax, %rbx
	movq	(%rax), %rax
	movq	-24(%rax), %rax
	movq	240(%rbx,%rax), %r12
	testq	%r12, %r12
	jne	.L984
	movq	-56(%rbp), %rax
	subq	%fs:40, %rax
	jne	.L1165
	call	_ZSt16__throw_bad_castv@PLT
.LEHE13:
.L1017:
	movq	%rax, %rbx
	movq	%rdx, %r13
	vzeroupper
	jmp	.L961
.L1098:
	jmp	.L1099
.L1164:
	movq	-56(%rbp), %rax
	subq	%fs:40, %rax
	jne	.L1166
.LEHB14:
	call	_Unwind_Resume@PLT
.LEHE14:
.L1166:
	call	__stack_chk_fail@PLT
.L984:
	cmpb	$0, 56(%r12)
	jne	.L1167
	movq	%r12, %rdi
.LEHB15:
	call	_ZNKSt5ctypeIcE13_M_widen_initEv@PLT
	movq	(%r12), %rax
	movl	$10, %esi
	movq	%r12, %rdi
	call	*48(%rax)
.L987:
	movsbl	%al, %esi
	movq	%rbx, %rdi
	call	_ZNSo3putEc@PLT
	movq	%rax, %rdi
	call	_ZNSo5flushEv@PLT
	movq	-144(%rbp), %rax
	vmovdqa	.LC59(%rip), %ymm0
	xorl	%esi, %esi
	movq	40(%rax), %rbx
	movq	%rsi, 32(%rax)
	vmovdqu	%ymm0, (%rax)
	testq	%rbx, %rbx
	jne	.L1168
	vzeroupper
.L988:
	movq	40(%rbx), %rax
	movq	$-1, -104(%rbp)
	movq	%rbx, %r12
	cmpq	%rax, 48(%rbx)
	jne	.L1169
	leaq	-104(%rbp), %rsi
	leaq	32(%rbx), %rdi
	call	_ZN10primesieve6VectorImSaImEE23emplace_back_reallocateIJmEEEvDpOT_
.LEHE15:
	movq	-144(%rbp), %rax
	movq	40(%rax), %rbx
.L1000:
	movq	32(%r12), %rdx
	movq	40(%r12), %rax
	movq	$-1, (%rbx)
	movq	-144(%rbp), %rsi
	subq	%rdx, %rax
	sarq	$3, %rax
	movq	%rdx, 32(%rsi)
	movq	%rax, 8(%rsi)
	xorl	%eax, %eax
	movq	%rax, (%rsi)
	movl	$1, 48(%rsi)
	call	__errno_location@PLT
	movl	$33, (%rax)
	movq	-56(%rbp), %rax
	subq	%fs:40, %rax
	jne	.L1170
	addq	$136, %rsp
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	.cfi_remember_state
	.cfi_def_cfa 7, 8
.LEHB16:
	jmp	__cxa_end_catch@PLT
.L1016:
	.cfi_restore_state
	movq	%rax, %rbx
	vzeroupper
	call	__cxa_end_catch@PLT
	movq	-56(%rbp), %rax
	subq	%fs:40, %rax
	jne	.L1171
	movq	%rbx, %rdi
	call	_Unwind_Resume@PLT
.LEHE16:
.L1165:
	call	__stack_chk_fail@PLT
.L1167:
	movzbl	67(%r12), %eax
	jmp	.L987
.L1168:
	movq	24(%rbx), %r12
	vpxor	%xmm0, %xmm0, %xmm0
	movb	$1, 16(%rbx)
	vmovdqu	%xmm0, (%rbx)
	testq	%r12, %r12
	jne	.L1172
	vzeroupper
.L989:
	movq	32(%rbx), %rdi
	testq	%rdi, %rdi
	je	.L1121
	movq	48(%rbx), %rsi
	subq	%rdi, %rsi
	call	_ZdlPvm@PLT
	xorl	%edx, %edx
	vpxor	%xmm0, %xmm0, %xmm0
	movq	%rdx, 48(%rbx)
	vmovdqu	%xmm0, 32(%rbx)
.L1121:
	movq	-144(%rbp), %rax
	movq	40(%rax), %rbx
	jmp	.L988
.L1169:
	movq	$-1, (%rax)
	addq	$8, %rax
	movq	%rax, 40(%rbx)
	jmp	.L1000
.L1171:
	call	__stack_chk_fail@PLT
.L1172:
	movq	1960(%r12), %rdi
	testq	%rdi, %rdi
	jne	.L1173
	vzeroupper
.L990:
	movq	744(%r12), %rdi
	testq	%rdi, %rdi
	je	.L991
	movq	760(%r12), %rsi
	subq	%rdi, %rsi
	call	_ZdlPvm@PLT
.L991:
	movq	520(%r12), %rdi
	testq	%rdi, %rdi
	je	.L992
	movq	536(%r12), %rsi
	subq	%rdi, %rsi
	call	_ZdlPvm@PLT
.L992:
	movq	472(%r12), %r13
	movq	464(%r12), %r14
	cmpq	%r14, %r13
	je	.L993
.L995:
	movq	-24(%r13), %rdi
	subq	$24, %r13
	testq	%rdi, %rdi
	je	.L994
	movq	16(%r13), %rsi
	subq	%rdi, %rsi
	call	_ZdlPvm@PLT
.L994:
	cmpq	%r13, %r14
	jne	.L995
.L993:
	movq	464(%r12), %rdi
	testq	%rdi, %rdi
	je	.L996
	movq	480(%r12), %rsi
	subq	%rdi, %rsi
	call	_ZdlPvm@PLT
.L996:
	movq	256(%r12), %rdi
	testq	%rdi, %rdi
	je	.L997
	movq	272(%r12), %rsi
	subq	%rdi, %rsi
	call	_ZdlPvm@PLT
.L997:
	movq	32(%r12), %rdi
	testq	%rdi, %rdi
	je	.L998
	movq	48(%r12), %rsi
	subq	%rdi, %rsi
	call	_ZdlPvm@PLT
.L998:
	xorl	%ecx, %ecx
	movq	%rcx, 24(%rbx)
	jmp	.L989
.L1170:
	call	__stack_chk_fail@PLT
.L1173:
	movq	1976(%r12), %rsi
	subq	%rdi, %rsi
	vzeroupper
	call	_ZdlPvm@PLT
	jmp	.L990
	.cfi_endproc
.LFE99:
	.section	.gcc_except_table
	.align 4
.LLSDAC99:
	.byte	0xff
	.byte	0x9b
	.uleb128 .LLSDATTC99-.LLSDATTDC99
.LLSDATTDC99:
	.byte	0x1
	.uleb128 .LLSDACSEC99-.LLSDACSBC99
.LLSDACSBC99:
	.uleb128 .LEHB10-.LCOLDB62
	.uleb128 .LEHE10-.LEHB10
	.uleb128 .L1017-.LCOLDB62
	.uleb128 0x3
	.uleb128 .LEHB11-.LCOLDB62
	.uleb128 .LEHE11-.LEHB11
	.uleb128 .L1018-.LCOLDB62
	.uleb128 0x3
	.uleb128 .LEHB12-.LCOLDB62
	.uleb128 .LEHE12-.LEHB12
	.uleb128 .L1098-.LCOLDB62
	.uleb128 0x1
	.uleb128 .LEHB13-.LCOLDB62
	.uleb128 .LEHE13-.LEHB13
	.uleb128 .L1016-.LCOLDB62
	.uleb128 0
	.uleb128 .LEHB14-.LCOLDB62
	.uleb128 .LEHE14-.LEHB14
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB15-.LCOLDB62
	.uleb128 .LEHE15-.LEHB15
	.uleb128 .L1016-.LCOLDB62
	.uleb128 0
	.uleb128 .LEHB16-.LCOLDB62
	.uleb128 .LEHE16-.LEHB16
	.uleb128 0
	.uleb128 0
.LLSDACSEC99:
	.byte	0x1
	.byte	0
	.byte	0
	.byte	0x7d
	.align 4
	.long	DW.ref._ZTISt9exception-.
.LLSDATTC99:
	.section	.text.unlikely
	.text
	.size	primesieve_generate_next_primes, .-primesieve_generate_next_primes
	.section	.text.unlikely
	.size	primesieve_generate_next_primes.cold, .-primesieve_generate_next_primes.cold
.LCOLDE62:
	.text
.LHOTE62:
	.section	.text.unlikely
.LCOLDB63:
	.section	.text.startup
.LHOTB63:
	.p2align 4
	.type	_ZN12_GLOBAL__N_1L9getStringERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE, @function
_ZN12_GLOBAL__N_1L9getStringERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE:
.LFB146:
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDA146
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	.cfi_offset 13, -24
	.cfi_offset 12, -32
	.cfi_offset 3, -40
	movq	%rdi, %rbx
	andq	$-32, %rsp
	subq	$576, %rsp
	movq	%fs:40, %r13
	movq	%r13, 568(%rsp)
	movq	%rsi, %r13
	leaq	288(%rsp), %rdi
	call	_ZNSt8ios_baseC2Ev@PLT
	xorl	%edx, %edx
	movq	8+_ZTTSt14basic_ifstreamIcSt11char_traitsIcEE(%rip), %r12
	vpxor	%xmm0, %xmm0, %xmm0
	movw	%dx, 512(%rsp)
	leaq	16+_ZTVSt9basic_iosIcSt11char_traitsIcEE(%rip), %rax
	movq	16+_ZTTSt14basic_ifstreamIcSt11char_traitsIcEE(%rip), %rcx
	leaq	32(%rsp), %rdi
	vmovdqu	%ymm0, 520(%rsp)
	xorl	%esi, %esi
	movq	%rax, 288(%rsp)
	movq	-24(%r12), %rax
	movq	$0, 504(%rsp)
	movq	%r12, 32(%rsp)
	movq	%rcx, 32(%rsp,%rax)
	movq	$0, 40(%rsp)
	addq	-24(%r12), %rdi
	vzeroupper
.LEHB17:
	call	_ZNSt9basic_iosIcSt11char_traitsIcEE4initEPSt15basic_streambufIcS1_E@PLT
.LEHE17:
	leaq	24+_ZTVSt14basic_ifstreamIcSt11char_traitsIcEE(%rip), %rax
	leaq	48(%rsp), %rdi
	movq	%rax, 32(%rsp)
	addq	$40, %rax
	movq	%rax, 288(%rsp)
.LEHB18:
	call	_ZNSt13basic_filebufIcSt11char_traitsIcEEC1Ev@PLT
.LEHE18:
	leaq	48(%rsp), %rsi
	leaq	288(%rsp), %rdi
.LEHB19:
	call	_ZNSt9basic_iosIcSt11char_traitsIcEE4initEPSt15basic_streambufIcS1_E@PLT
	movq	0(%r13), %rsi
	movl	$8, %edx
	leaq	48(%rsp), %rdi
	call	_ZNSt13basic_filebufIcSt11char_traitsIcEE4openEPKcSt13_Ios_Openmode@PLT
	movq	32(%rsp), %rdx
	leaq	32(%rsp), %rdi
	addq	-24(%rdx), %rdi
	testq	%rax, %rax
	je	.L1210
	xorl	%esi, %esi
	call	_ZNSt9basic_iosIcSt11char_traitsIcEE5clearESt12_Ios_Iostate@PLT
.LEHE19:
.L1176:
	leaq	16(%rsp), %r13
	movb	$0, 16(%rsp)
	movq	%r13, (%rsp)
	movq	$0, 8(%rsp)
	testb	$5, 320(%rsp)
	je	.L1211
	leaq	16(%rbx), %rax
	movb	$0, 16(%rbx)
	movq	%rax, (%rbx)
	movq	$0, 8(%rbx)
	.p2align 4,,10
	.p2align 3
.L1192:
	leaq	24+_ZTVSt14basic_ifstreamIcSt11char_traitsIcEE(%rip), %rax
	leaq	48(%rsp), %rdi
	movq	%rax, 32(%rsp)
	addq	$40, %rax
	movq	%rax, 288(%rsp)
	leaq	16+_ZTVSt13basic_filebufIcSt11char_traitsIcEE(%rip), %rax
	movq	%rax, 48(%rsp)
.LEHB20:
	call	_ZNSt13basic_filebufIcSt11char_traitsIcEE5closeEv@PLT
.LEHE20:
.L1194:
	leaq	152(%rsp), %rdi
	call	_ZNSt12__basic_fileIcED1Ev@PLT
	leaq	16+_ZTVSt15basic_streambufIcSt11char_traitsIcEE(%rip), %rax
	leaq	104(%rsp), %rdi
	movq	%rax, 48(%rsp)
	call	_ZNSt6localeD1Ev@PLT
	movq	-24(%r12), %rax
	movq	16+_ZTTSt14basic_ifstreamIcSt11char_traitsIcEE(%rip), %rdx
	movq	%r12, 32(%rsp)
	leaq	288(%rsp), %rdi
	movq	%rdx, 32(%rsp,%rax)
	leaq	16+_ZTVSt9basic_iosIcSt11char_traitsIcEE(%rip), %rax
	movq	%rax, 288(%rsp)
	movq	$0, 40(%rsp)
	call	_ZNSt8ios_baseD2Ev@PLT
	movq	568(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L1212
	leaq	-24(%rbp), %rsp
	movq	%rbx, %rax
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%rbp
	.cfi_remember_state
	.cfi_def_cfa 7, 8
	ret
	.p2align 4,,10
	.p2align 3
.L1211:
	.cfi_restore_state
	movq	%rsp, %rsi
	leaq	32(%rsp), %rdi
.LEHB21:
	call	_ZStrsIcSt11char_traitsIcESaIcEERSt13basic_istreamIT_T0_ES7_RNSt7__cxx1112basic_stringIS4_S5_T1_EE@PLT
.LEHE21:
	movq	(%rax), %rcx
	movq	(%rsp), %rdi
	movq	-24(%rcx), %rcx
	testb	$5, 32(%rax,%rcx)
	leaq	16(%rbx), %rax
	movq	%rax, (%rbx)
	je	.L1213
	movb	$0, 16(%rbx)
	movq	$0, 8(%rbx)
	cmpq	%r13, %rdi
	je	.L1192
	movq	16(%rsp), %rax
	leaq	1(%rax), %rsi
	call	_ZdlPvm@PLT
	jmp	.L1192
	.p2align 4,,10
	.p2align 3
.L1210:
	movl	32(%rdi), %esi
	orl	$4, %esi
.LEHB22:
	call	_ZNSt9basic_iosIcSt11char_traitsIcEE5clearESt12_Ios_Iostate@PLT
.LEHE22:
	jmp	.L1176
	.p2align 4,,10
	.p2align 3
.L1213:
	movq	8(%rsp), %rcx
	cmpq	%r13, %rdi
	je	.L1214
	movq	16(%rsp), %rax
	movq	%rdi, (%rbx)
	movq	%rax, 16(%rbx)
.L1191:
	movq	%rcx, 8(%rbx)
	jmp	.L1192
	.p2align 4,,10
	.p2align 3
.L1214:
	leaq	1(%rcx), %rsi
	cmpl	$8, %esi
	jnb	.L1185
	testb	$4, %sil
	jne	.L1215
	testl	%esi, %esi
	je	.L1191
	movzbl	0(%r13), %edi
	movb	%dil, 16(%rbx)
	testb	$2, %sil
	je	.L1191
	movl	%esi, %esi
	movzwl	-2(%r13,%rsi), %edx
	movw	%dx, -2(%rax,%rsi)
	jmp	.L1191
	.p2align 4,,10
	.p2align 3
.L1185:
	movq	0(%r13), %rdi
	movq	%r13, %rdx
	movq	%rdi, 16(%rbx)
	movl	%esi, %edi
	movq	-8(%r13,%rdi), %r8
	movq	%r8, -8(%rax,%rdi)
	leaq	24(%rbx), %rdi
	andq	$-8, %rdi
	subq	%rdi, %rax
	addl	%eax, %esi
	subq	%rax, %rdx
	andl	$-8, %esi
	cmpl	$8, %esi
	jb	.L1191
	andl	$-8, %esi
	xorl	%eax, %eax
.L1189:
	movl	%eax, %r8d
	addl	$8, %eax
	movq	(%rdx,%r8), %r9
	movq	%r9, (%rdi,%r8)
	cmpl	%esi, %eax
	jb	.L1189
	jmp	.L1191
.L1215:
	movl	0(%r13), %edi
	movl	%esi, %esi
	movl	%edi, 16(%rbx)
	movl	-4(%r13,%rsi), %edx
	movl	%edx, -4(%rax,%rsi)
	jmp	.L1191
.L1212:
	call	__stack_chk_fail@PLT
.L1201:
	movq	%rax, %rbx
	jmp	.L1179
.L1202:
	jmp	.L1193
.L1199:
	movq	%rax, %rbx
	vzeroupper
	jmp	.L1181
.L1200:
	movq	%rax, %rbx
	vzeroupper
	jmp	.L1180
.L1198:
	movq	%rax, %rbx
	jmp	.L1195
	.section	.gcc_except_table
	.align 4
.LLSDA146:
	.byte	0xff
	.byte	0x9b
	.uleb128 .LLSDATT146-.LLSDATTD146
.LLSDATTD146:
	.byte	0x1
	.uleb128 .LLSDACSE146-.LLSDACSB146
.LLSDACSB146:
	.uleb128 .LEHB17-.LFB146
	.uleb128 .LEHE17-.LEHB17
	.uleb128 .L1199-.LFB146
	.uleb128 0
	.uleb128 .LEHB18-.LFB146
	.uleb128 .LEHE18-.LEHB18
	.uleb128 .L1200-.LFB146
	.uleb128 0
	.uleb128 .LEHB19-.LFB146
	.uleb128 .LEHE19-.LEHB19
	.uleb128 .L1201-.LFB146
	.uleb128 0
	.uleb128 .LEHB20-.LFB146
	.uleb128 .LEHE20-.LEHB20
	.uleb128 .L1202-.LFB146
	.uleb128 0x1
	.uleb128 .LEHB21-.LFB146
	.uleb128 .LEHE21-.LEHB21
	.uleb128 .L1198-.LFB146
	.uleb128 0
	.uleb128 .LEHB22-.LFB146
	.uleb128 .LEHE22-.LEHB22
	.uleb128 .L1201-.LFB146
	.uleb128 0
.LLSDACSE146:
	.byte	0x1
	.byte	0
	.align 4
	.long	0

.LLSDATT146:
	.section	.text.startup
	.cfi_endproc
	.section	.text.unlikely
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDAC146
	.type	_ZN12_GLOBAL__N_1L9getStringERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE.cold, @function
_ZN12_GLOBAL__N_1L9getStringERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE.cold:
.LFSB146:
.L1179:
	.cfi_def_cfa 6, 16
	.cfi_offset 3, -40
	.cfi_offset 6, -16
	.cfi_offset 12, -32
	.cfi_offset 13, -24
	leaq	48(%rsp), %rdi
	vzeroupper
	call	_ZNSt13basic_filebufIcSt11char_traitsIcEED1Ev@PLT
.L1180:
	movq	-24(%r12), %rax
	movq	16+_ZTTSt14basic_ifstreamIcSt11char_traitsIcEE(%rip), %rcx
	movq	%r12, 32(%rsp)
	movq	%rcx, 32(%rsp,%rax)
	xorl	%eax, %eax
	movq	%rax, 40(%rsp)
.L1181:
	leaq	16+_ZTVSt9basic_iosIcSt11char_traitsIcEE(%rip), %rax
	leaq	288(%rsp), %rdi
	movq	%rax, 288(%rsp)
	call	_ZNSt8ios_baseD2Ev@PLT
	movq	568(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L1216
	movq	%rbx, %rdi
.LEHB23:
	call	_Unwind_Resume@PLT
.LEHE23:
.L1193:
	movq	%rax, %rdi
	vzeroupper
	call	__cxa_begin_catch@PLT
	call	__cxa_end_catch@PLT
	jmp	.L1194
.L1195:
	movq	%rsp, %rdi
	vzeroupper
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv@PLT
	leaq	32(%rsp), %rdi
	call	_ZNSt14basic_ifstreamIcSt11char_traitsIcEED1Ev@PLT
	movq	568(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L1217
	movq	%rbx, %rdi
.LEHB24:
	call	_Unwind_Resume@PLT
.LEHE24:
.L1216:
	call	__stack_chk_fail@PLT
.L1217:
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE146:
	.section	.gcc_except_table
	.align 4
.LLSDAC146:
	.byte	0xff
	.byte	0x9b
	.uleb128 .LLSDATTC146-.LLSDATTDC146
.LLSDATTDC146:
	.byte	0x1
	.uleb128 .LLSDACSEC146-.LLSDACSBC146
.LLSDACSBC146:
	.uleb128 .LEHB23-.LCOLDB63
	.uleb128 .LEHE23-.LEHB23
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB24-.LCOLDB63
	.uleb128 .LEHE24-.LEHB24
	.uleb128 0
	.uleb128 0
.LLSDACSEC146:
	.byte	0x1
	.byte	0
	.align 4
	.long	0

.LLSDATTC146:
	.section	.text.unlikely
	.section	.text.startup
	.size	_ZN12_GLOBAL__N_1L9getStringERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE, .-_ZN12_GLOBAL__N_1L9getStringERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE
	.section	.text.unlikely
	.size	_ZN12_GLOBAL__N_1L9getStringERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE.cold, .-_ZN12_GLOBAL__N_1L9getStringERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE.cold
.LCOLDE63:
	.section	.text.startup
.LHOTE63:
	.section	.rodata.str1.1
.LC64:
	.string	"stoul"
.LC65:
	.string	"basic_string::append"
.LC66:
	.string	"invalid cache size: "
	.section	.text.unlikely
.LCOLDB67:
	.section	.text.startup
.LHOTB67:
	.p2align 4
	.type	_ZN12_GLOBAL__N_1L12getCacheSizeERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE, @function
_ZN12_GLOBAL__N_1L12getCacheSizeERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE:
.LFB154:
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gcc_personality_v0
	.cfi_lsda 0x1b,.LLSDA154
	subq	$136, %rsp
	.cfi_def_cfa_offset 144
	movq	%rbx, 112(%rsp)
	movq	%fs:40, %rsi
	movq	%rsi, 104(%rsp)
	movq	%rdi, %rsi
	leaq	32(%rsp), %rdi
.LEHB25:
	.cfi_offset 3, -32
	call	_ZN12_GLOBAL__N_1L9getStringERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE
.LEHE25:
	movq	40(%rsp), %rax
	movq	32(%rsp), %rbx
	testq	%rax, %rax
	je	.L1219
	movq	%rbp, 120(%rsp)
	movq	%r14, 128(%rsp)
	.cfi_offset 6, -24
	.cfi_offset 14, -16
	call	__errno_location@PLT
	leaq	24(%rsp), %rsi
	movl	$10, %edx
	movq	%rbx, %rdi
	movl	(%rax), %r14d
	movl	$0, (%rax)
	movq	%rax, %rbp
	call	__isoc23_strtoul@PLT
	cmpq	%rbx, 24(%rsp)
	je	.L1250
	movl	0(%rbp), %edx
	cmpl	$34, %edx
	je	.L1251
	movq	40(%rsp), %rcx
	testl	%edx, %edx
	jne	.L1224
	movl	%r14d, 0(%rbp)
.L1224:
	movq	32(%rsp), %rbx
	movzbl	-1(%rbx,%rcx), %edx
	cmpb	$75, %dl
	je	.L1228
	cmpb	$77, %dl
	je	.L1229
	cmpb	$71, %dl
	jne	.L1259
	salq	$30, %rax
.L1232:
	leaq	48(%rsp), %rdx
	movq	120(%rsp), %rbp
	.cfi_restore 6
	movq	128(%rsp), %r14
	.cfi_restore 14
	cmpq	%rdx, %rbx
	je	.L1218
.L1244:
	movq	%rax, 8(%rsp)
	movq	48(%rsp), %rax
	movq	%rbx, %rdi
	leaq	1(%rax), %rsi
	call	_ZdlPvm@PLT
	movq	8(%rsp), %rax
.L1218:
	movq	104(%rsp), %rdx
	subq	%fs:40, %rdx
	jne	.L1260
	movq	112(%rsp), %rbx
	addq	$136, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L1219:
	.cfi_restore_state
	leaq	48(%rsp), %rdx
	cmpq	%rdx, %rbx
	jne	.L1244
	jmp	.L1218
	.p2align 4,,10
	.p2align 3
.L1259:
	.cfi_offset 6, -24
	.cfi_offset 14, -16
	subl	$48, %edx
	cmpl	$9, %edx
	jbe	.L1232
	jmp	.L1252
	.p2align 4,,10
	.p2align 3
.L1228:
	salq	$10, %rax
	jmp	.L1232
	.p2align 4,,10
	.p2align 3
.L1229:
	salq	$20, %rax
	jmp	.L1232
.L1260:
	.cfi_restore 6
	.cfi_restore 14
	movq	%rbp, 120(%rsp)
	movq	%r14, 128(%rsp)
	.cfi_offset 6, -24
	.cfi_offset 14, -16
	call	__stack_chk_fail@PLT
	.section	.gcc_except_table
.LLSDA154:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE154-.LLSDACSB154
.LLSDACSB154:
	.uleb128 .LEHB25-.LFB154
	.uleb128 .LEHE25-.LEHB25
	.uleb128 0
	.uleb128 0
.LLSDACSE154:
	.section	.text.startup
	.cfi_endproc
	.section	.text.unlikely
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gcc_personality_v0
	.cfi_lsda 0x1b,.LLSDAC154
	.type	_ZN12_GLOBAL__N_1L12getCacheSizeERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE.cold, @function
_ZN12_GLOBAL__N_1L12getCacheSizeERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE.cold:
.LFSB154:
.L1252:
	.cfi_def_cfa_offset 144
	.cfi_offset 3, -32
	.cfi_offset 6, -24
	.cfi_offset 14, -16
	movl	$16, %edi
	call	__cxa_allocate_exception@PLT
	movq	40(%rsp), %rbx
	leaq	64(%rsp), %rdi
	movb	$0, 80(%rsp)
	movq	%rax, %rbp
	leaq	80(%rsp), %rax
	movq	32(%rsp), %r14
	movq	%rax, 64(%rsp)
	leaq	20(%rbx), %rsi
	xorl	%eax, %eax
	movq	%rax, 72(%rsp)
.LEHB26:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7reserveEm@PLT
	movabsq	$-9223372036854775787, %rax
	addq	72(%rsp), %rax
	cmpq	$19, %rax
	jbe	.L1261
	movl	$20, %edx
	leaq	.LC66(%rip), %rsi
	leaq	64(%rsp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcm@PLT
	movabsq	$9223372036854775806, %rax
	subq	72(%rsp), %rax
	cmpq	%rbx, %rax
	jb	.L1262
	movq	%rbx, %rdx
	movq	%r14, %rsi
	leaq	64(%rsp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcm@PLT
.LEHE26:
	leaq	64(%rsp), %rsi
	movq	%rbp, %rdi
.LEHB27:
	call	_ZNSt13runtime_errorC2ERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE@PLT
.LEHE27:
	leaq	16+_ZTVN10primesieve16primesieve_errorE(%rip), %rax
	leaq	64(%rsp), %rdi
	movq	%rax, 0(%rbp)
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv@PLT
	movq	104(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L1263
	leaq	_ZN10primesieve16primesieve_errorD1Ev(%rip), %rdx
	leaq	_ZTIN10primesieve16primesieve_errorE(%rip), %rsi
	movq	%rbp, %rdi
.LEHB28:
	call	__cxa_throw@PLT
.LEHE28:
.L1251:
	movq	104(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L1264
	leaq	.LC64(%rip), %rdi
.LEHB29:
	call	_ZSt20__throw_out_of_rangePKc@PLT
.L1250:
	movq	104(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L1265
	leaq	.LC64(%rip), %rdi
	call	_ZSt24__throw_invalid_argumentPKc@PLT
.LEHE29:
.L1265:
	call	__stack_chk_fail@PLT
.L1262:
	movq	104(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L1266
	leaq	.LC65(%rip), %rdi
.LEHB30:
	call	_ZSt20__throw_length_errorPKc@PLT
.LEHE30:
.L1248:
	cmpl	$0, 0(%rbp)
	je	.L1267
.L1258:
	movq	%rax, %rbx
	vzeroupper
.L1227:
	leaq	32(%rsp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv@PLT
	movq	104(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L1268
	movq	%rbx, %rdi
.LEHB31:
	call	_Unwind_Resume@PLT
.LEHE31:
.L1263:
	call	__stack_chk_fail@PLT
.L1267:
	movl	%r14d, 0(%rbp)
	jmp	.L1258
.L1268:
	call	__stack_chk_fail@PLT
.L1261:
	movq	104(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L1269
	leaq	.LC65(%rip), %rdi
.LEHB32:
	call	_ZSt20__throw_length_errorPKc@PLT
.LEHE32:
.L1249:
.L1257:
	leaq	64(%rsp), %rdi
	movq	%rax, %rbx
	vzeroupper
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv@PLT
	movq	%rbp, %rdi
	call	__cxa_free_exception@PLT
	jmp	.L1227
.L1269:
	call	__stack_chk_fail@PLT
.L1247:
	jmp	.L1257
.L1246:
	jmp	.L1258
.L1266:
	call	__stack_chk_fail@PLT
.L1264:
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE154:
	.section	.gcc_except_table
.LLSDAC154:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSEC154-.LLSDACSBC154
.LLSDACSBC154:
	.uleb128 .LEHB26-.LCOLDB67
	.uleb128 .LEHE26-.LEHB26
	.uleb128 .L1249-.LCOLDB67
	.uleb128 0
	.uleb128 .LEHB27-.LCOLDB67
	.uleb128 .LEHE27-.LEHB27
	.uleb128 .L1247-.LCOLDB67
	.uleb128 0
	.uleb128 .LEHB28-.LCOLDB67
	.uleb128 .LEHE28-.LEHB28
	.uleb128 .L1246-.LCOLDB67
	.uleb128 0
	.uleb128 .LEHB29-.LCOLDB67
	.uleb128 .LEHE29-.LEHB29
	.uleb128 .L1248-.LCOLDB67
	.uleb128 0
	.uleb128 .LEHB30-.LCOLDB67
	.uleb128 .LEHE30-.LEHB30
	.uleb128 .L1249-.LCOLDB67
	.uleb128 0
	.uleb128 .LEHB31-.LCOLDB67
	.uleb128 .LEHE31-.LEHB31
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB32-.LCOLDB67
	.uleb128 .LEHE32-.LEHB32
	.uleb128 .L1249-.LCOLDB67
	.uleb128 0
.LLSDACSEC154:
	.section	.text.unlikely
	.section	.text.startup
	.size	_ZN12_GLOBAL__N_1L12getCacheSizeERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE, .-_ZN12_GLOBAL__N_1L12getCacheSizeERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE
	.section	.text.unlikely
	.size	_ZN12_GLOBAL__N_1L12getCacheSizeERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE.cold, .-_ZN12_GLOBAL__N_1L12getCacheSizeERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE.cold
.LCOLDE67:
	.section	.text.startup
.LHOTE67:
	.section	.rodata.str1.8
	.align 8
.LC68:
	.string	"basic_string: construction from null is not valid"
	.section	.text.unlikely
.LCOLDB69:
	.section	.text.startup
.LHOTB69:
	.p2align 4
	.type	_ZN12_GLOBAL__N_1L5splitERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEc, @function
_ZN12_GLOBAL__N_1L5splitERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEc:
.LFB163:
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gcc_personality_v0
	.cfi_lsda 0x1b,.LLSDA163
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	vpxor	%xmm1, %xmm1, %xmm1
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	pushq	%r15
	pushq	%r14
	pushq	%r13
	.cfi_offset 15, -24
	.cfi_offset 14, -32
	.cfi_offset 13, -40
	movsbl	%dl, %r13d
	pushq	%r12
	.cfi_offset 12, -48
	movq	%rdi, %r12
	pushq	%rbx
	.cfi_offset 3, -56
	movq	%rsi, %rbx
	andq	$-32, %rsp
	subq	$512, %rsp
	movq	%fs:40, %rax
	movq	%rax, 504(%rsp)
	leaq	16+_ZTVSt15basic_streambufIcSt11char_traitsIcEE(%rip), %rax
	movb	$0, 80(%rsp)
	movq	$0, 72(%rsp)
	movq	$0, 16(%rdi)
	vmovdqu	%xmm1, (%rdi)
	leaq	216(%rsp), %rdi
	vmovq	%rax, %xmm0
	leaq	80(%rsp), %rax
	movq	%rax, 64(%rsp)
	vmovdqa	%ymm0, (%rsp)
	vzeroupper
	call	_ZNSt8ios_baseC2Ev@PLT
	xorl	%edx, %edx
	leaq	16+_ZTVSt9basic_iosIcSt11char_traitsIcEE(%rip), %rax
	movw	%dx, 440(%rsp)
	vpxor	%xmm1, %xmm1, %xmm1
	movq	16+_ZTTNSt7__cxx1119basic_istringstreamIcSt11char_traitsIcESaIcEEE(%rip), %rcx
	leaq	96(%rsp), %rdi
	movq	%rax, 216(%rsp)
	movq	8+_ZTTNSt7__cxx1119basic_istringstreamIcSt11char_traitsIcESaIcEEE(%rip), %rax
	xorl	%esi, %esi
	vmovdqa	%ymm1, 448(%rsp)
	movq	%rax, 96(%rsp)
	movq	-24(%rax), %rax
	movq	$0, 432(%rsp)
	movq	%rcx, 96(%rsp,%rax)
	movq	8+_ZTTNSt7__cxx1119basic_istringstreamIcSt11char_traitsIcESaIcEEE(%rip), %rax
	movq	$0, 104(%rsp)
	addq	-24(%rax), %rdi
	vzeroupper
.LEHB33:
	call	_ZNSt9basic_iosIcSt11char_traitsIcEE4initEPSt15basic_streambufIcS1_E@PLT
.LEHE33:
	leaq	24+_ZTVNSt7__cxx1119basic_istringstreamIcSt11char_traitsIcESaIcEEE(%rip), %rax
	vmovdqa	(%rsp), %ymm0
	movq	$0, 160(%rsp)
	leaq	168(%rsp), %rdi
	movq	%rax, 96(%rsp)
	addq	$40, %rax
	movq	%rax, 216(%rsp)
	vmovdqu	%ymm0, 112(%rsp)
	vpxor	%xmm0, %xmm0, %xmm0
	vmovdqa	%xmm0, 144(%rsp)
	vzeroupper
	call	_ZNSt6localeC1Ev@PLT
	leaq	16+_ZTVNSt7__cxx1115basic_stringbufIcSt11char_traitsIcESaIcEEE(%rip), %rax
	movq	8(%rbx), %r14
	movq	(%rbx), %rbx
	movq	%rax, 112(%rsp)
	leaq	200(%rsp), %rax
	movl	$0, 176(%rsp)
	movq	%rax, 184(%rsp)
	testq	%rbx, %rbx
	jne	.L1271
	testq	%r14, %r14
	jne	.L1360
.L1271:
	movq	%r14, 56(%rsp)
	cmpq	$15, %r14
	ja	.L1368
	cmpq	$1, %r14
	jne	.L1275
	movzbl	(%rbx), %eax
	movb	%al, 200(%rsp)
.L1276:
	leaq	200(%rsp), %rax
.L1277:
	movb	$0, (%rax,%r14)
	xorl	%ecx, %ecx
	xorl	%edx, %edx
	leaq	112(%rsp), %rdi
	movq	%r14, 192(%rsp)
	movl	$8, 176(%rsp)
	movq	184(%rsp), %rsi
.LEHB34:
	call	_ZNSt7__cxx1115basic_stringbufIcSt11char_traitsIcESaIcEE7_M_syncEPcmm@PLT
.LEHE34:
	leaq	112(%rsp), %rsi
	leaq	216(%rsp), %rdi
.LEHB35:
	call	_ZNSt9basic_iosIcSt11char_traitsIcEE4initEPSt15basic_streambufIcS1_E@PLT
.LEHE35:
	leaq	64(%rsp), %r14
	jmp	.L1282
	.p2align 4,,10
	.p2align 3
.L1370:
	leaq	1(%rax), %rdx
	testq	%rax, %rax
	je	.L1288
.L1289:
	movq	%r15, %rsi
	call	memcpy@PLT
	movq	48(%rsp), %rax
.L1291:
	movq	%rax, 8(%rbx)
	addq	$32, 8(%r12)
.L1282:
	movl	%r13d, %edx
	movq	%r14, %rsi
	leaq	96(%rsp), %rdi
.LEHB36:
	call	_ZSt7getlineIcSt11char_traitsIcESaIcEERSt13basic_istreamIT_T0_ES7_RNSt7__cxx1112basic_stringIS4_S5_T1_EES4_@PLT
	movq	(%rax), %rdx
	movq	-24(%rdx), %rdx
	testb	$5, 32(%rax,%rdx)
	jne	.L1369
	movq	8(%r12), %rbx
	cmpq	16(%r12), %rbx
	je	.L1286
	leaq	16(%rbx), %rdi
	movq	72(%rsp), %rax
	movq	%rdi, (%rbx)
	movq	%rax, 48(%rsp)
	movq	64(%rsp), %r15
	cmpq	$15, %rax
	jbe	.L1370
	xorl	%edx, %edx
	leaq	48(%rsp), %rsi
	movq	%rbx, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERmm@PLT
	movq	48(%rsp), %rdx
	movq	%rax, (%rbx)
	movq	%rax, %rdi
	movq	%rdx, 16(%rbx)
	testq	%rdx, %rdx
	je	.L1288
	movq	$-1, %rax
	incq	%rdx
	je	.L1291
	jmp	.L1289
	.p2align 4,,10
	.p2align 3
.L1275:
	testq	%r14, %r14
	je	.L1276
	leaq	200(%rsp), %rdi
	jmp	.L1274
	.p2align 4,,10
	.p2align 3
.L1288:
	movzbl	(%r15), %eax
	movb	%al, (%rdi)
	movq	48(%rsp), %rax
	jmp	.L1291
	.p2align 4,,10
	.p2align 3
.L1369:
	leaq	24+_ZTVNSt7__cxx1119basic_istringstreamIcSt11char_traitsIcESaIcEEE(%rip), %rax
	movq	184(%rsp), %rdi
	movq	%rax, 96(%rsp)
	addq	$40, %rax
	movq	%rax, 216(%rsp)
	leaq	200(%rsp), %rax
	cmpq	%rax, %rdi
	je	.L1319
	movq	200(%rsp), %rax
	leaq	1(%rax), %rsi
	call	_ZdlPvm@PLT
.L1319:
	leaq	16+_ZTVSt15basic_streambufIcSt11char_traitsIcEE(%rip), %rax
	leaq	168(%rsp), %rdi
	movq	%rax, 112(%rsp)
	call	_ZNSt6localeD1Ev@PLT
	movq	8+_ZTTNSt7__cxx1119basic_istringstreamIcSt11char_traitsIcESaIcEEE(%rip), %rax
	movq	16+_ZTTNSt7__cxx1119basic_istringstreamIcSt11char_traitsIcESaIcEEE(%rip), %rcx
	leaq	216(%rsp), %rdi
	movq	%rax, 96(%rsp)
	movq	-24(%rax), %rax
	movq	%rcx, 96(%rsp,%rax)
	leaq	16+_ZTVSt9basic_iosIcSt11char_traitsIcEE(%rip), %rax
	movq	%rax, 216(%rsp)
	movq	$0, 104(%rsp)
	call	_ZNSt8ios_baseD2Ev@PLT
	movq	64(%rsp), %rdi
	leaq	80(%rsp), %rax
	cmpq	%rax, %rdi
	je	.L1270
	movq	80(%rsp), %rax
	leaq	1(%rax), %rsi
	call	_ZdlPvm@PLT
.L1270:
	movq	504(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L1371
	leaq	-40(%rbp), %rsp
	movq	%r12, %rax
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	.cfi_remember_state
	.cfi_def_cfa 7, 8
	ret
	.p2align 4,,10
	.p2align 3
.L1286:
	.cfi_restore_state
	subq	(%r12), %rbx
	movq	%rbx, %rax
	movq	%rbx, %r15
	sarq	$5, %rax
	addq	%rax, %rax
	movq	%rax, %rcx
	shrq	$58, %rcx
	jne	.L1372
	testq	%rax, %rax
	movl	$1, %edx
	cmove	%rdx, %rax
	salq	$5, %rax
	movq	%rax, %rdi
	movq	%rax, 40(%rsp)
	call	_Znwm@PLT
.LEHE36:
	leaq	(%rax,%rbx), %rbx
	movq	%rax, (%rsp)
	movq	72(%rsp), %rax
	leaq	16(%rbx), %rdi
	movq	64(%rsp), %r8
	movq	%rdi, (%rbx)
	movq	%rax, 56(%rsp)
	cmpq	$15, %rax
	ja	.L1297
	leaq	1(%rax), %rdx
	testq	%rax, %rax
	je	.L1298
.L1299:
	movq	%r8, %rsi
	call	memcpy@PLT
	movq	56(%rsp), %rax
.L1301:
	movq	(%r12), %rdi
	movq	%rax, 8(%rbx)
	testq	%rdi, %rdi
	je	.L1302
	testq	%r15, %r15
	je	.L1303
	movq	%r15, %rsi
	movq	(%rsp), %rax
	addq	$16, %rdi
	xorl	%edx, %edx
	sarq	$5, %rsi
	jmp	.L1312
	.p2align 4,,10
	.p2align 3
.L1304:
	movq	%rcx, -32(%rax)
	movq	(%rdi), %rcx
	movq	%rcx, -16(%rax)
.L1366:
	movq	-8(%rdi), %rcx
.L1311:
	incq	%rdx
	movq	%rcx, -24(%rax)
	movq	%rdi, -16(%rdi)
	addq	$32, %rdi
	movb	$0, -32(%rdi)
	movq	$0, -40(%rdi)
	cmpq	%rsi, %rdx
	jnb	.L1373
.L1312:
	addq	$32, %rax
	leaq	-16(%rax), %r8
	movq	%r8, -32(%rax)
	movq	-16(%rdi), %rcx
	cmpq	%rcx, %rdi
	jne	.L1304
	movq	-8(%rdi), %rcx
	leaq	1(%rcx), %r9
	cmpl	$8, %r9d
	jnb	.L1305
	testb	$4, %r9b
	jne	.L1374
	testl	%r9d, %r9d
	je	.L1311
	movzbl	(%rdi), %ecx
	movb	%cl, (%r8)
	testb	$2, %r9b
	je	.L1366
	movl	%r9d, %r9d
	movzwl	-2(%rdi,%r9), %ecx
	movw	%cx, -2(%r8,%r9)
	movq	-8(%rdi), %rcx
	jmp	.L1311
	.p2align 4,,10
	.p2align 3
.L1373:
	movq	(%r12), %rdi
.L1303:
	movq	8(%r12), %rbx
	cmpq	%rdi, %rbx
	je	.L1313
	movq	%r12, 32(%rsp)
	movq	%rbx, %r12
	movq	%rdi, %rbx
	.p2align 4,,10
	.p2align 3
.L1315:
	subq	$32, %r12
	movq	(%r12), %rdi
	leaq	16(%r12), %rdx
	cmpq	%rdx, %rdi
	je	.L1314
	movq	16(%r12), %rax
	leaq	1(%rax), %rsi
	call	_ZdlPvm@PLT
.L1314:
	cmpq	%rbx, %r12
	jne	.L1315
	movq	32(%rsp), %r12
	movq	(%r12), %rdi
.L1313:
	movq	%r15, %rsi
	call	_ZdlPvm@PLT
.L1302:
	movq	(%rsp), %rcx
	leaq	32(%rcx,%r15), %rax
	movq	%rcx, (%r12)
	movq	%rax, 8(%r12)
	movq	40(%rsp), %rax
	addq	%rcx, %rax
	movq	%rax, 16(%r12)
	jmp	.L1282
	.p2align 4,,10
	.p2align 3
.L1305:
	movq	(%rdi), %rcx
	movq	%rcx, (%r8)
	movl	%r9d, %ecx
	movq	-8(%rdi,%rcx), %r10
	movq	%r10, -8(%r8,%rcx)
	leaq	-8(%rax), %rcx
	movq	%rdi, %r10
	andq	$-8, %rcx
	subq	%rcx, %r8
	addl	%r8d, %r9d
	subq	%r8, %r10
	andl	$-8, %r9d
	cmpl	$8, %r9d
	jb	.L1366
	andl	$-8, %r9d
	xorl	%r8d, %r8d
.L1309:
	movl	%r8d, %r11d
	addl	$8, %r8d
	movq	(%r10,%r11), %rbx
	movq	%rbx, (%rcx,%r11)
	cmpl	%r9d, %r8d
	jb	.L1309
	jmp	.L1366
	.p2align 4,,10
	.p2align 3
.L1368:
	leaq	56(%rsp), %rsi
	leaq	184(%rsp), %rdi
	xorl	%edx, %edx
.LEHB37:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERmm@PLT
.LEHE37:
	movq	%rax, 184(%rsp)
	movq	%rax, %rdi
	movq	56(%rsp), %rax
	movq	%rax, 200(%rsp)
.L1274:
	movq	%r14, %rdx
	movq	%rbx, %rsi
	call	memcpy@PLT
	movq	56(%rsp), %r14
	movq	184(%rsp), %rax
	jmp	.L1277
	.p2align 4,,10
	.p2align 3
.L1297:
	leaq	56(%rsp), %rsi
	xorl	%edx, %edx
	movq	%rbx, %rdi
	movq	%r8, 32(%rsp)
.LEHB38:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERmm@PLT
.LEHE38:
	movq	56(%rsp), %rdx
	movq	32(%rsp), %r8
	movq	%rax, (%rbx)
	movq	%rax, %rdi
	testq	%rdx, %rdx
	movq	%rdx, 16(%rbx)
	jne	.L1300
.L1298:
	movzbl	(%r8), %eax
	movb	%al, (%rdi)
	movq	56(%rsp), %rax
	jmp	.L1301
	.p2align 4,,10
	.p2align 3
.L1300:
	movq	$-1, %rax
	incq	%rdx
	je	.L1301
	jmp	.L1299
.L1372:
	shrq	$59, %rax
	je	.L1294
	movq	504(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L1375
.LEHB39:
	call	_ZSt28__throw_bad_array_new_lengthv@PLT
.L1294:
	movq	504(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L1376
	call	_ZSt17__throw_bad_allocv@PLT
.LEHE39:
.L1374:
	movl	(%rdi), %ecx
	movl	%r9d, %r9d
	movl	%ecx, (%r8)
	movl	-4(%rdi,%r9), %ecx
	movl	%ecx, -4(%r8,%r9)
	movq	-8(%rdi), %rcx
	jmp	.L1311
.L1371:
	call	__stack_chk_fail@PLT
.L1376:
	call	__stack_chk_fail@PLT
.L1375:
	call	__stack_chk_fail@PLT
.L1327:
	movq	%rax, %rbx
	vzeroupper
	jmp	.L1284
.L1330:
	movq	%rax, %rbx
	jmp	.L1367
.L1328:
	movq	%rax, %rbx
	jmp	.L1283
.L1358:
	jmp	.L1359
.L1326:
	movq	%rax, %rbx
	vzeroupper
	jmp	.L1317
.L1331:
	movq	%rax, %rbx
	jmp	.L1316
	.section	.gcc_except_table
.LLSDA163:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE163-.LLSDACSB163
.LLSDACSB163:
	.uleb128 .LEHB33-.LFB163
	.uleb128 .LEHE33-.LEHB33
	.uleb128 .L1327-.LFB163
	.uleb128 0
	.uleb128 .LEHB34-.LFB163
	.uleb128 .LEHE34-.LEHB34
	.uleb128 .L1330-.LFB163
	.uleb128 0
	.uleb128 .LEHB35-.LFB163
	.uleb128 .LEHE35-.LEHB35
	.uleb128 .L1328-.LFB163
	.uleb128 0
	.uleb128 .LEHB36-.LFB163
	.uleb128 .LEHE36-.LEHB36
	.uleb128 .L1326-.LFB163
	.uleb128 0
	.uleb128 .LEHB37-.LFB163
	.uleb128 .LEHE37-.LEHB37
	.uleb128 .L1358-.LFB163
	.uleb128 0
	.uleb128 .LEHB38-.LFB163
	.uleb128 .LEHE38-.LEHB38
	.uleb128 .L1331-.LFB163
	.uleb128 0
	.uleb128 .LEHB39-.LFB163
	.uleb128 .LEHE39-.LEHB39
	.uleb128 .L1326-.LFB163
	.uleb128 0
.LLSDACSE163:
	.section	.text.startup
	.cfi_endproc
	.section	.text.unlikely
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gcc_personality_v0
	.cfi_lsda 0x1b,.LLSDAC163
	.type	_ZN12_GLOBAL__N_1L5splitERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEc.cold, @function
_ZN12_GLOBAL__N_1L5splitERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEc.cold:
.LFSB163:
.L1360:
	.cfi_def_cfa 6, 16
	.cfi_offset 3, -56
	.cfi_offset 6, -16
	.cfi_offset 12, -48
	.cfi_offset 13, -40
	.cfi_offset 14, -32
	.cfi_offset 15, -24
	movq	504(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L1377
	leaq	.LC68(%rip), %rdi
.LEHB40:
	call	_ZSt19__throw_logic_errorPKc@PLT
.LEHE40:
.L1283:
	leaq	16+_ZTVNSt7__cxx1115basic_stringbufIcSt11char_traitsIcESaIcEEE(%rip), %rax
	movq	%rax, 112(%rsp)
.L1367:
	leaq	184(%rsp), %rdi
	vzeroupper
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv@PLT
.L1365:
	leaq	16+_ZTVSt15basic_streambufIcSt11char_traitsIcEE(%rip), %rax
	leaq	168(%rsp), %rdi
	movq	%rax, 112(%rsp)
	call	_ZNSt6localeD1Ev@PLT
	movq	8+_ZTTNSt7__cxx1119basic_istringstreamIcSt11char_traitsIcESaIcEEE(%rip), %rax
	movq	16+_ZTTNSt7__cxx1119basic_istringstreamIcSt11char_traitsIcESaIcEEE(%rip), %rcx
	movq	%rax, 96(%rsp)
	movq	-24(%rax), %rax
	movq	%rcx, 96(%rsp,%rax)
	xorl	%eax, %eax
	movq	%rax, 104(%rsp)
.L1284:
	leaq	16+_ZTVSt9basic_iosIcSt11char_traitsIcEE(%rip), %rax
	leaq	216(%rsp), %rdi
	movq	%rax, 216(%rsp)
	leaq	64(%rsp), %r14
	call	_ZNSt8ios_baseD2Ev@PLT
.L1285:
	movq	%r12, %rdi
	call	_ZN10primesieve6VectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS6_EED1Ev
	movq	%r14, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv@PLT
	movq	504(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L1378
	movq	%rbx, %rdi
.LEHB41:
	call	_Unwind_Resume@PLT
.LEHE41:
.L1377:
	call	__stack_chk_fail@PLT
.L1378:
	call	__stack_chk_fail@PLT
.L1329:
.L1359:
	movq	%rax, %rbx
	vzeroupper
	jmp	.L1365
.L1316:
	movq	40(%rsp), %rsi
	movq	(%rsp), %rdi
	vzeroupper
	call	_ZdlPvm@PLT
.L1317:
	leaq	96(%rsp), %rdi
	call	_ZNSt7__cxx1119basic_istringstreamIcSt11char_traitsIcESaIcEED1Ev@PLT
	jmp	.L1285
	.cfi_endproc
.LFE163:
	.section	.gcc_except_table
.LLSDAC163:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSEC163-.LLSDACSBC163
.LLSDACSBC163:
	.uleb128 .LEHB40-.LCOLDB69
	.uleb128 .LEHE40-.LEHB40
	.uleb128 .L1329-.LCOLDB69
	.uleb128 0
	.uleb128 .LEHB41-.LCOLDB69
	.uleb128 .LEHE41-.LEHB41
	.uleb128 0
	.uleb128 0
.LLSDACSEC163:
	.section	.text.unlikely
	.section	.text.startup
	.size	_ZN12_GLOBAL__N_1L5splitERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEc, .-_ZN12_GLOBAL__N_1L5splitERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEc
	.section	.text.unlikely
	.size	_ZN12_GLOBAL__N_1L5splitERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEc.cold, .-_ZN12_GLOBAL__N_1L5splitERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEc.cold
.LCOLDE69:
	.section	.text.startup
.LHOTE69:
	.section	.rodata.str1.8
	.align 8
.LC70:
	.string	"Vector: pos >= size() detected!"
	.section	.text.unlikely
.LCOLDB71:
	.section	.text.startup
.LHOTB71:
	.p2align 4
	.type	_ZN12_GLOBAL__N_1L15parseThreadListERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE, @function
_ZN12_GLOBAL__N_1L15parseThreadListERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE:
.LFB174:
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gcc_personality_v0
	.cfi_lsda 0x1b,.LLSDA174
	subq	$232, %rsp
	.cfi_def_cfa_offset 240
	movq	%fs:40, %rsi
	movq	%rsi, 168(%rsp)
	movq	%rdi, %rsi
	leaq	128(%rsp), %rdi
.LEHB42:
	call	_ZN12_GLOBAL__N_1L9getStringERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE
.LEHE42:
	movl	$44, %edx
	leaq	128(%rsp), %rsi
	leaq	64(%rsp), %rdi
.LEHB43:
	call	_ZN12_GLOBAL__N_1L5splitERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEc
.LEHE43:
	movq	%rbp, 192(%rsp)
	.cfi_offset 6, -48
	movq	72(%rsp), %rbp
	movq	%r12, 200(%rsp)
	.cfi_offset 12, -40
	movq	64(%rsp), %r12
	movq	%r12, 16(%rsp)
	cmpq	%rbp, %r12
	je	.L1380
	movq	%rbx, 184(%rsp)
	movq	%r13, 208(%rsp)
	movq	%r14, 216(%rsp)
	movq	%r15, 224(%rsp)
	movq	$0, 8(%rsp)
	.cfi_offset 3, -56
	.cfi_offset 13, -32
	.cfi_offset 14, -24
	.cfi_offset 15, -16
	.p2align 4,,10
	.p2align 3
.L1414:
	movl	$45, %edx
	movq	%r12, %rsi
	leaq	96(%rsp), %rdi
.LEHB44:
	call	_ZN12_GLOBAL__N_1L5splitERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEc
.LEHE44:
	movq	104(%rsp), %r14
	movq	96(%rsp), %rbx
	movq	%r14, %r8
	subq	%rbx, %r8
	cmpq	$32, %r8
	jne	.L1381
	incq	8(%rsp)
	cmpq	%rbx, %r14
	je	.L1445
	.p2align 4,,10
	.p2align 3
.L1409:
	subq	$32, %r14
	movq	(%r14), %rdi
	leaq	16(%r14), %rax
	cmpq	%rax, %rdi
	je	.L1408
	movq	16(%r14), %rax
	leaq	1(%rax), %rsi
	call	_ZdlPvm@PLT
.L1408:
	cmpq	%r14, %rbx
	jne	.L1409
.L1410:
	movq	112(%rsp), %rsi
	movq	%rbx, %rdi
	addq	$32, %r12
	subq	%rbx, %rsi
	call	_ZdlPvm@PLT
	cmpq	%r12, %rbp
	jne	.L1414
	.p2align 4,,10
	.p2align 3
.L1416:
	subq	$32, %rbp
	movq	0(%rbp), %rdi
	leaq	16(%rbp), %rax
	cmpq	%rax, %rdi
	je	.L1415
	movq	16(%rbp), %rax
	leaq	1(%rax), %rsi
	call	_ZdlPvm@PLT
.L1415:
	cmpq	%rbp, 16(%rsp)
	jne	.L1416
	movq	184(%rsp), %rbx
	.cfi_restore 3
	movq	208(%rsp), %r13
	.cfi_restore 13
	movq	216(%rsp), %r14
	.cfi_restore 14
	movq	224(%rsp), %r15
	.cfi_restore 15
.L1417:
	movq	80(%rsp), %rsi
	movq	16(%rsp), %rdi
	subq	%rdi, %rsi
	call	_ZdlPvm@PLT
.L1418:
	movq	128(%rsp), %rdi
	leaq	144(%rsp), %rax
	cmpq	%rax, %rdi
	je	.L1379
	movq	144(%rsp), %rax
	leaq	1(%rax), %rsi
	call	_ZdlPvm@PLT
.L1379:
	movq	168(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L1446
	movq	8(%rsp), %rax
	movq	192(%rsp), %rbp
	.cfi_restore 6
	movq	200(%rsp), %r12
	.cfi_restore 12
	addq	$232, %rsp
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L1381:
	.cfi_def_cfa_offset 240
	.cfi_offset 3, -56
	.cfi_offset 6, -48
	.cfi_offset 12, -40
	.cfi_offset 13, -32
	.cfi_offset 14, -24
	.cfi_offset 15, -16
	cmpq	%rbx, %r14
	je	.L1435
	movq	%r8, 32(%rsp)
	movq	(%rbx), %r15
	call	__errno_location@PLT
	movl	$10, %edx
	leaq	56(%rsp), %rsi
	movq	%rax, %r13
	movl	(%rax), %eax
	movq	%r15, %rdi
	movl	$0, 0(%r13)
	movl	%eax, 44(%rsp)
	call	__isoc23_strtoul@PLT
	cmpq	56(%rsp), %r15
	movq	32(%rsp), %r8
	movq	%rax, 24(%rsp)
	je	.L1447
	movl	0(%r13), %r15d
	cmpl	$34, %r15d
	je	.L1436
	testl	%r15d, %r15d
	jne	.L1393
	movl	44(%rsp), %eax
	movl	%eax, 0(%r13)
	movl	%eax, %r15d
.L1393:
	cmpq	$32, %r8
	jbe	.L1448
	movq	32(%rbx), %rdi
	movl	$0, 0(%r13)
	movl	$10, %edx
	leaq	56(%rsp), %rsi
	movq	%rdi, 32(%rsp)
	call	__isoc23_strtoul@PLT
	movq	32(%rsp), %rdi
	cmpq	56(%rsp), %rdi
	je	.L1449
	movl	0(%r13), %edx
	cmpl	$34, %edx
	je	.L1437
	testl	%edx, %edx
	jne	.L1405
	movl	%r15d, 0(%r13)
.L1405:
	movq	8(%rsp), %rcx
	subq	24(%rsp), %rax
	leaq	1(%rax,%rcx), %rax
	movq	%rax, 8(%rsp)
	jmp	.L1409
	.p2align 4,,10
	.p2align 3
.L1445:
	testq	%r14, %r14
	jne	.L1410
	addq	$32, %r12
	cmpq	%r12, %rbp
	jne	.L1414
	jmp	.L1416
.L1380:
	.cfi_restore 3
	.cfi_restore 13
	.cfi_restore 14
	.cfi_restore 15
	cmpq	$0, 16(%rsp)
	movq	$0, 8(%rsp)
	je	.L1418
	jmp	.L1417
.L1446:
	movq	%rbx, 184(%rsp)
	movq	%r13, 208(%rsp)
	movq	%r14, 216(%rsp)
	movq	%r15, 224(%rsp)
	.cfi_offset 3, -56
	.cfi_offset 13, -32
	.cfi_offset 14, -24
	.cfi_offset 15, -16
	call	__stack_chk_fail@PLT
.L1426:
	movq	%rax, %rbx
	vzeroupper
	jmp	.L1420
.L1449:
	jmp	.L1399
.L1425:
	.cfi_restore 3
	.cfi_restore 6
	.cfi_restore 12
	.cfi_restore 13
	.cfi_restore 14
	.cfi_restore 15
	movq	%rbx, 184(%rsp)
	.cfi_offset 3, -56
	movq	%rax, %rbx
	vzeroupper
	jmp	.L1421
.L1447:
	.cfi_offset 6, -48
	.cfi_offset 12, -40
	.cfi_offset 13, -32
	.cfi_offset 14, -24
	.cfi_offset 15, -16
	jmp	.L1386
.L1448:
	jmp	.L1394
	.section	.gcc_except_table
.LLSDA174:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE174-.LLSDACSB174
.LLSDACSB174:
	.uleb128 .LEHB42-.LFB174
	.uleb128 .LEHE42-.LEHB42
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB43-.LFB174
	.uleb128 .LEHE43-.LEHB43
	.uleb128 .L1425-.LFB174
	.uleb128 0
	.uleb128 .LEHB44-.LFB174
	.uleb128 .LEHE44-.LEHB44
	.uleb128 .L1426-.LFB174
	.uleb128 0
.LLSDACSE174:
	.section	.text.startup
	.cfi_endproc
	.section	.text.unlikely
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gcc_personality_v0
	.cfi_lsda 0x1b,.LLSDAC174
	.type	_ZN12_GLOBAL__N_1L15parseThreadListERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE.cold, @function
_ZN12_GLOBAL__N_1L15parseThreadListERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE.cold:
.LFSB174:
.L1435:
	.cfi_def_cfa_offset 240
	.cfi_offset 3, -56
	.cfi_offset 6, -48
	.cfi_offset 12, -40
	.cfi_offset 13, -32
	.cfi_offset 14, -24
	.cfi_offset 15, -16
	movl	$16, %edi
	call	__cxa_allocate_exception@PLT
	leaq	.LC70(%rip), %rsi
	movq	%rax, %rdi
	movq	%rax, %rbp
.LEHB45:
	call	_ZNSt12out_of_rangeC1EPKc@PLT
.LEHE45:
	movq	168(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L1450
	movq	_ZNSt12out_of_rangeD1Ev@GOTPCREL(%rip), %rdx
	leaq	_ZTISt12out_of_range(%rip), %rsi
	movq	%rbp, %rdi
.LEHB46:
	call	__cxa_throw@PLT
.LEHE46:
.L1437:
	movq	168(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L1451
	leaq	.LC64(%rip), %rdi
.LEHB47:
	call	_ZSt20__throw_out_of_rangePKc@PLT
.LEHE47:
.L1450:
	call	__stack_chk_fail@PLT
.L1451:
	call	__stack_chk_fail@PLT
.L1428:
.L1444:
	movq	%rbp, %rdi
	movq	%rax, %rbx
	vzeroupper
	call	__cxa_free_exception@PLT
	jmp	.L1389
.L1436:
	movq	168(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L1452
	leaq	.LC64(%rip), %rdi
.LEHB48:
	call	_ZSt20__throw_out_of_rangePKc@PLT
.LEHE48:
.L1431:
	cmpl	$0, 0(%r13)
	je	.L1453
.L1443:
	movq	%rax, %rbx
	vzeroupper
.L1389:
	leaq	96(%rsp), %rdi
	call	_ZN10primesieve6VectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS6_EED1Ev
.L1420:
	leaq	64(%rsp), %rdi
	call	_ZN10primesieve6VectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS6_EED1Ev
	movq	192(%rsp), %rbp
	.cfi_restore 6
	movq	200(%rsp), %r12
	.cfi_restore 12
	movq	208(%rsp), %r13
	.cfi_restore 13
	movq	216(%rsp), %r14
	.cfi_restore 14
	movq	224(%rsp), %r15
	.cfi_restore 15
.L1421:
	leaq	128(%rsp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv@PLT
	movq	168(%rsp), %rax
	subq	%fs:40, %rax
	movq	%rbp, 192(%rsp)
	movq	%r12, 200(%rsp)
	movq	%r13, 208(%rsp)
	movq	%r14, 216(%rsp)
	movq	%r15, 224(%rsp)
	.cfi_offset 6, -48
	.cfi_offset 12, -40
	.cfi_offset 13, -32
	.cfi_offset 14, -24
	.cfi_offset 15, -16
	jne	.L1454
	movq	%rbx, %rdi
.LEHB49:
	call	_Unwind_Resume@PLT
.LEHE49:
.L1454:
	call	__stack_chk_fail@PLT
.L1427:
	jmp	.L1443
.L1399:
	movq	168(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L1455
	leaq	.LC64(%rip), %rdi
.LEHB50:
	call	_ZSt24__throw_invalid_argumentPKc@PLT
.LEHE50:
.L1394:
	movl	$16, %edi
	call	__cxa_allocate_exception@PLT
	leaq	.LC70(%rip), %rsi
	movq	%rax, %rdi
	movq	%rax, %rbp
.LEHB51:
	call	_ZNSt12out_of_rangeC1EPKc@PLT
.LEHE51:
	movq	168(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L1456
	movq	_ZNSt12out_of_rangeD1Ev@GOTPCREL(%rip), %rdx
	leaq	_ZTISt12out_of_range(%rip), %rsi
	movq	%rbp, %rdi
.LEHB52:
	call	__cxa_throw@PLT
.LEHE52:
.L1455:
	call	__stack_chk_fail@PLT
.L1456:
	call	__stack_chk_fail@PLT
.L1430:
	jmp	.L1444
.L1453:
	movl	%r15d, 0(%r13)
	jmp	.L1443
.L1386:
	movq	168(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L1457
	leaq	.LC64(%rip), %rdi
.LEHB53:
	call	_ZSt24__throw_invalid_argumentPKc@PLT
.LEHE53:
.L1452:
	call	__stack_chk_fail@PLT
.L1457:
	call	__stack_chk_fail@PLT
.L1429:
	cmpl	$0, 0(%r13)
	jne	.L1443
	movl	44(%rsp), %ecx
	movl	%ecx, 0(%r13)
	jmp	.L1443
	.cfi_endproc
.LFE174:
	.section	.gcc_except_table
.LLSDAC174:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSEC174-.LLSDACSBC174
.LLSDACSBC174:
	.uleb128 .LEHB45-.LCOLDB71
	.uleb128 .LEHE45-.LEHB45
	.uleb128 .L1428-.LCOLDB71
	.uleb128 0
	.uleb128 .LEHB46-.LCOLDB71
	.uleb128 .LEHE46-.LEHB46
	.uleb128 .L1427-.LCOLDB71
	.uleb128 0
	.uleb128 .LEHB47-.LCOLDB71
	.uleb128 .LEHE47-.LEHB47
	.uleb128 .L1431-.LCOLDB71
	.uleb128 0
	.uleb128 .LEHB48-.LCOLDB71
	.uleb128 .LEHE48-.LEHB48
	.uleb128 .L1429-.LCOLDB71
	.uleb128 0
	.uleb128 .LEHB49-.LCOLDB71
	.uleb128 .LEHE49-.LEHB49
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB50-.LCOLDB71
	.uleb128 .LEHE50-.LEHB50
	.uleb128 .L1431-.LCOLDB71
	.uleb128 0
	.uleb128 .LEHB51-.LCOLDB71
	.uleb128 .LEHE51-.LEHB51
	.uleb128 .L1430-.LCOLDB71
	.uleb128 0
	.uleb128 .LEHB52-.LCOLDB71
	.uleb128 .LEHE52-.LEHB52
	.uleb128 .L1427-.LCOLDB71
	.uleb128 0
	.uleb128 .LEHB53-.LCOLDB71
	.uleb128 .LEHE53-.LEHB53
	.uleb128 .L1429-.LCOLDB71
	.uleb128 0
.LLSDACSEC174:
	.section	.text.unlikely
	.section	.text.startup
	.size	_ZN12_GLOBAL__N_1L15parseThreadListERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE, .-_ZN12_GLOBAL__N_1L15parseThreadListERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE
	.section	.text.unlikely
	.size	_ZN12_GLOBAL__N_1L15parseThreadListERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE.cold, .-_ZN12_GLOBAL__N_1L15parseThreadListERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE.cold
.LCOLDE71:
	.section	.text.startup
.LHOTE71:
	.section	.rodata.str1.8
	.align 8
.LC72:
	.string	"/sys/devices/system/cpu/online"
	.section	.rodata.str1.1
.LC73:
	.string	"/sys/devices/system/cpu/cpu"
.LC74:
	.string	"/cache/index"
.LC75:
	.string	"/level"
.LC76:
	.string	"/type"
.LC77:
	.string	"Unified"
.LC78:
	.string	"/size"
.LC79:
	.string	"/shared_cpu_list"
.LC80:
	.string	"/shared_cpu_map"
	.section	.text.unlikely
	.align 2
.LCOLDB81:
	.section	.text.startup
.LHOTB81:
	.align 2
	.p2align 4
	.type	_ZN10primesieve7CpuInfo4initEv.constprop.0, @function
_ZN10primesieve7CpuInfo4initEv.constprop.0:
.LFB178:
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gcc_personality_v0
	.cfi_lsda 0x1b,.LLSDA178
	pushq	%r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	pushq	%r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	pushq	%r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	pushq	%r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	pushq	%rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	pushq	%rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	subq	$504, %rsp
	.cfi_def_cfa_offset 560
	movq	%fs:40, %rsi
	movq	%rsi, 488(%rsp)
	leaq	.LC72(%rip), %rsi
	leaq	160(%rsp), %rdi
.LEHB54:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_.isra.0
.LEHE54:
	leaq	160(%rsp), %rdi
.LEHB55:
	call	_ZN12_GLOBAL__N_1L15parseThreadListERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE
.LEHE55:
	movq	%rax, _ZN10primesieve7cpuInfoE(%rip)
	movq	%rax, %rbx
	vpxor	%xmm0, %xmm0, %xmm0
	leaq	120(%rsp), %rax
	vpinsrq	$1, %rax, %xmm0, %xmm0
	movl	$24, %edi
	movl	$0, 120(%rsp)
	movq	%rax, 144(%rsp)
	movq	$0, 152(%rsp)
	vmovdqa	%xmm0, 128(%rsp)
.LEHB56:
	call	_Znwm@PLT
.LEHE56:
	movq	%rax, 56(%rsp)
	movq	$0, (%rax)
	cmpq	$1, %rbx
	jbe	.L1920
	movq	56(%rsp), %rsi
	leaq	-1(%rbx), %rax
	movq	%rax, 8(%rsi)
	cmpq	$2, %rbx
	je	.L1921
	movq	56(%rsp), %rax
	shrq	%rbx
	leaq	24(%rax), %rsi
	movq	%rbx, 16(%rax)
	movq	%rsi, 48(%rsp)
.L1460:
	movq	56(%rsp), %rax
	movabsq	$3777893186295716171, %rbx
	movq	%rax, 32(%rsp)
	.p2align 4,,10
	.p2align 3
.L1606:
	movq	32(%rsp), %rax
	movq	$0, (%rsp)
	movq	(%rax), %rax
	movq	%rax, 24(%rsp)
.L1605:
	movq	(%rsp), %rdx
	leaq	464(%rsp), %rax
	movl	$1, %esi
	leaq	448(%rsp), %rdi
	movq	%rax, 448(%rsp)
	movb	$0, 464(%rsp)
	movq	$0, 456(%rsp)
.LEHB57:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE22__resize_and_overwriteIZNS_9to_stringEmEUlPcmE_EEvmT_
.LEHE57:
	movq	24(%rsp), %rcx
	cmpq	$9, %rcx
	jbe	.L1736
	movl	$1, %esi
	jmp	.L1469
	.p2align 4,,10
	.p2align 3
.L1466:
	cmpq	$999, %rcx
	jbe	.L1922
	cmpq	$9999, %rcx
	jbe	.L1923
	movq	%rcx, %rax
	addl	$4, %esi
	mulq	%rbx
	cmpq	$99999, %rcx
	jbe	.L1465
	shrq	$11, %rdx
	movq	%rdx, %rcx
.L1469:
	cmpq	$99, %rcx
	ja	.L1466
	incl	%esi
.L1465:
	movq	24(%rsp), %rdx
	leaq	368(%rsp), %rbp
	leaq	352(%rsp), %rdi
	movb	$0, 368(%rsp)
	movq	%rbp, 352(%rsp)
	movq	$0, 360(%rsp)
.LEHB58:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE22__resize_and_overwriteIZNS_9to_stringEmEUlPcmE_EEvmT_
.LEHE58:
	movl	$27, %r8d
	leaq	.LC73(%rip), %rcx
	xorl	%edx, %edx
	xorl	%esi, %esi
	leaq	352(%rsp), %rdi
.LEHB59:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEmmPKcm@PLT
.LEHE59:
	leaq	400(%rsp), %r13
	leaq	16(%rax), %rdx
	movq	%r13, 384(%rsp)
	movq	(%rax), %rcx
	cmpq	%rdx, %rcx
	je	.L1924
	movq	%rcx, 384(%rsp)
	movq	16(%rax), %rcx
	movq	%rcx, 400(%rsp)
.L1480:
	movq	8(%rax), %rcx
	movq	$0, 8(%rax)
	movq	%rdx, (%rax)
	movq	%rcx, 392(%rsp)
	movb	$0, 16(%rax)
	movabsq	$-9223372036854775795, %rax
	addq	392(%rsp), %rax
	cmpq	$11, %rax
	jbe	.L1865
	leaq	384(%rsp), %rax
	movl	$12, %edx
	leaq	.LC74(%rip), %rsi
	movq	%rax, %rdi
	movq	%rax, 8(%rsp)
.LEHB60:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcm@PLT
.LEHE60:
	leaq	432(%rsp), %r12
	leaq	16(%rax), %rdx
	movq	%r12, 416(%rsp)
	movq	(%rax), %rcx
	cmpq	%rdx, %rcx
	je	.L1925
	movq	%rcx, 416(%rsp)
	movq	16(%rax), %rcx
	movq	%rcx, 432(%rsp)
.L1490:
	movq	8(%rax), %rcx
	movq	%rdx, (%rax)
	movq	$0, 8(%rax)
	movq	%rcx, 424(%rsp)
	movb	$0, 16(%rax)
	movq	424(%rsp), %r8
	movq	456(%rsp), %rdx
	movq	416(%rsp), %rcx
	movq	448(%rsp), %rsi
	leaq	(%r8,%rdx), %rax
	cmpq	%r12, %rcx
	je	.L1926
	cmpq	%rax, 432(%rsp)
	jnb	.L1496
	leaq	464(%rsp), %rdi
	cmpq	%rdi, %rsi
	je	.L1496
.L1494:
	cmpq	%rax, 464(%rsp)
	jnb	.L1927
.L1496:
	movabsq	$9223372036854775806, %rax
	subq	%r8, %rax
	cmpq	%rdx, %rax
	jb	.L1866
.L1493:
	leaq	416(%rsp), %r14
	movq	%r14, %rdi
.LEHB61:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcm@PLT
.LEHE61:
	leaq	336(%rsp), %rdi
	leaq	16(%rax), %rdx
	movq	%rdi, 320(%rsp)
	movq	%rdi, 16(%rsp)
	movq	(%rax), %rcx
	cmpq	%rdx, %rcx
	je	.L1928
.L1507:
	movq	%rcx, 320(%rsp)
	movq	16(%rax), %rcx
	movq	%rcx, 336(%rsp)
.L1514:
	movq	8(%rax), %rcx
	movq	%rcx, 328(%rsp)
	movq	%rdx, (%rax)
	movb	$0, 16(%rax)
	movq	$0, 8(%rax)
	movq	416(%rsp), %rdi
	cmpq	%r12, %rdi
	je	.L1515
	movq	432(%rsp), %rax
	leaq	1(%rax), %rsi
	call	_ZdlPvm@PLT
.L1515:
	movq	384(%rsp), %rdi
	cmpq	%r13, %rdi
	je	.L1516
	movq	400(%rsp), %rax
	leaq	1(%rax), %rsi
	call	_ZdlPvm@PLT
.L1516:
	movq	352(%rsp), %rdi
	cmpq	%rbp, %rdi
	je	.L1517
	movq	368(%rsp), %rax
	leaq	1(%rax), %rsi
	call	_ZdlPvm@PLT
.L1517:
	movq	448(%rsp), %rdi
	leaq	464(%rsp), %rax
	cmpq	%rax, %rdi
	je	.L1518
	movq	464(%rsp), %rax
	leaq	1(%rax), %rsi
	call	_ZdlPvm@PLT
.L1518:
	movq	328(%rsp), %r15
	leaq	352(%rsp), %rdi
	movq	320(%rsp), %r14
	movq	%rbp, 352(%rsp)
	movb	$0, 368(%rsp)
	leaq	6(%r15), %rsi
	movq	$0, 360(%rsp)
.LEHB62:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7reserveEm@PLT
	movabsq	$9223372036854775806, %rax
	subq	360(%rsp), %rax
	cmpq	%r15, %rax
	jb	.L1867
	movq	%r15, %rdx
	movq	%r14, %rsi
	leaq	352(%rsp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcm@PLT
	movabsq	$-9223372036854775801, %rax
	addq	360(%rsp), %rax
	cmpq	$5, %rax
	jbe	.L1868
	movl	$6, %edx
	leaq	.LC75(%rip), %rsi
	leaq	352(%rsp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcm@PLT
.LEHE62:
	leaq	352(%rsp), %rsi
	leaq	448(%rsp), %rdi
.LEHB63:
	call	_ZN12_GLOBAL__N_1L9getStringERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE
.LEHE63:
	cmpq	$0, 456(%rsp)
	movq	448(%rsp), %r15
	je	.L1526
	call	__errno_location@PLT
	leaq	104(%rsp), %rsi
	movl	$10, %edx
	movq	%r15, %rdi
	movq	%rax, %r14
	movl	(%rax), %eax
	movl	$0, (%r14)
	movl	%eax, 40(%rsp)
	call	__isoc23_strtoul@PLT
	cmpq	104(%rsp), %r15
	je	.L1869
	movl	(%r14), %edx
	cmpl	$34, %edx
	je	.L1870
	testl	%edx, %edx
	jne	.L1531
	movl	40(%rsp), %esi
	movl	%esi, (%r14)
.L1531:
	movq	448(%rsp), %rdi
	leaq	464(%rsp), %rsi
	cmpq	%rsi, %rdi
	je	.L1532
	movq	%rax, 40(%rsp)
	movq	464(%rsp), %rax
	leaq	1(%rax), %rsi
	call	_ZdlPvm@PLT
	movq	40(%rsp), %rax
.L1532:
	cmpq	$1, %rax
	jne	.L1538
	movq	328(%rsp), %r15
	movq	8(%rsp), %rdi
	movq	%r13, 384(%rsp)
	movb	$0, 400(%rsp)
	movq	320(%rsp), %r14
	leaq	5(%r15), %rsi
	movq	$0, 392(%rsp)
.LEHB64:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7reserveEm@PLT
	movabsq	$9223372036854775806, %rax
	subq	392(%rsp), %rax
	cmpq	%r15, %rax
	jb	.L1871
	movq	8(%rsp), %rdi
	movq	%r15, %rdx
	movq	%r14, %rsi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcm@PLT
	movabsq	$-9223372036854775802, %rax
	addq	392(%rsp), %rax
	cmpq	$4, %rax
	jbe	.L1872
	movq	8(%rsp), %rdi
	movl	$5, %edx
	leaq	.LC76(%rip), %rsi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcm@PLT
.LEHE64:
	movq	8(%rsp), %rsi
	leaq	416(%rsp), %rdi
.LEHB65:
	call	_ZN12_GLOBAL__N_1L9getStringERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE
.LEHE65:
	movq	424(%rsp), %rax
	movq	416(%rsp), %rdi
	cmpq	$4, %rax
	je	.L1929
	cmpq	$7, %rax
	jne	.L1548
	cmpl	$1718185557, (%rdi)
	je	.L1930
	.p2align 4,,10
	.p2align 3
.L1548:
	cmpq	%r12, %rdi
	je	.L1601
	movq	432(%rsp), %rax
	leaq	1(%rax), %rsi
	call	_ZdlPvm@PLT
.L1601:
	movq	384(%rsp), %rdi
	cmpq	%r13, %rdi
	je	.L1538
	movq	400(%rsp), %rax
	leaq	1(%rax), %rsi
	call	_ZdlPvm@PLT
.L1538:
	movq	352(%rsp), %rdi
	cmpq	%rbp, %rdi
	je	.L1603
	movq	368(%rsp), %rax
	leaq	1(%rax), %rsi
	call	_ZdlPvm@PLT
.L1603:
	movq	320(%rsp), %rdi
	cmpq	16(%rsp), %rdi
	je	.L1604
	movq	336(%rsp), %rax
	leaq	1(%rax), %rsi
	call	_ZdlPvm@PLT
.L1604:
	incq	(%rsp)
	cmpq	$4, (%rsp)
	jne	.L1605
.L1600:
	addq	$8, 32(%rsp)
	movq	32(%rsp), %rax
	cmpq	%rax, 48(%rsp)
	jne	.L1606
	movq	152(%rsp), %rax
	testq	%rax, %rax
	jne	.L1931
.L1607:
	movq	56(%rsp), %rdi
	movl	$24, %esi
	call	_ZdlPvm@PLT
	movq	128(%rsp), %rdi
	call	_ZNSt8_Rb_treeImSt4pairIKmmESt10_Select1stIS2_ESt4lessImESaIS2_EE8_M_eraseEPSt13_Rb_tree_nodeIS2_E.isra.0
	movq	160(%rsp), %rdi
	leaq	176(%rsp), %rax
	cmpq	%rax, %rdi
	je	.L1458
	movq	176(%rsp), %rax
	leaq	1(%rax), %rsi
	call	_ZdlPvm@PLT
.L1458:
	movq	488(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L1932
	addq	$504, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	popq	%rbx
	.cfi_def_cfa_offset 48
	popq	%rbp
	.cfi_def_cfa_offset 40
	popq	%r12
	.cfi_def_cfa_offset 32
	popq	%r13
	.cfi_def_cfa_offset 24
	popq	%r14
	.cfi_def_cfa_offset 16
	popq	%r15
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L1526:
	.cfi_restore_state
	leaq	464(%rsp), %rax
	cmpq	%rax, %r15
	je	.L1538
	movq	464(%rsp), %rax
	movq	%r15, %rdi
	leaq	1(%rax), %rsi
	call	_ZdlPvm@PLT
	jmp	.L1538
	.p2align 4,,10
	.p2align 3
.L1922:
	addl	$2, %esi
	jmp	.L1465
	.p2align 4,,10
	.p2align 3
.L1923:
	addl	$3, %esi
	jmp	.L1465
	.p2align 4,,10
	.p2align 3
.L1927:
	xorl	%edx, %edx
	leaq	448(%rsp), %rdi
	leaq	416(%rsp), %r14
	xorl	%esi, %esi
.LEHB66:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEmmPKcm@PLT
.LEHE66:
	leaq	336(%rsp), %rsi
	leaq	16(%rax), %rdx
	movq	%rsi, 320(%rsp)
	movq	%rsi, 16(%rsp)
	movq	(%rax), %rcx
	cmpq	%rdx, %rcx
	jne	.L1507
	movq	%rsi, %r8
	movq	8(%rax), %rsi
	leaq	1(%rsi), %rcx
	movq	%rdx, %rsi
	cmpl	$8, %ecx
	jnb	.L1933
	.p2align 4,,10
	.p2align 3
.L1508:
	xorl	%edi, %edi
	testb	$4, %cl
	je	.L1511
	movl	(%rsi), %edi
	movl	%edi, (%r8)
	movl	$4, %edi
.L1511:
	testb	$2, %cl
	je	.L1512
	movzwl	(%rsi,%rdi), %r9d
	movw	%r9w, (%r8,%rdi)
	addq	$2, %rdi
.L1512:
	andl	$1, %ecx
	je	.L1514
	movzbl	(%rsi,%rdi), %ecx
	movb	%cl, (%r8,%rdi)
	jmp	.L1514
	.p2align 4,,10
	.p2align 3
.L1926:
	cmpq	$15, %rax
	jbe	.L1493
	leaq	464(%rsp), %rdi
	cmpq	%rdi, %rsi
	jne	.L1494
	jmp	.L1493
	.p2align 4,,10
	.p2align 3
.L1925:
	movq	8(%rax), %rsi
	movq	%r12, %r8
	leaq	1(%rsi), %rcx
	movq	%rdx, %rsi
	cmpl	$8, %ecx
	jnb	.L1934
.L1484:
	xorl	%edi, %edi
	testb	$4, %cl
	je	.L1487
	movl	(%rsi), %edi
	movl	%edi, (%r8)
	movl	$4, %edi
.L1487:
	testb	$2, %cl
	je	.L1488
	movzwl	(%rsi,%rdi), %r9d
	movw	%r9w, (%r8,%rdi)
	addq	$2, %rdi
.L1488:
	andl	$1, %ecx
	je	.L1490
	movzbl	(%rsi,%rdi), %ecx
	movb	%cl, (%r8,%rdi)
	jmp	.L1490
	.p2align 4,,10
	.p2align 3
.L1924:
	movq	8(%rax), %rsi
	movq	%r13, %r8
	leaq	1(%rsi), %rcx
	movq	%rdx, %rsi
	cmpl	$8, %ecx
	jnb	.L1935
.L1474:
	xorl	%edi, %edi
	testb	$4, %cl
	je	.L1477
	movl	(%rsi), %edi
	movl	%edi, (%r8)
	movl	$4, %edi
.L1477:
	testb	$2, %cl
	je	.L1478
	movzwl	(%rsi,%rdi), %r9d
	movw	%r9w, (%r8,%rdi)
	addq	$2, %rdi
.L1478:
	andl	$1, %ecx
	je	.L1480
	movzbl	(%rsi,%rdi), %ecx
	movb	%cl, (%r8,%rdi)
	jmp	.L1480
	.p2align 4,,10
	.p2align 3
.L1928:
	movq	8(%rax), %rsi
	movq	%rdi, %r8
	leaq	1(%rsi), %rcx
	movq	%rdx, %rsi
	cmpl	$8, %ecx
	jb	.L1508
	movl	%ecx, %r8d
	xorl	%esi, %esi
	andl	$-8, %r8d
.L1509:
	movl	%esi, %edi
	movq	16(%rsp), %r10
	addl	$8, %esi
	movq	(%rdx,%rdi), %r9
	movq	%r9, (%r10,%rdi)
	cmpl	%r8d, %esi
	jb	.L1509
	leaq	(%r10,%rsi), %r8
	addq	%rdx, %rsi
	jmp	.L1508
	.p2align 4,,10
	.p2align 3
.L1929:
	cmpl	$1635017028, (%rdi)
	jne	.L1548
.L1546:
	movq	328(%rsp), %rdx
	leaq	464(%rsp), %rax
	leaq	448(%rsp), %rdi
	movb	$0, 464(%rsp)
	movq	%rax, 448(%rsp)
	movq	320(%rsp), %r15
	leaq	5(%rdx), %rsi
	movq	$0, 456(%rsp)
	movq	%rdx, 40(%rsp)
.LEHB67:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7reserveEm@PLT
	movabsq	$9223372036854775806, %rax
	movq	40(%rsp), %rdx
	subq	456(%rsp), %rax
	cmpq	%rdx, %rax
	jb	.L1873
	movq	%r15, %rsi
	leaq	448(%rsp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcm@PLT
	movabsq	$-9223372036854775802, %rax
	addq	456(%rsp), %rax
	cmpq	$4, %rax
	jbe	.L1874
	movl	$5, %edx
	leaq	.LC78(%rip), %rsi
	leaq	448(%rsp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcm@PLT
.LEHE67:
	leaq	448(%rsp), %rdi
.LEHB68:
	call	_ZN12_GLOBAL__N_1L12getCacheSizeERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE
.LEHE68:
	movq	%rax, %r15
	testq	%rax, %rax
	jne	.L1936
	movq	448(%rsp), %rdi
	leaq	464(%rsp), %rax
	cmpq	%rax, %rdi
	je	.L1911
	movq	464(%rsp), %rax
	leaq	1(%rax), %rsi
	call	_ZdlPvm@PLT
.L1911:
	movq	416(%rsp), %rdi
	jmp	.L1548
.L1935:
	movl	%ecx, %r8d
	xorl	%esi, %esi
	andl	$-8, %r8d
.L1475:
	movl	%esi, %edi
	addl	$8, %esi
	movq	(%rdx,%rdi), %r9
	movq	%r9, 0(%r13,%rdi)
	cmpl	%r8d, %esi
	jb	.L1475
	leaq	0(%r13,%rsi), %r8
	addq	%rdx, %rsi
	jmp	.L1474
.L1934:
	movl	%ecx, %r8d
	xorl	%esi, %esi
	andl	$-8, %r8d
.L1485:
	movl	%esi, %edi
	addl	$8, %esi
	movq	(%rdx,%rdi), %r9
	movq	%r9, (%r12,%rdi)
	cmpl	%r8d, %esi
	jb	.L1485
	leaq	(%r12,%rsi), %r8
	addq	%rdx, %rsi
	jmp	.L1484
.L1736:
	movl	$1, %esi
	jmp	.L1465
.L1930:
	cmpl	$1684367718, 3(%rdi)
	jne	.L1548
	jmp	.L1546
.L1933:
	movl	%ecx, %r8d
	xorl	%esi, %esi
	andl	$-8, %r8d
.L1499:
	movl	%esi, %edi
	movq	16(%rsp), %r11
	addl	$8, %esi
	movq	(%rdx,%rdi), %r9
	movq	%r9, (%r11,%rdi)
	cmpl	%r8d, %esi
	jb	.L1499
	leaq	(%r11,%rsi), %r8
	addq	%rdx, %rsi
	jmp	.L1508
.L1920:
	addq	$8, %rax
	movq	%rax, 48(%rsp)
	jmp	.L1460
.L1936:
	movq	128(%rsp), %rcx
	testq	%rcx, %rcx
	je	.L1738
	movq	%rcx, %rax
	leaq	120(%rsp), %r8
	jmp	.L1561
.L1938:
	movq	%rsi, %rax
	testq	%rax, %rax
	je	.L1937
.L1561:
	movq	16(%rax), %rdx
	movq	24(%rax), %rsi
	cmpq	%r15, 32(%rax)
	jb	.L1938
	movq	%rax, %r8
	movq	%rdx, %rax
	testq	%rax, %rax
	jne	.L1561
.L1937:
	leaq	120(%rsp), %rax
	cmpq	%rax, %r8
	je	.L1740
	cmpq	32(%r8), %r15
	jb	.L1939
.L1563:
	movq	448(%rsp), %rdi
	leaq	464(%rsp), %rax
	cmpq	%rax, %rdi
	je	.L1595
	movq	464(%rsp), %rax
	leaq	1(%rax), %rsi
	call	_ZdlPvm@PLT
.L1595:
	movq	416(%rsp), %rdi
	cmpq	%r12, %rdi
	je	.L1596
	movq	432(%rsp), %rax
	leaq	1(%rax), %rsi
	call	_ZdlPvm@PLT
.L1596:
	movq	384(%rsp), %rdi
	cmpq	%r13, %rdi
	je	.L1597
	movq	400(%rsp), %rax
	leaq	1(%rax), %rsi
	call	_ZdlPvm@PLT
.L1597:
	movq	352(%rsp), %rdi
	cmpq	%rbp, %rdi
	je	.L1598
	movq	368(%rsp), %rax
	leaq	1(%rax), %rsi
	call	_ZdlPvm@PLT
.L1598:
	movq	320(%rsp), %rdi
	cmpq	16(%rsp), %rdi
	je	.L1600
	movq	336(%rsp), %rax
	leaq	1(%rax), %rsi
	call	_ZdlPvm@PLT
	jmp	.L1600
.L1931:
	decq	%rax
	movq	136(%rsp), %rdi
	shrq	%rax
	je	.L1608
	leaq	-1(%rax), %rbx
.L1609:
	call	_ZSt18_Rb_tree_incrementPSt18_Rb_tree_node_base@PLT
	movq	%rax, %rdi
	subq	$1, %rbx
	jnb	.L1609
.L1608:
	movq	40(%rdi), %rax
	xorl	%r10d, %r10d
	movabsq	$3777893186295716171, %rbx
	movq	%r10, (%rsp)
	movq	%rax, 32(%rsp)
.L1717:
	movq	(%rsp), %rdx
	leaq	464(%rsp), %rax
	movl	$1, %esi
	leaq	448(%rsp), %rdi
	movq	%rax, 448(%rsp)
	movb	$0, 464(%rsp)
	movq	$0, 456(%rsp)
.LEHB69:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE22__resize_and_overwriteIZNS_9to_stringEmEUlPcmE_EEvmT_
.LEHE69:
	movq	32(%rsp), %rcx
	cmpq	$9, %rcx
	jbe	.L1749
	movl	$1, %esi
	jmp	.L1616
	.p2align 4,,10
	.p2align 3
.L1613:
	cmpq	$999, %rcx
	jbe	.L1940
	cmpq	$9999, %rcx
	jbe	.L1941
	movq	%rcx, %rax
	addl	$4, %esi
	mulq	%rbx
	cmpq	$99999, %rcx
	jbe	.L1612
	shrq	$11, %rdx
	movq	%rdx, %rcx
.L1616:
	cmpq	$99, %rcx
	ja	.L1613
	incl	%esi
.L1612:
	movq	32(%rsp), %rdx
	leaq	352(%rsp), %rdi
	movq	%rbp, 352(%rsp)
	movb	$0, 368(%rsp)
	movq	$0, 360(%rsp)
.LEHB70:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE22__resize_and_overwriteIZNS_9to_stringEmEUlPcmE_EEvmT_
.LEHE70:
	movl	$27, %r8d
	leaq	.LC73(%rip), %rcx
	xorl	%edx, %edx
	xorl	%esi, %esi
	leaq	352(%rsp), %rdi
.LEHB71:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEmmPKcm@PLT
.LEHE71:
	movq	%r13, 384(%rsp)
	leaq	16(%rax), %rdx
	movq	(%rax), %rcx
	cmpq	%rdx, %rcx
	je	.L1942
	movq	%rcx, 384(%rsp)
	movq	16(%rax), %rcx
	movq	%rcx, 400(%rsp)
.L1621:
	movq	8(%rax), %rcx
	movq	$0, 8(%rax)
	movq	%rdx, (%rax)
	movq	%rcx, 392(%rsp)
	movb	$0, 16(%rax)
	movabsq	$-9223372036854775795, %rax
	addq	392(%rsp), %rax
	cmpq	$11, %rax
	jbe	.L1875
	movq	8(%rsp), %rdi
	movl	$12, %edx
	leaq	.LC74(%rip), %rsi
.LEHB72:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcm@PLT
.LEHE72:
	movq	%r12, 416(%rsp)
	leaq	16(%rax), %rdx
	movq	(%rax), %rcx
	cmpq	%rdx, %rcx
	je	.L1943
	movq	%rcx, 416(%rsp)
	movq	16(%rax), %rcx
	movq	%rcx, 432(%rsp)
.L1625:
	movq	8(%rax), %rcx
	movq	%rdx, (%rax)
	movq	$0, 8(%rax)
	movq	%rcx, 424(%rsp)
	movb	$0, 16(%rax)
	movq	424(%rsp), %r8
	movq	456(%rsp), %rdx
	movq	416(%rsp), %rcx
	leaq	(%r8,%rdx), %rax
	cmpq	%r12, %rcx
	je	.L1944
	cmpq	%rax, 432(%rsp)
	jnb	.L1630
	leaq	464(%rsp), %rsi
	cmpq	%rsi, 448(%rsp)
	je	.L1630
.L1628:
	cmpq	%rax, 464(%rsp)
	jnb	.L1945
.L1630:
	movabsq	$9223372036854775806, %rax
	movq	448(%rsp), %rsi
	subq	%r8, %rax
	cmpq	%rdx, %rax
	jb	.L1876
.L1629:
	leaq	416(%rsp), %r14
	movq	%r14, %rdi
.LEHB73:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcm@PLT
.LEHE73:
.L1918:
	leaq	208(%rsp), %rsi
	leaq	16(%rax), %rdx
	movq	%rsi, 192(%rsp)
	movq	%rsi, 24(%rsp)
	movq	(%rax), %rcx
	cmpq	%rdx, %rcx
	je	.L1946
	movq	%rcx, 192(%rsp)
	movq	16(%rax), %rcx
	movq	%rcx, 208(%rsp)
.L1636:
	movq	8(%rax), %rcx
	movq	%rcx, 200(%rsp)
	movq	%rdx, (%rax)
	movb	$0, 16(%rax)
	movq	$0, 8(%rax)
	movq	416(%rsp), %rdi
	cmpq	%r12, %rdi
	je	.L1637
	movq	432(%rsp), %rax
	leaq	1(%rax), %rsi
	call	_ZdlPvm@PLT
.L1637:
	movq	384(%rsp), %rdi
	cmpq	%r13, %rdi
	je	.L1638
	movq	400(%rsp), %rax
	leaq	1(%rax), %rsi
	call	_ZdlPvm@PLT
.L1638:
	movq	352(%rsp), %rdi
	cmpq	%rbp, %rdi
	je	.L1639
	movq	368(%rsp), %rax
	leaq	1(%rax), %rsi
	call	_ZdlPvm@PLT
.L1639:
	movq	448(%rsp), %rdi
	leaq	464(%rsp), %rax
	cmpq	%rax, %rdi
	je	.L1640
	movq	464(%rsp), %rax
	leaq	1(%rax), %rsi
	call	_ZdlPvm@PLT
.L1640:
	movq	200(%rsp), %r14
	leaq	240(%rsp), %rax
	leaq	224(%rsp), %rdi
	movb	$0, 240(%rsp)
	movq	%rax, 224(%rsp)
	movq	192(%rsp), %r15
	leaq	6(%r14), %rsi
	movq	$0, 232(%rsp)
.LEHB74:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7reserveEm@PLT
	movabsq	$9223372036854775806, %rax
	subq	232(%rsp), %rax
	cmpq	%r14, %rax
	jb	.L1877
	movq	%r14, %rdx
	movq	%r15, %rsi
	leaq	224(%rsp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcm@PLT
	movabsq	$-9223372036854775801, %rax
	addq	232(%rsp), %rax
	cmpq	$5, %rax
	jbe	.L1878
	movl	$6, %edx
	leaq	.LC75(%rip), %rsi
	leaq	224(%rsp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcm@PLT
.LEHE74:
	leaq	224(%rsp), %rsi
	leaq	448(%rsp), %rdi
.LEHB75:
	call	_ZN12_GLOBAL__N_1L9getStringERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE
.LEHE75:
	cmpq	$0, 456(%rsp)
	movq	448(%rsp), %r14
	je	.L1648
	call	__errno_location@PLT
	xorl	%r9d, %r9d
	movl	$10, %edx
	leaq	104(%rsp), %rsi
	movq	%rax, %r15
	movl	(%rax), %eax
	movq	%r14, %rdi
	movl	%r9d, (%r15)
	movl	%eax, 48(%rsp)
	call	__isoc23_strtoul@PLT
	movq	%rax, 40(%rsp)
	cmpq	104(%rsp), %r14
	je	.L1879
	movl	(%r15), %eax
	cmpl	$34, %eax
	je	.L1880
	testl	%eax, %eax
	jne	.L1653
	movl	48(%rsp), %eax
	movl	%eax, (%r15)
.L1653:
	movq	448(%rsp), %rdi
	leaq	464(%rsp), %rax
	cmpq	%rax, %rdi
	je	.L1654
	movq	464(%rsp), %rax
	leaq	1(%rax), %rsi
	call	_ZdlPvm@PLT
.L1654:
	movq	40(%rsp), %rax
	decq	%rax
	cmpq	$2, %rax
	ja	.L1660
	movq	200(%rsp), %rdx
	leaq	272(%rsp), %rax
	xorl	%r8d, %r8d
	leaq	256(%rsp), %rdi
	movq	%rax, 256(%rsp)
	movq	192(%rsp), %r14
	leaq	5(%rdx), %rsi
	movb	$0, 272(%rsp)
	movq	%r8, 264(%rsp)
	movq	%rdx, 48(%rsp)
.LEHB76:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7reserveEm@PLT
	movabsq	$9223372036854775806, %rax
	movq	48(%rsp), %rdx
	subq	264(%rsp), %rax
	cmpq	%rdx, %rax
	jb	.L1881
	movq	%r14, %rsi
	leaq	256(%rsp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcm@PLT
	movabsq	$-9223372036854775802, %rax
	addq	264(%rsp), %rax
	cmpq	$4, %rax
	jbe	.L1882
	movl	$5, %edx
	leaq	.LC76(%rip), %rsi
	leaq	256(%rsp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcm@PLT
.LEHE76:
	leaq	256(%rsp), %rsi
	leaq	288(%rsp), %rdi
.LEHB77:
	call	_ZN12_GLOBAL__N_1L9getStringERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE
.LEHE77:
	movq	296(%rsp), %rax
	movq	288(%rsp), %r14
	cmpq	$4, %rax
	je	.L1947
	cmpq	$7, %rax
	je	.L1948
.L1670:
	leaq	304(%rsp), %rax
	cmpq	%rax, %r14
	je	.L1714
	movq	304(%rsp), %rax
	movq	%r14, %rdi
	leaq	1(%rax), %rsi
	call	_ZdlPvm@PLT
.L1714:
	movq	256(%rsp), %rdi
	leaq	272(%rsp), %rax
	cmpq	%rax, %rdi
	je	.L1660
	movq	272(%rsp), %rax
	leaq	1(%rax), %rsi
	call	_ZdlPvm@PLT
.L1660:
	movq	224(%rsp), %rdi
	leaq	240(%rsp), %rax
	cmpq	%rax, %rdi
	je	.L1716
	movq	240(%rsp), %rax
	leaq	1(%rax), %rsi
	call	_ZdlPvm@PLT
.L1716:
	movq	192(%rsp), %rdi
	cmpq	24(%rsp), %rdi
	je	.L1713
	movq	208(%rsp), %rax
	leaq	1(%rax), %rsi
	call	_ZdlPvm@PLT
.L1713:
	incq	(%rsp)
	cmpq	$4, (%rsp)
	jne	.L1717
	jmp	.L1607
.L1648:
	leaq	464(%rsp), %rax
	cmpq	%rax, %r14
	je	.L1660
	movq	464(%rsp), %rax
	movq	%r14, %rdi
	leaq	1(%rax), %rsi
	call	_ZdlPvm@PLT
	jmp	.L1660
.L1941:
	addl	$3, %esi
	jmp	.L1612
.L1940:
	addl	$2, %esi
	jmp	.L1612
.L1945:
	xorl	%edx, %edx
	leaq	448(%rsp), %rdi
	leaq	416(%rsp), %r14
	xorl	%esi, %esi
.LEHB78:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEmmPKcm@PLT
.LEHE78:
	jmp	.L1918
.L1947:
	cmpl	$1635017028, (%r14)
	jne	.L1670
.L1668:
	movq	200(%rsp), %rdx
	xorl	%edi, %edi
	movq	16(%rsp), %rax
	movb	$0, 336(%rsp)
	movq	%rdi, 328(%rsp)
	leaq	320(%rsp), %rdi
	movq	192(%rsp), %r14
	leaq	5(%rdx), %rsi
	movq	%rax, 320(%rsp)
	movq	%rdx, 48(%rsp)
.LEHB79:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7reserveEm@PLT
	movabsq	$9223372036854775806, %rax
	movq	48(%rsp), %rdx
	subq	328(%rsp), %rax
	cmpq	%rdx, %rax
	jb	.L1883
	movq	%r14, %rsi
	leaq	320(%rsp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcm@PLT
	movabsq	$-9223372036854775802, %rax
	addq	328(%rsp), %rax
	cmpq	$4, %rax
	jbe	.L1884
	movl	$5, %edx
	leaq	.LC78(%rip), %rsi
	leaq	320(%rsp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcm@PLT
.LEHE79:
	movq	200(%rsp), %rdx
	xorl	%esi, %esi
	leaq	352(%rsp), %rdi
	movq	%rbp, 352(%rsp)
	movq	%rsi, 360(%rsp)
	movq	192(%rsp), %r14
	leaq	16(%rdx), %rsi
	movb	$0, 368(%rsp)
	movq	%rdx, 48(%rsp)
.LEHB80:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7reserveEm@PLT
	movabsq	$9223372036854775806, %rax
	movq	48(%rsp), %rdx
	subq	360(%rsp), %rax
	cmpq	%rdx, %rax
	jb	.L1885
	movq	%r14, %rsi
	leaq	352(%rsp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcm@PLT
	movabsq	$-9223372036854775791, %rax
	addq	360(%rsp), %rax
	cmpq	$15, %rax
	jbe	.L1886
	movl	$16, %edx
	leaq	.LC79(%rip), %rsi
	leaq	352(%rsp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcm@PLT
.LEHE80:
	movq	200(%rsp), %rdx
	movq	8(%rsp), %rdi
	xorl	%ecx, %ecx
	movq	%r13, 384(%rsp)
	movb	$0, 400(%rsp)
	movq	192(%rsp), %r14
	leaq	15(%rdx), %rsi
	movq	%rcx, 392(%rsp)
	movq	%rdx, 48(%rsp)
.LEHB81:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7reserveEm@PLT
	movabsq	$9223372036854775806, %rax
	movq	48(%rsp), %rdx
	subq	392(%rsp), %rax
	cmpq	%rdx, %rax
	jb	.L1887
	movq	8(%rsp), %rdi
	movq	%r14, %rsi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcm@PLT
	movabsq	$-9223372036854775792, %rax
	addq	392(%rsp), %rax
	cmpq	$14, %rax
	jbe	.L1888
	movq	8(%rsp), %rdi
	movl	$15, %edx
	leaq	.LC80(%rip), %rsi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcm@PLT
.LEHE81:
	leaq	320(%rsp), %rdi
.LEHB82:
	call	_ZN12_GLOBAL__N_1L12getCacheSizeERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE
	leaq	352(%rsp), %rdi
	movq	%rax, 80(%rsp)
	call	_ZN12_GLOBAL__N_1L15parseThreadListERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE
	movq	%rax, 48(%rsp)
	testq	%rax, %rax
	je	.L1949
.L1693:
	movq	40(%rsp), %rsi
	leaq	_ZN10primesieve7cpuInfoE(%rip), %rax
	movq	8(%rax,%rsi,8), %rdi
	movq	%rdi, 40(%rsp)
	leaq	-1(%rdi), %rdx
	movq	80(%rsp), %rdi
	cmpq	%rdi, %rdx
	jb	.L1709
	movq	%rdi, 8(%rax,%rsi,8)
	movq	48(%rsp), %rdi
	movq	%rdi, 40(%rax,%rsi,8)
	movq	384(%rsp), %rdi
	cmpq	%r13, %rdi
	je	.L1710
	movq	400(%rsp), %rax
	leaq	1(%rax), %rsi
	call	_ZdlPvm@PLT
.L1710:
	movq	352(%rsp), %rdi
	cmpq	%rbp, %rdi
	je	.L1711
	movq	368(%rsp), %rax
	leaq	1(%rax), %rsi
	call	_ZdlPvm@PLT
.L1711:
	movq	320(%rsp), %rdi
	cmpq	16(%rsp), %rdi
	je	.L1913
	movq	336(%rsp), %rax
	leaq	1(%rax), %rsi
	call	_ZdlPvm@PLT
.L1913:
	movq	288(%rsp), %r14
	jmp	.L1670
.L1943:
	movq	8(%rax), %rcx
	movq	%r12, %rdi
	movq	%rdx, %rsi
	incl	%ecx
	rep movsb
	jmp	.L1625
.L1942:
	movq	8(%rax), %rcx
	movq	%r13, %rdi
	movq	%rdx, %rsi
	incl	%ecx
	rep movsb
	jmp	.L1621
.L1946:
	movq	8(%rax), %rcx
	movq	%rsi, %rdi
	movq	%rdx, %rsi
	incl	%ecx
	rep movsb
	jmp	.L1636
.L1944:
	cmpq	$15, %rax
	jbe	.L1627
	leaq	464(%rsp), %rsi
	cmpq	%rsi, 448(%rsp)
	jne	.L1628
	jmp	.L1629
.L1939:
	movq	%rcx, %rax
	leaq	120(%rsp), %r8
	jmp	.L1565
.L1951:
	movq	%rsi, %rax
.L1564:
	testq	%rax, %rax
	je	.L1950
.L1565:
	movq	16(%rax), %rdx
	movq	24(%rax), %rsi
	cmpq	%r15, 32(%rax)
	jb	.L1951
	movq	%rax, %r8
	movq	%rdx, %rax
	jmp	.L1564
.L1948:
	movl	$7, %edx
	leaq	.LC77(%rip), %rsi
	movq	%r14, %rdi
	call	memcmp@PLT
	testl	%eax, %eax
	jne	.L1670
	jmp	.L1668
.L1921:
	leaq	16(%rsi), %rax
	movq	%rax, 48(%rsp)
	jmp	.L1460
.L1627:
	movq	448(%rsp), %rsi
	jmp	.L1629
.L1949:
	leaq	416(%rsp), %r14
	movq	8(%rsp), %rsi
	movq	%r14, %rdi
	call	_ZN12_GLOBAL__N_1L9getStringERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE
.LEHE82:
	movq	416(%rsp), %rdi
	movq	424(%rsp), %r8
	addq	%rdi, %r8
	cmpq	%r8, %rdi
	je	.L1912
	movq	%r14, 72(%rsp)
	movq	%r15, %rcx
	movq	%r8, %r14
	movq	%rdi, %r15
	jmp	.L1707
.L1695:
	incq	%r15
	cmpq	%r15, %r14
	je	.L1952
.L1707:
	movzbl	(%r15), %eax
	cmpb	$44, %al
	je	.L1695
	movb	%al, 464(%rsp)
	movl	(%rcx), %eax
	leaq	464(%rsp), %rsi
	movl	$16, %edx
	movq	%rsi, 448(%rsp)
	leaq	464(%rsp), %rdi
	leaq	104(%rsp), %rsi
	movl	%eax, 64(%rsp)
	xorl	%eax, %eax
	movl	%eax, (%rcx)
	movq	%rcx, 88(%rsp)
	movb	$0, 465(%rsp)
	movq	$1, 456(%rsp)
	call	__isoc23_strtoul@PLT
	leaq	464(%rsp), %rsi
	movq	88(%rsp), %rcx
	cmpq	%rsi, 104(%rsp)
	je	.L1889
	movl	(%rcx), %edx
	cmpl	$34, %edx
	je	.L1890
	testl	%edx, %edx
	jne	.L1700
	movl	64(%rsp), %esi
	movl	%esi, (%rcx)
.L1700:
	movq	48(%rsp), %rsi
	xorl	%edx, %edx
	movq	448(%rsp), %rdi
	popcntq	%rax, %rdx
	decl	%edx
	testq	%rax, %rax
	leaq	464(%rsp), %rax
	leaq	1(%rsi,%rdx), %rdx
	cmove	%rsi, %rdx
	movq	%rdx, 48(%rsp)
	cmpq	%rax, %rdi
	je	.L1695
	movq	464(%rsp), %rax
	movq	%rcx, 64(%rsp)
	leaq	1(%rax), %rsi
	call	_ZdlPvm@PLT
	movq	64(%rsp), %rcx
	jmp	.L1695
.L1952:
	movq	416(%rsp), %rdi
.L1912:
	cmpq	%r12, %rdi
	je	.L1693
	movq	432(%rsp), %rax
	leaq	1(%rax), %rsi
	call	_ZdlPvm@PLT
	jmp	.L1693
.L1950:
	leaq	120(%rsp), %rax
	cmpq	%rax, %r8
	je	.L1559
	cmpq	32(%r8), %r15
	jnb	.L1567
.L1559:
	movl	$48, %edi
	movq	%r8, 64(%rsp)
	movq	%rcx, 40(%rsp)
.LEHB83:
	call	_Znwm@PLT
.LEHE83:
	movq	64(%rsp), %r8
	vmovq	%r15, %xmm0
	movq	40(%rsp), %rcx
	movq	%rax, (%rsp)
	vmovdqu	%xmm0, 32(%rax)
	leaq	120(%rsp), %rax
	cmpq	%rax, %r8
	je	.L1953
	movq	32(%r8), %rax
	cmpq	%rax, %r15
	jnb	.L1577
	movq	136(%rsp), %rdx
	cmpq	%r8, %rdx
	je	.L1578
	movq	%r8, %rdi
	movq	%rdx, 64(%rsp)
	movq	%rcx, 72(%rsp)
	movq	%r8, 40(%rsp)
	call	_ZSt18_Rb_tree_decrementPSt18_Rb_tree_node_base@PLT
	movq	64(%rsp), %rdx
	movq	72(%rsp), %rcx
	cmpq	%r15, 32(%rax)
	movq	%rax, %r14
	jnb	.L1745
	movq	24(%rax), %rdx
	movq	40(%rsp), %r8
	testq	%rdx, %rdx
	je	.L1570
.L1578:
	movq	%r8, %r14
	movl	$1, %eax
.L1580:
	movq	(%rsp), %rsi
	movzbl	%al, %edi
	leaq	120(%rsp), %rcx
	movq	%r14, %rdx
	call	_ZSt29_Rb_tree_insert_and_rebalancebPSt18_Rb_tree_node_baseS0_RS_@PLT
	incq	152(%rsp)
	movq	(%rsp), %r8
.L1567:
	movq	24(%rsp), %rax
	movq	%rax, 40(%r8)
	jmp	.L1563
.L1740:
	movq	%rcx, %rax
	jmp	.L1565
.L1709:
	movq	8(%rsp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv@PLT
	leaq	352(%rsp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv@PLT
	leaq	320(%rsp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv@PLT
	leaq	288(%rsp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv@PLT
	leaq	256(%rsp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv@PLT
	leaq	224(%rsp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv@PLT
	leaq	192(%rsp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv@PLT
	jmp	.L1713
.L1953:
	cmpq	$0, 152(%rsp)
	je	.L1742
	movq	144(%rsp), %r14
	cmpq	%r15, 32(%r14)
	jb	.L1743
.L1742:
	movl	$1, %eax
	movq	%r8, %r14
	movq	%rcx, %rdx
	jmp	.L1572
.L1573:
	movq	24(%rdx), %rcx
	cmpq	32(%rdx), %r15
	movq	%rdx, %r14
	setb	%al
	cmovb	16(%rdx), %rcx
	movq	%rcx, %rdx
.L1572:
	testq	%rdx, %rdx
	jne	.L1573
	testb	%al, %al
	je	.L1744
	cmpq	%r14, 136(%rsp)
	je	.L1570
	movq	%r14, %rdi
	movq	%rdx, 40(%rsp)
	call	_ZSt18_Rb_tree_decrementPSt18_Rb_tree_node_base@PLT
	movq	40(%rsp), %rdx
	movq	%rax, %r8
.L1574:
	cmpq	%r15, 32(%r8)
	jb	.L1570
.L1576:
	movq	(%rsp), %rdi
	movl	$48, %esi
	movq	%r8, 40(%rsp)
	call	_ZdlPvm@PLT
	movq	40(%rsp), %r8
	jmp	.L1567
.L1745:
	leaq	120(%rsp), %r14
	movl	$1, %eax
	jmp	.L1579
.L1582:
	movq	24(%rcx), %rsi
	cmpq	32(%rcx), %r15
	movq	%rcx, %r14
	setb	%al
	cmovb	16(%rcx), %rsi
	movq	%rsi, %rcx
.L1579:
	testq	%rcx, %rcx
	jne	.L1582
	testb	%al, %al
	je	.L1748
	cmpq	%r14, %rdx
	je	.L1743
.L1592:
	movq	%r14, %rdi
	call	_ZSt18_Rb_tree_decrementPSt18_Rb_tree_node_base@PLT
	movq	%rax, %r8
.L1591:
	cmpq	%r15, 32(%r8)
	jnb	.L1576
.L1743:
	xorl	%edx, %edx
.L1570:
	testq	%rdx, %rdx
	leaq	120(%rsp), %rsi
	setne	%al
	cmpq	%rsi, %r14
	sete	%dl
	orb	%dl, %al
	jne	.L1580
.L1586:
	cmpq	32(%r14), %r15
	setb	%al
	jmp	.L1580
.L1577:
	cmpq	%r15, %rax
	jnb	.L1576
	cmpq	%r8, 144(%rsp)
	je	.L1588
	movq	%r8, %rdi
	movq	%rcx, 64(%rsp)
	movq	%r8, 40(%rsp)
	call	_ZSt18_Rb_tree_incrementPSt18_Rb_tree_node_base@PLT
	movq	64(%rsp), %rcx
	cmpq	32(%rax), %r15
	movq	%rax, %rdx
	jnb	.L1747
	movq	40(%rsp), %r8
	cmpq	$0, 24(%r8)
	je	.L1588
	movq	%rax, %r14
	jmp	.L1570
.L1749:
	movl	$1, %esi
	jmp	.L1612
.L1738:
	leaq	120(%rsp), %r8
	jmp	.L1559
.L1744:
	movq	%r14, %r8
	jmp	.L1574
.L1748:
	movq	%r14, %r8
	jmp	.L1591
.L1932:
	call	__stack_chk_fail@PLT
.L1747:
	leaq	120(%rsp), %r14
	movl	$1, %eax
	jmp	.L1587
.L1590:
	movq	24(%rcx), %rdx
	cmpq	32(%rcx), %r15
	movq	%rcx, %r14
	setb	%al
	cmovb	16(%rcx), %rdx
	movq	%rdx, %rcx
.L1587:
	testq	%rcx, %rcx
	jne	.L1590
	testb	%al, %al
	je	.L1748
	cmpq	%r14, 136(%rsp)
	jne	.L1592
	xorl	%edx, %edx
	jmp	.L1570
.L1588:
	movq	%r8, %r14
	jmp	.L1586
.L1863:
	jmp	.L1864
.L1754:
	movq	%rax, %rbx
	vzeroupper
	jmp	.L1705
.L1751:
	movq	%rax, %rbx
	vzeroupper
	jmp	.L1729
.L1760:
	movq	%rax, %rbx
	jmp	.L1722
.L1855:
	jmp	.L1856
.L1752:
	movq	%rax, %rbx
	vzeroupper
	jmp	.L1658
.L1853:
	jmp	.L1854
.L1851:
	jmp	.L1852
.L1861:
	jmp	.L1862
.L1755:
	movq	%rax, %rbx
	vzeroupper
	jmp	.L1726
.L1759:
	movq	%rax, %rbx
	vzeroupper
	jmp	.L1723
.L1859:
	jmp	.L1860
.L1770:
	movq	%rax, %rbx
	jmp	.L1611
.L1771:
	movq	%rax, %rbx
	jmp	.L1618
.L1764:
	movq	%rax, %rbx
	jmp	.L1611
.L1758:
	movq	%rax, %rbx
	vzeroupper
	jmp	.L1536
.L1779:
	movq	%rax, %rbx
	vzeroupper
	jmp	.L1734
.L1761:
	movq	%rax, %rbx
	vzeroupper
	jmp	.L1726
.L1765:
	movq	%rax, %rbx
	jmp	.L1618
.L1857:
	jmp	.L1858
.L1841:
	jmp	.L1842
.L1845:
	jmp	.L1846
.L1753:
	movq	%rax, %rbx
	vzeroupper
	jmp	.L1727
.L1843:
	jmp	.L1844
.L1847:
	jmp	.L1848
.L1849:
	jmp	.L1850
	.section	.gcc_except_table
.LLSDA178:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE178-.LLSDACSB178
.LLSDACSB178:
	.uleb128 .LEHB54-.LFB178
	.uleb128 .LEHE54-.LEHB54
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB55-.LFB178
	.uleb128 .LEHE55-.LEHB55
	.uleb128 .L1751-.LFB178
	.uleb128 0
	.uleb128 .LEHB56-.LFB178
	.uleb128 .LEHE56-.LEHB56
	.uleb128 .L1779-.LFB178
	.uleb128 0
	.uleb128 .LEHB57-.LFB178
	.uleb128 .LEHE57-.LEHB57
	.uleb128 .L1764-.LFB178
	.uleb128 0
	.uleb128 .LEHB58-.LFB178
	.uleb128 .LEHE58-.LEHB58
	.uleb128 .L1765-.LFB178
	.uleb128 0
	.uleb128 .LEHB59-.LFB178
	.uleb128 .LEHE59-.LEHB59
	.uleb128 .L1761-.LFB178
	.uleb128 0
	.uleb128 .LEHB60-.LFB178
	.uleb128 .LEHE60-.LEHB60
	.uleb128 .L1845-.LFB178
	.uleb128 0
	.uleb128 .LEHB61-.LFB178
	.uleb128 .LEHE61-.LEHB61
	.uleb128 .L1847-.LFB178
	.uleb128 0
	.uleb128 .LEHB62-.LFB178
	.uleb128 .LEHE62-.LEHB62
	.uleb128 .L1849-.LFB178
	.uleb128 0
	.uleb128 .LEHB63-.LFB178
	.uleb128 .LEHE63-.LEHB63
	.uleb128 .L1758-.LFB178
	.uleb128 0
	.uleb128 .LEHB64-.LFB178
	.uleb128 .LEHE64-.LEHB64
	.uleb128 .L1851-.LFB178
	.uleb128 0
	.uleb128 .LEHB65-.LFB178
	.uleb128 .LEHE65-.LEHB65
	.uleb128 .L1759-.LFB178
	.uleb128 0
	.uleb128 .LEHB66-.LFB178
	.uleb128 .LEHE66-.LEHB66
	.uleb128 .L1847-.LFB178
	.uleb128 0
	.uleb128 .LEHB67-.LFB178
	.uleb128 .LEHE67-.LEHB67
	.uleb128 .L1853-.LFB178
	.uleb128 0
	.uleb128 .LEHB68-.LFB178
	.uleb128 .LEHE68-.LEHB68
	.uleb128 .L1760-.LFB178
	.uleb128 0
	.uleb128 .LEHB69-.LFB178
	.uleb128 .LEHE69-.LEHB69
	.uleb128 .L1770-.LFB178
	.uleb128 0
	.uleb128 .LEHB70-.LFB178
	.uleb128 .LEHE70-.LEHB70
	.uleb128 .L1771-.LFB178
	.uleb128 0
	.uleb128 .LEHB71-.LFB178
	.uleb128 .LEHE71-.LEHB71
	.uleb128 .L1755-.LFB178
	.uleb128 0
	.uleb128 .LEHB72-.LFB178
	.uleb128 .LEHE72-.LEHB72
	.uleb128 .L1841-.LFB178
	.uleb128 0
	.uleb128 .LEHB73-.LFB178
	.uleb128 .LEHE73-.LEHB73
	.uleb128 .L1843-.LFB178
	.uleb128 0
	.uleb128 .LEHB74-.LFB178
	.uleb128 .LEHE74-.LEHB74
	.uleb128 .L1855-.LFB178
	.uleb128 0
	.uleb128 .LEHB75-.LFB178
	.uleb128 .LEHE75-.LEHB75
	.uleb128 .L1752-.LFB178
	.uleb128 0
	.uleb128 .LEHB76-.LFB178
	.uleb128 .LEHE76-.LEHB76
	.uleb128 .L1857-.LFB178
	.uleb128 0
	.uleb128 .LEHB77-.LFB178
	.uleb128 .LEHE77-.LEHB77
	.uleb128 .L1753-.LFB178
	.uleb128 0
	.uleb128 .LEHB78-.LFB178
	.uleb128 .LEHE78-.LEHB78
	.uleb128 .L1843-.LFB178
	.uleb128 0
	.uleb128 .LEHB79-.LFB178
	.uleb128 .LEHE79-.LEHB79
	.uleb128 .L1859-.LFB178
	.uleb128 0
	.uleb128 .LEHB80-.LFB178
	.uleb128 .LEHE80-.LEHB80
	.uleb128 .L1861-.LFB178
	.uleb128 0
	.uleb128 .LEHB81-.LFB178
	.uleb128 .LEHE81-.LEHB81
	.uleb128 .L1863-.LFB178
	.uleb128 0
	.uleb128 .LEHB82-.LFB178
	.uleb128 .LEHE82-.LEHB82
	.uleb128 .L1754-.LFB178
	.uleb128 0
	.uleb128 .LEHB83-.LFB178
	.uleb128 .LEHE83-.LEHB83
	.uleb128 .L1760-.LFB178
	.uleb128 0
.LLSDACSE178:
	.section	.text.startup
	.cfi_endproc
	.section	.text.unlikely
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gcc_personality_v0
	.cfi_lsda 0x1b,.LLSDAC178
	.type	_ZN10primesieve7CpuInfo4initEv.constprop.0.cold, @function
_ZN10primesieve7CpuInfo4initEv.constprop.0.cold:
.LFSB178:
.L1885:
	.cfi_def_cfa_offset 560
	.cfi_offset 3, -56
	.cfi_offset 6, -48
	.cfi_offset 12, -40
	.cfi_offset 13, -32
	.cfi_offset 14, -24
	.cfi_offset 15, -16
	movq	488(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L1954
	leaq	.LC65(%rip), %rdi
.LEHB84:
	call	_ZSt20__throw_length_errorPKc@PLT
.L1886:
	movq	488(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L1955
	leaq	.LC65(%rip), %rdi
	call	_ZSt20__throw_length_errorPKc@PLT
.LEHE84:
.L1954:
	call	__stack_chk_fail@PLT
.L1955:
	call	__stack_chk_fail@PLT
.L1887:
	movq	488(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L1956
	leaq	.LC65(%rip), %rdi
.LEHB85:
	call	_ZSt20__throw_length_errorPKc@PLT
.LEHE85:
.L1776:
.L1862:
	leaq	352(%rsp), %rdi
	movq	%rax, %rbx
	vzeroupper
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv@PLT
	jmp	.L1685
.L1956:
	call	__stack_chk_fail@PLT
.L1777:
.L1864:
	movq	8(%rsp), %rdi
	movq	%rax, %rbx
	vzeroupper
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv@PLT
.L1692:
	leaq	352(%rsp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv@PLT
.L1685:
	leaq	320(%rsp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv@PLT
.L1678:
	leaq	288(%rsp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv@PLT
.L1727:
	leaq	256(%rsp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv@PLT
.L1658:
	leaq	224(%rsp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv@PLT
.L1647:
	leaq	192(%rsp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv@PLT
.L1464:
	movq	56(%rsp), %rdi
	movl	$24, %esi
	call	_ZdlPvm@PLT
.L1734:
	movq	128(%rsp), %rdi
	call	_ZNSt8_Rb_treeImSt4pairIKmmESt10_Select1stIS2_ESt4lessImESaIS2_EE8_M_eraseEPSt13_Rb_tree_nodeIS2_E.isra.0
.L1729:
	leaq	160(%rsp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv@PLT
	movq	488(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L1957
	movq	%rbx, %rdi
.LEHB86:
	call	_Unwind_Resume@PLT
.LEHE86:
.L1957:
	call	__stack_chk_fail@PLT
.L1888:
	movq	488(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L1958
	leaq	.LC65(%rip), %rdi
.LEHB87:
	call	_ZSt20__throw_length_errorPKc@PLT
.LEHE87:
.L1958:
	call	__stack_chk_fail@PLT
.L1873:
	movq	488(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L1959
	leaq	.LC65(%rip), %rdi
.LEHB88:
	call	_ZSt20__throw_length_errorPKc@PLT
.L1874:
	movq	488(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L1960
	leaq	.LC65(%rip), %rdi
	call	_ZSt20__throw_length_errorPKc@PLT
.LEHE88:
.L1959:
	call	__stack_chk_fail@PLT
.L1870:
	movq	488(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L1961
	leaq	.LC64(%rip), %rdi
.LEHB89:
	call	_ZSt20__throw_out_of_rangePKc@PLT
.LEHE89:
.L1877:
	movq	488(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L1962
	leaq	.LC65(%rip), %rdi
.LEHB90:
	call	_ZSt20__throw_length_errorPKc@PLT
.L1878:
	movq	488(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L1963
	leaq	.LC65(%rip), %rdi
	call	_ZSt20__throw_length_errorPKc@PLT
.LEHE90:
.L1962:
	call	__stack_chk_fail@PLT
.L1963:
	call	__stack_chk_fail@PLT
.L1772:
.L1856:
	leaq	224(%rsp), %rdi
	movq	%rax, %rbx
	vzeroupper
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv@PLT
	jmp	.L1647
.L1722:
	leaq	448(%rsp), %rdi
	vzeroupper
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv@PLT
.L1557:
	leaq	416(%rsp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv@PLT
.L1723:
	movq	8(%rsp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv@PLT
.L1536:
	leaq	352(%rsp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv@PLT
.L1525:
	leaq	320(%rsp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv@PLT
	jmp	.L1464
.L1960:
	call	__stack_chk_fail@PLT
.L1879:
	movq	488(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L1964
	leaq	.LC64(%rip), %rdi
.LEHB91:
	call	_ZSt24__throw_invalid_argumentPKc@PLT
.LEHE91:
.L1961:
	call	__stack_chk_fail@PLT
.L1964:
	call	__stack_chk_fail@PLT
.L1767:
	cmpl	$0, (%r14)
	movq	%rax, %rbx
	jne	.L1535
	movl	40(%rsp), %eax
	movl	%eax, (%r14)
.L1535:
	leaq	448(%rsp), %rdi
	vzeroupper
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv@PLT
	jmp	.L1536
.L1773:
	cmpl	$0, (%r15)
	movq	%rax, %rbx
	jne	.L1657
	movl	48(%rsp), %eax
	movl	%eax, (%r15)
.L1657:
	leaq	448(%rsp), %rdi
	vzeroupper
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv@PLT
	jmp	.L1658
.L1871:
	movq	488(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L1965
	leaq	.LC65(%rip), %rdi
.LEHB92:
	call	_ZSt20__throw_length_errorPKc@PLT
.LEHE92:
.L1965:
	call	__stack_chk_fail@PLT
.L1778:
	cmpl	$0, (%r15)
	movq	%rax, %rbx
	je	.L1966
.L1704:
	leaq	448(%rsp), %rdi
	vzeroupper
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv@PLT
	movq	%r14, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv@PLT
.L1705:
	movq	8(%rsp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv@PLT
	jmp	.L1692
.L1869:
	movq	488(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L1967
	leaq	.LC64(%rip), %rdi
.LEHB93:
	call	_ZSt24__throw_invalid_argumentPKc@PLT
.LEHE93:
.L1967:
	call	__stack_chk_fail@PLT
.L1769:
.L1854:
	leaq	448(%rsp), %rdi
	movq	%rax, %rbx
	vzeroupper
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv@PLT
	jmp	.L1557
.L1768:
.L1852:
	movq	8(%rsp), %rdi
	movq	%rax, %rbx
	vzeroupper
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv@PLT
	jmp	.L1536
.L1889:
	movq	72(%rsp), %r14
	movq	%rcx, %r15
	movq	488(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L1968
	leaq	.LC64(%rip), %rdi
.LEHB94:
	call	_ZSt24__throw_invalid_argumentPKc@PLT
.L1968:
	call	__stack_chk_fail@PLT
.L1890:
	movq	72(%rsp), %r14
	movq	%rcx, %r15
	movq	488(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L1969
	leaq	.LC64(%rip), %rdi
	call	_ZSt20__throw_out_of_rangePKc@PLT
.LEHE94:
.L1757:
.L1844:
	movq	%r14, %rdi
	movq	%rax, %rbx
	vzeroupper
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv@PLT
.L1725:
	movq	8(%rsp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv@PLT
.L1726:
	leaq	352(%rsp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv@PLT
.L1619:
	leaq	448(%rsp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv@PLT
	jmp	.L1464
.L1966:
	movl	64(%rsp), %eax
	movl	%eax, (%r15)
	jmp	.L1704
.L1969:
	call	__stack_chk_fail@PLT
.L1775:
.L1860:
	leaq	320(%rsp), %rdi
	movq	%rax, %rbx
	vzeroupper
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv@PLT
	jmp	.L1678
.L1611:
	leaq	448(%rsp), %rdi
	vzeroupper
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv@PLT
	jmp	.L1464
.L1618:
	leaq	352(%rsp), %rdi
	vzeroupper
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv@PLT
	jmp	.L1619
.L1867:
	movq	488(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L1970
	leaq	.LC65(%rip), %rdi
.LEHB95:
	call	_ZSt20__throw_length_errorPKc@PLT
.L1868:
	movq	488(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L1971
	leaq	.LC65(%rip), %rdi
	call	_ZSt20__throw_length_errorPKc@PLT
.LEHE95:
.L1970:
	call	__stack_chk_fail@PLT
.L1971:
	call	__stack_chk_fail@PLT
.L1872:
	movq	488(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L1972
	leaq	.LC65(%rip), %rdi
.LEHB96:
	call	_ZSt20__throw_length_errorPKc@PLT
.LEHE96:
.L1766:
.L1850:
	leaq	352(%rsp), %rdi
	movq	%rax, %rbx
	vzeroupper
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv@PLT
	jmp	.L1525
.L1972:
	call	__stack_chk_fail@PLT
.L1880:
	movq	488(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L1973
	leaq	.LC64(%rip), %rdi
.LEHB97:
	call	_ZSt20__throw_out_of_rangePKc@PLT
.LEHE97:
.L1973:
	call	__stack_chk_fail@PLT
.L1884:
	movq	488(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L1974
	leaq	.LC65(%rip), %rdi
.LEHB98:
	call	_ZSt20__throw_length_errorPKc@PLT
.LEHE98:
.L1882:
	movq	488(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L1975
	leaq	.LC65(%rip), %rdi
.LEHB99:
	call	_ZSt20__throw_length_errorPKc@PLT
.L1974:
	call	__stack_chk_fail@PLT
.L1881:
	movq	488(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L1976
	leaq	.LC65(%rip), %rdi
	call	_ZSt20__throw_length_errorPKc@PLT
.LEHE99:
.L1865:
	movq	488(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L1977
	leaq	384(%rsp), %rax
	leaq	.LC65(%rip), %rdi
	movq	%rax, 8(%rsp)
.LEHB100:
	call	_ZSt20__throw_length_errorPKc@PLT
.LEHE100:
.L1883:
	movq	488(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L1978
	leaq	.LC65(%rip), %rdi
.LEHB101:
	call	_ZSt20__throw_length_errorPKc@PLT
.LEHE101:
.L1978:
	call	__stack_chk_fail@PLT
.L1763:
.L1848:
	movq	%r14, %rdi
	movq	%rax, %rbx
	vzeroupper
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv@PLT
.L1720:
	movq	8(%rsp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv@PLT
	jmp	.L1726
.L1866:
	movq	488(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L1979
	leaq	.LC65(%rip), %rdi
	leaq	416(%rsp), %r14
.LEHB102:
	call	_ZSt20__throw_length_errorPKc@PLT
.LEHE102:
.L1756:
.L1842:
	movq	%rax, %rbx
	vzeroupper
	jmp	.L1725
.L1979:
	call	__stack_chk_fail@PLT
.L1975:
	call	__stack_chk_fail@PLT
.L1976:
	call	__stack_chk_fail@PLT
.L1774:
.L1858:
	leaq	256(%rsp), %rdi
	movq	%rax, %rbx
	vzeroupper
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv@PLT
	jmp	.L1658
.L1875:
	movq	488(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L1980
	leaq	.LC65(%rip), %rdi
.LEHB103:
	call	_ZSt20__throw_length_errorPKc@PLT
.LEHE103:
.L1762:
.L1846:
	movq	%rax, %rbx
	vzeroupper
	jmp	.L1720
.L1980:
	call	__stack_chk_fail@PLT
.L1876:
	movq	488(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L1981
	leaq	.LC65(%rip), %rdi
	leaq	416(%rsp), %r14
.LEHB104:
	call	_ZSt20__throw_length_errorPKc@PLT
.LEHE104:
.L1977:
	call	__stack_chk_fail@PLT
.L1981:
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE178:
	.section	.gcc_except_table
.LLSDAC178:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSEC178-.LLSDACSBC178
.LLSDACSBC178:
	.uleb128 .LEHB84-.LCOLDB81
	.uleb128 .LEHE84-.LEHB84
	.uleb128 .L1776-.LCOLDB81
	.uleb128 0
	.uleb128 .LEHB85-.LCOLDB81
	.uleb128 .LEHE85-.LEHB85
	.uleb128 .L1777-.LCOLDB81
	.uleb128 0
	.uleb128 .LEHB86-.LCOLDB81
	.uleb128 .LEHE86-.LEHB86
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB87-.LCOLDB81
	.uleb128 .LEHE87-.LEHB87
	.uleb128 .L1777-.LCOLDB81
	.uleb128 0
	.uleb128 .LEHB88-.LCOLDB81
	.uleb128 .LEHE88-.LEHB88
	.uleb128 .L1769-.LCOLDB81
	.uleb128 0
	.uleb128 .LEHB89-.LCOLDB81
	.uleb128 .LEHE89-.LEHB89
	.uleb128 .L1767-.LCOLDB81
	.uleb128 0
	.uleb128 .LEHB90-.LCOLDB81
	.uleb128 .LEHE90-.LEHB90
	.uleb128 .L1772-.LCOLDB81
	.uleb128 0
	.uleb128 .LEHB91-.LCOLDB81
	.uleb128 .LEHE91-.LEHB91
	.uleb128 .L1773-.LCOLDB81
	.uleb128 0
	.uleb128 .LEHB92-.LCOLDB81
	.uleb128 .LEHE92-.LEHB92
	.uleb128 .L1768-.LCOLDB81
	.uleb128 0
	.uleb128 .LEHB93-.LCOLDB81
	.uleb128 .LEHE93-.LEHB93
	.uleb128 .L1767-.LCOLDB81
	.uleb128 0
	.uleb128 .LEHB94-.LCOLDB81
	.uleb128 .LEHE94-.LEHB94
	.uleb128 .L1778-.LCOLDB81
	.uleb128 0
	.uleb128 .LEHB95-.LCOLDB81
	.uleb128 .LEHE95-.LEHB95
	.uleb128 .L1766-.LCOLDB81
	.uleb128 0
	.uleb128 .LEHB96-.LCOLDB81
	.uleb128 .LEHE96-.LEHB96
	.uleb128 .L1768-.LCOLDB81
	.uleb128 0
	.uleb128 .LEHB97-.LCOLDB81
	.uleb128 .LEHE97-.LEHB97
	.uleb128 .L1773-.LCOLDB81
	.uleb128 0
	.uleb128 .LEHB98-.LCOLDB81
	.uleb128 .LEHE98-.LEHB98
	.uleb128 .L1775-.LCOLDB81
	.uleb128 0
	.uleb128 .LEHB99-.LCOLDB81
	.uleb128 .LEHE99-.LEHB99
	.uleb128 .L1774-.LCOLDB81
	.uleb128 0
	.uleb128 .LEHB100-.LCOLDB81
	.uleb128 .LEHE100-.LEHB100
	.uleb128 .L1762-.LCOLDB81
	.uleb128 0
	.uleb128 .LEHB101-.LCOLDB81
	.uleb128 .LEHE101-.LEHB101
	.uleb128 .L1775-.LCOLDB81
	.uleb128 0
	.uleb128 .LEHB102-.LCOLDB81
	.uleb128 .LEHE102-.LEHB102
	.uleb128 .L1763-.LCOLDB81
	.uleb128 0
	.uleb128 .LEHB103-.LCOLDB81
	.uleb128 .LEHE103-.LEHB103
	.uleb128 .L1756-.LCOLDB81
	.uleb128 0
	.uleb128 .LEHB104-.LCOLDB81
	.uleb128 .LEHE104-.LEHB104
	.uleb128 .L1757-.LCOLDB81
	.uleb128 0
.LLSDACSEC178:
	.section	.text.unlikely
	.section	.text.startup
	.size	_ZN10primesieve7CpuInfo4initEv.constprop.0, .-_ZN10primesieve7CpuInfo4initEv.constprop.0
	.section	.text.unlikely
	.size	_ZN10primesieve7CpuInfo4initEv.constprop.0.cold, .-_ZN10primesieve7CpuInfo4initEv.constprop.0.cold
.LCOLDE81:
	.section	.text.startup
.LHOTE81:
	.section	.text.unlikely
.LCOLDB82:
	.section	.text.startup
.LHOTB82:
	.p2align 4
	.type	_GLOBAL__sub_I__ZN10primesieve7CpuInfo4initEv, @function
_GLOBAL__sub_I__ZN10primesieve7CpuInfo4initEv:
.LFB209:
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDA209
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	vpxor	%xmm0, %xmm0, %xmm0
	leaq	88+_ZN10primesieve7cpuInfoE(%rip), %rax
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	subq	$32, %rsp
	vmovdqa	%ymm0, _ZN10primesieve7cpuInfoE(%rip)
	movq	%rax, 72+_ZN10primesieve7cpuInfoE(%rip)
	vmovdqa	%ymm0, 32+_ZN10primesieve7cpuInfoE(%rip)
	movq	$0, 64+_ZN10primesieve7cpuInfoE(%rip)
	movb	$0, 88+_ZN10primesieve7cpuInfoE(%rip)
	movq	$0, 80+_ZN10primesieve7cpuInfoE(%rip)
	vzeroupper
.LEHB105:
	call	_ZN10primesieve7CpuInfo4initEv.constprop.0
.LEHE105:
.L1986:
	leave
	.cfi_remember_state
	.cfi_def_cfa 7, 8
	leaq	__dso_handle(%rip), %rdx
	leaq	_ZN10primesieve7cpuInfoE(%rip), %rsi
	leaq	_ZN10primesieve7CpuInfoD1Ev(%rip), %rdi
.LEHB106:
	jmp	__cxa_atexit@PLT
.LEHE106:
.L1988:
	.cfi_restore_state
	movq	%rbx, -8(%rbp)
	.cfi_offset 3, -24
	jmp	.L1983
	.section	.gcc_except_table
	.align 4
.LLSDA209:
	.byte	0xff
	.byte	0x9b
	.uleb128 .LLSDATT209-.LLSDATTD209
.LLSDATTD209:
	.byte	0x1
	.uleb128 .LLSDACSE209-.LLSDACSB209
.LLSDACSB209:
	.uleb128 .LEHB105-.LFB209
	.uleb128 .LEHE105-.LEHB105
	.uleb128 .L1988-.LFB209
	.uleb128 0x3
	.uleb128 .LEHB106-.LFB209
	.uleb128 .LEHE106-.LEHB106
	.uleb128 0
	.uleb128 0
.LLSDACSE209:
	.byte	0
	.byte	0
	.byte	0x1
	.byte	0x7d
	.align 4
	.long	DW.ref._ZTISt9exception-.
.LLSDATT209:
	.section	.text.startup
	.cfi_endproc
	.section	.text.unlikely
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDAC209
	.type	_GLOBAL__sub_I__ZN10primesieve7CpuInfo4initEv.cold, @function
_GLOBAL__sub_I__ZN10primesieve7CpuInfo4initEv.cold:
.LFSB209:
.L1983:
	.cfi_def_cfa 6, 16
	.cfi_offset 3, -24
	.cfi_offset 6, -16
	decq	%rdx
	jne	.L1991
	movq	%rax, %rdi
	vzeroupper
	call	__cxa_begin_catch@PLT
	movq	(%rax), %rdx
	movq	%rax, %rdi
	call	*16(%rdx)
	movq	%rax, %rdi
	movq	%rax, 8(%rsp)
	call	strlen@PLT
	movq	8(%rsp), %rcx
	movq	80+_ZN10primesieve7cpuInfoE(%rip), %rdx
	leaq	72+_ZN10primesieve7cpuInfoE(%rip), %rdi
	movq	%rax, %r8
	xorl	%esi, %esi
	movq	%rdi, %rbx
.LEHB107:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEmmPKcm@PLT
.LEHE107:
	call	__cxa_end_catch@PLT
	movq	-8(%rbp), %rbx
	.cfi_remember_state
	.cfi_restore 3
	jmp	.L1986
.L1991:
	.cfi_restore_state
	leaq	72+_ZN10primesieve7cpuInfoE(%rip), %rbx
	vzeroupper
.L1985:
	movq	%rbx, %rdi
	movq	%rax, 8(%rsp)
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv@PLT
	movq	8(%rsp), %rdi
.LEHB108:
	call	_Unwind_Resume@PLT
.LEHE108:
.L1989:
	movq	%rax, 8(%rsp)
	vzeroupper
	call	__cxa_end_catch@PLT
	movq	8(%rsp), %rax
	jmp	.L1985
	.cfi_endproc
.LFE209:
	.section	.gcc_except_table
	.align 4
.LLSDAC209:
	.byte	0xff
	.byte	0x9b
	.uleb128 .LLSDATTC209-.LLSDATTDC209
.LLSDATTDC209:
	.byte	0x1
	.uleb128 .LLSDACSEC209-.LLSDACSBC209
.LLSDACSBC209:
	.uleb128 .LEHB107-.LCOLDB82
	.uleb128 .LEHE107-.LEHB107
	.uleb128 .L1989-.LCOLDB82
	.uleb128 0
	.uleb128 .LEHB108-.LCOLDB82
	.uleb128 .LEHE108-.LEHB108
	.uleb128 0
	.uleb128 0
.LLSDACSEC209:
	.byte	0
	.byte	0
	.byte	0x1
	.byte	0x7d
	.align 4
	.long	DW.ref._ZTISt9exception-.
.LLSDATTC209:
	.section	.text.unlikely
	.section	.text.startup
	.size	_GLOBAL__sub_I__ZN10primesieve7CpuInfo4initEv, .-_GLOBAL__sub_I__ZN10primesieve7CpuInfo4initEv
	.section	.text.unlikely
	.size	_GLOBAL__sub_I__ZN10primesieve7CpuInfo4initEv.cold, .-_GLOBAL__sub_I__ZN10primesieve7CpuInfo4initEv.cold
.LCOLDE82:
	.section	.text.startup
.LHOTE82:
	.section	.init_array,"aw"
	.align 8
	.quad	_GLOBAL__sub_I__ZN10primesieve7CpuInfo4initEv
	.section	.text.startup
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB215:
	.cfi_startproc
	subq	$168, %rsp
	.cfi_def_cfa_offset 176
	movq	%rbx, 120(%rsp)
	vmovdqa	.LC83(%rip), %xmm0
	.cfi_offset 3, -56
	leaq	DIGITS_100(%rip), %rbx
	movq	%r13, 144(%rsp)
	.cfi_offset 13, -32
	movabsq	$2951479051793528259, %r13
	movq	%r14, 152(%rsp)
	.cfi_offset 14, -24
	xorl	%r14d, %r14d
	movq	%r15, 160(%rsp)
	.cfi_offset 15, -16
	xorl	%r15d, %r15d
	movq	%rbp, 128(%rsp)
	.cfi_offset 6, -48
	movq	%fs:40, %rax
	movq	%rax, 104(%rsp)
	xorl	%eax, %eax
	movq	$0, 56(%rsp)
	movl	$0, 64(%rsp)
	movq	$0, 8(%rsp)
	vmovdqa	%xmm0, 32(%rsp)
	.p2align 4,,10
	.p2align 3
.L2012:
	leaq	buffer_primi_char(%rip), %rbp
	movabsq	$999999999999, %r9
	movabsq	$99999999999999, %r8
.L2011:
	movq	8(%rsp), %rax
	incq	%r14
	cmpq	%rax, %r14
	jnb	.L2049
.L1993:
	movq	(%r15,%r14,8), %rcx
	cmpq	$99, %rcx
	jbe	.L2050
	movq	%rcx, %rdx
	shrq	$2, %rdx
	movq	%rdx, %rax
	mulq	%r13
	movq	%rcx, %rax
	movq	%rdx, %r11
	shrq	$2, %rdx
	imulq	$100, %rdx, %rdi
	movq	%rdx, %rsi
	subq	%rdi, %rax
	xorl	%edi, %edi
	addl	%eax, %eax
	leal	1(%rax), %r10d
	movb	(%rbx,%r10), %dil
	movl	%edi, %edx
	movb	(%rbx,%rax), %dh
	movw	%dx, 80(%rsp)
	cmpq	$9999, %rcx
	jbe	.L1997
	movq	%r11, %rdx
	shrq	$4, %rdx
	movq	%rdx, %rax
	mulq	%r13
	movq	%rdx, %rdi
	shrq	$2, %rdi
	imulq	$100, %rdi, %rax
	subq	%rax, %rsi
	xorl	%eax, %eax
	addl	%esi, %esi
	leal	1(%rsi), %r10d
	movb	(%rbx,%r10), %al
	movb	(%rbx,%rsi), %ah
	movw	%ax, 82(%rsp)
	cmpq	$999999, %rcx
	jbe	.L1998
	shrq	$4, %rdx
	movq	%rdx, %rax
	mulq	%r13
	movq	%rdx, %rsi
	shrq	$2, %rsi
	imulq	$100, %rsi, %rax
	subq	%rax, %rdi
	xorl	%eax, %eax
	addl	%edi, %edi
	leal	1(%rdi), %r10d
	movb	(%rbx,%r10), %al
	movb	(%rbx,%rdi), %ah
	movw	%ax, 84(%rsp)
	cmpq	$99999999, %rcx
	jbe	.L1999
	shrq	$4, %rdx
	movq	%rdx, %rax
	mulq	%r13
	movq	%rdx, %rdi
	shrq	$2, %rdi
	imulq	$100, %rdi, %rax
	subq	%rax, %rsi
	xorl	%eax, %eax
	addl	%esi, %esi
	leal	1(%rsi), %r10d
	movb	(%rbx,%r10), %al
	movb	(%rbx,%rsi), %ah
	movw	%ax, 86(%rsp)
	movabsq	$9999999999, %rax
	cmpq	%rcx, %rax
	jnb	.L2000
	shrq	$4, %rdx
	movq	%rdx, %rax
	mulq	%r13
	movq	%rdx, %r10
	shrq	$2, %r10
	imulq	$100, %r10, %rax
	subq	%rax, %rdi
	xorl	%eax, %eax
	addl	%edi, %edi
	leal	1(%rdi), %esi
	movb	(%rbx,%rsi), %al
	movb	(%rbx,%rdi), %ah
	movw	%ax, 88(%rsp)
	cmpq	%rcx, %r9
	jnb	.L2001
	shrq	$4, %rdx
	movq	%rdx, %rax
	mulq	%r13
	movq	%rdx, %rsi
	shrq	$2, %rsi
	imulq	$100, %rsi, %rax
	subq	%rax, %r10
	xorl	%eax, %eax
	addl	%r10d, %r10d
	leal	1(%r10), %edi
	movb	(%rbx,%rdi), %al
	movl	%r10d, %edi
	movb	(%rbx,%rdi), %ah
	movw	%ax, 90(%rsp)
	cmpq	%rcx, %r8
	jnb	.L2002
	shrq	$4, %rdx
	xorl	%edi, %edi
	movq	%rdx, %rax
	mulq	%r13
	movq	%rdx, (%rsp)
	shrq	$2, %rdx
	imulq	$100, %rdx, %rax
	movq	%rdx, %r10
	subq	%rax, %rsi
	leal	(%rsi,%rsi), %eax
	movq	%rdx, %rsi
	leal	1(%rax), %r11d
	movb	(%rbx,%r11), %dil
	movl	%edi, %edx
	movb	(%rbx,%rax), %dh
	movabsq	$9999999999999999, %rax
	movw	%dx, 92(%rsp)
	cmpq	%rcx, %rax
	jnb	.L2003
	movq	(%rsp), %rdx
	shrq	$4, %rdx
	movq	%rdx, %rax
	mulq	%r13
	movq	%rsi, %rax
	movq	%rdx, (%rsp)
	shrq	$2, %rdx
	imulq	$100, %rdx, %rdi
	movq	%rdx, %r10
	movq	%rdx, %rsi
	subq	%rdi, %rax
	xorl	%edi, %edi
	addl	%eax, %eax
	leal	1(%rax), %r11d
	movb	(%rbx,%r11), %dil
	movl	%edi, %edx
	movb	(%rbx,%rax), %dh
	movabsq	$999999999999999999, %rax
	movw	%dx, 94(%rsp)
	cmpq	%rcx, %rax
	jnb	.L2004
	movq	(%rsp), %rdx
	shrq	$4, %rdx
	movq	%rdx, %rax
	mulq	%r13
	movq	%r10, %rax
	shrq	$2, %rdx
	imulq	$100, %rdx, %rdi
	movq	%rdx, %r11
	movq	%rdx, %rsi
	subq	%rdi, %rax
	xorl	%edi, %edi
	addl	%eax, %eax
	leal	1(%rax), %r10d
	movb	(%rbx,%r10), %dil
	movl	%edi, %edx
	movb	(%rbx,%rax), %dh
	movabsq	$-8446744073709551617, %rax
	movw	%dx, 96(%rsp)
	cmpq	%rcx, %rax
	jb	.L2017
	leal	48(%r11), %edx
	movl	$19, %eax
	movb	%dl, 98(%rsp)
	movl	$18, %edx
.L2006:
	movl	%eax, %ecx
	subl	$16, %eax
	vmovdqu	64(%rsp,%rcx), %xmm0
	leaq	16(%rbp), %rcx
	vpshufb	.LC85(%rip), %xmm0, %xmm0
	vmovdqu	%xmm0, 0(%rbp)
.L2013:
	leal	-1(%rax), %esi
	movzbl	80(%rsp,%rsi), %esi
	movb	%sil, (%rcx)
	cmpl	$1, %eax
	je	.L1996
	leaq	1(%rcx), %r10
.L2008:
	leal	-2(%rax), %esi
	movzbl	80(%rsp,%rsi), %esi
	movb	%sil, (%r10)
	cmpl	$2, %eax
	je	.L1996
	leal	-3(%rax), %esi
	movzbl	80(%rsp,%rsi), %esi
	movb	%sil, 2(%rcx)
	cmpl	$3, %eax
	je	.L1996
	leal	-4(%rax), %esi
	movzbl	80(%rsp,%rsi), %esi
	movb	%sil, 3(%rcx)
	cmpl	$4, %eax
	je	.L1996
	leal	-5(%rax), %esi
	movzbl	80(%rsp,%rsi), %esi
	movb	%sil, 4(%rcx)
	cmpl	$5, %eax
	je	.L1996
	leal	-6(%rax), %esi
	movzbl	80(%rsp,%rsi), %esi
	movb	%sil, 5(%rcx)
	cmpl	$6, %eax
	je	.L1996
	movzbl	80(%rsp), %eax
	movb	%al, 6(%rcx)
.L1996:
	addq	%rbp, %rdx
	leaq	2097102+buffer_primi_char(%rip), %rax
	leaq	2(%rdx), %rbp
	movb	$10, 1(%rdx)
	cmpq	%rax, %rbp
	jb	.L2011
	subq	$2097102, %rax
	movq	%rbp, %rdx
	movl	$1, %edi
	subq	%rax, %rdx
	movq	%rax, %rsi
	call	write@PLT
	jmp	.L2012
	.p2align 4,,10
	.p2align 3
.L2017:
	movl	$19, %eax
	movl	$18, %edx
.L2005:
	addl	%esi, %esi
	leal	1(%rsi), %ecx
	movzbl	(%rbx,%rsi), %esi
	movzbl	(%rbx,%rcx), %edi
	leal	2(%rdx), %ecx
	movb	%sil, 80(%rsp,%rax)
	movl	%edx, %eax
	movb	%dil, 80(%rsp,%rax)
	movl	%ecx, %eax
	vmovdqu	64(%rsp,%rax), %xmm0
	vpshufb	.LC85(%rip), %xmm0, %xmm0
	vmovdqu	%xmm0, 0(%rbp)
	cmpl	$16, %ecx
	je	.L2051
	leal	-15(%rdx), %esi
	leal	-14(%rdx), %eax
	incl	%edx
	movzbl	80(%rsp,%rsi), %esi
	leaq	16(%rbp), %rcx
	leaq	17(%rbp), %r10
	movb	%sil, 16(%rbp)
	jmp	.L2008
	.p2align 4,,10
	.p2align 3
.L2050:
	cmpq	$9, %rcx
	ja	.L2016
	addl	$48, %ecx
	xorl	%edx, %edx
	movb	%cl, 80(%rsp)
	movb	%cl, 0(%rbp)
	jmp	.L1996
	.p2align 4,,10
	.p2align 3
.L2049:
	leaq	16(%rsp), %rdi
	movq	%r14, 16(%rsp)
	movq	%rax, 24(%rsp)
	movq	%r15, 48(%rsp)
	call	primesieve_generate_next_primes
	movq	24(%rsp), %rax
	movq	16(%rsp), %r14
	movabsq	$99999999999999, %r8
	movq	48(%rsp), %r15
	movabsq	$999999999999, %r9
	movq	%rax, 8(%rsp)
	jmp	.L1993
	.p2align 4,,10
	.p2align 3
.L1997:
	cmpq	$999, %rcx
	ja	.L2025
	addl	$48, %esi
	leaq	1(%rbp), %r10
	movq	%rbp, %rcx
	movl	$3, %eax
	movb	%sil, 82(%rsp)
	movl	$2, %edx
	movb	%sil, 0(%rbp)
	jmp	.L2008
.L1998:
	cmpq	$99999, %rcx
	ja	.L2024
	addl	$48, %edi
	leaq	1(%rbp), %r10
	movq	%rbp, %rcx
	movl	$5, %eax
	movb	%dil, 84(%rsp)
	movl	$4, %edx
	movb	%dil, 0(%rbp)
	jmp	.L2008
.L1999:
	cmpq	$9999999, %rcx
	ja	.L2023
	addl	$48, %esi
	leaq	1(%rbp), %r10
	movq	%rbp, %rcx
	movl	$7, %eax
	movb	%sil, 86(%rsp)
	movl	$6, %edx
	movb	%sil, 0(%rbp)
	jmp	.L2008
.L2000:
	cmpq	$999999999, %rcx
	ja	.L2022
	addl	$48, %edi
	movl	$8, %edx
	movl	$9, %ecx
	movl	$9, %esi
	movb	%dil, 88(%rsp)
	movl	$9, %eax
	.p2align 4,,10
	.p2align 3
.L2007:
	vmovq	72(%rsp,%rcx), %xmm0
	vpshufb	.LC84(%rip), %xmm0, %xmm0
	vmovq	%xmm0, 0(%rbp)
	cmpl	$8, %esi
	je	.L1996
	subl	$8, %eax
	leaq	8(%rbp), %rcx
	jmp	.L2013
.L2001:
	movabsq	$99999999999, %rax
	cmpq	%rcx, %rax
	jb	.L2021
	addl	$48, %r10d
	movl	$10, %edx
	movl	$11, %ecx
	movl	$11, %esi
	movb	%r10b, 90(%rsp)
	movl	$11, %eax
	jmp	.L2007
.L2051:
	movl	$15, %edx
	jmp	.L1996
.L2002:
	movabsq	$9999999999999, %rax
	cmpq	%rcx, %rax
	jb	.L2020
	addl	$48, %esi
	movl	$12, %edx
	movl	$13, %ecx
	movl	$13, %eax
	movb	%sil, 92(%rsp)
	movl	$13, %esi
	jmp	.L2007
.L2016:
	movl	$1, %esi
	xorl	%edx, %edx
	.p2align 4,,10
	.p2align 3
.L1995:
	addl	%ecx, %ecx
	leal	1(%rcx), %eax
	movzbl	(%rbx,%rcx), %ecx
	movzbl	(%rbx,%rax), %edi
	leal	2(%rdx), %eax
	movb	%cl, 80(%rsp,%rsi)
	movl	%edx, %ecx
	incl	%edx
	movb	%dil, 80(%rsp,%rcx)
	cmpl	$6, %edx
	jbe	.L2052
	movl	%eax, %ecx
	movl	%eax, %esi
	jmp	.L2007
.L2025:
	movq	%rsi, %rcx
	movl	$2, %edx
	movl	$3, %esi
	jmp	.L1995
.L2003:
	movabsq	$999999999999999, %rax
	cmpq	%rcx, %rax
	jb	.L2019
	addl	$48, %r10d
	movl	$14, %edx
	movl	$15, %ecx
	movl	$15, %esi
	movb	%r10b, 94(%rsp)
	movl	$15, %eax
	jmp	.L2007
.L2024:
	movq	%rdi, %rcx
	movl	$5, %esi
	movl	$4, %edx
	jmp	.L1995
.L2004:
	movabsq	$99999999999999999, %rax
	cmpq	%rcx, %rax
	jb	.L2018
	addl	$48, %r10d
	movl	$16, %edx
	movl	$17, %eax
	movb	%r10b, 96(%rsp)
	jmp	.L2006
.L2023:
	movq	%rsi, %rcx
	movl	$6, %edx
	movl	$7, %esi
	jmp	.L1995
.L2022:
	movq	%rdi, %rcx
	movl	$9, %esi
	movl	$8, %edx
	jmp	.L1995
.L2021:
	movq	%r10, %rcx
	movl	$11, %esi
	movl	$10, %edx
	jmp	.L1995
.L2020:
	movq	%rsi, %rcx
	movl	$12, %edx
	movl	$13, %esi
	jmp	.L1995
.L2019:
	movl	$15, %eax
	movl	$14, %edx
	jmp	.L2005
.L2018:
	movl	$17, %eax
	movl	$16, %edx
	jmp	.L2005
.L2052:
	movzbl	80(%rsp,%rdx), %ecx
	leaq	1(%rbp), %r10
	movb	%cl, 0(%rbp)
	movq	%rbp, %rcx
	jmp	.L2008
	.cfi_endproc
.LFE215:
	.size	main, .-main
	.section	.rodata
	.align 32
	.type	_ZTSN10primesieve5WheelILi210ELi48ELi10EXadL_ZNS_12wheel210InitEEEEE, @object
	.size	_ZTSN10primesieve5WheelILi210ELi48ELi10EXadL_ZNS_12wheel210InitEEEEE, 65
_ZTSN10primesieve5WheelILi210ELi48ELi10EXadL_ZNS_12wheel210InitEEEEE:
	.string	"N10primesieve5WheelILi210ELi48ELi10EXadL_ZNS_12wheel210InitEEEEE"
	.align 32
	.type	_ZTSN10primesieve5WheelILi30ELi8ELi6EXadL_ZNS_11wheel30InitEEEEE, @object
	.size	_ZTSN10primesieve5WheelILi30ELi8ELi6EXadL_ZNS_11wheel30InitEEEEE, 61
_ZTSN10primesieve5WheelILi30ELi8ELi6EXadL_ZNS_11wheel30InitEEEEE:
	.string	"N10primesieve5WheelILi30ELi8ELi6EXadL_ZNS_11wheel30InitEEEEE"
	.align 16
	.type	_ZTSN10primesieve10EratMediumE, @object
	.size	_ZTSN10primesieve10EratMediumE, 27
_ZTSN10primesieve10EratMediumE:
	.string	"N10primesieve10EratMediumE"
	.section	.data.rel.ro,"aw"
	.align 8
	.type	_ZTIN10primesieve5WheelILi210ELi48ELi10EXadL_ZNS_12wheel210InitEEEEE, @object
	.size	_ZTIN10primesieve5WheelILi210ELi48ELi10EXadL_ZNS_12wheel210InitEEEEE, 16
_ZTIN10primesieve5WheelILi210ELi48ELi10EXadL_ZNS_12wheel210InitEEEEE:
	.quad	_ZTVN10__cxxabiv117__class_type_infoE+16
	.quad	_ZTSN10primesieve5WheelILi210ELi48ELi10EXadL_ZNS_12wheel210InitEEEEE
	.section	.rodata
	.align 16
	.type	_ZTSN10primesieve7EratBigE, @object
	.size	_ZTSN10primesieve7EratBigE, 23
_ZTSN10primesieve7EratBigE:
	.string	"N10primesieve7EratBigE"
	.section	.data.rel.ro
	.align 8
	.type	_ZTIN10primesieve5WheelILi30ELi8ELi6EXadL_ZNS_11wheel30InitEEEEE, @object
	.size	_ZTIN10primesieve5WheelILi30ELi8ELi6EXadL_ZNS_11wheel30InitEEEEE, 16
_ZTIN10primesieve5WheelILi30ELi8ELi6EXadL_ZNS_11wheel30InitEEEEE:
	.quad	_ZTVN10__cxxabiv117__class_type_infoE+16
	.quad	_ZTSN10primesieve5WheelILi30ELi8ELi6EXadL_ZNS_11wheel30InitEEEEE
	.section	.rodata
	.align 16
	.type	_ZTSN10primesieve9EratSmallE, @object
	.size	_ZTSN10primesieve9EratSmallE, 25
_ZTSN10primesieve9EratSmallE:
	.string	"N10primesieve9EratSmallE"
	.section	.data.rel.ro
	.align 8
	.type	_ZTIN10primesieve10EratMediumE, @object
	.size	_ZTIN10primesieve10EratMediumE, 24
_ZTIN10primesieve10EratMediumE:
	.quad	_ZTVN10__cxxabiv120__si_class_type_infoE+16
	.quad	_ZTSN10primesieve10EratMediumE
	.quad	_ZTIN10primesieve5WheelILi30ELi8ELi6EXadL_ZNS_11wheel30InitEEEEE
	.align 8
	.type	_ZTIN10primesieve7EratBigE, @object
	.size	_ZTIN10primesieve7EratBigE, 24
_ZTIN10primesieve7EratBigE:
	.quad	_ZTVN10__cxxabiv120__si_class_type_infoE+16
	.quad	_ZTSN10primesieve7EratBigE
	.quad	_ZTIN10primesieve5WheelILi210ELi48ELi10EXadL_ZNS_12wheel210InitEEEEE
	.align 8
	.type	_ZTIN10primesieve9EratSmallE, @object
	.size	_ZTIN10primesieve9EratSmallE, 24
_ZTIN10primesieve9EratSmallE:
	.quad	_ZTVN10__cxxabiv120__si_class_type_infoE+16
	.quad	_ZTSN10primesieve9EratSmallE
	.quad	_ZTIN10primesieve5WheelILi30ELi8ELi6EXadL_ZNS_11wheel30InitEEEEE
	.section	.rodata
	.align 32
	.type	_ZN12_GLOBAL__N_1L15preSieveTable15E, @object
	.size	_ZN12_GLOBAL__N_1L15preSieveTable15E, 9797
_ZN12_GLOBAL__N_1L15preSieveTable15E:
	.base64	"/////P///////////////////////+/3///////////////3f/////9//9//////////////v////v////v/v//////////////9///7////////////////////3////+////7////9///////////////////v//////f/////////9/////9/f///////3////////7/////////6//////+//////////f////////v//////////////9/////////+7/////////3/////////////7///////////9/////f//////3///3/////////f//+/////////"
	.base64	"+/////7//////7////3/////////////+//////////f/////////v/////v/////////f///////+/////////////////3//////9/////////f///////v9////////v//////////v/////9v//////////////////7////3/////////7//////////+/////////9///v////////////////9/////f/f/////////////9//7//////3//7///////////////+/f////+//////////////////9v////////+////////////////7///////7/3/"
	.base64	"//////////////f//////3//9/////////////+//3//////+//f//////////////3///7//////7/////////////f////+////v/////////////////////v/+///////f/////////3//////9////////3////////v///////f/v//////9/////////9/////////v//////v///////3/////////77///////////////////////v/+/////////9////9///////f/////////////f//7/////////7//9/////////3////f/////////////+"
	.base64	"//////+//9/////////+//////v/////////////////7///////7/////////X//////3////////////////+/9///////+////////3////////3f//////////////////7////f/7///////v//////////+////////////+/////////////v///3/////f9/////////////////v//////3//v/////////////f//9/////9//////////////////3v//////v/7////////////////7///////v////////////////9+//////f//9////////"
	.base64	"/////7/////////7//f//////////////f9/////////3////////////9/////+///+//+///////////////////v/7/////////////////f/////73////////3///////+/////////+///////9/////////3//////3/////////f///////f/////////v7//////7///////////////+//+//////////////3//////9////v/////////f//v/////////v////////////3///9////////////f////////9//3/////////7//////v//////"
	.base64	"v//////////v///////7////////9///////f////////+///////7/9///////7/////////////////ff///////////////9//////9//3//////+///////////+//////+/////7/////////////v///f//////3//////////////7/+///////3/+/////////////////3/////9////////////////3/f///////f/v////////////////7//////6/////////////////3+/////9/////////////////v//v//////v//f/////////////9"
	.base64	"///////////3////////////3///f/////7//9///////////////////v/v////v///////////9//////7f////////////////7///////+/7///////9/////////f////////////////f//////9////////9+////////3///////////////7//+//////+///////f//////3////v///////////+/////////+///7/////////3///3/////////////////////9//f/////////v///3/////////f/////////+////////7//////7/3////"
	.base64	"//9/////////+///////v/////////v////////v///////9/f//////////////////////3//3//////7/////////f////////9/////v/////////////v//9///v///f//////////////7/7/////////7/////////////+///f/////9/////////////////9////////f+//////////////9/////////z/////////////////f+/////3+///////////////+///v/////+/////////////////3/7/////////3////////////f////////"
	.base64	"/v//9////////////////3///+/////f///////////3//////5//////7//////////v///////+/v////////////////9///////v/////////f//////3/////////7////////3///////////////vf////////9//////9///////f////v//////v////7/////////7///7/////////////f///////////+/////////9/9/////////+//////////////f/////////7/////9/////////3/f//////3/////////+//////+/////////+///"
	.base64	"//////v///////3/////////////////7//////f//3//////v//////////////////9////+///////////3/////3///f//9///////////////7/v////7////v/////////////+//9///////////////////////v3////////f7////////////////////////n////////////////d///////f9///////////////7///v/////7v////////////////f/7/////////////////////9///+/////+///9////////////////////7/////f/"
	.base64	"//////////f///9//3//////3/////////+////////++/////+///////////3///////v////////////////f////////7v////////3//////////////+//////////9//////3//////9//3/////////f////v/////////v///7//////7/////9////////////+///////////3/////////7////v/////////f/////////v///////////////39///////f///////f////////5/////////7/////////v//////vf/////////////////7"
	.base64	"/////9/////////+/////////+/////////9////7/////////////////f///f//3////////////9///+/////3///+//////////////+//3///+///////////////////vf/////////v//////////////7////////+3////////////////3//////9/9///////////////v3////////vf///////////////9//7//////7//////////////3///+/////7////////////////////v///v/////f//////////9///////f//////3////////"
	.base64	"/7//////f//7/////9///////////f///////v//////v////////9/////////6////////////////////////7+/////////9//////f//////3////////////f///+/////////+/9/////////3/////3////////////+//////+////f/////////v////v//////////////////+//////7/////////33//////9/////////////////t/////////v//////3/////////d//////////////////7/////37////////7/////////+///////"
	.base64	"///////v///////////v////9////f//f////////////////7/////3///7////////////f////f///9///////////////////t//////v//+///////////////7////////7////////////////+f//////3/9//////////////+/////////+/f///////////////1/////////3//////////////f///+/////v+///////////////////v//+/////////////////3////7/9///////3/////////v/////////v/////9//////////9////"
	.base64	"/3/////////f////////3/////////7//////7/////////////////v+///////////////9///////f//v/////////f///7/////////7///////////3/////f//////////f////////9///9/////////+/////v//////v///////////7//////7//////////f//////3///////+////////+9////////+/////////////////X///////////////9////////f3////////v/////////+//////+//////+////////////v////3//////9/"
	.base64	"////////////7///v/////3///v////////////////9////9////////////////3//3//////f//7///////////////7//////7/v////////////////8///////f////////////////7/v///////7/f///////////////f/////////3/////////////9//f//////+/9///////////////////v//7///v/////////////f////7/3////////////////+//////+//+//////9//////////3///////////////f////////f//////9//v//"
	.base64	"////3////////////////+/+//////+////////3//////9///v/////////////v/////////v/7/////////3////9////////////////////9///3/////////7//3/////////f///////////v//////7//////7//9///////f///////+////////7/////////7///////v/////////f///////////////////////9/3///////+////////f////////9//////7////////////v////f/v////3/////////////7//+/////////+///////"
	.base64	"/////+////3////9///////////////////f//////f//v////////////9/////////3+/////////////////2//////8/////////////////v/v///////v////////////////97/////////3/////////////3/////////7/9////////////////3/////v///f////////////9/////7/f////7///////////7//////+//7/////////////////f/////v/////////f///////9/////////+///////3////////////////b////////9//"
	.base64	"//////f//////3///v//////v/////+/////////+//7//////////////3//////////+/////////9///f/////////v////////////f//////////+////9/////////3//3//////9////////+//////+/v/////////v///////v////////9////////////////7///////3/3///////7/////////////////9//////v/////////3//////9//f////f/////////////7//7///7/////7////////////+////f/////////////////////v"
	.base64	"/9///////f/+///////////////////////37///////////////f/f//////1////////////////+//v//////u/////////////////37///////////////////////f/+///////v/9/////////////////////+////f////////////3//9///9/////3///////////v//////+//v///+////////////9//////v/////////////////3///////7/7///////3////////////////v////////9///////9///////f3/////////f/////7//"
	.base64	"///////7//7//////7///////f//////////+////////////9/////////+///v/////////f//////////7//////////////3//f//////3//////f////////9+/////////+////////v//////v/3////////////////7///////f/////////v///////+/////////9/////+/////////////////3//f///9///////////9/////v///3/////v////////////+///9//+///////////////////v/3/////////7/////////////7///////"
	.base64	"//3v////////////////9///////d////////////////z/////////b/////////////////f7//////7///////////////9//+//////+///////////////////v////7////f////////////f//////3/////3//////////+/////f///+////9////////////3//////v//////v//////////f///////7/v///////////////////////+/////////9///////3//////9///////////f/////v/////////t/////////3//////9////////"
	.base64	"///+//////+/////3/////////7///v////////////////////v////7/////////3/9///////f///////////////97/////////7/////3/////////f/f////////////////7//////5/////////+////////+///////////////7//////////v//////f//f///3////////////////+////3////+///////////f/////3//9///////////////////v/f////v////v/////////////7/////////+///////////////+/3//////99////"
	.base64	"////////////v/////////P///////////////99////////3///////////////3//+//////6///////////////////v////v////////////////9///7///f/////3//////////7/////////7////9////////////f///3/////////f/////////9////////7+/////7//////////////////6/////////////////f//////3/v/////////f////+/////////+//////////3//////3/////////f////////9/////f/////////v///v//"
	.base64	"////v////////////+/////7///////////3//////9//////+/////////9v/////////v///////////////f9//////////////9/////////3/////////7////////+//////+////////v//////////v/////9///////f///////////7////7////3////7/////////////////f//9////////////////3///9/////f///+//////////////7//////7//7///////////////+/f//////3////////////////+v////////+f//////////"
	.base64	"//////3////////3///////////////ff////////t///////////////////v///+//v//////////////3///7//9/////////////////v////+////v////9///////////9//////////////f/////////3/////9///7/////3//////////////////u//////+/////////9///////f/v//////////////7/////////77/////////3//////f//////////////////9////9/////////+/3/////////f////////////7/////7//////7//"
	.base64	"//f//////3//////+/////////+/////////+//////v/////////f3////////////////////////X/////////v//////f////////9///////+///////////v/////3v/////9////////////7////v/////////v//////////+/////9///9////////////////////3/////f///7///////////9/////////3//v///////////////+9/////+/f////////////////7v////////7////////////////7f////////3//////////////9//"
	.base64	"///////+9////////////////3//////7//f//////////////f///7//3///7////////////+/////+///+/////////////////3////v/////////f/////////f/////////v/////3////////////////f+///////9/////////3//////9//v//////v///////v/////////v7///////////////9/////////+/////////9////3/////////7///////////f////////////v//9/////////3///9///////f//////+//////+//7//////"
	.base64	"///7//////v//////////f//////////////7////////93////////+////////////////9///////7////////3////////ff/////3////////////7///+//7//////+///////////+/////3////////////////////v///f/////f///v/////////////////////3/+//////////////f//3/////99/////////////////vv//////v/v////////////////5////////////////////////3+////////79///////////////////////v"
	.base64	"//f/////////////9/9/////f///3////////////7/////+///7//+//////////////f////v//////////////////9//////7//+//////3/////////////////7///////9/////////f//////3/////////f//////+/////////+/7//////7////////3/////////+//////////////f/////////v/v/////////f///////////+/////////////3///3//////9/////f////////9//v/////////v//////v//////v//9////////////"
	.base64	"///7////////3/////////7//////+/////////9///////v////////////////9/f/////f/////////9//////7//3//////7///////////+/////f+///////////////////v//9/////////+////////////7/////////3/7/////////////////f/////93///////////////3+////////f+/////////////////z//////7/////////////////f+////////v/////////////////v/////+///f/////////////3//////9////3////"
	.base64	"////////v///f/////v//9/////////////9/////v//////v///////////3//////7//7//////////////////////+/v///////9////////9///////f/////////f//////7////////97////////3////////f/////////+//////+//////9/////////+//v/////////////////////7///7/////////3///f//////3//////////////9/+/////////+////3/////////f//3///////////////7//////7/f/////////v//////+///"
	.base64	"/////////////+/////////v///////3/f////9/////////////////v//3//////v/////////f//////9/9///////////////////v//3///v/////7////////////7///////////v/////////////+//9//////9f////////////////7////////f7//////////////9//f//////3////////////////9/+//////++//////////////////v/////7/////////////////f/7////3////3///////////+/////////+///9///////////"
	.base64	"//3//3/////////f///////////f//////7//v///7//////////////////++/////////////////3//////9v/////////f//////v/////////v////////3///////9////////f////////9//////3/////////7//v//////v//////////////v///7////////////9///////f////+/////////9/7/////////7//////////////f//f////////////9/////////39/////////+///////+//////+/////////7/////////v///////f/"
	.base64	"/////3//////////7/////+///3/////+/////////////////3/9////////////////3/////f///f/////v////////////7//////7///+//////////////+//3//////9////////////////vv////////fv////////////////9///////3////////////////X////////97//////////////////v/////vv///////////////9//7////f////////////////7///+/////7///9/////////////f////////////f//////////9////9/"
	.base64	"///+////3//////////////////+7/////+///////////f//////3v///////////////+/////////6/////////3///////3/////////////////9//////f/////////n/////////f/////////////+////7//////7/////3//////9/////+///////////v/////////v////v/////////f/9///////////////////////33/////////7/////f////////9/////////v/////////v//////t///////f//////////7/////7/////////7"
	.base64	"/////////+///////f/9/////////////////////9////f////+//////////9/////////3///7//////////////+//f///+//3////////////////u/////////+///////////////7/3///////3////////////////f////////9v///////////////3///////+/f///////////////3//7///9//7//////////////v///+/////v////////////////9///v/////////f//////////3/////////7////3////////////////f//v////"
	.base64	"/9//////////9///////fv//////v////////7/////////7/////////////////f///////+/////////9/////9/////////+//////////f/////////////7/9/////////3/////f//////3/////+//////+///+/////////+/////v///////////3/////////////7/////////3f/////////v//////////////9////////+///////3/////////X//////9///////////7/////v7////////v/////////+//////9////////////////"
	.base64	"///v////3////f////7////////////////////3///v////////////f///9////9//f////////////////r//////v//7///////////////7/f///////////////////////8////8="
	.align 32
	.type	_ZN12_GLOBAL__N_1L15preSieveTable14E, @object
	.size	_ZN12_GLOBAL__N_1L15preSieveTable14E, 9167
_ZN12_GLOBAL__N_1L15preSieveTable14E:
	.base64	"//+/+//////////////////////f//9////////////v/////9/3///////v///////7///////9//3////////+///+////////////v////////3///////7//////////9/////////v//9///////////////+//////f/f///////////////vf//////3/7/////////////7////9/////////v//////f///////v7//////////////////////3/////f////////77///////9///////////////+3///////f//////////3////v///+//////"
	.base64	"//////////9//f////+///7///////////////+////f///////////////v///////3////////+//////7///////9//////////9////+/////////////9///////3/v/////7////////////3////////+/9//////////////v+////////f///////////////v/9/////3///v///////////7/////////////f///////f///////v//f////////7///////////3//////9////////7v//////9////////7//////+////////f//////////"
	.base64	"//f//v/////7//////////////9///////+//3//////////////////3//f/////+/////////v///////3/f////////7////7///////9//+////////////+///////////////3/////3//+////7////////////////////9//9///////////////8////////fv//////////////v///3///3////+//////////7/////v///////////////f///////v///9/////////v/////////3///////////////b///////9//////////f////+///"
	.base64	"7////f/////////////9/v///////v////////////9//7////+///////////////////////ff///////7///////v///////3/////////3/////7///////9////3////////+/+/////////////////f///3////7//7////////////+//////////9///////////////+/3//////f/+/////////////v///////3///9///////////7//////9/////////v////f///////v/////3////////+////////3///////v///////7///////9///"
	.base64	"////////9///+/////v//f///////////////v//////f/////////////9////f//+/////7//////////////////d/////////v/////v///////3/7/////////////7///////9//////f////////6/////////////////////3///3///7//////////////3////////8///////////////+///f////f///7///////////v///+///3///////////////7////////3////////+///f///////v/////////////9/////////3////////9//"
	.base64	"////7//v////9/////////////3/+//////+/f//////////////vv////////////////////9/////9/+///////v////////////////f////////f//////v///////3///f////////7//7///////9///////9///////+/v///////////////7///3///////7////////////////f//////9/7/////////////+////////f//3////////////v/////3/3//////+////////7//////////f////////7/f///////v/////+/////////////"
	.base64	"////3//////////3////7///+///9///////////////+/////9//f///////////////t/////////v//////////9///////2////////+///////////////fv//////////////v///////3////9/////////v7///////9///////////////+f//////////////////f/3//////77/////////////////9/////9///v///////////+///7////f///////////////v///////X////////7//////7//////////////////3//f///////v///"
	.base64	"////3////////+//////3////////////f//7/////7/9/////////////+/+////////f///////////////v/3////////+/////////9///////+///////9////////////////f/9/////////v///v///////3//////3////////6///////9////////v//////+////////////////////93///////7v//////////////////////9//f////////////+/////f//f/////7/////////v///////39/////////v////7//////////7//////"
	.base64	"////f///////v/////////f////////7////3///////////////7////3//9///////////////2////////e///////////////v///f////////7///////9///////+////////////////////////f///3////////+//v///////3//////////////97///////9/////////9/////+///v/////////////////33//////7/+////////////////v////9///////////////+//////9/f///////v///////v///////3/////////f/////7/"
	.base64	"///////////f////////b///////v//////////9/////////v//3////////////7//7///////9///////////////+/f//////f/7/////////////v///////////3////////9///////+/3////////+/////////////f/////f////////7v///////3//////+////////7///////9///////////3///+////+////////////////3///////79//////////////////9///9/////v/////////+////////X////////+//////v///////3/"
	.base64	"v/////////////7/////////////9///////f/v/////v///////////////////f///3//////////////f7///////5///////////////+//9/////f///v///////////v///7////////////////9///////+///f////////7///////////f/////////////3/v///////3////////3//////7/+/////9/////////////f/+//////7//////////////3+//////7/////////////////////3/9//////+////////+////////f///////9/"
	.base64	"//////v///////3//9/////////v//7///////////////3/////f//+////v///////////v///////////3///////////////5///////9/v/////////////+////////f//f////////////v/////f////////7/////9///////+////9/////////v/////////f/////7/////////v///////3//////////f////7///7///9///////////////+/////3///////////////3//3////7///+///////////////////d////////7//////+//"
	.base64	"//////e///////////////v///////3////3////////+/7/////////////////////f/9/////v////////////9/////////v3///////////////7/3/////9//+////////////+///v////f///////////////v//////9/////////v///9///////+/////////////f//////////f///////f///////v7//////3///////////9///7/////v/9/////////////7/+/////////////////////3////f//7/////7/////////////////9//"
	.base64	"/////3///////+////////f/3////////+////v///////3//////f////////7///////////////+/////f///////v//////////////3////////2///////////////7///////9/9/////////////+////9///f/////v/////////v////////3////////+//9///////+/////v//////////////////f////////9//////v//v////3///////////////7////f//9///////////////e////////7////////////3/////9/7///////v//"
	.base64	"/////////////5///////////////+////////f///f////////7//v///////3//////////////37/////////////////3///f////+//v////////////////f//////3/7/////////////7/+/////9///////////////+//////3/f//////+////////v////////////////9///9///////+//////9/////////v///////f//////////3////v///+///3////////////v//7///////9///////////////+9/////////v//////////3//"
	.base64	"/////7//////f////////////////9/f////////7////+////////f////9/////////vv///////3//////7////////7///////////////////f/f//////7v///////////////////////33//////////////7///3///9////+//////////+////////f////////7//////v////////+///////////9///////+////////3////////+//////f///////////////v//9////3/////////////9/7///////t///////////////+//3/////"
	.base64	"///+/////////3//////v7///////////////////////9//9/////////v//+////////f/////////////f/v///////3////////f//////7/7//////////////////9f///////vv///////////////7//////3///////////////7/////f/9//////7////////+////////f///////3///////v//////////3////////+9///////+//////////f////////7////f//////////+////v///////3///////////////z///////9+///////"
	.base64	"///////+//////////9//////////3///////5/////////v/////////////9////3////////+/+////////f/////v/////////v///////3/////////9/////7///v/////////////////f///////P//////////////////f////3///7///////////7//////99////////v//////+////////b///////////////v////////////f///////97//////+//////////////////3/////f////////////3//v/////+/3///////////////7"
	.base64	"/f/////9//7////////////+//+//////////////////3///////7/3////////+////////////9////////////9//+////////f//////9////////vv//////3///////////3///7////+////////////////P///////v///////////////////9///3/////v/////////7///////9///////f///////+////////f/f////////7////v/////////////9//////9//v////+//////////7/////////////f//////////////fv///////z"
	.base64	"///////////////7///////9/3/////////////+////3////////+///////3///////7///f////////7//////////9////+//////////+////////f////////3//////v/+/////3///////////////7///9/////////////////f9//////v//v//////////////////3/3//////+////////7///////t///////////////+////////f//9/////////v//v////////////////////9/f/////+////////////f////////7//f////////"
	.base64	"///////t///////3/v/////////////7/7/////9///////////////+//////f////////7/////3///////7///////////3///////////9//////3////////+////////f//////////f////v///7///3///////////+///7/////////////////////f//3////v///+///////////////////3/////9/////////7///////99/////////v////+////////f////3////////+/v//////////////v/////9///////+/////////////9///"
	.base64	"//////vf///////////////v///////3f//////////////7///f///9////7//////////+///////9/////////v///3///////7///7///////////////////9////////f//////+/7//////f///////////////v//3////3/////////////3/7//////+//////////////f////f//v/////7///////////////+/3///////////////7///////9//3////////+///+////////f////////////9//v///////////////9////9////v//+/"
	.base64	"//////////////3////////e///////////////vv//////3///////////////7////9//9//////v////////+////////////////f////3///////7/////f////////7////////9/////////9/////+///v////f//////////7////v///////3///////////////b////////7////////////f///////v////3//////////////////3////////+//////7///////9////f////////7/+////////f////+//////////v//////////////"
	.base64	"///3//9/////+/+///////////////////////9f///////////////v/9/////3///v///////////7//////39///////+///////+////////v////////////3///////7//////9/////////v//////9///////////////+//f/////f////////////f//v/////7/3///////////////79/////////v//////////f////7//v///////////////////////3/f////////7////7///////9////////////3//+////////f//////3///////"
	.base64	"/u///////////////////f9///////6///////////////+////////f///////////////v///3///3////+//////////7///////9//////9////////+/////////9/////////v/3///////7////////3////////+/////9//////////v////+////////f/////////////9/v///////n///////////////7/////////f///////////f//////fv///////7///////////////3//9/////////v//7///////9////7//////////+///////"
	.base64	"/f////////f//////v/7//////////////////9//////3+/////////////////3//////f/+/////////////v/////f/3//////7////////7//////+9///////////////+///////////3////////+3///////7////////////////9//////9///////////9///+/////v//f///////////////n///////3+//////////////7/v///////////////////f///////t/////////v/////////////3///////////f///7///////9//////f"
	.base64	"////////6////////f/////////9/////v///v///////////////79///////+///////////////////f////f///7///////////v///////3/////3/////////7///////93////////+/////+/////////////f///////37//////7////////+//////////////9/////////////3/+//////+/f///////////////v///////1///////////////7//9/////////v////////f///////v/3////////+////////////3///v///////////"
	.base64	"7///////9///////9///////+/v//////f///////////////v//f/////////////////9f//////+/7//////////////////9///f/////v/////////v/////7/3///////////////7///////9//f////////7///+/////////////////////3///////7//////////3////////+///9///////////////e////////b///////////////u///////3///////////////7////3////////+///////f///////v/////////9/////////////"
	.base64	"3////9/////////v7///////9/////////3/////+//+/////f//////////v////v////////////////////9/9/////+///v////////////////////f////f//////////v///////X////////7//////7///////9///9/////////v/+/////////////7///////3///////7////////////f////////7/9///////////////+///////3f///////////////v/3/////3//+////////////7//////f////////7/////f///////v/+/////"
	.base64	"////////////////3//////3////////6///////9///////////////+/9//////f///////////9///v/////v//////////////9///3///+////+////////////////v//f///////////////v///////39/////////v////7///////9////////////f//+///////////////f/////3//7////7/////////////9/////////t///////////////6////////f///////////////v///f///3////7//////////7//////////////3//////"
	.base64	"f///////v///3////////+//////////3////////f//////7/7/////9/////////+/////+////////f/////////////3/v//////+/////////////9///////+///9//////////////////9/f///////v///////v///////3//3////////+///7///////9////v//////////+////////////////9////3////v//7//////////////////////f9///////////////+/f//////f/7/////////////v////9//3//////v////////7/////"
	.base64	"/7//////////////f///////v/////f////////7////////3///////////////73//////9///////////3///+////+///f///////////////P////////7///////////9///+///+////////////////////////X////////+//////v///////3//////////9////7///////9/////9/////////u//////////////////3//3/////+/7//////////////v////////9///////////////+//9/////f///v///////////v///////3/////"
	.base64	"f/////////7////////f////////7///f///////v//////9/////////v//////3////////7//////7///////9/////////////f/+//////7/f///////////////v///////3////////////9/////3/+//////+/////////////////f/f////////7////v///////3//+////////////7///////9///////3///////++////////////////////3////9//7///////////////9///////9/v/////////////+////3///f////+////////"
	.base64	"//v/////v/3///////////////7/////////9/////////v/f///////v///////////////f///////3//////////f////7///7///9//////////////9+////////P///////////////r////////////////////9///////e////////7///////////////f/////////3/////v///////3////3////////+/7///////9/////////f/////+//7///////////////+//3///////7/////////////////3/////9//+////////////+//////"
	.base64	"//f///9///////////v//////93////////v//////7///////////3////////+f///////v///////v///////////////3///////////9///7/////v/9///////////////+///////ff///////////////v/f////////7/////////9///////+9/////////v/////////////f/7/////////////v///////3//////f////////7///////9///////////////+/3//////////////////33///////6///////////////////f///9////7/"
	.base64	"/////////+////+///f///////////////v///////33////////+/////7///////////////////9/f///////v////////9/////////v////3/////////////3/7//////+9///////////////u////////f///////////////v//9/////////v///////9///////+/////////f//////////////f///f////////7//v///////3///////9///////7/v/////9/////////7/////+/////////////////////3f///8="
	.align 32
	.type	_ZN12_GLOBAL__N_1L15preSieveTable13E, @object
	.size	_ZN12_GLOBAL__N_1L15preSieveTable13E, 8881
_ZN12_GLOBAL__N_1L15preSieveTable13E:
	.base64	"///f9/////////////////////3/////v///////+/////+//////v///////33///////f/////////7///7////9/////////////////+f////9///////////////////////fv////////3///7/////7//////////////f/+/////9//////////////u/////////f////////////7////v3///////3//////////////9//9///////////v/////v///////////+/9///////f3/////////////+///////////7///////////v/////f//7/"
	.base64	"///////9//////////3//////+//////+//f//+//////////////3////////f/////////////7//////7////////9//////+/////9//////////////v////////f///////////v/7/////73/////////////f///7///9////9/////////v////////f/////////////7/////3/////////v////////3///9//////////////v/////v/+///////////9////////2/////////f///+/////////////v////////3v/////f//////////9/"
	.base64	"//////////3/////////////+///+/+///////f//////3////////f//////////7//7/////////////////7////+///9/9///////////////+///////f/f///////////7/////z//////////////f///////9//////7///////v9/////////////////////7/////n////////////////////v/9//////3///////v/////v///7////////99////////3////////f////+///////////////////////vv////f///3////////////////"
	.base64	"//3///////+/////+/////+////////+/////3///f////f////////////v7///////3//////////////+//9//9///////////////////////f//+/////////f7/////7//////////////f////7//9//////////////v//7////////9//////////7/////3+/////////f///////////9/////3////////v/////v/////////////97///////39////////////+//////////////v////////v/////f/////v////////3///////3/////"
	.base64	"////7///+////9+//////////////3//f/////f/////////////7/////////v////////3///+/////9////////////////+//////f/////////////6/////7///f//////////f//////v9///////3//////v//////////9///////////7/////3///////////+/////////f9//////////////v/////v////7////////9////////3//7////////9/+///////////////+///////v/f///f/////////////3////////3/////////////"
	.base64	"+/////+7////////9////3////////f/////////////r////////////////////v/+/////93/////////////////7////f///9/////////7/////7//f///////////f///////9/////////v////v///3//////////////////7/////3/+////////////////////8/////////f////v/////v//////v//////9/3//////3//////////9//+///////////////////////v//+//f//////f///////////////3//////////7//+/////+/"
	.base64	"//////////7//3/////9//f/////////////7+/////////f///////////+/////1///////////////////////f/////7///////79////7//////////////f///////t//////////////v/////v////////3///////7/////3///7////////9/////////9////////f/////v/////v/////////////9///v////3///3/////////+////////////////+//////v/////f///////+/////////f////3////////////v+/////+/3///////"
	.base64	"/////3////9///f/////////////7///////////+/////////f+/////9///////////////////7///f/////////////7//7//7/////9////////f///////9+/////////f///v/////////////3////////7/////3//////////////7///////99/////////////v/////v///////v/////9////////3/////v///////+3/////////////////7////v///9/f////////////////f/////3/////////////+/////+///v////////3/3//"
	.base64	"//////f/////////////7/+////////////////////+/////9///f/////////////////v/f//////3//////7/////7////9/////////f///////9///////////+//v//////f///////////////7/////3////7/////////////////9//7////////9//v/////v////////+////9////f///3/////////////2///////////////////////v/////b////////9/////////////3/////////////u/////+//////////////n////////X/"
	.base64	"////////////7///7////////9/////////+/////9//f////////////////////f////////v////7///3/7//////////////f///////9/+////////////v///////+/////////f////7/////3//////v////////3//////9//////////9///v/////v/////////////9/////+//3//////f//////+///////////////////7///v/////f//////////7////////9//3/////////////++////+////f/////////3///////3f/////////"
	.base64	"////7//////////////7///////+9////9//////////////////////vf/////////////7/////r////////3/////f///////9///7////////9/v////////////////f/////7/////3/////////////////v////9///3//////////v/////v/////////+///9////////3///////+/////+///f/////////////////v/v/////f3/////////////////9///3/////////////+/////+/////+////////3f///////f/////////////7///"
	.base64	"/7/////////////////+//7//9/////9/////////////////e/////////f///7/////7///////3//////f///////9//////////////r////////9/////////////7/////3///////v//////////////9/////v////////n/////v///////////7/9//////9/3/////////////+//f////////////////////v/////f//v////////3//////////3/////////////+/+///+//////////////3/+//////f//f//////////7//////v////"
	.base64	"////3//////+/////9////9//////////////////f//////////+//7/////7f/////////////f///////9////7/////////v//////////7////////9//7/////3////////+/////////f///9/////////////3v/////v/////////////9////////z////////9////+//////////////////////vv/////f/////////////v////////3/////////////+///7/+//////9///////3////////f/f///////////7/////////////////v/"
	.base64	"///+///3/9///////////////////////f+////////////7/////7/+/////////f//f///////9//////v///////v3/////////////////9///7/////3///////////////////+//9//////f///////v/////v////////////79////////3//////////7//+/////9/////////////////u/////f///f/////////////////33/////////////+/////+////////7/////3//9/////f/////////////7///////v//////////////+////"
	.base64	"/t////////3//////////////f//7////////9/7/////7//////////f///f///////9//////////////v//v////////3//////////7/////3/////////+////////////9///////+//////v//f//v/////////////9v///////33////////////+////9//////////////////v/////f////+/////////f///////3/////////////+////7+//////////////3////7///f////9////////7////////+/////////f///+/////9//////"
	.base64	"/3///////////////f/////////////7/////7//9///////////f///////9///////v//////v/////////////v////////z/////3///////////7////////9/9//////////////v/f///v/////////////9////////3//v////////3/+///////////////////////v+////f///////////////+//////3//f//////////+/////+v////////3////3////////f///9/////////7///////////////////+//+/////9f/////////////"
	.base64	"/////////f///7/////////7/////7////7////////9f///////9////////+/////v///f/////////////////37/////3//////////////////////5////////9/////v/////v/////////////9/v//////3/////////////u////////3//////////////v//7//f/////9////////////////3/f///////////+/////+///////////v//3/////3//f/////////////7/////////+////////////+/////9/+/////////f//////////"
	.base64	"/f/////v///////73////7////////////9/f///////9//////////////v////+/////////f///////7/////3////////////7/////////9//////////7///v////9v/////////////9//+/////3///f/////////+///////3///////////////v/////f///////7////////9/////3/////////////+/////+/v////////////3///////vf///////3/////7///////////7////////9/+/////9//////////f////////////f//////"
	.base64	"///////7//v//7/////3////////f///////9/////////+////v///////////////+//////7//f//3//////////////v///////93/////////////v///9/v/////////////9////////3////+////////+f//////////////////////v///7/f//////////////////7///3////9////////+/////+//+/////////f/3////////f//////3//////7//////////////////////6/////9//9////////////////////f//////v//////7"
	.base64	"/////7///////v//////f/3/////9///////////7//v/////9////////////////7/f///3//////////////////////9//v////////3//v/////v/////////////9///+////3/////////////+/+/////////f///////////v/////P////////3/////////////3///9/////////+/////+/////////////+3////////f/////////////7////////////7/////////+/////9////7////////9/////////f///////+/////7///f/7//"
	.base64	"////////////f3//////9//////////////v///////7////////9/////7/////3///////////////v//////9/////////////vv/////v/3///////////9/////7//3/////9///////+//////////f////////////v/////f//////////v////////3//3/////////////+/////+///+//////////3////////f+/////////f//7//////////////v///////+3////9////////////9//////////f/////////////7////+7////////f/"
	.base64	"////f///////9////////////7/v//////////////////7///7////93////////////////+/////9///f//////////v/////v3////////////9////////3///////7/////+//9////////////////////v/////fv////////////////////v3///////3/////+/////+/////7////////1////////f/////////f///7//////////////////////+//v//9/////3/////////////////f////////+////7/////7/////////+////f///"
	.base64	"/f//9//////////////v////////3/////////////7///9/3//////////////////////9////+/////////P/////v/////////////9//////7/3/////////////+////7////////9/////////v/////f/+/////////f//////////3//////3//////+/////+//////////////3/7//////f/9///////////7///////////////v//////+/////9///////v////////3//////f//////////7//7/////5//////////////f///f///9///"
	.base64	"///////////v//////////v////////3//7/////3/////////////////+////9//////////////v+////v////f////////9////////n////////3////+////////////9//////////v/////f////////////+/////////X/////////////+/////+//////7///////3////////f///7////////97////////////////+/////+///f/9///////////////3///////f/////////////7/////7/7////////9///f///////9///////////"
	.base64	"///vv////////////////////v7/////3/3/////////////////7//9/////9////////v/////v///f/////////9////////3//////////v//+/////3/////////////////v/////f//+///////////////////3+/////////f//+/////+////////v/////3//3/////f///////////9/7//////////////////////+////+9////////f//////////////f///////////7/7/////7////////////7/f//////99//////////////v/+//"
	.base64	"///////f//////////7/////33/////////////////////9///////7//////v/9///v/////////////9////////3v////////////+///////v////////3//////v/////f////7////////9////////3/////////f///+/////+//////////////3////v///f////3////////7/////////////////+////+/////9/////////+/////////f///f/////////////r/////7//3///////////f/////9/9//////////////v////////////"
	.base64	"+/////////b/////3////////////////////7/9//////////////v///7/v//////9//////9////////3/+/////////f/+///////////////3///////v/////f///////////////7//////3/9///////////+/////+/////////v////3////////f//////v//////7/3/////////////////7//+/////9//////////////////f////f/////////////7/////7////v////////3f///////9//////////////v//+/////////////////"
	.base64	"//7+////3////f/////////////////t////////3/////v/////v/////9///////9////////3////////////++////////f//////////////v/////f/////7////////////////3///7////////9+/////+//////////+///3/////f//f/////////////73/////////////////////+/////9/7////////9////////////f/////////////7v////7//////////////fv//////9/3////////////v////7////////9////////7/////"
	.base64	"3///f//////////////////9//////////v///v////3v/////////////9////////3//+//////////+/////////+/////////f///v/////f///////v////////3/////3///////////9/+/////+//////////////3//////+/f///////f/////7////////////////////7/+/////9////////////7////////9/f/////////////7/+///7/////f////////f///////93/////////////v///////////////7//////7/9///3///////"
	.base64	"///////////////9v/////////////v/////vv////////3///9////////3////7////////8//////////////////f////v/////f//////////////////v///3////3////////+/////+///////////+//3////////f////////+////7////f/////////////////u/////9//3/////////////////9//f/////////////7/////7//////+///////f/f/////9//////////////v/////7////////////////7///7/3//////9////////"
	.base64	"///////9/+/////////f//v/////v////////3////9////////3/////////////+/7////////9////////////v/////f////////v/////////////3//////v//////+/3///+/////////////73///////9f/////////////7///f//////////////////+/////9////v////////3/////////f/////////////7//+//7//////////////f//+////9////f/////////v///////v////////3/////7/////3/////9////////////////9"
	.base64	"////////////+/v/////v/f///////////9////////3/////7///////+////////////7////////9/v/////f/////////+/////////f//3/////////////+3////+//////////////3////////f7////////9///7//////////////////////+v////9///////////////v///////f3////////////7////77///////9//////f///////9///f//////////v//////////////////v///7////33//////////////////////9//+/////"
	.base64	"//////v/////v//+/////////f9////////3///////v/////+//3/////////////////9//v/////f////////////////////+/3///////f/////+/////+//////////////z////////f///////////7/7//////9///////////////+/+///9/////f/////////////////X/////////////7/////7/////////7////f///9///9//////////////v////////v/////////////7/////3v////////3////////////9////7////////9v/"
	.base64	"////v///////////f/9////////3/////////////+////v////////3/////////v/////f//////////+///////////3////////+////+////f+//////////////3/v//////f/3///////////7/////9////////////////+/////9//////+/////////f//////f/////////////7/////7//////////////f/////7/9//////9///////v/////////+/////////f//7/////3////////3/////////////9//////////////v7////v///"
	.base64	"9/////////9////////3////////v////+///////////////v///////v3////f////////////7////////93/////////////+///f/+//////////////3////////f///v////////37//////////////////////+//+//9/////////////////+/////f///f/////////7/////7/v////////3///f///////9/////9////////v////////////////////+/7//w=="
	.align 32
	.type	_ZN12_GLOBAL__N_1L15preSieveTable12E, @object
	.size	_ZN12_GLOBAL__N_1L15preSieveTable12E, 8611
_ZN12_GLOBAL__N_1L15preSieveTable12E:
	.base64	"///v7///////////////////+/////////v//7////////7/////v//////f///+/3//////////////99////////9///////////3/////7//3//////////////////v//////////f+//////+/+////////////3/////9////////7//////f//////////7/////////9/v///+/////////////f///////7f///////////v///////9v///////////9//////f/////////3////3///v/////////////////f/////v////+///////////////"
	.base64	"+/+//////////77///////7/////////3//f/////3//////////////9/////f///////////////3/////7//////9////////7/////v///////////+////////+//v/////////3/////9/v//////////+//f//////////////9/////9//9//+/////////////////3///7////////////v////////v///f///////8//////f//////////////3///////7/////////////f///7/v/////////v//////////+//////f/////7//f/////7/"
	.base64	"///////////f9////3//////////////9/////////3////////v//3/////7///////////////////+/v///////////+///+////+//////7/////3/////9/////3////////3f///////////////////f9/////+/////////////////////5////////7///v////////v///////////9////v/f//////////////3v//////////+/////////f/////v/9////////9/////////+//////////3/7////////7////////////f/////X//////"
	.base64	"/+//////9/////////////////////37////7////////////7////////v//v////////+////////e////////f///3/////9/////////9/////f////////////////////9//3//+/////v///////////////7////////////u////////v////////+//9//////f/7////////////3////3////////3///////f/////v//////f/////////////+////////////7/9//////7/7//////////f/////3////////////v/9///////////////"
	.base64	"v/////3////+7////////////////9////v///9///////+////////+///3////////3/////9//////////////ff//////+/////////////9/////+/////////7///////////7/////7//////v////v///v///////////9/f////f///f//////////3////////9////////////f/////v//////////3////////v+////////////7////////7/////+//////f/////3////+/////////9/7/////////////////3/3/////73//////////"
	.base64	"//////////P///////////+////////+///////9////3///7/9///////////////f///////////v////////9/////+//v//////////+///////7/////////9//v/////9//v///////////9/////3f//////////////3/////////////f///////e/////v////////////////////+//7/////////7///////77//////////v/f/////3/////////f////9///f/////////////////3/9///7/////////////////////v///3///////+v"
	.base64	"///////+////////////3/////9/+/////////////f///+///////////7////9/////+//////3////////3/////7////////////v/f//////v///////////9//////f//9////////7//3/////////////////////f////vv////////////////v///+//////+/////7////////7//9////////9f/////3/////////////39/////////////////////3/////7f///////+////////////v///////////+////7///+////////////37//"
	.base64	"//9//////v////////f////////f////////f//9/////+//////////9//////////7////////////v/////3//v/////v/////9//////f//////////////3+/////////////////+//f/////v//7/////////////////2////////3///7////////7///////f////f/////3//////////////9//9////////7/////////3/////7/////////////v///////v/////////v/+////////+////////////3////99///////9///////f/////"
	.base64	"///////3///////9/////+///////////////f/////7/+//////////v////////v/////////7/9//////f////////7/////3/////v///////////////f/f///v////f///////////////+///9////////7////////7///////////3f/////3/v////////////9///////////////+/////3/////7/////+///////////7///v///////////+/3//////+/3//////////3/////9///f///////////f////////////////9///9////7+//"
	.base64	"///////////////////7//////v/////v////////v//v////////9/+////f////////////9/3//////9//////////////f/////n////////////////////+////////f///7///+////7////////////f/////3/////7////////9////////7///////////v3/////7//////////f////////f/v///////////+/////9//+////////////3/////9///////3///////fv///////////////////9/////+//+/////////////////+7////"
	.base64	"//////7/v////////v//////3////9///3//f//////////////3//f//////////////////f/////v///9////////7///////+////////////7////////r////////////f////v3/////////+////9////////////9////////1/////7//////////////3//////v///////////+////////+/f///////+//3/////9///////////////f////7///////////////9/7///+///////v/////////////7///f////////P////////v//////"
	.base64	"////99//////f//////////////3//////3////////v/////f/////v////////////////+///+////////////7+///////7///7////////f/////3//3////////3//9/////////////////f///3/////7//////////////////9//v/////7/////+////////+////////////3/v///9/////////////v/f////////+///////////9/////8////////9////////////7///////3////v////////v///////////9///f//f////+//////"
	.base64	"///3///////////////////7/f/////v/////////7//////////+v///////////7/////f//7/////f//////f/////3//////9///////9/////////////////////3/////7//v//////////////////v/////////+/+////////+//////+/////3/////5///////////////f/3////////3/////////9/////+////f////////////////7///////////9v///////7v///////////9//////f/////////v////3////////////v///////"
	.base64	"/f/+///v/////////////9//////+/9//////////7////////73///////////f/////3///////////f//9////+////////////////3/////7//////7//////////////v//7////////+//v/////+///////////f3/////9/f/////////////f/////9//////////////9/////+////////3////////v///7////////////v////////v//+////////9//////f/+///////////73////////////////3////f///3/v////////////////"
	.base64	"//f/+////////////7////////7////9///////f7////3//////////////9/////////v///////////3/////r//////////+//////////v//////9////+///9////+////////////3//3//9///////////////f//////////f///////+/9/////+/////////////////////7////////////v////7///v///////v///9//////f//////f///////3f///////////////////9f/////v////////////////////+/3////////v/7//////"
	.base64	"//7////////////f////+3//////////////9/+///////////7///////3/////7///3////////3////////v///////////e////////+////////////3/////99////////7/////f////////////////////9//v//+//////////////v//////7///+////////v////////t////////9//9//////f//////////3///3/////////////////////f///f/v/////+//////////////+////////////7/7//////7//////////7/f/////3//"
	.base64	"/v//////////9//////f////////f/////3/////7///////9/////////////v///////////+///3////+///v////////3/////9/////////////+/f///////////////+////9/////+7/////////////////3//7/////3//////v////////v////f//////9//////f//////////////1////////7////////////f/////v//////////v/////////+///////v////7/////+//7////////////f/9///3////9/////////9//////////3"
	.base64	"//////////3/////7////////////f///////+v///////////+////////+///////7////3/////9//////7////////f//v/////////////////d/////+//f//////////////////79///////////v////////v////////3//9/////vf//////////////3////////////+////////f/////v//+///////////7/////+///////////37///////37////////////f/////3f/////////////9//////////////9//////3/7///7///////"
	.base64	"//////////////v///v///////+////////+v//////////+3/////9//////////9////f///9////////////////9///3/+/////////////////////7/////f//////v+///////v///////////9//////f//7///////////3/////7///////////v///f/////v///////f////////f///+////////////7//9/////7////////////f/////3////3////////v9/////////////////////3/////6/////////////////+///v///////7/"
	.base64	"//+////////+////3///////33////9///////////////f////////////////////9/////+/9////////7//////////7////////////v/////v//v///////////9//v///f//////+///////3/////////9////////9//f/////v///////////3////////+////////////7///////f7//////+/////f/////3//////////////9//7/////////////////73/////7////v////////////////vf////////f/+////////+////////9///"
	.base64	"3/////9///////////////f///3////////v///////9/////+//////////////+//////7//////////+/v////////v7//////////9//////X////////3/////3//////////////f//////f/////v///////////////9////+///7////////7////////7///////////vf/////3//////////v///9//////+//////////////3//9//7/////9///////////////v////3//////+////////+////////////3f////9//+////////////f/"
	.base64	"///////////////7///9/////+///////7///////////v/7////////////v//f/////v//f////////9//////f///9//////////3//////////////////3//f/////v////////////////////+///////+////7////////7///+////////f//7//3//////////////1////////3////////////3/////7/f///////////////////v////////9//+/////7//+////////////3/////9///////v///////f/////////v//////////8////"
	.base64	"/+///////////9////////97////////////v//////3/v///////////9//////f////////f/////3/+///////////////////f/////v///7////////////////+7///////////r////////7////////f///f////f3//////////////9///9/////////////////3/////7/////3////////v//////v///////////+////////++///////////3/////8///////////7///f/////////////3//////9/3///+////////////////f////7"
	.base64	"////////////v////////v/9////////79//////f//////////////3//////v//////////////f//v//v///////+////////////+////9///////79///////7////////////X/////3//////////////9////////f///////+////3/////7//////////////////7//v///////////+//7/////+/////v//////3/////9////f////////f/f/////////////////9//9/////+////////////////////37///////v////v////////v//"
	.base64	"/////////9//+///f/////////////+3//////////7//////////f/////v3////////3//////////+/////////f//7////////7////////////f///9/3//////7///////9/////////////////////n/////7///////////v/////////v+//////////+//////9/+//////9/////3/////9////////3//////f////////////////////9/f///+///+/////////////////7///////////7v////////v///////7///9//////fv//////"
	.base64	"///////3///f////////f////////f/////v////9///////////////+////////////73///////7v///////////f/////3//////////+///9/////////////+///////3///7/7///////////////3/////v//3////////+////////+//f/////////3/////9////////////9//f/////7//////////////9/////+////////v////////////7////v///////v//+/////v///////////9//////f/9////////////3///////3////////"
	.base64	"/////f/////v/////////f///////+//+////////////7////////7////7///////f/////3///7//////////9v/////////////////f//3/////b///////////////////9/v///////////+////////+//////3/////3//v//9///////////////f/////////+//////////9/////++///////////7////////7////////3///v////3///v///////////9////f/f//////////////3///////////9////////7f/////v////////////"
	.base64	"////////+/v//////////7//////v/7////////+///f/////3///////9//////9/9///////////////////33////7/////////////////////v//f///////++////////+////////////3/////97//////////////f//7///////////v/////9/////+/////f////////f//////7////////////t////////v///////////9//////f/3////////v///3/////////////////////f//+//v//////////////+/////+/////7//////7//"
	.base64	"//////7/3////////3/f/////3////////////f/9/////////////////////3////97///////7/////////////v///////////+///v////+////////////n/////9////+//////////f//////9////////9////9/////+/////////3///////////7////////////v////f///v///+///////9//////f//////////////z/////////////////7///f/////v/v/////////////////f+///////f////7////////7/////9//////f////"
	.base64	"/3//////////////9/3////////v//////////3/////7///////////+/////////v///////+///+///////7+////////////3///3/9//////3////////f///////////f////////9/////+/////////////9///////77///////////v////////v////////v//9//////f///////v//////3///+/////////////////d/////v//9/////////////////+//3/////////7////////7//////////f/f/////2//////////////9///////"
	.base64	"///////7//////3/////7////7///////////v////v///////////+f///////+f///////////3/////9/9/////////////f///////////////3////9///v/+/////////////////////7////+///////v////////v+//////////97/////f///////////3//3/////3///////////////f////fv////////////////////+//////9/////7//7/////7////////////f/////3////v/////////9///////v//////////+//3/////7///"
	.base64	"/////9////////9///v///////////+////3///+////////////3/////9//////f///////+f////////////////////9/////+/7/////////////////7/7/////////v//v////////v/////f/////9//f///f//////////////39////////////////////f/////v//3////////v////////+////////////7//////+/7////////////f//+//3////////7/////9///////////3////////33/////7/////////////f///////v/////"
	.base64	"//////+////////8////////7///3/////9///////////////f///v////////////////9v////+/////+///////////////7/9////////9/v////////v/////////3/9//////f//////////////3/////f///////+///////f/////v///////////////7////+////////////7////////7//v/////////f/////3/f////////f///9///////////////9/////3/////7/////////////////3///v////v//////+////////+////////"
	.base64	"////2/////9///////////+///f///////7////////////9////3+///////3/////////////7//////f/////v////////v///////////9/9////f///7//////////3//////////////////v//f/////v////////v//////////++////////////7///9////7///9////////f/////3/////3////////9////////////////////f3//w=="
	.align 32
	.type	_ZN12_GLOBAL__N_1L15preSieveTable11E, @object
	.size	_ZN12_GLOBAL__N_1L15preSieveTable11E, 8249
_ZN12_GLOBAL__N_1L15preSieveTable11E:
	.base64	"///73////////////////3/////////////d/////+/////////////5//////7/v////////7//////////f/////////f3////+//////////////v//9/////////////3//////v//////7//////f/f///+//////////+///////////////3////3//////v///////v///////+/f////////////9////9/7/////////f///3//////v///////+//v///////////////////9//////7/v///////9///////3/////////////f/////+///f//"
	.base64	"///////9//////7/+////////7///////////////////3f/////+///9/////////////9/////7///////3//////v/////////////f/+///+////3/////+////////////////////3///9//v////////////////7f///////v////9//////7///////f/////3////3/v//////////v//////v////////////9//////7//////////7//////3/f///////////f/////+////////////39//////7//////////7v///////+///////////f/"
	.base64	"////+/9///////////f///9/////////////3+/////v/////////////f/////+/////v////+//9/////////////////3//////v//////f//////////f///////+////9///7//7/////////////3//3///v//////9///v///////////////7///9//////7/////////////////3/+////////3//f/////+/////////////9//////79/////////7/////////7////////v/f/////+///////////f/////9////3////////3//////v///v"
	.base64	"/////////f/////+//////////+///7////////f///////3//////v///////////////3/f////////////9////v/7/////+///////3//////v////9/////v/////f/////////////9////+/7/////////////////3///////////v/f/////8/////////////9//////7//////////b//////////////////+/f/////+7////////////////9//3//////////1//////v////////////7f/////+//////////+////////////+///////3"
	.base64	"3/////v/////////////////f//////9/////9//////7//////7//////3/v////v//////////v///f//////////3////9//////7///////v/////////3/////////////f/////+7////////f///9//////7//////////7////////3///////////f/////+/v///////+///////9///////////9/3//////v//f//////////f/////+/+////////+////////////////////3/v////v//9//////////////f////////////9///f//7///"
	.base64	"//////////3/+////v///7//////v////////////3//////9///9//7////////////////73/////////////f/////+/////////+///9////3/7//////////7/////////////////9//f/////+//////////7//////9/v///////////3//////vf//////////3/f/////+//////////+v///////////////////3//////v///7////////f////f////////////9//////7/////3///////3//////v////v/////v/+/////////////////"
	.base64	"9/9////7//////f//////////3///////+/////f/////+/////////////9/////v7//////9///7////////////////////f/////+f////////////////9/+////////7//3//////v/////////3///f/////+9/////////+/////////7//////////3//////v////////////+////f///3////////9//////7/////////////39/////v//////////v//7////////v///////9//////7////f//////////3/3/////////////f///v/+//"
	.base64	"///////////9//////7///////7//7/////f//////////////f/////+/////////3///////9///////////v/3/////+v/////////////f////9+//////////e//////////////////+/3//////v/////////////////f////v///////9//////7/////////////3//////v///f//////v///////////+///////97/////7/////////////3///3//////9//////f/////+//////7//////9//////7//////////7/////+////////3///"
	.base64	"//f/////+/////////////////99////////////3//////r////////v////f/////+////////f/+////////3///////////3//////vv////////////////f////////////97/////7//f//////////3//////v//////////v/3/////////////////9/v////7//+//////////////3////9////////f//f//+/////////////9/+////7//////////7///////////////v////f//9//+/////////////////9//////////f//3//////v"
	.base64	"////////+////f///7/+//////////+//////3//////////9//3//////v/////////7///////f////////////9//////7//+////////3/3//////v//////////v//////////9////////9//////7///7////////v////3/////////////ff////+/////3///////9//////7////v/////7////////////////////f///7/+//////f//////////9/////////////3/////3v/////////////f////v+//////+///+///////////////9/"
	.base64	"///3//////P/////////////////f+///////////9//////7////////////v3//////t//////////v///////////////////9f/////7////////////+////3///7/////////f/////+///3/////////99/////7//////////7//7/////////////////f/////+//////+////////3/9/////////////3//////v///////9/////f/////+///////7//+/////v//////////////3////f/v////////3////////f//////////v/9//////"
	.base64	"7/////////////3//////v7////////fv///////////////////9//////7//3//////////////3////v///////+f/////+////////////99//////7///f//////7///////////+////////f/////+////////////////v9//////9//////3//////v/////////////f///f/+//////////+/////+////////7/////3//////v//////3//////////d////////////9//////7/////////////3//////v/////////+v///////3///////"
	.base64	"////9//////7///////////9/////3/////////////b/////+//v//////////9//////7/f////////7/3//////////////////fv////+/////////////////9///////7/////3//f///v/////////////f/////+//////3///+///////////////v////3//+///v///////////////9/f/////////f//9//////7////////+////3//////v//////////v////////v///////9//9//////7/////////////////3///f/////////f////"
	.base64	"/+//+////////7/9//////7//////////z//////////9/////////f/////+///7/////////////9/////////////3//+///v////3////////f/////+//////////+////9///////////////3///7//v/////v///////////f///////f////9/////37/////////////3////v/v//////////v/////////////////7/9//////b/////////////////3////////////3f/////+////////////v9//////6//////////7////////9/////"
	.base64	"//////f/////+////////////+////9/////////////3//////v/////v///////d/////+//////////+//////////////f/////3//////v/////+////////7//f////////////9///3//7///////9/////3//////v//////7///v///////////////////9//////6////////3////////3/////////////f/////+/9///////////9//////77////////v7//////////////////f/f/////+//3//////////////9////v////////3///"
	.base64	"///v/////////////f7////+///f//////+////////////////////3//3///v///////////////v/f/////+//////9//////7/////9///////3///f//v//////////v////+//////////////9//////7/////////v///////1/////////////f/////+///////////f/9//////7/////////+7///////7////////////f/////+3//////////9/////9/////////////z//////v/////////////f/////+///+//////+/3///////////"
	.base64	"///////3//////v////9////////////f//////7/////9//v///7/////////////3/f////v/////3////v//////////////v////9//////7/////////////////37////////f///f/////+/////////////9//////z//////////7////////v///////+///f/////+/////////9///////9///f/////////3//////v/+///////////f/////+//////////+//v///////9/////////3//////v//////////////f//f////////////9//"
	.base64	"+///7////7////////3//////v///3//////v///9///////////////9///7//7/////////////////3/////////+///f////3+/////////////9//////7////////9/7/////////////////7//f/////u/////////////////9/f//////////33//////v///////////v/f/////+//////////+///////////7////////X//////v/////////////////f/////3//////9//////7/////v///////2//////v//////////v/9/////////"
	.base64	"//f/////9//////7/////+///////////3/////////////f/////u///////9/////9//////7//////////7///////f////////////f/////+////////7////////9//////////3//3//////v9////////////f/////+7/////////+////////////////////2//////v/3///////////////f////////////9/9////7/////////////37/////v//v///////v///////////f///////9//3///7///////////////v/3/////////////f"
	.base64	"/////+////////7////9///f//7//////////7////////////////3///f/////+/////////v///////8/////////////3/////9v//////////f//f/////+/////////++////////////////////3//////v//v///////9//////f////////////9//////7////f////////3//////v//+///////v7//////////////////93/////7////9////////////3//////7//////f/////+/////////////9///+//7/////3////7//////////"
	.base64	"//////////f////9+/////////////////97////////v///3//////v////////f////f/////2//////////+////////v///////////3//////v///////////7/////f//f/////////9//////7/////////////3//////v//////////v/v///////+/////////9//////7//9///////////f//3/////////////f/+///+/////////////9//////7//////v///7///9////////////////f/////+////////f////////9/////////+///"
	.base64	"3////7/v/////////////f///3/+////////9/+/////////////////7//3//////v/////////////////f//+////////39//////7/////////////3//////v/9////////v//////////7////////t//////7////////////f////3/////3///////f/////+/////v///////9//////7//////////7////7////////f//////f/////+/////////////////1/////////////3/////vv//////+//////f/////+//////9///+///////f/"
	.base64	"///////////3/////+v/////////////////f////////////t//////79////////////3//////v//////////vf//////////////////8//////7/7///////////////3///3/////////f9////+/////////////97/////7//////////7/////////////+//////f/3///+/////////////////9////////9////3//////v///////7/////f//v//+//////////+/////f//////////3///3//////v////////v////////f///////////"
	.base64	"/9//////7/7////////f//3//////v//////////v/////////3/////////9//////7//v///////+//////3////////////9f/////+////f////////9//////7//+///////7////////////////////f//v//+////9////////////9/////////////3////f/v/////////////f//+//+/////7////+//////////////3/////3////9/v/////////////////b////////////9//////7//////////+//3/////3v//////////v///////"
	.base64	"///////////99//////7///////////7/////3//v//////////f/////+//f//////////1//////7//////////7/v//////////////////f/////+/////7////////f//9/////////////3//////v//////3//////f/////+//////v///+///+////////////////3//9///v///////f/////////f////////+///9//////7/////////////3//////v///////9//v///////////////////9//////7/f///////////////3//+///////"
	.base64	"/7/f/////+///////////3/9//////7/9////////7//////////7/////////f/////+//////////////+//9/////3///////3//////v/////////////f/9///+//////////+////7////////v//////3//////v/////f//////////3f////////////9/////v7/////////////3//////v////////7/v//////f////////////9//////7//////////3//////3////////////vf/////++////////////9//////5//////////7f/////"
	.base64	"/////////////+f/////+/////////////////9//////v//////39/////v/////////////f/////+/////f////+/////////////+//////3/7////v//////////////3//f///////9////9//////7///////7/////3//////v//////////v//////+////////3///9//////7/////////////////3/9///////////f/////+/7////////v//9//////7/////////f7/////////3//////////f/////+//v//////////////9/////////"
	.base64	"////3/7////v///f/////////f/////+//////////+///3////////////////3//v///v///+/////////////f/////9//////9////f/7/////////////3//+///v//////////v////////////////v//9////9/7/////////////////3///////////f/f/////+//////////+//9/////77//////////7///////3//////////9/f/////+///////////7/////9/////////////3//////v///+////////3f/////+//////////+/////"
	.base64	"///////9///////3//////v////7////////v///f////////////9//f///7//////3//////3//////v/////v////v///////////////////9/////77///////f/////////3/////////////f/////+3////////////9//////r///////+//7////////////////9///f/////+/f///////////////9//+//////////3//////v/////////////P/////+/9////////+////////////////////3/f////v/////////////+///f////7//"
	.base64	"/////9//////7////3////////3/9////v//////////v///7///////////////9//////7///////+////////33/////////////f/////+/////////9///9//////7////////7/7//////v/////////////f/////e//////////3//////9////////////v3//////v/////////////f/////+//7///////+f///////////////////3//////v///3/////////////f/////v//////9+/////7/////////////1//////v////f/////v///"
	.base64	"/////////+//////9//////7/////////////////n///////9/////f/////+/////////////9/////f7//////////7//////+////////7////f/////+////////3////////9/9///////////3//////v7////////////f/////+//////////++////////3//////////3//////v////////////9////f////////////9/7////7///v/////////3//////v//f///////v//3////////////////9//v///7/////////////////3//////"
	.base64	"//7////f///f/+/////////////9//////7///////3//7////////////////v///f///+/+/////////////////9///////////f/3//////v/////////+///f/////+//////////+//////////v///////9/3//////v/////////////////f////f///////9//////7///+////////73//////v//////////v3//////////9///////9//////7////7////////////3/////////////f///+/+//////3//////9//////7//////////7//"
	.base64	"///9//////////////f////7+///////v/////////9/////////f///3//////n/////////////f/////u//////////+///////////////////73//8="
	.align 32
	.type	_ZN12_GLOBAL__N_1L15preSieveTable10E, @object
	.size	_ZN12_GLOBAL__N_1L15preSieveTable10E, 9017
_ZN12_GLOBAL__N_1L15preSieveTable10E:
	.base64	"///9//7///////////////f//////////3/////v3/////////////7///+///f/////////e//////////////////v//+///3////////7////////9///////////f/3////f/////////////v///7/////////f///7///////+/////////+///////f//////////////7//3//////////9//////9/3/////////3/+////v/////////////v/v///////////+///7//////9///////////9//////f//////////3//////3///////3/////7/"
	.base64	"//+//v//////////+//////////////////v/+////3/////////////////9/////////9/f//////f/////////////r///7////////v////7/////////////////e///////f/////////////////3/////9////9//////97////////////+////v/////////////vv////////////////7/////f9////////f/////////f//////////3+/////3//////7//////7///+///////////3/+//////////////////v//////3////f////////"
	.base64	"///+9///////////f//////f////////////7v///7/////////////7///3/////////3///+///////f//////////v//////3////+/////9//////9/////////9///+////v/////////////v/////////3///////7////v/9//////////////////f//////////2//////3/////////////7/9/+///////9/////+////////////////7/v//////3///v/////////////9////////f//f//////f/////////////v///7///9/////////7"
	.base64	"//7//////////////+///////f/////////v///////3//////////9///f//9//////f//////+////v/////////+///v////////7////////7//////9//////3///////////f//////////3//////3//f//////////7+//+/////////////+///////////////7//v//////3////////////3////9////3//////f//////f////////v////v///7//+//////////7///////////9/////+///////f/////////////////33/////////9/"
	.base64	"/v///9/////////////+////v////////+////v/////////////////5//////9//9///////////////f//////7///3//////3/v///////////7///+//////f//////+//////////////////v/////93///////////7/////9///////////f//////f///////v/////v///7////////////f7////////f////////+///////f////+////////////z//////////9//////9////3////////+////v/////////////v////f///////////+"
	.base64	"7//////9//////////////////f/////7////3//////3//////////3//7///+//3//////////+///////////v//////v////+/3/////////////////9//9////////f//////f/////////////v//37///////////v/7/////////////////+///////f///+/////////////3////////9/9//////99////////////+////v////7////////v///v/////////////7//////9/f////////////////f//////////3///9//3/////////7/"
	.base64	"//7///+/////////////+//////////v///////v//////3///////f/////////d///////////f//////f//+//////////v/7/7/////////////7//////3//////////+///////f/////////////f///3///////+//9//////9/////////////+////v///7/////////v////////////3////7////3/9//////////////////f/v////////3//+///3/////////////7///+9////////////+//////////////////v3/////3//////v//"
	.base64	"////////9///////////f//////f/+///////////v///7//////9//////7//9//////////////+///////b////////////v////3//////////9//////d/////////////+////v////////////9v///////////7/////7//////9//////////////////fv/////////3//////3/////f///////7/f/+/////////////+/////+////////////r//////3///////////////3/9///////////f//////f///////////f/v///7/////+////"
	.base64	"///7/////////////////+//////7f/////////////////3///3//////9//3///9/////////////+////v///////////+/v/////////////////7//9///9//////////////////f/////////33//////3////v////////7///+/////////////+////+/////////////v//////3/9/////////9/////9///////////f////7/f//////////v//v///7/////////////7/f///////////////+///////f///////9/////////3//7/////"
	.base64	"//9//////9/////////////+///vv/////////////v///////f/////////b//////9//////////////+///f////////7/3//////3/////////////z///+/////////////+//////////////f///v//////3+////////////////9///////////f///7//f/////////////v///7/3/////////3/7/////////////////+//v////f//////+//////////3//////////99/////9/////////////+////v///////3/////v//////v//////"
	.base64	"////7//////9/////////////+////f//////////3//////1/////////9///7///+/////////////+7////////////v////v//////3//////////f//////9///////////f//////f/////9///////v///77////////////7/////////////////+/v/////f////////////////f3////////f/9//////9////////////++////v//////7//////v///////////////3/7//////9//////////////////f////f/////3/////+3///////"
	.base64	"//////7///+/////////////6//////////////////v///3//3//////3//////////9///////////P//////f////+////////v///7/////////9///7/////////////////+///////f//3////////////v/3//////////9//////9///////////+/+////v/////////////v/9/////////9/////7//////9/////////7////////f///v//////3//////3////////f////7///+/////////////+////////9/////////v//7///3/////"
	.base64	"////////////9//////////vf//////f/////////////vf//7//////f//////7//////////////+//+///////f/7///////////////3//////3///9//////9/////////////+////v//f//////////v+////////////////7//////9////////7/////////f//////////3/3////3////3////////7///+/////////v///+///////+//////////v//////3////9////////////9///////////f//////f3////////////v///7//////"
	.base64	"///////7/////////////+///+///////f//////////9//////3//9///////9//////9///////7/////+////v/v///////////v//////////f//////7//////9/////////////////9f//////////37/////3/////////////7///+////////v////+/////////////////fv//////3/f///////////////9/////+/////f//////b/////////////v///7////3////////7/////////////////+/////f/f/////////+///////3////"
	.base64	"//////9//////9//////7//////+////v//////////3//v//////3//////////7//////9////v///////////+/f//////////3//////3//9//////////7///+/////////////+///3////////////v/v//////3/////////////////9////+//////f//////f////////9////v///79////////////7/////////7///////+////v//f/////////////////3/f////////9//////9/////////////+/9//v/////////7///v/////////"
	.base64	"////////7//////9///v//////////////f///////f//3//////X/////////////7///+///+/////////+//7///////////////v//////3/////////////////9///////////f//f///f///////+/////v///7/////////////7////////7////////+///////f/////3/////////3/3//////////9//////9//v//////////++///v/////////////v////9////////////7//////9////////////3/////f//////v///3//////3///"
	.base64	"//////////7///+//+//////////+///////////9//////v//9///3/////////////////97//////////f/v////f/////////////v///b/////////////7/////////////////8///////f////7////////////3//////////9//////9/v///////////+////v/////f///////v/f///////////////7/////+9///////////7//////f//////////3////3/3/////////////7///+////////////f+//////////+///////v//////3/"
	.base64	"////////////////5///////////f//////f///3/////////n///7/////////////7////v///////////++///////f/////////////9///3//////////9//////9//////////3//+////v////v////////v/////////////////7////+/9//////////////////f/9////////39/////3/////////////7//7+///////////v/+//////////////////v/f////3/////////////////9////////9//f//////f//7//////////v///7//"
	.base64	"///////////7///v/////////////+///////ff/////////f//////3//////////9///+//9/////////7///+////v/////////////n/////////////////7//////9///////f//////////f+/////////3//////3/////////////7/7/+/////////////+//////3/////////3/v//////3/////////////v///9///////+///f//////f///////////9/v///7/////////////7////////////3////+///////P/////////////////3"
	.base64	"//////////9//+///9/////////////+////t/////////9///v/////////////////77/////9//////v///////////f//////////X//////3/////////////7///+//////9//////+/////7////////////v//////3////////////v////9///////////f/////ff////////f////v///7////////////+7///////////7/////+///////f////////3////////3//////////9//////9/////f///////+///+v/////////////v/////"
	.base64	"////////////7//////9///////////////3//f//////3///3//////3///////////v/7///+/////+///////+//////////////9///v//////3/////////////////9///3///////f////v/f/////////////v///7///////////+/7/////////////////+//9////f////9////////////3/////////79//////9////v////////+////v////////f////v/////////////////7//////9/9////////////7///f//////////3//////"
	.base64	"3//////////v//7///+/////////////+/f/////////f//////v//////3///////+/////////9//7////////f//////f//////3//////v///7/////////////7///////f/////////+/+/////f/////////////////3////////7/9//////9/////////////2////v////3////////v/////////////v///7//////9+/////////////////f////9/////3//////3/////////////7///+/3///////////+v/////////////////v////"
	.base64	"//3//////+//////////9///////////d//////f//9//////////v///7///////7/////7//////v//////////+///////f///f/////////////3//////////9//////9////////////7+////v/////////////v////////////v////7//////9//////////f///////f/f////////3//////3/////+///////7///+7////////////+/////////3////////v//////3////////////////f9//////////+f//////f/////////////v//"
	.base64	"/7//////7//////7///////////////3/+///////X/////////////////3////v/////9/////+9/////////////+////v//9//////////v/////////////////7///3//9/////////v////////f//////////3//////3////+////////7///+/////////9///+/////9////////////v//////3//7////////////v/9///////////f//////f/f///////////v///7/////////////7/9////////////7//+///////f//////////////"
	.base64	"///3///v//////9//////9////////f////+////P/////////////v///////+/////////7//7///9//////////////////X//////////3//////3/////////////7f//+////////+////+//////////////////v//////3/7///////////////9//////3////f////3/f/////////////v///7//v//////////7+////////////////+/////9/f/////////////////3//////////9/3////9///////v/////+////v/////////////v/"
	.base64	"/////+//////////7//////9////9/////////9///f//////////3//////37////////////r///+/////////////+////f/////////////v//////3//////////9//////9/////7/////f//////f/////////////v///7/v///////////7//////////f//////+//f////f////////////////+3//////////97/////9/////////////+//3/v/////////////v////////////////f7//////9///+//////////////f//////////3//"
	.base64	"////z/////////////7///+////3////////+3/////////////////v////v/3/////////+///////9///////////f//9///f/////////////v///7//////////3//7/////////v///////+///////f///////////////+/3//////////9//////9//9/////////9+////v/////////////v//7////////////v/7//////9/////////////f////f//////////3//////3////////9////7///+///7/////////+//////////////////v"
	.base64	"///v//3/////////////////9/f/////////f//////f/////////////v+//7/////////7///7/////////////////+3//////f/////////////////3///////f//9//////9/+///////////+////v/////////////v/7///////////////7//////1/////////3////////f//////////3//v///3///////+/////7///+////////////9+//////////////////v//////3/////3///////////9v//////////f//////f////////////"
	.base64	"/u///7/////////////7////9/////////9//+///////f///////////7/////3//////v///9//////9///////////f/+////v/////////////v//////////9//////7/////79//////////////////f//////////3/v////3/////////////7///e/////////f///+/////////////////+v//////3////7////////////9/////////3/f//////f/////////////v///7/////f///////7///+/////////////+///////f//////////"
	.base64	"7//////3//////////9////3/9///////3/////+////v///////////v/v/////////+///////7//////9///////9//////////f//////////3//////3///3/////////7//v+/////////////+////////////////+/v//////3/////////////9///9/////9/////f//////f/////////7///v///7////v////////7/////////////f///+///////f/////////////////3/9////////9///7//9/////////////+////v//////////v"
	.base64	"//v/////////////////7/f////9////f/////////////f///////+//3//////3//7//////////7///+///////3/////+//////////////////v//////3f///////////+////9///////////f//////f////////7////v///7/////////////z/////////3///////+///////f//////v//////////3+/////////9//////9/////9///////+////v/////////////v/////3///////////7v/////9//////////////////f//////+//"
	.base64	"/3//////3///////////9/7///+///9/////////+////////////7/////v//////n/////////////////9////f//////f//////f/////////////v///5////////////77/////////////////+///////f/////v///////////3//////////d//////9//f//////////+////v/////+///////v////7////////////7//////9//3///////////////f//////////3/////f3//////////+//7///+/////////////+///////////7///"
	.base64	"///v//////3////////3////////93//////////f//////f////v////////v//+7/////////////7///////9/////////+///////f//////////////3//3/////////v9//////9/////////////+////v////+////////v/////////////9///7/////99//////////////////f//7///////3////v/3/////////////7///+//f//////////+//////////////////v/9////3///////7/////////9///////////f//////f///v////"
	.base64	"/////v///7////////f////7////f////////////+///////f+////////////7///3//////////9//////93////////////+////v/////////////vf///////////+////7//////9//////////////////f/7////////3//////3//////3//////7//3+/////////////+///////v//////////v+/////3////////////////99///////////f//////f////////////3v///7///////v/////7/////////////////+///////e//////"
	.base64	"///////////3////9/////9///9//9/////////////+////v7////////////v/////////////////7////f/9//////////////////f//////////1//////3/////7///////7///+/////////////+//////v///////////v//////3///f/////////f///9///////////f/////+f///////////7/v///7/////////////7//3//////////////+///////f/////////f///////3///+//////9//////9/////////////+////r///////"
	.base64	"//////v////////3////////73/////9////////////////v/f/////////+3//////3/////////////79//+/////////////+///////////////3//v//8="
	.align 32
	.type	_ZN12_GLOBAL__N_1L14preSieveTable9E, @object
	.size	_ZN12_GLOBAL__N_1L14preSieveTable9E, 8777
_ZN12_GLOBAL__N_1L14preSieveTable9E:
	.base64	"///+//3/////////////7///////////9////3//9////////7//////+/////9//////f/////f/////////9///////v/////+/////////6////////////f///9///////v///+///////v///////////3/////////7//////f/////f7////////////////v///////////3///3f///////////v//////7/3/////////9/9//////////////3//////+//7/////////v///7///////////9////3//+////////7//////+////////////f//"
	.base64	"///v/////////9/9/////v///////////////+////////////f///9///////////+/////f/v/////////3/3////////////////f/////v7///////+////////v///////////3///7f///////////v//////7///////////9/+////////////3/3//////+////////////////7///////9///9////3///////////79/////+//////f/////f///////////////9/+/////v///7///////////+////////////P///9///////////+/////"
	.base64	"//v/////////7/3//////////f/////f//////7////////////////v///3///////3////f////////3//v//////7/9/////////9//////////////7/3//////+v///////////////7///////+///9////3///////////7//////+//////v/////f/////9/////////9///////v///////////////+f///////////f///9/////f/////+/////3/v///////////3//////////v/////f//+///7////////////////v///7///////3////"
	.base64	"f///////////v//////7/+/////////9//3/////////////3//////+////////////9///7///////////9////39//////////7/f////+////////////f/////+/////////5///////v///////////////+v///////////f///9///////////+/////7/v//////////f3////////////////f//////7////////3///////v///////////3/3//f////////9//v//////7///////////9//7/////////v///3//////+////////////+///"
	.base64	"7///////////9////3///////////7/v////+//////9/////f///////////////9///////v////f//////////+//////////f/f///9/////3/////+///////v//////////v3///////+////////f//////7////////7///////v///////////3////f////////+//v//////7//3////////9////////////////3//////+9///////////////7/////9/////9////3/f/////////7//////+//////+/////f///7///////////9//////"
	.base64	"/v////v//////////+////////////f///9/////7/////+//////fv///////////3////////////////f///3//7////////////////v/3/////////3/9//f///////////v//////7//7////////9v///////////////3//////++///////////////7///////////9////3/v/////////7/9////+////////////f///////////////9f//////v//////////////f+//////////3/f///9///////////+//////vv///////+///3/////"
	.base64	"///////////f///7//7////////////////v///////////3/+//f/////////3/v//////7///////////9////////////9///3//////+//////////9/////7//////f////9////3///////////7/+////+////7///////f///////////////9v//////v///////////////+//////////7/f///9//////f////+///////v///////////3////////3///////f//////7//////3/////////v/9/////////3////f/////////7/v//////7"
	.base64	"v//////////9////////////+///3//////+////////////////7//////v////9////3/9/////////7//////+////////////f////f//////////9///////v//f///////////3+////////////f///9//////v////+///+///v///////////3////////7///////f//////7////////////////v/+/////////3//3/f///////////v//////7///////////99///////////////3/////9+///////////f////7///////////9////3/+"
	.base64	"/////////7//////+////////////f////v//////////9///////v//////////////7+///////////ff///9///////////+///////v////////3//3////////////////f/3////7//////9/////////v///////////3//7/f///////v///v//////7///////////9+///////////////3//////+///////////v////7//////9////9////3///////////7//////+/////f//////f//////////////f9///////v//3////////////+//"
	.base64	"/////////vf///9///+///////+///////v////////7//3////////////////f//////7//////+/////////v//3////////3////f///////////v//////79//////////9//////////9/////3//////e////////////////7//////+////9////z///////////7//////+/////v//////f///////////////9///////v//7////////////e////////////f///9///////////+////3//v///////////3//////3/////////f/9////7/"
	.base64	"///////////////v//7////////3v///f///////////v//////7+//////////9////////////////3//////u///////////9////7///////////9////3///////////7f/////+////////////f//f///////////39///////v///////////////u////////+///f///9///////////+////7//v///////////3////////////////f/+////7///////3////////v///////////3////f///////9///v//////7//////////99////////"
	.base64	"///f////3//////+///////////+////7////7//////9////3///////////7v/////+////////////f//////////////79///////v///f///////////+////////////f///9////3//////+///////v//////3////3//////9/////////f//////7///////7////////vv//////////3////f///////+///v//////7///////////9///////////v////3//////8////////////////7///////////9////3f//////////7//////+///"
	.base64	"f////////f//3////////////9///////v///v////////+//+////////////f///9////7//////+///////v///////////3//////+/////////f//3///7////////////////v///////////39///f///////////v/////97///////////d////////////////3//////+/////////7//////7///////////9////3v//////////7//////+////////////f//7////////////d///////v///////////////+/////////3//f///9/////"
	.base64	"//////+//3////v//////9////3////////////////f//7///7/////v//////////v///////////3+///f///////////v//////7///////////t///////////9////3//////+////////////////7/////f/////9////3//////////f7//////+///3////////f///////////////t///////v+//////////////+/////////7//f///9///////////+///////v//////+////3///////3////////f//////7////////////////v9///"
	.base64	"///////3////f/////9/////v//////b///////////9///////////+////3////7/+////////////////7/////v/////9////3///////////7//////+///7////////f///f///////////9///////v/////////////3/+////////////f///9//3////////+//9////v///////////3///////7////////fv/////7////////////////v+//////////3////f///////////v//////r///////////9////////////////3//////+////"
	.base64	"//////f/////7///////////9///f3//////////37//////+////////////f///v////////+//9///////v/////////////7/+////////////f///9///////////+//+////v///////3///3////////////////f//////7/////9//////////v//////////93////f//////f////v//////7///////////8/////////7//////3//////+//////////v/////7///////////9////3//////////77//////+////f///////f//////////"
	.base64	"/////9///////v/3/////////////+///////3////f///9//9////////+///////v///////7///3/////v//////////f//////7/////+//////////v///////////3////f//////v////v//////5///////////9////////////////3/////f+////////////////7///f///////9///33///////////7//////+////v///////f+//////////////9///////v/7/////////////+////////////f///9//+////////+///3///v/////"
	.base64	"//////3////////////////f9/////7///////////////9v///////////X////f///////////v//////6/////////7/9////////////////3/////v+////////////////7///////////9///73///////////b//////+////////////f/////////////3/9///////v///////////3///+///////9////f///9///////////+///7///v/////v/////3////////////////f+/////7////////////////v///////////n////f//////9"
	.base64	"////v//////7///////////9//////////f/////3//////+////////f///////7///3///////9////3///////////r//////+/+//////////f/////////////7/9///////v///////////////+///////+////f///9///3///////+///////v///////////3/////9//////////f//////7///9////////////P///////////3////f//////+////v////7/7///////////9//////////v/////3//////+////////////////7///7///"
	.base64	"////9////X///////////7//////+////////////f/3/////////////9///////n///////////9///+////////////f///9///7///////+/v/////v///////////3/////+//////////f//////7////////////////v///////////1////f///////////v//////7//////////f9////////////////3///f//+////////3///////7///////////9////n////////+//7//////+////////////f/7/////////////9///////v//////"
	.base64	"/////+///+////////3///f///9///////////+///////v/////9/////3///////////////9f//////7////f///////////v///////////2////f////7//////v//////7//////////v9////////////////3//////+////////7///////7////f//////9////3///////////7//////+//3/////////f///////////3///9///////t///////////////+////////7///f///9/v/////////+///////v/////+/////3/////////////"
	.base64	"///f//////7////v///////////t///////////3////f///////////v/////f7///////////9////////f///////3///3//+////////////////7////v//////9/+//3///////////7//////+//7/////////f///////////////9///////u////////////3//+////////////f///9///////////+/9/////v///////////3///9////////////f//////7////////////////u/////////7/3////f///////////v/////v7////////"
	.base64	"///9////////////////3///7//+/////////f//////7///////////9////3/////////3/7//////+////////////X///////////9///9///////v////////////7//+//////v/////f///9///////////+/+/////v///////////3////////////////P//////7////9///////////v///////////3////f/////f/////v//////7////////f//9////////3///////3//////+/////////v//////7/+/////////9////3/////////7"
	.base64	"/7//////+////////////f///////////+///9///////v3//////////////+////////////f///9/9/////////+///////v///9///////3////f///////////f//////7////+/////////7/v///////////3////f/////v/////v//////7///////////9////////7///////3////f/+////////////////7///////////9//3/3///////////7//////+3///////////d///////////////9///////v7/////////v////+//////////"
	.base64	"//f///9/+/////////+///////v///////////3////v///////////d//////7////////////////v//////////f3////f///////////v///f//7////////3//9////////////////3////v/+//////+/////////7///////////9//7/3///////////7//////+////////////e////////////3//9///////v///////////////+//////9/////f///9///////////8///////v////f//////3////////////////e//////7//7//////"
	.base64	"///////v//////////v3////f///////////v//////7////////7//9/////////f//////3//////+////////////////7//3////////9////3///////3///7//////+9///////////f////////////7//9//////vv///////////////+//////+/////f///9///////////+///////v////v//////3////9///////////f//////7///////////////fv///////////3////f///f///////v///3//7///////////9/////////v//////"
	.base64	"3/+////+////////////////7//7////////9////3///////////7//////++///////////f3//////////////9///////v//////////9////+////////////f///9///////////+f//////v///////////3////+/////////7/f//////7///////////////vv///////////3////f///////////v///7//7/////////f/9////////////////3//////+///////3////////7///////////93///3///////9///7//////+///////////"
	.base64	"/f7/////////v////9///////v//////////+////+////////////f///9///////////+v//////v////9//////3////////////////f//////7///f////////////v////////f//3////f///3///////v//////7/////////v/9//////+/////////3//////+///////7////////7///////////9////3///////+///7//////+/3//////////f///////////////9//////9v///////////////+////9///////f///9f//////////+/"
	.base64	"//////v////+//////3//7/////////////f//////7///v////////////v///////////3////f///7///////v////f/7///////////9////////////////3//3///+////////////////73//////////99///3///////////7//////+/7/////////vf///////////////9//////+v///////////////+////////////f///9v//////////+9//////v///////////3///////////////ff//////7/////////////f//v////////3//3"
	.base64	"////f///////////v////v/7//////+////9////////////////3//7///+////////////////7///////////9+///3////////3//7//////+////////////f//////////9////9///////v////////9//////+/////f//////f///9///////////++//////v//7////////3///////////////vf//////7////////////////v////////7//3////f////f//////v//////7///////////9///////3////////3//////+/////3//////"
	.base64	"////79//////////9////3////////7//7//////u////////////f//////////+////9///////v///////////////+/////v//////f///99//////////+///////v///////////3///f////////////f//////7/f///////////3//v///////////3////f////v//////v/+////7///////////9///////7////////3//////+////////////////7+//////////9/3//3///////////7//////+///////////9f///////////////9//"
	.base64	"//9//v/////////f/////+////////////f///9+/////////7+///////v///////////3///v////////////f//////7/////////////7//v/////////f/3////f///////////v//////7///////3///9////////////////33/////+/////9//////////7///////////9/7//3//////v////7//////+///////////+f///////////////9///////v/////////v/////+/////9//////f///9///////////+///////v///f///////3/"
	.base64	"////////////f//f//////7/3//////////////v/////////v/3////f/+/////////v//////7///////7///9////////////////3//////+/////+//////////7/3/////////9////3///////////7//////8////////////f////////9//////9/////f/v///////////////+/////+//////f//79///////////+///////v///v///////3////////////////f//////7/7////////////f/v///////////3////f///////////v//3"
	.base64	"///7///////////9/////3//////////39/////+////////////////7/7/////////t////3///////////7//////+////////////f///////////////9/////v/v/////////9/////+////////////f///9///////////e///////v///////////3/f///////////3//f//////7//////////////v/v//////+////3////f///////////v//7///7///////////9////////////////3+/////+//////3/////////7///////////9///"
	.base64	"/3//////9////7//////+/////////9//f/////////f/////9///////v/////////+/////+///7////////f///9///////////u///////v///////////3/////////////7//f//8="
	.align 32
	.type	_ZN12_GLOBAL__N_1L14preSieveTable8E, @object
	.size	_ZN12_GLOBAL__N_1L14preSieveTable8E, 8357
_ZN12_GLOBAL__N_1L14preSieveTable8E:
	.base64	"/3////f////////////+//////////3////7/////7////f////v/////////9/////+/////////7/9//9//////////////////v/v///////9///f+//////////3////7/////9////f//////////////+/////f///////////+/////7/////9////f////v/////////9////+//////////n///////////////v////3////7///////////3+//////////3////7/////+////f////v/9///////9///////////////z////9/////////////"
	.base64	"/////v/////////9///7+//////////3////7//////////f//////////////+///+/f/////////////////7//////v///f////v//f//////9////+//////////z///////////3///v////3//////////////f//+//////////3////7//////////f////v//v//////9////f//////////7////9//////////////////r/////////9////+//////////2////7//////9///f//////////////+////vf//////////f//////7/////////"
	.base64	"/f////t/////////9////+//////////3///////////+///v////3//9//////////////+//////////3////7////v/////f////v/////////9////7//////////73///9//////////////////u/////////9/9//+//////////3////7////3/////f//////////////+/////f//////////7//////7////3/////f////v/////////9////+////////+/3///////////////v////3///v///////////f/+//////////3////7////7///"
	.base64	"//f////v3////////9//////////////f7////9//////////////////v/////////9//v/+/////////f3////7//////////f//////////////+//7//f/////////////////7////+/////f////v9////////9////+/////////v3//////////f////v////3////////////9////+//////////3////7//////////f////v+////////9//9////////////7////9/////////////////vv/////////9////+/////////73////7/////3/"
	.base64	"///f//////////////+//+//f////////9////////7//////////f///3v/////////9////+//////////3//////////7////v////3/3///////////////+//////////3////7//+///////f////v/////////9///v///////////b////9/////////////////7v/////////93///+//////////3////7///f//////f//////////////+/////f/////////v///////7///f//////f////v/////////9////+///////7//3///////////"
	.base64	"////v////3/+///////////9///+//////////3////7///v//////f////P/////////9////////////9//7////9//////////////////v/////////9+///+///////9//3////7//////////f//////////////+/v///f/////////////////7///7//////f////n/////////9////+///////+//3////////9//////v////3///////////3/////+//////////3////7//////////f////r/////////9/3/////////////7////9/////"
	.base64	"//////////+//v/////////9////+////////v/3////7////f/////f//////////////+/7///f///////3/////////7//////////f//f/v/////////9////+//////////3/////////v/////v////3f////////////////+//////////3////7/7////////f////v/////////9/+///////////9/7////9////////////////v/v/////////d////+//////////3////7/9////////f//////////////+/////f///////+/////////7/"
	.base64	"9////////f////v/////////9////+//////v///3///////////////v////37///////////3////+//////////3////7/+////////f//9/v/////////9///////////3///7////9//////////////////v/////////5////+//////3///3////7//////////f//////////////+/////f/////////////////7//v///////f///fv/////////9////+//////7///3///////3///////v////3//////////f//////+//////////3////7"
	.base64	"//////////f///vv/////////9f//////////////7////9//////////////7///v/////////9////+//////+///3////7//9///////f//////////////+v////f//////f//////////7//////////f9///v/////////9////+//////////3///////+///////v///93/////////////////+//////////3////7v/////////f////v/////////97///////////3//7////9//////////////+///v///////9/9////+//////////3////"
	.base64	"73/////////f//////////////+/////f//////7//////////73/////////f////v/////////9////+////+/////3///////////////v////n///////////f/////+//////////3////77/////////f/3//v/////////9//////////f////7////9//////////////////v////////v9////+/////f////3////7//////////f/////////////7+/////f/////////////////7+/////////f/9//v/////////9////+/////v////3///"
	.base64	"///f////////v////3////////9////////+//////////3////7//////////f/+//v////////99///////////////7////9/////////////v////v/////////9////+/////7////3////7/3////////f/////////////++/////f////9////////////7//////////X////v/////////9////+//////////3//////7////////v//3/3/////////////////+//////////3///+7//////////f////v/////////t///////////f///7//"
	.base64	"//9/////////////7////v//////3//9////+//////////3////b//////////f//////////////+/////f/////v///////////b//////////f////v/////////9////+///7//////3///////////////v//+/3/////////9///////+//////////3////r//////////ff///v/////////9////////9//////7////9//////////////////v//////+//9////+///9//////3////7//////////f////////////v/+/////f///////////"
	.base64	"//////7//////////f3///v/////////9////+///+//////3////9//////////v////3///////3/////////+//////////3////7//////////f7///v///////3/9///////////////7////9///////////+//////v/////////9////+////v/////3////7f/////////f////////////7/+/////f///3/////////////7/////////ff////v/////////9////+//////////3/////v/////////v/f//3/////////////////+////////"
	.base64	"//3//7/7//////////f////v///////+/9/////////9/////7////9////////////v/////v/////f///9////+//////////3//9/7//////////f//////////////+/////f///+///////////9/7//////////f////v/////////9////+//v///////3///////////////v/7//3////////3////////+//////////3//+/7/////////9f////v/////////9///////3///////7////9//////////////////v/////7///9////+//3////"
	.base64	"///3////7//////////f//////////+///+/////f////////////////v7//////////f////v/////////9////+//7///////3///3///////////v////3//////f//////////+//////////3////7//////////P////v//////f//9///////////////7////9//////////7///////v/////////9////+//+///////3///97//////////f///////////v//+/////f//f//////////////7///////9//f////v/////////9////+//////"
	.base64	"////3///+///////////t////3/////////////////+//////////3/v//7//////////f////v//////7//9////////3//////7////9//////////+///////v///9/////9////+//////////3/3//7//////////f//////////////+/////f//7///////////3//7//////////f////v/////////9////++/////////3///////////////vv///3///////f/////////+//////////3/7//7////////3/f////v/////////9//////f///"
	.base64	"/////7////9//////////////////v////v////9////+/f////////3////7//////////f/////////7////+/////f//////////////+//7////////9/f////v/////////9////+/v////////3//f////////////v////3////9////////////+//////////3////7////////+/f////v////9////9///////////////7////9/////////v////////v/////////9////+/7////////3//3/7//////////f/////////+////+/////f9//"
	.base64	"//////////////7//////3///f////v/////////9////+//////////3//7///////////3v////3/////////////////+//////////2////7//////////f////v/////v///9///////f///////7////9/////////7////////v//3//////9////+//////////3f///7//////////f//////////////+/////f/v///////////f///7//////////f////v/////////9////6//////////3//////////////+v////3/////9///////////+"
	.base64	"//////////3v///7///////f//f////v/////////9////9//////////7////9//////////////////v//+//////9////8//////////3////7//////////f////////v/////+/////f/////////////7///7///////3//f////v/////////9////+//////////39//////////////v////3///3/////////////+//////////3////7///////7//f////v///3/////9///////////////7////9///////+//////////v/////////9////"
	.base64	"+v/////////3/f//7//////////f////////7/////+/////X/////////////////7/////f////f////v/////////9////+//////////3/v///////////f/v////3/////////////////+/////////73////7//////////f////v///+/////9/////9/////////7////9////////v/////////v/f///////9////+/////////93////7//////////f//////////////+/////e///////////9/////7//////////f////v/////////9///"
	.base64	"v+//////////3/////////////7/v////3////3////////////+/////////+3////7/////9////f////v/////////9///3///////////7////9//////////////////v/7///////9///3+//////////3////7//////////f//////+///////+/////f////////////v////7//////f///f////v/////////9///7+//////////3///////////////v////3//f//////////////+//////////3////7//////v///f////v//f//////9//"
	.base64	"/////////////7////9//////7///////////v/////////9///++//////////1////7//////////f///////v//////+////ff/////////////////7///9//////f////v/////////9////+//////////2///////////9///v////3/////////////////+////////v/3////7//////////f////v//7//////9////3//////////7////9//////+///////////t/////////9////+////////3/3////7//////////f//////////////+/"
	.base64	"///7f//////////3//////7//////////f////v/////////9/+//+//////////3////////////v//v////3///f/////////////+////////7/3////7////3/////f////v/////////9//f////////////7////9//////////////////vv////////9//f/+//////////3////7//////////f/////7////////+/////f//////////+//////7////9/////f////v/////////9//v/+/////////f3///////////////v////39/////////"
	.base64	"///////+//////////3////7////+/////f////v9////////9///////////////7////9/////v////////////v/////////9//7/+/////////33////7//////////f/////+////////+//9//f/////////////////7//3///////f////v/////////9////+/////////73//////////3////v////3/////////////////+//////+///3////7//////////f////v/v///////9///f///////////7////9/////7///////////3v//////"
	.base64	"///9////+///////f//3////7//////////f//////////////+///v/f/////////f///////7//////////f////v/////////97///+//////////3//////////+////v////3/9///////////////+///////v//3////7///f//////f////v/////////99//////////////7////9/////////////////+v/////////99///+//////////3////7//////////f////v/////////+/////f/////////7///////7///3//////f////v/////"
	.base64	"////9+///+///////9//3///////////////v////3/////////////////+//////////3////7///7//////f////n/////////9///////////////7////9///+//////////////v/////////9/v//+////////f/3////7//////////f////7/////////+/3///f/////////////////7/f////////f////v/////////9////+////////v/3/////////f/////v////3/////////////////+/////7////3////7//////////f////u////"
	.base64	"/////9/9/////////////7////9////v///////////f/v/////////9////+/////9////3////7//////////f//////////////+/+///f///////9/////////7//////////f////v/////////t////+//////////3/////////7/////v////33////////////////+/////+////3////7/9////////f////v/////////1///////////////7////9////////////////7/v/////////1////+//////////3////7//////////f//+/////"
	.base64	"//////+/////f////////v////////7//f///////f////v/////////5////+//////3///3///////////////v///f3/////////////////+//////////3////7//v///////f///fv/////////9///////////////7////9//7///////////////v/////////8////+//////9///3////7//////////f///v//////////+f////f/////////////////5//////////f////v/////////9////+//////+///3///////9///////v////3//"
	.base64	"///////////////+////v/////3////7//////////f///7v/////////93//////////////7////9//+///////////9///v/////////9////+////3/////3////7//////////f//////////////+7////f//////3//////////7//////////f////v///////+/9////+//////////3////////v//////v////X/////////////////+////7/////3////73/////////f////v////////f9///////////////7////9///////////////v/"
	.base64	"/v////////f9////+//////////3////7//////////f/7////////////+/////f//////+//////////79/////////f////v////////v9////+/////f////3///////////////v/9//3/////////////////+//////////3////7+/////////f/9//v/////////9///////////////7////9/v////////////////v////////79////+/////3////3////7//////////f/+///////////9+/////f////////////////37//////////f//"
	.base64	"//v/////////9////+/////7////3//////3////////v////3/////////////////+//+///////3////7//////////f//v/v/////////d///////////////7////9/7///////////3////v/////////9////+///f//////3////7//////////f//////////////u/////f/////f///////////7//////////f////v//////7//9////+//////////3//////+////////v//9/3/////////////////+///v//////3////b//////////f/"
	.base64	"///v//////9//9///////////////7////9/////////////+////v//////9//9////+//////////3////7//////////fv/////////////+/////f/////7///////////z//////////f////v//////+//9////+///9//////3///////////////v3///3/////////////////+//////////3////7//////////f3///v/////////9///////////////7////8//////////////////v///////v/9////+////f/////3////7//////////f"
	.base64	"7///////////3/+/////f///////////////f/7//////////f////v/////////9////+////v/////3/////f/////////v////3/////////////////+/7////////3////7//////////f+///v///////9/9///////////////7////9v///////////f/////v/////////9////+/9////////3////7//////////f////////////+/+///8="
	.align 32
	.type	_ZN12_GLOBAL__N_1L14preSieveTable7E, @object
	.size	_ZN12_GLOBAL__N_1L14preSieveTable7E, 8201
_ZN12_GLOBAL__N_1L14preSieveTable7E:
	.base64	"/7///+///////////9//////////7/////f////////7+/////3//////////v////+///////9/////vv//////////////3///////3//v////9///f//////7/////f/////////+//f//////////3////+////////////////f///9/////+/////n//////////v////9//////////7/////////+///f////7//////////////v9//////////7/7///f/////////+/////3//9///////v///3////////9/////v//////////3////3///////"
	.base64	"///v////9//////////7/////f/////////+7////////////3////+////////////////f//v//////+/////3/////////7v////9///////+//7/////////////f////7/f//////////9//9//////////7/////f/////9///+/////3//////////v////////////9///3/v////////+//////3//////////v////9//////////7///7/f/////////+//////////+//3////+//////v/////////f/////////+//3//3////////f/v////9"
	.base64	"//////////7///////f/////f////7///////////////9/////////97/////f////v////+/////3//////////v////////////9/+///v///////////////3///v//////v////9/7////////7/////f///////9/+/////////3///3////+////////////////X/////////+/////3//////////v////9/////f////7/////7///////f////7///////////////9////////v/7/////f/////////+////73//////////v/+//////////9/"
	.base64	"////v//////f////////3/9////////v////9//////////79////f/////////+/////////////3////+///3//////////+/f/////////+/////3//////////v////9///7//////7/////////////f/+//7///////////v///9//////////7/////f/3///////+///f/3//////////v////////////d/////v///////////////3//////////v///99//////////r/////f/////////+/////////////3////+/+//////////////f////"
	.base64	"////v+/////3//////7///v////9//////////7//9//////////f3///7///////////////9/////3////7/////f/////////+/////3//////////P//////////7/9/////v///////////////3//////////v//v/9//////////7/////f///7/////+///////+/////3////+////////////f///f//////9//+/////3//////////v////99/////////7/////////////f////7////////3//////9///+//////7/////f/////////+///"
	.base64	"//3////////7/v////////////9/////v/+/////////////3v/////////v////9///////3//7/////f//f//////+/////////////3////e////////////////f/////////+/////3///9//////v////t//////////7/////////////f////7//////+////////9//////////7///v/f/////////+/7///3//////////v///////9////9/////v3//////////////3//////////n////9//////////7/////f/////////+/////f//////"
	.base64	"/3//7/+////////////////f/////////+/////3//v///////v////9/////////77////////////+f////7///////////////9/f////////7/9///f/////////+/////3/////9////v////////////9/////v/////////////3/3////////+/v////9//////////7/////f/////////+///7/////////3////+///////+////////f/////v///+/////3//////////v/3//9////////f/7/////////////f////7////f//////////9//"
	.base64	"////////7/////f////////9+/////3////v/////v////////////9/////v///////////+///3//////////v////9///v//////7/////f7////////+/////////////1////+//////3/////////f/////////+/////3//////////v////9//////////7//////////f//f////7//7////////////9//////////7/////f///////v/+/////3//////////v///7////////9////+v///////////////3//////f///v////9/9////////7"
	.base64	"/////f/////////+9////////////3////+////////////////f//3//////+///+/3//////////v////9//////////7////////7////f////7////////////+//9//////////7v////f/////////+/////3/3////////v//f/////////9/////v/////////f/////3//////////v////9//////////7///9/f/////////u/////////////3////+////////////////f+////////+/////3////////v/v////9//////7///7/////////"
	.base64	"////f////5///////////3///9//////////7/////f////3////+/////3//////////v////////////9//f//v///////7///////3//////////v////9//////////7//v//f/////////+/////////7///3////+////+///////////f/////////+/f///3//////9///v////9//////////7/////9///////f////7///////////////9////////3/7/////f//+//////+/////3//////////v////////////97////v///////////////"
	.base64	"3/+////////v////9v/////////7/////f//////3//+////////f////3////+///////////////ff/////////+/////3//////////v////9///9//////7////v////////f////7///////////////9//////+///7/////f/////////+///v/3//////////v7///////////9/////v////9//////////33/////////v////9//////////z/////f/////////+/////////////3////+//f//////////7//f/////////+/////3////////"
	.base64	"//v////9//v///////7/////////////f7///7/////////+/////9//////////7/////ff////////+/9///3//////////v//////////9/9/////v///////////////3//////////v//3/9////////+/7/////f/////////+/////////////3////+7///////////////f//////+//+/////3/////v////v////9//////////7/3///////////f////7///////////////9////f/////7/////f/////////+/////3////////9/v//////"
	.base64	"///v//9/////v///////////////3//////////v+///9//////////7/////f//v//////+//////7//////3////+//////////9/////f/////3///+/////3//////////v////1//////////7/////////////f////7///////f///////9//7///////7/////f/////////+/////3///////v//v////////////9/////v7/////////////+3//////////v////9//////f///7/////f9////////+/////////////3//9/+/////////////"
	.base64	"///f/////////+/////3//3///////v//+/9//////////7/////////////f////7/////7/////////9//////////7/+///f/////////+v////3//////////v//////3/////9/////P///////////////3/////////fv////9//////////7/////f/////////+///9/////////3/v//+////////////////f/////////+/////3+/////////v////9////////v/7///////////7/f////7///////////////9//////////73////f/////"
	.base64	"////+/////3////3/////v////////////9/////v////////////f//3///////7//v////9//////////7/////f/////////+//v//////////3////+//////7/////////f///+/////+/////3//////////vf///9//////9///7/////////////f////7//9////////////9//////////7/////f///////3/+/////3//+///////v////////////9/////v//////////7////3//////////v////9/+////////7/////P/////////+////"
	.base64	"////////33////+/////f//////////f/////////+////f3//////////v////9//////////7////////9////f////7/v/////////////9//////////7/////f/////+///+/////3//////////v//v/////////9///7/v///////////////3////9/////v////93/////////7/////f/////////2/////////////3////+////////////////f/f///////+//7//3//////////v////9//////////7///////v/////f////7//////////"
	.base64	"/7///9/////////+7/////f/////////+/////3f/////////v9///////////9/////v///////9///////3//////////v////9//////////7//3//f///////+/+/////////////3////+////////////////b/////////+/////3//////+///v////9/////v////7/////////////f///37//////////f////9//////////7/////f///f/////+/////3//////////v////////////99////v//////v////////3//////////v////9///"
	.base64	"///////7+////f/////////+////////v////3////+///7////////////f/////////8/////3/////3////v////9//////////7////3////////f////7///////////////9///////f//7/////f/7///////+/////3//////////v////////////t/////v///////////////37/////////v///+9//////////7/////f/////f///+//////9//////3////+/////////////9//f/////////+/////3//////////v////9//3///////7/"
	.base64	"/+//////////f////7///////////////9/////7////7/////f/////////+/+///3//////////v////////////9/////v///3///////////X//////////v////9/////////f7/////f/////////+/////////////3////+9///////////v///f/////////+/////3//////////v////9+/////////7/////////////P////7////////7//////9//////////7////9f/////////+3////3//////////v/////////3//9/////v///////"
	.base64	"////////3//////////v/f//9///////7//7/////f/////////+/////////////3////u////////////////f/////7///+/////3///+//////v////9//////////7f//////////9/f////7///////////////9//9///////7/////f/////////+/////3///////3//v///////+////9/////v///////////////3//////////r////9//////////7/////f+////////+/////v///////3////+/////////3//////f////f////+/////3"
	.base64	"//////////v///f9//////////7/////////////f////7/////9/////////9/v////////7/////f/////////+/////3/////+////v////////////9/////v/////////////7/3//////////v////9////9/////7/////X/////////+/////////////3/3//+////////////////f/////////+/////3/f////////v/7//9//////////7/////////////f////7////v//////////9//////////77////f////////++/////3/////////"
	.base64	"/v/////f//////9///9/v///////////////3///////9//v////9//////////7/////f/////////+//3//////////2////+////////////////f/////////+/////z//////////v////9//////+///7//////////v//f////7//////////////39//////////b/////f/////////+/////3///f//////v////////////9/////v//////////9////3//////v///v////9//////////7/////f/////////++////////////3////+/////"
	.base64	"v//////////f//7//////+/////3/////////9v////9/////3////7/////////////f////7/3/////////////9//////////7/////f//////f//+/////3/7////////v////////////9/////v/////////v/////3//////////v////97/////////7///+/f/////////+///////////f/3////+///9////////////f/////////+//9//3//////////v////9//////////7///////3/////f////6///////////////9//////////7///"
	.base64	"//f////7////+/////3//////////v+///////////9//v//v///////////////3///3//////v////d//////////7/////f////////f+/////////////3////+////////////////d/////////+/v///3//////////v////9//////////7/////+///////f////7//////////v////9////////7/7/////f/////////+////93//////////n////////////9/////v//////3////////3//////////v////9//////////7/f///f//////"
	.base64	"7//+/////////////3////+///////////////vf/////////+/////3/////7////v////9///+//////7/////////////f//f/7////////9//////9//////////7/////f/9///////+/////3//////////v////////////1/////v////+//////////3//////////v////9//////////7/////f/////////+//////+//////3////+//v/////////////f////////3+/////3////f/////v////9//////////7///f/////////f////7//"
	.base64	"/////////////9/////9////7/////fv////////+/////3//////////v//////////+/9/////v///////////////n//////////v//7/9//////////7/////f///9/////+/////3///////3////+////////////3///f/////////+/////3//////////v////9/f////////7/7///////////f////7///////////////9////v/////7/////f/////////+7////3////////+/v////////////9/////v//f//////////9/3//////////v"
	.base64	"////9///////9//7/////f/////////+/////////////3////2//////////+/////f/////////+/////3//////////v////5//////////7///////////+/f////7///////v///////9//////////7///3/f/////////e/////3//////////v////////f///9/////v///////////////3//////////t////9//////v///7/////f/////////+/////////////3//+/+////////////////f////v////+/////3//7///////v////9////"
	.base64	"/////97//////////3//f////7///////////////9/3////////7/////f/////////+/////3//////f///v//////7/////9/////v///////////////3/////////vv////9//////////7/////b/////////+///+/////////3////+////////f///////f//9//////+/////3//////////v/9//9//////////7/////////////f////7////3//////////8//////////7/////f/////////+/////3////7/////v////////////9///+/"
	.base64	"v////////////v//3//////////v////9///3//////7////ff/////////+/////////////3f///+////////////////f/////////+/////1//////////vv///9//////////7/////////////f////7//+////////////9//////////r/////f///////7/+/////3//////////v///9////////9//3//v///////////////3//////3///v////9//////////7/////f/////////+/f//////////73////+////////////////f////////"
	.base64	"/+////v3//////////v////9/////7////7////////+////f////7/////////////f/9////////9/7/////f/////////+/////3/9////////v////////////9/////v/////////3/////3////+/////v////9//////////7/////f/////////6/////////////3////+///+////////////f/v///////+/////3////////3/v////9////f/////7/////////////f////7f//////////////9//////////7/////f////9////+/////3v"
	.base64	"/////////v////////////9/////v///////+///////3//////////v////t//////////7//7//f/////////+/////////9///3////+//3/////////////f/////////+/3///3//////////v////9//////////7//////f//////f///77///////////////9//////////7/////f///v/////+/////3//////////r////////////9+////v///////////////3//f///////v//9/9//////////7/////f//////9//+/////////////3//"
	.base64	"//+///////////////3f/////////+/////3//////////v////9//////////7////7////////f////7////////+//////9///////v//7/////f/////////+///3/3/////////fv////////////9/////v/////f/////////3//////////v////9//////////5/////f/////v///+/////////////3////+/////////////+//f/////////+/////3////v/////v////9//7///////7/////////////f9///7///////3///////9//////"
	.base64	"////7/////f3////////+/////3//////////v///////////f9///8="
	.align 32
	.type	_ZN12_GLOBAL__N_1L14preSieveTable6E, @object
	.size	_ZN12_GLOBAL__N_1L14preSieveTable6E, 7897
_ZN12_GLOBAL__N_1L14preSieveTable6E:
	.base64	"/9///7///////////f////////v//7////////9/////99///////+///////////////v//z/////////////f9////////+///v////////3//+//3////////7/3////////////+///f/////////v////3////////7//+/////////f/////f///9////v////////v/////7//9///////////////f////////v//7//3/////9/////9////////+/////v/////////v//1//////////////9////////+//7v////////3///f/3////////7///"
	.base64	"///////////+///f//////////////3////////7//+//////3//f/////f///+////v//////////////7//9///////////////f/f//////v//7////////9/////9+///////+/////3/////////v//3/////////////v9////////+//9v////////3/////3////////7/7////////////+///f//////////////3/////f//7//+//////7//f/////f////////v//////////////7//9///9///////////f////////v//7//7/////9/////"
	.base64	"9/f//////+///////////////v//2/////////////39////////+///v////////3///v/3////////7//////////////+///f//////9///////3/////v//7//+/////////f/////f////////v////////3/////7//9///////////////f/v//////v//7//9/////9/////9////////+/////7/////////v//3f/////////////9////////+//+v////////3/////3////////7////////////3/+///f//////+///////3////////7//+/"
	.base64	"////////f/////f////f///v//////////////7//9///+///////////f/3//////v//7////////9/////9/v//////+/////9/////////v//3/////////////79////////+///v////////3/////3////////b////////////7/+///f//////////////3////////7//+//////9//f/////f////////v////////7/////7//9////f//////////f////////v//7//+/////9/////9/3//////+///////////////v//3v/////////////9"
	.base64	"////////+///v////////39////3////////r//////////////+///f//////////////3/////3//7//+/////////f/////f////v///v////////9/////7//9///////////////f/7//////v//7///f////9/////9////////+/////+/////////v//3//////////////9////////+3//v////////3+////3////////7//////////////+///f///////f//////3////////7//+//////+//f/////f////3///v//////////////7//9//"
	.base64	"//v//////////f/9//////v//7////////9/////9/7//////+///////////////v//3///////////f//9////////+7//v////////3/////3////////7////////////9/+///f//////////////3/////7//7//+///////f/f/////f////////v////////+/////7//9////3//////////f////////v//7///v////9/////9////////+///////////////v9/3///////////v//9////////+///v////////3/////3////////z///////"
	.base64	"///////+///f///////v//////3/////9//7//+/////////f/////f////7///v/////////f////7//9///////////////f/+//////v//7////////9/////9////////+///3///////////v+/3//////////////9////////+///v////////3/f///3////////7////////////+/+///f///////3//////3////////7//+///////v/f/////f////9///v//////////////7//9////7//////////f////////v//7////////9/////d///"
	.base64	"/////+///7///////////v//3//////////////9////////+9//v////////3/////3////////7/////////////f+///f//////////////3/////+//7//+///////3/f/////f////////v/////////v////7//9///////////////f////////v//79///////9/////t////////+///////////////v//3///////////3//9////////+///v////////3/v///3////////5//////////////+///f///////7//////3//////f/7//+/////"
	.base64	"////f/////f////+///v//////////////7//9///////////////X////////v//7+///////9/////9////////+///////////////v/f3//////////////9////////++//v////////3/3///3////////7/////////////v+///f///////9//////3////////7//+///////7/f/////f////////v//////////////7//9//f////////////b////////v//7////////9/////9////////+///9///////////v//3///////////7//9////"
	.base64	"////+/f/v////////3/////3////////6/////////////3+///f//////////////3//////v/7//+/////////f/////f////////v//////9///////7//9//v////////////f////////v//7////////9/////1////////+///////////////v/v3///////////9//9////////+///v////////3/7///3////////7f/////////////+///f///////+//////3////////7//+/////////f/////f//3/////v//////+///////7//9//////"
	.base64	"/////////f////////v//7/f//////9/////9////////+///+///////////v/33//////////////9////////+/v/v////////3/9///3////////7/////////////7+///f//////////////3////////7//+/////f///f/////f//7/////v//////////////7//9///////////////d////////v//7////////9/////5////////+////f//////////v//3///////////+//9////////+/3/v////////3/////3////////7v//////////"
	.base64	"///+///f//////////////3///9////7//+/////v///f/////f////////v//////////////7//9//3////////////f////////v//7/v//////9/////9////////+///////////////v/73////////////f/9////////+///v////////3/+///3////////7//////////////+///f/////3////////3///+////7//+/////////f/////f////////v///////f//////7//9///////////////e////////v//7/3//////9/////9///////"
	.base64	"/+////v//////////v/93//////////////9////////+/7/v////////3/////3////////7///////////f//+///f/////7////////3////////7//+/////////f/////f//9/////v//////////////7//9//7////////////ff///////v//7////////9/////8////////+////3//////////v//3////////////v/9////////+///v////////3/////3//////9/7///////////v//+///f//////////////3////////7//+/////3///"
	.base64	"f/////f////////v///////v//////7//9//9////////////f////////v//7/7//////9/////9f///////+///////////////v/+3//////////////9////////+///v////////3/////3//////+/7//////////////+///f//////////////3////f///7//+/////////f/////f//+/////v///////3//////7//9///////////////fv///////v//7/9//////9/////9////////+////7//////////v//3//////////////9////////"
	.base64	"e///v////////z/////3////////7//////////////+///f/////9////////3////////7//+/////7///f/////f///f////v//////////////7//9//+////////////f3///////v//7////////9/////9v///////+///////////////v//3/////////9////9////////u///v////////3/////3////////7///////////3//+///f//////////////3////v///7//+/////9///f/////f////////v///////7//////7//9///f//////"
	.base64	"/////f////////v//7/+//////9/////9////////+///////////////n//3/////////+////9////////+///v////////3/////3///////f7//////////////+///f/////+////////3////3///7//+/////////f/////f///v////v///////9//////7//9///////////////f7///////v//7////////9/////9////////+//f////////////r//3//////////////9////////+///v////////1/////3////////7///////////7//+"
	.base64	"///f//////f///////3////////7//+/////+///f/////f///3////v//////////////7//9///v///////////f////////v//7////////9///9/9////////+//v////////////v//3//////////////9////////2///v////////3/////3///////v7///////////9//+///f//////////////3////7///7//+//////f//f/////f////////v///////+//////7//9///////////////f////////v//z////////9///+/9////////+//"
	.base64	"/////////////v//3//////////f///9////////+///v////////2/////3///////37//////////////+///f//////v///////3////9///7//+/////////f/////f///7////v//////////////7//9//////////////ff////////v//7////////9/////9////////+///////////////t//3//////////////9////////6///v////////3f////3////////7///////////+//+///f//////3///////3////////7//+//////v//f///"
	.base64	"//f////////v//////////////7//99/////////////vf////////v//7////////9/////9////////+//3////////////v//3//////////v///9////////8///v////////3/////3///////77////////////f/+///f//////////////3////+///7//+/////////f/////f////////v/////3////////7//9+//////////////f////////v//7////////9////f9////////+///////////////u//3//////////3///9////////+///"
	.base64	"v////////3v////3///////97//////////////+///f//////7///////3////////7//+/////////f/////f/f//////v/////7////////7//9///////////////f////////v//5////////9/////9////////+//7////////////vf/3//////////////9////////+///v////////33////3////////7////////////v/+///f//////////////3////////7//+///9/////f/////f/v//////v//////////////7//9//////////////"
	.base64	"3f////////v//7////////9////v9////////+//9////////////v//3//////////7///9////////+f//v////////3/////3///////+7//////////////+///f//////////////3//3/////7//+///+/////f/////f////////v//////////////7//9/f/////////////f////////v//6////////9////39////////+///////////////vv/3//////////9///9////////+///v////////37////3////////7//////////////+///f"
	.base64	"////f/////////3//7/////7//+/////////f/////f////////v/////9////////7//9//////////////7f////////v//7f///////9/////9////////+//+////////////v3/3//////////////9////////+v//v////////3/////3////////7/////////9////+///f////v/////////3////////7//+/////////f/////f/3//////v//////////////7//9/v////////////9f////////v//7////////9////79////////+///f//"
	.base64	"/////////v//3//////////+///9////////+///v////////3/////3/////3//7/////////+////+///f//////////////3////////7//+////f////f/////f////////v/////+////////7//9/3/////////////f////////v//7v///////9////99////////+///////////////v7/3//////////////9////////+///v///////f3/////3/////7//7//////////////+///f//////////////3//9/////7//+/////////f/////f/"
	.base64	"7//////v//////f///////7//9//////////////+f////////v//73///////9/////9////////+///v///////////v//3//////////////9//////9/+///v///////v3/////3////////7//////////////+///f////3/////////3////////7//+////v////f/////f/9//////v//////////////7//9/7/////////////f////////v//7////////9////+9////////+///////////////v//3////////3/////9//////+/+///v///"
	.base64	"/////3/////3////////7//////////f///+///f//////////////3//+/////7//+////3////f/////f////////v//////v///////7//9/9/////////////f////////v//77///////9/////9////////+//////////////fv//3////////7/////9////////+///v////////3/////3/////9//7//////////////+///f////7/////////3///f////7//+/////////f/////f/+//////v//////3///////7//9///////////////P//"
	.base64	"//////v//7////////9/////9////////+9/////////////vv//3//////////////9////////+///v///////33/////3////////7//////////v///+///f////9/////////3////////7//+////7////f/////f//f/////v//////////////7//9/+/////////////f////////v//7////////9//3//9////////++//////////////v//3//////////////9///////f+///v////////3/////3/////+//7//////////3///+///f////"
	.base64	"//////////3///v////7//+////9////f/////f////////v//////7///////7//9///////////////f////////v/f7////////9//7//9////////+///////////////v//3////////9/////9////////+///v///////73/////3//////f/7//////////////+///f////+/////////3///3////7//+/////////f/////f//v/////v//////////////7//9////////////9//f////////v/v7////////9/////9////////+//////////"
	.base64	"////3v//3//////////////9///////v+///v///////93/////3////////7//////////7///+///f/////f////////3////////7//+////+////f/////f////////v//////////////7//1////////////+//f////////v//7////////9/////9////////+/f/////////////v//3////////+/////9///////3+///v////////3/////3//////v/7//////////9///+///f//////////////3///7////7//+/////////f/////f/////"
	.base64	"///v////f/////////7//5///////////////f////////v//7////////9//9//9////////+//////////////7v//3/////////f////9////////+///v///////+3/////3//////3/7//////////////+///f/////v////////3////////7//+/////////f/////d////////v////v/////////7//9///////////////f////////v/37////////9/////9////////+/v////////////9v//3//////////////9///////7+///v///////"
	.base64	"/X/////3////////7//////////+///+///f//////////////3////////7//+//3//////f/////e////////v//////////////7//9/////////////f/f////////v//7////////9//+//9////////+/3/////////////v//3/////////v////9///////9+///v////////3/////3//////7/7//////////////+///f//////////////3/f//////7//+//7//////f/////f////////v//////////////7//9///////////////f//////"
	.base64	"//v/77////////9///f/9////////+//////////////+v//3/////////3////9////////+///v////////n/////3////////7//////////////+///f//9///////////3/v//////7//+/////////f/////f////////v////3/////////7//9/////////////v/f////////v/97////////9/////9////////+/7/////////////P//3//////////////9///////++///v////////3/////3////////7////////3/////+/w=="
	.align 32
	.type	_ZN12_GLOBAL__N_1L14preSieveTable5E, @object
	.size	_ZN12_GLOBAL__N_1L14preSieveTable5E, 7097
_ZN12_GLOBAL__N_1L14preSieveTable5E:
	.base64	"//f//3///////7/////////+///9///////v///f//////9+////////////+///9/////////3/v/////////77//3//////+///9///////3////f////////7///n//////////+//////////v///d//////7///3///////f/////////////v///f//7///////7////9////+///9///////v///f//////9/////////////+v//9///////////v/////////79//3//////+//+9///////3/////////////7///3//////////+/7////////v//"
	.base64	"/f//////7///3//f////f/////////////v///f//////////7////+////+///9////f//v///f//////9/////////////+///9/////////7/v/////////7///3//////+///d///////3////v////////7///3//////////+/9////////v///e//////7///3///////f///////3/////v///f//////////7/////////+///9////v//v///f/////39/////////////+///9///////////v/////////7+//3//////+///9///////3////3/"
	.base64	"///////7///z//////////+//////////v///ff/////7///3//v////f/////////////v///f//9///////7/////////+///9///////v///f/////79///////////9/+///9///////////v/////////7///3//////+///t///////3/////////////7///1//////////+/+////////v///f//////7///3//3////f///////7/////v///f//////////7/////f///+///9///////v///f//////9///////////+/+///9///////f///v///"
	.base64	"//////7///3//////+///9///////3////7////////7///3//////////+//f///////v///fv/////7///3///////f///////9/////v///f//+///////7/////////+///9////3//v///f//////9/////////////+///9///////v///v////////37///3//////+///9///////3/////////////7///2//////////+//////////v///f3/////7///3//7////f/////////////v///f///f//////7/////v///+///9///////v///f////"
	.base64	"/99/////////////+///9///////////v////////77///3//////+9//9///////3/////////////7///3//////////+//v///////v///f//////7///3//9////f///////+/////v///f//////////7/////3///+///9////7//v///f//////9////////////f+///9///////////v/////////7///3//////++//9///////3//f//////////7///3//////////+//////////v///f7/////7///3///////f////////f////v///f///v/"
	.base64	"/////7/////////+///9////9//v///f/////+9/////////////+///9///////3///v/////////7///3//////+///9///////3//v//////////7/3/3//////////+//////////v///f//////7///3//+////f/////////////v///f///3//////7/////7///+///9///////v///f//////d////////////v+///9///////////v////////97///3//////+///9///////3/////////////7/7/3//////////8//////////v///f//////"
	.base64	"7///3///////f////////v////v///f//////////7/////9///+///9////+//v///f//////9////////////3+///9///////7///v/////////7///3//////+/f/9///////3/////////////7///3//////////+//////////v//ff//////7///3///////f/////////////v///f///7//////7/////////+///9/////f/v///f//////t/////////////+///9///////9///v////////+7///3//////+///9///////3//3//////////7"
	.base64	"///3//////////+//////////v//vf//////7///33//////f/////////////v///f//////////7/////+///+///9///////v///f//////1////////////7+///9///////////v/////////b///3//////+/v/9///////3/////////////7/9/3//////////+//////////v///f//////7///37//////f/////9///////v///f//////////7/////////+///9/////v/v///f//////9////////////9+///9///////+///v/////////7/"
	.base64	"//3//////+/3/9///////3//7//////////7///3//////////+f/////////v///f//////7///3///////f/////+///////v///f/f////////7/////////+///9///////v///f//////5/////////////+///9////////f//v/////////r///3//////+///9///////3//9//////////7/+/3//////////+//////////v//3f//////7///3///////f/////////////v///f/v////////7///3/////+///9///////v///f//////9/////"
	.base64	"///////++///9///////////v/////////z///3//////+/7/9///////3/////////////7//f3//////////+v/////////v///f//////7///39//////f/////////////v///f//////////7///7/////+///9//9////v///f//////9/////////////+///9////////v//v/////////7///3//////+/9/9///////3//+//////////7///3//////////+3/////////v//7f//////7///3///////f//////f//////v///f//////////7//"
	.base64	"///////+///9//+////v///f////f/9/////////////+///9///////////v/////////7///3//////+///9///////3///f/////////7//v3//////////+//////////v//9f//////7///3+//////f/////////////v///f/3////////7/////////+///9///////v///f////v/9//////////3//+///9///////////v/////////7///3//////+/+/9///////3/////////////7//33//////////+7/////////v///f//////7///3/f/"
	.base64	"////f//////v//////v///f//////////7///9/////+///9///////v///f//////9//////////7//+///9/////9/////v/////////7///3//////+///9///////3///v/////////7///3//////////+9/////////v//+f//////7///3///////f//////3//////v///f/7////////7/////////+///9///f///v///f//////9/////////////+///9/////+/////v///////f/7///3//////+///9///////3/////////////7//73////"
	.base64	"//////+//////////v///f//////7///3/v/////f/////////////v///f/9////////7///+/////+///9///////v///f////3/9/////////////+///9///////////v///////v/7///3//////2///9///////3/////////////7///3//////////++/////////v///f//////7///3/3/////f//////7//////v///f//////////7////f////+///9///v///v///f//////9//////////9//+///9///////////v/////////7///3/////"
	.base64	"/6///9///////39////////////7///3//////////+//////////v///P//////7///3///////f//////9//////v///f/+////////7/////////+///9///3///v///f////7/9/////////////+///9//////f////v/////////7///3//////+///9///////3+////////////7f//3//////////+//////////v///f//////7///3/7/////f/////////////v///f//f///////7////v////+///9///////v///f////9/9//////////+//"
	.base64	"+///9///////////v///////3/7///3//////+///9///////3/////////////7v//3/////////3+//////////v///f//////7///3///////f//////+//////v///f//////////7////3////+///9///7///v///f//////9///////////f/+///9//////v////v/////////7///3//////8///9///////3/////////////7///3/////////7+//////////v9//f//////7///3///////f/////////////v///f//v///////7/////////+"
	.base64	"///9///9///v///f////+/9/////////////+///9//////3////v///////7/7///3//////+///9///////3/f///////////7///3//////////+//////////v+//f//////7///X///////f/////////////v///f//////////7////7////+///9///////v///f/////f9///////////v/+///9///////////v///////9/7///3//////+///9///////3/////////////73//3//////////+//////////v///f//////7///n///////f///"
	.base64	"/3////////v///f//////////7/////////+///9///+///v///f//////9///////////3/+///9//////7////v/////////7///3//////+f//9///////3/v///////////7///3/////////9+//////////v///f//////7///3///////f////7////////v///d//////////7/////////+///9///////v///f/////v9/////////////+///9//////9////v///////+/7///3//////+///9///////3/3///////////77//3//////////+/"
	.base64	"/////////v/f/f//////7///3///////f/////////////v///e//////////7//f//////+///9///////v///f//////9///////////7/+///9///////////v////////f7///3//////+v//9///////3/////////////79//3/////////++//////////v///f//////7///3///////f/////////////v///f//////////7//v//////+///9/3/////v///f//////9/////////////+///9//////+////v/////////7///3//////+3//9//"
	.base64	"/////3/7///////////7///3//////////e//////////v/v/f//////7///3///////f////9////////v///f//////////7/////////+///9/7/////v///f//9///9/////////////+///9///////////v////////v7///3//////+///9///////3/9///////////7+//3//////////+//////////v/3/f//////7///z///////f/////////////v///ff/////////7/////////+///9///////v///f//+///9/////////f///+///9///"
	.base64	"////////v/////////7///3//////+7//9///////3/////////////7/f/3//////////u//////////v///f//////7///1///////f////+////////v///f//////////7//3//////+///9///////v///f//////9/////////v///+///9////3//////v/////////7///3//////+///9///////3/+///////////7///3//////////2//////////v/7/f//////7///3///////f/////f///////v///fv/////////7/////////+///9/9//"
	.base64	"///v///f//////9/////////////+///9////7//////v/////9///7///3//////+///9///////3/////////////7/v/3//////////+//////////v/9/f//////7///2///////f/////////////v///f3/////////7//7//////+///9///////v///f///f//9/////////////+///9///////////v/////+///7///3/////f+///9///////3/////////////7///3//////////6//////////v///f//////7///3f//////f/////v/////"
	.base64	"//v///f//////////7//9//////+///9/+/////v///f//////9/////////3///+///9///////////v/////////7///3/////v+///9///////3/////////////7///3//////////+//////////v/+/f//////7///3///////f/////3///////v///f7/////////7/////////+///9//f////v///f///v//9/////////////+///9////9//////v/////////7///3//////+///9///////z////////////97///3//////////+/////////"
	.base64	"/v///f//////7///3v//////f/////////////v///f9/////////7//+//////+///9///////v///f///3//9/////////7///+///9///////////v//////f//7///3//////+///9///////3////////////+7///3////////f/+//////////v///f//////7///3///////f/////7///////v///f//////////7///f/////+///9//v////v///f//////9/////////9///+///9////+//////v/////////7///3/////3+///9///////3//"
	.base64	"///////////7///3////////v/+//////////n///f//////7///3///////f/////////////v///f+/////////7/////////+///9//3////v///f///7//9/////////////+///9/////f/////v//////v//7///3//////+///9///////1/////////////7///3//////////+//////////r///f//////7/9/3///////f/////////////v///f//////////7///v/////+///9///////v///f///9//9/////////+///+///9///////////"
	.base64	"v//////3//7///3/////7+///9///////3/////////////b///3//////////+//////////v///f//////7/+/3///////f///f/////////v///f//////////7/////////+///9//7////v///f//////9//////////f//+///9/////v/////v/////////7///3/////9+///9///////2/////////////7///3////////3/+//////////v///f//////7///3///////f///v/////////v//3f//////////7/////////+///9///////v///f"
	.base64	"///+//9/////////////+///9/////3/////v//////7//7///3//////+///9///////3f////////////r///3//////////+//////////t///f//////7///3///////f/////////////v//7f//////////79////////+///9///////v///f//////9//////////v//+///9///////////v//////9//7///3/////++///9///////3/////////////z///3////////7/+//////////v///f//////7//f3///////f/////////////v///f/"
	.base64	"/////////7+////////+///9f//////v///f//////9/////////////+///9/////7/////v/////////7///3//////e///9///////3v////////////7///3////////9/+//////////u///f//////7///3///////f///3/////////v///f//////////7/////////+///9v//////v///f/3////9/////////////+///9///////////v//////+//7///3//////+///9///////33////////////7///3//////////+//////////vf//f//"
	.base64	"////7//v3///////f/////////////v//9f//////////7/////////+///9///////v///f/7////9///////9/////+///9///////////v/////////7///3//////u///9///////3/////////////5///3////////+/+//////////v///f//////7//33///////f///7/////////v///f//////////7/f///////+///9///////v///f//////9///////+/////+/8="
	.align 32
	.type	_ZN12_GLOBAL__N_1L14preSieveTable4E, @object
	.size	_ZN12_GLOBAL__N_1L14preSieveTable4E, 6751
_ZN12_GLOBAL__N_1L14preSieveTable4E:
	.base64	"//v////+////f///////3///7////////f///v////+/////7//////3///7/////////3//////99///+///////33///7/////v///////////9///+7////////9/////+//f///v///////9///+/////7///f////////f///v/////////f///////3///7////9///f///v////+//v/////////3///7/////////3///////9///+///+////3///7/////v///////////9/f/+/////////9////////f///v///////9///+//+//7//////////"
	.base64	"//P///v/////////f///////3///7/3//////f///v////+////////////3///7///////f/3///////9///+7///////3///7/////v///////////9///+//////v//9////////f///v///////9///2/////7//////f/////f///v/////////f///////n///7////////f/7/v////+////////////3///7///9/////3///////9///+////////3///7/////v///3///////9///+//+//////9////////f///v///////9///+/////7//7///"
	.base64	"//////f///v/////////f///9///3///7////3///f///v////+////////////3/7/7/////////3//+////9///+////////3///7/////vf//////////9///+/////////9////////f///v/9/////9///+/////r////////////f///v/////////f///////3///7+///////f///v////+///////////f3///7//////9//3///////9///+////////3///6/////v/////////v/9///+/////////9////////f//3v///////9///+/////7//"
	.base64	"//////////f///v////f////f///////3/7/7////////f///v////+////////////3///7///v/////3///////9///+////////33//7/////v///f///////9///+/////////9/////v//f///v///////5///+/////7////////////f///v9////////f///////3///7////////f///v////+/3//////////3///6/////////3///////9///+////////3///7/////r///////////9///+/////////9/9//////f///v/3/////9///+////"
	.base64	"/7///////////7f///v/////////e///////3///7////////f///v///f+////////////3///7/////////3///////9///8////////3///7//v//v///////////9///+/////////9////////f/+/v///////9///+/////7////////f///f///v///9/////f///////3///7////////f+//v////+///////v////3///7/////////3///////93//+////////3///7/////v///////////9///+//f//////9///////7f///v///////9///+"
	.base64	"/////7////////////f///vv////////f///////3///7//////3/f///v////+/f//////////3///7/////////3//v////9///+/////7//3///7/////v///////////9//9+/////////9////////f///v///////9///+////37////////////f+//v/////////f///////3///7////////f///v//7/+////////////3///7////////93///////9///2////////3///7/////v////////7//9///+///////+/9////////f///v///////9"
	.base64	"///+/f///7////////////f///v/////////f///////39//7////////f///v////+////////////3///7/////////3///////8///+////////3///7/////v/////f/////9///+/9///////9////////f///v//////+9///+/////7////v///////f///v/////////f/////3/3///7////////f///v////+////////////3///b/////////3////7//9///+////////3///7/////v///////////9//v+/////////9////////f///v///3"
	.base64	"///9///+////f7////////////f///v/////////P///////3///7//7/////f///v////+////////////1///7/////////3///////9///+////////3///7/3///v//////////+9///+/////////9////////f///v///////9///+7////7////////////f///v/////9///f///////33//7////////f///v////+//////7/////3///7////+////3///////9///+////////3//f7/////v///////////9///+/////////9//////9/f///v"
	.base64	"///////9/v/+/////7////////////f///v/////////f////+//3///7////////f///v////+///f////////3//97/////////3///////9///+////+///3///7/////v/v/////////9///+/////////9///3////f///v///////9///+/////7////////////ff//v/////////f/7/////3///7////////f///v////+////////////n///7/////////3///////9///+/3//////3///7/f///v///////////9///+///////v/9////////f"
	.base64	"///r///////9///+/////7/////////9//f///v/////////f///////3///7////////f//3v////+////////+///3///7/////////3///////9///+////////3/7/7/////v///////////9///+///9/////9//////3/f///v///////9///+/////7///7////////f///v/+///////f///////3///7////////f///v////+////////////3///7/////////3///9///9///+///////v3///7/////v///////////9///+/////////9//+//"
	.base64	"///f///v///////9///+/////7f///////////d///v/////////f///////3///7/+//////f///v////u////////////3///7/////////33//////9///+////////3///7/////v//////////f9///+/////////5////////f///v///////9///+/////7/////////v//f///v/////////f///////3//37////////f//fv////+////////////3///7////v////3///////9/7/+////////3///7/////v//////9////9///+/////////9/"
	.base64	"///////f///v///////93//+/////7/////+//////f///v/////////f///////3///7///////7f///v////+////////////3///79////////3///3///9///+////////3///7/////v7//////////9///+/////////9////////f///v/////f/9///+/////7////////////f///v/////////f9//////3///7////v///f///v////+////////////3///7/////////2///////9///+////////3///7///f/v/////////9/9///+///////"
	.base64	"//9////////f//+v///////9///+//v//7////////////f///v///////3/f///////3///7////////f///v////+////////f///3///7//////7//3///////9///+////////3///7/////v//////v////9///+/////////9////////X///v///////9f//+/////7////////////f///v/v///////f//////73///7////////f///v////+////9///////3///7/////////3///////9///+//////3/3///7/////v//+////////9///+///"
	.base64	"//////9////////f///v////7//9///+/////7////////////f/9/v/////////f3//////3///7////////f///v///7+////////////3+//7/////////3///////9///+///f////3///7/////v///////////9///+////////99////////f///v/v/////9///+/////7////////////f///v//////+//f///////3///7////////f///vf///+///////9////3///7/////////3///////9+//+////////3///r/////v///////////9///"
	.base64	"+/////3///9////////f///v///////9///+/////7/////f//////f///v///7/////f///////3///7////////f///v////+////v///////3///7/////////3/////3/9///+//////f/3///7/////v///////////9///u/////////9////7///f///v///////9///+/////7/9//////////f///v/////////f///////3///7///3////f///v////++///////////3///7/////////3///////9///+//7/////3///7/////v///////////"
	.base64	"9///+////////39////////f///v///////9///+/7///7//////////+/f///v/////////f///////3///7f///////f///v////+////////////3///7/////9///3///////9///u////////3///7/////v///////////9///+////+////9////////f///v///////9//f+/////7////9///////f///v/////////f/////+/3///7////////fv//v////+////////////3///7//3//////3///////9///+////////3///7/////v//f////"
	.base64	"////9///+/7///////9////////f///v///////9///+/////7/v//////////f///v/////////f//3////3///7///f////f///v////+////////////3v//7/////////3/7/////9///+////////3///7////9v///////////9///+/////////9////////f///v3//////9///+///+/7////////////f///v/////////f///////3///7////////f///v////+/////////9//3///7/////3///3///////9///+////////3//77/////v///"
	.base64	"////+///9///+/////////9////////f/f/v///////9///+/////7////////////f///v//9//////f///////3v//7////////f///v////+////////////3///7/+///////3///////9///+////////X///7/////v/9/////////9///+/////////9///+////f///v//////v9///+/////7////////////f///n/////////f///////3///7////////f///v////+f///////////3//77/////////3///////9///+////////3///7////v"
	.base64	"v///////////9///+/////////93///////f///vf//////9///+/////7//////////v/f///v////////7f///////3///7////////f///v/9//+////////////3///7/////////3///////9//3+////////3///7+////v///////////9///+/////////9////////f7//v///////9///+/////7//////9/////f///v//3//////f///////3///7////////b///v////+/////+//////3///7/////////3///////d///+////////3///7/"
	.base64	"////v///////////9///+9////////9//////v/f///v///////9///+/////7////////////f//+v/////////f///////3///7/////f//f///v////8////////////3///7/////////3+//////9///+////v///3///7/////v///////////9/3/+/////////9////////f///v///////9///+///f/7////////////b///v/////////f///////3///7////////f///v/v//+////////////3///7///////3/3///////9//f+////////3/"
	.base64	"//7/////v///////v///9///+//////7//9////////f///v///////9///8/////7////////////f///v/////////f///////3///7////////f/+/v////+////////////3///7/////////3//////79///+////////3///7/////v///9///////9///+3////////9////////f///v/////7/9///+/////7//+/////////f///v/////////f////f//3///7////////f///v////+////////////3/9/7/////////3///v///9///+//////"
	.base64	"//3///7/////v///////////9+//+/////////9////////f///v//f////9///+//9//7////////////f///v///////+/f///////3///7/v//////f///v////+///////////33///7/////////3///////9///+////////3///7f////v/////////7/9///+/////////9////////f///v///////9///u/////7////////////f///v////3////f///////X///7////////f///v////+/////v//////3///7///7/////3///////9///+//"
	.base64	"//////39//7/////v///////////9///+/////////9/////3//f///v///////8///+/////7////////////f///v/////////f///7///3///7////////f///v////+/9//////////3/3/7/////////3///////9///+///7////3///7/////u///////////9///+/////////9//f/////f///v///////9///+/////7///////////9f///v/////////fv//////3///7////////f///v////+//////////+/3///7/////////3///////9//"
	.base64	"/+f///////3///5/////v///////////9///+/////+///9////////f//vv///////9///+/////7////////3///f///v/////////f///////3///7////////f/f/v////+///////7////3///7/////////3///////9///+////////3v//7/////v///////////9///+//3//////9/////f//f///v///////9///+/////7//v/////////f///v7////////f///////3///7//////9/f///v////+////////////3///7/////////3//3///"
	.base64	"/9///+/////+//3///7/////v///////////9///+/////////9/7//////f///v///////9///+////97///////////3f///v/////////f///////3///77///////f///v//+/+////////////3///7/////////X///////9///+////////3///7/////v////////9//9///+////////v9////////f///v///////9///+/////7///////+////f///v/////////f///////3/f/7////////f9//v////+////////////3///7//+//////3//"
	.base64	"/////9v//+////////3///7/////v/////3/////9///+/////////9////////f///v///////d///+/////7////7///////f///v/////////f///////3///7//////v/f///v////+////////////3///z/////////3//f////9///+////////3///7/////v///////////9//7+/////////9////////f///v///9///9///+/////7////////////f///v/////////X///////3///7//+/////f///v////+////////////3///7////////"
	.base64	"73///////9///+////////3///7/9///v////////3//9///+/////////9////////f/7/v///////9///++////7////////////f///v//////f//f///////3///7////////f///v////+//////9/////3/w=="
	.align 32
	.type	_ZTSN10primesieve16primesieve_errorE, @object
	.size	_ZTSN10primesieve16primesieve_errorE, 33
_ZTSN10primesieve16primesieve_errorE:
	.string	"N10primesieve16primesieve_errorE"
	.align 32
	.type	_ZN10primesieve9bitValuesE, @object
	.size	_ZN10primesieve9bitValuesE, 520
_ZN10primesieve9bitValuesE:
	.quad	7
	.quad	11
	.quad	13
	.quad	17
	.quad	19
	.quad	23
	.quad	29
	.quad	31
	.quad	37
	.quad	41
	.quad	43
	.quad	47
	.quad	49
	.quad	53
	.quad	59
	.quad	61
	.quad	67
	.quad	71
	.quad	73
	.quad	77
	.quad	79
	.quad	83
	.quad	89
	.quad	91
	.quad	97
	.quad	101
	.quad	103
	.quad	107
	.quad	109
	.quad	113
	.quad	119
	.quad	121
	.quad	127
	.quad	131
	.quad	133
	.quad	137
	.quad	139
	.quad	143
	.quad	149
	.quad	151
	.quad	157
	.quad	161
	.quad	163
	.quad	167
	.quad	169
	.quad	173
	.quad	179
	.quad	181
	.quad	187
	.quad	191
	.quad	193
	.quad	197
	.quad	199
	.quad	203
	.quad	209
	.quad	211
	.quad	217
	.quad	221
	.quad	223
	.quad	227
	.quad	229
	.quad	233
	.quad	239
	.quad	241
	.quad	0
	.align 64
	.type	_ZN12_GLOBAL__N_1L13byteBitValuesE, @object
	.size	_ZN12_GLOBAL__N_1L13byteBitValuesE, 4096
_ZN12_GLOBAL__N_1L13byteBitValuesE:
	.zero	16
	.value	7
	.zero	14
	.value	11
	.zero	14
	.value	7
	.value	11
	.zero	12
	.value	13
	.zero	14
	.value	7
	.value	13
	.zero	12
	.value	11
	.value	13
	.zero	12
	.value	7
	.value	11
	.value	13
	.zero	10
	.value	17
	.zero	14
	.value	7
	.value	17
	.zero	12
	.value	11
	.value	17
	.zero	12
	.value	7
	.value	11
	.value	17
	.zero	10
	.value	13
	.value	17
	.zero	12
	.value	7
	.value	13
	.value	17
	.zero	10
	.value	11
	.value	13
	.value	17
	.zero	10
	.value	7
	.value	11
	.value	13
	.value	17
	.zero	8
	.value	19
	.zero	14
	.value	7
	.value	19
	.zero	12
	.value	11
	.value	19
	.zero	12
	.value	7
	.value	11
	.value	19
	.zero	10
	.value	13
	.value	19
	.zero	12
	.value	7
	.value	13
	.value	19
	.zero	10
	.value	11
	.value	13
	.value	19
	.zero	10
	.value	7
	.value	11
	.value	13
	.value	19
	.zero	8
	.value	17
	.value	19
	.zero	12
	.value	7
	.value	17
	.value	19
	.zero	10
	.value	11
	.value	17
	.value	19
	.zero	10
	.value	7
	.value	11
	.value	17
	.value	19
	.zero	8
	.value	13
	.value	17
	.value	19
	.zero	10
	.value	7
	.value	13
	.value	17
	.value	19
	.zero	8
	.value	11
	.value	13
	.value	17
	.value	19
	.zero	8
	.value	7
	.value	11
	.value	13
	.value	17
	.value	19
	.zero	6
	.value	23
	.zero	14
	.value	7
	.value	23
	.zero	12
	.value	11
	.value	23
	.zero	12
	.value	7
	.value	11
	.value	23
	.zero	10
	.value	13
	.value	23
	.zero	12
	.value	7
	.value	13
	.value	23
	.zero	10
	.value	11
	.value	13
	.value	23
	.zero	10
	.value	7
	.value	11
	.value	13
	.value	23
	.zero	8
	.value	17
	.value	23
	.zero	12
	.value	7
	.value	17
	.value	23
	.zero	10
	.value	11
	.value	17
	.value	23
	.zero	10
	.value	7
	.value	11
	.value	17
	.value	23
	.zero	8
	.value	13
	.value	17
	.value	23
	.zero	10
	.value	7
	.value	13
	.value	17
	.value	23
	.zero	8
	.value	11
	.value	13
	.value	17
	.value	23
	.zero	8
	.value	7
	.value	11
	.value	13
	.value	17
	.value	23
	.zero	6
	.value	19
	.value	23
	.zero	12
	.value	7
	.value	19
	.value	23
	.zero	10
	.value	11
	.value	19
	.value	23
	.zero	10
	.value	7
	.value	11
	.value	19
	.value	23
	.zero	8
	.value	13
	.value	19
	.value	23
	.zero	10
	.value	7
	.value	13
	.value	19
	.value	23
	.zero	8
	.value	11
	.value	13
	.value	19
	.value	23
	.zero	8
	.value	7
	.value	11
	.value	13
	.value	19
	.value	23
	.zero	6
	.value	17
	.value	19
	.value	23
	.zero	10
	.value	7
	.value	17
	.value	19
	.value	23
	.zero	8
	.value	11
	.value	17
	.value	19
	.value	23
	.zero	8
	.value	7
	.value	11
	.value	17
	.value	19
	.value	23
	.zero	6
	.value	13
	.value	17
	.value	19
	.value	23
	.zero	8
	.value	7
	.value	13
	.value	17
	.value	19
	.value	23
	.zero	6
	.value	11
	.value	13
	.value	17
	.value	19
	.value	23
	.zero	6
	.value	7
	.value	11
	.value	13
	.value	17
	.value	19
	.value	23
	.zero	4
	.value	29
	.zero	14
	.value	7
	.value	29
	.zero	12
	.value	11
	.value	29
	.zero	12
	.value	7
	.value	11
	.value	29
	.zero	10
	.value	13
	.value	29
	.zero	12
	.value	7
	.value	13
	.value	29
	.zero	10
	.value	11
	.value	13
	.value	29
	.zero	10
	.value	7
	.value	11
	.value	13
	.value	29
	.zero	8
	.value	17
	.value	29
	.zero	12
	.value	7
	.value	17
	.value	29
	.zero	10
	.value	11
	.value	17
	.value	29
	.zero	10
	.value	7
	.value	11
	.value	17
	.value	29
	.zero	8
	.value	13
	.value	17
	.value	29
	.zero	10
	.value	7
	.value	13
	.value	17
	.value	29
	.zero	8
	.value	11
	.value	13
	.value	17
	.value	29
	.zero	8
	.value	7
	.value	11
	.value	13
	.value	17
	.value	29
	.zero	6
	.value	19
	.value	29
	.zero	12
	.value	7
	.value	19
	.value	29
	.zero	10
	.value	11
	.value	19
	.value	29
	.zero	10
	.value	7
	.value	11
	.value	19
	.value	29
	.zero	8
	.value	13
	.value	19
	.value	29
	.zero	10
	.value	7
	.value	13
	.value	19
	.value	29
	.zero	8
	.value	11
	.value	13
	.value	19
	.value	29
	.zero	8
	.value	7
	.value	11
	.value	13
	.value	19
	.value	29
	.zero	6
	.value	17
	.value	19
	.value	29
	.zero	10
	.value	7
	.value	17
	.value	19
	.value	29
	.zero	8
	.value	11
	.value	17
	.value	19
	.value	29
	.zero	8
	.value	7
	.value	11
	.value	17
	.value	19
	.value	29
	.zero	6
	.value	13
	.value	17
	.value	19
	.value	29
	.zero	8
	.value	7
	.value	13
	.value	17
	.value	19
	.value	29
	.zero	6
	.value	11
	.value	13
	.value	17
	.value	19
	.value	29
	.zero	6
	.value	7
	.value	11
	.value	13
	.value	17
	.value	19
	.value	29
	.zero	4
	.value	23
	.value	29
	.zero	12
	.value	7
	.value	23
	.value	29
	.zero	10
	.value	11
	.value	23
	.value	29
	.zero	10
	.value	7
	.value	11
	.value	23
	.value	29
	.zero	8
	.value	13
	.value	23
	.value	29
	.zero	10
	.value	7
	.value	13
	.value	23
	.value	29
	.zero	8
	.value	11
	.value	13
	.value	23
	.value	29
	.zero	8
	.value	7
	.value	11
	.value	13
	.value	23
	.value	29
	.zero	6
	.value	17
	.value	23
	.value	29
	.zero	10
	.value	7
	.value	17
	.value	23
	.value	29
	.zero	8
	.value	11
	.value	17
	.value	23
	.value	29
	.zero	8
	.value	7
	.value	11
	.value	17
	.value	23
	.value	29
	.zero	6
	.value	13
	.value	17
	.value	23
	.value	29
	.zero	8
	.value	7
	.value	13
	.value	17
	.value	23
	.value	29
	.zero	6
	.value	11
	.value	13
	.value	17
	.value	23
	.value	29
	.zero	6
	.value	7
	.value	11
	.value	13
	.value	17
	.value	23
	.value	29
	.zero	4
	.value	19
	.value	23
	.value	29
	.zero	10
	.value	7
	.value	19
	.value	23
	.value	29
	.zero	8
	.value	11
	.value	19
	.value	23
	.value	29
	.zero	8
	.value	7
	.value	11
	.value	19
	.value	23
	.value	29
	.zero	6
	.value	13
	.value	19
	.value	23
	.value	29
	.zero	8
	.value	7
	.value	13
	.value	19
	.value	23
	.value	29
	.zero	6
	.value	11
	.value	13
	.value	19
	.value	23
	.value	29
	.zero	6
	.value	7
	.value	11
	.value	13
	.value	19
	.value	23
	.value	29
	.zero	4
	.value	17
	.value	19
	.value	23
	.value	29
	.zero	8
	.value	7
	.value	17
	.value	19
	.value	23
	.value	29
	.zero	6
	.value	11
	.value	17
	.value	19
	.value	23
	.value	29
	.zero	6
	.value	7
	.value	11
	.value	17
	.value	19
	.value	23
	.value	29
	.zero	4
	.value	13
	.value	17
	.value	19
	.value	23
	.value	29
	.zero	6
	.value	7
	.value	13
	.value	17
	.value	19
	.value	23
	.value	29
	.zero	4
	.value	11
	.value	13
	.value	17
	.value	19
	.value	23
	.value	29
	.zero	4
	.value	7
	.value	11
	.value	13
	.value	17
	.value	19
	.value	23
	.value	29
	.zero	2
	.value	31
	.zero	14
	.value	7
	.value	31
	.zero	12
	.value	11
	.value	31
	.zero	12
	.value	7
	.value	11
	.value	31
	.zero	10
	.value	13
	.value	31
	.zero	12
	.value	7
	.value	13
	.value	31
	.zero	10
	.value	11
	.value	13
	.value	31
	.zero	10
	.value	7
	.value	11
	.value	13
	.value	31
	.zero	8
	.value	17
	.value	31
	.zero	12
	.value	7
	.value	17
	.value	31
	.zero	10
	.value	11
	.value	17
	.value	31
	.zero	10
	.value	7
	.value	11
	.value	17
	.value	31
	.zero	8
	.value	13
	.value	17
	.value	31
	.zero	10
	.value	7
	.value	13
	.value	17
	.value	31
	.zero	8
	.value	11
	.value	13
	.value	17
	.value	31
	.zero	8
	.value	7
	.value	11
	.value	13
	.value	17
	.value	31
	.zero	6
	.value	19
	.value	31
	.zero	12
	.value	7
	.value	19
	.value	31
	.zero	10
	.value	11
	.value	19
	.value	31
	.zero	10
	.value	7
	.value	11
	.value	19
	.value	31
	.zero	8
	.value	13
	.value	19
	.value	31
	.zero	10
	.value	7
	.value	13
	.value	19
	.value	31
	.zero	8
	.value	11
	.value	13
	.value	19
	.value	31
	.zero	8
	.value	7
	.value	11
	.value	13
	.value	19
	.value	31
	.zero	6
	.value	17
	.value	19
	.value	31
	.zero	10
	.value	7
	.value	17
	.value	19
	.value	31
	.zero	8
	.value	11
	.value	17
	.value	19
	.value	31
	.zero	8
	.value	7
	.value	11
	.value	17
	.value	19
	.value	31
	.zero	6
	.value	13
	.value	17
	.value	19
	.value	31
	.zero	8
	.value	7
	.value	13
	.value	17
	.value	19
	.value	31
	.zero	6
	.value	11
	.value	13
	.value	17
	.value	19
	.value	31
	.zero	6
	.value	7
	.value	11
	.value	13
	.value	17
	.value	19
	.value	31
	.zero	4
	.value	23
	.value	31
	.zero	12
	.value	7
	.value	23
	.value	31
	.zero	10
	.value	11
	.value	23
	.value	31
	.zero	10
	.value	7
	.value	11
	.value	23
	.value	31
	.zero	8
	.value	13
	.value	23
	.value	31
	.zero	10
	.value	7
	.value	13
	.value	23
	.value	31
	.zero	8
	.value	11
	.value	13
	.value	23
	.value	31
	.zero	8
	.value	7
	.value	11
	.value	13
	.value	23
	.value	31
	.zero	6
	.value	17
	.value	23
	.value	31
	.zero	10
	.value	7
	.value	17
	.value	23
	.value	31
	.zero	8
	.value	11
	.value	17
	.value	23
	.value	31
	.zero	8
	.value	7
	.value	11
	.value	17
	.value	23
	.value	31
	.zero	6
	.value	13
	.value	17
	.value	23
	.value	31
	.zero	8
	.value	7
	.value	13
	.value	17
	.value	23
	.value	31
	.zero	6
	.value	11
	.value	13
	.value	17
	.value	23
	.value	31
	.zero	6
	.value	7
	.value	11
	.value	13
	.value	17
	.value	23
	.value	31
	.zero	4
	.value	19
	.value	23
	.value	31
	.zero	10
	.value	7
	.value	19
	.value	23
	.value	31
	.zero	8
	.value	11
	.value	19
	.value	23
	.value	31
	.zero	8
	.value	7
	.value	11
	.value	19
	.value	23
	.value	31
	.zero	6
	.value	13
	.value	19
	.value	23
	.value	31
	.zero	8
	.value	7
	.value	13
	.value	19
	.value	23
	.value	31
	.zero	6
	.value	11
	.value	13
	.value	19
	.value	23
	.value	31
	.zero	6
	.value	7
	.value	11
	.value	13
	.value	19
	.value	23
	.value	31
	.zero	4
	.value	17
	.value	19
	.value	23
	.value	31
	.zero	8
	.value	7
	.value	17
	.value	19
	.value	23
	.value	31
	.zero	6
	.value	11
	.value	17
	.value	19
	.value	23
	.value	31
	.zero	6
	.value	7
	.value	11
	.value	17
	.value	19
	.value	23
	.value	31
	.zero	4
	.value	13
	.value	17
	.value	19
	.value	23
	.value	31
	.zero	6
	.value	7
	.value	13
	.value	17
	.value	19
	.value	23
	.value	31
	.zero	4
	.value	11
	.value	13
	.value	17
	.value	19
	.value	23
	.value	31
	.zero	4
	.value	7
	.value	11
	.value	13
	.value	17
	.value	19
	.value	23
	.value	31
	.zero	2
	.value	29
	.value	31
	.zero	12
	.value	7
	.value	29
	.value	31
	.zero	10
	.value	11
	.value	29
	.value	31
	.zero	10
	.value	7
	.value	11
	.value	29
	.value	31
	.zero	8
	.value	13
	.value	29
	.value	31
	.zero	10
	.value	7
	.value	13
	.value	29
	.value	31
	.zero	8
	.value	11
	.value	13
	.value	29
	.value	31
	.zero	8
	.value	7
	.value	11
	.value	13
	.value	29
	.value	31
	.zero	6
	.value	17
	.value	29
	.value	31
	.zero	10
	.value	7
	.value	17
	.value	29
	.value	31
	.zero	8
	.value	11
	.value	17
	.value	29
	.value	31
	.zero	8
	.value	7
	.value	11
	.value	17
	.value	29
	.value	31
	.zero	6
	.value	13
	.value	17
	.value	29
	.value	31
	.zero	8
	.value	7
	.value	13
	.value	17
	.value	29
	.value	31
	.zero	6
	.value	11
	.value	13
	.value	17
	.value	29
	.value	31
	.zero	6
	.value	7
	.value	11
	.value	13
	.value	17
	.value	29
	.value	31
	.zero	4
	.value	19
	.value	29
	.value	31
	.zero	10
	.value	7
	.value	19
	.value	29
	.value	31
	.zero	8
	.value	11
	.value	19
	.value	29
	.value	31
	.zero	8
	.value	7
	.value	11
	.value	19
	.value	29
	.value	31
	.zero	6
	.value	13
	.value	19
	.value	29
	.value	31
	.zero	8
	.value	7
	.value	13
	.value	19
	.value	29
	.value	31
	.zero	6
	.value	11
	.value	13
	.value	19
	.value	29
	.value	31
	.zero	6
	.value	7
	.value	11
	.value	13
	.value	19
	.value	29
	.value	31
	.zero	4
	.value	17
	.value	19
	.value	29
	.value	31
	.zero	8
	.value	7
	.value	17
	.value	19
	.value	29
	.value	31
	.zero	6
	.value	11
	.value	17
	.value	19
	.value	29
	.value	31
	.zero	6
	.value	7
	.value	11
	.value	17
	.value	19
	.value	29
	.value	31
	.zero	4
	.value	13
	.value	17
	.value	19
	.value	29
	.value	31
	.zero	6
	.value	7
	.value	13
	.value	17
	.value	19
	.value	29
	.value	31
	.zero	4
	.value	11
	.value	13
	.value	17
	.value	19
	.value	29
	.value	31
	.zero	4
	.value	7
	.value	11
	.value	13
	.value	17
	.value	19
	.value	29
	.value	31
	.zero	2
	.value	23
	.value	29
	.value	31
	.zero	10
	.value	7
	.value	23
	.value	29
	.value	31
	.zero	8
	.value	11
	.value	23
	.value	29
	.value	31
	.zero	8
	.value	7
	.value	11
	.value	23
	.value	29
	.value	31
	.zero	6
	.value	13
	.value	23
	.value	29
	.value	31
	.zero	8
	.value	7
	.value	13
	.value	23
	.value	29
	.value	31
	.zero	6
	.value	11
	.value	13
	.value	23
	.value	29
	.value	31
	.zero	6
	.value	7
	.value	11
	.value	13
	.value	23
	.value	29
	.value	31
	.zero	4
	.value	17
	.value	23
	.value	29
	.value	31
	.zero	8
	.value	7
	.value	17
	.value	23
	.value	29
	.value	31
	.zero	6
	.value	11
	.value	17
	.value	23
	.value	29
	.value	31
	.zero	6
	.value	7
	.value	11
	.value	17
	.value	23
	.value	29
	.value	31
	.zero	4
	.value	13
	.value	17
	.value	23
	.value	29
	.value	31
	.zero	6
	.value	7
	.value	13
	.value	17
	.value	23
	.value	29
	.value	31
	.zero	4
	.value	11
	.value	13
	.value	17
	.value	23
	.value	29
	.value	31
	.zero	4
	.value	7
	.value	11
	.value	13
	.value	17
	.value	23
	.value	29
	.value	31
	.zero	2
	.value	19
	.value	23
	.value	29
	.value	31
	.zero	8
	.value	7
	.value	19
	.value	23
	.value	29
	.value	31
	.zero	6
	.value	11
	.value	19
	.value	23
	.value	29
	.value	31
	.zero	6
	.value	7
	.value	11
	.value	19
	.value	23
	.value	29
	.value	31
	.zero	4
	.value	13
	.value	19
	.value	23
	.value	29
	.value	31
	.zero	6
	.value	7
	.value	13
	.value	19
	.value	23
	.value	29
	.value	31
	.zero	4
	.value	11
	.value	13
	.value	19
	.value	23
	.value	29
	.value	31
	.zero	4
	.value	7
	.value	11
	.value	13
	.value	19
	.value	23
	.value	29
	.value	31
	.zero	2
	.value	17
	.value	19
	.value	23
	.value	29
	.value	31
	.zero	6
	.value	7
	.value	17
	.value	19
	.value	23
	.value	29
	.value	31
	.zero	4
	.value	11
	.value	17
	.value	19
	.value	23
	.value	29
	.value	31
	.zero	4
	.value	7
	.value	11
	.value	17
	.value	19
	.value	23
	.value	29
	.value	31
	.zero	2
	.value	13
	.value	17
	.value	19
	.value	23
	.value	29
	.value	31
	.zero	4
	.value	7
	.value	13
	.value	17
	.value	19
	.value	23
	.value	29
	.value	31
	.zero	2
	.value	11
	.value	13
	.value	17
	.value	19
	.value	23
	.value	29
	.value	31
	.zero	2
	.value	7
	.value	11
	.value	13
	.value	17
	.value	19
	.value	23
	.value	29
	.value	31
	.align 32
	.type	DIGITS_100, @object
	.size	DIGITS_100, 200
DIGITS_100:
	.ascii	"000102030405060708091011121314151617181920212223242526272829"
	.ascii	"303132333435363738394041424344454647484950515253545556575859"
	.ascii	"606162636465666768697071727374757677787980818283848586878889"
	.ascii	"90919293949596979899"
	.local	buffer_primi_char
	.comm	buffer_primi_char,2097152,32
	.section	.data.rel.ro.local,"aw"
	.align 8
	.type	_ZTVN10primesieve10EratMediumE, @object
	.size	_ZTVN10primesieve10EratMediumE, 40
_ZTVN10primesieve10EratMediumE:
	.quad	0
	.quad	_ZTIN10primesieve10EratMediumE
	.quad	_ZN10primesieve10EratMediumD1Ev
	.quad	_ZN10primesieve10EratMediumD0Ev
	.quad	_ZN10primesieve10EratMedium17storeSievingPrimeEmmm
	.align 8
	.type	_ZTVN10primesieve7EratBigE, @object
	.size	_ZTVN10primesieve7EratBigE, 40
_ZTVN10primesieve7EratBigE:
	.quad	0
	.quad	_ZTIN10primesieve7EratBigE
	.quad	_ZN10primesieve7EratBigD1Ev
	.quad	_ZN10primesieve7EratBigD0Ev
	.quad	_ZN10primesieve7EratBig17storeSievingPrimeEmmm
	.align 8
	.type	_ZTVN10primesieve9EratSmallE, @object
	.size	_ZTVN10primesieve9EratSmallE, 40
_ZTVN10primesieve9EratSmallE:
	.quad	0
	.quad	_ZTIN10primesieve9EratSmallE
	.quad	_ZN10primesieve9EratSmallD1Ev
	.quad	_ZN10primesieve9EratSmallD0Ev
	.quad	_ZN10primesieve9EratSmall17storeSievingPrimeEmmm
	.section	.rodata
	.align 32
	.type	_ZN12_GLOBAL__N_1L11smallPrimesE, @object
	.size	_ZN12_GLOBAL__N_1L11smallPrimesE, 1024
_ZN12_GLOBAL__N_1L11smallPrimesE:
	.quad	2
	.quad	3
	.quad	5
	.quad	7
	.quad	11
	.quad	13
	.quad	17
	.quad	19
	.quad	23
	.quad	29
	.quad	31
	.quad	37
	.quad	41
	.quad	43
	.quad	47
	.quad	53
	.quad	59
	.quad	61
	.quad	67
	.quad	71
	.quad	73
	.quad	79
	.quad	83
	.quad	89
	.quad	97
	.quad	101
	.quad	103
	.quad	107
	.quad	109
	.quad	113
	.quad	127
	.quad	131
	.quad	137
	.quad	139
	.quad	149
	.quad	151
	.quad	157
	.quad	163
	.quad	167
	.quad	173
	.quad	179
	.quad	181
	.quad	191
	.quad	193
	.quad	197
	.quad	199
	.quad	211
	.quad	223
	.quad	227
	.quad	229
	.quad	233
	.quad	239
	.quad	241
	.quad	251
	.quad	257
	.quad	263
	.quad	269
	.quad	271
	.quad	277
	.quad	281
	.quad	283
	.quad	293
	.quad	307
	.quad	311
	.quad	313
	.quad	317
	.quad	331
	.quad	337
	.quad	347
	.quad	349
	.quad	353
	.quad	359
	.quad	367
	.quad	373
	.quad	379
	.quad	383
	.quad	389
	.quad	397
	.quad	401
	.quad	409
	.quad	419
	.quad	421
	.quad	431
	.quad	433
	.quad	439
	.quad	443
	.quad	449
	.quad	457
	.quad	461
	.quad	463
	.quad	467
	.quad	479
	.quad	487
	.quad	491
	.quad	499
	.quad	503
	.quad	509
	.quad	521
	.quad	523
	.quad	541
	.quad	547
	.quad	557
	.quad	563
	.quad	569
	.quad	571
	.quad	577
	.quad	587
	.quad	593
	.quad	599
	.quad	601
	.quad	607
	.quad	613
	.quad	617
	.quad	619
	.quad	631
	.quad	641
	.quad	643
	.quad	647
	.quad	653
	.quad	659
	.quad	661
	.quad	673
	.quad	677
	.quad	683
	.quad	691
	.quad	701
	.quad	709
	.quad	719
	.align 32
	.type	_ZN12_GLOBAL__N_1L7primePiE, @object
	.size	_ZN12_GLOBAL__N_1L7primePiE, 720
_ZN12_GLOBAL__N_1L7primePiE:
	.base64	"AAABAgIDAwQEBAQFBQYGBgYHBwgICAgJCQkJCQkKCgsLCwsLCwwMDAwNDQ4ODg4PDw8PDw8QEBAQEBARERISEhISEhMTExMUFBUVFRUVFRYWFhYXFxcXFxcYGBgYGBgYGBkZGRkaGhsbGxscHB0dHR0eHh4eHh4eHh4eHh4eHh8fHx8gICAgICAhISIiIiIiIiIiIiIjIyQkJCQkJCUlJSUlJSYmJiYnJycnJycoKCgoKCgpKSoqKioqKioqKiorKywsLCwtLS4uLi4uLi4uLi4uLi8vLy8vLy8vLy8vLzAwMDAxMTIyMjIzMzMzMzM0NDU1NTU1NTU1NTU2NjY2"
	.ascii	"6677777788888899::::::;;;;<<==========>>>>>>>>>>>>>>????@@AA"
	.ascii	"AABBBBBBBBBBBBBBCCCCCCDDDDDDDDDDEEFFFFGGGGGGHHHHHHHHIIIIIIJJ"
	.ascii	"JJJJKKKKLLLLLLMMMMMMMMNNNNOOOOOOOOPPPPPPPPPPQQRRRRRRRRRRSSTT"
	.ascii	"TTTTUUUUVVVVVVWWWWWWWWXXXXYYZZZZ[[[[[[[[[[[[\\\\\\\\\\\\\\\\"
	.ascii	"]]]]^^^^^^^^____``````aaaaaaaaaaaabbccccccccccccccccccdddddd"
	.ascii	"eeeeeeeeeeffffffgggggghhiiiiiijjjjjjjjjjkkkkkkllllllmmnnnnnn"
	.ascii	"ooooooppppqqrrrrrrrrrrrrssssssssssttuuuuvvvvvvwwwwwwxxyyyyyy"
	.ascii	"yyyyyyzzzz{{{{{{||||||||}}}}}}}}}}~~~~~~~~\177\177\177\177\177"
	.ascii	"\177\177\177\177\177\200"
	.align 32
	.type	_ZN10primesieve5WheelILi210ELi48ELi10EXadL_ZNS_12wheel210InitEEEE13wheelOffsets_E, @object
	.size	_ZN10primesieve5WheelILi210ELi48ELi10EXadL_ZNS_12wheel210InitEEEE13wheelOffsets_E, 240
_ZN10primesieve5WheelILi210ELi48ELi10EXadL_ZNS_12wheel210InitEEEE13wheelOffsets_E:
	.quad	0
	.quad	336
	.quad	0
	.quad	0
	.quad	0
	.quad	0
	.quad	0
	.quad	0
	.quad	0
	.quad	0
	.quad	0
	.quad	48
	.quad	0
	.quad	96
	.quad	0
	.quad	0
	.quad	0
	.quad	144
	.quad	0
	.quad	192
	.quad	0
	.quad	0
	.quad	0
	.quad	240
	.quad	0
	.quad	0
	.quad	0
	.quad	0
	.quad	0
	.quad	288
	.align 32
	.type	_ZN10primesieve12wheel210InitE, @object
	.size	_ZN10primesieve12wheel210InitE, 420
_ZN10primesieve12wheel210InitE:
	.byte	1
	.byte	0
	.byte	0
	.byte	0
	.byte	9
	.byte	1
	.byte	8
	.byte	1
	.byte	7
	.byte	1
	.byte	6
	.byte	1
	.byte	5
	.byte	1
	.byte	4
	.byte	1
	.byte	3
	.byte	1
	.byte	2
	.byte	1
	.byte	1
	.byte	1
	.byte	0
	.byte	1
	.byte	1
	.byte	2
	.byte	0
	.byte	2
	.byte	3
	.byte	3
	.byte	2
	.byte	3
	.byte	1
	.byte	3
	.byte	0
	.byte	3
	.byte	1
	.byte	4
	.byte	0
	.byte	4
	.byte	3
	.byte	5
	.byte	2
	.byte	5
	.byte	1
	.byte	5
	.byte	0
	.byte	5
	.byte	5
	.byte	6
	.byte	4
	.byte	6
	.byte	3
	.byte	6
	.byte	2
	.byte	6
	.byte	1
	.byte	6
	.byte	0
	.byte	6
	.byte	1
	.byte	7
	.byte	0
	.byte	7
	.byte	5
	.byte	8
	.byte	4
	.byte	8
	.byte	3
	.byte	8
	.byte	2
	.byte	8
	.byte	1
	.byte	8
	.byte	0
	.byte	8
	.byte	3
	.byte	9
	.byte	2
	.byte	9
	.byte	1
	.byte	9
	.byte	0
	.byte	9
	.byte	1
	.byte	10
	.byte	0
	.byte	10
	.byte	3
	.byte	11
	.byte	2
	.byte	11
	.byte	1
	.byte	11
	.byte	0
	.byte	11
	.byte	5
	.byte	12
	.byte	4
	.byte	12
	.byte	3
	.byte	12
	.byte	2
	.byte	12
	.byte	1
	.byte	12
	.byte	0
	.byte	12
	.byte	5
	.byte	13
	.byte	4
	.byte	13
	.byte	3
	.byte	13
	.byte	2
	.byte	13
	.byte	1
	.byte	13
	.byte	0
	.byte	13
	.byte	1
	.byte	14
	.byte	0
	.byte	14
	.byte	5
	.byte	15
	.byte	4
	.byte	15
	.byte	3
	.byte	15
	.byte	2
	.byte	15
	.byte	1
	.byte	15
	.byte	0
	.byte	15
	.byte	3
	.byte	16
	.byte	2
	.byte	16
	.byte	1
	.byte	16
	.byte	0
	.byte	16
	.byte	1
	.byte	17
	.byte	0
	.byte	17
	.byte	5
	.byte	18
	.byte	4
	.byte	18
	.byte	3
	.byte	18
	.byte	2
	.byte	18
	.byte	1
	.byte	18
	.byte	0
	.byte	18
	.byte	3
	.byte	19
	.byte	2
	.byte	19
	.byte	1
	.byte	19
	.byte	0
	.byte	19
	.byte	5
	.byte	20
	.byte	4
	.byte	20
	.byte	3
	.byte	20
	.byte	2
	.byte	20
	.byte	1
	.byte	20
	.byte	0
	.byte	20
	.byte	7
	.byte	21
	.byte	6
	.byte	21
	.byte	5
	.byte	21
	.byte	4
	.byte	21
	.byte	3
	.byte	21
	.byte	2
	.byte	21
	.byte	1
	.byte	21
	.byte	0
	.byte	21
	.byte	3
	.byte	22
	.byte	2
	.byte	22
	.byte	1
	.byte	22
	.byte	0
	.byte	22
	.byte	1
	.byte	23
	.byte	0
	.byte	23
	.byte	3
	.byte	24
	.byte	2
	.byte	24
	.byte	1
	.byte	24
	.byte	0
	.byte	24
	.byte	1
	.byte	25
	.byte	0
	.byte	25
	.byte	3
	.byte	26
	.byte	2
	.byte	26
	.byte	1
	.byte	26
	.byte	0
	.byte	26
	.byte	7
	.byte	27
	.byte	6
	.byte	27
	.byte	5
	.byte	27
	.byte	4
	.byte	27
	.byte	3
	.byte	27
	.byte	2
	.byte	27
	.byte	1
	.byte	27
	.byte	0
	.byte	27
	.byte	5
	.byte	28
	.byte	4
	.byte	28
	.byte	3
	.byte	28
	.byte	2
	.byte	28
	.byte	1
	.byte	28
	.byte	0
	.byte	28
	.byte	3
	.byte	29
	.byte	2
	.byte	29
	.byte	1
	.byte	29
	.byte	0
	.byte	29
	.byte	5
	.byte	30
	.byte	4
	.byte	30
	.byte	3
	.byte	30
	.byte	2
	.byte	30
	.byte	1
	.byte	30
	.byte	0
	.byte	30
	.byte	1
	.byte	31
	.byte	0
	.byte	31
	.byte	3
	.byte	32
	.byte	2
	.byte	32
	.byte	1
	.byte	32
	.byte	0
	.byte	32
	.byte	5
	.byte	33
	.byte	4
	.byte	33
	.byte	3
	.byte	33
	.byte	2
	.byte	33
	.byte	1
	.byte	33
	.byte	0
	.byte	33
	.byte	1
	.byte	34
	.byte	0
	.byte	34
	.byte	5
	.byte	35
	.byte	4
	.byte	35
	.byte	3
	.byte	35
	.byte	2
	.byte	35
	.byte	1
	.byte	35
	.byte	0
	.byte	35
	.byte	5
	.byte	36
	.byte	4
	.byte	36
	.byte	3
	.byte	36
	.byte	2
	.byte	36
	.byte	1
	.byte	36
	.byte	0
	.byte	36
	.byte	3
	.byte	37
	.byte	2
	.byte	37
	.byte	1
	.byte	37
	.byte	0
	.byte	37
	.byte	1
	.byte	38
	.byte	0
	.byte	38
	.byte	3
	.byte	39
	.byte	2
	.byte	39
	.byte	1
	.byte	39
	.byte	0
	.byte	39
	.byte	5
	.byte	40
	.byte	4
	.byte	40
	.byte	3
	.byte	40
	.byte	2
	.byte	40
	.byte	1
	.byte	40
	.byte	0
	.byte	40
	.byte	1
	.byte	41
	.byte	0
	.byte	41
	.byte	5
	.byte	42
	.byte	4
	.byte	42
	.byte	3
	.byte	42
	.byte	2
	.byte	42
	.byte	1
	.byte	42
	.byte	0
	.byte	42
	.byte	3
	.byte	43
	.byte	2
	.byte	43
	.byte	1
	.byte	43
	.byte	0
	.byte	43
	.byte	1
	.byte	44
	.byte	0
	.byte	44
	.byte	3
	.byte	45
	.byte	2
	.byte	45
	.byte	1
	.byte	45
	.byte	0
	.byte	45
	.byte	1
	.byte	46
	.byte	0
	.byte	46
	.byte	9
	.byte	47
	.byte	8
	.byte	47
	.byte	7
	.byte	47
	.byte	6
	.byte	47
	.byte	5
	.byte	47
	.byte	4
	.byte	47
	.byte	3
	.byte	47
	.byte	2
	.byte	47
	.byte	1
	.byte	47
	.byte	0
	.byte	47
	.align 32
	.type	_ZN10primesieve5WheelILi30ELi8ELi6EXadL_ZNS_11wheel30InitEEEE13wheelOffsets_E, @object
	.size	_ZN10primesieve5WheelILi30ELi8ELi6EXadL_ZNS_11wheel30InitEEEE13wheelOffsets_E, 240
_ZN10primesieve5WheelILi30ELi8ELi6EXadL_ZNS_11wheel30InitEEEE13wheelOffsets_E:
	.quad	0
	.quad	56
	.quad	0
	.quad	0
	.quad	0
	.quad	0
	.quad	0
	.quad	0
	.quad	0
	.quad	0
	.quad	0
	.quad	8
	.quad	0
	.quad	16
	.quad	0
	.quad	0
	.quad	0
	.quad	24
	.quad	0
	.quad	32
	.quad	0
	.quad	0
	.quad	0
	.quad	40
	.quad	0
	.quad	0
	.quad	0
	.quad	0
	.quad	0
	.quad	48
	.align 32
	.type	_ZN10primesieve11wheel30InitE, @object
	.size	_ZN10primesieve11wheel30InitE, 60
_ZN10primesieve11wheel30InitE:
	.byte	1
	.byte	0
	.byte	0
	.byte	0
	.byte	5
	.byte	1
	.byte	4
	.byte	1
	.byte	3
	.byte	1
	.byte	2
	.byte	1
	.byte	1
	.byte	1
	.byte	0
	.byte	1
	.byte	3
	.byte	2
	.byte	2
	.byte	2
	.byte	1
	.byte	2
	.byte	0
	.byte	2
	.byte	1
	.byte	3
	.byte	0
	.byte	3
	.byte	3
	.byte	4
	.byte	2
	.byte	4
	.byte	1
	.byte	4
	.byte	0
	.byte	4
	.byte	1
	.byte	5
	.byte	0
	.byte	5
	.byte	3
	.byte	6
	.byte	2
	.byte	6
	.byte	1
	.byte	6
	.byte	0
	.byte	6
	.byte	5
	.byte	7
	.byte	4
	.byte	7
	.byte	3
	.byte	7
	.byte	2
	.byte	7
	.byte	1
	.byte	7
	.byte	0
	.byte	7
	.align 32
	.type	_ZN12_GLOBAL__N_1L7wheel30E.lto_priv.1, @object
	.size	_ZN12_GLOBAL__N_1L7wheel30E.lto_priv.1, 2048
_ZN12_GLOBAL__N_1L7wheel30E.lto_priv.1:
	.base64	"AAYKDBASFhw="
	.base64	"AAECAgMEBQY="
	.base64	"/u/3f7/7/d8="
	.zero	8
	.base64	"AAQGCgwQFhg="
	.base64	"AAEBAgMEBQY="
	.base64	"7/d/v/v93/4="
	.zero	8
	.base64	"AAIGCAwSFBo="
	.base64	"AAABAgMEBQY="
	.base64	"93+/+/3f/u8="
	.zero	8
	.base64	"AAQGChASGBw="
	.base64	"AAECAwQFBgc="
	.base64	"f7/7/d/+7/c="
	.zero	8
	.base64	"AAIGDA4UGBo="
	.base64	"AAECAwQFBgY="
	.base64	"v/v93/7v938="
	.zero	8
	.base64	"AAQKDBIWGBw="
	.base64	"AAECAwQFBQY="
	.base64	"+/3f/u/3f78="
	.zero	8
	.base64	"AAYIDhIUGBo="
	.base64	"AAECAwQEBQY="
	.base64	"/d/+7/d/v/s="
	.zero	8
	.base64	"AAIIDA4SFBg="
	.base64	"AAECAwMEBQY="
	.base64	"3/7v93+/+/0="
	.zero	8
	.base64	"AAYKDBASFhw="
	.base64	"AAIDBAYGCAo="
	.base64	"/fd/3/6/++8="
	.zero	8
	.base64	"AAQGCgwQFhg="
	.base64	"AAECBAQGCAk="
	.base64	"93/f/r/77/0="
	.zero	8
	.base64	"AAIGCAwSFBo="
	.base64	"AAEDAwUHCAo="
	.base64	"f9/+v/vv/fc="
	.zero	8
	.base64	"AAQGChASGBw="
	.base64	"AAICBAYHCQo="
	.base64	"3/6/++/9938="
	.zero	8
	.base64	"AAIGDA4UGBo="
	.base64	"AAACBAUHCAk="
	.base64	"/r/77/33f98="
	.zero	8
	.base64	"AAQKDBIWGBw="
	.base64	"AAIEBQcICQs="
	.base64	"v/vv/fd/3/4="
	.zero	8
	.base64	"AAYIDhIUGBo="
	.base64	"AAIDBQYHCQk="
	.base64	"++/993/f/r8="
	.zero	8
	.base64	"AAIIDA4SFBg="
	.base64	"AAEDBAUHBwk="
	.base64	"7/33f9/+v/s="
	.zero	8
	.base64	"AAYKDBASFhw="
	.base64	"AAIEBQcICQw="
	.base64	"+3/f7/3+v/c="
	.zero	8
	.base64	"AAQGCgwQFhg="
	.base64	"AAIDBQYHCgs="
	.base64	"f9/v/f6/9/s="
	.zero	8
	.base64	"AAIGCAwSFBo="
	.base64	"AAEDBAUICQs="
	.base64	"3+/9/r/3+38="
	.zero	8
	.base64	"AAQGChASGBw="
	.base64	"AAIDBAcICgw="
	.base64	"7/3+v/f7f98="
	.zero	8
	.base64	"AAIGDA4UGBo="
	.base64	"AAECBQYICgs="
	.base64	"/f6/9/t/3+8="
	.zero	8
	.base64	"AAQKDBIWGBw="
	.base64	"AAEEBQcJCgw="
	.base64	"/r/3+3/f7/0="
	.zero	8
	.base64	"AAYIDhIUGBo="
	.base64	"AAMEBggJCww="
	.base64	"v/f7f9/v/f4="
	.zero	8
	.base64	"AAIIDA4SFBg="
	.base64	"AAEDBQYICQo="
	.base64	"9/t/3+/9/r8="
	.zero	8
	.base64	"AAYKDBASFhw="
	.base64	"AAMGBwkKDBA="
	.base64	"97/+/e/ff/s="
	.zero	8
	.base64	"AAQGCgwQFhg="
	.base64	"AAMEBgcJDQ4="
	.base64	"v/79799/+/c="
	.zero	8
	.base64	"AAIGCAwSFBo="
	.base64	"AAEDBAYKCw4="
	.base64	"/v3v33/7978="
	.zero	8
	.base64	"AAQGChASGBw="
	.base64	"AAIDBQkKDRA="
	.base64	"/e/ff/v3v/4="
	.zero	8
	.base64	"AAIGDA4UGBo="
	.base64	"AAEDBwgLDg8="
	.base64	"799/+/e//v0="
	.zero	8
	.base64	"AAQKDBIWGBw="
	.base64	"AAIGBwoNDhA="
	.base64	"33/797/+/e8="
	.zero	8
	.base64	"AAYIDhIUGBo="
	.base64	"AAQFCAsMDg8="
	.base64	"f/v3v/79798="
	.zero	8
	.base64	"AAIIDA4SFBg="
	.base64	"AAEEBwgKCw0="
	.base64	"+/e//v3v338="
	.zero	8
	.base64	"AAYKDBASFhw="
	.base64	"AAQGCAoLDhI="
	.base64	"7/u//t9/9/0="
	.zero	8
	.base64	"AAQGCgwQFhg="
	.base64	"AAIEBgcKDg8="
	.base64	"+7/+33/3/e8="
	.zero	8
	.base64	"AAIGCAwSFBo="
	.base64	"AAIEBQgMDRE="
	.base64	"v/7ff/f97/s="
	.zero	8
	.base64	"AAQGChASGBw="
	.base64	"AAIDBgoLDxE="
	.base64	"/t9/9/3v+78="
	.zero	8
	.base64	"AAIGDA4UGBo="
	.base64	"AAEECAkNDxE="
	.base64	"33/3/e/7v/4="
	.zero	8
	.base64	"AAQKDBIWGBw="
	.base64	"AAMHCAwOEBI="
	.base64	"f/f97/u//t8="
	.zero	8
	.base64	"AAYIDhIUGBo="
	.base64	"AAQFCQsNDxA="
	.base64	"9/3v+7/+338="
	.zero	8
	.base64	"AAIIDA4SFBg="
	.base64	"AAEFBwkLDA8="
	.base64	"/e/7v/7ff/c="
	.zero	8
	.base64	"AAYKDBASFhw="
	.base64	"AAUICQwOERY="
	.base64	"3/37v3/37/4="
	.zero	8
	.base64	"AAQGCgwQFhg="
	.base64	"AAMEBwkMERI="
	.base64	"/fu/f/fv/t8="
	.zero	8
	.base64	"AAIGCAwSFBo="
	.base64	"AAEEBgkODxQ="
	.base64	"+79/9+/+3/0="
	.zero	8
	.base64	"AAQGChASGBw="
	.base64	"AAMFCA0OExY="
	.base64	"v3/37/7f/fs="
	.zero	8
	.base64	"AAIGDA4UGBo="
	.base64	"AAIFCgsQExQ="
	.base64	"f/fv/t/9+78="
	.zero	8
	.base64	"AAQKDBIWGBw="
	.base64	"AAMICQ4REhU="
	.base64	"9+/+3/37v38="
	.zero	8
	.base64	"AAYIDhIUGBo="
	.base64	"AAUGCw4PEhQ="
	.base64	"7/7f/fu/f/c="
	.zero	8
	.base64	"AAIIDA4SFBg="
	.base64	"AAEGCQoNDxI="
	.base64	"/t/9+79/9+8="
	.zero	8
	.base64	"AAYKDBASFhw="
	.base64	"AAYKDBASFhs="
	.base64	"v9/v9/v9/n8="
	.zero	8
	.base64	"AAQGCgwQFhg="
	.base64	"AAQGCgwQFRc="
	.base64	"3+/3+/3+f78="
	.zero	8
	.base64	"AAIGCAwSFBo="
	.base64	"AAIGCAwRExk="
	.base64	"7/f7/f5/v98="
	.zero	8
	.base64	"AAQGChASGBw="
	.base64	"AAQGCg8RFxs="
	.base64	"9/v9/n+/3+8="
	.zero	8
	.base64	"AAIGDA4UGBo="
	.base64	"AAIGCw0TFxk="
	.base64	"+/3+f7/f7/c="
	.zero	8
	.base64	"AAQKDBIWGBw="
	.base64	"AAQJCxEVFxs="
	.base64	"/f5/v9/v9/s="
	.zero	8
	.base64	"AAYIDhIUGBo="
	.base64	"AAUHDRETFxk="
	.base64	"/n+/3+/3+/0="
	.zero	8
	.base64	"AAIIDA4SFBg="
	.base64	"AAIIDA4SFBg="
	.base64	"f7/f7/f7/f4="
	.zero	8
	.base64	"AAYKDBASFhw="
	.base64	"AAEBAQEBAQE="
	.base64	"f/79+/fv378="
	.zero	8
	.base64	"AAQGCgwQFhg="
	.base64	"AAAAAAAAAAA="
	.base64	"/v379+/fv38="
	.zero	8
	.base64	"AAIGCAwSFBo="
	.base64	"AAAAAAAAAAE="
	.base64	"/fv379+/f/4="
	.zero	8
	.base64	"AAQGChASGBw="
	.base64	"AAAAAAAAAQE="
	.base64	"+/fv379//v0="
	.zero	8
	.base64	"AAIGDA4UGBo="
	.base64	"AAAAAAABAQE="
	.base64	"9+/fv3/+/fs="
	.zero	8
	.base64	"AAQKDBIWGBw="
	.base64	"AAAAAAEBAQE="
	.base64	"79+/f/79+/c="
	.zero	8
	.base64	"AAYIDhIUGBo="
	.base64	"AAAAAQEBAQE="
	.base64	"379//v379+8="
	.zero	8
	.base64	"AAIIDA4SFBg="
	.base64	"AAABAQEBAQE="
	.base64	"v3/+/fv3798="
	.zero	8
	.align 32
	.type	_ZN12_GLOBAL__N_1L14wheel30ResidueE, @object
	.size	_ZN12_GLOBAL__N_1L14wheel30ResidueE, 64
_ZN12_GLOBAL__N_1L14wheel30ResidueE:
	.base64	"BwcHBwcHBwcLCwsLCwsLCw0NDQ0NDQ0NERERERERERETExMTExMTExcXFxcXFxcXHR0dHR0dHR0BAQEBAQEBAQ=="
	.align 32
	.type	_ZN12_GLOBAL__N_1L7wheel30E.lto_priv.0, @object
	.size	_ZN12_GLOBAL__N_1L7wheel30E.lto_priv.0, 2048
_ZN12_GLOBAL__N_1L7wheel30E.lto_priv.0:
	.base64	"AAYKDBASFhw="
	.base64	"AAECAgMEBQY="
	.base64	"/u/3f7/7/d8="
	.zero	8
	.base64	"AAQGCgwQFhg="
	.base64	"AAEBAgMEBQY="
	.base64	"7/d/v/v93/4="
	.zero	8
	.base64	"AAIGCAwSFBo="
	.base64	"AAABAgMEBQY="
	.base64	"93+/+/3f/u8="
	.zero	8
	.base64	"AAQGChASGBw="
	.base64	"AAECAwQFBgc="
	.base64	"f7/7/d/+7/c="
	.zero	8
	.base64	"AAIGDA4UGBo="
	.base64	"AAECAwQFBgY="
	.base64	"v/v93/7v938="
	.zero	8
	.base64	"AAQKDBIWGBw="
	.base64	"AAECAwQFBQY="
	.base64	"+/3f/u/3f78="
	.zero	8
	.base64	"AAYIDhIUGBo="
	.base64	"AAECAwQEBQY="
	.base64	"/d/+7/d/v/s="
	.zero	8
	.base64	"AAIIDA4SFBg="
	.base64	"AAECAwMEBQY="
	.base64	"3/7v93+/+/0="
	.zero	8
	.base64	"AAYKDBASFhw="
	.base64	"AAIDBAYGCAo="
	.base64	"/fd/3/6/++8="
	.zero	8
	.base64	"AAQGCgwQFhg="
	.base64	"AAECBAQGCAk="
	.base64	"93/f/r/77/0="
	.zero	8
	.base64	"AAIGCAwSFBo="
	.base64	"AAEDAwUHCAo="
	.base64	"f9/+v/vv/fc="
	.zero	8
	.base64	"AAQGChASGBw="
	.base64	"AAICBAYHCQo="
	.base64	"3/6/++/9938="
	.zero	8
	.base64	"AAIGDA4UGBo="
	.base64	"AAACBAUHCAk="
	.base64	"/r/77/33f98="
	.zero	8
	.base64	"AAQKDBIWGBw="
	.base64	"AAIEBQcICQs="
	.base64	"v/vv/fd/3/4="
	.zero	8
	.base64	"AAYIDhIUGBo="
	.base64	"AAIDBQYHCQk="
	.base64	"++/993/f/r8="
	.zero	8
	.base64	"AAIIDA4SFBg="
	.base64	"AAEDBAUHBwk="
	.base64	"7/33f9/+v/s="
	.zero	8
	.base64	"AAYKDBASFhw="
	.base64	"AAIEBQcICQw="
	.base64	"+3/f7/3+v/c="
	.zero	8
	.base64	"AAQGCgwQFhg="
	.base64	"AAIDBQYHCgs="
	.base64	"f9/v/f6/9/s="
	.zero	8
	.base64	"AAIGCAwSFBo="
	.base64	"AAEDBAUICQs="
	.base64	"3+/9/r/3+38="
	.zero	8
	.base64	"AAQGChASGBw="
	.base64	"AAIDBAcICgw="
	.base64	"7/3+v/f7f98="
	.zero	8
	.base64	"AAIGDA4UGBo="
	.base64	"AAECBQYICgs="
	.base64	"/f6/9/t/3+8="
	.zero	8
	.base64	"AAQKDBIWGBw="
	.base64	"AAEEBQcJCgw="
	.base64	"/r/3+3/f7/0="
	.zero	8
	.base64	"AAYIDhIUGBo="
	.base64	"AAMEBggJCww="
	.base64	"v/f7f9/v/f4="
	.zero	8
	.base64	"AAIIDA4SFBg="
	.base64	"AAEDBQYICQo="
	.base64	"9/t/3+/9/r8="
	.zero	8
	.base64	"AAYKDBASFhw="
	.base64	"AAMGBwkKDBA="
	.base64	"97/+/e/ff/s="
	.zero	8
	.base64	"AAQGCgwQFhg="
	.base64	"AAMEBgcJDQ4="
	.base64	"v/79799/+/c="
	.zero	8
	.base64	"AAIGCAwSFBo="
	.base64	"AAEDBAYKCw4="
	.base64	"/v3v33/7978="
	.zero	8
	.base64	"AAQGChASGBw="
	.base64	"AAIDBQkKDRA="
	.base64	"/e/ff/v3v/4="
	.zero	8
	.base64	"AAIGDA4UGBo="
	.base64	"AAEDBwgLDg8="
	.base64	"799/+/e//v0="
	.zero	8
	.base64	"AAQKDBIWGBw="
	.base64	"AAIGBwoNDhA="
	.base64	"33/797/+/e8="
	.zero	8
	.base64	"AAYIDhIUGBo="
	.base64	"AAQFCAsMDg8="
	.base64	"f/v3v/79798="
	.zero	8
	.base64	"AAIIDA4SFBg="
	.base64	"AAEEBwgKCw0="
	.base64	"+/e//v3v338="
	.zero	8
	.base64	"AAYKDBASFhw="
	.base64	"AAQGCAoLDhI="
	.base64	"7/u//t9/9/0="
	.zero	8
	.base64	"AAQGCgwQFhg="
	.base64	"AAIEBgcKDg8="
	.base64	"+7/+33/3/e8="
	.zero	8
	.base64	"AAIGCAwSFBo="
	.base64	"AAIEBQgMDRE="
	.base64	"v/7ff/f97/s="
	.zero	8
	.base64	"AAQGChASGBw="
	.base64	"AAIDBgoLDxE="
	.base64	"/t9/9/3v+78="
	.zero	8
	.base64	"AAIGDA4UGBo="
	.base64	"AAEECAkNDxE="
	.base64	"33/3/e/7v/4="
	.zero	8
	.base64	"AAQKDBIWGBw="
	.base64	"AAMHCAwOEBI="
	.base64	"f/f97/u//t8="
	.zero	8
	.base64	"AAYIDhIUGBo="
	.base64	"AAQFCQsNDxA="
	.base64	"9/3v+7/+338="
	.zero	8
	.base64	"AAIIDA4SFBg="
	.base64	"AAEFBwkLDA8="
	.base64	"/e/7v/7ff/c="
	.zero	8
	.base64	"AAYKDBASFhw="
	.base64	"AAUICQwOERY="
	.base64	"3/37v3/37/4="
	.zero	8
	.base64	"AAQGCgwQFhg="
	.base64	"AAMEBwkMERI="
	.base64	"/fu/f/fv/t8="
	.zero	8
	.base64	"AAIGCAwSFBo="
	.base64	"AAEEBgkODxQ="
	.base64	"+79/9+/+3/0="
	.zero	8
	.base64	"AAQGChASGBw="
	.base64	"AAMFCA0OExY="
	.base64	"v3/37/7f/fs="
	.zero	8
	.base64	"AAIGDA4UGBo="
	.base64	"AAIFCgsQExQ="
	.base64	"f/fv/t/9+78="
	.zero	8
	.base64	"AAQKDBIWGBw="
	.base64	"AAMICQ4REhU="
	.base64	"9+/+3/37v38="
	.zero	8
	.base64	"AAYIDhIUGBo="
	.base64	"AAUGCw4PEhQ="
	.base64	"7/7f/fu/f/c="
	.zero	8
	.base64	"AAIIDA4SFBg="
	.base64	"AAEGCQoNDxI="
	.base64	"/t/9+79/9+8="
	.zero	8
	.base64	"AAYKDBASFhw="
	.base64	"AAYKDBASFhs="
	.base64	"v9/v9/v9/n8="
	.zero	8
	.base64	"AAQGCgwQFhg="
	.base64	"AAQGCgwQFRc="
	.base64	"3+/3+/3+f78="
	.zero	8
	.base64	"AAIGCAwSFBo="
	.base64	"AAIGCAwRExk="
	.base64	"7/f7/f5/v98="
	.zero	8
	.base64	"AAQGChASGBw="
	.base64	"AAQGCg8RFxs="
	.base64	"9/v9/n+/3+8="
	.zero	8
	.base64	"AAIGDA4UGBo="
	.base64	"AAIGCw0TFxk="
	.base64	"+/3+f7/f7/c="
	.zero	8
	.base64	"AAQKDBIWGBw="
	.base64	"AAQJCxEVFxs="
	.base64	"/f5/v9/v9/s="
	.zero	8
	.base64	"AAYIDhIUGBo="
	.base64	"AAUHDRETFxk="
	.base64	"/n+/3+/3+/0="
	.zero	8
	.base64	"AAIIDA4SFBg="
	.base64	"AAIIDA4SFBg="
	.base64	"f7/f7/f7/f4="
	.zero	8
	.base64	"AAYKDBASFhw="
	.base64	"AAEBAQEBAQE="
	.base64	"f/79+/fv378="
	.zero	8
	.base64	"AAQGCgwQFhg="
	.base64	"AAAAAAAAAAA="
	.base64	"/v379+/fv38="
	.zero	8
	.base64	"AAIGCAwSFBo="
	.base64	"AAAAAAAAAAE="
	.base64	"/fv379+/f/4="
	.zero	8
	.base64	"AAQGChASGBw="
	.base64	"AAAAAAAAAQE="
	.base64	"+/fv379//v0="
	.zero	8
	.base64	"AAIGDA4UGBo="
	.base64	"AAAAAAABAQE="
	.base64	"9+/fv3/+/fs="
	.zero	8
	.base64	"AAQKDBIWGBw="
	.base64	"AAAAAAEBAQE="
	.base64	"79+/f/79+/c="
	.zero	8
	.base64	"AAYIDhIUGBo="
	.base64	"AAAAAQEBAQE="
	.base64	"379//v379+8="
	.zero	8
	.base64	"AAIIDA4SFBg="
	.base64	"AAABAQEBAQE="
	.base64	"v3/+/fv3798="
	.zero	8
	.align 32
	.type	_ZN12_GLOBAL__N_1L8wheel210E, @object
	.size	_ZN12_GLOBAL__N_1L8wheel210E, 3072
_ZN12_GLOBAL__N_1L8wheel210E:
	.byte	-2
	.byte	10
	.byte	2
	.zero	1
	.long	1
	.byte	-9
	.byte	2
	.byte	0
	.zero	1
	.long	2
	.byte	127
	.byte	4
	.byte	1
	.zero	1
	.long	3
	.byte	-65
	.byte	2
	.byte	1
	.zero	1
	.long	4
	.byte	-5
	.byte	4
	.byte	1
	.zero	1
	.long	5
	.byte	-3
	.byte	6
	.byte	1
	.zero	1
	.long	6
	.byte	-33
	.byte	2
	.byte	1
	.zero	1
	.long	7
	.byte	-2
	.byte	6
	.byte	1
	.zero	1
	.long	8
	.byte	-17
	.byte	4
	.byte	1
	.zero	1
	.long	9
	.byte	-9
	.byte	2
	.byte	0
	.zero	1
	.long	10
	.byte	127
	.byte	4
	.byte	1
	.zero	1
	.long	11
	.byte	-65
	.byte	6
	.byte	2
	.zero	1
	.long	12
	.byte	-3
	.byte	6
	.byte	1
	.zero	1
	.long	13
	.byte	-33
	.byte	2
	.byte	1
	.zero	1
	.long	14
	.byte	-2
	.byte	6
	.byte	1
	.zero	1
	.long	15
	.byte	-17
	.byte	4
	.byte	1
	.zero	1
	.long	16
	.byte	-9
	.byte	2
	.byte	0
	.zero	1
	.long	17
	.byte	127
	.byte	6
	.byte	2
	.zero	1
	.long	18
	.byte	-5
	.byte	4
	.byte	1
	.zero	1
	.long	19
	.byte	-3
	.byte	6
	.byte	1
	.zero	1
	.long	20
	.byte	-33
	.byte	8
	.byte	2
	.zero	1
	.long	21
	.byte	-17
	.byte	4
	.byte	1
	.zero	1
	.long	22
	.byte	-9
	.byte	2
	.byte	0
	.zero	1
	.long	23
	.byte	127
	.byte	4
	.byte	1
	.zero	1
	.long	24
	.byte	-65
	.byte	2
	.byte	1
	.zero	1
	.long	25
	.byte	-5
	.byte	4
	.byte	1
	.zero	1
	.long	26
	.byte	-3
	.byte	8
	.byte	2
	.zero	1
	.long	27
	.byte	-2
	.byte	6
	.byte	1
	.zero	1
	.long	28
	.byte	-17
	.byte	4
	.byte	1
	.zero	1
	.long	29
	.byte	-9
	.byte	6
	.byte	1
	.zero	1
	.long	30
	.byte	-65
	.byte	2
	.byte	1
	.zero	1
	.long	31
	.byte	-5
	.byte	4
	.byte	1
	.zero	1
	.long	32
	.byte	-3
	.byte	6
	.byte	1
	.zero	1
	.long	33
	.byte	-33
	.byte	2
	.byte	1
	.zero	1
	.long	34
	.byte	-2
	.byte	6
	.byte	1
	.zero	1
	.long	35
	.byte	-17
	.byte	6
	.byte	1
	.zero	1
	.long	36
	.byte	127
	.byte	4
	.byte	1
	.zero	1
	.long	37
	.byte	-65
	.byte	2
	.byte	1
	.zero	1
	.long	38
	.byte	-5
	.byte	4
	.byte	1
	.zero	1
	.long	39
	.byte	-3
	.byte	6
	.byte	1
	.zero	1
	.long	40
	.byte	-33
	.byte	2
	.byte	1
	.zero	1
	.long	41
	.byte	-2
	.byte	6
	.byte	1
	.zero	1
	.long	42
	.byte	-17
	.byte	4
	.byte	1
	.zero	1
	.long	43
	.byte	-9
	.byte	2
	.byte	0
	.zero	1
	.long	44
	.byte	127
	.byte	4
	.byte	1
	.zero	1
	.long	45
	.byte	-65
	.byte	2
	.byte	1
	.zero	1
	.long	46
	.byte	-5
	.byte	10
	.byte	2
	.zero	1
	.long	47
	.byte	-33
	.byte	2
	.byte	1
	.zero	1
	.long	0
	.byte	-3
	.byte	10
	.byte	3
	.zero	1
	.long	49
	.byte	127
	.byte	2
	.byte	1
	.zero	1
	.long	50
	.byte	-33
	.byte	4
	.byte	2
	.zero	1
	.long	51
	.byte	-2
	.byte	2
	.byte	0
	.zero	1
	.long	52
	.byte	-65
	.byte	4
	.byte	2
	.zero	1
	.long	53
	.byte	-5
	.byte	6
	.byte	2
	.zero	1
	.long	54
	.byte	-17
	.byte	2
	.byte	1
	.zero	1
	.long	55
	.byte	-3
	.byte	6
	.byte	2
	.zero	1
	.long	56
	.byte	-9
	.byte	4
	.byte	1
	.zero	1
	.long	57
	.byte	127
	.byte	2
	.byte	1
	.zero	1
	.long	58
	.byte	-33
	.byte	4
	.byte	2
	.zero	1
	.long	59
	.byte	-2
	.byte	6
	.byte	2
	.zero	1
	.long	60
	.byte	-5
	.byte	6
	.byte	2
	.zero	1
	.long	61
	.byte	-17
	.byte	2
	.byte	1
	.zero	1
	.long	62
	.byte	-3
	.byte	6
	.byte	2
	.zero	1
	.long	63
	.byte	-9
	.byte	4
	.byte	1
	.zero	1
	.long	64
	.byte	127
	.byte	2
	.byte	1
	.zero	1
	.long	65
	.byte	-33
	.byte	6
	.byte	2
	.zero	1
	.long	66
	.byte	-65
	.byte	4
	.byte	2
	.zero	1
	.long	67
	.byte	-5
	.byte	6
	.byte	2
	.zero	1
	.long	68
	.byte	-17
	.byte	8
	.byte	3
	.zero	1
	.long	69
	.byte	-9
	.byte	4
	.byte	1
	.zero	1
	.long	70
	.byte	127
	.byte	2
	.byte	1
	.zero	1
	.long	71
	.byte	-33
	.byte	4
	.byte	2
	.zero	1
	.long	72
	.byte	-2
	.byte	2
	.byte	0
	.zero	1
	.long	73
	.byte	-65
	.byte	4
	.byte	2
	.zero	1
	.long	74
	.byte	-5
	.byte	8
	.byte	3
	.zero	1
	.long	75
	.byte	-3
	.byte	6
	.byte	2
	.zero	1
	.long	76
	.byte	-9
	.byte	4
	.byte	1
	.zero	1
	.long	77
	.byte	127
	.byte	6
	.byte	3
	.zero	1
	.long	78
	.byte	-2
	.byte	2
	.byte	0
	.zero	1
	.long	79
	.byte	-65
	.byte	4
	.byte	2
	.zero	1
	.long	80
	.byte	-5
	.byte	6
	.byte	2
	.zero	1
	.long	81
	.byte	-17
	.byte	2
	.byte	1
	.zero	1
	.long	82
	.byte	-3
	.byte	6
	.byte	2
	.zero	1
	.long	83
	.byte	-9
	.byte	6
	.byte	2
	.zero	1
	.long	84
	.byte	-33
	.byte	4
	.byte	2
	.zero	1
	.long	85
	.byte	-2
	.byte	2
	.byte	0
	.zero	1
	.long	86
	.byte	-65
	.byte	4
	.byte	2
	.zero	1
	.long	87
	.byte	-5
	.byte	6
	.byte	2
	.zero	1
	.long	88
	.byte	-17
	.byte	2
	.byte	1
	.zero	1
	.long	89
	.byte	-3
	.byte	6
	.byte	2
	.zero	1
	.long	90
	.byte	-9
	.byte	4
	.byte	1
	.zero	1
	.long	91
	.byte	127
	.byte	2
	.byte	1
	.zero	1
	.long	92
	.byte	-33
	.byte	4
	.byte	2
	.zero	1
	.long	93
	.byte	-2
	.byte	2
	.byte	0
	.zero	1
	.long	94
	.byte	-65
	.byte	10
	.byte	4
	.zero	1
	.long	95
	.byte	-17
	.byte	2
	.byte	1
	.zero	1
	.long	48
	.byte	-5
	.byte	10
	.byte	4
	.zero	1
	.long	97
	.byte	-33
	.byte	2
	.byte	1
	.zero	1
	.long	98
	.byte	-17
	.byte	4
	.byte	2
	.zero	1
	.long	99
	.byte	-3
	.byte	2
	.byte	1
	.zero	1
	.long	100
	.byte	-2
	.byte	4
	.byte	1
	.zero	1
	.long	101
	.byte	-65
	.byte	6
	.byte	3
	.zero	1
	.long	102
	.byte	-9
	.byte	2
	.byte	1
	.zero	1
	.long	103
	.byte	-5
	.byte	6
	.byte	2
	.zero	1
	.long	104
	.byte	127
	.byte	4
	.byte	2
	.zero	1
	.long	105
	.byte	-33
	.byte	2
	.byte	1
	.zero	1
	.long	106
	.byte	-17
	.byte	4
	.byte	2
	.zero	1
	.long	107
	.byte	-3
	.byte	6
	.byte	2
	.zero	1
	.long	108
	.byte	-65
	.byte	6
	.byte	3
	.zero	1
	.long	109
	.byte	-9
	.byte	2
	.byte	1
	.zero	1
	.long	110
	.byte	-5
	.byte	6
	.byte	2
	.zero	1
	.long	111
	.byte	127
	.byte	4
	.byte	2
	.zero	1
	.long	112
	.byte	-33
	.byte	2
	.byte	1
	.zero	1
	.long	113
	.byte	-17
	.byte	6
	.byte	3
	.zero	1
	.long	114
	.byte	-2
	.byte	4
	.byte	1
	.zero	1
	.long	115
	.byte	-65
	.byte	6
	.byte	3
	.zero	1
	.long	116
	.byte	-9
	.byte	8
	.byte	3
	.zero	1
	.long	117
	.byte	127
	.byte	4
	.byte	2
	.zero	1
	.long	118
	.byte	-33
	.byte	2
	.byte	1
	.zero	1
	.long	119
	.byte	-17
	.byte	4
	.byte	2
	.zero	1
	.long	120
	.byte	-3
	.byte	2
	.byte	1
	.zero	1
	.long	121
	.byte	-2
	.byte	4
	.byte	1
	.zero	1
	.long	122
	.byte	-65
	.byte	8
	.byte	4
	.zero	1
	.long	123
	.byte	-5
	.byte	6
	.byte	2
	.zero	1
	.long	124
	.byte	127
	.byte	4
	.byte	2
	.zero	1
	.long	125
	.byte	-33
	.byte	6
	.byte	3
	.zero	1
	.long	126
	.byte	-3
	.byte	2
	.byte	1
	.zero	1
	.long	127
	.byte	-2
	.byte	4
	.byte	1
	.zero	1
	.long	128
	.byte	-65
	.byte	6
	.byte	3
	.zero	1
	.long	129
	.byte	-9
	.byte	2
	.byte	1
	.zero	1
	.long	130
	.byte	-5
	.byte	6
	.byte	2
	.zero	1
	.long	131
	.byte	127
	.byte	6
	.byte	3
	.zero	1
	.long	132
	.byte	-17
	.byte	4
	.byte	2
	.zero	1
	.long	133
	.byte	-3
	.byte	2
	.byte	1
	.zero	1
	.long	134
	.byte	-2
	.byte	4
	.byte	1
	.zero	1
	.long	135
	.byte	-65
	.byte	6
	.byte	3
	.zero	1
	.long	136
	.byte	-9
	.byte	2
	.byte	1
	.zero	1
	.long	137
	.byte	-5
	.byte	6
	.byte	2
	.zero	1
	.long	138
	.byte	127
	.byte	4
	.byte	2
	.zero	1
	.long	139
	.byte	-33
	.byte	2
	.byte	1
	.zero	1
	.long	140
	.byte	-17
	.byte	4
	.byte	2
	.zero	1
	.long	141
	.byte	-3
	.byte	2
	.byte	1
	.zero	1
	.long	142
	.byte	-2
	.byte	10
	.byte	4
	.zero	1
	.long	143
	.byte	-9
	.byte	2
	.byte	1
	.zero	1
	.long	96
	.byte	-9
	.byte	10
	.byte	6
	.zero	1
	.long	145
	.byte	-2
	.byte	2
	.byte	1
	.zero	1
	.long	146
	.byte	-3
	.byte	4
	.byte	2
	.zero	1
	.long	147
	.byte	-17
	.byte	2
	.byte	1
	.zero	1
	.long	148
	.byte	-33
	.byte	4
	.byte	2
	.zero	1
	.long	149
	.byte	127
	.byte	6
	.byte	4
	.zero	1
	.long	150
	.byte	-5
	.byte	2
	.byte	1
	.zero	1
	.long	151
	.byte	-9
	.byte	6
	.byte	3
	.zero	1
	.long	152
	.byte	-65
	.byte	4
	.byte	3
	.zero	1
	.long	153
	.byte	-2
	.byte	2
	.byte	1
	.zero	1
	.long	154
	.byte	-3
	.byte	4
	.byte	2
	.zero	1
	.long	155
	.byte	-17
	.byte	6
	.byte	3
	.zero	1
	.long	156
	.byte	127
	.byte	6
	.byte	4
	.zero	1
	.long	157
	.byte	-5
	.byte	2
	.byte	1
	.zero	1
	.long	158
	.byte	-9
	.byte	6
	.byte	3
	.zero	1
	.long	159
	.byte	-65
	.byte	4
	.byte	3
	.zero	1
	.long	160
	.byte	-2
	.byte	2
	.byte	1
	.zero	1
	.long	161
	.byte	-3
	.byte	6
	.byte	3
	.zero	1
	.long	162
	.byte	-33
	.byte	4
	.byte	2
	.zero	1
	.long	163
	.byte	127
	.byte	6
	.byte	4
	.zero	1
	.long	164
	.byte	-5
	.byte	8
	.byte	4
	.zero	1
	.long	165
	.byte	-65
	.byte	4
	.byte	3
	.zero	1
	.long	166
	.byte	-2
	.byte	2
	.byte	1
	.zero	1
	.long	167
	.byte	-3
	.byte	4
	.byte	2
	.zero	1
	.long	168
	.byte	-17
	.byte	2
	.byte	1
	.zero	1
	.long	169
	.byte	-33
	.byte	4
	.byte	2
	.zero	1
	.long	170
	.byte	127
	.byte	8
	.byte	5
	.zero	1
	.long	171
	.byte	-9
	.byte	6
	.byte	3
	.zero	1
	.long	172
	.byte	-65
	.byte	4
	.byte	3
	.zero	1
	.long	173
	.byte	-2
	.byte	6
	.byte	3
	.zero	1
	.long	174
	.byte	-17
	.byte	2
	.byte	1
	.zero	1
	.long	175
	.byte	-33
	.byte	4
	.byte	2
	.zero	1
	.long	176
	.byte	127
	.byte	6
	.byte	4
	.zero	1
	.long	177
	.byte	-5
	.byte	2
	.byte	1
	.zero	1
	.long	178
	.byte	-9
	.byte	6
	.byte	3
	.zero	1
	.long	179
	.byte	-65
	.byte	6
	.byte	4
	.zero	1
	.long	180
	.byte	-3
	.byte	4
	.byte	2
	.zero	1
	.long	181
	.byte	-17
	.byte	2
	.byte	1
	.zero	1
	.long	182
	.byte	-33
	.byte	4
	.byte	2
	.zero	1
	.long	183
	.byte	127
	.byte	6
	.byte	4
	.zero	1
	.long	184
	.byte	-5
	.byte	2
	.byte	1
	.zero	1
	.long	185
	.byte	-9
	.byte	6
	.byte	3
	.zero	1
	.long	186
	.byte	-65
	.byte	4
	.byte	3
	.zero	1
	.long	187
	.byte	-2
	.byte	2
	.byte	1
	.zero	1
	.long	188
	.byte	-3
	.byte	4
	.byte	2
	.zero	1
	.long	189
	.byte	-17
	.byte	2
	.byte	1
	.zero	1
	.long	190
	.byte	-33
	.byte	10
	.byte	6
	.zero	1
	.long	191
	.byte	-5
	.byte	2
	.byte	1
	.zero	1
	.long	144
	.byte	-17
	.byte	10
	.byte	6
	.zero	1
	.long	193
	.byte	-65
	.byte	2
	.byte	2
	.zero	1
	.long	194
	.byte	-2
	.byte	4
	.byte	2
	.zero	1
	.long	195
	.byte	-33
	.byte	2
	.byte	1
	.zero	1
	.long	196
	.byte	127
	.byte	4
	.byte	3
	.zero	1
	.long	197
	.byte	-9
	.byte	6
	.byte	4
	.zero	1
	.long	198
	.byte	-3
	.byte	2
	.byte	1
	.zero	1
	.long	199
	.byte	-17
	.byte	6
	.byte	4
	.zero	1
	.long	200
	.byte	-5
	.byte	4
	.byte	2
	.zero	1
	.long	201
	.byte	-65
	.byte	2
	.byte	2
	.zero	1
	.long	202
	.byte	-2
	.byte	4
	.byte	2
	.zero	1
	.long	203
	.byte	-33
	.byte	6
	.byte	4
	.zero	1
	.long	204
	.byte	-9
	.byte	6
	.byte	4
	.zero	1
	.long	205
	.byte	-3
	.byte	2
	.byte	1
	.zero	1
	.long	206
	.byte	-17
	.byte	6
	.byte	4
	.zero	1
	.long	207
	.byte	-5
	.byte	4
	.byte	2
	.zero	1
	.long	208
	.byte	-65
	.byte	2
	.byte	2
	.zero	1
	.long	209
	.byte	-2
	.byte	6
	.byte	3
	.zero	1
	.long	210
	.byte	127
	.byte	4
	.byte	3
	.zero	1
	.long	211
	.byte	-9
	.byte	6
	.byte	4
	.zero	1
	.long	212
	.byte	-3
	.byte	8
	.byte	5
	.zero	1
	.long	213
	.byte	-5
	.byte	4
	.byte	2
	.zero	1
	.long	214
	.byte	-65
	.byte	2
	.byte	2
	.zero	1
	.long	215
	.byte	-2
	.byte	4
	.byte	2
	.zero	1
	.long	216
	.byte	-33
	.byte	2
	.byte	1
	.zero	1
	.long	217
	.byte	127
	.byte	4
	.byte	3
	.zero	1
	.long	218
	.byte	-9
	.byte	8
	.byte	5
	.zero	1
	.long	219
	.byte	-17
	.byte	6
	.byte	4
	.zero	1
	.long	220
	.byte	-5
	.byte	4
	.byte	2
	.zero	1
	.long	221
	.byte	-65
	.byte	6
	.byte	4
	.zero	1
	.long	222
	.byte	-33
	.byte	2
	.byte	1
	.zero	1
	.long	223
	.byte	127
	.byte	4
	.byte	3
	.zero	1
	.long	224
	.byte	-9
	.byte	6
	.byte	4
	.zero	1
	.long	225
	.byte	-3
	.byte	2
	.byte	1
	.zero	1
	.long	226
	.byte	-17
	.byte	6
	.byte	4
	.zero	1
	.long	227
	.byte	-5
	.byte	6
	.byte	4
	.zero	1
	.long	228
	.byte	-2
	.byte	4
	.byte	2
	.zero	1
	.long	229
	.byte	-33
	.byte	2
	.byte	1
	.zero	1
	.long	230
	.byte	127
	.byte	4
	.byte	3
	.zero	1
	.long	231
	.byte	-9
	.byte	6
	.byte	4
	.zero	1
	.long	232
	.byte	-3
	.byte	2
	.byte	1
	.zero	1
	.long	233
	.byte	-17
	.byte	6
	.byte	4
	.zero	1
	.long	234
	.byte	-5
	.byte	4
	.byte	2
	.zero	1
	.long	235
	.byte	-65
	.byte	2
	.byte	2
	.zero	1
	.long	236
	.byte	-2
	.byte	4
	.byte	2
	.zero	1
	.long	237
	.byte	-33
	.byte	2
	.byte	1
	.zero	1
	.long	238
	.byte	127
	.byte	10
	.byte	7
	.zero	1
	.long	239
	.byte	-3
	.byte	2
	.byte	1
	.zero	1
	.long	192
	.byte	-33
	.byte	10
	.byte	8
	.zero	1
	.long	241
	.byte	-5
	.byte	2
	.byte	1
	.zero	1
	.long	242
	.byte	-65
	.byte	4
	.byte	3
	.zero	1
	.long	243
	.byte	127
	.byte	2
	.byte	2
	.zero	1
	.long	244
	.byte	-9
	.byte	4
	.byte	3
	.zero	1
	.long	245
	.byte	-17
	.byte	6
	.byte	5
	.zero	1
	.long	246
	.byte	-2
	.byte	2
	.byte	1
	.zero	1
	.long	247
	.byte	-33
	.byte	6
	.byte	5
	.zero	1
	.long	248
	.byte	-3
	.byte	4
	.byte	3
	.zero	1
	.long	249
	.byte	-5
	.byte	2
	.byte	1
	.zero	1
	.long	250
	.byte	-65
	.byte	4
	.byte	3
	.zero	1
	.long	251
	.byte	127
	.byte	6
	.byte	5
	.zero	1
	.long	252
	.byte	-17
	.byte	6
	.byte	5
	.zero	1
	.long	253
	.byte	-2
	.byte	2
	.byte	1
	.zero	1
	.long	254
	.byte	-33
	.byte	6
	.byte	5
	.zero	1
	.long	255
	.byte	-3
	.byte	4
	.byte	3
	.zero	1
	.long	256
	.byte	-5
	.byte	2
	.byte	1
	.zero	1
	.long	257
	.byte	-65
	.byte	6
	.byte	5
	.zero	1
	.long	258
	.byte	-9
	.byte	4
	.byte	3
	.zero	1
	.long	259
	.byte	-17
	.byte	6
	.byte	5
	.zero	1
	.long	260
	.byte	-2
	.byte	8
	.byte	6
	.zero	1
	.long	261
	.byte	-3
	.byte	4
	.byte	3
	.zero	1
	.long	262
	.byte	-5
	.byte	2
	.byte	1
	.zero	1
	.long	263
	.byte	-65
	.byte	4
	.byte	3
	.zero	1
	.long	264
	.byte	127
	.byte	2
	.byte	2
	.zero	1
	.long	265
	.byte	-9
	.byte	4
	.byte	3
	.zero	1
	.long	266
	.byte	-17
	.byte	8
	.byte	6
	.zero	1
	.long	267
	.byte	-33
	.byte	6
	.byte	5
	.zero	1
	.long	268
	.byte	-3
	.byte	4
	.byte	3
	.zero	1
	.long	269
	.byte	-5
	.byte	6
	.byte	4
	.zero	1
	.long	270
	.byte	127
	.byte	2
	.byte	2
	.zero	1
	.long	271
	.byte	-9
	.byte	4
	.byte	3
	.zero	1
	.long	272
	.byte	-17
	.byte	6
	.byte	5
	.zero	1
	.long	273
	.byte	-2
	.byte	2
	.byte	1
	.zero	1
	.long	274
	.byte	-33
	.byte	6
	.byte	5
	.zero	1
	.long	275
	.byte	-3
	.byte	6
	.byte	4
	.zero	1
	.long	276
	.byte	-65
	.byte	4
	.byte	3
	.zero	1
	.long	277
	.byte	127
	.byte	2
	.byte	2
	.zero	1
	.long	278
	.byte	-9
	.byte	4
	.byte	3
	.zero	1
	.long	279
	.byte	-17
	.byte	6
	.byte	5
	.zero	1
	.long	280
	.byte	-2
	.byte	2
	.byte	1
	.zero	1
	.long	281
	.byte	-33
	.byte	6
	.byte	5
	.zero	1
	.long	282
	.byte	-3
	.byte	4
	.byte	3
	.zero	1
	.long	283
	.byte	-5
	.byte	2
	.byte	1
	.zero	1
	.long	284
	.byte	-65
	.byte	4
	.byte	3
	.zero	1
	.long	285
	.byte	127
	.byte	2
	.byte	2
	.zero	1
	.long	286
	.byte	-9
	.byte	10
	.byte	8
	.zero	1
	.long	287
	.byte	-2
	.byte	2
	.byte	1
	.zero	1
	.long	240
	.byte	-65
	.byte	10
	.byte	10
	.zero	1
	.long	289
	.byte	-17
	.byte	2
	.byte	2
	.zero	1
	.long	290
	.byte	-9
	.byte	4
	.byte	4
	.zero	1
	.long	291
	.byte	-5
	.byte	2
	.byte	2
	.zero	1
	.long	292
	.byte	-3
	.byte	4
	.byte	4
	.zero	1
	.long	293
	.byte	-2
	.byte	6
	.byte	5
	.zero	1
	.long	294
	.byte	127
	.byte	2
	.byte	2
	.zero	1
	.long	295
	.byte	-65
	.byte	6
	.byte	6
	.zero	1
	.long	296
	.byte	-33
	.byte	4
	.byte	4
	.zero	1
	.long	297
	.byte	-17
	.byte	2
	.byte	2
	.zero	1
	.long	298
	.byte	-9
	.byte	4
	.byte	4
	.zero	1
	.long	299
	.byte	-5
	.byte	6
	.byte	6
	.zero	1
	.long	300
	.byte	-2
	.byte	6
	.byte	5
	.zero	1
	.long	301
	.byte	127
	.byte	2
	.byte	2
	.zero	1
	.long	302
	.byte	-65
	.byte	6
	.byte	6
	.zero	1
	.long	303
	.byte	-33
	.byte	4
	.byte	4
	.zero	1
	.long	304
	.byte	-17
	.byte	2
	.byte	2
	.zero	1
	.long	305
	.byte	-9
	.byte	6
	.byte	6
	.zero	1
	.long	306
	.byte	-3
	.byte	4
	.byte	4
	.zero	1
	.long	307
	.byte	-2
	.byte	6
	.byte	5
	.zero	1
	.long	308
	.byte	127
	.byte	8
	.byte	8
	.zero	1
	.long	309
	.byte	-33
	.byte	4
	.byte	4
	.zero	1
	.long	310
	.byte	-17
	.byte	2
	.byte	2
	.zero	1
	.long	311
	.byte	-9
	.byte	4
	.byte	4
	.zero	1
	.long	312
	.byte	-5
	.byte	2
	.byte	2
	.zero	1
	.long	313
	.byte	-3
	.byte	4
	.byte	4
	.zero	1
	.long	314
	.byte	-2
	.byte	8
	.byte	7
	.zero	1
	.long	315
	.byte	-65
	.byte	6
	.byte	6
	.zero	1
	.long	316
	.byte	-33
	.byte	4
	.byte	4
	.zero	1
	.long	317
	.byte	-17
	.byte	6
	.byte	6
	.zero	1
	.long	318
	.byte	-5
	.byte	2
	.byte	2
	.zero	1
	.long	319
	.byte	-3
	.byte	4
	.byte	4
	.zero	1
	.long	320
	.byte	-2
	.byte	6
	.byte	5
	.zero	1
	.long	321
	.byte	127
	.byte	2
	.byte	2
	.zero	1
	.long	322
	.byte	-65
	.byte	6
	.byte	6
	.zero	1
	.long	323
	.byte	-33
	.byte	6
	.byte	6
	.zero	1
	.long	324
	.byte	-9
	.byte	4
	.byte	4
	.zero	1
	.long	325
	.byte	-5
	.byte	2
	.byte	2
	.zero	1
	.long	326
	.byte	-3
	.byte	4
	.byte	4
	.zero	1
	.long	327
	.byte	-2
	.byte	6
	.byte	5
	.zero	1
	.long	328
	.byte	127
	.byte	2
	.byte	2
	.zero	1
	.long	329
	.byte	-65
	.byte	6
	.byte	6
	.zero	1
	.long	330
	.byte	-33
	.byte	4
	.byte	4
	.zero	1
	.long	331
	.byte	-17
	.byte	2
	.byte	2
	.zero	1
	.long	332
	.byte	-9
	.byte	4
	.byte	4
	.zero	1
	.long	333
	.byte	-5
	.byte	2
	.byte	2
	.zero	1
	.long	334
	.byte	-3
	.byte	10
	.byte	9
	.zero	1
	.long	335
	.byte	127
	.byte	2
	.byte	2
	.zero	1
	.long	288
	.byte	127
	.byte	10
	.byte	1
	.zero	1
	.long	337
	.byte	-3
	.byte	2
	.byte	0
	.zero	1
	.long	338
	.byte	-5
	.byte	4
	.byte	0
	.zero	1
	.long	339
	.byte	-9
	.byte	2
	.byte	0
	.zero	1
	.long	340
	.byte	-17
	.byte	4
	.byte	0
	.zero	1
	.long	341
	.byte	-33
	.byte	6
	.byte	0
	.zero	1
	.long	342
	.byte	-65
	.byte	2
	.byte	0
	.zero	1
	.long	343
	.byte	127
	.byte	6
	.byte	1
	.zero	1
	.long	344
	.byte	-2
	.byte	4
	.byte	0
	.zero	1
	.long	345
	.byte	-3
	.byte	2
	.byte	0
	.zero	1
	.long	346
	.byte	-5
	.byte	4
	.byte	0
	.zero	1
	.long	347
	.byte	-9
	.byte	6
	.byte	0
	.zero	1
	.long	348
	.byte	-33
	.byte	6
	.byte	0
	.zero	1
	.long	349
	.byte	-65
	.byte	2
	.byte	0
	.zero	1
	.long	350
	.byte	127
	.byte	6
	.byte	1
	.zero	1
	.long	351
	.byte	-2
	.byte	4
	.byte	0
	.zero	1
	.long	352
	.byte	-3
	.byte	2
	.byte	0
	.zero	1
	.long	353
	.byte	-5
	.byte	6
	.byte	0
	.zero	1
	.long	354
	.byte	-17
	.byte	4
	.byte	0
	.zero	1
	.long	355
	.byte	-33
	.byte	6
	.byte	0
	.zero	1
	.long	356
	.byte	-65
	.byte	8
	.byte	1
	.zero	1
	.long	357
	.byte	-2
	.byte	4
	.byte	0
	.zero	1
	.long	358
	.byte	-3
	.byte	2
	.byte	0
	.zero	1
	.long	359
	.byte	-5
	.byte	4
	.byte	0
	.zero	1
	.long	360
	.byte	-9
	.byte	2
	.byte	0
	.zero	1
	.long	361
	.byte	-17
	.byte	4
	.byte	0
	.zero	1
	.long	362
	.byte	-33
	.byte	8
	.byte	0
	.zero	1
	.long	363
	.byte	127
	.byte	6
	.byte	1
	.zero	1
	.long	364
	.byte	-2
	.byte	4
	.byte	0
	.zero	1
	.long	365
	.byte	-3
	.byte	6
	.byte	0
	.zero	1
	.long	366
	.byte	-9
	.byte	2
	.byte	0
	.zero	1
	.long	367
	.byte	-17
	.byte	4
	.byte	0
	.zero	1
	.long	368
	.byte	-33
	.byte	6
	.byte	0
	.zero	1
	.long	369
	.byte	-65
	.byte	2
	.byte	0
	.zero	1
	.long	370
	.byte	127
	.byte	6
	.byte	1
	.zero	1
	.long	371
	.byte	-2
	.byte	6
	.byte	0
	.zero	1
	.long	372
	.byte	-5
	.byte	4
	.byte	0
	.zero	1
	.long	373
	.byte	-9
	.byte	2
	.byte	0
	.zero	1
	.long	374
	.byte	-17
	.byte	4
	.byte	0
	.zero	1
	.long	375
	.byte	-33
	.byte	6
	.byte	0
	.zero	1
	.long	376
	.byte	-65
	.byte	2
	.byte	0
	.zero	1
	.long	377
	.byte	127
	.byte	6
	.byte	1
	.zero	1
	.long	378
	.byte	-2
	.byte	4
	.byte	0
	.zero	1
	.long	379
	.byte	-3
	.byte	2
	.byte	0
	.zero	1
	.long	380
	.byte	-5
	.byte	4
	.byte	0
	.zero	1
	.long	381
	.byte	-9
	.byte	2
	.byte	0
	.zero	1
	.long	382
	.byte	-17
	.byte	10
	.byte	0
	.zero	1
	.long	383
	.byte	-65
	.byte	2
	.byte	0
	.zero	1
	.long	336
	.section	.data.rel.ro.local
	.align 32
	.type	_ZN12_GLOBAL__N_1L14preSieveTablesE, @object
	.size	_ZN12_GLOBAL__N_1L14preSieveTablesE, 128
_ZN12_GLOBAL__N_1L14preSieveTablesE:
	.quad	_ZN12_GLOBAL__N_1L14preSieveTable0E
	.quad	_ZN12_GLOBAL__N_1L14preSieveTable1E
	.quad	_ZN12_GLOBAL__N_1L14preSieveTable2E
	.quad	_ZN12_GLOBAL__N_1L14preSieveTable3E
	.quad	_ZN12_GLOBAL__N_1L14preSieveTable4E
	.quad	_ZN12_GLOBAL__N_1L14preSieveTable5E
	.quad	_ZN12_GLOBAL__N_1L14preSieveTable6E
	.quad	_ZN12_GLOBAL__N_1L14preSieveTable7E
	.quad	_ZN12_GLOBAL__N_1L14preSieveTable8E
	.quad	_ZN12_GLOBAL__N_1L14preSieveTable9E
	.quad	_ZN12_GLOBAL__N_1L15preSieveTable10E
	.quad	_ZN12_GLOBAL__N_1L15preSieveTable11E
	.quad	_ZN12_GLOBAL__N_1L15preSieveTable12E
	.quad	_ZN12_GLOBAL__N_1L15preSieveTable13E
	.quad	_ZN12_GLOBAL__N_1L15preSieveTable14E
	.quad	_ZN12_GLOBAL__N_1L15preSieveTable15E
	.section	.rodata
	.align 32
	.type	_ZN12_GLOBAL__N_1L18preSieveTableSizesE, @object
	.size	_ZN12_GLOBAL__N_1L18preSieveTableSizesE, 128
_ZN12_GLOBAL__N_1L18preSieveTableSizesE:
	.quad	5957
	.quad	6479
	.quad	6409
	.quad	6683
	.quad	6751
	.quad	7097
	.quad	7897
	.quad	8201
	.quad	8357
	.quad	8777
	.quad	9017
	.quad	8249
	.quad	8611
	.quad	8881
	.quad	9167
	.quad	9797
	.align 32
	.type	_ZN12_GLOBAL__N_1L14preSieveTable0E, @object
	.size	_ZN12_GLOBAL__N_1L14preSieveTable0E, 5957
_ZN12_GLOBAL__N_1L14preSieveTable0E:
	.base64	"3u53v/v93/7rN7/7fdf2b3ev+/2f/u5Tv/v93/zvd7u7/d9e73e+++3f/u93rtv93/7ndT/7+Z/+r3e/8/3f7u91v/v83/7vV7/5/N/6r3e/e+3X/u9nt/t93/7Pd7/7/dn+73O/+f1f/ud3v8v93/7vdp/7/d/u7Xe/+7Xffm93t/u9z/7rd7/63d3+73e9+/3bvu92P/v13/7vZ7/7/d7W73e/+/3fvus3u/t93/btd6/7/d/+zle/+v3f/O93u6v9337vd7977d/+7ze+2/nf/u91vfv5n/7vd5/z/d7u73e/+/zP/u93v/H9X/qvd787/df672e/+/3f/s93"
	.base64	"v/vd3f7uc7/7/V/+53e/6/3X/m92n/v9n/7tc7/7vd/8b3e3+/3P3u93vvrd3/7vd637/du+53c/+/Xf/q93v/v93t7vdb/7/d/+6xe/+3zf9u93r/vt3/7uV7f7fd/873e7u/3bfu93v/nt3/7vd77b/d/+73W/+/mf7u93v/P1327vd7/7vN/+63e/+f3d+q93v3v91/7vZr/7/d/+z2e/+/3d9u9zv/v9X77nd7vr/d/+7Xaf+/3f/s13v/q93/5vd7fr/c/+73e/et3f/u83vfv5277vdz379d/+73ef+/3e3u93v/v9z/7rN7/zfV/273evu/3f+u5Xv/v9"
	.base64	"3/zvd7u73d9+7ne/++3f/u93vtv91/5vdb/7+Z/+73O/8/3f7O93v/v8397vd775/d/6r3eve/3X/udnP/v93/6Pd7/7/d3+73G/+/1f/udXv+v83/7vdp/77d/+7Xe3+z3f/m93t/v9y/7vd7/43d/+73e92/3bvu93P/v13+7vd7/79d5e73e/+73f/us3v/t93fbvd6/7/d/+7la/+/3f/O9nu7v933bvd7/77d++73e62/3f/u11v/v5n/7Pd7/y/d/u73e/6/zf/u93v3n93/qvN797+df+72e9+/3f/s93n/v93P7vc7/7/U/+53e/4/1f/u92n7v93/rt"
	.base64	"d7/7vd/+b3e3+93P/u53v/rd3/7vd737/dO+b3c/+/Wf/u9zv/v93tzvd7/7/d/e6ze++33f9u93r/v93/7mVz/7/d/8r3e7u/3ffu91v/vt3/7vV77b/N/+73W/++mf/u93t/N93+7vd7/7/Nv+73e/+f3f+q93v1v91/7vZ7/7/d/uz3e/+/Xdfu9zv/u9X/7jd7/r/d3+73af+/3f/u12v/u93/5vZ7f7/c/273e/+t3fvu93ufv9277tdz/79d/+z3e/+v3e3u93v+v93/7rN797fd/27zev+/nf/u5Xvfv93/zvd5u7/d5+73e/++3P/u93vtP9X/7vdb+7"
	.base64	"+Z/673e/8/3f7u93v/vc3/7ud7/5/d/6r3e/e/3X/m9nv/v9n/7Pc7/7/d3873O/+/1f3ud3vuv93/7vdo/7/d/+5Xc/+73f/i93t/v9z/7vdb/63d/+71e9+/zbvu93P/vl3/7vd7f7fd7e73e/+/3b/us3v/l93/bvd6/b/d/+7le/+/3f7O93u7v1337vd7/7rd/+63e+2/3d/u91v/v5n/7vdr/z/d/u72e/+/zf9u93v/n937qvd7t7/df+7We/+/3f/s93v/r93f7vc7/r/V/+53e/a/3f/u82n/v53/7td737vd/+b3eX+/3O/u93v/rdz/7vd73z/Vu+"
	.base64	"73c/u/Xf+u93v/v93t7vd7/73d/+6je/+33f9u93r/v91/5uV7/7/Z/873O7u/3ffO93v/vt397vd77b/d/+73Wv+/mf/ud3P/P93+6vd7/7/N/+73W/+f3f+q9Xv3v81/7vZ7/77d/+z3e3+33d/u9zv/v9W/7nd7/p/d/+73af2/3f/u13v/u93+5vd7f79c9+73e/+p3f/ut3vfv92b7vdz/79d/+73a/+/3e3u9nv/v93/brN7/7fd+273er+/3f/uxXv/v93/zPd7u6/d9+73e/6+3f/u93vlv93/7vNb/7+Z/+73e98/3f7u93n/v83v7vd7/5/c/6r3e/"
	.base64	"c/1X/u9nv7v93/rPd7/7/d3+73O/+91f/uZ3v+v93/7vdp/7/df+bXe/+72f/m9zt/v9z/zvd7/63d/e73e8+/3bvu93L/v13/7ndz/7/d7er3e/+/3f/us1v/t93/bvV6/7/N/+7le/++3f/O93s7t9337vd7/77dv+73e+2f3f/u91v9v5n/7vd7/z/d/u73e/+/Tffu93v/m93/qrd797/dX+72e/+/3f/s92v/v93f7vY7/7/V/253e/6/3fvu92m/v93/7td7/7vd/+T3e3+v3P/u93v+rd3/7vd717/du+7zc/+/Hf/u93vfv93t7vd5/7/d7+6ze/+33P"
	.base64	"9u93r/P9X/7uV7+7/d/473e7u/3ffu93v/vN3/7ud77b/d/+73W/+/mX/m93v/P9n+7vc7/7/N/873e/+f3f2q93vnv91/7vZ6/7/d/+x3c/+/3d/q9zv/v9X/7ndb/r/d/+71af+/zf/u13v/ut3/5vd7f7fc/+73e/+t3b/u93vfn9277vdz/b9d/+73e/+/3ezu93v/v1337rN7/7Pd/263ev+/3d/u5Xv/v93/zvdru7/d9+72e/++3f9u93vtv9377vdbv7+Z/+7Xe/8/3f7s93v/r83/7vd7/p/d/6r3e/e/3X/u8nv/v53/7Pd737/d3+73Of+/1e/ud3"
	.base64	"v+v9z/7vdp/z/V/+7Xe/u73f+m93t/v9z/7vd7/63d/+7ne9+/3bvu93P/v11/5vd7/7/Z7e73O/+/3f/Os3v/t939bvd677/d/+7lev+/3f/Od3O7v9336vd7/77d/+73W+2/3f/u9Vv/v4n/7vd7/z7d/u73e3+3zf/u93v/n92/qvd795/df+72e/2/3f/s93v/v93e7vc7/79V9+53e/673f/ut2n/v93f7td7/7vd/+b3a3+/3P/u9nv/rd3/bvd737/du+73c7+/Xf/u13v/v93t7Pd7/6/d/+6ze/633f9u93r3v93/7uF7/7+d/873e5u/3ffu93n/vt"
	.base64	"3v7vd77b/c/+73W/8/kf/u93v7P93+rvd7/7/N/+73e/+d3f+q53v3v91/7vZ7/7/df+T3e/+/2d/u9zv/v9X/znd7/r/d/e73ae+/3f/u13r/u93/5ndzf7/c/+r3e/+t3f/u91vfv9277vVz/79N/+73e/++3e3u93t/t93/7rN7/7fdv273ev+f3f/u5Xv9v93/zvd7u7/d9u73e/++Xffu93vtu93/7rdb/7+Z3+73e/8/3f7u92v/v83/7vZ7/5/d/yr3e/e/3Xvu9nu/v93/7Nd7/7/d3+z3O/+v1f/ud3v+v93/7vdp97/d/+7Te/+7nf/m93tfv9z/7v"
	.base64	"d5/63d7+73e9+/3Lvu93P/P1X/7vd7+7/d7a73e/+/3f/us3v/td3/bud6/7/d/+7le/+/3X/G93u7v9n37vc7/77d/873e+2/3f3u91vvv5n/7vd6/z/d/u53c/+/zf/q93v/n93/qvdb97/df+70e/+/zf/s93v/vt3f7vc7f7fV/+53e/6/3b/u92n/n93/7td7/bvd/+b3e3+/3P7u93v/rV337vd737vdu+63c/+/Xd/u93v/v93t7vdr/7/d/+6ye/+33f9u93r/v9377uV7v7/d/87Xe7u/3ffs93v/rt3/7vd77L/d/+73W/e/mf/u83v/P53+7vd737"
	.base64	"/N/+73ef+f3e+q93v3v9x/7vZ7/z/V/+z3e/u/3d+u9zv/v9X/7nd7/r3d/+7naf+/3f/u13v/u91/5vd7f7/Y/+73O/+t3f/O93vfv9257vdz779d/+73ev+/3e3ud3P/v93/6rN7/7fd/273Wv+/3f/u5Xv/v83/zvd7u77d9+73e3+23f/u93vtv92/7vdb/5+Z/+73e/0/3f7u93v/v83+7vd7/59d96r3e/e73X/utnv/v93f7Pd7/7/d3+73K/+/1f/udnv+v93/bvdp/7/d++7Xe7+73f/m13t/v9z/7Pd7/63d/+73e96/3bvu93P3v13/7vN7/7+d7e"
	.base64	"73e9+/3f/us3n/t93vbvd6/7/c/+7le/8/1f/O93u7v933rvd7/77d/+73e+293f/u51v/v5n/7vd7/z/dfub3e/+/yf/u9zv/n93/ivd797/dfe72e++/3f/s93r/v93f7ncz/7/V/+p3e/6/3f/u90n/v93/7tV7/7vN/+b3e3++3P/u93t/pd3/7vd737/du+73c/+fXf/u93v9v93t7vd7/7/d/u6ze/+3Xfdu93r/u93/7qV7/7/d3873e7u/3ffu92v/vt3/7vZ77b/d/273W/+/mfvu93u/P93+7td7/7/N/+z3e/+P3f+q93v2v91/7vZ797/d/+zze/"
	.base64	"+/nd/u9zvfv9X/7nd5/r/d7+73af+/3P/u13v/O9X/5vd7e7/c/673e/+t3f/u93vfvd277udz/79d/+73e/+/3W3m93v/v9n/7rM7/7fd/073ev+/3f3u5Xvvv93/zvd6u7/d9+53c/++3f/q93vtv93/7vdb/7+Z/+71e/8/zf7u93v/vs3/7vd7f5fd/6r3e/e/3T/u9nv/n93/7Pd7/b/d3+73O/+/1f7ud3v+v1337vdp/7vd/+6Xe/+73d/m93t/v9z/7vdr/63d/+72e9+/3btu93P/v1377vd7v7/d7e7Xe/+/3f/ss3v/p93/bvd6/r/d/+7le/e/3f"
	.base64	"/O83u7v5337vd7377d/+73ee2/3e/u91v/v5j/7vd7/z/V/u73e/u/zf+u93v/n93/qvd7973df+7me/+/3f/s93v/v91f5vc7/7/R/+53O/6/3f/O92n/v9397td777vd/+b3en+/3P/ud3P/rd3/6vd737/du+73U/+/Xf/u9Xv/v83t7vd7/77d/+6ze3+33f9u93r/v92/7uV7/5/d/873e7m/3ffu93v/vt3+7vd77b9d9+73W/+7mf/ut3v/P93e7vd7/7/N/+73a/+f3f+q9nv3v91/bvZ7/7/d++z3e7+/3d/u1zv/v9X/7Hd7/q/d/+73af6/3f/u13"
	.base64	"v3u93/5vN7f7+c/+73e9+t3f/u93nfv92r7vdz/79c/+73e/8/1e3u93v7v93/rrN7/7fd/273ev+93f/u5Xv/v93/zvd7u7/dd+b3e/++2f/u9zvtv93/zvdb/7+Z/e73e+8/3f7u93r/v83/7ndz/5/d/6r3e/e/3X/u9lv/v93/7PV7/7/N3+73O/++1f/ud3t+t93/7vdp/7/dv+7Xe/+b3f/m93t9v9z/7vd7/63d/u73e9+/XbPu93P/u13/7rd7/7/dze73e/+/3f/us2v/t93/bvZ6/7/d/27le/+/3fvO93u7v9337td7/77d/+z3e+2v3f/u91v+v5"
	.base64	"n/7vd79z/d/u7ze/+/jf/u93vfn93/qvd597/db+72e/+/3P/s93v/P9Xf7vc7+7/V/653e/6/3f/u92n/vd3/7sd7/7vd/+b3e3+/3H/m93v/rdn/7vc737/du873c/+/Xf3u93vvv93t7vd6/7/d/+4zc/+33f9q93r/v93/7uVb/7/d/871e7u/zffu93v/vt3/7vd7bbfd/+73W/+/mb/u93v/H93+7vd7/b/N/+73e/+f3f6q93v3v1137vZ7/7vd/+y3e/+/3d/u9zv/v9X/7ndr/r/d/+72af+/3f9u13v/u9375vd7P7/c/+7Xe/+t3f/s93vfr9277v"
	.base64	"dz/r9d/+73e/e/3e3u83v/v53/7rN737fd/273eP+/3e/u5Xv/v9z/zvd7uz/V9+73e/u+3f+u93vtv93/7vdb/72Z/+7ne/8/3f7u93v/v81/5vd7/5/Z/6r3O/e/3X/O9nv/v9397Pd777/d3+73Ov+/1f/ud3P+v93/6vdp/7/d/+7XW/+73f/m9Xt/v8z/7vd7/6zd/+73e1+33bvu93P/v12/7vd7/5/d7e73e/2/3f/us3v/t93+bvd6/79d9+7le/+73f/Ot3u7v93X7vd7/77d/+73a+2/3f/u9lv/v5n/bvd7/z/d+u73e7+/zf/u13v/n93/qPd796"
	.base64	"/df+72e/6/3f/s93v3v93f7vM7/7+V/+53e96/3f/u92n/v93v7td7/7vc/+b3e38/1P/u93v7rd3/rvd737/du+73c/+9Xf/u53v/v93t7vd7/7/df+aze/+32f9u9zr/v93/zuV7/7/d/c73e6u/3ffu93r/vt3/7ndz7b/d/+r3W/+/mf/u91v/P93+7vV7/7/N/+73e/+e3f+q93t3t91/7vZ7/7/dv+z3e/+f3d/u9zv9v9X/7nd7/r/d/u73af+/Xffu13v/u93/5rd7f7/c3+73e/+t3f/u92vfv9277vZz/79d/273e/+/3enu93u/v93/7pN7/7fd/2"
	.base64	"z3ev+v3f/u5Xv+v93/zvd7s7/d9+7ze/++nf/u93vNv93/7vdZ/7+Z7+73e/8/3P7u93v/P8X/7vd7+5/d/6r3e/e/3X/u9nv/vd3/7Od7/7/d3+73O/+/1X/md3v+v9n/7vcp/7/d/87Xe/+73f3m93tvv9z/7vd6/63d/+53c9+/3bvq93P/v13/7vdb/7/d7e71e/+/zf/us3v/tt3/bvd6f7fd/+7le/+/3b/O93u7n9337vd7/b7d/+73e+2/3f7u91v/vxn37vd7/zvd/u63e/+/zd/u93v/n93/qvdr97/df+72e/+/3f9s93v/v93b7vc7v7/V/+5Xe/"
	.base64	"6/3f/s92n/r93/7td7/rvd/+b3e3e/3P/u83v/rZ3/7vd737/du+73cf+/Xe/u93v/v9zt7vd7/z/V/+6ze/u33f8u93r/v93/7uV7/73d/87ne7u/3ffu93v/vt1/5vd77b/Z/+73G/+/mf/O93v/P9387vd777/N/+73ev+f3f+qd3P3v91/6vZ7/7/d/+z3W/+/3d/u9Tv/v8X/7nd7/r7d/+73aX+33f/u13v/u92/5vd7f5/c/+73e/2t3f/u93vfv9267vdz/79d9+73e/+73e3ut3v/v93f7rN7/7fd/273av+/3f/u5Hv/v93/Tvd7u7/d8+73e7++3f"
	.base64	"/u13vtv93/7Pdb/6+Z/+73e/4/3f7u93v3v83/7vN7/5+d/6r3e9e/3X/u9nn/v93v7Pd7/7/c3+73O/8/1f/ud3v6v93/rvdp/7/d/+7Xe/+53f/m53t/v9z/7vd7/63df+b3e9+/2bvu9zP/v13/zvd7/7/d7e73e++/3f/us3r/t93/bndy/7/d/+rle/+/3f/O91u7v9337vV7/77N/+73e+2+3f/u91t/t5n/7vd7/z/dvu73e/+fzf/u93v9n93/qvd797/dfu72e/+/Xffs93v/u93f7rc7/7/V3+53e/6/3f/u92n/v93/7tZ7/7vd/2b3e3+/3Pvu93"
	.base64	"u/rd3/7td737/du+z3c/+vXf/u93v+v93t7vd797/d/+6ze/+3nf9u93rfv93/7uV5/7/d7873e7u/3Pfu93v/PtX/7vd76b/d/673W/+/mf/u93v/Pd3+7ud7/7/N/+73e/+f3X+i93v3v9l/7vY7/7/d/8z3e/+/3d3u9zvvv9X/7nd6/r/d/+53Yf+/3f/q13v/u93/5vdbf7/c/+71e/+tzf/u93vfvt277vdzf7dd/+73e/+/3a3u93v/n93/7rN7/bfd/273ev+/3f7u5Xv/v133zvd7u7vd9+63e/++3d/u93vtv93/7vdL/7+Z/+72e/8/3f5u93v/v8"
	.base64	"377vd7v5/d/6rXe/e/3X/s9nv/r93/7Pd7/r/d3+73O/e/1f/uc3v+v53/7vdp37/d/+7Xef+73e/m93t/v9z/7vd7/y3V/+73e9u/3buu93P/v13/7vd7/73d4="
	.align 32
	.type	_ZN12_GLOBAL__N_1L14preSieveTable1E, @object
	.size	_ZN12_GLOBAL__N_1L14preSieveTable1E, 6479
_ZN12_GLOBAL__N_1L14preSieveTable1E:
	.base64	"bf/3f9v/vv76/899//N33/+2/ev/7/3b9z/f/r6fe3/v9f/3f93uvv/7+e+5//Z/13+u//P/z/3953/fv7p/u//u/d93ft/3vv37+e/9//d7z7++/tvfb/3/9z/ff7zv+//v+f63f979nnv7/+f1/+d9z/+e//v/r/2+919f/773+//u/e/3fd/7vr/79u/Nf/d/1/++//nvr/1/83+f/77/2n/v/fX3e9/9rvf77+v9v9d+398+/7v3b/3/9W/f/777+7/t/PvXf9/3tu/7/+3N//d/2/++/3r/z33/93fe/7796f/r/fv3N9/uvt973+/1//d/ne8+//v7773/"
	.base64	"9n/ff7z/8//v/fXnb9//ut+7/+793zd/X/e+//v97/z/93vdv7r++99n/e/3f9/fvO/7/++5/zd/3v+ef/v+5/3/9X3L/77/8/+v/f73X1//vvf7v+997/d/3/u+vvv+791/83/X/7b/6e/v/d/zf5//vr/bf+/99/d/3/yu//v96/m/937X3y7/+/fP/f/1b9+/vnv7v+/8/9d+3/+2/fv77e3/93/L/77/2v/Pff/3N99/vv3r/+/9+vc/3/y+23v/7/X/53/d757/+/vvvb/2f99/vv/z/+79/ed93/u6/7v37u3fd3/f977/+/2v/X/3e9+/vv7632/9/fd7"
	.base64	"3/+85/vv7/n/l3/e/55/u/9n/f/3fc//vv/7/639+vdfX/e+5/v/793v93/f+76/e/7v3X/3f9b/vv/57+v9//N3n+++/9tf7/3393+f/S7/+//r/b/2ft/fPP/79+/99/Vv3/++2/u/7/z/l39f/7b/+//t7P/3f9n/uv/6/8d97/d339++/ev/7737dz/f/r7fe/7v9f/1f9nvvv/z+++9//Zf33++//O/733953/f/7r+u//u/d9zf9/3tv/r/e/93/d737++vvtfb/3/93/f/rzv+/3v+f+3f9b/jn/7/8f9//d9z7++f/v/r/3+915f/771+/vv/e/3f8/7"
	.base64	"vr/b/u/df/c/13++//nv7/3+83+f/b7723/v9ffnf9/9jv/7/+v9v/d+398+//v37v3/9W3f+777+7fv7P/Xf9//tv/7/63tf/d/2/++//r/z33993Pf/7716+/v/fvXP9/+vt87/2/1//d/3e++//v77b379n/fd77v8//v3f3nf9//uv87/+7933d/3ve+//n96/3/93Pfr77++99v/f/3f5//PO/7/+/5/7Z/3v+cf/v/5/33923P/77f+/+v/f63X1//vvf7/+/87/d/3fu6v/v+591v93/X377/+e/vvf9zf5//vv/bfu/99/V/2/2u//P/6/2/917f3z7/"
	.base64	"+7fvff/1b9//vvr7v+/8/9N/3/+2/+v/7e3f93/b/76/+n/Pff/3d9/+vv3r/e/5+/c/1/6u33v/z/X/93/dr75/+/vvvf/2ft9/vv3z++/9/ed/z/+6/5v/7v3fdz/fd77/+/3v/f73e9+9vvr732/1/+d/3/+c7/v/7/m/t3/e/55/+//m/f/3fc/7vv/796/t/vdfX/++9/v/r/1v93/f+76/+v7v3X33e9f/vvf57+/9/9N/n/++/5t/b/3393/f/a7/+//p/bv3ft/XPu/79+/d//Vv3/+++3u/7/z/13/e/7b/+f/p7f/3d9vvvv/63899//d3n/8+/ev/"
	.base64	"7/379j/f/rzfe//v9ff3b93vvt/7+++9/7Z/X3++//P/7/z953/d/7r/u//m/c93f9/Xvv/7/e+9/3d737++/vveb/3/9X/b/7zv8//v+f+3X97/nn/7v+d9//d9z/++/vv/r/3+819f/7b36//v/c/3f9/7vr/7fu/df/d/1/6+//nt7/n/83+X/67/23/P/ff3f9+9rn/7/+v9v/d+398+/fvz7/3/9W/P/77727/v/P/XP99/tv/7/+3t/vd/2/2++/r/z3X/53ff/5796//v/bv3P9/+vt97/+71//d93eu+//vz763/9n/ff77/8/+v/X3nf9//uv+6/+79"
	.base64	"3Xd73/e+9/vt7/3/13vfv77+u99v/f/3f9//vO/7/+35+7d/3veeb/v/593/933P/77/e/+v/f73X17/vvf5/+v97/d33+u+v/ve791/93+X/z7/+e/v/f/yf5//vP/bf+/99/dv3/2u3/v/6/2/t35f3z7/+/fv/P/1b93/uvv7v+f879d/39+2//v/7a3/d3/b/77/+v7Pff/1d9v/vv3j/+/9+/cf3/6+33u/73X/93/d777++/vvvf/yf99/tv/j/+/93ed/3/+6v7t/7v3fd3/f9r7/+/3v+f/3e9e/rv7730/9//d/37+8b/v/7/n/t37e/559+/vn/f/3"
	.base64	"fc//vv/b/6/9/vcfX3++9/v/7/3u93/f+b67+/7v1X/nf9f/nv/57+/9v/N/n/++/9t/7v33933f+a7/+/fr7b/3ft/fPv/796/9f/Vv3/+++/q/7/z913vf/7b3++/t7f/Xf9v/vv+6/099//d33/++/ev/7f379z/f9r7Pe//v1f/3f93vvv97+++9//Z/3n++//H/6/3953ff77r/u9/u/d93f5/3Pv/7/e/9//Z737+8/vvfb/3392/f/7zP+//v+f+3f17/nn/7/+f8//d9zf+6//v/p/3u919f3773+//vve93f9/7vr/7/u/df/V/0/++//Hv7/3/81+f"
	.base64	"/77/2z/vfff3f9/9rv77/+v9v/N+3982/+v37/3f9W/f/767+z/v/P/Xf9/+tv/7/e3p//d/0/+u//r/z33/93ffv7596//v/fv3Pt/+vt17++/1//d/ze++/9v7773/9j/ff77/8//v/fznf9/9uvu7/+7132d/3/ee//v97/2/93vfv77++99u/f/3fd/7vO/79+/p/7d/3v+ef/v/p/1/933P/77/+v+v/fz3W1//vvf77+/979d/3/u+v7v+b91/93/X/77/+e/t/fvzf5/3vu/bf+/d9/d/3/2u/3v/6/2/937e3z7/+ffr/f/1Z9/vvvv7n+/8/9d/n/82"
	.base64	"//v/7e3/9n/b/7z/+v/Pfff3Z9//vt3r/+/9+7c/X/6+33v/7/T/93/d77r/+/vnve/2f99fvv/z/++9/Wd/3/+6/7v+7v3fdX/b977/8/3v/f/3W9+/vv77n299//d/3/+87vv/7/n/s3/e/5Z/6//n/d/3fc//vr/7f6/9/vdfX/6+9/v97/nv93/X+66/+/7P3X/3f9e/vn/57+/9//N+n/++/dt77/3393/P/a7/2//r/b/3Pt9fPv/79+/9/vVv3/2++/u/7/T/x3/f/5b/+//t7b/3f9v/vv/6/859//d13/u+/ev37+379z/f/r7fe/+v9X/3f93vvv/6"
	.base64	"+++9/fZ733++9/Pv7/39x3/f/7r/u/9u/d93f9/3vv/7/e39+/d737e+7vvfb93/93/f/7zve//v+f+3f97/nn/5/+P9//d1z+++//vfr/3+918f/z73+//v/e/2f9/7vL/7/u/dd/dv1/++3/nv7/3/s38f/77/23/v/Pf3f939qv/7/+P9r/d+398+//v3773/dW/f/777+77v/P/Vf9v/tv/z/+3t//df2/++//q/z33/93ff/7786//v/fvzP9/+tt9r/+/13/d/3e++v/t7773/9n/ffr7/8/3v+f3nf9f/qv+7/87933d/37e+f/v97/3/93rfv778+9tv"
	.base64	"/f/3f8//vO/b/+/5/7c/3n+ef/v/5/3+933P/b77+/+v9f7nX1//nvf7/+/9r/d/3/u+v/v+7t1/933X+77/+efv7f/zf5//vv/bf6/9d/d/3/2u//r/6/2993rf3z73++fv/f/Vb9//vvu7v2/8/9d/3/+2//v/7e3793/b977v+v/PXf/3d9//vv1r/+/9+/c/3v6+33n/6/X/93fd777/+9vvvf/2f59/Pv/z/+/9/eZ/3/+4/7v/7v3Xd2/f977f+/3v/f+3e1+/vv7732/8//d/3f+47/v/5/nvt3/e355/+//nvf93fc//vv/7/q/9/vVfW/++9/P/7/3v"
	.base64	"91/f+76/+77vXX/3f9f/vv757+/9//N/n/+2/8t/7/3X93/f/a6/+3/r/b/3ft/ePv/79e/5//Vv1/+u+/u/z/z/13/fv7Z/+//t7f/3ftv/vv36+899//d3z/++/cv/7/379z/ffr7fe//v9f73f93tvvv7+++1/+Z/33+e//P/7/2953/f/7r/u//u/d93fd/zvv/79e/t//d737++/vvfL/1/93/f/7zv+v/v+f23e97/nnf77+f9/9d9z/++/7v/L/3+919f/773+//t/ev3f9/zvq/7/u/df/d/1/++/3nv7/3/83+e/77/2X/r/ff3d9/trv/73+v9v/d+"
	.base64	"n98+//v37/3/9G/f/7z7+7/v/PfXb9//tt/7/+3t/7d/W/++//r/z3z/93fd/7r96//n/ev3P9/evt97/++1/3d/3e++//v6773/9H/bf77/8//v/f3nX9//uv+7v+5933d/3/e+/vv97/3/83vfv7b+699v/d/3f9//vK/7f+/5/7d/3v6ef/v95/n/933H/67/+/+P/f73X1+/vnf7/+/97/d+3/u+vfv6791/93/H/77/2e/v/f/zP59/vv/bf+/99vd/3/2u+/v/6/W/537f3x7/+/fv/b/1b9//vvv7v+78/9d93/u2//v37e3/93/b/77/+v+PfX/3d9//"
	.base64	"vv3q/+/9+fc73/6+13vv7/X/13/d777/u/tvvf/2f99/vv/z/+39+ed/3/e677v/7t3fd3/f977/e/3v/f/3e96/vv7532v9//d33++87/vf7/n/t3+e/x5/+//n/f/2fc//vP/7/6/99vdPX/++1/v/7/3vt39f+76/+/7v3H/3f9X/uv/57+f97/N/n9++/9t/7733d3/f/a7/+/7r/b/1ftvfPv/z9+/9//VP3/+++/u/73z/13/f/7b++//t7f/zf9v/tv/q/8993/d33/++vet/7/379z/f/r7fe/3v8f/3f9Xvrv/7+8+9//Z/3z++f/P/7/39537f/7r9"
	.base64	"u/vu/d93f8/3vv/b/e/9//c73z++/vvfb/3+93/f/bzr+//v8f+nf97/nn/7/+f9v/d9z/++//v/rv3+911f+773+/fv7e/3f9/7vr/7/q/df/d/1/++//jv7/3983uf/77322/v/ffXf9/9rv+7/2v9v/d+398+//v37f379W/f977r+7/v3P/Xf9//tv97/+3t//d/2v++//j/y33/93ff777969/v/fv3P5/+Pt97/+/1//Z/3e+8//v777339m/ff77f8//v/f2nf1//uv+7/+7833d/3fe6//v95/3v93vfn77++99vvf93f9//vO/7/u/5/7V/2v+ef/P/"
	.base64	"5/3/913P/77/+7+vff73X1//vvb7/+/97/N/3/u2v+v+791f93/X/76/+W/v/f/zf5/+vv/bfe/59/d/1/2u//v/y/2/937fnz5/+/fv/f/1bt//vvn7u+/8/9d/z/+2/9v/7e3/9z/bf77/+v/Pff73d9/9vvnr/+/1++c/3/6e33v/7/W/93/d777/+/vuvf/2fd97vv/z9+/t/ed/3/+6/7v/rv1fd3/f977/+v3v/f33e9+/vvb7z2/9/9d/3/+877v/b/n/t3/e/55/+//l/fv3fc/3vu/7/6/d/vdfX/++93v/7/3v93/e+76/+f7r3X/3d9fvvv/5z+/9"
	.base64	"//N/n/8+/9t/7/339n/f/az/+//r/bf3bt/fPt/79+/9/7VvX/+++/u/7/z/13/d/7L/+//l7e/3f9vfvv/6/889/3d33/++/ev+7/379T/b/r7fc//v9f/3X93vvv/7u+89//Z/33++/vP/7/3943/f/7L/q//u/d93f9/3vr/7fe/9//d7376+/vvdb/n/93/X/6zv+//P+f+3f96/nn/7/+f9//d8z/++/fv7r/3+919P/7732//v/e/3P997vr/7/u/dfvd/1/2++/nv7/X/43+f/57/23/v/bf3f9/9rv/7/+r9v/d839s+//v37+3/9W/f/777+7+v/H/X"
	.base64	"f9//tv/6/+3t/fd72/++9/rvz33/13ff/779q/9v/fv3P9/+vt97/+31+/d/3ee+7/v7753/9n/ff77/c//v/f3nf97/uv+5/+r933d33+e+//vd7/3/93ufvz7++99v/f/2f9//vO/7/+/597dv3v+eX/v/5/3/t31P/77/+/+v/P73X13/uvf7/+f97/d/39u+v/v+751/d3/X/77/+e7v/f/xf5v/vv/Tf+/99/df3/2u//u/632/937f3z7++/fv/f/xb9//tvvrv+/839d/3/+2v/t/7e3/93/b/r7/+v3Pef/3d9f/rv3r/8/9+/c/376+X3v/7/X/937d"
	.base64	"7779+/vvvf/2f89/vv/T/+/9/ec/33+6/7v/7v3ed3/f9b77+/3v9f/ne9+/nv7732/9v/d/3/+87/v/7vn/t33e+55/+/fn7f/3fc//vv/7/6/9fvdfX/++9/r/7/3t93vf+763++7v3X/Xf9f/vv+572/9//N/n/++/9t/7f3z93/f9a7v+//r3b/3ft/fPv979+/9//Vv3v+++/m/6/z/13ff77b/+9/t7f/3f5v/Pv/6/899//Z33/+8/ev/7/3z9y/f/r7fe//v9f+3f13vvv/7+++8//Z/3X+6//P/5/3t53/f37r/u//uvd93f9/3vv/7/O/9//V727++"
	.base64	"/vPfb/3/91/f/7zv+7/vef+3f97/nn77/+f9//N9z/+2/+v/r/3e919f/763+3/v/e/3f9/6vr/7/O/Zf/d/1/+u//nvz/3/83+fv75/23/v/ff3ft/9rv37++v9v/d+z98+/9v37/3/9S/ff777+7/v/P7Xf9/9tvv7/+3l/+d/2/+e//r/z32/93ff/7796//u/fv3Pd/6vt979+/l//d/3e++//v7r71/9n/ff77/8v/v/f3ne9//uve77+7931d/3/e+/7v9b/3/93vfv77++99t/fv3f9/3vO/7/+/Z/7d/3v+ef3v/5/3/933O/77/+f+r/f73V1/vvvf7"
	.base64	"3+/97/d/n/s+v/v+791/9n/X/7z/+e/v/ffzb5//vt/bf+/997d/X/2u//v/6/y/937d3zr/+/fn/e/1b9/fvvv7v++8/1d/3/+2//v+7e3/9X/b/77/8v/Pff/3V9//vv3rv+99+/c/3/6+3nv/7/X/83/d77b/6/vvvd/2f99/vr/zf+/9/ed/3/66/7v97vnfd3/X967/+/3P/f/3e9+/vn7732/9//d+3/+87fv77/n/t3/O/55/2//n/f/3Pc9/vv/7/6/9/vdfX/2+8/v/7/Xv53/f+56/+/7v3T/3f9f/vv/57+79//N9n/u+/9t37+3393/f/a7/+/+r"
	.base64	"/T/3ft/fPv/69+/9/fVr3/++8/uv7/z/13/f/7b/u/9t7f/3f9v/vv/6/819+/d33/e+7ev/79379z/f/r7fe//v9f/3f9zvvv/5++u9//Z332++//Pf7/3953+f/zr/u//u/d92f9/3vP/7/e/99/dr37++3vvfb/3/t39f/7zv+//v+P+3f9z/mn/7/+f97/d9z9++//v/r73+d19f/773+/7v/e/1f9v7vr/z/u/df/df1/++//mv733/83+f/77+23/v/ffzf9/9pv/r/+v9n/d+398+v/t37/3/9W/f/r77+73v+P/Xf9f/pv/7/83t//d/27++f/r/z33/"
	.base64	"93bf/7796/vv/fv3P8/+vt9b/+/1//c/3W++//v7773+9n/ffb778//v9f3nf9//mv+7/+79n3d/3/e+//v97v3/93nfu77++9dv7f/3f9//vO/7/6/5f7d/3v+ef/r/5/3993nP/773+++v/f7XX1//vve7/2/97/d/3/u+v/v+7d1793/X977v+e/v3f/zf5//vv9bf+/99/d/3v2u//n/6/2/93bfzz7/+9fv/f/1b5//Pvv7v+/8/9Z/3/+0//v/7e3392/b/77f+v/Pff+3d1//vv3r/+/8+/c/3f6633v/5/Xv93/dz77/+/vvvf92f99/vv/z/u/9/eV/"
	.base64	"2/+6/7P/7v3fd1/f977/+73vff/3e9+/vv7732/9//N/3/+07+v/7/nft3/e/54/+3/n/f/3fc/+vv/7/a/5/vdfV/+u9/v/z/3v93/fu74/+/7v3X/3ftf/vv356+/9//N/j/++/9t/7/339z/ffa7/+//r/b73ft/dPvv79+/1/+Vv3/+e+/u/7/y/13/f/7b/+//s7f/3fdv7vv/6989t//d33/++/ev/r/179z/f/r7fev/v9f33e93vvvf76++9/9Z/33++/7P/b/3953/f/7r/u//s/dt3f9/3vu/7/e/d//d737++/nvfb/3/93/e/7zv+f/r+f+3d97v"
	.base64	"nn/73+f9//d9j/8+//v/r/3+9l9f/7z3+//v/ef3b9/7vp/7/u/df7d/V/++//nv7/z/83+d/7r/23/n/ef3f9/drv/7/+u9v3d+398+//v27/3/9W/b/77787/v/P/XX9//tv/7v+0="
	.align 32
	.type	_ZN12_GLOBAL__N_1L14preSieveTable2E, @object
	.size	_ZN12_GLOBAL__N_1L14preSieveTable2E, 6409
_ZN12_GLOBAL__N_1L14preSieveTable2E:
	.base64	"s/9/v9/v3v3+r8//d/v/f/vX7f+9/r7+/ffrX38/3+//+faf/7/36/51/8/P+338v//79vv/P/9f7r397p//f9f7/3vn3+e//f66/f3n2/9+/9/v+3X+v7//9/r9X+/f72/99r/79/P7vX//3uz/7d6/f/+3+/t3/9+P//3+rf/n1/t/e//d6/f9/r////Z5/y/f32///d679//nu/d//t3r793+P//+9/v3f3+fr//8/L/v3/d7/2//0+f//bq//f71++5f/1/vf/26t///t/vffv3f79/1fr//+/Px/3+/3u/+/f4v3793+/9/+9fv/73uv/b99+vbf33f7//4"
	.base64	"9r//v3f7vn3/z8//Xf6//+v38/8//9vu/f3un/5/9/v/e/ef77/9/r7d/+fb73/33+/78f69v//3+v1/799vf73+v/v399u/f//O7fft3r97//X7+3f+36///X69v+/X+39/39/r9+3+t///9vn/bd/fb/79/rv3f/e7/3/+3e/P3f4/7//3+/d/+5/t//z8vu/f93t/f7/b5//9vp///vXr71f/X+/7/fi3//+2+/9+/V/vn/1+v///0/P/f6/f5/79/qvf/Xf7/3771+//Pf6//v33699ff9/v7/n2v/+/8/v8ff/Pzv99/r9/+7f7/z//3879/e6P/3f3+/97"
	.base64	"993vv/3+vv3/51v/P//f7/v13r+//+f69X/v3+t//f6/+/b3+79/f96t/+3ev3/f9/v7Z//Xr//9+r3979f7fn//3+t3/b6////2+d9v399v//X+u/f797n/f/7c7+/d/j//v/f793//n+///Oy/59/3e/t//dvn//y+v//+dfuvX/9f7//d+rf/77fz/3792+/d/X6//v/z8/9/v5/v/v3+r9//d/vvf/PX7/+5/r3+/ffq339/32//ufa//7/32/59/8/P933+v/v79fv/P/7f7v39bp+/f/f7/3vX3++/7f62/f/n2/99/9/v+vX+v79/97r9f+/f71/9/r/r"
	.base64	"9/f7v3/73u3/7d6+f//3+3t3v9+v//3+nf/v1+t/d//f6/P9/L////b5/2/fX2+//f679//Xu/9/7t3n793+O//99/v3fv+f7/98/L/v3/d7/1//2+fv/ba///7x++1f/1/u//36t3//t/v/fv3fz9/9fq//9/Pz/3u/3e/+/f6v3/93e/8/+9fv/73ev/795+vXf3/f6//59r//vvf7/n1/z4//ff6//9v3+/8v/9fu/f3qn/1/9/v+e/ff7z/9vr79/+fb33//3+/79f6/v/v3+P1/797vf/3+P/u39/u/f//e7f/tzr93//f7+3f936///P69/+9X+z9//9/r"
	.base64	"993+v//v9vH/b9/bb/39/rv2//e7/3/+ne/v3f4/3//3++d/95/v//j8ve/f93r/f//bZ/+9vr///vXb71//T+/3/fq3+/+1+/9+/N/v3/1+v7//8/P/f5/f7/7t/qff/3f7/3371+/+vf6//n33q99/f9/v3/n2v++/9/v+ffvPzf99/r7/+/f7fz+/3+79/e6f/3/36/9z99/vu/38vv3/5tv/f/9f77v1/r+//9f6/X/v3+d//f67+/X3+79+/97t/23ev3//9/v7V//fr+/99r3/79P7fX//3+r3/f6/f/+2+f9v399P//3+q/f397v/e/7d7+/d/j////d7"
	.base64	"9z//n+///Ny/79/ne/d//9vj//2+v//+9fvvX39fr//9+rf/37f7/2791+/f/Xq//f/z8/5/v9/vfv2+r9//d/vff/vX7/+1/r/++ffp339/3u//+fY//7/3+/59/8/P/33uv/f79/v7P/3f7v387p//f3f7v3v33++/3f6+/e/n0/9//9vv+fX+v77/9/r9f++f73/9/r/b9/f7r3/33u3/6d69f//3+vt3/98v/73+vf/v19t/f//P6/f9/r/7//T5/2/e32///X67t//3u/9/3t3v783+N///9/v3ff+f7/78/L/vX/c7/3//2+ff/b6/7/71++9f+1/t//36"
	.base64	"tv//t/t/fr3f79/9fp////Pj/3e/3+/6/fyv3/92+/9/+1fvv73+v/791+vff2/f5//59rv/vff7/nz/z8//ff6///v3+/8f/9/u7f3mn/9/8/v9e/ff7r/9/r59/6fb/3//38/79f6vv/f3+v17793vf/3+v/v393u/P//e7f/t3r9//+f783f/36v//f69/+7X+39/f9+r9/3+v//f9vn/b9/Xb//9+rv1//e7/n/+3e9v3b4////3+9d//5/v//T8v+/b93n/f//a5//9vj//vvX771//X+///eq39/+3+/t+/d/v3/x+v///c/O/f7/f7/7d/q/f73fz/3/7"
	.base64	"0+/9vf6//v33699/f5/v//n2v9+/9/vufffPz/95/r3/+/f6/z//3279ve6f/3/32/9798/vt/3+vvn/5dv/f/7f7/v1fr+///f6/X/P3+9/7f63+/f3+799/97t/u3ev39/97v7d//fr9/9/r3v79f7f3/73+n3/f6+///2+X9vn99v//3+m/f/96v/d/7d7+vd/D////b793//H++//Py/79/Xe/9/79vn//2+u//89fvvXv9f7/99+rf//7f7/1793+/P/Xa////z8/1/v9/u/v3+r1//N/v/f/vXz/+9/q/+9ffr33t/3e//+fa//7/3e/49/8/P/33ev//7"
	.base64	"5/v3P//f6v397p//fvf7/3t336+//f6+/d/n2/9v/9fv+/X6v73/9/r8f+/f73/9vr/79/f7n3//3u3/5d6/f/v3+ft3/96v//3+Pf+v1/t/f//f6/f97r/3//b5+2/d32///P679/93u79//t3v793+P//v9/P3f/+b7/38/L/u3/d7/3//m+f//b6/3/71++9f91/v//n6tf//t/r/fv3fb9+9fr////PT/3+/z+/2/f6v2/91+/9/+tfv/71+v7799+vff1/f7//p9rf/v/f7/n3/z8/+ff6//3v3u/8//9/u3f3un+9/9/v/e/Pf7b/9/r79/+fbf3+/3+/7"
	.base64	"9f6fv//36v1379/ve/38v/v39vu/f/9e7b/t3r9//9f7+3fv36f//f65/+3X+39+/9/r933+v///9vn/T9/fb+/99rv3//O7/X/+3e7v3f4/f/+3+/d//5/P//z8r+/X93v/e//Z5//9vr///vV77x//X+///dq3//+n+/d+/d/r3/1+v//+8/P/fz/fr/79/q/f33f7/2/71+//vfq//P33695/f9/vf/m2v/+/9/veff/Pz/91/r//+/f5/z//3u79/e4f/z/3+/9799/vv/3uvvX/59v7f/3f7/v0/r+//3f6vX/v3+9/3f6/++f3879//9rt/e3ev37/9/v7"
	.base64	"d/+fr//9/r3f79f7b3/33+v3+f69///2+P9v399v/73+u/f/95v/f/7N7+fd/j/7//X793/+n+///Hy/r9/3e/9/39vn/+2+t//+9fvvXf9f7/79+rf/f7e7/3793+/f/X6/7//z8/9/u9/t/v3+rt//d/t/f7vX7/+9/p/+/ffr33d/3+/7+fS//7/2+/59/0/Pv33+v//71/v/P+/f5v397pv/fff7/3r33++/ff6+/f/n2/9f/9/v6/X2v7//8/r9f+/f7n/9/r9797f7v3//3s3/7d6vf/f3+/tz/92v//3+vf/v13t/P//f6/f93r///+b592/f32v//f67"
	.base64	"9/73u/9/ft2v793+P//f9/v3b/+X7//8+L/t3/d7/n//2+d//b6///71+89f/1/v//X6t//7t/n/fv3e79/9fj//v/Pz/3+/3+/+/e6v1/93+/t/+dfv/7z+v/79d+uff3/f7//Z9r//r/fz/n3/y8/9ff6//vv3+/8//5/u/f3un99/9/vve/ff77/5/rz9/+fa/3//32/7tf6/v//32v1/78/vd/3+v/v39fu/f/7e7f/tXr8///f7+3ff36//7f61/+/X+399/9/r9v3+v/9/9rn/b9/fb9/9/rvn//e7/3/63e3v3f4+///3+3d/v5/v//z8n+/f92v/d//b"
	.base64	"5/v9vL///vT771//X++//fq3//+X+/9+7d/n3/1+u//98/P/fr/f7/59/q/f/3f7/1/71+/vvfa//v3z691/f9/u//n2v3+/t/v+ff/Pz/99/q//8/f7/zv/3e79/e6f/3/3e/8799/vv/3evv3/59v3f//f6/v1/r+//vf6/X9v369//f6/+9f3+79v/9bt/+3av33/9/v6d//fr3/9vr3/79f7X3//3+v39f6///v2+f9v395v//3+O/e/97v/f/7d7+/d7j/3//f783/9n+///Py/7993e79//9vn/92+v//u9fPvX/9b7/39+rf+/7f7/379n+/f/X6/3//z"
	.base64	"8+9/t9/v/vn+rd//d/r/f/vXb/+9/r/+/ffL339/z+/3+fa/+7/1+/59/s/P/31+v7/79/v/P9/f7v3t7pf/f/f7/3n33+++/f6+/X/nm/9//9/v2/X+v6//9/r9f+vf7X/9/r779/f7P3+/3u3/7d6ff//36/t3/9+v+/38vf/v1vt/f/9f67f9/r///9b5/2/P32f//f679/33u/9+/t3v713+P///9/v3X/+f7+/89L/v3/N7/X//2+b//b6/f/61++9f/1/P//36p//3t/v/ev3d79/9fr////Nz/z+/3+/+/d6v3/9n+/d/+9fr/73+v/789+vff3/fr//5"
	.base64	"9r//n/f7/m3/x8//ffq//fv3+/4//9/uff2un/9/9/vfe/ff77/1/r79++fZ/3//3u/79f4/v7/3+v1/79/vf/3uv/P39/u7f/3e7f/s3r9//3f7u3f/36//3f69/+/X839//9vr9f3+v/7/9vn/b9+fb//9/rvX//e773/23e/v2f49///3+vd//59v/7z8v+/f91v/f//L5/f9vr/7/vX771/+X+///Xq3v/+3+/9+3d/v3+1+t///8/P/fb/f7/79/q/ff3e7/3/71+/fvf6/7v33699/e9/t//n2vv+/9/t+fb/Pz/99/p//+/fr/zf/3+75/eyf/3/2+/97"
	.base64	"91/vv/3+vv3/x9v/f+/f5/v1/ru//ff6/X7v3+9/ff6/+/f3+79f/97t7+3Wv3//8/v5d//frv/9/r1/75f7f3//38v3/f6v//f2+f9r391v//3+u/f/9zv/P/7d7+/d3j///+f793//n+v//Py/7973e/9/f9un//2+v//e9fvvT/9X7//9+rf9/7f7/n793+9f/T6////z899/v9/v/vX+r9/7d/n/f/vW7/+9/j/+vffr339/3+//+ea/97/3+/p9/c/P/3z+v//7d/u/P//f7v3d7p//b/fz/3v32++9/f6+/P/n2/9//5/v+/X+v5//9/rtf+ff73/5/r37"
	.base64	"9/f6v3//3m3/rd6/f//32/t3/8+v9/3+vfvv1ft/f/7f6/f9fr+///b5/2/f32//7f6z9//3u/99/t3v7t3+P/9/97v3f/+f79/8/L/v3/d7/3/72+X//b6+//71+29fv1/v//36l///t+v/dv3f79v9fL////Lz/3+/X+++/f6v3/9X+/9/69fn/73+u/799+vffn/f7/959r//v/f7/l3/z8/vffa///vz+/0//9/u/f3un39/t/v/e/ffz7/9/q799+fb/3v/3e/79f6/v//3ev0/79/vf/3ev/v35/u3f//e6f/t3r9//vf7+3d/36///f69/8/X+39v/9fr"
	.base64	"9/36v/3/9vn+b9/fb3/9vrv3//e733/+3e/v1f4///v3+fd//57v//z8P++f93v/f//b5//9rr/3/vX761/9X+///Pq3//83+79+/d/v391+v//v8/P/f7/b7/z9/q/e/3f7/3/7l+//vf6/3v33689/d9/v//n2vf+/9/r+ff/PT/89/r//+/fb/z//z+71/e6f+3/1+/979t/vv/1+vr3/59v/f9/f7/vl/re///f6/X3v3+9+/f6/+3f3u79//97t3+3ev2//9/v7d/vfrf/9/rz/79f7f3+/3+v3/f6f///26f9n399v+/38u/f/9rv/f/5d76/d/j///9f7"
	.base64	"93/vn+f//Py77933e/9+/9vn/32+v//+9fvvX/9f7+/98rf//7P7/X793+7f/X6/f/+z8/9/v9/P/v3+r9/3d/v/e/vV7/+9/r/+/fdr3z9/3+//+da//7/n+/Z9/8/L/33+v//69/v/P3/frv397p//X/f7/2v31++//fq+/f/n2/5//9/ve/W+v7//9/rdf+/f73/1/r/78/f5v3//3u3/7d4/f7/3+/t3/9+v//3uvffv1/t7f/3f6/f8/r///3b5v2/f32//3f679+/3s/9//tnv7d3+P/7/9/v3f/+f7//8/L/P3/d773/32+f/+b69//71+u9f/19v/736"
	.base64	"t///t9v/fv3P79f9fr/7//Hz/3++3+/+/X6vn/93+/9/29fv/63+t/799+vffX/f7/759r//P/e7/n3/z8/fff6/7/v3+/8/+9/s/f3unv9/9/t/e7ff77/9/p79/+fL/3f/3+/79fy/v//2+v1/71/vP/3+v/v31/u/f+/e5f/t3rt//ff7+3b/36//ff69/+/X+39f/9/r5/32v///8vn9b9/fbv/9/rt3/7e7/3/+3c/v3f4v//f3+/d7/53v//z8v+/f93v/P//b5//9nr///uX751//X+v//fq3//63+/9+fd+v3/1+v//f8/P/b7/X7/79+q/d/3f7/n/7"
	.base64	"1+9/vb6//v33699/f9/v//H2v/+79/n+ff/Oz/99/j//u/f7/z//3+79/e6f93/3+/t79d/vv/z+vv3/Z9u/f//f7/vV/r+/7/fy/X/v2+99/f6/+vf3+79//57t/+3ev1//9/vrd/ffr//5/r3/79f6f3//32v3vf6////22f9v389v9/3+u/P/9bv/f/7d7+/dfj+///f793/fn+//7Py379/3e/99/9vn/v2+v/9+9bvvX/9f79/9+rfv/7f7/3753+3f/X6+///z839/v9/v/v3+j9//d+v/d/vX7/u9/L/+/fbr339/X++/+fa//7/X+/5978/H/33+u//5"
	.base64	"9/v/Pv/f7v197p//f/f7/1v33++v/fa+/f/j2/1//9/u+/X+vz//t/r9f+/fz3/9/q/79/f7v3v/3O3/7d6/f//3e/s3/9+v//3evf/vx/t3f//f6/f9/r///vb5/29f3y///f6799/3u/9v/tXv7936P/3/9/v2f/+f73/8vL/v3/d733//2+f/9b6///r1+e9f/17v//36N/+/t/v/fv3f79/9br/3//Pz+3+93+/+/P6v3/93+79/+9fv/53+v/7t9+Pff3/b7/359r/+v/f7/n3/j8//ff6/3/v3++8/99/u/fnunf9/9/r/e/ffb7+9/r79/+fb/3//z+/z"
	.base64	"9f6/u//1+v1/7t/vf/1+v7v39/u/f9/e7f/t3rd///f7+3X/36/+/f69/2/Xu39//9/r1/3+v+//9vn/b9vfbf/9/rr3//e7f3++3e/v3f4f///36/d3/5/v+/z8v+/f9nv/f/9b57/9vr///tX771/vX+f//fqz//23+/9+/d/v331+v///8/P/X7/f7+799q/f/3P7/X/71+7/vf6/fv23699/f9/P//n2r/+39/v+ef/Nz/99/r//+/d7/z//3+79/c6f/3/n+/d799/rv/3+vv3+59v/f3/fr/v1/r+/3/f6/W/v1+9//fq/+ff3+75//97tf+2ev3//9/vb"
	.base64	"d//fr//1/r3/69f5f3//3uv3/f4//7/2+f9v399v//3uu/f/97v7f/zd7+/c/j///3f7t3//n+//3Py/78/3c/9//9vn/f2+v/7+9fvvX/8f7//9+rff/7f773713+/f+X69///z8v9/v99v/r3+r9//d9v/f/vH7/e9/r/6/fXr339+3+//+Xa/v7/3+/5938/P/23+t//79/v/Pf/f7vz97p//f/e7/3v33++f/f6+7f/n2/9/+9/t+/X+vr//9/p9f6/f73/9/p/79/frv3f/3u377dy/f//2+/t3/1+vv/3+vf/v1/t/f+/f4/f9/rv//fb5/27f32//ff67"
	.base64	"9//3u/9f/t3v7932P///8/v1f/+f7v/8/L9v37d7/3//28f//b6v//b1++9b/13v//36t///t3v/Pv3f79/9Xr///+Pz93+/3+v+/f6v3/53+/9/e9ev/73+v/7d9+vfb3/X7//58r/9v/f7/n3/z89/fb6///v3+98//9/u/fXun/979/n/e/fe77/9/j79v+fb/3//3+/79e6/t//3+vl/7d/vf/z+v/v3d/u/f//e7f/N3r9/7/fz+3f/26/9/f69/u/X+39//5/r9/3+v9//9vnvb9ffb//5/rn3//e6/3/+3W/vnf4////32/d//4/v9/z8v+vf9Xv/f/7b"
	.base64	"5//9Pr+//vX771/fX+//7fq3//+3+/98/d/v3v1+v/9/8w=="
	.align 32
	.type	_ZN12_GLOBAL__N_1L14preSieveTable3E, @object
	.size	_ZN12_GLOBAL__N_1L14preSieveTable3E, 6683
_ZN12_GLOBAL__N_1L14preSieveTable3E:
	.base64	"//3////7////9/////9////f///////+/7////////v//////3//7////f/////////3/////3///9/f//////7/v////+//+//////////v///9//////////f9////f///3/////7//v+////////7/////////+///73/////////9/////9////f///////+/7////////v///f/////7////f//+//////3/////3///9////////7/v///////+/////9////v///9//////////f/////f///3////////v+////v///7/////////+////3/////////"
	.base64	"9f////9////f///+///+/7////////v/////////7/+//f/////////3/////3///9////////7/v///////+//3///////v///9//v///////f/////f///3////////v+////////7////f////+////3/////////9/////9//9/f///////+/7//7/////v/////////7////f////////33/////3///9///v////7/v///////+//////////vv//9//////////f/////f///3////////v+////////79////////+////37////////9/////9////f"
	.base64	"///////+/7////////v//3//////7////f/////////3/////3/f/9////////7/v+//////+//////////v///9///////9//f/////f///3/7//////v+////////7/////////6////3/////////9/////9////f///////+/7////////P/////////7///+f/////////3/////3///9////////7/v///////+/9////////v///9//////////f/////X///3////////v+v///////7/////////+////3//////f//9/////9////e///////+/7//"
	.base64	"//////v///////+/7////f/////////3/////3///9////////7/v//////3+//////////v//v9//////////f/////f///3////////v+////////7f////////+////3/////////9////99////f///////+77////////v/////////7////f////3////3/////3///t////////7/v///////+///////v//v///9//////////f/////f///3////////v+/////9//7/////////+/7//3/////////9/////9////f///////+/7///////3v/////"
	.base64	"////7////f/////////3///f/3///9///////+7/v///////+//////////v///9///9//////f/////f/7/3////////v+////////7/////7///+////3/////////9/////9////f///////+/7////f///v/////////6////f/////////3/////3///9////////7/v/////9/+//////////v///9//////////f/3///f///3//////v/v+////////7/////////+////3//f//////9/////9+///f///////+/7////////v///+/////7////f//"
	.base64	"///////3/////3///9////////7/v//3////+/////////vv///9//////////f/////f///3////////v+/////f//7/////////+////3/////////99////9////f////7//+/7////////v/////////7////f3////////3/////n///9////////7/v///////+///v//////v///9//////////f/////f///3////////v+/9//////7///////7/+////3/////////9/////9////f///////+/7///3////v/////////7////f/////////X////"
	.base64	"/3///9///+////7/v///////+//////////v///9//////////f///7/f///3////////v+////////7/7///////+////3/////////9/////9////f///////+/7f///////v/////+///7////f/////////3/////3///9////////7/v/9/////+//////////v///9////////3/f/////f///3//v/////v+////////7/////////+///f3/////////9//+//9////f///////+/7////////u/////////7////f/////////3/////3///9//////"
	.base64	"//73v///////+/////v////v///9//////////f/////f///3////////v+/f//////7/////////+////3//////9//9/////9////f7//////+/7////////v/////////7/3//f/////////3/v///3///9////////7/v///////u//////////v///9//////////f/////f///3///////9v+////////7///7/////+////3/////////9/////9////f///////+/z////////v/////////7////f/////f///3/////3///8////////7/v///////"
	.base64	"+//////////t///9//////////b/////f///3////////v+//////7/7/////////+////3/////////9/////9////f//////f+/7////////v/+///////7////f/////////3/////3///9////////5/v///////+//////////v///9////3/////f/////f//v3////////v+////////7/////////e////3////////+9/////9////f///////+/7////+///v/////////7////f/////////3/////3///9/////3//7/v///////+/v////////v"
	.base64	"///9//////////f/////f///3///////fv+////////7/////////+////3//9//////9/////9/7//f///////+/7////////v///////3/7////f///////v/3/////3///9////////7/v///v///+//////////v///9//////////f/////f///3///9////v+////////7/////////+////3/////////9/////9////f/////3/+/7////////v/////////7////f/f///////3/////2///9////////7/v///////+//////9///v///9//////7/"
	.base64	"//f/////f///3////////v+//7/////7/////////+////3/////////9/////9////f//f////+/7//////+/v/////////7////f/////////3/////3///9////9///7/v///////+//////////v///93/////////f////vf///3////////v+////////7/////f///+////3////+////9/////9////f///////+/7+///////v/////////7////f/////////3/////3///9/3//////7/v/////v/+//////////v///9//////////f/////f///"
	.base64	"3///f////v+////////7/////////+///93/////////9///7/9////f///////+/7////////v///3/////7////f///v/////3/////3///9////////7/v///////+//////////v///9//////////f/////f///1////////v+////7///7/////////+////3/////////9/////9////f/3/////+/7////////v/////////7//f/f/////////3/+///3///9////////7/v///////+//9///////v///9//7///////f/////f///3////////r+/"
	.base64	"///////7/////////+////3/////////9/////9///ff///////+/7//+/////v/////////7////f/////////3/////3///99///////7/v///////+//////////v3//9//////////fv////f///3////////v+////////7/f///////+////3+////////9/////9////f//////++/7////////v/////////7////f/////////3/////3/3/9////////7/v/v/////+//////////v///9//////////f/////f///X////////v+////////7////"
	.base64	"/////8////3/////////5/////9////f///////+/7////////n/////////7////P/////////3/////3///9//////v/7/v///////+//////////v///9//////////f/////d///3////////v+7///////7/////////+////3/////////9/////9//3/f///////+/7////////v////////f7////f///////+/3/////3///9////////7/v//////9+//////////v//79//////////f/////f///3////7///v+////////7/////////+////3/"
	.base64	"////////9/////d////f///////++7////////v/////////7////f/////////3/////39//9////////7/v///////+///////3//v///9///////v//f/////f///3////////v+//////f/7/////////+/+//3/////////9/////9////f//+////+/7////////v/////////7////f/////////3///3/3///9////////r/v///////+//////////v///9//////////f/////f///3////////v+////////7/////9///+////3/////7///9///"
	.base64	"//9////f///////+/7////3///v/////////7v///f/////////3/////3///9//v/////7/v///////+//////////v///9//////////f/9///f///3//////7/v+////////7/////////+////3/////////9////39////f///////+/7////////v////f////7////f///+/////3/////3///9////////7/v//9////+/////////7v///9//////////f/////f///37///////v+////////7/////////+////3/////////9/f///9////f////"
	.base64	"+//+/7////////v/////////7////f/////////3//9//3///9////////7/v///////+///3//////v///9///v//////f/////f///3////////v+//f/////7///////+/+////3/////////9/////9///+f///////+/7////////v/////////7////f/////////3/////3///9////v///7/v///////+//////////v///9//////////f/f///f///3////////v+////////7/9///////+////3/7///////9/////9////f///////+/73/////"
	.base64	"//v//////v//7////f/////////3/////3//v9////////7/v///////+//////////v///9////////9/f/////f///3//7/////v+////////7/////////+////3/////////93////9////f///////+/7////////vf////////7////e/////////3/////3///9////////79v///////+/////7////v///9//////////f/////f7//3////////v+////////7/////////+////3///////f/9/////9////f+//////+/7////////v/////////"
	.base64	"7////f////////93/////3///9////////7/v///////2//////////v///t//////////f/////f///3////////P+////////7///+/////+////3/////////9/////8////f///////+/7////////v/////////7////f/////3///3/////3///9v///////7/v///////+//////////v///9////////f/f/////f///3////////v+//////9/7/////////+//7/3/////////9/////9////f//////3+/7////////v//v//////7////f//////"
	.base64	"///3////v3///9////////7/v///////+//////////v///9////9/////f/////f//73////////v+////////7/////////+////3//////3//9/////9////f///////+/7/////f//v/////////7+///f/////////3/////3///9/////9//7/v///////+/7////////v///9//////////f//7//f///3////////v+////////7/////////+////3///f/////9/////9/+//f///////+/7////////v/////////7////f////9////3/////3//"
	.base64	"/9////////7/v///3///+//////////v///9//////////f/////f///3////f///v+////////6/////////+////3/////////9/+///9////f///////+/7////////v/////////7////f/3///////3/////3v//9////////7/v///////+//////////v///9////f/////f/////f///3////////v+//9/////7////////7+////3/////////9/////9////f//3////+/7///////vv/////////7////f/////////3v////3///9////////7/"
	.base64	"v///////+//////////v///99/////////f////7f///3////////v+////////7/////////+////3//3//////9/////9////f///////+/7/f//////v//////+//7////f/////////3/////3///9/9//////7/v/////7/+//////////v///9/////////7f/////f///3////////v+////////7/////////+////X/////////9///+/9////f///////+/7////////v/////////7////f9////////3/////3///9////////7/n///////+///"
	.base64	"///v///v///9//////////f/////f///3f///////v+////+///7/////////+////3///////+/9/////9////f///////+/7////////v/////////7//3/f/////////3//v//3///9////////7/v///////+//////////v///9f/////////f/////f///3////////t+////////7////7////+////3/////////9/////9///3f///////+/7///v////v/////////7////f//////v//3/////3///9////////7/v///////+//////////v9//9"
	.base64	"//////////f7////f///3////////v+////////7/////////+///33/////////9/////9////f///////e/7////////v//+//////7////f/////////3/////3/9/9////////7/v/7/////+//////////v///9/////7////f/////f///3////////v+////////7/////////+f///3/////////8/////9////f///////+/7////////v/////////7/9//f/////////3/////3///9//////3/7/v///////+//v///////v///9//////////f/"
	.base64	"////ff//3////////v++///////7/////////+////3///+/////9/////9////f///////+/7////////v////////37////f////////v3/////3///9////////7/v///////+//////////vf//9//////////f/////f///3////9///v+////////77////////+////3/////////9/////1////f///////+/r////////v/////////7////f//v//////3/////3///9////////7/v///////+///////9//v///9///////7//f/////f///3///"
	.base64	"/////v+////////7/////////2////3/////////9/////9////f///f///+/7///////+v/////////7////f/////////3///9/3///9////////7/v///////+//////////v///9/7////////f/////f///3////////v+////////7//////f//+////3/////+///9/////9////f///////+/7////////v///////9/7////f/////////3/////3///9//3/////7/v//////v+//////////v///9//////////f//f//f///3//////+/v+/////"
	.base64	"///7/////////+////2/////////9/////9////f///////+/7////////v////3////7/8="
	.align 32
	.type	_ZN12_GLOBAL__N_1L12unsetSmallerE, @object
	.size	_ZN12_GLOBAL__N_1L12unsetSmallerE, 37
_ZN12_GLOBAL__N_1L12unsetSmallerE:
	.base64	"///////////+/v7+/Pz4+Pj48PDg4ODgwMDAwMDAgIAAAAAAAA=="
	.align 32
	.type	_ZN12_GLOBAL__N_1L11unsetLargerE, @object
	.size	_ZN12_GLOBAL__N_1L11unsetLargerE, 37
_ZN12_GLOBAL__N_1L11unsetLargerE:
	.base64	"AAAAAAAAAAEBAQEDAwcHBwcPDx8fHx8/Pz8/Pz9/f////////w=="
	.local	_ZN10primesieve7cpuInfoE
	.comm	_ZN10primesieve7cpuInfoE,104,32
	.section	.data.rel.ro
	.align 8
	.type	_ZTIN10primesieve16primesieve_errorE, @object
	.size	_ZTIN10primesieve16primesieve_errorE, 24
_ZTIN10primesieve16primesieve_errorE:
	.quad	_ZTVN10__cxxabiv120__si_class_type_infoE+16
	.quad	_ZTSN10primesieve16primesieve_errorE
	.quad	_ZTISt13runtime_error
	.align 8
	.type	_ZTVN10primesieve16primesieve_errorE, @object
	.size	_ZTVN10primesieve16primesieve_errorE, 40
_ZTVN10primesieve16primesieve_errorE:
	.quad	0
	.quad	_ZTIN10primesieve16primesieve_errorE
	.quad	_ZN10primesieve16primesieve_errorD1Ev
	.quad	_ZN10primesieve16primesieve_errorD0Ev
	.quad	_ZNKSt13runtime_error4whatEv
	.section	.rodata.cst32,"aM",@progbits,32
	.align 32
.LC0:
	.quad	3688503277381496880
	.quad	3976738051646829616
	.quad	3544667369688283184
	.quad	3832902143785906737
	.align 32
.LC1:
	.quad	4121136918051239473
	.quad	3689066235924983858
	.quad	3977301010190316594
	.quad	3545230328231770162
	.align 32
.LC2:
	.quad	3833465102329393715
	.quad	4121699876594726451
	.quad	3689629194468470836
	.quad	3977863968733803572
	.align 32
.LC3:
	.quad	3545793286775257140
	.quad	3834028060872880693
	.quad	4122262835138213429
	.quad	3690192153011957814
	.align 32
.LC4:
	.quad	3978426927277290550
	.quad	3546356245318744118
	.quad	3834591019416367671
	.quad	4122825793681700407
	.align 32
.LC5:
	.quad	3690755111555444792
	.quad	3978989885820777528
	.quad	3546919203862231096
	.quad	3835153977959854649
	.section	.rodata.cst16,"aM",@progbits,16
	.align 16
.LC6:
	.quad	4122263930388298034
	.quad	16106987313379638
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC10:
	.long	0
	.long	1138753536
	.align 8
.LC11:
	.long	0
	.long	1073217536
	.section	.rodata.cst32
	.align 32
.LC12:
	.quad	0
	.quad	1
	.quad	2
	.quad	3
	.section	.rodata.cst8
	.align 8
.LC24:
	.quad	9
	.align 8
.LC25:
	.quad	7
	.align 8
.LC26:
	.quad	13
	.align 8
.LC27:
	.quad	21
	.align 8
.LC28:
	.quad	29
	.set	.LC29,.LC12+8
	.align 8
.LC30:
	.quad	5
	.align 8
.LC31:
	.quad	17
	.align 8
.LC32:
	.quad	25
	.align 8
.LC33:
	.quad	32
	.set	.LC50,.LC12
	.align 8
.LC51:
	.long	0
	.long	1075838976
	.set	.LC52,.LC53+16
	.section	.rodata.cst32
	.align 32
.LC53:
	.quad	0
	.quad	0
	.quad	-1
	.quad	0
	.section	.rodata.cst8
	.align 8
.LC54:
	.long	-1717986918
	.long	1072798105
	.align 8
.LC55:
	.long	0
	.long	1075052544
	.align 8
.LC56:
	.long	0
	.long	1139802112
	.section	.rodata.cst32
	.align 32
.LC59:
	.quad	0
	.quad	0
	.quad	0
	.quad	-1
	.set	.LC83,.LC59+16
	.section	.rodata.cst16
	.align 16
.LC84:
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
.LC85:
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
	.hidden	DW.ref._ZTISt9exception
	.weak	DW.ref._ZTISt9exception
	.section	.data.rel.local.DW.ref._ZTISt9exception,"awG",@progbits,DW.ref._ZTISt9exception,comdat
	.align 8
	.type	DW.ref._ZTISt9exception, @object
	.size	DW.ref._ZTISt9exception, 8
DW.ref._ZTISt9exception:
	.quad	_ZTISt9exception
	.hidden	DW.ref.__gcc_personality_v0
	.weak	DW.ref.__gcc_personality_v0
	.section	.data.rel.local.DW.ref.__gcc_personality_v0,"awG",@progbits,DW.ref.__gcc_personality_v0,comdat
	.align 8
	.type	DW.ref.__gcc_personality_v0, @object
	.size	DW.ref.__gcc_personality_v0, 8
DW.ref.__gcc_personality_v0:
	.quad	__gcc_personality_v0
	.hidden	DW.ref.__gxx_personality_v0
	.weak	DW.ref.__gxx_personality_v0
	.section	.data.rel.local.DW.ref.__gxx_personality_v0,"awG",@progbits,DW.ref.__gxx_personality_v0,comdat
	.align 8
	.type	DW.ref.__gxx_personality_v0, @object
	.size	DW.ref.__gxx_personality_v0, 8
DW.ref.__gxx_personality_v0:
	.quad	__gxx_personality_v0
	.hidden	__dso_handle
	.globl	__gxx_personality_v0
	.globl	__gcc_personality_v0
	.ident	"GCC: (GNU) 16.2.1 20260810"
	.section	.note.GNU-stack,"",@progbits
