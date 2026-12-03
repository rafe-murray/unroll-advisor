movq	(%r14), %rdi
vmovsd	-24(%r13,%r15), %xmm0
leaq	L_.str.5(%rip), %rbx
movq	%rbx, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r14), %rdi
vmovsd	-16(%r13,%r15), %xmm0
movq	%rbx, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r14), %rdi
vmovsd	-8(%r13,%r15), %xmm0
movq	%rbx, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r14), %rdi
vmovsd	(%r13,%r15), %xmm0
movq	%rbx, %rsi
movb	$1, %al
callq	_fprintf
subq	$-128, %r15
movq	-112(%rbp), %rdx
addq	$16, %rdx
movq	-120(%rbp), %rcx
addq	$16, %rcx
movq	-128(%rbp), %rsi
addq	$16, %rsi
movq	-144(%rbp), %rbx
addq	$16, %rbx
movq	%rdx, -112(%rbp)
movabsq	$-3689348814741910323, %rax
mulxq	%rax, %rdx, %rdx
movq	%rdx, -104(%rbp)
movq	%rcx, -120(%rbp)
movq	%rcx, %rdx
mulxq	%rax, %rcx, %rcx
movq	%rcx, -96(%rbp)
movq	%rsi, -128(%rbp)
movq	%rsi, %rdx
mulxq	%rax, %r14, %r14
movq	%rbx, -144(%rbp)
movq	%rbx, %rdx
mulxq	%rax, %rax, %rax
shrl	$4, %eax
leal	(%rax,%rax,4), %eax
shll	$5, %eax
addl	-48(%rbp), %eax
cmpl	%r15d, %eax
jne	LBB0_37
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
vmovsd	-120(%r13,%r15), %xmm0
leaq	L_.str.5(%rip), %r12
movq	%r12, %rsi
movb	$1, %al
callq	_fprintf
movq	(%rbx), %rdi
vmovsd	-112(%r13,%r15), %xmm0
movq	%r12, %rsi
movb	$1, %al
callq	_fprintf
movq	(%rbx), %rdi
vmovsd	-104(%r13,%r15), %xmm0
movq	%r12, %rsi
movb	$1, %al
callq	_fprintf
movq	(%rbx), %rdi
vmovsd	-96(%r13,%r15), %xmm0
movq	%r12, %rsi
movb	$1, %al
callq	_fprintf
addl	-48(%rbp), %r14d
cmpl	%r15d, %r14d
movq	%rbx, %r14
jne	LBB0_39
movq	(%r14), %rsi
movl	$10, %edi
callq	_fputc
movq	(%r14), %rdi
vmovsd	-88(%r13,%r15), %xmm0
leaq	L_.str.5(%rip), %rbx
movq	%rbx, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r14), %rdi
vmovsd	-80(%r13,%r15), %xmm0
movq	%rbx, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r14), %rdi
vmovsd	-72(%r13,%r15), %xmm0
movq	%rbx, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r14), %rdi
vmovsd	-64(%r13,%r15), %xmm0
movq	%rbx, %rsi
movb	$1, %al
callq	_fprintf
cmpq	$7936, %r15
je	LBB0_45
movq	-96(%rbp), %rax
shrq	$4, %rax
leaq	(%rax,%rax,4), %rax
shlq	$5, %rax
addq	$-64, %rax
addl	-48(%rbp), %eax
cmpl	%r15d, %eax
jne	LBB0_42
movq	(%r14), %rsi
movl	$10, %edi
callq	_fputc
movq	-104(%rbp), %rax
shrq	$4, %rax
leaq	(%rax,%rax,4), %r12
shlq	$5, %r12
addq	$-96, %r12
movq	(%r14), %rdi
vmovsd	-56(%r13,%r15), %xmm0
leaq	L_.str.5(%rip), %rbx
movq	%rbx, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r14), %rdi
vmovsd	-48(%r13,%r15), %xmm0
movq	%rbx, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r14), %rdi
vmovsd	-40(%r13,%r15), %xmm0
movq	%rbx, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r14), %rdi
vmovsd	-32(%r13,%r15), %xmm0
movq	%rbx, %rsi
movb	$1, %al
callq	_fprintf
addl	-48(%rbp), %r12d
cmpl	%r15d, %r12d
jne	LBB0_44
movq	(%r14), %rsi
movl	$10, %edi
callq	_fputc
jmp	LBB0_44
