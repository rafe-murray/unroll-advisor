movq	(%r13), %rdi
movq	-64(%rbp), %r12
vmovsd	-24(%r12,%r14,8), %xmm0
leaq	L_.str.5(%rip), %r15
movq	%r15, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r13), %rdi
vmovsd	-16(%r12,%r14,8), %xmm0
movq	%r15, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r13), %rdi
vmovsd	-8(%r12,%r14,8), %xmm0
movq	%r15, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r13), %rdi
vmovsd	(%r12,%r14,8), %xmm0
movq	%r15, %rsi
movb	$1, %al
callq	_fprintf
addq	$8, %r14
movl	-72(%rbp), %r15d
addl	$8, %r15d
movl	-76(%rbp), %eax
addl	$8, %eax
cmpq	$2000, %r14
movl	$3435973837, %r12d
je	LBB0_21
movl	%eax, -76(%rbp)
movl	%eax, %eax
imulq	%r12, %rax
shrq	$36, %rax
leal	(%rax,%rax,4), %eax
movq	-48(%rbp), %rcx
leal	(%rcx,%rax,4), %eax
cmpl	%r14d, %eax
movq	___stderrp@GOTPCREL(%rip), %r13
jne	LBB0_18
movq	(%r13), %rsi
movl	$10, %edi
callq	_fputc
movq	___stderrp@GOTPCREL(%rip), %r13
movl	%r15d, -72(%rbp)
movl	%r15d, %eax
imulq	%r12, %rax
shrq	$36, %rax
leal	(%rax,%rax,4), %eax
movq	-56(%rbp), %rcx
leal	(%rcx,%rax,4), %eax
movq	%rax, -104(%rbp)
movq	(%r13), %rdi
movq	-64(%rbp), %r12
vmovsd	-56(%r12,%r14,8), %xmm0
leaq	L_.str.5(%rip), %r15
movq	%r15, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r13), %rdi
vmovsd	-48(%r12,%r14,8), %xmm0
movq	%r15, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r13), %rdi
vmovsd	-40(%r12,%r14,8), %xmm0
movq	%r15, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r13), %rdi
vmovsd	-32(%r12,%r14,8), %xmm0
movq	%r15, %rsi
movb	$1, %al
callq	_fprintf
cmpl	%r14d, -104(%rbp)
jne	LBB0_20
movq	(%r13), %rsi
movl	$10, %edi
callq	_fputc
jmp	LBB0_20
