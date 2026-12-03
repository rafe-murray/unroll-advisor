movq	(%r12), %rdi
vmovsd	(%r13,%r15,8), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
incq	%r15
incl	%r14d
cmpq	$1200, %r15
je	LBB0_32
movl	%r14d, %eax
movl	$3435973837, %ecx
imulq	%rcx, %rax
shrq	$36, %rax
leal	(%rax,%rax,4), %eax
leal	(%rbx,%rax,4), %eax
cmpl	%r15d, %eax
jne	LBB0_31
movq	(%r12), %rsi
movl	$10, %edi
callq	_fputc
jmp	LBB0_31
