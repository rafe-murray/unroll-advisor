movq	(%r13), %rdi
vmovsd	-24(%r14,%r15), %xmm0
leaq	L_.str.5(%rip), %rbx
movq	%rbx, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r13), %rdi
vmovsd	-16(%r14,%r15), %xmm0
movq	%rbx, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r13), %rdi
vmovsd	-8(%r14,%r15), %xmm0
movq	%rbx, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r13), %rdi
vmovsd	(%r14,%r15), %xmm0
movq	%rbx, %rsi
movb	$1, %al
callq	_fprintf
subq	$-128, %r15
movq	-136(%rbp), %rdx
addq	$16, %rdx
movq	-144(%rbp), %rcx
addq	$16, %rcx
movq	-152(%rbp), %rsi
addq	$16, %rsi
movq	-160(%rbp), %rbx
addq	$16, %rbx
movq	%rdx, -136(%rbp)
movabsq	$-3689348814741910323, %rax
mulxq	%rax, %rdx, %rdx
movq	%rdx, -128(%rbp)
movq	%rcx, -144(%rbp)
movq	%rcx, %rdx
mulxq	%rax, %rcx, %rcx
movq	%rcx, -80(%rbp)
movq	%rsi, -152(%rbp)
movq	%rsi, %rdx
mulxq	%rax, %r13, %r13
movq	%rbx, -160(%rbp)
movq	%rbx, %rdx
mulxq	%rax, %rax, %rax
shrl	$4, %eax
leal	(%rax,%rax,4), %eax
shll	$5, %eax
addl	%r12d, %eax
cmpl	%r15d, %eax
jne	LBB0_35
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rsi
movl	$10, %edi
callq	_fputc
shrq	$4, %r13
leaq	(%r13,%r13,4), %r13
shlq	$5, %r13
addq	$-32, %r13
movq	___stderrp@GOTPCREL(%rip), %rbx
movq	(%rbx), %rdi
vmovsd	-120(%r14,%r15), %xmm0
leaq	L_.str.5(%rip), %r12
movq	%r12, %rsi
movb	$1, %al
callq	_fprintf
movq	(%rbx), %rdi
vmovsd	-112(%r14,%r15), %xmm0
movq	%r12, %rsi
movb	$1, %al
callq	_fprintf
movq	(%rbx), %rdi
vmovsd	-104(%r14,%r15), %xmm0
movq	%r12, %rsi
movb	$1, %al
callq	_fprintf
movq	(%rbx), %rdi
vmovsd	-96(%r14,%r15), %xmm0
movq	%r12, %rsi
movb	$1, %al
callq	_fprintf
addl	-64(%rbp), %r13d
cmpl	%r15d, %r13d
movq	%rbx, %r13
jne	LBB0_37
movq	(%r13), %rsi
movl	$10, %edi
callq	_fputc
movq	-80(%rbp), %rax
shrq	$4, %rax
leaq	(%rax,%rax,4), %rbx
shlq	$5, %rbx
addq	$-64, %rbx
movq	(%r13), %rdi
vmovsd	-88(%r14,%r15), %xmm0
leaq	L_.str.5(%rip), %r12
movq	%r12, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r13), %rdi
vmovsd	-80(%r14,%r15), %xmm0
movq	%r12, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r13), %rdi
vmovsd	-72(%r14,%r15), %xmm0
movq	%r12, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r13), %rdi
vmovsd	-64(%r14,%r15), %xmm0
movq	%r12, %rsi
movb	$1, %al
callq	_fprintf
movq	-64(%rbp), %r12
addl	%r12d, %ebx
cmpl	%r15d, %ebx
jne	LBB0_39
movq	(%r13), %rsi
movl	$10, %edi
callq	_fputc
movq	(%r13), %rdi
vmovsd	-56(%r14,%r15), %xmm0
leaq	L_.str.5(%rip), %rbx
movq	%rbx, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r13), %rdi
vmovsd	-48(%r14,%r15), %xmm0
movq	%rbx, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r13), %rdi
vmovsd	-40(%r14,%r15), %xmm0
movq	%rbx, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r13), %rdi
vmovsd	-32(%r14,%r15), %xmm0
movq	%rbx, %rsi
movb	$1, %al
callq	_fprintf
cmpq	$8704, %r15
je	LBB0_43
movq	-128(%rbp), %rax
shrq	$4, %rax
leaq	(%rax,%rax,4), %rax
shlq	$5, %rax
addq	$-96, %rax
addl	%r12d, %eax
cmpl	%r15d, %eax
jne	LBB0_42
movq	(%r13), %rsi
movl	$10, %edi
callq	_fputc
jmp	LBB0_42
