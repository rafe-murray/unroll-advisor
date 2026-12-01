movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rdi
movq	-64(%rbp), %r12
vmovsd	-24(%r12,%r13,8), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
movq	___stderrp@GOTPCREL(%rip), %rbx
movq	(%rbx), %rdi
vmovsd	-16(%r12,%r13,8), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
movq	(%rbx), %rdi
vmovsd	-8(%r12,%r13,8), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
movq	(%rbx), %rdi
vmovq	(%r12,%r13,8), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
addq	$4, %r13
addl	$4, %r15d
cmpq	$160, %r13
je	LBB1_32
movl	%r15d, %eax
movl	$3435973837, %ecx
imulq	%rcx, %rax
shrq	$36, %rax
leal	(%rax,%rax,4), %eax
movq	-56(%rbp), %rcx
leal	(%rcx,%rax,4), %eax
cmpl	%r13d, %eax
jne	LBB1_31
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rsi
movl	$10, %edi
callq	_fputc
jmp	LBB1_31
