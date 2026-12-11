movq	(%r14), %rdi
vmovsd	-24(%r12,%r15,8), %xmm0
leaq	L_.str.5(%rip), %rbx
movq	%rbx, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r14), %rdi
vmovsd	-16(%r12,%r15,8), %xmm0
movq	%rbx, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r14), %rdi
vmovsd	-8(%r12,%r15,8), %xmm0
movq	%rbx, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r14), %rdi
vmovsd	(%r12,%r15,8), %xmm0
movq	%rbx, %rsi
movb	$1, %al
callq	_fprintf
addq	$16, %r15
addl	$16, -52(%rbp)
addl	$16, -72(%rbp)
movl	-136(%rbp), %ebx
addl	$16, %ebx
movl	-120(%rbp), %eax
addl	$16, %eax
cmpq	%r15, -160(%rbp)
je	LBB0_73
movl	%eax, -120(%rbp)
movl	%eax, %eax
movl	$3435973837, %ecx
imulq	%rcx, %rax
shrq	$36, %rax
leal	(%rax,%rax,4), %eax
movq	-88(%rbp), %rcx
leal	(%rcx,%rax,4), %eax
cmpl	%r15d, %eax
jne	LBB0_66
movq	(%r14), %rsi
movl	$10, %edi
callq	_fputc
movl	%ebx, -136(%rbp)
movl	%ebx, %eax
movl	$3435973837, %ecx
imulq	%rcx, %rax
shrq	$36, %rax
leal	(%rax,%rax,4), %eax
movq	-96(%rbp), %rcx
leal	(%rcx,%rax,4), %ebx
movq	(%r14), %rdi
vmovsd	-120(%r12,%r15,8), %xmm0
leaq	L_.str.5(%rip), %r13
movq	%r13, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r14), %rdi
vmovsd	-112(%r12,%r15,8), %xmm0
movq	%r13, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r14), %rdi
vmovsd	-104(%r12,%r15,8), %xmm0
movq	%r13, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r14), %rdi
vmovsd	-96(%r12,%r15,8), %xmm0
movq	%r13, %rsi
movb	$1, %al
callq	_fprintf
cmpl	%r15d, %ebx
jne	LBB0_68
movq	(%r14), %rsi
movl	$10, %edi
callq	_fputc
movl	-72(%rbp), %eax
movl	$3435973837, %ecx
imulq	%rcx, %rax
shrq	$36, %rax
leal	(%rax,%rax,4), %eax
movq	-104(%rbp), %rcx
leal	(%rcx,%rax,4), %ebx
movq	(%r14), %rdi
vmovsd	-88(%r12,%r15,8), %xmm0
leaq	L_.str.5(%rip), %r13
movq	%r13, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r14), %rdi
vmovsd	-80(%r12,%r15,8), %xmm0
movq	%r13, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r14), %rdi
vmovsd	-72(%r12,%r15,8), %xmm0
movq	%r13, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r14), %rdi
vmovsd	-64(%r12,%r15,8), %xmm0
movq	%r13, %rsi
movb	$1, %al
callq	_fprintf
cmpl	%r15d, %ebx
jne	LBB0_70
movq	(%r14), %rsi
movl	$10, %edi
callq	_fputc
movl	-52(%rbp), %eax
movl	$3435973837, %ecx
imulq	%rcx, %rax
shrq	$36, %rax
leal	(%rax,%rax,4), %eax
movq	-112(%rbp), %rcx
leal	(%rcx,%rax,4), %ebx
movq	(%r14), %rdi
vmovsd	-56(%r12,%r15,8), %xmm0
leaq	L_.str.5(%rip), %r13
movq	%r13, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r14), %rdi
vmovsd	-48(%r12,%r15,8), %xmm0
movq	%r13, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r14), %rdi
vmovsd	-40(%r12,%r15,8), %xmm0
movq	%r13, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r14), %rdi
vmovsd	-32(%r12,%r15,8), %xmm0
movq	%r13, %rsi
movb	$1, %al
callq	_fprintf
cmpl	%r15d, %ebx
jne	LBB0_72
movq	(%r14), %rsi
movl	$10, %edi
callq	_fputc
jmp	LBB0_72
