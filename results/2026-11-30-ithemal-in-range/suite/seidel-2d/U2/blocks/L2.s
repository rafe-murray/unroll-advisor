movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rdi
movq	-56(%rbp), %r12
vmovsd	-8(%r12,%r14,8), %xmm0
leaq	L_.str.5(%rip), %r13
movq	%r13, %rsi
movb	$1, %al
callq	_fprintf
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rdi
vmovsd	(%r12,%r14,8), %xmm0
movq	%r13, %rsi
movb	$1, %al
callq	_fprintf
addq	$2, %r14
addl	$2, %r15d
cmpq	$2000, %r14
je	LBB0_18
movl	%r15d, %eax
movl	$3435973837, %ecx
imulq	%rcx, %rax
shrq	$36, %rax
leal	(%rax,%rax,4), %eax
movq	-48(%rbp), %rcx
leal	(%rcx,%rax,4), %eax
cmpl	%r14d, %eax
jne	LBB0_17
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rsi
movl	$10, %edi
callq	_fputc
jmp	LBB0_17
