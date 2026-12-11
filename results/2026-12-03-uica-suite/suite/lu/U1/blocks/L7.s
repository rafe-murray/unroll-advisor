movq	(%rbx), %rdi
vmovq	(%r13,%r14,8), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
incq	%r14
incl	%r12d
cmpq	$2000, %r14
je	LBB0_68
movl	%r12d, %eax
movl	$3435973837, %ecx
imulq	%rcx, %rax
shrq	$36, %rax
leal	(%rax,%rax,4), %eax
leal	(%r15,%rax,4), %eax
cmpl	%r14d, %eax
jne	LBB0_67
movq	(%rbx), %rsi
movl	$10, %edi
callq	_fputc
jmp	LBB0_67
