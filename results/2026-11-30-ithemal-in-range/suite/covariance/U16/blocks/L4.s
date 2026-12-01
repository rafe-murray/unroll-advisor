movq	(%r15), %rdi
movq	-48(%rbp), %r12
vmovsd	-24(%r12,%rbx), %xmm0
leaq	L_.str.5(%rip), %r14
movq	%r14, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r15), %rdi
vmovsd	-16(%r12,%rbx), %xmm0
movq	%r14, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r15), %rdi
vmovsd	-8(%r12,%rbx), %xmm0
movq	%r14, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r15), %rdi
vmovsd	(%r12,%rbx), %xmm0
movq	%r14, %rsi
movb	$1, %al
callq	_fprintf
subq	$-128, %rbx
movq	-144(%rbp), %rdx
addq	$16, %rdx
movq	-152(%rbp), %rcx
addq	$16, %rcx
movq	-160(%rbp), %rdi
addq	$16, %rdi
movq	-168(%rbp), %rsi
addq	$16, %rsi
cmpq	$9600, %rbx
je	LBB0_38
movq	%r15, %r14
movq	%rdx, -144(%rbp)
movabsq	$-3689348814741910323, %rax
mulxq	%rax, %rdx, %rdx
movq	%rdx, -136(%rbp)
movq	%rcx, -152(%rbp)
movq	%rcx, %rdx
mulxq	%rax, %rcx, %rcx
movq	%rcx, -128(%rbp)
movq	%rdi, -160(%rbp)
movq	%rdi, %rdx
mulxq	%rax, %r15, %r15
movq	%rsi, -168(%rbp)
movq	%rsi, %rdx
mulxq	%rax, %rax, %rax
shrl	$4, %eax
leal	(%rax,%rax,4), %eax
shll	$5, %eax
addl	-56(%rbp), %eax
cmpl	%ebx, %eax
jne	LBB0_31
movq	(%r14), %rsi
movl	$10, %edi
callq	_fputc
shrq	$4, %r15
leaq	(%r15,%r15,4), %r15
shlq	$5, %r15
addq	$-32, %r15
movq	(%r14), %rdi
movq	-48(%rbp), %r12
vmovsd	-120(%r12,%rbx), %xmm0
leaq	L_.str.5(%rip), %r13
movq	%r13, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r14), %rdi
vmovsd	-112(%r12,%rbx), %xmm0
movq	%r13, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r14), %rdi
vmovsd	-104(%r12,%rbx), %xmm0
movq	%r13, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r14), %rdi
vmovsd	-96(%r12,%rbx), %xmm0
movq	%r13, %rsi
movb	$1, %al
callq	_fprintf
addl	-56(%rbp), %r15d
cmpl	%ebx, %r15d
movq	%r14, %r15
jne	LBB0_33
movq	(%r15), %rsi
movl	$10, %edi
callq	_fputc
movq	-128(%rbp), %rax
shrq	$4, %rax
leaq	(%rax,%rax,4), %r14
shlq	$5, %r14
addq	$-64, %r14
movq	(%r15), %rdi
movq	-48(%rbp), %r12
vmovsd	-88(%r12,%rbx), %xmm0
leaq	L_.str.5(%rip), %r13
movq	%r13, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r15), %rdi
vmovsd	-80(%r12,%rbx), %xmm0
movq	%r13, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r15), %rdi
vmovsd	-72(%r12,%rbx), %xmm0
movq	%r13, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r15), %rdi
vmovsd	-64(%r12,%rbx), %xmm0
movq	%r13, %rsi
movb	$1, %al
callq	_fprintf
addl	-56(%rbp), %r14d
cmpl	%ebx, %r14d
jne	LBB0_35
movq	(%r15), %rsi
movl	$10, %edi
callq	_fputc
movq	-136(%rbp), %rax
shrq	$4, %rax
leaq	(%rax,%rax,4), %r14
shlq	$5, %r14
addq	$-96, %r14
movq	(%r15), %rdi
movq	-48(%rbp), %r12
vmovsd	-56(%r12,%rbx), %xmm0
leaq	L_.str.5(%rip), %r13
movq	%r13, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r15), %rdi
vmovsd	-48(%r12,%rbx), %xmm0
movq	%r13, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r15), %rdi
vmovsd	-40(%r12,%rbx), %xmm0
movq	%r13, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r15), %rdi
vmovsd	-32(%r12,%rbx), %xmm0
movq	%r13, %rsi
movb	$1, %al
callq	_fprintf
addl	-56(%rbp), %r14d
cmpl	%ebx, %r14d
jne	LBB0_37
movq	(%r15), %rsi
movl	$10, %edi
callq	_fputc
jmp	LBB0_37
