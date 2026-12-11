incl	%r14d
movq	(%r12), %rdi
movl	12(%r13,%rbx,4), %edx
movq	%r15, %rsi
xorl	%eax, %eax
callq	_fprintf
addq	$8, %rbx
incl	%r14d
cmpq	$2500, %rbx
je	LBB0_63
imull	$-858993459, %r14d, %r15d
leal	429496728(%r15), %eax
rorxl	$2, %eax, %eax
cmpl	$214748364, %eax
ja	LBB0_48
movq	(%r12), %rsi
movl	$10, %edi
callq	_fputc
movq	(%r12), %rdi
movl	-16(%r13,%rbx,4), %edx
leaq	L_.str.5(%rip), %r13
movq	%r13, %rsi
xorl	%eax, %eax
callq	_fprintf
addl	$-429496731, %r15d
rorxl	$2, %r15d, %eax
cmpl	$214748364, %eax
ja	LBB0_50
movq	(%r12), %rsi
movl	$10, %edi
callq	_fputc
incl	%r14d
movq	(%r12), %rdi
movq	-88(%rbp), %rax
movl	-12(%rax,%rbx,4), %edx
movq	%r13, %rsi
xorl	%eax, %eax
callq	_fprintf
imull	$-858993459, %r14d, %eax
addl	$-429496731, %eax
rorxl	$2, %eax, %eax
cmpl	$214748364, %eax
movq	%r13, %r15
ja	LBB0_52
movq	(%r12), %rsi
movl	$10, %edi
callq	_fputc
incl	%r14d
movq	(%r12), %rdi
movq	-88(%rbp), %r13
movl	-8(%r13,%rbx,4), %edx
movq	%r15, %rsi
xorl	%eax, %eax
callq	_fprintf
imull	$-858993459, %r14d, %eax
addl	$-429496731, %eax
rorxl	$2, %eax, %eax
cmpl	$214748364, %eax
ja	LBB0_54
movq	(%r12), %rsi
movl	$10, %edi
callq	_fputc
incl	%r14d
movq	(%r12), %rdi
movl	-4(%r13,%rbx,4), %edx
movq	%r15, %rsi
xorl	%eax, %eax
callq	_fprintf
imull	$-858993459, %r14d, %eax
addl	$-429496731, %eax
rorxl	$2, %eax, %eax
cmpl	$214748364, %eax
ja	LBB0_56
movq	(%r12), %rsi
movl	$10, %edi
callq	_fputc
incl	%r14d
movq	(%r12), %rdi
movl	(%r13,%rbx,4), %edx
movq	%r15, %rsi
xorl	%eax, %eax
callq	_fprintf
imull	$-858993459, %r14d, %eax
addl	$-429496731, %eax
rorxl	$2, %eax, %eax
cmpl	$214748364, %eax
ja	LBB0_58
movq	(%r12), %rsi
movl	$10, %edi
callq	_fputc
incl	%r14d
movq	(%r12), %rdi
movl	4(%r13,%rbx,4), %edx
movq	%r15, %rsi
xorl	%eax, %eax
callq	_fprintf
imull	$-858993459, %r14d, %eax
addl	$-429496731, %eax
rorxl	$2, %eax, %eax
cmpl	$214748364, %eax
ja	LBB0_60
movq	(%r12), %rsi
movl	$10, %edi
callq	_fputc
incl	%r14d
movq	(%r12), %rdi
movl	8(%r13,%rbx,4), %edx
movq	%r15, %rsi
xorl	%eax, %eax
callq	_fprintf
imull	$-858993459, %r14d, %eax
addl	$-429496731, %eax
rorxl	$2, %eax, %eax
cmpl	$214748364, %eax
ja	LBB0_62
movq	(%r12), %rsi
movl	$10, %edi
callq	_fputc
jmp	LBB0_62
