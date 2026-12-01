movq	___stderrp@GOTPCREL(%rip), %r14
movq	(%r14), %rdi
vmovsd	-8(%r13,%r15,8), %xmm0
leaq	L_.str.5(%rip), %r12
movq	%r12, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r14), %rdi
vmovq	(%r13,%r15,8), %xmm0
movq	%r12, %rsi
movb	$1, %al
callq	_fprintf
addq	$2, %r15
addl	$2, %ebx
cmpq	$2000, %r15
je	LBB0_65
movl	%ebx, %eax
movl	$3435973837, %ecx
imulq	%rcx, %rax
shrq	$36, %rax
leal	(%rax,%rax,4), %eax
movq	-56(%rbp), %rcx
leal	(%rcx,%rax,4), %eax
cmpl	%r15d, %eax
jne	LBB0_64
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rsi
movl	$10, %edi
callq	_fputc
jmp	LBB0_64
