
a:     formato del file elf64-x86-64
# disassemblato con objdump -d -M intel --no-show-raw-insn --no-addresses a > objdump_O0_array_c_solo_istruzioni.asm


Disassemblamento della sezione .init:

<_init>:
	endbr64
	sub    rsp,0x8
	mov    rax,QWORD PTR [rip+0x2fc1]        # <__gmon_start__>
	test   rax,rax
	je     <_init+0x16>
	call   rax
	add    rsp,0x8
	ret

Disassemblamento della sezione .plt:

<__stack_chk_fail@plt-0x10>:
	push   QWORD PTR [rip+0x2fca]        # <_GLOBAL_OFFSET_TABLE_+0x8>
	jmp    QWORD PTR [rip+0x2fcc]        # <_GLOBAL_OFFSET_TABLE_+0x10>
	nop    DWORD PTR [rax+0x0]

<__stack_chk_fail@plt>:
	jmp    QWORD PTR [rip+0x2fca]        # <__stack_chk_fail@GLIBC_2.4>
	push   0x0
	jmp    <_init+0x20>

<printf@plt>:
	jmp    QWORD PTR [rip+0x2fc2]        # <printf@GLIBC_2.2.5>
	push   0x1
	jmp    <_init+0x20>

Disassemblamento della sezione .text:

<_start>:
	endbr64
	xor    ebp,ebp
	mov    r9,rdx
	pop    rsi
	mov    rdx,rsp
	and    rsp,0xfffffffffffffff0
	push   rax
	push   rsp
	xor    r8d,r8d
	xor    ecx,ecx
	lea    rdi,[rip+0xda]        # <main>
	call   QWORD PTR [rip+0x2f4b]        # <__libc_start_main@GLIBC_2.34>
	hlt
	cs nop WORD PTR [rax+rax*1+0x0]

<deregister_tm_clones>:
	lea    rdi,[rip+0x2f99]        # <__TMC_END__>
	lea    rax,[rip+0x2f92]        # <__TMC_END__>
	cmp    rax,rdi
	je     <deregister_tm_clones+0x28>
	mov    rax,QWORD PTR [rip+0x2f2e]        # <_ITM_deregisterTMCloneTable>
	test   rax,rax
	je     <deregister_tm_clones+0x28>
	jmp    rax
	nop    DWORD PTR [rax+0x0]
	ret
	nop    DWORD PTR [rax+0x0]

<register_tm_clones>:
	lea    rdi,[rip+0x2f69]        # <__TMC_END__>
	lea    rsi,[rip+0x2f62]        # <__TMC_END__>
	sub    rsi,rdi
	mov    rax,rsi
	shr    rsi,0x3f
	sar    rax,0x3
	add    rsi,rax
	sar    rsi,1
	je     <register_tm_clones+0x38>
	mov    rax,QWORD PTR [rip+0x2efd]        # <_ITM_registerTMCloneTable>
	test   rax,rax
	je     <register_tm_clones+0x38>
	jmp    rax
	nop    WORD PTR [rax+rax*1+0x0]
	ret
	nop    DWORD PTR [rax+0x0]

<__do_global_dtors_aux>:
	endbr64
	cmp    BYTE PTR [rip+0x2f25],0x0        # <__TMC_END__>
	jne    <__do_global_dtors_aux+0x40>
	push   rbp
	cmp    QWORD PTR [rip+0x2eda],0x0        # <__cxa_finalize@GLIBC_2.2.5>
	mov    rbp,rsp
	je     <__do_global_dtors_aux+0x28>
	mov    rdi,QWORD PTR [rip+0x2f06]        # <__dso_handle>
	call   QWORD PTR [rip+0x2ec8]        # <__cxa_finalize@GLIBC_2.2.5>
	call   <deregister_tm_clones>
	mov    BYTE PTR [rip+0x2efc],0x1        # <__TMC_END__>
	pop    rbp
	ret
	cs nop WORD PTR [rax+rax*1+0x0]
	ret
	nop    DWORD PTR [rax+0x0]
	data16 cs nop WORD PTR [rax+rax*1+0x0]

<frame_dummy>:
	endbr64
	jmp    <register_tm_clones>

<main>:
	push   rbp
	mov    rbp,rsp
	sub    rsp,0x40
	mov    rax,QWORD PTR fs:0x28
	mov    QWORD PTR [rbp-0x8],rax
	xor    eax,eax
	pxor   xmm0,xmm0
	movaps XMMWORD PTR [rbp-0x30],xmm0
	movaps XMMWORD PTR [rbp-0x20],xmm0
	movq   QWORD PTR [rbp-0x10],xmm0
	mov    DWORD PTR [rbp-0x34],0x0
	jmp    <main+0x54>
	mov    eax,DWORD PTR [rbp-0x34]
	cdqe
	mov    eax,DWORD PTR [rbp+rax*4-0x30]
	lea    rdx,[rip+0xe7a]        # <_IO_stdin_used+0x4>
	mov    esi,eax
	mov    rdi,rdx
	mov    eax,0x0
	call   <printf@plt>
	add    DWORD PTR [rbp-0x34],0x1
	cmp    DWORD PTR [rbp-0x34],0xa
	jle    <main+0x31>
	mov    eax,0x0
	mov    rdx,QWORD PTR [rbp-0x8]
	sub    rdx,QWORD PTR fs:0x28
	je     <main+0x73>
	call   <__stack_chk_fail@plt>
	leave
	ret

Disassemblamento della sezione .fini:

<_fini>:
	endbr64
	sub    rsp,0x8
	add    rsp,0x8
	ret
