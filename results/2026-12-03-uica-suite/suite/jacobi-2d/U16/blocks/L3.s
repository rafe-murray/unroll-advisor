movq	(%r12), %rdi
vmovsd	-24(%r13,%r14), %xmm0
movq	%r15, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r12), %rdi
vmovsd	-16(%r13,%r14), %xmm0
movq	%r15, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r12), %rdi
vmovsd	-8(%r13,%r14), %xmm0
movq	%r15, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r12), %rdi
vmovsd	(%r13,%r14), %xmm0
movq	%r15, %rsi
movb	$1, %al
callq	_fprintf
subq	$-128, %r14
movq	-128(%rbp), %rdx
addq	$16, %rdx
movq	-136(%rbp), %rcx
addq	$16, %rcx
movq	-144(%rbp), %rsi
addq	$16, %rsi
movq	-152(%rbp), %rbx
addq	$16, %rbx
movq	%rdx, -128(%rbp)
movabsq	$-3689348814741910323, %rax
mulxq	%rax, %rdx, %rdx
movq	%rdx, -120(%rbp)
movq	%rcx, -136(%rbp)
movq	%rcx, %rdx
mulxq	%rax, %rcx, %rcx
movq	%rcx, -112(%rbp)
movq	%rsi, -144(%rbp)
movq	%rsi, %rdx
mulxq	%rax, %r12, %r12
movq	%rbx, -152(%rbp)
movq	%rbx, %rdx
mulxq	%rax, %rax, %rax
shrl	$4, %eax
leal	(%rax,%rax,4), %eax
shll	$5, %eax
addl	-48(%rbp), %eax
cmpl	%r14d, %eax
jne	LBB0_34
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rsi
movl	$10, %edi
callq	_fputc
movq	___stderrp@GOTPCREL(%rip), %rbx
movq	(%rbx), %rdi
vmovsd	-120(%r13,%r14), %xmm0
leaq	L_.str.5(%rip), %r15
movq	%r15, %rsi
movb	$1, %al
callq	_fprintf
movq	(%rbx), %rdi
vmovsd	-112(%r13,%r14), %xmm0
movq	%r15, %rsi
movb	$1, %al
callq	_fprintf
movq	(%rbx), %rdi
vmovsd	-104(%r13,%r14), %xmm0
movq	%r15, %rsi
movb	$1, %al
callq	_fprintf
movq	(%rbx), %rdi
vmovsd	-96(%r13,%r14), %xmm0
movq	%r15, %rsi
movb	$1, %al
callq	_fprintf
cmpq	$10368, %r14
je	LBB0_42
shrq	$4, %r12
leaq	(%r12,%r12,4), %rax
shlq	$5, %rax
addq	$-32, %rax
addl	-48(%rbp), %eax
cmpl	%r14d, %eax
movq	___stderrp@GOTPCREL(%rip), %r12
jne	LBB0_37
movq	(%r12), %rsi
movl	$10, %edi
callq	_fputc
movq	-112(%rbp), %rax
shrq	$4, %rax
leaq	(%rax,%rax,4), %rbx
shlq	$5, %rbx
addq	$-64, %rbx
movq	(%r12), %rdi
vmovsd	-88(%r13,%r14), %xmm0
movq	%r15, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r12), %rdi
vmovsd	-80(%r13,%r14), %xmm0
movq	%r15, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r12), %rdi
vmovsd	-72(%r13,%r14), %xmm0
movq	%r15, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r12), %rdi
vmovsd	-64(%r13,%r14), %xmm0
movq	%r15, %rsi
movb	$1, %al
callq	_fprintf
addl	-48(%rbp), %ebx
cmpl	%r14d, %ebx
jne	LBB0_39
movq	(%r12), %rsi
movl	$10, %edi
callq	_fputc
movq	-120(%rbp), %rax
shrq	$4, %rax
leaq	(%rax,%rax,4), %rbx
shlq	$5, %rbx
addq	$-96, %rbx
movq	(%r12), %rdi
vmovsd	-56(%r13,%r14), %xmm0
movq	%r15, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r12), %rdi
vmovsd	-48(%r13,%r14), %xmm0
movq	%r15, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r12), %rdi
vmovsd	-40(%r13,%r14), %xmm0
movq	%r15, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r12), %rdi
vmovsd	-32(%r13,%r14), %xmm0
movq	%r15, %rsi
movb	$1, %al
callq	_fprintf
addl	-48(%rbp), %ebx
cmpl	%r14d, %ebx
jne	LBB0_41
movq	(%r12), %rsi
movl	$10, %edi
callq	_fputc
jmp	LBB0_41
