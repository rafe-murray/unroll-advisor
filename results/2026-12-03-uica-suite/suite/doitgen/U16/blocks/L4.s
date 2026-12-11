movq	(%r12), %rdi
movq	-48(%rbp), %r13
vmovsd	-24(%r13,%rbx), %xmm0
leaq	L_.str.5(%rip), %r15
movq	%r15, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r12), %rdi
vmovsd	-16(%r13,%rbx), %xmm0
movq	%r15, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r12), %rdi
vmovsd	-8(%r13,%rbx), %xmm0
movq	%r15, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r12), %rdi
vmovq	(%r13,%rbx), %xmm0
movq	%r15, %rsi
movb	$1, %al
callq	_fprintf
subq	$-128, %rbx
movq	-208(%rbp), %rdx
addq	$16, %rdx
movq	-216(%rbp), %rcx
addq	$16, %rcx
movq	-80(%rbp), %rdi
addq	$16, %rdi
movq	-88(%rbp), %rsi
addq	$16, %rsi
cmpq	$1280, %rbx
je	LBB1_38
movq	%r12, %r15
movq	%rdx, -208(%rbp)
movabsq	$-3689348814741910323, %rax
mulxq	%rax, %rdx, %rdx
movq	%rdx, -200(%rbp)
movq	%rcx, -216(%rbp)
movq	%rcx, %rdx
mulxq	%rax, %rcx, %rcx
movq	%rcx, -192(%rbp)
movq	%rdi, -80(%rbp)
movq	%rdi, %rdx
mulxq	%rax, %r12, %r12
movq	%rsi, -88(%rbp)
movq	%rsi, %rdx
mulxq	%rax, %rax, %rax
shrl	$4, %eax
leal	(%rax,%rax,4), %eax
shll	$5, %eax
addl	-56(%rbp), %eax
cmpl	%ebx, %eax
jne	LBB1_31
movq	(%r15), %rsi
movl	$10, %edi
callq	_fputc
shrq	$4, %r12
leaq	(%r12,%r12,4), %r12
shlq	$5, %r12
addq	$-32, %r12
movq	(%r15), %rdi
movq	-48(%rbp), %r13
vmovsd	-120(%r13,%rbx), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
movq	(%r15), %rdi
vmovsd	-112(%r13,%rbx), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
movq	(%r15), %rdi
vmovsd	-104(%r13,%rbx), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
movq	(%r15), %rdi
vmovsd	-96(%r13,%rbx), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
addl	-56(%rbp), %r12d
cmpl	%ebx, %r12d
movq	%r15, %r12
jne	LBB1_33
movq	(%r12), %rsi
movl	$10, %edi
callq	_fputc
movq	-192(%rbp), %rax
shrq	$4, %rax
leaq	(%rax,%rax,4), %r15
shlq	$5, %r15
addq	$-64, %r15
movq	(%r12), %rdi
movq	-48(%rbp), %r13
vmovsd	-88(%r13,%rbx), %xmm0
leaq	L_.str.5(%rip), %r12
movq	%r12, %rsi
movb	$1, %al
callq	_fprintf
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rdi
vmovsd	-80(%r13,%rbx), %xmm0
movq	%r12, %rsi
movb	$1, %al
callq	_fprintf
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rdi
vmovsd	-72(%r13,%rbx), %xmm0
movq	%r12, %rsi
movb	$1, %al
callq	_fprintf
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rdi
vmovsd	-64(%r13,%rbx), %xmm0
movq	%r12, %rsi
movq	___stderrp@GOTPCREL(%rip), %r12
movb	$1, %al
callq	_fprintf
addl	-56(%rbp), %r15d
cmpl	%ebx, %r15d
jne	LBB1_35
movq	(%r12), %rsi
movl	$10, %edi
callq	_fputc
movq	-200(%rbp), %rax
shrq	$4, %rax
leaq	(%rax,%rax,4), %r15
shlq	$5, %r15
addq	$-96, %r15
movq	(%r12), %rdi
movq	-48(%rbp), %r13
vmovsd	-56(%r13,%rbx), %xmm0
leaq	L_.str.5(%rip), %r12
movq	%r12, %rsi
movb	$1, %al
callq	_fprintf
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rdi
vmovsd	-48(%r13,%rbx), %xmm0
movq	%r12, %rsi
movb	$1, %al
callq	_fprintf
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rdi
vmovsd	-40(%r13,%rbx), %xmm0
movq	%r12, %rsi
movb	$1, %al
callq	_fprintf
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rdi
vmovsd	-32(%r13,%rbx), %xmm0
movq	%r12, %rsi
movq	___stderrp@GOTPCREL(%rip), %r12
movb	$1, %al
callq	_fprintf
addl	-56(%rbp), %r15d
cmpl	%ebx, %r15d
jne	LBB1_37
movq	(%r12), %rsi
movl	$10, %edi
callq	_fputc
jmp	LBB1_37
