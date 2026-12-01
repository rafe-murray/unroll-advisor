movq	(%r15), %rdi
movq	-56(%rbp), %r13
vmovsd	-24(%r13,%r12,8), %xmm0
leaq	L_.str.5(%rip), %rbx
movq	%rbx, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r15), %rdi
vmovsd	-16(%r13,%r12,8), %xmm0
movq	%rbx, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r15), %rdi
vmovsd	-8(%r13,%r12,8), %xmm0
movq	%rbx, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r15), %rdi
vmovq	(%r13,%r12,8), %xmm0
movq	%rbx, %rsi
movb	$1, %al
callq	_fprintf
addq	$8, %r12
movl	-44(%rbp), %r13d
addl	$8, %r13d
movl	-96(%rbp), %edi
addl	$8, %edi
cmpq	$160, %r12
je	LBB1_34
movl	%edi, -96(%rbp)
movl	%edi, %eax
movl	$3435973837, %ecx
imulq	%rcx, %rax
shrq	$36, %rax
leal	(%rax,%rax,4), %eax
movq	-80(%rbp), %rcx
leal	(%rcx,%rax,4), %eax
cmpl	%r12d, %eax
movq	___stderrp@GOTPCREL(%rip), %r15
jne	LBB1_31
movq	(%r15), %rsi
movl	$10, %edi
callq	_fputc
movq	___stderrp@GOTPCREL(%rip), %r15
movl	%r13d, -44(%rbp)
movl	%r13d, %eax
movl	$3435973837, %ecx
imulq	%rcx, %rax
shrq	$36, %rax
leal	(%rax,%rax,4), %eax
movq	-72(%rbp), %rcx
leal	(%rcx,%rax,4), %eax
movq	%rax, -88(%rbp)
movq	(%r15), %rdi
movq	-56(%rbp), %r13
vmovsd	-56(%r13,%r12,8), %xmm0
leaq	L_.str.5(%rip), %rbx
movq	%rbx, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r15), %rdi
vmovsd	-48(%r13,%r12,8), %xmm0
movq	%rbx, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r15), %rdi
vmovsd	-40(%r13,%r12,8), %xmm0
movq	%rbx, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r15), %rdi
vmovsd	-32(%r13,%r12,8), %xmm0
movq	%rbx, %rsi
movb	$1, %al
callq	_fprintf
cmpl	%r12d, -88(%rbp)
jne	LBB1_33
movq	(%r15), %rsi
movl	$10, %edi
callq	_fputc
jmp	LBB1_33
