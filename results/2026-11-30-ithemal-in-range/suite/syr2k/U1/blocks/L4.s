movq	(%rbx), %rdi
vmovsd	(%r13,%r12,8), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
incq	%r12
incl	%r15d
cmpq	$1200, %r12
je	LBB0_47
movl	%r15d, %eax
movl	$3435973837, %ecx
imulq	%rcx, %rax
shrq	$36, %rax
leal	(%rax,%rax,4), %eax
leal	(%r14,%rax,4), %eax
cmpl	%r12d, %eax
jne	LBB0_46
movq	(%rbx), %rsi
movl	$10, %edi
callq	_fputc
jmp	LBB0_46
