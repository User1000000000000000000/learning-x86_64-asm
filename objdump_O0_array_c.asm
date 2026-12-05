
a:     formato del file elf64-x86-64
# ATTENZIONE, disassemblato con objdump -D -M intel --no-show-raw-insn --no-addresses a > objdump_O0_array_c.asm


Disassemblamento della sezione .note.gnu.build-id:

<.note.gnu.build-id>:
	add    al,0x0
	add    BYTE PTR [rax],al
	adc    al,0x0
	add    BYTE PTR [rax],al
	add    eax,DWORD PTR [rax]
	add    BYTE PTR [rax],al
	rex.RXB
	rex.WRX push rbp
	add    BYTE PTR [rax+0x242c814e],bh
	cmp    DWORD PTR [rsi-0x48],0x29
	ds mov ch,0x6e
	fadd   QWORD PTR [rdi+0x6722d912]
	xchg   ebp,eax
	.byte 0xb

Disassemblamento della sezione .interp:

<.interp>:
	(bad)
	ins    BYTE PTR [rdi],dx
	imul   esp,DWORD PTR [rdx+0x36],0x646c2f34
	sub    eax,0x756e696c
	js     <_init-0xc17>
	js     <_init-0xc0a>
	ss sub eax,0x732e3436
	outs   dx,DWORD PTR [rsi]
	cs xor al,BYTE PTR [rax]

Disassemblamento della sezione .gnu.hash:

<.gnu.hash>:
	add    DWORD PTR [rax],eax
	add    BYTE PTR [rax],al
	add    DWORD PTR [rax],eax
	add    BYTE PTR [rax],al
	add    DWORD PTR [rax],eax
	...

Disassemblamento della sezione .dynsym:

<.dynsym>:
	...
	adc    al,BYTE PTR [rax]
	add    BYTE PTR [rax],al
	adc    al,BYTE PTR [rax]
	...
	add    BYTE PTR [rax],al
	add    BYTE PTR gs:[rax],al
	add    BYTE PTR [rax],ah
	...
	add    BYTE PTR [rax],al
	add    BYTE PTR [rcx],al
	add    BYTE PTR [rax],al
	add    BYTE PTR [rdx],dl
	...
	add    BYTE PTR [rax],al
	add    BYTE PTR [rbx],dh
	add    BYTE PTR [rax],al
	add    BYTE PTR [rdx],dl
	...
	add    BYTE PTR [rax],al
	add    BYTE PTR [rcx+0x20000000],al
	...
	add    BYTE PTR [rax],al
	add    BYTE PTR [rax+0x20000000],dl
	...
	add    BYTE PTR [rax],al
	add    BYTE PTR [rax+rax*1],ah
	add    BYTE PTR [rax],al
	and    al,BYTE PTR [rax]
	...

Disassemblamento della sezione .dynstr:

<.dynstr>:
	add    BYTE PTR [rdi+0x5f],bl
	jae    <_init-0xadf>
	(bad)
	movsxd ebp,DWORD PTR [rbx+0x5f]
	movsxd ebp,DWORD PTR [rax+0x6b]
	pop    rdi
	data16 (bad)
	imul   ebp,DWORD PTR [rax+rax*1+0x5f],0x62696c5f
	movsxd ebx,DWORD PTR [rdi+0x73]
	je     <_init-0xadb>
	jb     <_init-0xac6>
	pop    rdi
	ins    DWORD PTR [rdi],dx
	(bad)
	imul   ebp,DWORD PTR [rsi+0x0],0x78635f5f
	(bad)
	pop    rdi
	imul   bp,WORD PTR [rsi+0x61],0x696c
	jp     <_init-0xac1>
	add    BYTE PTR [rax+0x72],dh
	imul   ebp,DWORD PTR [rsi+0x74],0x696c0066
	(bad)
	cs ss add BYTE PTR [rdi+0x4c],al
	rex.WB
	rex.X
	rex.XB pop r15
	xor    ch,BYTE PTR [rsi]
	xor    ch,BYTE PTR [rsi]
	xor    eax,0x494c4700
	rex.X
	rex.XB pop r15
	xor    ch,BYTE PTR [rsi]
	xor    al,0x0
	rex.RXB
	rex.WR
	rex.WB
	rex.X
	rex.XB pop r15
	xor    ch,BYTE PTR [rsi]
	xor    esi,DWORD PTR [rax+rax*1]
	pop    rdi
	rex.WB push r12
	rex.WRB pop r15
	fs gs jb <_init-0xa85>
	imul   esi,DWORD PTR [ebx+0x74],0x4d547265
	rex.XB ins BYTE PTR [rdi],dx
	outs   dx,DWORD PTR [rsi]
	outs   dx,BYTE PTR [rsi]
	gs push rsp
	(bad)
	(bad)
	pop    rdi
	ins    DWORD PTR [edi],dx
	outs   dx,DWORD PTR [rsi]
	outs   dx,BYTE PTR [rsi]
	pop    rdi
	jae    <_init-0xa5a>
	(bad)
	jb     <_init-0xa57>
	pop    rdi
	pop    rdi
	add    BYTE PTR [rdi+0x49],bl
	push   rsp
	rex.WRB pop r15
	jb     <_init-0xa5c>
	imul   esi,DWORD PTR [ebx+0x74],0x4d547265
	rex.XB ins BYTE PTR [rdi],dx
	outs   dx,DWORD PTR [rsi]
	outs   dx,BYTE PTR [rsi]
	gs push rsp
	(bad)
	.byte 0x62
	ins    BYTE PTR [rdi],dx
	gs
	...

Disassemblamento della sezione .gnu.version:

<.gnu.version>:
	add    BYTE PTR [rax],al
	add    al,BYTE PTR [rax]
	add    BYTE PTR [rax],al
	add    eax,DWORD PTR [rax]
	add    al,0x0
	add    BYTE PTR [rax],al
	add    BYTE PTR [rax],al
	add    al,0x0

Disassemblamento della sezione .gnu.version_r:

<.gnu.version_r>:
	add    DWORD PTR [rax],eax
	add    eax,DWORD PTR [rax]
	cmp    al,BYTE PTR [rax]
	add    BYTE PTR [rax],al
	adc    BYTE PTR [rax],al
	add    BYTE PTR [rax],al
	add    BYTE PTR [rax],al
	add    BYTE PTR [rax],al
	jne    <_init-0xa6c>
	imul   ecx,DWORD PTR [rcx],0x40000
	add    BYTE PTR [rax],r8b
	add    BYTE PTR [rax],dl
	add    BYTE PTR [rax],al
	add    BYTE PTR [rcx+rbp*2],dl
	imul   ecx,DWORD PTR [rip+0x30000],0x50        # <_end+0x2c56c>
	adc    BYTE PTR [rax],al
	add    BYTE PTR [rax],al
	mov    ah,0x91
	xchg   esi,eax
	(bad)
	add    BYTE PTR [rax],al
	add    al,BYTE PTR [rax]
	pop    rdx
	add    BYTE PTR [rax],al
	add    BYTE PTR [rax],al
	add    BYTE PTR [rax],al
	...

Disassemblamento della sezione .rela.dyn:

<.rela.dyn>:
	sar    BYTE PTR [rip+0x0],1        # <_init-0xa52>
	add    BYTE PTR [rax],al
	or     BYTE PTR [rax],al
	add    BYTE PTR [rax],al
	add    BYTE PTR [rax],al
	add    BYTE PTR [rax],al
	rex adc DWORD PTR [rax],eax
	add    BYTE PTR [rax],al
	add    BYTE PTR [rax],al
	add    al,bl
	cmp    eax,0x0
	add    BYTE PTR [rax],al
	or     BYTE PTR [rax],al
	add    BYTE PTR [rax],al
	add    BYTE PTR [rax],al
	add    BYTE PTR [rax],al
	lock adc BYTE PTR [rax],al
	add    BYTE PTR [rax],al
	add    BYTE PTR [rax],al
	add    BYTE PTR [rax],bl
	rex add BYTE PTR [rax],al
	add    BYTE PTR [rax],al
	add    BYTE PTR [rax],al
	or     BYTE PTR [rax],al
	add    BYTE PTR [rax],al
	add    BYTE PTR [rax],al
	add    BYTE PTR [rax],al
	sbb    BYTE PTR [rax+0x0],al
	add    BYTE PTR [rax],al
	add    BYTE PTR [rax],al
	add    al,al
	(bad)
	add    BYTE PTR [rax],al
	add    BYTE PTR [rax],al
	add    BYTE PTR [rax],al
	(bad)
	add    BYTE PTR [rax],al
	add    BYTE PTR [rcx],al
	...
	add    BYTE PTR [rax],al
	add    al,cl
	(bad)
	add    BYTE PTR [rax],al
	add    BYTE PTR [rax],al
	add    BYTE PTR [rax],al
	(bad)
	add    BYTE PTR [rax],al
	add    BYTE PTR [rdx],al
	...
	add    BYTE PTR [rax],al
	add    al,dl
	(bad)
	add    BYTE PTR [rax],al
	add    BYTE PTR [rax],al
	add    BYTE PTR [rax],al
	(bad)
	add    BYTE PTR [rax],al
	add    BYTE PTR [rip+0x0],al        # <_init-0x9cf>
	add    BYTE PTR [rax],al
	add    BYTE PTR [rax],al
	add    BYTE PTR [rax],al
	add    al,bl
	(bad)
	add    BYTE PTR [rax],al
	add    BYTE PTR [rax],al
	add    BYTE PTR [rax],al
	(bad)
	add    BYTE PTR [rax],al
	add    BYTE PTR [rsi],al
	...
	add    BYTE PTR [rax],al
	add    al,ah
	(bad)
	add    BYTE PTR [rax],al
	add    BYTE PTR [rax],al
	add    BYTE PTR [rax],al
	(bad)
	add    BYTE PTR [rax],al
	add    BYTE PTR [rdi],al
	...

Disassemblamento della sezione .rela.plt:

<.rela.plt>:
	add    BYTE PTR [rax+0x0],al
	add    BYTE PTR [rax],al
	add    BYTE PTR [rax],al
	add    BYTE PTR [rdi],al
	add    BYTE PTR [rax],al
	add    BYTE PTR [rbx],al
	...
	add    BYTE PTR [rax],al
	add    BYTE PTR [rax],cl
	rex add BYTE PTR [rax],al
	add    BYTE PTR [rax],al
	add    BYTE PTR [rax],al
	(bad)
	add    BYTE PTR [rax],al
	add    BYTE PTR [rax+rax*1],al
	...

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

Disassemblamento della sezione .rodata:

<_IO_stdin_used>:
	add    DWORD PTR [rax],eax
	add    al,BYTE PTR [rax]
	jbe    <__GNU_EH_FRAME_HDR+0x57>
	ins    BYTE PTR [rdi],dx
	outs   dx,DWORD PTR [rsi]
	jb     <__GNU_EH_FRAME_HDR+0x5f>
	cmp    ah,BYTE PTR [rax]
	.byte 0x25
	or     al,BYTE PTR fs:[rax]

Disassemblamento della sezione .eh_frame_hdr:

<__GNU_EH_FRAME_HDR>:
	add    DWORD PTR [rbx],ebx
	add    edi,DWORD PTR [rbx]
	and    al,0x0
	add    BYTE PTR [rax],al
	add    eax,DWORD PTR [rax]
	add    BYTE PTR [rax],al
	adc    al,dh
	(bad)
	call   FWORD PTR [rax+0x0]
	add    BYTE PTR [rax],al
	rex
	lock (bad)
	inc    DWORD PTR [rax+0x0]
	add    BYTE PTR [rax],al
	cmp    ecx,esi
	(bad)
	.byte 0xff
	add    BYTE PTR [rax],0x0
	...

Disassemblamento della sezione .eh_frame:

<__FRAME_END__-0x78>:
	adc    al,0x0
	add    BYTE PTR [rax],al
	add    BYTE PTR [rax],al
	add    BYTE PTR [rax],al
	add    DWORD PTR [rdx+0x52],edi
	add    BYTE PTR [rcx],al
	js     <__GNU_EH_FRAME_HDR+0x47>
	add    DWORD PTR [rbx],ebx
	or     al,0x7
	or     BYTE PTR [rax+0x14000001],dl
	add    BYTE PTR [rax],al
	add    BYTE PTR [rax+rax*1],bl
	add    BYTE PTR [rax],al
	clc
	out    dx,eax
	(bad)
	jmp    QWORD PTR [rsi]
	add    BYTE PTR [rax],al
	add    BYTE PTR [rax],al
	rex.R (bad)
	adc    BYTE PTR [rax],al
	add    BYTE PTR [rax],al
	add    BYTE PTR [rax+rax*1],ah
	add    BYTE PTR [rax],al
	xor    al,0x0
	add    BYTE PTR [rax],al
	mov    al,0xef
	(bad)
	push   QWORD PTR [rax]
	add    BYTE PTR [rax],al
	add    BYTE PTR [rax],al
	(bad)
	adc    BYTE PTR [rsi+0xe],al
	sbb    BYTE PTR [rdx+0xf],cl
	or     esi,DWORD PTR [rdi+0x8]
	add    BYTE PTR [rax],0x3f
	sbb    bh,BYTE PTR [rbx]
	sub    dh,BYTE PTR [rbx]
	and    al,0x22
	add    BYTE PTR [rax],al
	add    BYTE PTR [rax],al
	sbb    al,0x0
	add    BYTE PTR [rax],al
	pop    rsp
	add    BYTE PTR [rax],al
	add    BYTE PTR [rcx+0x75fffff0],dh
	add    BYTE PTR [rax],al
	add    BYTE PTR [rax],al
	rex.B (bad)
	adc    BYTE PTR [rsi+0x60d4302],al
	add    dh,BYTE PTR [rax+0xc]
	(bad)
	or     BYTE PTR [rax],al
	...

<__FRAME_END__>:
	add    BYTE PTR [rax],al
	...

Disassemblamento della sezione .sframe:

<.sframe>:
	loop   <__GNU_EH_FRAME_HDR+0x88>
	add    eax,DWORD PTR [rip+0xf80003]        # <_end+0xf7e09b>
	add    eax,DWORD PTR [rax]
	add    BYTE PTR [rax],al
	(bad)
	add    BYTE PTR [rax],al
	add    BYTE PTR [rax],ah
	add    BYTE PTR [rax],al
	add    BYTE PTR [rax],al
	add    BYTE PTR [rax],al
	add    BYTE PTR [rax],dh
	add    BYTE PTR [rax],al
	add    BYTE PTR [rdi+rbp*8-0x1],cl
	(bad)
	(bad)
	(bad)
	(bad)
	call   QWORD PTR [rax]
	add    BYTE PTR [rax],al
	add    BYTE PTR [rdx],cl
	add    BYTE PTR [rax],al
	add    BYTE PTR [rdi+rbp*8-0x1],cl
	(bad)
	(bad)
	(bad)
	(bad)
	jmp    QWORD PTR [rax]
	add    BYTE PTR [rax],al
	add    BYTE PTR [rip+0x5c000000],dl        # <_end+0x5bffe0cd>
	out    dx,eax
	(bad)
	(bad)
	(bad)
	(bad)
	(bad)
	jmp    QWORD PTR [rsi]
	add    BYTE PTR [rax],al
	add    BYTE PTR [rax],al
	add    BYTE PTR [rax],al
	add    BYTE PTR [rdx],al
	add    BYTE PTR [rax],al
	add    BYTE PTR [rax],al
	add    BYTE PTR [rbx],al
	or     BYTE PTR [rax+rax*1],al
	add    al,BYTE PTR [rax]
	add    BYTE PTR [rax],al
	add    BYTE PTR [rax],al
	add    edx,DWORD PTR [rax]
	(bad)
	add    ebx,DWORD PTR [rax]
	add    al,BYTE PTR [rax]
	adc    BYTE PTR [rax],al
	adc    BYTE PTR [rax],al
	add    ecx,DWORD PTR [rax]
	or     eax,DWORD PTR [rbx]
	.byte 0x10

Disassemblamento della sezione .note.gnu.property:

<.note.gnu.property>:
	add    al,0x0
	add    BYTE PTR [rax],al
	xor    BYTE PTR [rax],al
	add    BYTE PTR [rax],al
	add    eax,0x47000000
	rex.WRX push rbp
	add    BYTE PTR [rdx],al
	add    BYTE PTR [rax],0xc0
	add    al,0x0
	add    BYTE PTR [rax],al
	add    DWORD PTR [rax],eax
	add    BYTE PTR [rax],al
	add    BYTE PTR [rax],al
	add    BYTE PTR [rax],al
	add    DWORD PTR [rax],eax
	add    eax,eax
	add    al,0x0
	add    BYTE PTR [rax],al
	or     DWORD PTR [rax],eax
	add    BYTE PTR [rax],al
	add    BYTE PTR [rax],al
	add    BYTE PTR [rax],al
	add    al,BYTE PTR [rax]
	add    eax,eax
	add    al,0x0
	add    BYTE PTR [rax],al
	add    DWORD PTR [rax],eax
	add    BYTE PTR [rax],al
	add    BYTE PTR [rax],al
	...

Disassemblamento della sezione .note.ABI-tag:

<__abi_tag>:
	add    al,0x0
	add    BYTE PTR [rax],al
	adc    BYTE PTR [rax],al
	add    BYTE PTR [rax],al
	add    DWORD PTR [rax],eax
	add    BYTE PTR [rax],al
	rex.RXB
	rex.WRX push rbp
	add    BYTE PTR [rax],al
	add    BYTE PTR [rax],al
	add    BYTE PTR [rax+rax*1],al
	add    BYTE PTR [rax],al
	add    al,0x0
	add    BYTE PTR [rax],al
	add    BYTE PTR [rax],al
	...

Disassemblamento della sezione .init_array:

<__frame_dummy_init_array_entry>:
	rex adc DWORD PTR [rax],eax
	add    BYTE PTR [rax],al
	add    BYTE PTR [rax],al
	...

Disassemblamento della sezione .fini_array:

<__do_global_dtors_aux_fini_array_entry>:
	lock adc BYTE PTR [rax],al
	add    BYTE PTR [rax],al
	add    BYTE PTR [rax],al
	...

Disassemblamento della sezione .dynamic:

<_DYNAMIC>:
	add    DWORD PTR [rax],eax
	add    BYTE PTR [rax],al
	add    BYTE PTR [rax],al
	add    BYTE PTR [rax],al
	cmp    al,BYTE PTR [rax]
	add    BYTE PTR [rax],al
	add    BYTE PTR [rax],al
	add    BYTE PTR [rax],al
	or     al,0x0
	add    BYTE PTR [rax],al
	add    BYTE PTR [rax],al
	add    BYTE PTR [rax],al
	add    BYTE PTR [rax],dl
	add    BYTE PTR [rax],al
	add    BYTE PTR [rax],al
	add    BYTE PTR [rax],al
	or     eax,0x0
	add    BYTE PTR [rax],al
	add    al,al
	adc    DWORD PTR [rax],eax
	add    BYTE PTR [rax],al
	add    BYTE PTR [rax],al
	add    BYTE PTR [rcx],bl
	add    BYTE PTR [rax],al
	add    BYTE PTR [rax],al
	add    BYTE PTR [rax],al
	add    al,dl
	cmp    eax,0x0
	add    BYTE PTR [rax],al
	sbb    eax,DWORD PTR [rax]
	add    BYTE PTR [rax],al
	add    BYTE PTR [rax],al
	add    BYTE PTR [rax],al
	or     BYTE PTR [rax],al
	add    BYTE PTR [rax],al
	add    BYTE PTR [rax],al
	add    BYTE PTR [rax],al
	sbb    al,BYTE PTR [rax]
	add    BYTE PTR [rax],al
	add    BYTE PTR [rax],al
	add    BYTE PTR [rax],al
	fdivr  DWORD PTR [rip+0x0]        # <_DYNAMIC+0x5e>
	add    BYTE PTR [rax],al
	sbb    al,0x0
	add    BYTE PTR [rax],al
	add    BYTE PTR [rax],al
	add    BYTE PTR [rax],al
	or     BYTE PTR [rax],al
	add    BYTE PTR [rax],al
	add    BYTE PTR [rax],al
	add    BYTE PTR [rax],al
	cmc
	(bad)
	jmp    FWORD PTR [rdi+0x0]
	add    BYTE PTR [rax],al
	add    al,cl
	add    eax,DWORD PTR [rax]
	add    BYTE PTR [rax],al
	add    BYTE PTR [rax],al
	add    BYTE PTR [rip+0x0],al        # <_DYNAMIC+0x85>
	add    BYTE PTR [rax],al
	add    BYTE PTR [rax+0x4],ch
	add    BYTE PTR [rax],al
	add    BYTE PTR [rsi],al
	add    BYTE PTR [rax],al
	add    BYTE PTR [rax],al
	add    BYTE PTR [rax],al
	add    al,ch
	add    eax,DWORD PTR [rax]
	add    BYTE PTR [rax],al
	add    BYTE PTR [rax],al
	add    BYTE PTR [rdx],cl
	add    BYTE PTR [rax],al
	add    BYTE PTR [rax],al
	add    BYTE PTR [rax],al
	add    BYTE PTR [rdx+0x0],ch
	add    BYTE PTR [rax],al
	add    BYTE PTR [rbx],cl
	add    BYTE PTR [rax],al
	add    BYTE PTR [rax],al
	add    BYTE PTR [rax],al
	add    BYTE PTR [rax],bl
	add    BYTE PTR [rax],al
	add    BYTE PTR [rax],al
	add    BYTE PTR [rax],al
	add    BYTE PTR [rip+0x0],dl        # <_DYNAMIC+0xc5>
	...
	add    BYTE PTR [rax],al
	add    BYTE PTR [rbx],al
	add    BYTE PTR [rax],al
	add    BYTE PTR [rax],al
	add    BYTE PTR [rax],al
	add    al,ch
	(bad)
	add    BYTE PTR [rax],al
	add    BYTE PTR [rax],al
	add    BYTE PTR [rax],al
	add    al,BYTE PTR [rax]
	add    BYTE PTR [rax],al
	add    BYTE PTR [rax],al
	add    BYTE PTR [rax],al
	xor    BYTE PTR [rax],al
	add    BYTE PTR [rax],al
	add    BYTE PTR [rax],al
	add    BYTE PTR [rax],al
	adc    al,0x0
	add    BYTE PTR [rax],al
	add    BYTE PTR [rax],al
	add    BYTE PTR [rax],al
	(bad)
	add    BYTE PTR [rax],al
	add    BYTE PTR [rax],al
	add    BYTE PTR [rax],al
	add    BYTE PTR [rdi],dl
	add    BYTE PTR [rax],al
	add    BYTE PTR [rax],al
	add    BYTE PTR [rax],al
	add    BYTE PTR [rax+0x6],ch
	add    BYTE PTR [rax],al
	add    BYTE PTR [rax],al
	add    BYTE PTR [rax],al
	(bad)
	add    BYTE PTR [rax],al
	add    BYTE PTR [rax],al
	add    BYTE PTR [rax],al
	add    BYTE PTR [rax+0x5],ch
	add    BYTE PTR [rax],al
	add    BYTE PTR [rax],cl
	add    BYTE PTR [rax],al
	add    BYTE PTR [rax],al
	add    BYTE PTR [rax],al
	add    al,al
	add    BYTE PTR [rax],al
	add    BYTE PTR [rax],al
	add    BYTE PTR [rax],al
	add    BYTE PTR [rcx],cl
	add    BYTE PTR [rax],al
	add    BYTE PTR [rax],al
	add    BYTE PTR [rax],al
	add    BYTE PTR [rax],bl
	add    BYTE PTR [rax],al
	add    BYTE PTR [rax],al
	add    BYTE PTR [rax],al
	add    bl,bh
	(bad)
	jmp    FWORD PTR [rdi+0x0]
	add    BYTE PTR [rax],al
	add    BYTE PTR [rax],al
	add    BYTE PTR [rax],al
	or     BYTE PTR [rax],al
	add    BYTE PTR [rax],al
	add    dh,bh
	(bad)
	jmp    FWORD PTR [rdi+0x0]
	add    BYTE PTR [rax],al
	add    BYTE PTR [rax+0x5],ch
	add    BYTE PTR [rax],al
	add    BYTE PTR [rax],al
	add    BYTE PTR [rax],al
	(bad)
	(bad)
	jmp    FWORD PTR [rdi+0x0]
	add    BYTE PTR [rax],al
	add    BYTE PTR [rcx],al
	add    BYTE PTR [rax],al
	add    BYTE PTR [rax],al
	add    BYTE PTR [rax],al
	add    al,dh
	(bad)
	jmp    FWORD PTR [rdi+0x0]
	add    BYTE PTR [rax],al
	add    BYTE PTR [rdx+0x5],dl
	add    BYTE PTR [rax],al
	add    BYTE PTR [rax],al
	add    BYTE PTR [rax],al
	stc
	(bad)
	jmp    FWORD PTR [rdi+0x0]
	add    BYTE PTR [rax],al
	add    BYTE PTR [rbx],al
	...

Disassemblamento della sezione .got:

<.got>:
	...

Disassemblamento della sezione .got.plt:

<_GLOBAL_OFFSET_TABLE_>:
	loopne <__TMC_END__+0x7>
	...
	add    BYTE PTR [rax],al
	ss adc BYTE PTR [rax],al
	add    BYTE PTR [rax],al
	add    BYTE PTR [rax],al
	add    BYTE PTR [rsi+0x10],al
	add    BYTE PTR [rax],al
	add    BYTE PTR [rax],al
	...

Disassemblamento della sezione .data:

<__data_start>:
	...

<__dso_handle>:
	sbb    BYTE PTR [rax+0x0],al
	add    BYTE PTR [rax],al
	add    BYTE PTR [rax],al
	...

Disassemblamento della sezione .comment:

<.comment>:
	rex.RXB
	rex.XB
	rex.XB cmp spl,BYTE PTR [r8]
	sub    BYTE PTR [rdi+0x4e],al
	push   rbp
	sub    DWORD PTR [rax],esp
	xor    DWORD PTR [rsi],esi
	cs xor ch,BYTE PTR [rsi]
	xor    DWORD PTR [rax],esp
	xor    dh,BYTE PTR [rax]
	xor    dh,BYTE PTR [rsi]
	xor    BYTE PTR [rax],bh
	xor    DWORD PTR [rax],esi
	...
