movq	(%rbx), %rdi
vmovsd	96(%r15,%rax), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
movq	(%rbx), %rdi
movq	-48(%rbp), %rax
vmovsd	104(%r15,%rax), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
movq	(%rbx), %rdi
movq	-48(%rbp), %rax
vmovsd	112(%r15,%rax), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
movq	(%rbx), %rdi
movq	-48(%rbp), %rax
vmovsd	120(%r15,%rax), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
movq	-48(%rbp), %r8
movq	-72(%rbp), %rcx
addq	$16, %rcx
subq	$-128, %r8
movq	-104(%rbp), %rdx
addq	$16, %rdx
movq	-96(%rbp), %rsi
addq	$16, %rsi
movq	-88(%rbp), %rdi
addq	$16, %rdi
movq	%rdx, -104(%rbp)
movabsq	$-3689348814741910323, %rax
mulxq	%rax, %rdx, %rdx
movq	%rdx, -64(%rbp)
movq	%rsi, -96(%rbp)
movq	%rsi, %rdx
mulxq	%rax, %rdx, %rdx
movq	%rdx, -56(%rbp)
movq	%rdi, -88(%rbp)
movq	%rdi, %rdx
mulxq	%rax, %rdx, %rdx
movq	%rdx, -112(%rbp)
movq	%rcx, -72(%rbp)
movq	%rcx, %rdx
mulxq	%rax, %rax, %rax
addl	%eax, %eax
andl	$131040, %eax
leal	(%rax,%rax,4), %eax
cmpw	%r8w, %ax
movq	%r8, -48(%rbp)
jne	LBB0_29
movq	(%rbx), %rsi
movl	$10, %edi
callq	_fputc
movq	-48(%rbp), %r8
movq	(%rbx), %rdi
vmovsd	(%r15,%r8), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
movq	(%rbx), %rdi
movq	-48(%rbp), %rax
vmovsd	8(%r15,%rax), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
movq	(%rbx), %rdi
movq	-48(%rbp), %rax
vmovsd	16(%r15,%rax), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
movq	(%rbx), %rdi
movq	-48(%rbp), %rax
vmovsd	24(%r15,%rax), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
movq	-48(%rbp), %rcx
cmpq	$16768, %rcx
je	LBB0_37
movq	-112(%rbp), %rax
shrq	$4, %rax
leaq	(%rax,%rax,4), %rax
shlq	$5, %rax
addq	$-32, %rax
cmpw	%cx, %ax
jne	LBB0_32
movq	(%rbx), %rsi
movl	$10, %edi
callq	_fputc
movq	-48(%rbp), %rcx
movq	-56(%rbp), %rax
shrq	$4, %rax
leaq	(%rax,%rax,4), %rax
shlq	$5, %rax
addq	$-64, %rax
movq	%rax, -56(%rbp)
movq	(%rbx), %rdi
vmovsd	32(%r15,%rcx), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
movq	(%rbx), %rdi
movq	-48(%rbp), %rax
vmovsd	40(%r15,%rax), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
movq	(%rbx), %rdi
movq	-48(%rbp), %rax
vmovsd	48(%r15,%rax), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
movq	(%rbx), %rdi
movq	-48(%rbp), %rax
vmovsd	56(%r15,%rax), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
movq	-48(%rbp), %rax
cmpw	%ax, -56(%rbp)
jne	LBB0_34
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rsi
movl	$10, %edi
callq	_fputc
movq	-48(%rbp), %rax
movq	-64(%rbp), %rcx
shrq	$4, %rcx
leaq	(%rcx,%rcx,4), %rcx
shlq	$5, %rcx
addq	$-96, %rcx
movq	%rcx, -64(%rbp)
movq	___stderrp@GOTPCREL(%rip), %rbx
movq	(%rbx), %rdi
vmovsd	64(%r15,%rax), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
movq	(%rbx), %rdi
movq	-48(%rbp), %rax
vmovsd	72(%r15,%rax), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
movq	(%rbx), %rdi
movq	-48(%rbp), %rax
vmovsd	80(%r15,%rax), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
movq	(%rbx), %rdi
movq	-48(%rbp), %rax
vmovsd	88(%r15,%rax), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
movq	-48(%rbp), %rax
cmpw	%ax, -64(%rbp)
jne	LBB0_36
movq	(%rbx), %rsi
movl	$10, %edi
callq	_fputc
movq	-48(%rbp), %rax
jmp	LBB0_36
