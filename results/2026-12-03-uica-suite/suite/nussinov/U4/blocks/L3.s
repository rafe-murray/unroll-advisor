incl	%r13d
movq	(%r12), %rdi
movl	12(%r14,%rbx,4), %edx
movq	%r15, %rsi
xorl	%eax, %eax
callq	_fprintf
addq	$4, %rbx
incl	%r13d
cmpq	$2500, %rbx
je	LBB0_41
imull	$-858993459, %r13d, %r15d
leal	429496728(%r15), %eax
rorxl	$2, %eax, %eax
cmpl	$214748364, %eax
ja	LBB0_34
movq	(%r12), %rsi
movl	$10, %edi
callq	_fputc
movq	(%r12), %rdi
movl	(%r14,%rbx,4), %edx
leaq	L_.str.5(%rip), %r14
movq	%r14, %rsi
xorl	%eax, %eax
callq	_fprintf
addl	$-429496731, %r15d
rorxl	$2, %r15d, %eax
cmpl	$214748364, %eax
ja	LBB0_36
movq	(%r12), %rsi
movl	$10, %edi
callq	_fputc
incl	%r13d
movq	(%r12), %rdi
movq	-88(%rbp), %rax
movl	4(%rax,%rbx,4), %edx
movq	%r14, %rsi
xorl	%eax, %eax
callq	_fprintf
imull	$-858993459, %r13d, %eax
addl	$-429496731, %eax
rorxl	$2, %eax, %eax
cmpl	$214748364, %eax
movq	%r14, %r15
ja	LBB0_38
movq	(%r12), %rsi
movl	$10, %edi
callq	_fputc
incl	%r13d
movq	(%r12), %rdi
movq	-88(%rbp), %r14
movl	8(%r14,%rbx,4), %edx
movq	%r15, %rsi
xorl	%eax, %eax
callq	_fprintf
imull	$-858993459, %r13d, %eax
addl	$-429496731, %eax
rorxl	$2, %eax, %eax
cmpl	$214748364, %eax
ja	LBB0_40
movq	(%r12), %rsi
movl	$10, %edi
callq	_fputc
jmp	LBB0_40
