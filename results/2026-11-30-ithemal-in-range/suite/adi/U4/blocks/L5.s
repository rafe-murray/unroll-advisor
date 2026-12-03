movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rdi
movq	-56(%rbp), %rbx
vmovsd	-24(%rbx,%r13,8), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
movq	___stderrp@GOTPCREL(%rip), %r15
movq	(%r15), %rdi
vmovsd	-16(%rbx,%r13,8), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
movq	(%r15), %rdi
vmovsd	-8(%rbx,%r13,8), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
movq	(%r15), %rdi
vmovsd	(%rbx,%r13,8), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
addq	$4, %r13
addl	$4, %r14d
cmpq	$1000, %r13
je	LBB0_38
movl	%r14d, %eax
movl	$3435973837, %ecx
imulq	%rcx, %rax
shrq	$36, %rax
leal	(%rax,%rax,4), %eax
movq	-48(%rbp), %rcx
leal	(%rcx,%rax,4), %eax
cmpl	%r13d, %eax
jne	LBB0_37
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rsi
movl	$10, %edi
callq	_fputc
jmp	LBB0_37
