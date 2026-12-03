movq	(%rbx), %rdi
vmovsd	96(%r14,%rcx), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
movq	(%rbx), %rdi
movq	-48(%rbp), %rax
vmovsd	104(%r14,%rax), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
movq	(%rbx), %rdi
movq	-48(%rbp), %rax
vmovsd	112(%r14,%rax), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
movq	(%rbx), %rdi
movq	-48(%rbp), %rax
vmovsd	120(%r14,%rax), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
movq	-48(%rbp), %r8
movq	-104(%rbp), %rcx
addq	$16, %rcx
subq	$-128, %r8
movq	-96(%rbp), %rdx
addq	$16, %rdx
movq	-88(%rbp), %rsi
addq	$16, %rsi
movq	-64(%rbp), %rdi
addq	$16, %rdi
movq	%rdx, -96(%rbp)
movabsq	$-3689348814741910323, %rax
mulxq	%rax, %rdx, %rdx
movq	%rdx, -56(%rbp)
movq	%rsi, -88(%rbp)
movq	%rsi, %rdx
mulxq	%rax, %rdx, %rdx
movq	%rdx, -72(%rbp)
movq	%rdi, -64(%rbp)
movq	%rdi, %rdx
mulxq	%rax, %rbx, %rbx
movq	%rcx, -104(%rbp)
movq	%rcx, %rdx
mulxq	%rax, %rax, %rax
addl	%eax, %eax
andl	$131040, %eax
leal	(%rax,%rax,4), %eax
cmpw	%r8w, %ax
movq	%r8, -48(%rbp)
jne	LBB0_18
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rsi
movl	$10, %edi
callq	_fputc
movq	-48(%rbp), %r8
shrq	$4, %rbx
leaq	(%rbx,%rbx,4), %rbx
shlq	$5, %rbx
addq	$-32, %rbx
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rdi
vmovsd	(%r14,%r8), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rdi
movq	-48(%rbp), %rax
vmovsd	8(%r14,%rax), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rdi
movq	-48(%rbp), %rax
vmovsd	16(%r14,%rax), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rdi
movq	-48(%rbp), %rax
vmovsd	24(%r14,%rax), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
movq	-48(%rbp), %rax
cmpw	%ax, %bx
jne	LBB0_20
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rsi
movl	$10, %edi
callq	_fputc
movq	-48(%rbp), %rax
movq	-72(%rbp), %rcx
shrq	$4, %rcx
leaq	(%rcx,%rcx,4), %rbx
shlq	$5, %rbx
addq	$-64, %rbx
movq	___stderrp@GOTPCREL(%rip), %rcx
movq	(%rcx), %rdi
vmovsd	32(%r14,%rax), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rdi
movq	-48(%rbp), %rax
vmovsd	40(%r14,%rax), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rdi
movq	-48(%rbp), %rax
vmovsd	48(%r14,%rax), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rdi
movq	-48(%rbp), %rax
vmovsd	56(%r14,%rax), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
movq	-48(%rbp), %rax
cmpw	%ax, %bx
movq	___stderrp@GOTPCREL(%rip), %rbx
jne	LBB0_22
movq	(%rbx), %rsi
movl	$10, %edi
callq	_fputc
movq	-48(%rbp), %rax
movq	(%rbx), %rdi
vmovsd	64(%r14,%rax), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
movq	(%rbx), %rdi
movq	-48(%rbp), %rax
vmovsd	72(%r14,%rax), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
movq	(%rbx), %rdi
movq	-48(%rbp), %rax
vmovsd	80(%r14,%rax), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
movq	(%rbx), %rdi
movq	-48(%rbp), %rax
vmovsd	88(%r14,%rax), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
movq	-48(%rbp), %rcx
cmpq	$15104, %rcx
je	LBB0_26
movq	-56(%rbp), %rax
shrq	$4, %rax
leaq	(%rax,%rax,4), %rax
shlq	$5, %rax
addq	$-96, %rax
cmpw	%cx, %ax
jne	LBB0_25
movq	(%rbx), %rsi
movl	$10, %edi
callq	_fputc
movq	-48(%rbp), %rcx
jmp	LBB0_25
