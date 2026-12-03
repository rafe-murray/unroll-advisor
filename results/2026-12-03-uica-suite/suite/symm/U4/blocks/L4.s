movq	(%rbx), %rdi
vmovsd	-24(%r15,%r14,8), %xmm0
movq	%r12, %rsi
movb	$1, %al
callq	_fprintf
movq	(%rbx), %rdi
vmovsd	-16(%r15,%r14,8), %xmm0
movq	%r12, %rsi
movb	$1, %al
callq	_fprintf
movq	(%rbx), %rdi
vmovsd	-8(%r15,%r14,8), %xmm0
movq	%r12, %rsi
movb	$1, %al
callq	_fprintf
movq	(%rbx), %rdi
vmovsd	(%r15,%r14,8), %xmm0
movq	%r12, %rsi
movb	$1, %al
callq	_fprintf
addq	$4, %r14
addl	$4, %r13d
cmpq	$1200, %r14
je	LBB0_47
movl	%r13d, %eax
movl	$3435973837, %ecx
imulq	%rcx, %rax
shrq	$36, %rax
leal	(%rax,%rax,4), %eax
movq	-48(%rbp), %rcx
leal	(%rcx,%rax,4), %eax
cmpl	%r14d, %eax
jne	LBB0_46
movq	(%rbx), %rsi
movl	$10, %edi
callq	_fputc
jmp	LBB0_46
