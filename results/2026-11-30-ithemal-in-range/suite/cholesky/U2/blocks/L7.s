movq	___stderrp@GOTPCREL(%rip), %r15
movq	(%r15), %rdi
vmovsd	-8(%r12,%rbx,8), %xmm0
leaq	L_.str.5(%rip), %r14
movq	%r14, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r15), %rdi
vmovsd	(%r12,%rbx,8), %xmm0
movq	%r14, %rsi
movb	$1, %al
callq	_fprintf
addq	$2, %rbx
addl	$2, %r13d
cmpq	%rbx, -72(%rbp)
je	LBB0_64
movl	%r13d, %eax
movl	$3435973837, %ecx
imulq	%rcx, %rax
shrq	$36, %rax
leal	(%rax,%rax,4), %eax
movq	-56(%rbp), %rcx
leal	(%rcx,%rax,4), %eax
cmpl	%ebx, %eax
jne	LBB0_63
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rsi
movl	$10, %edi
callq	_fputc
jmp	LBB0_63
