movq	___stderrp@GOTPCREL(%rip), %r12
movq	(%r12), %rdi
vmovsd	-8(%rbx,%r13,8), %xmm0
leaq	L_.str.5(%rip), %r14
movq	%r14, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r12), %rdi
vmovsd	(%rbx,%r13,8), %xmm0
movq	%r14, %rsi
movb	$1, %al
callq	_fprintf
addq	$2, %r13
addl	$2, %r15d
cmpq	$1100, %r13
je	LBB0_33
movl	%r15d, %eax
movl	$3435973837, %ecx
imulq	%rcx, %rax
shrq	$36, %rax
leal	(%rax,%rax,4), %eax
movq	-48(%rbp), %rcx
leal	(%rcx,%rax,4), %eax
cmpl	%r13d, %eax
jne	LBB0_32
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rsi
movl	$10, %edi
callq	_fputc
jmp	LBB0_32
