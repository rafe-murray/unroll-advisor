movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rdi
vmovsd	96(%r14,%rbx), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rdi
vmovsd	104(%r14,%rbx), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rdi
vmovsd	112(%r14,%rbx), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rdi
vmovsd	120(%r14,%rbx), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
movq	-80(%rbp), %rcx
addq	$16, %rcx
subq	$-128, %rbx
movq	-72(%rbp), %rdx
addq	$16, %rdx
movq	-104(%rbp), %rsi
addq	$16, %rsi
movq	-96(%rbp), %rdi
addq	$16, %rdi
cmpq	$16000, %rbx
je	LBB0_25
movq	%rdx, -72(%rbp)
movabsq	$-3689348814741910323, %rax
mulxq	%rax, %rdx, %rdx
movq	%rdx, -64(%rbp)
movq	%rsi, -104(%rbp)
movq	%rsi, %rdx
mulxq	%rax, %rdx, %rdx
movq	%rdx, -56(%rbp)
movq	%rdi, -96(%rbp)
movq	%rdi, %rdx
mulxq	%rax, %rsi, %rsi
movq	%rcx, -80(%rbp)
movq	%rcx, %rdx
mulxq	%rax, %rax, %rax
addl	%eax, %eax
andl	$131040, %eax
leal	(%rax,%rax,4), %eax
cmpw	%bx, %ax
jne	LBB0_18
movq	___stderrp@GOTPCREL(%rip), %rax
movq	%rsi, -48(%rbp)
movq	(%rax), %rsi
movl	$10, %edi
callq	_fputc
movq	-48(%rbp), %rsi
shrq	$4, %rsi
leaq	(%rsi,%rsi,4), %rax
shlq	$5, %rax
addq	$-32, %rax
movq	%rax, -48(%rbp)
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rdi
vmovsd	(%r14,%rbx), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rdi
vmovsd	8(%r14,%rbx), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rdi
vmovsd	16(%r14,%rbx), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rdi
vmovsd	24(%r14,%rbx), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
cmpw	%bx, -48(%rbp)
jne	LBB0_20
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rsi
movl	$10, %edi
callq	_fputc
movq	-56(%rbp), %rax
shrq	$4, %rax
leaq	(%rax,%rax,4), %rax
shlq	$5, %rax
addq	$-64, %rax
movq	%rax, -56(%rbp)
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rdi
vmovsd	32(%r14,%rbx), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rdi
vmovsd	40(%r14,%rbx), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rdi
vmovsd	48(%r14,%rbx), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rdi
vmovsd	56(%r14,%rbx), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
cmpw	%bx, -56(%rbp)
jne	LBB0_22
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rsi
movl	$10, %edi
callq	_fputc
movq	-64(%rbp), %rax
shrq	$4, %rax
leaq	(%rax,%rax,4), %rax
shlq	$5, %rax
addq	$-96, %rax
movq	%rax, -64(%rbp)
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rdi
vmovsd	64(%r14,%rbx), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rdi
vmovsd	72(%r14,%rbx), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rdi
vmovsd	80(%r14,%rbx), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rdi
vmovsd	88(%r14,%rbx), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
cmpw	%bx, -64(%rbp)
jne	LBB0_24
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rsi
movl	$10, %edi
callq	_fputc
jmp	LBB0_24
