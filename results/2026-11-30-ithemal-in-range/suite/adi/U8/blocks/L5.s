movq	(%r12), %rdi
movq	-48(%rbp), %r14
vmovsd	-24(%r14,%r15,8), %xmm0
leaq	L_.str.5(%rip), %rbx
movq	%rbx, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r12), %rdi
vmovsd	-16(%r14,%r15,8), %xmm0
movq	%rbx, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r12), %rdi
vmovsd	-8(%r14,%r15,8), %xmm0
movq	%rbx, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r12), %rdi
vmovsd	(%r14,%r15,8), %xmm0
movq	%rbx, %rsi
movb	$1, %al
callq	_fprintf
addq	$8, %r15
addl	$8, %r13d
movl	-80(%rbp), %eax
addl	$8, %eax
cmpq	$1000, %r15
movq	-176(%rbp), %r12
je	LBB0_40
movl	%eax, -80(%rbp)
movl	%eax, %eax
movl	$3435973837, %ecx
imulq	%rcx, %rax
shrq	$36, %rax
leal	(%rax,%rax,4), %eax
movq	-64(%rbp), %rcx
leal	(%rcx,%rax,4), %eax
cmpl	%r15d, %eax
jne	LBB0_37
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rsi
movl	$10, %edi
callq	_fputc
movl	%r13d, %eax
movl	$3435973837, %ecx
imulq	%rcx, %rax
shrq	$36, %rax
leal	(%rax,%rax,4), %eax
movq	-72(%rbp), %rcx
leal	(%rcx,%rax,4), %eax
movq	%rax, -112(%rbp)
movq	___stderrp@GOTPCREL(%rip), %r12
movq	(%r12), %rdi
movq	-48(%rbp), %r14
vmovsd	-56(%r14,%r15,8), %xmm0
leaq	L_.str.5(%rip), %rbx
movq	%rbx, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r12), %rdi
vmovsd	-48(%r14,%r15,8), %xmm0
movq	%rbx, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r12), %rdi
vmovsd	-40(%r14,%r15,8), %xmm0
movq	%rbx, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r12), %rdi
vmovsd	-32(%r14,%r15,8), %xmm0
movq	%rbx, %rsi
movb	$1, %al
callq	_fprintf
cmpl	%r15d, -112(%rbp)
jne	LBB0_39
movq	(%r12), %rsi
movl	$10, %edi
callq	_fputc
jmp	LBB0_39
