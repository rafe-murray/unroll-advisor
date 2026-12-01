movq	___stderrp@GOTPCREL(%rip), %r15
movq	(%r15), %rdi
vmovsd	-8(%r13,%r12,8), %xmm0
leaq	L_.str.5(%rip), %r14
movq	%r14, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r15), %rdi
vmovsd	(%r13,%r12,8), %xmm0
movq	%r14, %rsi
movb	$1, %al
callq	_fprintf
addq	$2, %r12
addl	$2, %ebx
cmpq	$1200, %r12
je	LBB0_41
movl	%ebx, %eax
movl	$3435973837, %ecx
imulq	%rcx, %rax
shrq	$36, %rax
leal	(%rax,%rax,4), %eax
movq	-48(%rbp), %rcx
leal	(%rcx,%rax,4), %eax
cmpl	%r12d, %eax
jne	LBB0_40
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rsi
movl	$10, %edi
callq	_fputc
jmp	LBB0_40
