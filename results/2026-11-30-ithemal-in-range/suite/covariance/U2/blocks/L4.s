movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rdi
movq	-64(%rbp), %rbx
vmovsd	-8(%rbx,%r12,8), %xmm0
leaq	L_.str.5(%rip), %r14
movq	%r14, %rsi
movb	$1, %al
callq	_fprintf
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rdi
vmovsd	(%rbx,%r12,8), %xmm0
movq	%r14, %rsi
movb	$1, %al
callq	_fprintf
addq	$2, %r12
addl	$2, %r13d
cmpq	$1200, %r12
je	LBB0_32
movl	%r13d, %eax
movl	$3435973837, %ecx
imulq	%rcx, %rax
shrq	$36, %rax
leal	(%rax,%rax,4), %eax
movq	-48(%rbp), %rcx
leal	(%rcx,%rax,4), %eax
cmpl	%r12d, %eax
jne	LBB0_31
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rsi
movl	$10, %edi
callq	_fputc
jmp	LBB0_31
