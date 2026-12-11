movq	___stderrp@GOTPCREL(%rip), %r15
movq	(%r15), %rdi
movq	-48(%rbp), %r14
vmovsd	-24(%r14,%r13,8), %xmm0
leaq	L_.str.5(%rip), %r12
movq	%r12, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r15), %rdi
vmovsd	-16(%r14,%r13,8), %xmm0
movq	%r12, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r15), %rdi
vmovsd	-8(%r14,%r13,8), %xmm0
movq	%r12, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r15), %rdi
vmovsd	(%r14,%r13,8), %xmm0
movq	%r12, %rsi
movb	$1, %al
callq	_fprintf
addq	$8, %r13
addl	$8, %ebx
movl	-72(%rbp), %ecx
addl	$8, %ecx
cmpq	$1200, %r13
je	LBB0_38
movl	%ecx, -72(%rbp)
movl	%ecx, %eax
movl	$3435973837, %ecx
imulq	%rcx, %rax
shrq	$36, %rax
leal	(%rax,%rax,4), %eax
movq	-56(%rbp), %rcx
leal	(%rcx,%rax,4), %eax
cmpl	%r13d, %eax
jne	LBB0_35
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rsi
movl	$10, %edi
callq	_fputc
movl	%ebx, %eax
movl	$3435973837, %ecx
imulq	%rcx, %rax
shrq	$36, %rax
leal	(%rax,%rax,4), %eax
movq	-64(%rbp), %rcx
leal	(%rcx,%rax,4), %r14d
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rdi
movq	-48(%rbp), %r15
vmovsd	-56(%r15,%r13,8), %xmm0
leaq	L_.str.5(%rip), %r12
movq	%r12, %rsi
movb	$1, %al
callq	_fprintf
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rdi
vmovsd	-48(%r15,%r13,8), %xmm0
movq	%r12, %rsi
movb	$1, %al
callq	_fprintf
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rdi
vmovsd	-40(%r15,%r13,8), %xmm0
movq	%r12, %rsi
movb	$1, %al
callq	_fprintf
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rdi
vmovsd	-32(%r15,%r13,8), %xmm0
movq	%r12, %rsi
movb	$1, %al
callq	_fprintf
cmpl	%r13d, %r14d
jne	LBB0_37
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rsi
movl	$10, %edi
callq	_fputc
jmp	LBB0_37
