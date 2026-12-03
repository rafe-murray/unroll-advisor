movq	(%rbx), %rdi
vmovsd	-24(%r12,%r14,8), %xmm0
movq	%r15, %rsi
movb	$1, %al
callq	_fprintf
movq	(%rbx), %rdi
vmovsd	-16(%r12,%r14,8), %xmm0
movq	%r15, %rsi
movb	$1, %al
callq	_fprintf
movq	(%rbx), %rdi
vmovsd	-8(%r12,%r14,8), %xmm0
movq	%r15, %rsi
movb	$1, %al
callq	_fprintf
movq	(%rbx), %rdi
vmovsd	(%r12,%r14,8), %xmm0
movq	%r15, %rsi
movb	$1, %al
callq	_fprintf
addq	$4, %r14
addl	$4, %r13d
cmpq	$1200, %r14
je	LBB0_59
movl	%r13d, %eax
movl	$3435973837, %ecx
imulq	%rcx, %rax
shrq	$36, %rax
leal	(%rax,%rax,4), %eax
movq	-64(%rbp), %rcx
leal	(%rcx,%rax,4), %eax
cmpl	%r14d, %eax
jne	LBB0_58
movq	(%rbx), %rsi
movl	$10, %edi
callq	_fputc
jmp	LBB0_58
