movq	(%r14), %rdi
vmovsd	-24(%r12,%r13), %xmm0
movq	%r15, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r14), %rdi
vmovsd	-16(%r12,%r13), %xmm0
movq	%r15, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r14), %rdi
vmovsd	-8(%r12,%r13), %xmm0
movq	%r15, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r14), %rdi
vmovsd	(%r12,%r13), %xmm0
movq	%r15, %rsi
movb	$1, %al
callq	_fprintf
subq	$-128, %r13
movq	-160(%rbp), %rdx
addq	$16, %rdx
movq	-72(%rbp), %rcx
addq	$16, %rcx
movq	-80(%rbp), %rsi
addq	$16, %rsi
movq	-56(%rbp), %rbx
addq	$16, %rbx
cmpq	$9600, %r13
je	LBB0_63
movq	%r14, %r15
movq	%rdx, -160(%rbp)
movabsq	$-3689348814741910323, %rax
mulxq	%rax, %rdx, %rdx
movq	%rdx, -152(%rbp)
movq	%rcx, -72(%rbp)
movq	%rcx, %rdx
mulxq	%rax, %rcx, %rcx
movq	%rcx, -144(%rbp)
movq	%rsi, -80(%rbp)
movq	%rsi, %rdx
mulxq	%rax, %r14, %r14
movq	%rbx, -56(%rbp)
movq	%rbx, %rdx
mulxq	%rax, %rax, %rax
shrl	$4, %eax
leal	(%rax,%rax,4), %eax
shll	$5, %eax
addl	-48(%rbp), %eax
cmpl	%r13d, %eax
jne	LBB0_56
movq	(%r15), %rsi
movl	$10, %edi
callq	_fputc
shrq	$4, %r14
leaq	(%r14,%r14,4), %r14
shlq	$5, %r14
addq	$-32, %r14
movq	(%r15), %rdi
vmovsd	-120(%r12,%r13), %xmm0
leaq	L_.str.5(%rip), %rbx
movq	%rbx, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r15), %rdi
vmovsd	-112(%r12,%r13), %xmm0
movq	%rbx, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r15), %rdi
vmovsd	-104(%r12,%r13), %xmm0
movq	%rbx, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r15), %rdi
vmovsd	-96(%r12,%r13), %xmm0
movq	%rbx, %rsi
movb	$1, %al
callq	_fprintf
addl	-48(%rbp), %r14d
cmpl	%r13d, %r14d
movq	%r15, %r14
jne	LBB0_58
movq	(%r14), %rsi
movl	$10, %edi
callq	_fputc
movq	-144(%rbp), %rax
shrq	$4, %rax
leaq	(%rax,%rax,4), %rbx
shlq	$5, %rbx
addq	$-64, %rbx
movq	(%r14), %rdi
vmovsd	-88(%r12,%r13), %xmm0
leaq	L_.str.5(%rip), %r15
movq	%r15, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r14), %rdi
vmovsd	-80(%r12,%r13), %xmm0
movq	%r15, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r14), %rdi
vmovsd	-72(%r12,%r13), %xmm0
movq	%r15, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r14), %rdi
vmovsd	-64(%r12,%r13), %xmm0
movq	%r15, %rsi
movb	$1, %al
callq	_fprintf
addl	-48(%rbp), %ebx
cmpl	%r13d, %ebx
jne	LBB0_60
movq	(%r14), %rsi
movl	$10, %edi
callq	_fputc
movq	-152(%rbp), %rax
shrq	$4, %rax
leaq	(%rax,%rax,4), %rbx
shlq	$5, %rbx
addq	$-96, %rbx
movq	(%r14), %rdi
vmovsd	-56(%r12,%r13), %xmm0
movq	%r15, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r14), %rdi
vmovsd	-48(%r12,%r13), %xmm0
movq	%r15, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r14), %rdi
vmovsd	-40(%r12,%r13), %xmm0
movq	%r15, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r14), %rdi
vmovsd	-32(%r12,%r13), %xmm0
movq	%r15, %rsi
movb	$1, %al
callq	_fprintf
addl	-48(%rbp), %ebx
cmpl	%r13d, %ebx
jne	LBB0_62
movq	(%r14), %rsi
movl	$10, %edi
callq	_fputc
jmp	LBB0_62
