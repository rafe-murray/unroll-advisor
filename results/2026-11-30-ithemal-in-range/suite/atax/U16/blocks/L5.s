movq	(%r13), %rdi
vmovsd	96(%r15,%rbx), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
movq	___stderrp@GOTPCREL(%rip), %r13
movq	(%r13), %rdi
vmovsd	104(%r15,%rbx), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
movq	(%r13), %rdi
vmovsd	112(%r15,%rbx), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
movq	(%r13), %rdi
vmovq	120(%r15,%rbx), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
movq	-56(%rbp), %r13
addq	$16, %r13
subq	$-128, %rbx
movq	-104(%rbp), %rdx
addq	$16, %rdx
movq	-96(%rbp), %rax
addq	$16, %rax
movq	-88(%rbp), %rcx
addq	$16, %rcx
movq	%rdx, -104(%rbp)
movabsq	$-3689348814741910323, %rsi
mulxq	%rsi, %rdx, %rdx
movq	%rdx, -80(%rbp)
movq	%rax, -96(%rbp)
movq	%rax, %rdx
mulxq	%rsi, %rax, %rax
movq	%rax, -72(%rbp)
movq	%rcx, -88(%rbp)
movq	%rcx, %rdx
mulxq	%rsi, %rax, %rax
movq	%rax, -64(%rbp)
movq	%r13, -56(%rbp)
movq	%r13, %rdx
mulxq	%rsi, %rax, %rax
addl	%eax, %eax
andl	$131040, %eax
leal	(%rax,%rax,4), %eax
cmpw	%bx, %ax
jne	LBB0_25
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rsi
movl	$10, %edi
callq	_fputc
movq	___stderrp@GOTPCREL(%rip), %r13
movq	(%r13), %rdi
vmovsd	(%r15,%rbx), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
movq	(%r13), %rdi
vmovsd	8(%r15,%rbx), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
movq	(%r13), %rdi
vmovsd	16(%r15,%rbx), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
movq	(%r13), %rdi
vmovsd	24(%r15,%rbx), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
cmpq	$16768, %rbx
je	LBB0_33
movq	-64(%rbp), %rax
shrq	$4, %rax
leaq	(%rax,%rax,4), %rax
shlq	$5, %rax
addq	$-32, %rax
cmpw	%bx, %ax
jne	LBB0_28
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rsi
movl	$10, %edi
callq	_fputc
movq	-72(%rbp), %rax
shrq	$4, %rax
leaq	(%rax,%rax,4), %r13
shlq	$5, %r13
addq	$-64, %r13
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rdi
vmovsd	32(%r15,%rbx), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rdi
vmovsd	40(%r15,%rbx), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rdi
vmovsd	48(%r15,%rbx), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rdi
vmovsd	56(%r15,%rbx), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
cmpw	%bx, %r13w
jne	LBB0_30
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rsi
movl	$10, %edi
callq	_fputc
movq	-80(%rbp), %rax
shrq	$4, %rax
leaq	(%rax,%rax,4), %r13
shlq	$5, %r13
addq	$-96, %r13
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rdi
vmovsd	64(%r15,%rbx), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rdi
vmovsd	72(%r15,%rbx), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rdi
vmovsd	80(%r15,%rbx), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rdi
vmovsd	88(%r15,%rbx), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
cmpw	%bx, %r13w
movq	___stderrp@GOTPCREL(%rip), %r13
jne	LBB0_32
movq	(%r13), %rsi
movl	$10, %edi
callq	_fputc
jmp	LBB0_32
