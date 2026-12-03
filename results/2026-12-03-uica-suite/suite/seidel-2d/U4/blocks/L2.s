movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rdi
movq	-56(%rbp), %r14
vmovsd	-24(%r14,%r15,8), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
movq	___stderrp@GOTPCREL(%rip), %r13
movq	(%r13), %rdi
vmovsd	-16(%r14,%r15,8), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
movq	(%r13), %rdi
vmovsd	-8(%r14,%r15,8), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
movq	(%r13), %rdi
vmovsd	(%r14,%r15,8), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
addq	$4, %r15
addl	$4, %r12d
cmpq	$2000, %r15
je	LBB0_19
movl	%r12d, %eax
movl	$3435973837, %ecx
imulq	%rcx, %rax
shrq	$36, %rax
leal	(%rax,%rax,4), %eax
movq	-48(%rbp), %rcx
leal	(%rcx,%rax,4), %eax
cmpl	%r15d, %eax
jne	LBB0_18
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rsi
movl	$10, %edi
callq	_fputc
jmp	LBB0_18
