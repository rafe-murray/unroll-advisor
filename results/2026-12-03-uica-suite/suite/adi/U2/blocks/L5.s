movq	___stderrp@GOTPCREL(%rip), %r15
movq	(%r15), %rdi
movq	-56(%rbp), %r12
vmovsd	-8(%r12,%r14,8), %xmm0
leaq	L_.str.5(%rip), %rbx
movq	%rbx, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r15), %rdi
vmovsd	(%r12,%r14,8), %xmm0
movq	%rbx, %rsi
movb	$1, %al
callq	_fprintf
addq	$2, %r14
addl	$2, %r13d
cmpq	$1000, %r14
je	LBB0_31
movl	%r13d, %eax
movl	$3435973837, %ecx
imulq	%rcx, %rax
shrq	$36, %rax
leal	(%rax,%rax,4), %eax
movq	-48(%rbp), %rcx
leal	(%rcx,%rax,4), %eax
cmpl	%r14d, %eax
jne	LBB0_30
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rsi
movl	$10, %edi
callq	_fputc
jmp	LBB0_30
