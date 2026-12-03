movq	(%rbx), %rdi
movq	-48(%rbp), %r13
vmovsd	-24(%r13,%r14,8), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
movq	(%rbx), %rdi
vmovsd	-16(%r13,%r14,8), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
movq	(%rbx), %rdi
vmovsd	-8(%r13,%r14,8), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
movq	(%rbx), %rdi
vmovsd	(%r13,%r14,8), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
addq	$8, %r14
movl	-80(%rbp), %edx
addl	$8, %edx
movl	-84(%rbp), %ecx
addl	$8, %ecx
cmpq	$1200, %r14
movl	$3435973837, %r13d
je	LBB0_36
movl	%ecx, -84(%rbp)
movl	%ecx, %eax
imulq	%r13, %rax
shrq	$36, %rax
leal	(%rax,%rax,4), %eax
movq	-64(%rbp), %rcx
leal	(%rcx,%rax,4), %eax
cmpl	%r14d, %eax
movq	___stderrp@GOTPCREL(%rip), %rbx
jne	LBB0_33
movq	(%rbx), %rsi
movl	$10, %edi
movl	%edx, %ebx
callq	_fputc
movl	%ebx, %edx
movq	___stderrp@GOTPCREL(%rip), %rbx
movl	%edx, -80(%rbp)
movl	%edx, %eax
imulq	%r13, %rax
shrq	$36, %rax
leal	(%rax,%rax,4), %eax
movq	-72(%rbp), %rcx
leal	(%rcx,%rax,4), %eax
movq	%rax, -120(%rbp)
movq	(%rbx), %rdi
movq	-48(%rbp), %r13
vmovsd	-56(%r13,%r14,8), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
movq	(%rbx), %rdi
vmovsd	-48(%r13,%r14,8), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
movq	(%rbx), %rdi
vmovsd	-40(%r13,%r14,8), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
movq	(%rbx), %rdi
vmovsd	-32(%r13,%r14,8), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
cmpl	%r14d, -120(%rbp)
jne	LBB0_35
movq	(%rbx), %rsi
movl	$10, %edi
callq	_fputc
jmp	LBB0_35
