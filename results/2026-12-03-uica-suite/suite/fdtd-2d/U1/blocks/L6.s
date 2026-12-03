movq	(%r14), %rdi
movq	-64(%rbp), %rax
vmovsd	(%rax,%r12,8), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
incq	%r12
incl	%ebx
cmpq	$1200, %r12
je	LBB0_46
movl	%ebx, %eax
movl	$3435973837, %ecx
imulq	%rcx, %rax
shrq	$36, %rax
leal	(%rax,%rax,4), %eax
movq	-56(%rbp), %rcx
leal	(%rcx,%rax,4), %eax
cmpl	%r12d, %eax
jne	LBB0_45
movq	(%r14), %rsi
movl	$10, %edi
callq	_fputc
jmp	LBB0_45
