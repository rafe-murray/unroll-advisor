movq	(%rbx), %rdi
vmovsd	-24(%r13,%r15,8), %xmm0
movq	%r14, %rsi
movb	$1, %al
callq	_fprintf
movq	(%rbx), %rdi
vmovsd	-16(%r13,%r15,8), %xmm0
movq	%r14, %rsi
movb	$1, %al
callq	_fprintf
movq	(%rbx), %rdi
vmovsd	-8(%r13,%r15,8), %xmm0
movq	%r14, %rsi
movb	$1, %al
callq	_fprintf
movq	(%rbx), %rdi
vmovsd	(%r13,%r15,8), %xmm0
movq	%r14, %rsi
movb	$1, %al
callq	_fprintf
addq	$4, %r15
addl	$4, %r12d
cmpq	$1200, %r15
je	LBB0_37
movl	%r12d, %eax
movl	$3435973837, %ecx
imulq	%rcx, %rax
shrq	$36, %rax
leal	(%rax,%rax,4), %eax
movq	-48(%rbp), %rcx
leal	(%rcx,%rax,4), %eax
cmpl	%r15d, %eax
jne	LBB0_36
movq	(%rbx), %rsi
movl	$10, %edi
callq	_fputc
jmp	LBB0_36
