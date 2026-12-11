movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rdi
movq	-56(%rbp), %r14
vmovsd	-24(%r14,%r12,8), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rdi
vmovsd	-16(%r14,%r12,8), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rdi
vmovsd	-8(%r14,%r12,8), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rdi
vmovsd	(%r14,%r12,8), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
addq	$4, %r12
addl	$4, %ebx
cmpq	$1200, %r12
je	LBB0_57
movl	%ebx, %eax
movl	$3435973837, %ecx
imulq	%rcx, %rax
shrq	$36, %rax
leal	(%rax,%rax,4), %eax
movq	-48(%rbp), %rcx
leal	(%rcx,%rax,4), %eax
cmpl	%r12d, %eax
jne	LBB0_56
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rsi
movl	$10, %edi
callq	_fputc
jmp	LBB0_56
