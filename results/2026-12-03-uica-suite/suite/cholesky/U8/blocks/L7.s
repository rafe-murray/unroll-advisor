movq	(%r13), %rdi
movq	-72(%rbp), %rbx
vmovsd	-24(%rbx,%r15,8), %xmm0
leaq	L_.str.5(%rip), %r12
movq	%r12, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r13), %rdi
vmovsd	-16(%rbx,%r15,8), %xmm0
movq	%r12, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r13), %rdi
vmovsd	-8(%rbx,%r15,8), %xmm0
movq	%r12, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r13), %rdi
vmovsd	(%rbx,%r15,8), %xmm0
movq	%r12, %rsi
movb	$1, %al
callq	_fprintf
addq	$8, %r15
addl	$8, %r14d
movl	-52(%rbp), %eax
addl	$8, %eax
cmpq	%r15, -128(%rbp)
movl	$3435973837, %r12d
je	LBB0_69
movl	%eax, -52(%rbp)
movl	%eax, %eax
imulq	%r12, %rax
shrq	$36, %rax
leal	(%rax,%rax,4), %eax
movq	-96(%rbp), %rcx
leal	(%rcx,%rax,4), %eax
cmpl	%r15d, %eax
jne	LBB0_66
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rsi
movl	$10, %edi
callq	_fputc
movl	%r14d, %eax
imulq	%r12, %rax
shrq	$36, %rax
leal	(%rax,%rax,4), %eax
movq	-64(%rbp), %rcx
leal	(%rcx,%rax,4), %r13d
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rdi
movq	-72(%rbp), %rbx
vmovsd	-56(%rbx,%r15,8), %xmm0
leaq	L_.str.5(%rip), %r12
movq	%r12, %rsi
movb	$1, %al
callq	_fprintf
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rdi
vmovsd	-48(%rbx,%r15,8), %xmm0
movq	%r12, %rsi
movb	$1, %al
callq	_fprintf
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rdi
vmovsd	-40(%rbx,%r15,8), %xmm0
movq	%r12, %rsi
movb	$1, %al
callq	_fprintf
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rdi
vmovsd	-32(%rbx,%r15,8), %xmm0
movq	%r12, %rsi
movb	$1, %al
callq	_fprintf
cmpl	%r15d, %r13d
movq	___stderrp@GOTPCREL(%rip), %r13
jne	LBB0_68
movq	(%r13), %rsi
movl	$10, %edi
callq	_fputc
jmp	LBB0_68
