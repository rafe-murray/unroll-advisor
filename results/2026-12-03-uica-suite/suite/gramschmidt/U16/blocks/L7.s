movq	(%r12), %rdi
vmovsd	-24(%r13,%r15), %xmm0
leaq	L_.str.5(%rip), %rbx
movq	%rbx, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r12), %rdi
vmovsd	-16(%r13,%r15), %xmm0
movq	%rbx, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r12), %rdi
vmovsd	-8(%r13,%r15), %xmm0
movq	%rbx, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r12), %rdi
vmovsd	(%r13,%r15), %xmm0
movq	%rbx, %rsi
movb	$1, %al
callq	_fprintf
subq	$-128, %r15
movq	-160(%rbp), %rdx
addq	$16, %rdx
movq	-72(%rbp), %rcx
addq	$16, %rcx
movq	-80(%rbp), %rdi
addq	$16, %rdi
movq	-56(%rbp), %rsi
addq	$16, %rsi
cmpq	$9600, %r15
je	LBB0_56
movq	%rdx, -160(%rbp)
movabsq	$-3689348814741910323, %rax
mulxq	%rax, %rdx, %rdx
movq	%rdx, -152(%rbp)
movq	%rcx, -72(%rbp)
movq	%rcx, %rdx
mulxq	%rax, %rcx, %rcx
movq	%rcx, -144(%rbp)
movq	%rdi, -80(%rbp)
movq	%rdi, %rdx
mulxq	%rax, %rbx, %rbx
movq	%rsi, -56(%rbp)
movq	%rsi, %rdx
mulxq	%rax, %rax, %rax
shrl	$4, %eax
leal	(%rax,%rax,4), %eax
shll	$5, %eax
addl	-48(%rbp), %eax
cmpl	%r15d, %eax
jne	LBB0_49
movq	(%r12), %rsi
movl	$10, %edi
callq	_fputc
shrq	$4, %rbx
leaq	(%rbx,%rbx,4), %rbx
shlq	$5, %rbx
addq	$-32, %rbx
movq	(%r12), %rdi
vmovsd	-120(%r13,%r15), %xmm0
movq	%r12, %r14
leaq	L_.str.5(%rip), %r12
movq	%r12, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r14), %rdi
vmovsd	-112(%r13,%r15), %xmm0
movq	%r12, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r14), %rdi
vmovsd	-104(%r13,%r15), %xmm0
movq	%r12, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r14), %rdi
vmovsd	-96(%r13,%r15), %xmm0
movq	%r12, %rsi
movq	%r14, %r12
movb	$1, %al
callq	_fprintf
addl	-48(%rbp), %ebx
cmpl	%r15d, %ebx
jne	LBB0_51
movq	(%r12), %rsi
movl	$10, %edi
callq	_fputc
movq	-144(%rbp), %rax
shrq	$4, %rax
leaq	(%rax,%rax,4), %r14
shlq	$5, %r14
addq	$-64, %r14
movq	(%r12), %rdi
vmovsd	-88(%r13,%r15), %xmm0
leaq	L_.str.5(%rip), %rbx
movq	%rbx, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r12), %rdi
vmovsd	-80(%r13,%r15), %xmm0
movq	%rbx, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r12), %rdi
vmovsd	-72(%r13,%r15), %xmm0
movq	%rbx, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r12), %rdi
vmovsd	-64(%r13,%r15), %xmm0
movq	%rbx, %rsi
movb	$1, %al
callq	_fprintf
addl	-48(%rbp), %r14d
cmpl	%r15d, %r14d
jne	LBB0_53
movq	(%r12), %rsi
movl	$10, %edi
callq	_fputc
movq	-152(%rbp), %rax
shrq	$4, %rax
leaq	(%rax,%rax,4), %r14
shlq	$5, %r14
addq	$-96, %r14
movq	(%r12), %rdi
vmovsd	-56(%r13,%r15), %xmm0
leaq	L_.str.5(%rip), %rbx
movq	%rbx, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r12), %rdi
vmovsd	-48(%r13,%r15), %xmm0
movq	%rbx, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r12), %rdi
vmovsd	-40(%r13,%r15), %xmm0
movq	%rbx, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r12), %rdi
vmovsd	-32(%r13,%r15), %xmm0
movq	%rbx, %rsi
movb	$1, %al
callq	_fprintf
addl	-48(%rbp), %r14d
cmpl	%r15d, %r14d
jne	LBB0_55
movq	(%r12), %rsi
movl	$10, %edi
callq	_fputc
jmp	LBB0_55
