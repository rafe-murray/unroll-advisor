movq	(%r12), %rdi
vmovsd	104(%r14,%rbx), %xmm0
movq	%r13, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r12), %rdi
vmovsd	112(%r14,%rbx), %xmm0
movq	%r13, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r12), %rdi
vmovsd	120(%r14,%rbx), %xmm0
movq	%r13, %rsi
movb	$1, %al
callq	_fprintf
movq	-56(%rbp), %r15
addq	$16, %r15
subq	$-128, %rbx
movq	-48(%rbp), %rdx
addq	$16, %rdx
movq	-104(%rbp), %rax
addq	$16, %rax
movq	-96(%rbp), %rcx
addq	$16, %rcx
cmpq	$16000, %rbx
je	LBB0_42
movq	%rdx, -48(%rbp)
movabsq	$-3689348814741910323, %rdi
mulxq	%rdi, %rdx, %rdx
movq	%rdx, -88(%rbp)
movq	%rax, -104(%rbp)
movq	%rax, %rdx
mulxq	%rdi, %rax, %rax
movq	%rax, -80(%rbp)
movq	%rcx, -96(%rbp)
movq	%rcx, %rdx
movq	%r13, %rsi
mulxq	%rdi, %r13, %r13
movq	%r15, -56(%rbp)
movq	%r15, %rdx
movq	%r12, %r15
mulxq	%rdi, %r12, %r12
movq	(%r15), %rdi
vmovsd	(%r14,%rbx), %xmm0
movb	$1, %al
callq	_fprintf
addl	%r12d, %r12d
andl	$131040, %r12d
leal	(%r12,%r12,4), %eax
movq	%r15, %r12
cmpw	%bx, %ax
jne	LBB0_35
movq	(%r12), %rsi
movl	$10, %edi
callq	_fputc
shrq	$4, %r13
leaq	(%r13,%r13,4), %r13
shlq	$5, %r13
addq	$-32, %r13
movq	(%r12), %rdi
vmovsd	8(%r14,%rbx), %xmm0
leaq	L_.str.4(%rip), %r15
movq	%r15, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r12), %rdi
vmovsd	16(%r14,%rbx), %xmm0
movq	%r15, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r12), %rdi
vmovsd	24(%r14,%rbx), %xmm0
movq	%r15, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r12), %rdi
vmovsd	32(%r14,%rbx), %xmm0
movq	%r15, %rsi
movb	$1, %al
callq	_fprintf
cmpw	%bx, %r13w
jne	LBB0_37
movq	(%r12), %rsi
movl	$10, %edi
callq	_fputc
movq	-80(%rbp), %rax
shrq	$4, %rax
leaq	(%rax,%rax,4), %r15
shlq	$5, %r15
addq	$-64, %r15
movq	(%r12), %rdi
vmovsd	40(%r14,%rbx), %xmm0
leaq	L_.str.4(%rip), %r13
movq	%r13, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r12), %rdi
vmovsd	48(%r14,%rbx), %xmm0
movq	%r13, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r12), %rdi
vmovsd	56(%r14,%rbx), %xmm0
movq	%r13, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r12), %rdi
vmovsd	64(%r14,%rbx), %xmm0
movq	%r13, %rsi
movb	$1, %al
callq	_fprintf
cmpw	%bx, %r15w
jne	LBB0_39
movq	(%r12), %rsi
movl	$10, %edi
callq	_fputc
movq	-88(%rbp), %rax
shrq	$4, %rax
leaq	(%rax,%rax,4), %r15
shlq	$5, %r15
addq	$-96, %r15
movq	(%r12), %rdi
vmovsd	72(%r14,%rbx), %xmm0
movq	%r13, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r12), %rdi
vmovsd	80(%r14,%rbx), %xmm0
movq	%r13, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r12), %rdi
vmovsd	88(%r14,%rbx), %xmm0
movq	%r13, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r12), %rdi
vmovsd	96(%r14,%rbx), %xmm0
movq	%r13, %rsi
movb	$1, %al
callq	_fprintf
cmpw	%bx, %r15w
jne	LBB0_41
movq	(%r12), %rsi
movl	$10, %edi
callq	_fputc
jmp	LBB0_41
