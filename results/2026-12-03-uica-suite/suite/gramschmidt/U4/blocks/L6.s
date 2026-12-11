movq	(%r13), %rdi
vmovsd	-24(%r14,%rbx,8), %xmm0
movq	%r12, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r13), %rdi
vmovsd	-16(%r14,%rbx,8), %xmm0
movq	%r12, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r13), %rdi
vmovsd	-8(%r14,%rbx,8), %xmm0
movq	%r12, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r13), %rdi
vmovsd	(%r14,%rbx,8), %xmm0
movq	%r12, %rsi
movb	$1, %al
callq	_fprintf
addq	$4, %rbx
addl	$4, %r15d
cmpq	$1200, %rbx
je	LBB0_35
movl	%r15d, %eax
movl	$3435973837, %ecx
imulq	%rcx, %rax
shrq	$36, %rax
leal	(%rax,%rax,4), %eax
movq	-48(%rbp), %rcx
leal	(%rcx,%rax,4), %eax
cmpl	%ebx, %eax
jne	LBB0_34
movq	(%r13), %rsi
movl	$10, %edi
callq	_fputc
jmp	LBB0_34
