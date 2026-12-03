movq	(%rbx), %rdi
vmovsd	-24(%r15,%r12), %xmm0
leaq	L_.str.5(%rip), %r14
movq	%r14, %rsi
movb	$1, %al
callq	_fprintf
movq	(%rbx), %rdi
vmovsd	-16(%r15,%r12), %xmm0
movq	%r14, %rsi
movb	$1, %al
callq	_fprintf
movq	(%rbx), %rdi
vmovsd	-8(%r15,%r12), %xmm0
movq	%r14, %rsi
movb	$1, %al
callq	_fprintf
movq	(%rbx), %rdi
vmovsd	(%r15,%r12), %xmm0
movq	%r14, %rsi
movb	$1, %al
callq	_fprintf
subq	$-128, %r12
movq	-72(%rbp), %rdx
addq	$16, %rdx
movq	-144(%rbp), %rcx
addq	$16, %rcx
movq	-96(%rbp), %rdi
addq	$16, %rdi
movq	-56(%rbp), %rsi
addq	$16, %rsi
cmpq	$9600, %r12
je	LBB0_66
movq	%rbx, %r14
movq	%rdx, -72(%rbp)
movabsq	$-3689348814741910323, %rax
mulxq	%rax, %rdx, %rdx
movq	%rdx, -88(%rbp)
movq	%rcx, -144(%rbp)
movq	%rcx, %rdx
mulxq	%rax, %rcx, %rcx
movq	%rcx, -80(%rbp)
movq	%rdi, -96(%rbp)
movq	%rdi, %rdx
mulxq	%rax, %rbx, %rbx
movq	%rsi, -56(%rbp)
movq	%rsi, %rdx
mulxq	%rax, %rax, %rax
shrl	$4, %eax
leal	(%rax,%rax,4), %eax
shll	$5, %eax
addl	-48(%rbp), %eax
cmpl	%r12d, %eax
jne	LBB0_59
movq	(%r14), %rsi
movl	$10, %edi
callq	_fputc
shrq	$4, %rbx
leaq	(%rbx,%rbx,4), %rbx
shlq	$5, %rbx
addq	$-32, %rbx
movq	(%r14), %rdi
vmovsd	-120(%r15,%r12), %xmm0
leaq	L_.str.5(%rip), %r13
movq	%r13, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r14), %rdi
vmovsd	-112(%r15,%r12), %xmm0
movq	%r13, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r14), %rdi
vmovsd	-104(%r15,%r12), %xmm0
movq	%r13, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r14), %rdi
vmovsd	-96(%r15,%r12), %xmm0
movq	%r13, %rsi
movb	$1, %al
callq	_fprintf
addl	-48(%rbp), %ebx
cmpl	%r12d, %ebx
movq	%r14, %rbx
jne	LBB0_61
movq	(%rbx), %rsi
movl	$10, %edi
callq	_fputc
movq	-80(%rbp), %rax
shrq	$4, %rax
leaq	(%rax,%rax,4), %r13
shlq	$5, %r13
addq	$-64, %r13
movq	(%rbx), %rdi
vmovsd	-88(%r15,%r12), %xmm0
leaq	L_.str.5(%rip), %r14
movq	%r14, %rsi
movb	$1, %al
callq	_fprintf
movq	(%rbx), %rdi
vmovsd	-80(%r15,%r12), %xmm0
movq	%r14, %rsi
movb	$1, %al
callq	_fprintf
movq	(%rbx), %rdi
vmovsd	-72(%r15,%r12), %xmm0
movq	%r14, %rsi
movb	$1, %al
callq	_fprintf
movq	(%rbx), %rdi
vmovsd	-64(%r15,%r12), %xmm0
movq	%r14, %rsi
movb	$1, %al
callq	_fprintf
addl	-48(%rbp), %r13d
cmpl	%r12d, %r13d
jne	LBB0_63
movq	(%rbx), %rsi
movl	$10, %edi
callq	_fputc
movq	-88(%rbp), %rax
shrq	$4, %rax
leaq	(%rax,%rax,4), %r13
shlq	$5, %r13
addq	$-96, %r13
movq	(%rbx), %rdi
vmovsd	-56(%r15,%r12), %xmm0
leaq	L_.str.5(%rip), %r14
movq	%r14, %rsi
movb	$1, %al
callq	_fprintf
movq	(%rbx), %rdi
vmovsd	-48(%r15,%r12), %xmm0
movq	%r14, %rsi
movb	$1, %al
callq	_fprintf
movq	(%rbx), %rdi
vmovsd	-40(%r15,%r12), %xmm0
movq	%r14, %rsi
movb	$1, %al
callq	_fprintf
movq	(%rbx), %rdi
vmovsd	-32(%r15,%r12), %xmm0
movq	%r14, %rsi
movb	$1, %al
callq	_fprintf
addl	-48(%rbp), %r13d
cmpl	%r12d, %r13d
jne	LBB0_65
movq	(%rbx), %rsi
movl	$10, %edi
callq	_fputc
jmp	LBB0_65
