movq	(%r13), %rdi
vmovsd	-24(%rbx,%r15), %xmm0
leaq	L_.str.5(%rip), %r14
movq	%r14, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r13), %rdi
vmovsd	-16(%rbx,%r15), %xmm0
movq	%r14, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r13), %rdi
vmovsd	-8(%rbx,%r15), %xmm0
movq	%r14, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r13), %rdi
vmovsd	(%rbx,%r15), %xmm0
movq	%r14, %rsi
movb	$1, %al
callq	_fprintf
subq	$-128, %r15
movq	-120(%rbp), %rdx
addq	$16, %rdx
movq	-128(%rbp), %rcx
addq	$16, %rcx
movq	-136(%rbp), %rdi
addq	$16, %rdi
movq	-144(%rbp), %rsi
addq	$16, %rsi
cmpq	$16000, %r15
je	LBB0_25
movq	%r13, %r14
movq	%rdx, -120(%rbp)
movabsq	$-3689348814741910323, %rax
mulxq	%rax, %rdx, %rdx
movq	%rdx, -112(%rbp)
movq	%rcx, -128(%rbp)
movq	%rcx, %rdx
mulxq	%rax, %rcx, %rcx
movq	%rcx, -104(%rbp)
movq	%rdi, -136(%rbp)
movq	%rdi, %rdx
mulxq	%rax, %r13, %r13
movq	%rsi, -144(%rbp)
movq	%rsi, %rdx
mulxq	%rax, %rax, %rax
shrl	$4, %eax
leal	(%rax,%rax,4), %eax
shll	$5, %eax
addl	-48(%rbp), %eax
cmpl	%r15d, %eax
jne	LBB0_18
movq	(%r14), %rsi
movl	$10, %edi
callq	_fputc
shrq	$4, %r13
leaq	(%r13,%r13,4), %r13
shlq	$5, %r13
addq	$-32, %r13
movq	(%r14), %rdi
vmovsd	-120(%rbx,%r15), %xmm0
leaq	L_.str.5(%rip), %r12
movq	%r12, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r14), %rdi
vmovsd	-112(%rbx,%r15), %xmm0
movq	%r12, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r14), %rdi
vmovsd	-104(%rbx,%r15), %xmm0
movq	%r12, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r14), %rdi
vmovsd	-96(%rbx,%r15), %xmm0
movq	%r12, %rsi
movb	$1, %al
callq	_fprintf
addl	-48(%rbp), %r13d
cmpl	%r15d, %r13d
movq	%r14, %r13
jne	LBB0_20
movq	(%r13), %rsi
movl	$10, %edi
callq	_fputc
movq	-104(%rbp), %rax
shrq	$4, %rax
leaq	(%rax,%rax,4), %r12
shlq	$5, %r12
addq	$-64, %r12
movq	(%r13), %rdi
vmovsd	-88(%rbx,%r15), %xmm0
leaq	L_.str.5(%rip), %r14
movq	%r14, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r13), %rdi
vmovsd	-80(%rbx,%r15), %xmm0
movq	%r14, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r13), %rdi
vmovsd	-72(%rbx,%r15), %xmm0
movq	%r14, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r13), %rdi
vmovsd	-64(%rbx,%r15), %xmm0
movq	%r14, %rsi
movb	$1, %al
callq	_fprintf
addl	-48(%rbp), %r12d
cmpl	%r15d, %r12d
jne	LBB0_22
movq	(%r13), %rsi
movl	$10, %edi
callq	_fputc
movq	-112(%rbp), %rax
shrq	$4, %rax
leaq	(%rax,%rax,4), %r12
shlq	$5, %r12
addq	$-96, %r12
movq	(%r13), %rdi
vmovsd	-56(%rbx,%r15), %xmm0
leaq	L_.str.5(%rip), %r14
movq	%r14, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r13), %rdi
vmovsd	-48(%rbx,%r15), %xmm0
movq	%r14, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r13), %rdi
vmovsd	-40(%rbx,%r15), %xmm0
movq	%r14, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r13), %rdi
vmovsd	-32(%rbx,%r15), %xmm0
movq	%r14, %rsi
movb	$1, %al
callq	_fprintf
addl	-48(%rbp), %r12d
cmpl	%r15d, %r12d
jne	LBB0_24
movq	(%r13), %rsi
movl	$10, %edi
callq	_fputc
jmp	LBB0_24
