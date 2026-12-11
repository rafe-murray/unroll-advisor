movq	(%r12), %rdi
movq	-48(%rbp), %r13
vmovsd	-24(%r13,%rbx,8), %xmm0
leaq	L_.str.5(%rip), %r15
movq	%r15, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r12), %rdi
vmovsd	-16(%r13,%rbx,8), %xmm0
movq	%r15, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r12), %rdi
vmovsd	-8(%r13,%rbx,8), %xmm0
movq	%r15, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r12), %rdi
vmovsd	(%r13,%rbx,8), %xmm0
movq	%r15, %rsi
movb	$1, %al
callq	_fprintf
addq	$8, %rbx
addl	$8, %r14d
movl	-64(%rbp), %eax
addl	$8, %eax
cmpq	$1200, %rbx
je	LBB0_50
movl	%eax, -64(%rbp)
movl	%eax, %eax
movl	$3435973837, %ecx
imulq	%rcx, %rax
shrq	$36, %rax
leal	(%rax,%rax,4), %eax
movq	-72(%rbp), %rcx
leal	(%rcx,%rax,4), %eax
cmpl	%ebx, %eax
jne	LBB0_47
movq	(%r12), %rsi
movl	$10, %edi
callq	_fputc
movl	%r14d, %eax
movl	$3435973837, %ecx
imulq	%rcx, %rax
shrq	$36, %rax
leal	(%rax,%rax,4), %eax
movq	-56(%rbp), %rcx
leal	(%rcx,%rax,4), %eax
movq	%rax, -80(%rbp)
movq	(%r12), %rdi
movq	-48(%rbp), %r13
vmovsd	-56(%r13,%rbx,8), %xmm0
leaq	L_.str.5(%rip), %r15
movq	%r15, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r12), %rdi
vmovsd	-48(%r13,%rbx,8), %xmm0
movq	%r15, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r12), %rdi
vmovsd	-40(%r13,%rbx,8), %xmm0
movq	%r15, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r12), %rdi
vmovsd	-32(%r13,%rbx,8), %xmm0
movq	%r15, %rsi
movb	$1, %al
callq	_fprintf
cmpl	%ebx, -80(%rbp)
jne	LBB0_49
movq	(%r12), %rsi
movl	$10, %edi
callq	_fputc
jmp	LBB0_49
