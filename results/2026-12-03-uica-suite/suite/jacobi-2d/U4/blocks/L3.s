movq	(%r12), %rdi
vmovsd	-24(%rbx,%r13,8), %xmm0
movq	%r15, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r12), %rdi
vmovsd	-16(%rbx,%r13,8), %xmm0
movq	%r15, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r12), %rdi
vmovsd	-8(%rbx,%r13,8), %xmm0
movq	%r15, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r12), %rdi
vmovsd	(%rbx,%r13,8), %xmm0
movq	%r15, %rsi
movb	$1, %al
callq	_fprintf
addq	$4, %r13
addl	$4, %r14d
cmpq	$1300, %r13
je	LBB0_35
movl	%r14d, %eax
movl	$3435973837, %ecx
imulq	%rcx, %rax
shrq	$36, %rax
leal	(%rax,%rax,4), %eax
movq	-48(%rbp), %rcx
leal	(%rcx,%rax,4), %eax
cmpl	%r13d, %eax
jne	LBB0_34
movq	(%r12), %rsi
movl	$10, %edi
callq	_fputc
jmp	LBB0_34
