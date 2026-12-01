movq	___stderrp@GOTPCREL(%rip), %rbx
movq	(%rbx), %rdi
vmovsd	-24(%r12,%r15,8), %xmm0
leaq	L_.str.5(%rip), %r14
movq	%r14, %rsi
movb	$1, %al
callq	_fprintf
movq	(%rbx), %rdi
vmovsd	-16(%r12,%r15,8), %xmm0
movq	%r14, %rsi
movb	$1, %al
callq	_fprintf
movq	(%rbx), %rdi
vmovsd	-8(%r12,%r15,8), %xmm0
movq	%r14, %rsi
movb	$1, %al
callq	_fprintf
movq	(%rbx), %rdi
vmovsd	(%r12,%r15,8), %xmm0
movq	%r14, %rsi
movb	$1, %al
callq	_fprintf
addq	$4, %r15
addl	$4, %r13d
cmpq	%r15, -80(%rbp)
je	LBB0_67
movl	%r13d, %eax
movl	$3435973837, %ecx
imulq	%rcx, %rax
shrq	$36, %rax
leal	(%rax,%rax,4), %eax
movq	-64(%rbp), %rcx
leal	(%rcx,%rax,4), %eax
cmpl	%r15d, %eax
jne	LBB0_66
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rsi
movl	$10, %edi
callq	_fputc
jmp	LBB0_66
