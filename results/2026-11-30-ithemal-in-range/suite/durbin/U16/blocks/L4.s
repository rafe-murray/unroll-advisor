movq	(%r12), %rdi
vmovsd	96(%r14,%r15), %xmm0
movq	%rbx, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r12), %rdi
vmovsd	104(%r14,%r15), %xmm0
movq	%rbx, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r12), %rdi
vmovsd	112(%r14,%r15), %xmm0
movq	%rbx, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r12), %rdi
vmovsd	120(%r14,%r15), %xmm0
movq	%rbx, %rsi
movb	$1, %al
callq	_fprintf
movq	-16072(%rbp), %rax
addq	$16, %rax
subq	$-128, %r15
movq	-16056(%rbp), %rdx
addq	$16, %rdx
movq	-16096(%rbp), %rcx
addq	$16, %rcx
movq	-16064(%rbp), %rsi
addq	$16, %rsi
cmpq	$16000, %r15
je	LBB0_42
movq	%r12, %rbx
movq	%rdx, -16056(%rbp)
movabsq	$-3689348814741910323, %rdi
mulxq	%rdi, %rdx, %rdx
movq	%rdx, -16088(%rbp)
movq	%rcx, -16096(%rbp)
movq	%rcx, %rdx
mulxq	%rdi, %rcx, %rcx
movq	%rcx, -16080(%rbp)
movq	%rsi, -16064(%rbp)
movq	%rsi, %rdx
mulxq	%rdi, %r12, %r12
movq	%rax, -16072(%rbp)
movq	%rax, %rdx
mulxq	%rdi, %rax, %rax
addl	%eax, %eax
andl	$131040, %eax
leal	(%rax,%rax,4), %eax
cmpw	%r15w, %ax
jne	LBB0_35
movq	(%rbx), %rsi
movl	$10, %edi
callq	_fputc
shrq	$4, %r12
leaq	(%r12,%r12,4), %r12
shlq	$5, %r12
addq	$-32, %r12
movq	(%rbx), %rdi
vmovsd	(%r14,%r15), %xmm0
leaq	L_.str.5(%rip), %r13
movq	%r13, %rsi
movb	$1, %al
callq	_fprintf
movq	(%rbx), %rdi
vmovsd	8(%r14,%r15), %xmm0
movq	%r13, %rsi
movb	$1, %al
callq	_fprintf
movq	(%rbx), %rdi
vmovsd	16(%r14,%r15), %xmm0
movq	%r13, %rsi
movb	$1, %al
callq	_fprintf
movq	(%rbx), %rdi
vmovsd	24(%r14,%r15), %xmm0
movq	%r13, %rsi
movb	$1, %al
callq	_fprintf
cmpw	%r15w, %r12w
movq	%rbx, %r12
jne	LBB0_37
movq	(%r12), %rsi
movl	$10, %edi
callq	_fputc
movq	-16080(%rbp), %rax
shrq	$4, %rax
leaq	(%rax,%rax,4), %r13
shlq	$5, %r13
addq	$-64, %r13
movq	(%r12), %rdi
vmovsd	32(%r14,%r15), %xmm0
leaq	L_.str.5(%rip), %rbx
movq	%rbx, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r12), %rdi
vmovsd	40(%r14,%r15), %xmm0
movq	%rbx, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r12), %rdi
vmovsd	48(%r14,%r15), %xmm0
movq	%rbx, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r12), %rdi
vmovsd	56(%r14,%r15), %xmm0
movq	%rbx, %rsi
movb	$1, %al
callq	_fprintf
cmpw	%r15w, %r13w
jne	LBB0_39
movq	(%r12), %rsi
movl	$10, %edi
callq	_fputc
movq	-16088(%rbp), %rax
shrq	$4, %rax
leaq	(%rax,%rax,4), %r13
shlq	$5, %r13
addq	$-96, %r13
movq	(%r12), %rdi
vmovsd	64(%r14,%r15), %xmm0
movq	%rbx, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r12), %rdi
vmovsd	72(%r14,%r15), %xmm0
movq	%rbx, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r12), %rdi
vmovsd	80(%r14,%r15), %xmm0
movq	%rbx, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r12), %rdi
vmovsd	88(%r14,%r15), %xmm0
movq	%rbx, %rsi
movb	$1, %al
callq	_fprintf
cmpw	%r15w, %r13w
jne	LBB0_41
movq	(%r12), %rsi
movl	$10, %edi
callq	_fputc
jmp	LBB0_41
