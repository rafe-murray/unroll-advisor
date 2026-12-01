movq	(%rbx), %rdi
vmovsd	(%r12,%r15,8), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
incq	%r15
incl	%r14d
cmpq	$1200, %r15
je	LBB0_51
movl	%r14d, %eax
movl	$3435973837, %ecx
imulq	%rcx, %rax
shrq	$36, %rax
leal	(%rax,%rax,4), %eax
leal	(%r13,%rax,4), %eax
cmpl	%r15d, %eax
jne	LBB0_50
movq	(%rbx), %rsi
movl	$10, %edi
callq	_fputc
jmp	LBB0_50
