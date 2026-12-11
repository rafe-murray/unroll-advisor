movq	(%r14), %rdi
movq	-48(%rbp), %r12
vmovsd	-24(%r12,%rbx,8), %xmm0
leaq	L_.str.5(%rip), %r13
movq	%r13, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r14), %rdi
vmovsd	-16(%r12,%rbx,8), %xmm0
movq	%r13, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r14), %rdi
vmovsd	-8(%r12,%rbx,8), %xmm0
movq	%r13, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r14), %rdi
vmovsd	(%r12,%rbx,8), %xmm0
movq	%r13, %rsi
movb	$1, %al
callq	_fprintf
addq	$8, %rbx
addl	$8, %r15d
movl	-72(%rbp), %ecx
addl	$8, %ecx
cmpq	$1200, %rbx
je	LBB0_43
movl	%ecx, -72(%rbp)
movl	%ecx, %eax
movl	$3435973837, %ecx
imulq	%rcx, %rax
shrq	$36, %rax
leal	(%rax,%rax,4), %eax
movq	-56(%rbp), %rcx
leal	(%rcx,%rax,4), %eax
cmpl	%ebx, %eax
jne	LBB0_40
movq	(%r14), %rsi
movl	$10, %edi
callq	_fputc
movl	%r15d, %eax
movl	$3435973837, %ecx
imulq	%rcx, %rax
shrq	$36, %rax
leal	(%rax,%rax,4), %eax
movq	-64(%rbp), %rcx
leal	(%rcx,%rax,4), %eax
movq	%rax, -144(%rbp)
movq	(%r14), %rdi
movq	-48(%rbp), %r12
vmovsd	-56(%r12,%rbx,8), %xmm0
leaq	L_.str.5(%rip), %r13
movq	%r13, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r14), %rdi
vmovsd	-48(%r12,%rbx,8), %xmm0
movq	%r13, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r14), %rdi
vmovsd	-40(%r12,%rbx,8), %xmm0
movq	%r13, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r14), %rdi
vmovsd	-32(%r12,%rbx,8), %xmm0
movq	%r13, %rsi
movb	$1, %al
callq	_fprintf
cmpl	%ebx, -144(%rbp)
jne	LBB0_42
movq	(%r14), %rsi
movl	$10, %edi
callq	_fputc
jmp	LBB0_42
