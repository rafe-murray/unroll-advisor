movq	(%r14), %rdi
vmovsd	-24(%r13,%r12), %xmm0
leaq	L_.str.5(%rip), %rbx
movq	%rbx, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r14), %rdi
vmovsd	-16(%r13,%r12), %xmm0
movq	%rbx, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r14), %rdi
vmovsd	-8(%r13,%r12), %xmm0
movq	%rbx, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r14), %rdi
vmovsd	(%r13,%r12), %xmm0
movq	%rbx, %rsi
movb	$1, %al
callq	_fprintf
subq	$-128, %r12
movq	-144(%rbp), %rdx
addq	$16, %rdx
movq	-152(%rbp), %rcx
addq	$16, %rcx
movq	-64(%rbp), %rsi
addq	$16, %rsi
movq	-72(%rbp), %rbx
addq	$16, %rbx
movq	%rdx, -144(%rbp)
movabsq	$-3689348814741910323, %rax
mulxq	%rax, %rdx, %rdx
movq	%rdx, -136(%rbp)
movq	%rcx, -152(%rbp)
movq	%rcx, %rdx
mulxq	%rax, %rcx, %rcx
movq	%rcx, -128(%rbp)
movq	%rsi, -64(%rbp)
movq	%rsi, %rdx
mulxq	%rax, %r14, %r14
movq	%rbx, -72(%rbp)
movq	%rbx, %rdx
mulxq	%rax, %rax, %rax
shrl	$4, %eax
leal	(%rax,%rax,4), %eax
shll	$5, %eax
addl	-48(%rbp), %eax
cmpl	%r12d, %eax
jne	LBB0_36
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rsi
movl	$10, %edi
callq	_fputc
shrq	$4, %r14
leaq	(%r14,%r14,4), %r14
shlq	$5, %r14
addq	$-32, %r14
movq	___stderrp@GOTPCREL(%rip), %rbx
movq	(%rbx), %rdi
vmovsd	-120(%r13,%r12), %xmm0
leaq	L_.str.5(%rip), %r15
movq	%r15, %rsi
movb	$1, %al
callq	_fprintf
movq	(%rbx), %rdi
vmovsd	-112(%r13,%r12), %xmm0
movq	%r15, %rsi
movb	$1, %al
callq	_fprintf
movq	(%rbx), %rdi
vmovsd	-104(%r13,%r12), %xmm0
movq	%r15, %rsi
movb	$1, %al
callq	_fprintf
movq	(%rbx), %rdi
vmovsd	-96(%r13,%r12), %xmm0
movq	%r15, %rsi
movb	$1, %al
callq	_fprintf
addl	-48(%rbp), %r14d
cmpl	%r12d, %r14d
movq	%rbx, %r14
jne	LBB0_38
movq	(%r14), %rsi
movl	$10, %edi
callq	_fputc
movq	(%r14), %rdi
vmovsd	-88(%r13,%r12), %xmm0
leaq	L_.str.5(%rip), %rbx
movq	%rbx, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r14), %rdi
vmovsd	-80(%r13,%r12), %xmm0
movq	%rbx, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r14), %rdi
vmovsd	-72(%r13,%r12), %xmm0
movq	%rbx, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r14), %rdi
vmovsd	-64(%r13,%r12), %xmm0
movq	%rbx, %rsi
movb	$1, %al
callq	_fprintf
cmpq	$896, %r12
je	LBB0_44
movq	-128(%rbp), %rax
shrq	$4, %rax
leaq	(%rax,%rax,4), %rax
shlq	$5, %rax
addq	$-64, %rax
addl	-48(%rbp), %eax
cmpl	%r12d, %eax
jne	LBB0_41
movq	(%r14), %rsi
movl	$10, %edi
callq	_fputc
movq	-136(%rbp), %rax
shrq	$4, %rax
leaq	(%rax,%rax,4), %r15
shlq	$5, %r15
addq	$-96, %r15
movq	(%r14), %rdi
vmovsd	-56(%r13,%r12), %xmm0
leaq	L_.str.5(%rip), %rbx
movq	%rbx, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r14), %rdi
vmovsd	-48(%r13,%r12), %xmm0
movq	%rbx, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r14), %rdi
vmovsd	-40(%r13,%r12), %xmm0
movq	%rbx, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r14), %rdi
vmovsd	-32(%r13,%r12), %xmm0
movq	%rbx, %rsi
movb	$1, %al
callq	_fprintf
addl	-48(%rbp), %r15d
cmpl	%r12d, %r15d
jne	LBB0_43
movq	(%r14), %rsi
movl	$10, %edi
callq	_fputc
jmp	LBB0_43
