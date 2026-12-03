movq	(%r14), %rdi
movq	-48(%rbp), %r15
vmovsd	-24(%r15,%rbx,8), %xmm0
leaq	L_.str.5(%rip), %r13
movq	%r13, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r14), %rdi
vmovsd	-16(%r15,%rbx,8), %xmm0
movq	%r13, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r14), %rdi
vmovsd	-8(%r15,%rbx,8), %xmm0
movq	%r13, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r14), %rdi
vmovsd	(%r15,%rbx,8), %xmm0
movq	%r13, %rsi
movb	$1, %al
callq	_fprintf
addq	$8, %rbx
addl	$8, %r12d
movl	-96(%rbp), %r15d
addl	$8, %r15d
cmpq	$120, %rbx
je	LBB0_39
movl	%r15d, -96(%rbp)
movl	%r15d, %eax
movl	$3435973837, %ecx
imulq	%rcx, %rax
shrq	$36, %rax
leal	(%rax,%rax,4), %eax
movq	-80(%rbp), %rcx
leal	(%rcx,%rax,4), %eax
cmpl	%ebx, %eax
jne	LBB0_36
movq	(%r14), %rsi
movl	$10, %edi
callq	_fputc
movl	%r12d, %eax
movl	$3435973837, %ecx
imulq	%rcx, %rax
shrq	$36, %rax
leal	(%rax,%rax,4), %eax
movq	-72(%rbp), %rcx
leal	(%rcx,%rax,4), %eax
movq	%rax, -88(%rbp)
movq	(%r14), %rdi
movq	-48(%rbp), %r15
vmovsd	-56(%r15,%rbx,8), %xmm0
leaq	L_.str.5(%rip), %r13
movq	%r13, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r14), %rdi
vmovsd	-48(%r15,%rbx,8), %xmm0
movq	%r13, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r14), %rdi
vmovsd	-40(%r15,%rbx,8), %xmm0
movq	%r13, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r14), %rdi
vmovsd	-32(%r15,%rbx,8), %xmm0
movq	%r13, %rsi
movb	$1, %al
callq	_fprintf
cmpl	%ebx, -88(%rbp)
jne	LBB0_38
movq	(%r14), %rsi
movl	$10, %edi
callq	_fputc
jmp	LBB0_38
