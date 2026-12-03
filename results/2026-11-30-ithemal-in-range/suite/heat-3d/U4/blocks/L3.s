movq	(%rbx), %rdi
vmovsd	-24(%r15,%r12,8), %xmm0
movq	%r14, %rsi
movb	$1, %al
callq	_fprintf
movq	(%rbx), %rdi
vmovsd	-16(%r15,%r12,8), %xmm0
movq	%r14, %rsi
movb	$1, %al
callq	_fprintf
movq	(%rbx), %rdi
vmovsd	-8(%r15,%r12,8), %xmm0
movq	%r14, %rsi
movb	$1, %al
callq	_fprintf
movq	(%rbx), %rdi
vmovsd	(%r15,%r12,8), %xmm0
movq	%r14, %rsi
movb	$1, %al
callq	_fprintf
addq	$4, %r12
addl	$4, %r13d
cmpq	$120, %r12
je	LBB0_41
movl	%r13d, %eax
movl	$3435973837, %ecx
imulq	%rcx, %rax
shrq	$36, %rax
leal	(%rax,%rax,4), %eax
movq	-48(%rbp), %rcx
leal	(%rcx,%rax,4), %eax
cmpl	%r12d, %eax
jne	LBB0_40
movq	(%rbx), %rsi
movl	$10, %edi
callq	_fputc
jmp	LBB0_40
