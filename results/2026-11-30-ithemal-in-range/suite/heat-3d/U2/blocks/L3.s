movq	___stderrp@GOTPCREL(%rip), %r14
movq	(%r14), %rdi
vmovsd	-8(%r15,%rbx,8), %xmm0
leaq	L_.str.5(%rip), %r12
movq	%r12, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r14), %rdi
vmovsd	(%r15,%rbx,8), %xmm0
movq	%r12, %rsi
movb	$1, %al
callq	_fprintf
addq	$2, %rbx
addl	$2, %r13d
cmpq	$120, %rbx
je	LBB0_41
movl	%r13d, %eax
movl	$3435973837, %ecx
imulq	%rcx, %rax
shrq	$36, %rax
leal	(%rax,%rax,4), %eax
movq	-48(%rbp), %rcx
leal	(%rcx,%rax,4), %eax
cmpl	%ebx, %eax
jne	LBB0_40
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rsi
movl	$10, %edi
callq	_fputc
jmp	LBB0_40
