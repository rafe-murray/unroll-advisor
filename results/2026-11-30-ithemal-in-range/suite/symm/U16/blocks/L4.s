movq	(%rbx), %rdi
vmovsd	-24(%r12,%r13), %xmm0
leaq	L_.str.5(%rip), %r14
movq	%r14, %rsi
movb	$1, %al
callq	_fprintf
movq	(%rbx), %rdi
vmovsd	-16(%r12,%r13), %xmm0
movq	%r14, %rsi
movb	$1, %al
callq	_fprintf
movq	(%rbx), %rdi
vmovsd	-8(%r12,%r13), %xmm0
movq	%r14, %rsi
movb	$1, %al
callq	_fprintf
movq	(%rbx), %rdi
vmovsd	(%r12,%r13), %xmm0
movq	%r14, %rsi
movb	$1, %al
callq	_fprintf
subq	$-128, %r13
movq	192(%rsp), %rdx
addq	$16, %rdx
movq	128(%rsp), %rcx
addq	$16, %rcx
movq	160(%rsp), %rdi
addq	$16, %rdi
movq	96(%rsp), %rsi
addq	$16, %rsi
cmpq	$9600, %r13
je	LBB0_54
movq	%rbx, %r14
movq	%rdx, 192(%rsp)
movabsq	$-3689348814741910323, %rax
mulxq	%rax, %rdx, %rdx
movq	%rdx, 320(%rsp)
movq	%rcx, 128(%rsp)
movq	%rcx, %rdx
mulxq	%rax, %rcx, %rcx
movq	%rcx, 288(%rsp)
movq	%rdi, 160(%rsp)
movq	%rdi, %rdx
mulxq	%rax, %rbx, %rbx
movq	%rsi, 96(%rsp)
movq	%rsi, %rdx
mulxq	%rax, %rax, %rax
shrl	$4, %eax
leal	(%rax,%rax,4), %eax
shll	$5, %eax
addl	32(%rsp), %eax
cmpl	%r13d, %eax
jne	LBB0_47
movq	(%r14), %rsi
movl	$10, %edi
callq	_fputc
shrq	$4, %rbx
leaq	(%rbx,%rbx,4), %rbx
shlq	$5, %rbx
addq	$-32, %rbx
movq	(%r14), %rdi
vmovsd	-120(%r12,%r13), %xmm0
leaq	L_.str.5(%rip), %r15
movq	%r15, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r14), %rdi
vmovsd	-112(%r12,%r13), %xmm0
movq	%r15, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r14), %rdi
vmovsd	-104(%r12,%r13), %xmm0
movq	%r15, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r14), %rdi
vmovsd	-96(%r12,%r13), %xmm0
movq	%r15, %rsi
movb	$1, %al
callq	_fprintf
addl	32(%rsp), %ebx
cmpl	%r13d, %ebx
movq	%r14, %rbx
jne	LBB0_49
movq	(%rbx), %rsi
movl	$10, %edi
callq	_fputc
movq	288(%rsp), %rax
shrq	$4, %rax
leaq	(%rax,%rax,4), %r15
shlq	$5, %r15
addq	$-64, %r15
movq	(%rbx), %rdi
vmovsd	-88(%r12,%r13), %xmm0
leaq	L_.str.5(%rip), %r14
movq	%r14, %rsi
movb	$1, %al
callq	_fprintf
movq	(%rbx), %rdi
vmovsd	-80(%r12,%r13), %xmm0
movq	%r14, %rsi
movb	$1, %al
callq	_fprintf
movq	(%rbx), %rdi
vmovsd	-72(%r12,%r13), %xmm0
movq	%r14, %rsi
movb	$1, %al
callq	_fprintf
movq	(%rbx), %rdi
vmovsd	-64(%r12,%r13), %xmm0
movq	%r14, %rsi
movb	$1, %al
callq	_fprintf
addl	32(%rsp), %r15d
cmpl	%r13d, %r15d
jne	LBB0_51
movq	(%rbx), %rsi
movl	$10, %edi
callq	_fputc
movq	320(%rsp), %rax
shrq	$4, %rax
leaq	(%rax,%rax,4), %r15
shlq	$5, %r15
addq	$-96, %r15
movq	(%rbx), %rdi
vmovsd	-56(%r12,%r13), %xmm0
leaq	L_.str.5(%rip), %r14
movq	%r14, %rsi
movb	$1, %al
callq	_fprintf
movq	(%rbx), %rdi
vmovsd	-48(%r12,%r13), %xmm0
movq	%r14, %rsi
movb	$1, %al
callq	_fprintf
movq	(%rbx), %rdi
vmovsd	-40(%r12,%r13), %xmm0
movq	%r14, %rsi
movb	$1, %al
callq	_fprintf
movq	(%rbx), %rdi
vmovsd	-32(%r12,%r13), %xmm0
movq	%r14, %rsi
movb	$1, %al
callq	_fprintf
addl	32(%rsp), %r15d
cmpl	%r13d, %r15d
jne	LBB0_53
movq	(%rbx), %rsi
movl	$10, %edi
callq	_fputc
jmp	LBB0_53
