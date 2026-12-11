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
vmovq	(%r15,%r12), %xmm0
movq	%r14, %rsi
movb	$1, %al
callq	_fprintf
subq	$-128, %r12
movq	-168(%rbp), %rdx
addq	$16, %rdx
movq	-176(%rbp), %rcx
addq	$16, %rcx
movq	-184(%rbp), %rsi
addq	$16, %rsi
movq	-192(%rbp), %r14
addq	$16, %r14
movq	%rdx, -168(%rbp)
movabsq	$-3689348814741910323, %rax
mulxq	%rax, %rdx, %rdx
movq	%rdx, -160(%rbp)
movq	%rcx, -176(%rbp)
movq	%rcx, %rdx
mulxq	%rax, %rcx, %rcx
movq	%rcx, -80(%rbp)
movq	%rsi, -184(%rbp)
movq	%rsi, %rdx
mulxq	%rax, %rbx, %rbx
movq	%r14, -192(%rbp)
movq	%r14, %rdx
mulxq	%rax, %rax, %rax
shrl	$4, %eax
leal	(%rax,%rax,4), %eax
shll	$5, %eax
addl	%r13d, %eax
cmpl	%r12d, %eax
jne	LBB0_46
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rsi
movl	$10, %edi
callq	_fputc
shrq	$4, %rbx
leaq	(%rbx,%rbx,4), %rbx
shlq	$5, %rbx
addq	$-32, %rbx
movq	___stderrp@GOTPCREL(%rip), %r13
movq	(%r13), %rdi
vmovsd	-120(%r15,%r12), %xmm0
leaq	L_.str.5(%rip), %r14
movq	%r14, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r13), %rdi
vmovsd	-112(%r15,%r12), %xmm0
movq	%r14, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r13), %rdi
vmovsd	-104(%r15,%r12), %xmm0
movq	%r14, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r13), %rdi
vmovsd	-96(%r15,%r12), %xmm0
movq	%r14, %rsi
movb	$1, %al
callq	_fprintf
addl	-48(%rbp), %ebx
cmpl	%r12d, %ebx
movq	%r13, %rbx
jne	LBB0_48
movq	(%rbx), %rsi
movl	$10, %edi
callq	_fputc
movq	-80(%rbp), %rax
shrq	$4, %rax
leaq	(%rax,%rax,4), %r14
shlq	$5, %r14
addq	$-64, %r14
movq	(%rbx), %rdi
vmovsd	-88(%r15,%r12), %xmm0
leaq	L_.str.5(%rip), %r13
movq	%r13, %rsi
movb	$1, %al
callq	_fprintf
movq	(%rbx), %rdi
vmovsd	-80(%r15,%r12), %xmm0
movq	%r13, %rsi
movb	$1, %al
callq	_fprintf
movq	(%rbx), %rdi
vmovsd	-72(%r15,%r12), %xmm0
movq	%r13, %rsi
movb	$1, %al
callq	_fprintf
movq	(%rbx), %rdi
vmovsd	-64(%r15,%r12), %xmm0
movq	%r13, %rsi
movb	$1, %al
callq	_fprintf
movq	-48(%rbp), %r13
addl	%r13d, %r14d
cmpl	%r12d, %r14d
jne	LBB0_50
movq	(%rbx), %rsi
movl	$10, %edi
callq	_fputc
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
vmovq	-32(%r15,%r12), %xmm0
movq	%r14, %rsi
movb	$1, %al
callq	_fprintf
cmpq	$8704, %r12
je	LBB0_54
movq	-160(%rbp), %rax
shrq	$4, %rax
leaq	(%rax,%rax,4), %rax
shlq	$5, %rax
addq	$-96, %rax
addl	%r13d, %eax
cmpl	%r12d, %eax
jne	LBB0_53
movq	(%rbx), %rsi
movl	$10, %edi
callq	_fputc
jmp	LBB0_53
