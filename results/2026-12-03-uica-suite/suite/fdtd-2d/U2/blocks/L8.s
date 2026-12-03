movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rdi
movq	-64(%rbp), %r14
vmovsd	-8(%r14,%rbx,8), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rdi
vmovsd	(%r14,%rbx,8), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
addq	$2, %rbx
addl	$2, %r12d
cmpq	$1200, %rbx
je	LBB0_59
movl	%r12d, %eax
movl	$3435973837, %ecx
imulq	%rcx, %rax
shrq	$36, %rax
leal	(%rax,%rax,4), %eax
movq	-48(%rbp), %rcx
leal	(%rcx,%rax,4), %eax
cmpl	%ebx, %eax
jne	LBB0_58
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rsi
movl	$10, %edi
callq	_fputc
jmp	LBB0_58
