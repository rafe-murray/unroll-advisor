movq	___stderrp@GOTPCREL(%rip), %r15
movq	(%r15), %rdi
vmovsd	-8(%r14,%r12,8), %xmm0
leaq	L_.str.5(%rip), %rbx
movq	%rbx, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r15), %rdi
vmovsd	(%r14,%r12,8), %xmm0
movq	%rbx, %rsi
movb	$1, %al
callq	_fprintf
addq	$2, %r12
addl	$2, %r13d
cmpq	$1200, %r12
je	LBB0_36
movl	%r13d, %eax
movl	$3435973837, %ecx
imulq	%rcx, %rax
shrq	$36, %rax
leal	(%rax,%rax,4), %eax
movq	-48(%rbp), %rcx
leal	(%rcx,%rax,4), %eax
cmpl	%r12d, %eax
jne	LBB0_35
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rsi
movl	$10, %edi
callq	_fputc
jmp	LBB0_35
