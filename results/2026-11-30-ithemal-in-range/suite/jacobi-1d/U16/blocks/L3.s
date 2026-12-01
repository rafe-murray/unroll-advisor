movq	(%r12), %rdi
vmovsd	96(%rbx,%r15), %xmm0
leaq	L_.str.5(%rip), %r13
movq	%r13, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r12), %rdi
vmovsd	104(%rbx,%r15), %xmm0
movq	%r13, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r12), %rdi
vmovsd	112(%rbx,%r15), %xmm0
movq	%r13, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r12), %rdi
vmovsd	120(%rbx,%r15), %xmm0
movq	%r13, %rsi
movb	$1, %al
callq	_fprintf
movq	-88(%rbp), %rax
addq	$16, %rax
subq	$-128, %r15
movq	-80(%rbp), %rdx
addq	$16, %rdx
movq	-72(%rbp), %rcx
addq	$16, %rcx
movq	-64(%rbp), %rsi
addq	$16, %rsi
cmpq	$16000, %r15
je	LBB0_38
movq	%r12, %r13
movq	%rdx, -80(%rbp)
movabsq	$-3689348814741910323, %rdi
mulxq	%rdi, %rdx, %rdx
movq	%rdx, -56(%rbp)
movq	%rcx, -72(%rbp)
movq	%rcx, %rdx
mulxq	%rdi, %rcx, %rcx
movq	%rcx, -48(%rbp)
movq	%rsi, -64(%rbp)
movq	%rsi, %rdx
mulxq	%rdi, %r12, %r12
movq	%rax, -88(%rbp)
movq	%rax, %rdx
mulxq	%rdi, %rax, %rax
addl	%eax, %eax
andl	$131040, %eax
leal	(%rax,%rax,4), %eax
cmpw	%r15w, %ax
jne	LBB0_31
movq	(%r13), %rsi
movl	$10, %edi
callq	_fputc
shrq	$4, %r12
leaq	(%r12,%r12,4), %r12
shlq	$5, %r12
addq	$-32, %r12
movq	(%r13), %rdi
vmovsd	(%rbx,%r15), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
movq	(%r13), %rdi
vmovsd	8(%rbx,%r15), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
movq	(%r13), %rdi
vmovsd	16(%rbx,%r15), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
movq	(%r13), %rdi
vmovsd	24(%rbx,%r15), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
cmpw	%r15w, %r12w
movq	%r13, %r12
jne	LBB0_33
movq	(%r12), %rsi
movl	$10, %edi
callq	_fputc
movq	-48(%rbp), %rax
shrq	$4, %rax
leaq	(%rax,%rax,4), %r13
shlq	$5, %r13
addq	$-64, %r13
movq	(%r12), %rdi
vmovsd	32(%rbx,%r15), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
movq	(%r12), %rdi
vmovsd	40(%rbx,%r15), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
movq	(%r12), %rdi
vmovsd	48(%rbx,%r15), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
movq	(%r12), %rdi
vmovsd	56(%rbx,%r15), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
cmpw	%r15w, %r13w
jne	LBB0_35
movq	(%r12), %rsi
movl	$10, %edi
callq	_fputc
movq	-56(%rbp), %rax
shrq	$4, %rax
leaq	(%rax,%rax,4), %r13
shlq	$5, %r13
addq	$-96, %r13
movq	(%r12), %rdi
vmovsd	64(%rbx,%r15), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
movq	(%r12), %rdi
vmovsd	72(%rbx,%r15), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
movq	(%r12), %rdi
vmovsd	80(%rbx,%r15), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
movq	(%r12), %rdi
vmovsd	88(%rbx,%r15), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
cmpw	%r15w, %r13w
jne	LBB0_37
movq	(%r12), %rsi
movl	$10, %edi
callq	_fputc
jmp	LBB0_37
