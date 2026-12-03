movq	(%r13), %rdi
vmovsd	96(%r15,%r14), %xmm0
leaq	L_.str.5(%rip), %rbx
movq	%rbx, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r13), %rdi
vmovsd	104(%r15,%r14), %xmm0
movq	%rbx, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r13), %rdi
vmovsd	112(%r15,%r14), %xmm0
movq	%rbx, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r13), %rdi
vmovsd	120(%r15,%r14), %xmm0
movq	%rbx, %rsi
movb	$1, %al
callq	_fprintf
movq	-56(%rbp), %rax
addq	$16, %rax
subq	$-128, %r14
movq	-88(%rbp), %rdx
addq	$16, %rdx
movq	-80(%rbp), %rcx
addq	$16, %rcx
movq	-72(%rbp), %rsi
addq	$16, %rsi
cmpq	$16000, %r14
je	LBB0_98
movq	%r13, %rbx
movq	%rdx, -88(%rbp)
movabsq	$-3689348814741910323, %rdi
mulxq	%rdi, %rdx, %rdx
movq	%rdx, -64(%rbp)
movq	%rcx, -80(%rbp)
movq	%rcx, %rdx
mulxq	%rdi, %rcx, %rcx
movq	%rcx, -104(%rbp)
movq	%rsi, -72(%rbp)
movq	%rsi, %rdx
mulxq	%rdi, %r13, %r13
movq	%rax, -56(%rbp)
movq	%rax, %rdx
mulxq	%rdi, %rax, %rax
addl	%eax, %eax
andl	$131040, %eax
leal	(%rax,%rax,4), %eax
cmpw	%r14w, %ax
jne	LBB0_91
movq	(%rbx), %rsi
movl	$10, %edi
callq	_fputc
shrq	$4, %r13
leaq	(%r13,%r13,4), %r13
shlq	$5, %r13
addq	$-32, %r13
movq	(%rbx), %rdi
vmovsd	(%r15,%r14), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
movq	(%rbx), %rdi
vmovsd	8(%r15,%r14), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
movq	(%rbx), %rdi
vmovsd	16(%r15,%r14), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
movq	(%rbx), %rdi
vmovsd	24(%r15,%r14), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
cmpw	%r14w, %r13w
movq	%rbx, %r13
jne	LBB0_93
movq	(%r13), %rsi
movl	$10, %edi
callq	_fputc
movq	-104(%rbp), %rax
shrq	$4, %rax
leaq	(%rax,%rax,4), %rbx
shlq	$5, %rbx
addq	$-64, %rbx
movq	(%r13), %rdi
vmovsd	32(%r15,%r14), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
movq	(%r13), %rdi
vmovsd	40(%r15,%r14), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
movq	(%r13), %rdi
vmovsd	48(%r15,%r14), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
movq	(%r13), %rdi
vmovsd	56(%r15,%r14), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
cmpw	%r14w, %bx
jne	LBB0_95
movq	(%r13), %rsi
movl	$10, %edi
callq	_fputc
movq	-64(%rbp), %rax
shrq	$4, %rax
leaq	(%rax,%rax,4), %rbx
shlq	$5, %rbx
addq	$-96, %rbx
movq	(%r13), %rdi
vmovsd	64(%r15,%r14), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
movq	(%r13), %rdi
vmovsd	72(%r15,%r14), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
movq	(%r13), %rdi
vmovsd	80(%r15,%r14), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
movq	(%r13), %rdi
vmovsd	88(%r15,%r14), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
cmpw	%r14w, %bx
jne	LBB0_97
movq	(%r13), %rsi
movl	$10, %edi
callq	_fputc
jmp	LBB0_97
