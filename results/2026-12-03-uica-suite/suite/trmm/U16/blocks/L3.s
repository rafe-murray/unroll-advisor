movq	(%r14), %rdi
vmovsd	-24(%r15,%r12), %xmm0
leaq	L_.str.5(%rip), %rbx
movq	%rbx, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r14), %rdi
vmovsd	-16(%r15,%r12), %xmm0
movq	%rbx, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r14), %rdi
vmovsd	-8(%r15,%r12), %xmm0
movq	%rbx, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r14), %rdi
vmovsd	(%r15,%r12), %xmm0
movq	%rbx, %rsi
movb	$1, %al
callq	_fprintf
subq	$-128, %r12
movq	416(%rsp), %rdx
addq	$16, %rdx
movq	448(%rsp), %rcx
addq	$16, %rcx
movq	96(%rsp), %rdi
addq	$16, %rdi
movq	128(%rsp), %rsi
addq	$16, %rsi
cmpq	$9600, %r12
je	LBB0_46
movq	%r14, %rbx
movq	%rdx, 416(%rsp)
movabsq	$-3689348814741910323, %rax
mulxq	%rax, %rdx, %rdx
movq	%rdx, 384(%rsp)
movq	%rcx, 448(%rsp)
movq	%rcx, %rdx
mulxq	%rax, %rcx, %rcx
movq	%rcx, 352(%rsp)
movq	%rdi, 96(%rsp)
movq	%rdi, %rdx
mulxq	%rax, %r14, %r14
movq	%rsi, 128(%rsp)
movq	%rsi, %rdx
mulxq	%rax, %rax, %rax
shrl	$4, %eax
leal	(%rax,%rax,4), %eax
shll	$5, %eax
addl	32(%rsp), %eax
cmpl	%r12d, %eax
jne	LBB0_39
movq	(%rbx), %rsi
movl	$10, %edi
callq	_fputc
shrq	$4, %r14
leaq	(%r14,%r14,4), %r14
shlq	$5, %r14
addq	$-32, %r14
movq	(%rbx), %rdi
vmovsd	-120(%r15,%r12), %xmm0
leaq	L_.str.5(%rip), %r13
movq	%r13, %rsi
movb	$1, %al
callq	_fprintf
movq	(%rbx), %rdi
vmovsd	-112(%r15,%r12), %xmm0
movq	%r13, %rsi
movb	$1, %al
callq	_fprintf
movq	(%rbx), %rdi
vmovsd	-104(%r15,%r12), %xmm0
movq	%r13, %rsi
movb	$1, %al
callq	_fprintf
movq	(%rbx), %rdi
vmovsd	-96(%r15,%r12), %xmm0
movq	%r13, %rsi
movb	$1, %al
callq	_fprintf
addl	32(%rsp), %r14d
cmpl	%r12d, %r14d
movq	%rbx, %r14
jne	LBB0_41
movq	(%r14), %rsi
movl	$10, %edi
callq	_fputc
movq	352(%rsp), %rax
shrq	$4, %rax
leaq	(%rax,%rax,4), %r13
shlq	$5, %r13
addq	$-64, %r13
movq	(%r14), %rdi
vmovsd	-88(%r15,%r12), %xmm0
leaq	L_.str.5(%rip), %rbx
movq	%rbx, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r14), %rdi
vmovsd	-80(%r15,%r12), %xmm0
movq	%rbx, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r14), %rdi
vmovsd	-72(%r15,%r12), %xmm0
movq	%rbx, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r14), %rdi
vmovsd	-64(%r15,%r12), %xmm0
movq	%rbx, %rsi
movb	$1, %al
callq	_fprintf
addl	32(%rsp), %r13d
cmpl	%r12d, %r13d
jne	LBB0_43
movq	(%r14), %rsi
movl	$10, %edi
callq	_fputc
movq	384(%rsp), %rax
shrq	$4, %rax
leaq	(%rax,%rax,4), %r13
shlq	$5, %r13
addq	$-96, %r13
movq	(%r14), %rdi
vmovsd	-56(%r15,%r12), %xmm0
leaq	L_.str.5(%rip), %rbx
movq	%rbx, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r14), %rdi
vmovsd	-48(%r15,%r12), %xmm0
movq	%rbx, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r14), %rdi
vmovsd	-40(%r15,%r12), %xmm0
movq	%rbx, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r14), %rdi
vmovsd	-32(%r15,%r12), %xmm0
movq	%rbx, %rsi
movb	$1, %al
callq	_fprintf
addl	32(%rsp), %r13d
cmpl	%r12d, %r13d
jne	LBB0_45
movq	(%r14), %rsi
movl	$10, %edi
callq	_fputc
jmp	LBB0_45
