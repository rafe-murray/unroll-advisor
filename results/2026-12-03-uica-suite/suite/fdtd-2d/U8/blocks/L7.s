movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rdi
movq	-48(%rbp), %rbx
vmovsd	-24(%rbx,%r12,8), %xmm0
leaq	L_.str.5(%rip), %r14
movq	%r14, %rsi
movb	$1, %al
callq	_fprintf
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rdi
vmovsd	-16(%rbx,%r12,8), %xmm0
movq	%r14, %rsi
movb	$1, %al
callq	_fprintf
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rdi
vmovsd	-8(%rbx,%r12,8), %xmm0
movq	%r14, %rsi
movb	$1, %al
callq	_fprintf
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rdi
vmovsd	(%rbx,%r12,8), %xmm0
movq	%r14, %rsi
movb	$1, %al
callq	_fprintf
addq	$8, %r12
movl	-88(%rbp), %edx
addl	$8, %edx
movl	-72(%rbp), %ecx
addl	$8, %ecx
cmpq	$1200, %r12
je	LBB0_61
movl	%ecx, -72(%rbp)
movl	%ecx, %eax
movl	$3435973837, %ecx
imulq	%rcx, %rax
shrq	$36, %rax
leal	(%rax,%rax,4), %eax
movq	-56(%rbp), %rcx
leal	(%rcx,%rax,4), %eax
cmpl	%r12d, %eax
movq	___stderrp@GOTPCREL(%rip), %rbx
jne	LBB0_58
movq	(%rbx), %rsi
movl	$10, %edi
movl	%edx, %ebx
callq	_fputc
movl	%ebx, %edx
movq	___stderrp@GOTPCREL(%rip), %rbx
movl	%edx, -88(%rbp)
movl	%edx, %eax
movl	$3435973837, %edx
imulq	%rdx, %rax
shrq	$36, %rax
leal	(%rax,%rax,4), %eax
movq	-64(%rbp), %rdx
leal	(%rdx,%rax,4), %eax
movq	%rax, -96(%rbp)
movq	(%rbx), %rdi
movq	-48(%rbp), %r14
vmovsd	-56(%r14,%r12,8), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
movq	(%rbx), %rdi
vmovsd	-48(%r14,%r12,8), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
movq	(%rbx), %rdi
vmovsd	-40(%r14,%r12,8), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
movq	(%rbx), %rdi
vmovsd	-32(%r14,%r12,8), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
cmpl	%r12d, -96(%rbp)
jne	LBB0_60
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rsi
movl	$10, %edi
callq	_fputc
jmp	LBB0_60
