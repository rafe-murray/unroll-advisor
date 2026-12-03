movq	(%rbx), %rdi
movq	-56(%rbp), %r14
movq	-48(%rbp), %r12
vmovsd	-24(%r14,%r12), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
movq	___stderrp@GOTPCREL(%rip), %rbx
movq	(%rbx), %rdi
vmovsd	-16(%r14,%r12), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
movq	(%rbx), %rdi
vmovsd	-8(%r14,%r12), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
movq	(%rbx), %rdi
vmovsd	(%r14,%r12), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
movq	%r12, %rdi
subq	$-128, %rdi
movq	-160(%rbp), %rdx
addq	$16, %rdx
movq	-80(%rbp), %rcx
addq	$16, %rcx
movq	-88(%rbp), %rsi
addq	$16, %rsi
movq	-72(%rbp), %r12
addq	$16, %r12
cmpq	$9600, %rdi
je	LBB0_59
movq	%rdx, -160(%rbp)
movabsq	$-3689348814741910323, %rax
mulxq	%rax, %rdx, %rdx
movq	%rdx, -152(%rbp)
movq	%rcx, -80(%rbp)
movq	%rcx, %rdx
mulxq	%rax, %rcx, %rcx
movq	%rcx, -144(%rbp)
movq	%rsi, -88(%rbp)
movq	%rsi, %rdx
mulxq	%rax, %rbx, %rbx
movq	%r12, -72(%rbp)
movq	%r12, %rdx
mulxq	%rax, %rax, %rax
shrl	$4, %eax
leal	(%rax,%rax,4), %eax
shll	$5, %eax
addl	-64(%rbp), %eax
movq	%rdi, -48(%rbp)
cmpl	%edi, %eax
jne	LBB0_52
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rsi
movl	$10, %edi
callq	_fputc
shrq	$4, %rbx
leaq	(%rbx,%rbx,4), %rbx
shlq	$5, %rbx
addq	$-32, %rbx
movq	___stderrp@GOTPCREL(%rip), %r12
movq	(%r12), %rdi
movq	-56(%rbp), %r14
movq	-48(%rbp), %rax
vmovsd	-120(%r14,%rax), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
movq	(%r12), %rdi
movq	-48(%rbp), %r12
vmovsd	-112(%r14,%r12), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rdi
vmovsd	-104(%r14,%r12), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rdi
vmovsd	-96(%r14,%r12), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
addl	-64(%rbp), %ebx
cmpl	%r12d, %ebx
jne	LBB0_54
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rsi
movl	$10, %edi
callq	_fputc
movq	-144(%rbp), %rax
shrq	$4, %rax
leaq	(%rax,%rax,4), %rbx
shlq	$5, %rbx
addq	$-64, %rbx
movq	___stderrp@GOTPCREL(%rip), %r12
movq	(%r12), %rdi
movq	-56(%rbp), %r14
movq	-48(%rbp), %rax
vmovsd	-88(%r14,%rax), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
movq	(%r12), %rdi
movq	-48(%rbp), %r12
vmovsd	-80(%r14,%r12), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rdi
vmovsd	-72(%r14,%r12), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rdi
vmovsd	-64(%r14,%r12), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
addl	-64(%rbp), %ebx
cmpl	%r12d, %ebx
jne	LBB0_56
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rsi
movl	$10, %edi
callq	_fputc
movq	-152(%rbp), %rax
shrq	$4, %rax
leaq	(%rax,%rax,4), %rbx
shlq	$5, %rbx
addq	$-96, %rbx
movq	___stderrp@GOTPCREL(%rip), %r12
movq	(%r12), %rdi
movq	-56(%rbp), %r14
movq	-48(%rbp), %rax
vmovsd	-56(%r14,%rax), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
movq	(%r12), %rdi
movq	-48(%rbp), %r12
vmovsd	-48(%r14,%r12), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rdi
vmovsd	-40(%r14,%r12), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rdi
vmovsd	-32(%r14,%r12), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
addl	-64(%rbp), %ebx
cmpl	%r12d, %ebx
movq	___stderrp@GOTPCREL(%rip), %rbx
jne	LBB0_58
movq	(%rbx), %rsi
movl	$10, %edi
callq	_fputc
jmp	LBB0_58
