incl	%r15d
movq	(%r12), %rdi
movq	-64(%rbp), %rax
movl	4(%rax,%r13,4), %edx
movq	%r14, %rsi
xorl	%eax, %eax
callq	_fprintf
addq	$2, %r13
incl	%r15d
cmpq	$2500, %r13
je	LBB0_29
movq	%r12, %rbx
imull	$-858993459, %r15d, %r12d
leal	429496728(%r12), %eax
rorxl	$2, %eax, %eax
cmpl	$214748364, %eax
ja	LBB0_26
movq	(%rbx), %rsi
movl	$10, %edi
callq	_fputc
leaq	L_.str.5(%rip), %r14
movq	(%rbx), %rdi
movq	-64(%rbp), %rax
movl	(%rax,%r13,4), %edx
movq	%r14, %rsi
xorl	%eax, %eax
callq	_fprintf
addl	$-429496731, %r12d
rorxl	$2, %r12d, %eax
movq	%rbx, %r12
cmpl	$214748364, %eax
ja	LBB0_28
movq	(%r12), %rsi
movl	$10, %edi
callq	_fputc
jmp	LBB0_28
