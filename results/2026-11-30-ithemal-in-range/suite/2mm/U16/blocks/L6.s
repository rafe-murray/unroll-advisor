movq	(%r12), %rdi
vmovsd	-24(%r14,%rbx), %xmm0
movq	%r13, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r12), %rdi
vmovsd	-16(%r14,%rbx), %xmm0
movq	%r13, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r12), %rdi
vmovsd	-8(%r14,%rbx), %xmm0
movq	%r13, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r12), %rdi
vmovsd	(%r14,%rbx), %xmm0
movq	%r13, %rsi
movb	$1, %al
callq	_fprintf
subq	$-128, %rbx
movq	-160(%rbp), %rdx
addq	$16, %rdx
movq	-168(%rbp), %rcx
addq	$16, %rcx
movq	-176(%rbp), %rsi
addq	$16, %rsi
movq	-56(%rbp), %r15
addq	$16, %r15
cmpq	$9600, %rbx
je	LBB0_47
movq	%r12, %r13
movq	%rdx, -160(%rbp)
movabsq	$-3689348814741910323, %rax
mulxq	%rax, %rdx, %rdx
movq	%rdx, -152(%rbp)
movq	%rcx, -168(%rbp)
movq	%rcx, %rdx
mulxq	%rax, %rcx, %rcx
movq	%rcx, -144(%rbp)
movq	%rsi, -176(%rbp)
movq	%rsi, %rdx
mulxq	%rax, %r12, %r12
movq	%r15, -56(%rbp)
movq	%r15, %rdx
mulxq	%rax, %rax, %rax
shrl	$4, %eax
leal	(%rax,%rax,4), %eax
shll	$5, %eax
addl	-48(%rbp), %eax
cmpl	%ebx, %eax
jne	LBB0_40
movq	(%r13), %rsi
movl	$10, %edi
callq	_fputc
shrq	$4, %r12
leaq	(%r12,%r12,4), %r12
shlq	$5, %r12
addq	$-32, %r12
movq	(%r13), %rdi
vmovsd	-120(%r14,%rbx), %xmm0
leaq	L_.str.5(%rip), %r15
movq	%r15, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r13), %rdi
vmovsd	-112(%r14,%rbx), %xmm0
movq	%r15, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r13), %rdi
vmovsd	-104(%r14,%rbx), %xmm0
movq	%r15, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r13), %rdi
vmovsd	-96(%r14,%rbx), %xmm0
movq	%r15, %rsi
movb	$1, %al
callq	_fprintf
addl	-48(%rbp), %r12d
cmpl	%ebx, %r12d
movq	%r13, %r12
jne	LBB0_42
movq	(%r12), %rsi
movl	$10, %edi
callq	_fputc
movq	-144(%rbp), %rax
shrq	$4, %rax
leaq	(%rax,%rax,4), %r15
shlq	$5, %r15
addq	$-64, %r15
movq	(%r12), %rdi
vmovsd	-88(%r14,%rbx), %xmm0
leaq	L_.str.5(%rip), %r13
movq	%r13, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r12), %rdi
vmovsd	-80(%r14,%rbx), %xmm0
movq	%r13, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r12), %rdi
vmovsd	-72(%r14,%rbx), %xmm0
movq	%r13, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r12), %rdi
vmovsd	-64(%r14,%rbx), %xmm0
movq	%r13, %rsi
movb	$1, %al
callq	_fprintf
addl	-48(%rbp), %r15d
cmpl	%ebx, %r15d
jne	LBB0_44
movq	(%r12), %rsi
movl	$10, %edi
callq	_fputc
movq	-152(%rbp), %rax
shrq	$4, %rax
leaq	(%rax,%rax,4), %r15
shlq	$5, %r15
addq	$-96, %r15
movq	(%r12), %rdi
vmovsd	-56(%r14,%rbx), %xmm0
movq	%r13, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r12), %rdi
vmovsd	-48(%r14,%rbx), %xmm0
movq	%r13, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r12), %rdi
vmovsd	-40(%r14,%rbx), %xmm0
movq	%r13, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r12), %rdi
vmovsd	-32(%r14,%rbx), %xmm0
movq	%r13, %rsi
movb	$1, %al
callq	_fprintf
addl	-48(%rbp), %r15d
cmpl	%ebx, %r15d
jne	LBB0_46
movq	(%r12), %rsi
movl	$10, %edi
callq	_fputc
jmp	LBB0_46
