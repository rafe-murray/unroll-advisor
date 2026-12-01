movq	(%r13), %rdi
vmovsd	-24(%rbx,%r15,8), %xmm0
movq	%r12, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r13), %rdi
vmovsd	-16(%rbx,%r15,8), %xmm0
movq	%r12, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r13), %rdi
vmovsd	-8(%rbx,%r15,8), %xmm0
movq	%r12, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r13), %rdi
vmovsd	(%rbx,%r15,8), %xmm0
movq	%r12, %rsi
movb	$1, %al
callq	_fprintf
addq	$4, %r15
addl	$4, %r14d
cmpq	$1100, %r15
je	LBB0_33
movl	%r14d, %eax
movl	$3435973837, %ecx
imulq	%rcx, %rax
shrq	$36, %rax
leal	(%rax,%rax,4), %eax
movq	-48(%rbp), %rcx
leal	(%rcx,%rax,4), %eax
cmpl	%r15d, %eax
jne	LBB0_32
movq	(%r13), %rsi
movl	$10, %edi
callq	_fputc
jmp	LBB0_32
