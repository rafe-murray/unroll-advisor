movq	(%r14), %rdi
movq	-64(%rbp), %rbx
vmovsd	-24(%rbx,%r12,8), %xmm0
leaq	L_.str.5(%rip), %r13
movq	%r13, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r14), %rdi
vmovsd	-16(%rbx,%r12,8), %xmm0
movq	%r13, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r14), %rdi
vmovsd	-8(%rbx,%r12,8), %xmm0
movq	%r13, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r14), %rdi
vmovsd	(%rbx,%r12,8), %xmm0
movq	%r13, %rsi
movb	$1, %al
callq	_fprintf
addq	$8, %r12
movl	-72(%rbp), %r13d
addl	$8, %r13d
movl	-76(%rbp), %eax
addl	$8, %eax
cmpq	$1200, %r12
movl	$3435973837, %ebx
je	LBB0_32
movl	%eax, -76(%rbp)
movl	%eax, %eax
imulq	%rbx, %rax
shrq	$36, %rax
leal	(%rax,%rax,4), %eax
movq	-48(%rbp), %rcx
leal	(%rcx,%rax,4), %eax
cmpl	%r12d, %eax
movq	___stderrp@GOTPCREL(%rip), %r14
jne	LBB0_29
movq	(%r14), %rsi
movl	$10, %edi
callq	_fputc
movq	___stderrp@GOTPCREL(%rip), %r14
movl	%r13d, -72(%rbp)
movl	%r13d, %eax
imulq	%rbx, %rax
shrq	$36, %rax
leal	(%rax,%rax,4), %eax
movq	-56(%rbp), %rcx
leal	(%rcx,%rax,4), %eax
movq	%rax, -120(%rbp)
movq	(%r14), %rdi
movq	-64(%rbp), %rbx
vmovsd	-56(%rbx,%r12,8), %xmm0
leaq	L_.str.5(%rip), %r13
movq	%r13, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r14), %rdi
vmovsd	-48(%rbx,%r12,8), %xmm0
movq	%r13, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r14), %rdi
vmovsd	-40(%rbx,%r12,8), %xmm0
movq	%r13, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r14), %rdi
vmovsd	-32(%rbx,%r12,8), %xmm0
movq	%r13, %rsi
movb	$1, %al
callq	_fprintf
cmpl	%r12d, -120(%rbp)
jne	LBB0_31
movq	(%r14), %rsi
movl	$10, %edi
callq	_fputc
jmp	LBB0_31
