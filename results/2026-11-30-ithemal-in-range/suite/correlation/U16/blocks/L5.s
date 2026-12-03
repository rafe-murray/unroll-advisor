movq	(%rbx), %rdi
movq	-48(%rbp), %r13
movq	-72(%rbp), %r14
vmovsd	-24(%r13,%r14), %xmm0
leaq	L_.str.5(%rip), %rbx
movq	%rbx, %rsi
movb	$1, %al
callq	_fprintf
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rdi
vmovsd	-16(%r13,%r14), %xmm0
movq	%rbx, %rsi
movb	$1, %al
callq	_fprintf
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rdi
vmovsd	-8(%r13,%r14), %xmm0
movq	%rbx, %rsi
movb	$1, %al
callq	_fprintf
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rdi
vmovsd	(%r13,%r14), %xmm0
movq	___stderrp@GOTPCREL(%rip), %r13
movq	%rbx, %rsi
movb	$1, %al
callq	_fprintf
subq	$-128, %r14
movq	-144(%rbp), %rdx
addq	$16, %rdx
movq	-152(%rbp), %rcx
addq	$16, %rcx
movq	-160(%rbp), %rdi
addq	$16, %rdi
movq	-168(%rbp), %rsi
addq	$16, %rsi
cmpq	$9600, %r14
je	LBB0_43
movq	%rdx, -144(%rbp)
movabsq	$-3689348814741910323, %rax
mulxq	%rax, %rdx, %rdx
movq	%rdx, -72(%rbp)
movq	%rcx, -152(%rbp)
movq	%rcx, %rdx
mulxq	%rax, %rcx, %rcx
movq	%rcx, -136(%rbp)
movq	%rdi, -160(%rbp)
movq	%rdi, %rdx
mulxq	%rax, %rbx, %rbx
movq	%rsi, -168(%rbp)
movq	%rsi, %rdx
mulxq	%rax, %rax, %rax
shrl	$4, %eax
leal	(%rax,%rax,4), %eax
shll	$5, %eax
addl	-56(%rbp), %eax
cmpl	%r14d, %eax
jne	LBB0_36
movq	(%r13), %rsi
movl	$10, %edi
callq	_fputc
shrq	$4, %rbx
leaq	(%rbx,%rbx,4), %rbx
shlq	$5, %rbx
addq	$-32, %rbx
movq	(%r13), %rdi
movq	-48(%rbp), %r12
vmovsd	-120(%r12,%r14), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
movq	(%r13), %rdi
vmovsd	-112(%r12,%r14), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
movq	(%r13), %rdi
vmovsd	-104(%r12,%r14), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
movq	(%r13), %rdi
vmovsd	-96(%r12,%r14), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
addl	-56(%rbp), %ebx
cmpl	%r14d, %ebx
jne	LBB0_38
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rsi
movl	$10, %edi
callq	_fputc
movq	-136(%rbp), %rax
shrq	$4, %rax
leaq	(%rax,%rax,4), %rbx
shlq	$5, %rbx
addq	$-64, %rbx
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rdi
movq	-48(%rbp), %r13
vmovsd	-88(%r13,%r14), %xmm0
leaq	L_.str.5(%rip), %r12
movq	%r12, %rsi
movb	$1, %al
callq	_fprintf
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rdi
vmovsd	-80(%r13,%r14), %xmm0
movq	%r12, %rsi
movb	$1, %al
callq	_fprintf
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rdi
vmovsd	-72(%r13,%r14), %xmm0
movq	%r12, %rsi
movb	$1, %al
callq	_fprintf
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rdi
vmovsd	-64(%r13,%r14), %xmm0
movq	%r12, %rsi
movb	$1, %al
callq	_fprintf
addl	-56(%rbp), %ebx
cmpl	%r14d, %ebx
jne	LBB0_40
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rsi
movl	$10, %edi
callq	_fputc
movq	-72(%rbp), %rax
shrq	$4, %rax
leaq	(%rax,%rax,4), %rbx
shlq	$5, %rbx
addq	$-96, %rbx
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rdi
movq	-48(%rbp), %r13
vmovsd	-56(%r13,%r14), %xmm0
leaq	L_.str.5(%rip), %r12
movq	%r12, %rsi
movb	$1, %al
callq	_fprintf
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rdi
vmovsd	-48(%r13,%r14), %xmm0
movq	%r12, %rsi
movb	$1, %al
callq	_fprintf
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rdi
vmovsd	-40(%r13,%r14), %xmm0
movq	%r12, %rsi
movb	$1, %al
callq	_fprintf
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rdi
vmovsd	-32(%r13,%r14), %xmm0
movq	%r12, %rsi
movb	$1, %al
callq	_fprintf
addl	-56(%rbp), %ebx
movq	%r14, -72(%rbp)
cmpl	%r14d, %ebx
movq	___stderrp@GOTPCREL(%rip), %rbx
jne	LBB0_42
movq	(%rbx), %rsi
movl	$10, %edi
callq	_fputc
jmp	LBB0_42
