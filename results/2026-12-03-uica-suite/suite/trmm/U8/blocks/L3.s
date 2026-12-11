movq	(%r15), %rdi
movq	64(%rsp), %rbx
vmovsd	-24(%rbx,%r12,8), %xmm0
leaq	L_.str.5(%rip), %r14
movq	%r14, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r15), %rdi
vmovsd	-16(%rbx,%r12,8), %xmm0
movq	%r14, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r15), %rdi
vmovsd	-8(%rbx,%r12,8), %xmm0
movq	%r14, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r15), %rdi
vmovsd	(%rbx,%r12,8), %xmm0
movq	%r14, %rsi
movb	$1, %al
callq	_fprintf
addq	$8, %r12
addl	$8, %r13d
movl	48(%rsp), %eax
addl	$8, %eax
cmpq	$1200, %r12
je	LBB0_40
movl	%eax, 48(%rsp)
movl	%eax, %eax
movl	$3435973837, %ecx
imulq	%rcx, %rax
shrq	$36, %rax
leal	(%rax,%rax,4), %eax
movq	16(%rsp), %rcx
leal	(%rcx,%rax,4), %eax
cmpl	%r12d, %eax
jne	LBB0_37
movq	(%r15), %rsi
movl	$10, %edi
callq	_fputc
movl	%r13d, %eax
movl	$3435973837, %ecx
imulq	%rcx, %rax
shrq	$36, %rax
leal	(%rax,%rax,4), %eax
movq	24(%rsp), %rcx
leal	(%rcx,%rax,4), %eax
movq	%rax, 40(%rsp)
movq	(%r15), %rdi
movq	64(%rsp), %rbx
vmovsd	-56(%rbx,%r12,8), %xmm0
leaq	L_.str.5(%rip), %r14
movq	%r14, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r15), %rdi
vmovsd	-48(%rbx,%r12,8), %xmm0
movq	%r14, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r15), %rdi
vmovsd	-40(%rbx,%r12,8), %xmm0
movq	%r14, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r15), %rdi
vmovsd	-32(%rbx,%r12,8), %xmm0
movq	%r14, %rsi
movb	$1, %al
callq	_fprintf
cmpl	%r12d, 40(%rsp)
jne	LBB0_39
movq	(%r15), %rsi
movl	$10, %edi
callq	_fputc
jmp	LBB0_39
