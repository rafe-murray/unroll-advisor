movq	(%rbx), %rdi
vmovsd	96(%r13,%r14), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
movq	___stderrp@GOTPCREL(%rip), %rbx
movq	(%rbx), %rdi
vmovsd	104(%r13,%r14), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
movq	(%rbx), %rdi
vmovsd	112(%r13,%r14), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
movq	(%rbx), %rdi
vmovsd	120(%r13,%r14), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
movq	-56(%rbp), %rbx
addq	$16, %rbx
subq	$-128, %r14
movq	-48(%rbp), %rdx
addq	$16, %rdx
movq	-112(%rbp), %rax
addq	$16, %rax
movq	-104(%rbp), %rcx
addq	$16, %rcx
movq	%rdx, -48(%rbp)
movabsq	$-3689348814741910323, %rsi
mulxq	%rsi, %rdx, %rdx
movq	%rdx, -96(%rbp)
movq	%rax, -112(%rbp)
movq	%rax, %rdx
mulxq	%rsi, %rax, %rax
movq	%rax, -88(%rbp)
movq	%rcx, -104(%rbp)
movq	%rcx, %rdx
mulxq	%rsi, %rax, %rax
movq	%rax, -80(%rbp)
movq	%rbx, -56(%rbp)
movq	%rbx, %rdx
mulxq	%rsi, %rax, %rax
addl	%eax, %eax
andl	$131040, %eax
leal	(%rax,%rax,4), %eax
cmpw	%r14w, %ax
jne	LBB0_18
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rsi
movl	$10, %edi
callq	_fputc
movq	___stderrp@GOTPCREL(%rip), %rbx
movq	(%rbx), %rdi
vmovsd	(%r13,%r14), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
movq	(%rbx), %rdi
vmovsd	8(%r13,%r14), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
movq	(%rbx), %rdi
vmovsd	16(%r13,%r14), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
movq	(%rbx), %rdi
vmovsd	24(%r13,%r14), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
cmpq	$10368, %r14
je	LBB0_26
movq	-80(%rbp), %rax
shrq	$4, %rax
leaq	(%rax,%rax,4), %rax
shlq	$5, %rax
addq	$-32, %rax
cmpw	%r14w, %ax
jne	LBB0_21
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rsi
movl	$10, %edi
callq	_fputc
movq	-88(%rbp), %rax
shrq	$4, %rax
leaq	(%rax,%rax,4), %rbx
shlq	$5, %rbx
addq	$-64, %rbx
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rdi
vmovsd	32(%r13,%r14), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rdi
vmovsd	40(%r13,%r14), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rdi
vmovsd	48(%r13,%r14), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rdi
vmovsd	56(%r13,%r14), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
cmpw	%r14w, %bx
jne	LBB0_23
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rsi
movl	$10, %edi
callq	_fputc
movq	-96(%rbp), %rax
shrq	$4, %rax
leaq	(%rax,%rax,4), %rbx
shlq	$5, %rbx
addq	$-96, %rbx
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rdi
vmovsd	64(%r13,%r14), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rdi
vmovsd	72(%r13,%r14), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rdi
vmovsd	80(%r13,%r14), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rdi
vmovsd	88(%r13,%r14), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
cmpw	%r14w, %bx
movq	___stderrp@GOTPCREL(%rip), %rbx
jne	LBB0_25
movq	(%rbx), %rsi
movl	$10, %edi
callq	_fputc
jmp	LBB0_25
