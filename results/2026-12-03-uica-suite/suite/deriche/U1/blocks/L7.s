movq	(%rbx), %rdi
vmovss	(%r15,%r13,4), %xmm0
vcvtss2sd	%xmm0, %xmm0, %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
incq	%r13
incl	%r12d
cmpq	$2160, %r13
je	LBB0_57
movl	%r12d, %eax
movl	$3435973837, %ecx
imulq	%rcx, %rax
shrq	$36, %rax
leal	(%rax,%rax,4), %eax
leal	(%r14,%rax,4), %eax
cmpl	%r13d, %eax
jne	LBB0_56
movq	(%rbx), %rsi
movl	$10, %edi
callq	_fputc
jmp	LBB0_56
