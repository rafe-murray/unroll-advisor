movq	(%rbx), %rdi
vmovsd	-24(%r14,%r15,8), %xmm0
movq	%r13, %rsi
movb	$1, %al
callq	_fprintf
movq	(%rbx), %rdi
vmovsd	-16(%r14,%r15,8), %xmm0
movq	%r13, %rsi
movb	$1, %al
callq	_fprintf
movq	(%rbx), %rdi
vmovsd	-8(%r14,%r15,8), %xmm0
movq	%r13, %rsi
movb	$1, %al
callq	_fprintf
movq	(%rbx), %rdi
vmovq	(%r14,%r15,8), %xmm0
movq	%r13, %rsi
movb	$1, %al
callq	_fprintf
addq	$4, %r15
addl	$4, %r12d
cmpq	$1100, %r15
je	LBB0_44
movl	%r12d, %eax
movl	$3435973837, %ecx
imulq	%rcx, %rax
shrq	$36, %rax
leal	(%rax,%rax,4), %eax
movq	-48(%rbp), %rcx
leal	(%rcx,%rax,4), %eax
cmpl	%r15d, %eax
jne	LBB0_43
movq	(%rbx), %rsi
movl	$10, %edi
callq	_fputc
jmp	LBB0_43
