movq	(%r13), %rdi
vmovsd	-8(%r14,%r12,8), %xmm0
leaq	L_.str.5(%rip), %rbx
movq	%rbx, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r13), %rdi
vmovsd	(%r14,%r12,8), %xmm0
movq	%rbx, %rsi
movb	$1, %al
callq	_fprintf
addq	$2, %r12
addl	$2, %r15d
cmpq	$1200, %r12
je	LBB0_39
movl	%r15d, %eax
movl	$3435973837, %ecx
imulq	%rcx, %rax
shrq	$36, %rax
leal	(%rax,%rax,4), %eax
movq	-48(%rbp), %rcx
leal	(%rcx,%rax,4), %eax
cmpl	%r12d, %eax
jne	LBB0_38
movq	(%r13), %rsi
movl	$10, %edi
callq	_fputc
jmp	LBB0_38
