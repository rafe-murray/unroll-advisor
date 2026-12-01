movq	(%r14), %rdi
vmovsd	(%r15,%r12,8), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
incq	%r12
incl	%r13d
cmpq	$1200, %r12
je	LBB0_37
movl	%r13d, %eax
movl	$3435973837, %ecx
imulq	%rcx, %rax
shrq	$36, %rax
leal	(%rax,%rax,4), %eax
leal	(%rbx,%rax,4), %eax
cmpl	%r12d, %eax
jne	LBB0_36
movq	(%r14), %rsi
movl	$10, %edi
callq	_fputc
jmp	LBB0_36
